import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import 'package:uuid/uuid.dart';

import '../../application/services/discogs_auto_sync_service.dart';
import '../../application/services/discogs_release_detail_service.dart';
import '../../application/services/thumbnail_cache_service.dart';
import '../../application/use_cases/add_to_collection_use_case.dart';
import '../../application/use_cases/add_to_wishlist_use_case.dart';
import '../../domain/models/collection_item.dart';
import '../../domain/models/cached_release_metadata.dart';
import '../../domain/models/pending_discogs_deletion.dart';
import '../../domain/models/release_detail.dart';
import '../../domain/models/search_filter.dart';
import '../../domain/models/search_sort.dart';
import '../../domain/models/sync_status.dart';
import '../../domain/models/wishlist_item.dart';
import '../../domain/repositories/cached_release_metadata_repository.dart';
import '../../domain/repositories/collection_repository.dart';
import '../../domain/repositories/pending_discogs_deletion_repository.dart';
import '../../domain/repositories/thumbnail_repository.dart';
import '../../domain/repositories/wishlist_repository.dart';
import '../../app/app_repositories.dart';
import '../../app/router.dart';
import '../../infrastructure/local_database/local_thumbnail_repository.dart';
import '../../shared/errors/app_error.dart';
import '../../shared/utils/date_format_utils.dart';
import '../widgets/rate_limit_retry_button.dart';
import '../widgets/release_image_gallery.dart';
import 'search_screen.dart';
import '../../app/localization_delegates.dart';
import '../../l10n/app_localizations.dart';

// ---------------------------------------------------------------------------
// State machine
// ---------------------------------------------------------------------------

sealed class _DetailState {
  const _DetailState();
}

class _Loading extends _DetailState {
  const _Loading();
}

class _Loaded extends _DetailState {
  const _Loaded(this.detail);
  final ReleaseDetail detail;
}

class _CachedLoaded extends _DetailState {
  _CachedLoaded(this.metadata);
  final CachedReleaseMetadata metadata;
}

class _DetailError extends _DetailState {
  const _DetailError(this.error);
  final AppError error;
}

// ---------------------------------------------------------------------------
// Add state
// ---------------------------------------------------------------------------

enum _AddState { idle, adding, added, duplicate }

// ---------------------------------------------------------------------------
// Remove actions (US-81)
// ---------------------------------------------------------------------------

enum _RemoveAction { collection, wishlist }

// ---------------------------------------------------------------------------
// Screen
// ---------------------------------------------------------------------------

class ReleaseDetailScreen extends StatefulWidget {
  const ReleaseDetailScreen({
    super.key,
    required this.releaseId,
    this.initialArtist,
    this.initialTitle,
    this.detailService,
    this.addToCollectionUseCase,
    this.addToWishlistUseCase,
    this.collectionRepository,
    this.wishlistRepository,
    this.cacheRepository,
    this.thumbnailCacheService,
    this.thumbnailRepository,
    this.deletionRepository,
  });

  final int releaseId;
  final String? initialArtist;
  final String? initialTitle;
  final DiscogsReleaseDetailService? detailService;
  final AddToCollectionUseCase? addToCollectionUseCase;
  final AddToWishlistUseCase? addToWishlistUseCase;
  final CollectionRepository? collectionRepository;
  final WishlistRepository? wishlistRepository;
  final CachedReleaseMetadataRepository? cacheRepository;
  final ThumbnailCacheService? thumbnailCacheService;
  final ThumbnailRepository? thumbnailRepository;
  final PendingDiscogsDeletionRepository? deletionRepository;

  @override
  State<ReleaseDetailScreen> createState() => _ReleaseDetailScreenState();
}

class _ReleaseDetailScreenState extends State<ReleaseDetailScreen> {
  late final DiscogsReleaseDetailService _service;
  ThumbnailCacheService? _ownedThumbService;
  AddToCollectionUseCase? _addUseCase;
  AddToWishlistUseCase? _addWishlistUseCase;
  late final CachedReleaseMetadataRepository? _cacheRepository;
  CollectionRepository? _collectionRepository;
  WishlistRepository? _wishlistRepository;
  PendingDiscogsDeletionRepository? _deletionRepository;
  _DetailState _state = const _Loading();
  _AddState _addState = _AddState.idle;
  _AddState _addWishlistState = _AddState.idle;

  @override
  void initState() {
    super.initState();
    final repos = AppRepositoriesScope.maybeOf(context);
    _collectionRepository = widget.collectionRepository ?? repos?.collection;
    _addUseCase =
        widget.addToCollectionUseCase ??
        (_collectionRepository != null
            ? AddToCollectionUseCase(
                _collectionRepository!,
                autoSync: DiscogsAutoSyncService.shared,
              )
            : null);
    _wishlistRepository = widget.wishlistRepository ?? repos?.wishlist;
    _addWishlistUseCase =
        widget.addToWishlistUseCase ??
        (_wishlistRepository != null
            ? AddToWishlistUseCase(
                _wishlistRepository!,
                autoSync: DiscogsAutoSyncService.shared,
              )
            : null);
    _cacheRepository = widget.cacheRepository ?? repos?.cachedRelease;
    _deletionRepository = widget.deletionRepository ?? repos?.pendingDeletion;
    if (widget.detailService == null && widget.thumbnailCacheService == null) {
      _ownedThumbService = ThumbnailCacheService(
        repository: LocalThumbnailRepository(),
      );
    }
    _service =
        widget.detailService ??
        DiscogsReleaseDetailService(
          cacheRepository: _cacheRepository,
          thumbnailCacheService:
              widget.thumbnailCacheService ?? _ownedThumbService,
        );
    _fetch();
    _checkInitialCollectionStatus();
    _checkInitialWishlistStatus();
  }

  @override
  void dispose() {
    _ownedThumbService?.close();
    super.dispose();
  }

  Future<void> _fetch() async {
    try {
      final detail = await _service.fetchDetail(widget.releaseId);
      if (!mounted) return;
      setState(() => _state = _Loaded(detail));
    } on AppError catch (e) {
      final cached = await _tryLoadFromCache();
      if (!mounted) return;
      if (cached != null) {
        setState(() => _state = _CachedLoaded(cached));
      } else {
        setState(() => _state = _DetailError(e));
      }
    }
  }

  Future<CachedReleaseMetadata?> _tryLoadFromCache() async {
    if (_cacheRepository == null) return null;
    try {
      return await _cacheRepository.getByReleaseId(widget.releaseId);
    } catch (_) {
      return null;
    }
  }

  void _retry() {
    setState(() => _state = const _Loading());
    _fetch();
  }

  Future<void> _checkInitialCollectionStatus() async {
    if (_collectionRepository == null) return;
    try {
      final inCollection = await _collectionRepository!.containsRelease(
        widget.releaseId,
      );
      if (!mounted) return;
      if (inCollection && _addState == _AddState.idle) {
        setState(() => _addState = _AddState.duplicate);
      }
    } catch (_) {
      // silently ignore — button stays enabled so the user can try to add
    }
  }

  Future<void> _checkInitialWishlistStatus() async {
    if (_wishlistRepository == null) return;
    try {
      final inWishlist = await _wishlistRepository!.containsRelease(
        widget.releaseId,
      );
      if (!mounted) return;
      if (inWishlist && _addWishlistState == _AddState.idle) {
        setState(() => _addWishlistState = _AddState.duplicate);
      }
    } catch (_) {
      // silently ignore — button stays enabled so the user can try to add
    }
  }

  Future<void> _refresh() async {
    try {
      final detail = await _service.fetchDetail(widget.releaseId);
      if (!mounted) return;
      setState(() => _state = _Loaded(detail));
    } on AppError catch (e) {
      if (!mounted) return;
      if (_state is _Loaded || _state is _CachedLoaded) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(_refreshErrorMessage(e))));
      } else {
        setState(() => _state = _DetailError(e));
      }
    }
  }

  String _refreshErrorMessage(AppError e) => switch (e) {
    RateLimitedError() => context.l10n.searchErrorRateLimited,
    NetworkError() => context.l10n.detailNoInternet,
    _ => context.l10n.detailRefreshFailed,
  };

  ReleaseDetail? _currentDetail() {
    final state = _state;
    if (state is _Loaded) return state.detail;
    if (state is _CachedLoaded) {
      return releaseDetailFromCachedMetadata(state.metadata);
    }
    return null;
  }

  Future<void> _handleAdd() async {
    final detail = _currentDetail();
    if (detail == null || _addUseCase == null) return;
    setState(() => _addState = _AddState.adding);
    final result = await _addUseCase!.execute(detail);
    if (!mounted) return;
    switch (result) {
      case AddToCollectionSuccess():
        setState(() => _addState = _AddState.added);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.detailAddedToCollection)),
        );
      case AddToCollectionDuplicate():
        setState(() => _addState = _AddState.duplicate);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.detailAlreadyInCollection)),
        );
      case AddToCollectionStorageError():
        setState(() => _addState = _AddState.idle);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.detailCollectionQueued)),
        );
    }
  }

  Future<void> _handleAddToWishlist() async {
    final detail = _currentDetail();
    if (detail == null || _addWishlistUseCase == null) return;
    setState(() => _addWishlistState = _AddState.adding);
    final result = await _addWishlistUseCase!.execute(detail);
    if (!mounted) return;
    switch (result) {
      case AddToWishlistSuccess():
        setState(() => _addWishlistState = _AddState.added);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.detailAddedToWishlist)),
        );
      case AddToWishlistDuplicate():
        setState(() => _addWishlistState = _AddState.duplicate);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.detailAlreadyInWishlist)),
        );
      case AddToWishlistStorageError():
        setState(() => _addWishlistState = _AddState.idle);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.detailWishlistQueued)),
        );
    }
  }

  // -------------------------------------------------------------------------
  // Remove from collection / wishlist (US-81)
  // -------------------------------------------------------------------------

  bool get _inCollection =>
      _addState == _AddState.added || _addState == _AddState.duplicate;

  bool get _onWishlist =>
      _addWishlistState == _AddState.added ||
      _addWishlistState == _AddState.duplicate;

  /// Resolves the local collection item for this release (the detail screen
  /// only holds the Discogs release id, not the item id) and runs the remove
  /// flow. Mirrors US-80's getAll-derived lookup to avoid a new repository
  /// method across the test fakes.
  Future<void> _handleRemoveFromCollection() async {
    final repo = _collectionRepository;
    if (repo == null) return;
    CollectionItem? item;
    try {
      final all = await repo.getAll();
      for (final i in all) {
        if (i.discogsReleaseId == widget.releaseId) {
          item = i;
          break;
        }
      }
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.detailRemoveCollectionFailed)),
      );
      return;
    }
    if (!mounted) return;
    if (item == null) {
      // Already gone — re-enable the button so the user can add again.
      setState(() => _addState = _AddState.idle);
      return;
    }
    await _confirmRemoveFromCollection(item);
  }

  Future<void> _confirmRemoveFromCollection(CollectionItem item) async {
    // Only items we hold a Discogs instance id for can propagate the removal
    // to Discogs; for those, offer opt-in propagation (US-72).
    final canRemoveFromDiscogs =
        _deletionRepository != null && item.discogsInstanceId != null;
    var alsoFromDiscogs = false;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocalState) => AlertDialog(
          title: Text(context.l10n.detailRemoveFromCollectionTitle),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(context.l10n.detailRemoveCollectionBody),
              if (canRemoveFromDiscogs)
                CheckboxListTile(
                  key: const Key('also-remove-from-discogs-checkbox'),
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                  value: alsoFromDiscogs,
                  onChanged: (v) =>
                      setLocalState(() => alsoFromDiscogs = v ?? false),
                  title: Text(context.l10n.detailAlsoRemoveDiscogsCollection),
                )
              else
                Padding(
                  padding: EdgeInsets.only(top: 8),
                  child: Text(context.l10n.detailDiscogsCollectionNotAffected),
                ),
            ],
          ),
          actions: [
            TextButton(
              key: const Key('cancel-remove-button'),
              onPressed: () => Navigator.of(ctx).pop(false),
              child: Text(context.l10n.actionCancel),
            ),
            TextButton(
              key: const Key('confirm-remove-button'),
              onPressed: () => Navigator.of(ctx).pop(true),
              style: TextButton.styleFrom(
                foregroundColor: Theme.of(ctx).colorScheme.error,
              ),
              child: Text(context.l10n.actionRemove),
            ),
          ],
        ),
      ),
    );
    if (confirmed == true && mounted) {
      await _removeFromCollection(item, alsoFromDiscogs: alsoFromDiscogs);
    }
  }

  Future<void> _removeFromCollection(
    CollectionItem item, {
    bool alsoFromDiscogs = false,
  }) async {
    try {
      if (alsoFromDiscogs && item.discogsInstanceId != null) {
        await _deletionRepository?.add(
          PendingDiscogsDeletion(
            id: const Uuid().v4(),
            entityType: DeletionEntityType.collection,
            discogsReleaseId: item.discogsReleaseId,
            discogsInstanceId: item.discogsInstanceId,
            artist: item.artist,
            title: item.title,
            createdAt: DateTime.now(),
          ),
        );
      }
      await _collectionRepository!.remove(item.id);
      if (!mounted) return;
      setState(() => _addState = _AddState.idle);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.detailRemovedFromCollection)),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.detailRemoveCollectionFailed)),
      );
    }
  }

  Future<void> _handleRemoveFromWishlist() async {
    final repo = _wishlistRepository;
    if (repo == null) return;
    WishlistItem? item;
    try {
      final all = await repo.getAll();
      for (final i in all) {
        if (i.discogsReleaseId == widget.releaseId) {
          item = i;
          break;
        }
      }
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.detailRemoveWishlistFailed)),
      );
      return;
    }
    if (!mounted) return;
    if (item == null) {
      setState(() => _addWishlistState = _AddState.idle);
      return;
    }
    await _confirmRemoveFromWishlist(item);
  }

  Future<void> _confirmRemoveFromWishlist(WishlistItem item) async {
    // A synced wantlist entry can be removed from Discogs by release id (no
    // instance id needed); offer opt-in propagation (US-72).
    final canRemoveFromDiscogs =
        _deletionRepository != null && item.syncStatus == SyncStatus.synced;
    var alsoFromDiscogs = false;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocalState) => AlertDialog(
          title: Text(context.l10n.detailRemoveWishlistTitle),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(context.l10n.detailRemoveWishlistBody),
              if (canRemoveFromDiscogs)
                CheckboxListTile(
                  key: const Key('also-remove-from-discogs-checkbox'),
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                  value: alsoFromDiscogs,
                  onChanged: (v) =>
                      setLocalState(() => alsoFromDiscogs = v ?? false),
                  title: Text(context.l10n.detailAlsoRemoveWantlist),
                )
              else
                Padding(
                  padding: EdgeInsets.only(top: 8),
                  child: Text(context.l10n.detailDiscogsNotAffected),
                ),
            ],
          ),
          actions: [
            TextButton(
              key: const Key('cancel-remove-button'),
              onPressed: () => Navigator.of(ctx).pop(false),
              child: Text(context.l10n.actionCancel),
            ),
            TextButton(
              key: const Key('confirm-remove-button'),
              onPressed: () => Navigator.of(ctx).pop(true),
              style: TextButton.styleFrom(
                foregroundColor: Theme.of(ctx).colorScheme.error,
              ),
              child: Text(context.l10n.actionRemove),
            ),
          ],
        ),
      ),
    );
    if (confirmed == true && mounted) {
      await _removeFromWishlist(item, alsoFromDiscogs: alsoFromDiscogs);
    }
  }

  Future<void> _removeFromWishlist(
    WishlistItem item, {
    bool alsoFromDiscogs = false,
  }) async {
    try {
      if (alsoFromDiscogs && item.syncStatus == SyncStatus.synced) {
        await _deletionRepository?.add(
          PendingDiscogsDeletion(
            id: const Uuid().v4(),
            entityType: DeletionEntityType.wishlist,
            discogsReleaseId: item.discogsReleaseId,
            artist: item.artist,
            title: item.title,
            createdAt: DateTime.now(),
          ),
        );
      }
      await _wishlistRepository!.remove(item.id);
      if (!mounted) return;
      setState(() => _addWishlistState = _AddState.idle);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.detailRemovedFromWishlist)),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.detailRemoveWishlistFailed)),
      );
    }
  }

  static bool _isRetriable(AppError e) =>
      e is! NoTokenError && e is! InvalidTokenError;

  String get _appBarTitle {
    final state = _state;
    if (state is _Loading) {
      final t = widget.initialTitle;
      if (t != null && t.isNotEmpty) {
        final a = widget.initialArtist;
        return (a != null && a.isNotEmpty) ? '$a — $t' : t;
      }
      return context.l10n.detailReleaseTitle;
    }
    if (state is _Loaded && state.detail.title.isNotEmpty) {
      final d = state.detail;
      final a = d.displayArtist ?? d.artist;
      return a.isNotEmpty ? '$a — ${d.title}' : d.title;
    }
    if (state is _CachedLoaded && state.metadata.title.isNotEmpty) {
      final m = state.metadata;
      return m.artist.isNotEmpty ? '${m.artist} — ${m.title}' : m.title;
    }
    return context.l10n.detailReleaseTitle;
  }

  @override
  Widget build(BuildContext context) {
    final state = _state;
    final canRemove =
        (state is _Loaded || state is _CachedLoaded) &&
        (_inCollection || _onWishlist);
    return Scaffold(
      appBar: AppBar(
        title: Text(_appBarTitle, overflow: TextOverflow.ellipsis, maxLines: 1),
        actions: canRemove
            ? [
                PopupMenuButton<_RemoveAction>(
                  key: const Key('detail-remove-menu'),
                  onSelected: (action) {
                    switch (action) {
                      case _RemoveAction.collection:
                        _handleRemoveFromCollection();
                      case _RemoveAction.wishlist:
                        _handleRemoveFromWishlist();
                    }
                  },
                  itemBuilder: (_) => [
                    if (_inCollection)
                      PopupMenuItem(
                        key: Key('remove-from-collection-item'),
                        value: _RemoveAction.collection,
                        child: Text(context.l10n.detailRemoveFromCollection),
                      ),
                    if (_onWishlist)
                      PopupMenuItem(
                        key: Key('remove-from-wishlist-item'),
                        value: _RemoveAction.wishlist,
                        child: Text(context.l10n.detailRemoveFromWishlist),
                      ),
                  ],
                ),
              ]
            : null,
      ),
      body: switch (state) {
        _Loading() => _SkeletonBody(
          artist: widget.initialArtist,
          title: widget.initialTitle,
        ),
        _DetailError(:final error) => _ErrorBody(
          error: error,
          onRetry: _isRetriable(error) ? _retry : null,
        ),
        _Loaded(:final detail) => RefreshIndicator(
          onRefresh: _refresh,
          child: _DetailBody(detail: detail),
        ),
        _CachedLoaded(:final metadata) => RefreshIndicator(
          onRefresh: _refresh,
          child: _CachedDetailBody(
            metadata: metadata,
            thumbnailRepository: widget.thumbnailRepository,
          ),
        ),
      },
      bottomNavigationBar: (state is _Loaded || state is _CachedLoaded)
          ? _AddActionsBar(
              collectionState: _addState,
              wishlistState: _addWishlistState,
              onAddCollection: _handleAdd,
              onAddToWishlist: _handleAddToWishlist,
            )
          : null,
    );
  }
}

// ---------------------------------------------------------------------------
// Add actions bar (collection + wishlist)
// ---------------------------------------------------------------------------

class _AddActionsBar extends StatelessWidget {
  const _AddActionsBar({
    required this.collectionState,
    required this.wishlistState,
    required this.onAddCollection,
    required this.onAddToWishlist,
  });

  final _AddState collectionState;
  final _AddState wishlistState;
  final VoidCallback onAddCollection;
  final VoidCallback onAddToWishlist;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: double.infinity,
              child: _buildCollectionButton(context),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: _buildWishlistButton(context),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCollectionButton(BuildContext context) {
    final Widget icon;
    final String label;
    final VoidCallback? onPressed;

    switch (collectionState) {
      case _AddState.idle:
        icon = const Icon(Icons.add);
        label = context.l10n.detailAddToCollection;
        onPressed = onAddCollection;
      case _AddState.adding:
        icon = const Icon(Icons.add);
        label = context.l10n.detailAdding;
        onPressed = null;
      case _AddState.added || _AddState.duplicate:
        icon = const Icon(Icons.check);
        label = context.l10n.detailInCollection;
        onPressed = null;
    }

    return FilledButton.icon(
      key: const Key('add-to-collection-button'),
      onPressed: onPressed,
      icon: icon,
      label: Text(label),
    );
  }

  Widget _buildWishlistButton(BuildContext context) {
    final Widget icon;
    final String label;
    final VoidCallback? onPressed;

    switch (wishlistState) {
      case _AddState.idle:
        icon = const Icon(Icons.bookmark_border);
        label = context.l10n.detailAddToWishlist;
        onPressed = onAddToWishlist;
      case _AddState.adding:
        icon = const Icon(Icons.bookmark_border);
        label = context.l10n.detailAdding;
        onPressed = null;
      case _AddState.added || _AddState.duplicate:
        icon = const Icon(Icons.bookmark);
        label = context.l10n.detailInWishlist;
        onPressed = null;
    }

    return OutlinedButton.icon(
      key: const Key('add-to-wishlist-button'),
      onPressed: onPressed,
      icon: icon,
      label: Text(label),
    );
  }
}

// ---------------------------------------------------------------------------
// Loading skeleton
// ---------------------------------------------------------------------------

class _SkeletonBody extends StatelessWidget {
  const _SkeletonBody({this.artist, this.title});

  final String? artist;
  final String? title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.surfaceContainerHighest;

    Widget block({double? width, required double height}) => Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(4),
      ),
    );

    final hasTitle = title != null && title!.isNotEmpty;
    final hasArtist = artist != null && artist!.isNotEmpty;

    return SingleChildScrollView(
      key: const Key('release-detail-loading'),
      physics: const NeverScrollableScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AspectRatio(aspectRatio: 1, child: ColoredBox(color: color)),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                hasTitle
                    ? Text(title!, style: theme.textTheme.headlineSmall)
                    : block(width: 200, height: 22),
                const SizedBox(height: 8),
                if (hasArtist)
                  Text(
                    artist!,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  )
                else
                  block(width: 130, height: 16),
              ],
            ),
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: List.generate(
                5,
                (_) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5),
                  child: Row(
                    children: [
                      block(width: 80, height: 12),
                      const SizedBox(width: 16),
                      Expanded(child: block(height: 12)),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: block(width: 80, height: 14),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: List.generate(
                4,
                (_) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5),
                  child: Row(
                    children: [
                      block(width: 28, height: 12),
                      const SizedBox(width: 12),
                      Expanded(child: block(height: 12)),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Error body
// ---------------------------------------------------------------------------

class _ErrorBody extends StatelessWidget {
  const _ErrorBody({required this.error, this.onRetry});

  final AppError error;
  final VoidCallback? onRetry;

  String _message(AppLocalizations l10n) => switch (error) {
    NoTokenError() => l10n.detailErrorNoToken,
    InvalidTokenError() => l10n.searchErrorInvalidToken,
    RateLimitedError() => l10n.searchErrorRateLimited,
    NetworkError() => l10n.detailErrorNetwork,
    StorageError() => l10n.searchErrorStorage,
    DiscogsUnavailableError() => l10n.searchErrorDiscogs,
    UnexpectedApiError() => l10n.searchErrorDiscogs,
  };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.error_outline, size: 56, color: theme.colorScheme.error),
            const SizedBox(height: 16),
            Text(
              _message(context.l10n),
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 24),
              RateLimitRetryButton(
                onRetry: onRetry!,
                isRateLimited: error is RateLimitedError,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Detail body
// ---------------------------------------------------------------------------

class _DetailBody extends StatelessWidget {
  const _DetailBody({required this.detail, this.localThumbnailPath});

  final ReleaseDetail detail;
  final String? localThumbnailPath;

  static const _kWideBreakpoint = 700.0;

  List<String> get _effectiveImageUrls => detail.imageUrls.isNotEmpty
      ? detail.imageUrls
      : (detail.coverUrl != null ? [detail.coverUrl!] : const []);

  Widget _buildCoverNarrow() {
    final urls = _effectiveImageUrls;
    if (urls.isEmpty && localThumbnailPath == null) {
      return const SizedBox.shrink();
    }
    return ReleaseImageGallery(
      imageUrls: urls,
      localThumbnailPath: localThumbnailPath,
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) =>
          constraints.maxWidth >= _kWideBreakpoint
          ? _buildWide(context)
          : _buildNarrow(context),
    );
  }

  Widget _buildNarrow(BuildContext context) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildCoverNarrow(),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: _TitleArtist(detail: detail),
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.all(16),
            child: _InfoRows(detail: detail),
          ),
          if (detail.tracklist.isNotEmpty)
            _TracklistSection(tracks: detail.tracklist),
          if (detail.notes != null && detail.notes!.isNotEmpty)
            _NotesSection(notes: detail.notes!),
          if (detail.identifiers.isNotEmpty)
            _IdentifiersSection(identifiers: detail.identifiers),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildWideCover(BuildContext context) {
    final urls = _effectiveImageUrls;
    if (urls.isNotEmpty || localThumbnailPath != null) {
      return ReleaseImageGallery(
        imageUrls: urls,
        localThumbnailPath: localThumbnailPath,
        borderRadius: BorderRadius.circular(8),
      );
    }
    final theme = Theme.of(context);
    return AspectRatio(
      aspectRatio: 1,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Icon(
            Icons.album,
            size: 72,
            color: theme.colorScheme.outlineVariant,
          ),
        ),
      ),
    );
  }

  Widget _buildWide(BuildContext context) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(24),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 300,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildWideCover(context),
                const SizedBox(height: 20),
                _TitleArtist(detail: detail),
                const SizedBox(height: 16),
                _InfoRows(detail: detail),
              ],
            ),
          ),
          const SizedBox(width: 32),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (detail.tracklist.isNotEmpty)
                  _TracklistSection(tracks: detail.tracklist),
                if (detail.notes != null && detail.notes!.isNotEmpty)
                  _NotesSection(notes: detail.notes!),
                if (detail.identifiers.isNotEmpty)
                  _IdentifiersSection(identifiers: detail.identifiers),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Cached detail body
// ---------------------------------------------------------------------------

class _CachedDetailBody extends StatelessWidget {
  const _CachedDetailBody({required this.metadata, this.thumbnailRepository});

  final CachedReleaseMetadata metadata;
  final ThumbnailRepository? thumbnailRepository;

  @override
  Widget build(BuildContext context) {
    final detail = releaseDetailFromCachedMetadata(metadata);
    if (thumbnailRepository == null) {
      return Column(
        children: [
          _CachedBanner(fetchedAt: metadata.fetchedAt),
          Expanded(child: _DetailBody(detail: detail)),
        ],
      );
    }
    return FutureBuilder<String?>(
      future: thumbnailRepository!.getLocalPath(metadata.discogsReleaseId),
      builder: (context, snapshot) => Column(
        children: [
          _CachedBanner(fetchedAt: metadata.fetchedAt),
          Expanded(
            child: _DetailBody(
              detail: detail,
              localThumbnailPath: snapshot.data,
            ),
          ),
        ],
      ),
    );
  }
}

class _CachedBanner extends StatelessWidget {
  const _CachedBanner({required this.fetchedAt});

  final DateTime fetchedAt;

  static const _kStaleDays = 30;

  bool get _isStale =>
      DateTime.now().difference(fetchedAt).inDays >= _kStaleDays;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final stale = _isStale;
    final bgColor = stale
        ? theme.colorScheme.errorContainer
        : theme.colorScheme.secondaryContainer;
    final fgColor = stale
        ? theme.colorScheme.onErrorContainer
        : theme.colorScheme.onSecondaryContainer;
    return ColoredBox(
      color: bgColor,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          children: [
            Icon(
              stale ? Icons.warning_amber_rounded : Icons.offline_pin_outlined,
              key: stale ? const Key('cached-banner-stale') : null,
              size: 16,
              color: fgColor,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                context.l10n.detailCachedBanner(
                  formatDate(fetchedAt, Localizations.localeOf(context)),
                ),
                style: theme.textTheme.labelSmall?.copyWith(color: fgColor),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Shared sub-widgets
// ---------------------------------------------------------------------------

class _TitleArtist extends StatelessWidget {
  const _TitleArtist({required this.detail});

  final ReleaseDetail detail;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          detail.title.isEmpty ? context.l10n.untitled : detail.title,
          style: theme.textTheme.headlineSmall,
        ),
        if ((detail.displayArtist ?? detail.artist).isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(
            detail.displayArtist ?? detail.artist,
            style: theme.textTheme.titleMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ],
    );
  }
}

class _InfoRows extends StatelessWidget {
  const _InfoRows({required this.detail});

  final ReleaseDetail detail;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (detail.label.isNotEmpty)
          _LabelInfoRow(label: detail.label, catno: detail.catno),
        if (detail.format.isNotEmpty)
          _InfoRow(context.l10n.filterFormat, detail.format),
        if (detail.country.isNotEmpty)
          _InfoRow(context.l10n.detailCountry, detail.country),
        if (detail.year != null)
          _InfoRow(context.l10n.detailReleased, '${detail.year}'),
        if (detail.genres.isNotEmpty)
          _InfoRow(context.l10n.filterGenre, detail.genres.join(', ')),
        if (detail.styles.isNotEmpty)
          _InfoRow(context.l10n.filterStyle, detail.styles.join(', ')),
        _InfoRow(context.l10n.detailDiscogsId, '#${detail.id}'),
      ],
    );
  }
}

class _TracklistSection extends StatelessWidget {
  const _TracklistSection({required this.tracks});

  final List<ReleaseTrack> tracks;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Divider(height: 1),
        _SectionHeader(context.l10n.detailTracklist),
        ...tracks.map((t) => _TrackRow(track: t)),
        const SizedBox(height: 8),
      ],
    );
  }
}

class _NotesSection extends StatelessWidget {
  const _NotesSection({required this.notes});

  final String notes;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Divider(height: 1),
        _SectionHeader(context.l10n.detailNotes),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: Text(notes, style: Theme.of(context).textTheme.bodyMedium),
        ),
      ],
    );
  }
}

class _IdentifiersSection extends StatelessWidget {
  const _IdentifiersSection({required this.identifiers});

  final List<ReleaseIdentifier> identifiers;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Divider(height: 1),
        _SectionHeader(context.l10n.detailIdentifiers),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: Column(
            children: identifiers
                .map((i) => _InfoRow(i.type, i.value))
                .toList(),
          ),
        ),
      ],
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        title,
        style: theme.textTheme.titleSmall?.copyWith(
          color: theme.colorScheme.primary,
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 88,
            child: Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          Expanded(child: Text(value, style: theme.textTheme.bodyMedium)),
        ],
      ),
    );
  }
}

/// The Label info row, with the label name as a link to all its releases
/// (US-134). Only the name is the search term; the catalogue number stays
/// plain text after it.
class _LabelInfoRow extends StatelessWidget {
  const _LabelInfoRow({required this.label, required this.catno});

  final String label;
  final String catno;

  /// Shows every release of [label] in the Search tab, newest first. `go`
  /// (not `push`) replaces the search branch's stack, so a pushed detail is
  /// popped instead of piling up; on a wide layout, where this detail is
  /// embedded in the search screen, it just hands over the new search. The
  /// full name is the search term: a Discogs suffix like "(2)" narrows the
  /// match to that exact label.
  void _openLabel(BuildContext context) {
    context.go(
      AppRoutes.search,
      extra: SearchRequest(
        query: label,
        filter: SearchFilter.label,
        sort: SearchSort.newestFirst,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final link = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.primary,
      decoration: TextDecoration.underline,
      decorationColor: theme.colorScheme.primary,
    );
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: 88,
          child: Text(
            context.l10n.filterLabel,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        Expanded(
          child: Semantics(
            button: true,
            label: context.l10n.detailShowReleasesOf(label),
            excludeSemantics: true,
            child: InkWell(
              key: const Key('release-label-link'),
              onTap: () => _openLabel(context),
              borderRadius: BorderRadius.circular(4),
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 48),
                child: Row(
                  children: [
                    Flexible(
                      child: Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(text: label, style: link),
                            if (catno.isNotEmpty)
                              TextSpan(
                                text: ' — $catno',
                                style: theme.textTheme.bodyMedium,
                              ),
                          ],
                        ),
                      ),
                    ),
                    Icon(
                      Icons.chevron_right,
                      size: 20,
                      color: theme.colorScheme.primary,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _TrackRow extends StatelessWidget {
  const _TrackRow({required this.track});

  final ReleaseTrack track;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Row(
        children: [
          SizedBox(
            width: 40,
            child: Text(
              track.position,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          Expanded(child: Text(track.title, style: theme.textTheme.bodyMedium)),
          if (track.duration.isNotEmpty)
            Text(
              track.duration,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
        ],
      ),
    );
  }
}
