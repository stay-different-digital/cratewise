import 'dart:io';

import 'package:material_ui/material_ui.dart';

import 'package:uuid/uuid.dart';

import '../../application/services/discogs_release_detail_service.dart';
import '../../application/services/thumbnail_cache_service.dart';
import '../../domain/models/collection_item.dart';
import '../../domain/models/pending_discogs_deletion.dart';
import '../../domain/models/release_detail.dart';
import '../../domain/repositories/cached_release_metadata_repository.dart';
import '../../domain/repositories/collection_repository.dart';
import '../../domain/repositories/pending_discogs_deletion_repository.dart';
import '../../domain/repositories/thumbnail_repository.dart';
import '../widgets/filter_sheet_parts.dart';
import '../../app/app_repositories.dart';
import '../../infrastructure/local_database/local_thumbnail_repository.dart';
import '../../shared/route_observer.dart';
import '../../shared/utils/date_format_utils.dart';
import '../widgets/release_details_sections.dart';
import '../widgets/release_image_gallery.dart';
import '../../app/localization_delegates.dart';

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
  const _Loaded(this.item);
  final CollectionItem item;
}

class _NotFound extends _DetailState {
  const _NotFound();
}

class _DetailError extends _DetailState {
  const _DetailError();
}

// ---------------------------------------------------------------------------
// Actions
// ---------------------------------------------------------------------------

enum _OverflowAction { remove }

// ---------------------------------------------------------------------------
// Screen
// ---------------------------------------------------------------------------

class CollectionDetailScreen extends StatefulWidget {
  const CollectionDetailScreen({
    super.key,
    required this.itemId,
    this.repository,
    this.thumbnailRepository,
    this.releaseDetailService,
    this.cacheRepository,
    this.thumbnailCacheService,
    this.deletionRepository,
  });

  final String itemId;
  final CollectionRepository? repository;
  final ThumbnailRepository? thumbnailRepository;
  final DiscogsReleaseDetailService? releaseDetailService;
  final CachedReleaseMetadataRepository? cacheRepository;
  final ThumbnailCacheService? thumbnailCacheService;
  final PendingDiscogsDeletionRepository? deletionRepository;

  @override
  State<CollectionDetailScreen> createState() => _CollectionDetailScreenState();
}

class _CollectionDetailScreenState extends State<CollectionDetailScreen>
    with RouteAware {
  late final CollectionRepository _repository;
  late final ThumbnailRepository _thumbnailRepository;
  late final ThumbnailCacheService _thumbnailCacheService;
  bool _ownsThumbService = false;
  CachedReleaseMetadataRepository? _cacheRepository;
  DiscogsReleaseDetailService? _detailService;
  PendingDiscogsDeletionRepository? _deletionRepository;
  _DetailState _state = const _Loading();
  ReleaseDetail? _releaseDetail;

  @override
  void initState() {
    super.initState();
    _thumbnailRepository =
        widget.thumbnailRepository ?? LocalThumbnailRepository();
    _ownsThumbService = widget.thumbnailCacheService == null;
    _thumbnailCacheService =
        widget.thumbnailCacheService ??
        ThumbnailCacheService(repository: _thumbnailRepository);
    if (widget.repository != null) {
      _repository = widget.repository!;
      _cacheRepository = widget.cacheRepository;
      _detailService = widget.releaseDetailService;
      _deletionRepository = widget.deletionRepository;
    } else {
      final repos = AppRepositoriesScope.of(context);
      _repository = repos.collection;
      _cacheRepository = widget.cacheRepository ?? repos.cachedRelease;
      _detailService =
          widget.releaseDetailService ??
          DiscogsReleaseDetailService(cacheRepository: _cacheRepository);
      _deletionRepository = widget.deletionRepository ?? repos.pendingDeletion;
    }
    _load();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context);
    if (route != null) appRouteObserver.subscribe(this, route);
  }

  @override
  void didPopNext() => _refresh();

  Future<void> _load() async {
    setState(() => _state = const _Loading());
    try {
      final item = await _repository.getById(widget.itemId);
      if (!mounted) return;
      setState(() => _state = item != null ? _Loaded(item) : const _NotFound());
      if (item != null) _loadReleaseDetail(item.discogsReleaseId);
    } catch (_) {
      if (!mounted) return;
      setState(() => _state = const _DetailError());
    }
  }

  /// Loads Discogs release details (label, genres, tracklist, …) for the
  /// item via the standard cache-first path. Null result (offline + never
  /// cached, or no token) leaves the plain local view unchanged.
  Future<void> _loadReleaseDetail(int releaseId) async {
    if (_releaseDetail?.id == releaseId) return;
    final detail = await _detailService?.getCachedOrFetch(releaseId);
    if (!mounted || detail == null) return;
    setState(() => _releaseDetail = detail);
  }

  Future<void> _refresh() async {
    try {
      final item = await _repository.getById(widget.itemId);
      if (!mounted) return;
      setState(() => _state = item != null ? _Loaded(item) : const _NotFound());
      if (item != null) _loadReleaseDetail(item.discogsReleaseId);
    } catch (_) {
      if (!mounted) return;
      if (_state is _Loaded) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.detailRefreshFailed)),
        );
      } else {
        setState(() => _state = const _DetailError());
      }
    }
  }

  @override
  void dispose() {
    appRouteObserver.unsubscribe(this);
    if (_ownsThumbService) _thumbnailCacheService.close();
    super.dispose();
  }

  Future<void> _showEditTagsSheet(CollectionItem item) async {
    final updated = await showModalBottomSheet<CollectionItem>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _EditTagsSheet(item: item, repository: _repository),
    );
    if (updated != null && mounted) {
      setState(() => _state = _Loaded(updated));
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l10n.detailTagsSaved)));
    }
  }

  Future<void> _showEditNotesSheet(CollectionItem item) async {
    final updated = await showModalBottomSheet<CollectionItem>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _EditNotesSheet(item: item, repository: _repository),
    );
    if (updated != null && mounted) {
      setState(() => _state = _Loaded(updated));
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l10n.detailNotesSaved)));
    }
  }

  Future<void> _confirmRemove(CollectionItem item) async {
    // Only collection items we hold a Discogs instance id for can be removed
    // from Discogs; for those, offer opt-in propagation (US-72).
    final canRemoveFromDiscogs =
        _deletionRepository != null && item.discogsInstanceId != null;
    var alsoFromDiscogs = false;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocalState) => AlertDialog(
          title: Text(context.l10n.detailRemoveCollectionTitle),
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
      await _removeItem(item, alsoFromDiscogs: alsoFromDiscogs);
    }
  }

  Future<void> _removeItem(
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
      await _repository.remove(item.id);
      if (!mounted) return;
      Navigator.of(context).pop();
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l10n.detailRemoveFailed)));
    }
  }

  Future<void> _showEditStorageLocationSheet(CollectionItem item) async {
    final updated = await showModalBottomSheet<CollectionItem>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) =>
          _EditStorageLocationSheet(item: item, repository: _repository),
    );
    if (updated != null && mounted) {
      setState(() => _state = _Loaded(updated));
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l10n.detailStorageSaved)));
    }
  }

  Future<void> _showEditConditionsSheet(CollectionItem item) async {
    final updated = await showModalBottomSheet<CollectionItem>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _EditConditionsSheet(item: item, repository: _repository),
    );
    if (updated != null && mounted) {
      setState(() => _state = _Loaded(updated));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.detailConditionsSaved)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = _state;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          state is _Loaded
              ? state.item.title
              : context.l10n.detailCollectionItemTitle,
        ),
        actions: state is _Loaded
            ? [
                IconButton(
                  key: const Key('edit-conditions-button'),
                  icon: const Icon(Icons.edit_outlined),
                  tooltip: context.l10n.detailEditConditions,
                  onPressed: () => _showEditConditionsSheet(state.item),
                ),
                IconButton(
                  key: const Key('edit-notes-button'),
                  icon: const Icon(Icons.edit_note),
                  tooltip: context.l10n.detailEditNotes,
                  onPressed: () => _showEditNotesSheet(state.item),
                ),
                IconButton(
                  key: const Key('edit-tags-button'),
                  icon: const Icon(Icons.label_outlined),
                  tooltip: context.l10n.detailEditTags,
                  onPressed: () => _showEditTagsSheet(state.item),
                ),
                IconButton(
                  key: const Key('edit-storage-location-button'),
                  icon: const Icon(Icons.inventory_2_outlined),
                  tooltip: context.l10n.detailEditStorage,
                  onPressed: () => _showEditStorageLocationSheet(state.item),
                ),
                PopupMenuButton<_OverflowAction>(
                  key: const Key('detail-overflow-menu'),
                  onSelected: (action) {
                    switch (action) {
                      case _OverflowAction.remove:
                        _confirmRemove(state.item);
                    }
                  },
                  itemBuilder: (_) => [
                    PopupMenuItem(
                      value: _OverflowAction.remove,
                      child: Text(context.l10n.detailRemoveFromCratewise),
                    ),
                  ],
                ),
              ]
            : null,
      ),
      body: switch (state) {
        _Loading() => const Center(
          key: Key('collection-detail-loading'),
          child: CircularProgressIndicator(),
        ),
        _Loaded(:final item) => RefreshIndicator(
          onRefresh: _refresh,
          child: _CollectionDetailBody(
            item: item,
            releaseDetail: _releaseDetail,
            thumbnailCacheService: _thumbnailCacheService,
          ),
        ),
        _NotFound() => const _NotFoundBody(),
        _DetailError() => _ErrorBody(onRetry: _load),
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Edit conditions sheet
// ---------------------------------------------------------------------------

class _EditConditionsSheet extends StatefulWidget {
  const _EditConditionsSheet({required this.item, required this.repository});

  final CollectionItem item;
  final CollectionRepository repository;

  @override
  State<_EditConditionsSheet> createState() => _EditConditionsSheetState();
}

class _EditConditionsSheetState extends State<_EditConditionsSheet> {
  late RecordCondition _media;
  late RecordCondition _sleeve;
  bool _saving = false;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _media = widget.item.mediaCondition;
    _sleeve = widget.item.sleeveCondition;
  }

  Future<void> _save() async {
    setState(() {
      _saving = true;
      _hasError = false;
    });
    try {
      final updated = widget.item.copyWith(
        mediaCondition: _media,
        sleeveCondition: _sleeve,
        updatedAt: DateTime.now(),
      );
      await widget.repository.update(updated);
      if (!mounted) return;
      Navigator.of(context).pop(updated);
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _saving = false;
        _hasError = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(16, 24, 16, 24 + bottomInset),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            context.l10n.detailEditConditions,
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: 24),
          DropdownButtonFormField<RecordCondition>(
            key: const Key('media-condition-dropdown'),
            initialValue: _media,
            decoration: InputDecoration(
              labelText: context.l10n.filterMediaCondition,
            ),
            items: RecordCondition.values
                .map((c) => DropdownMenuItem(value: c, child: Text(c.label)))
                .toList(),
            onChanged: _saving
                ? null
                : (v) {
                    if (v != null) setState(() => _media = v);
                  },
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<RecordCondition>(
            key: const Key('sleeve-condition-dropdown'),
            initialValue: _sleeve,
            decoration: InputDecoration(
              labelText: context.l10n.filterSleeveCondition,
            ),
            items: RecordCondition.values
                .map((c) => DropdownMenuItem(value: c, child: Text(c.label)))
                .toList(),
            onChanged: _saving
                ? null
                : (v) {
                    if (v != null) setState(() => _sleeve = v);
                  },
          ),
          if (_hasError) ...[
            const SizedBox(height: 12),
            Text(
              context.l10n.detailConditionsSaveFailed,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.error,
              ),
            ),
          ],
          const SizedBox(height: 24),
          FilledButton(
            key: const Key('save-conditions-button'),
            onPressed: _saving ? null : _save,
            child: _saving
                ? const SizedBox.square(
                    dimension: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(context.l10n.actionSave),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Edit storage location sheet
// ---------------------------------------------------------------------------

class _EditStorageLocationSheet extends StatefulWidget {
  const _EditStorageLocationSheet({
    required this.item,
    required this.repository,
  });

  final CollectionItem item;
  final CollectionRepository repository;

  @override
  State<_EditStorageLocationSheet> createState() =>
      _EditStorageLocationSheetState();
}

class _EditStorageLocationSheetState extends State<_EditStorageLocationSheet> {
  late final TextEditingController _controller;
  bool _saving = false;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(
      text: widget.item.storageLocation ?? '',
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() {
      _saving = true;
      _hasError = false;
    });
    try {
      final text = _controller.text.trim();
      final updated = widget.item.copyWith(
        storageLocation: text,
        updatedAt: DateTime.now(),
      );
      await widget.repository.update(updated);
      if (!mounted) return;
      Navigator.of(context).pop(updated);
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _saving = false;
        _hasError = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(16, 24, 16, 24 + bottomInset),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            context.l10n.detailEditStorage,
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: 24),
          TextFormField(
            key: const Key('storage-location-text-field'),
            controller: _controller,
            enabled: !_saving,
            textCapitalization: TextCapitalization.words,
            decoration: InputDecoration(
              labelText: context.l10n.filterStorageLocation,
            ),
            onFieldSubmitted: (_) => _save(),
          ),
          if (_hasError) ...[
            const SizedBox(height: 12),
            Text(
              context.l10n.detailStorageSaveFailed,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.error,
              ),
            ),
          ],
          const SizedBox(height: 24),
          FilledButton(
            key: const Key('save-storage-location-button'),
            onPressed: _saving ? null : _save,
            child: _saving
                ? const SizedBox.square(
                    dimension: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(context.l10n.actionSave),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Edit tags sheet
// ---------------------------------------------------------------------------

class _EditTagsSheet extends StatefulWidget {
  const _EditTagsSheet({required this.item, required this.repository});

  final CollectionItem item;
  final CollectionRepository repository;

  @override
  State<_EditTagsSheet> createState() => _EditTagsSheetState();
}

class _EditTagsSheetState extends State<_EditTagsSheet> {
  late List<String> _tags;
  late final TextEditingController _tagController;
  bool _saving = false;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _tags = List<String>.from(widget.item.tags);
    _tagController = TextEditingController();
  }

  @override
  void dispose() {
    _tagController.dispose();
    super.dispose();
  }

  void _addTag() {
    final tag = _tagController.text.trim();
    if (tag.isEmpty) return;
    if (_tags.any((t) => t.toLowerCase() == tag.toLowerCase())) return;
    setState(() {
      _tags.add(tag);
      _tagController.clear();
    });
  }

  void _removeTag(String tag) {
    setState(() => _tags.remove(tag));
  }

  Future<void> _save() async {
    setState(() {
      _saving = true;
      _hasError = false;
    });
    try {
      final updated = widget.item.copyWith(
        tags: List<String>.from(_tags),
        updatedAt: DateTime.now(),
      );
      await widget.repository.update(updated);
      if (!mounted) return;
      Navigator.of(context).pop(updated);
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _saving = false;
        _hasError = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(16, 24, 16, 24 + bottomInset),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(context.l10n.detailEditTags, style: theme.textTheme.titleLarge),
          const SizedBox(height: 24),
          if (_tags.isNotEmpty) ...[
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: [
                for (final tag in _tags)
                  InputChip(
                    key: Key('tag-chip-$tag'),
                    label: Text(tag),
                    deleteIcon: const Icon(Icons.close, size: 18),
                    onDeleted: _saving ? null : () => _removeTag(tag),
                  ),
              ],
            ),
            const SizedBox(height: 16),
          ],
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: TextFormField(
                  key: const Key('tag-input-field'),
                  controller: _tagController,
                  enabled: !_saving,
                  textCapitalization: TextCapitalization.none,
                  decoration: InputDecoration(
                    labelText: context.l10n.detailAddTagHint,
                  ),
                  onFieldSubmitted: (_) => _addTag(),
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                key: const Key('add-tag-button'),
                icon: const Icon(Icons.add),
                tooltip: context.l10n.detailAddTag,
                onPressed: _saving ? null : _addTag,
              ),
            ],
          ),
          if (_hasError) ...[
            const SizedBox(height: 12),
            Text(
              context.l10n.detailTagsSaveFailed,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.error,
              ),
            ),
          ],
          const SizedBox(height: 24),
          FilledButton(
            key: const Key('save-tags-button'),
            onPressed: _saving ? null : _save,
            child: _saving
                ? const SizedBox.square(
                    dimension: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(context.l10n.actionSave),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Edit notes sheet
// ---------------------------------------------------------------------------

class _EditNotesSheet extends StatefulWidget {
  const _EditNotesSheet({required this.item, required this.repository});

  final CollectionItem item;
  final CollectionRepository repository;

  @override
  State<_EditNotesSheet> createState() => _EditNotesSheetState();
}

class _EditNotesSheetState extends State<_EditNotesSheet> {
  late final TextEditingController _controller;
  bool _saving = false;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.item.notes ?? '');
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() {
      _saving = true;
      _hasError = false;
    });
    try {
      final text = _controller.text.trim();
      final updated = widget.item.copyWith(
        notes: text,
        updatedAt: DateTime.now(),
      );
      await widget.repository.update(updated);
      if (!mounted) return;
      Navigator.of(context).pop(updated);
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _saving = false;
        _hasError = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(16, 24, 16, 24 + bottomInset),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(context.l10n.detailEditNotes, style: theme.textTheme.titleLarge),
          const SizedBox(height: 24),
          TextFormField(
            key: const Key('notes-text-field'),
            controller: _controller,
            enabled: !_saving,
            minLines: 3,
            maxLines: 8,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(
              labelText: context.l10n.detailPersonalNotes,
              alignLabelWithHint: true,
            ),
          ),
          if (_hasError) ...[
            const SizedBox(height: 12),
            Text(
              context.l10n.detailNotesSaveFailed,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.error,
              ),
            ),
          ],
          const SizedBox(height: 24),
          FilledButton(
            key: const Key('save-notes-button'),
            onPressed: _saving ? null : _save,
            child: _saving
                ? const SizedBox.square(
                    dimension: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(context.l10n.actionSave),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Detail body
// ---------------------------------------------------------------------------

class _CollectionDetailBody extends StatelessWidget {
  const _CollectionDetailBody({
    required this.item,
    required this.thumbnailCacheService,
    this.releaseDetail,
  });

  final CollectionItem item;
  final ReleaseDetail? releaseDetail;
  final ThumbnailCacheService thumbnailCacheService;

  String? get _coverUrl => item.coverUrl ?? releaseDetail?.coverUrl;

  Widget _imageWidget(BorderRadius borderRadius) {
    final urls = releaseDetail?.imageUrls ?? const [];
    if (urls.isNotEmpty) {
      return ReleaseImageGallery(imageUrls: urls, borderRadius: borderRadius);
    }
    return _CachedCoverImage(
      releaseId: item.discogsReleaseId,
      coverUrl: _coverUrl,
      borderRadius: borderRadius,
      thumbnailCacheService: thumbnailCacheService,
    );
  }

  static const _kWideBreakpoint = 700.0;

  bool get _hasReleaseNotes =>
      releaseDetail?.notes != null && releaseDetail!.notes!.trim().isNotEmpty;

  bool get _hasTracklist => releaseDetail?.tracklist.isNotEmpty ?? false;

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
    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _imageWidget(BorderRadius.zero),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: _TitleArtist(item: item),
            ),
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.all(16),
              child: _InfoRows(item: item, detail: releaseDetail),
            ),
            if (item.notes != null && item.notes!.isNotEmpty)
              _NotesSection(notes: item.notes!),
            if (item.tags.isNotEmpty) _TagsSection(tags: item.tags),
            if (_hasTracklist)
              ReleaseTracklistSection(tracks: releaseDetail!.tracklist),
            if (_hasReleaseNotes)
              ReleaseNotesSection(notes: releaseDetail!.notes!),
            _HistorySection(item: item),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildWide(BuildContext context) {
    return SafeArea(
      top: false,
      child: SingleChildScrollView(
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
                  _imageWidget(BorderRadius.circular(8)),
                  const SizedBox(height: 20),
                  _TitleArtist(item: item),
                  const SizedBox(height: 16),
                  _InfoRows(item: item, detail: releaseDetail),
                ],
              ),
            ),
            const SizedBox(width: 32),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (item.notes != null && item.notes!.isNotEmpty)
                    _NotesSection(notes: item.notes!),
                  if (item.tags.isNotEmpty) _TagsSection(tags: item.tags),
                  if (_hasTracklist)
                    ReleaseTracklistSection(tracks: releaseDetail!.tracklist),
                  if (_hasReleaseNotes)
                    ReleaseNotesSection(notes: releaseDetail!.notes!),
                  _HistorySection(item: item),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _coverPlaceholder(BuildContext context, ThemeData theme) => Semantics(
  label: context.l10n.noCoverImage,
  child: ColoredBox(
    color: theme.colorScheme.surfaceContainerHighest,
    child: Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.album, size: 72, color: theme.colorScheme.outlineVariant),
          const SizedBox(height: 8),
          Text(
            context.l10n.filterNoCover,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.outlineVariant,
            ),
          ),
        ],
      ),
    ),
  ),
);

// ---------------------------------------------------------------------------
// Sub-widgets
// ---------------------------------------------------------------------------

class _CachedCoverImage extends StatefulWidget {
  const _CachedCoverImage({
    required this.releaseId,
    required this.borderRadius,
    required this.thumbnailCacheService,
    this.coverUrl,
  });

  final int releaseId;
  final BorderRadius borderRadius;

  /// Source URL for the cover. Used only when no thumbnail is cached yet;
  /// the download is cached for offline use afterwards (US-75).
  final String? coverUrl;
  final ThumbnailCacheService thumbnailCacheService;

  @override
  State<_CachedCoverImage> createState() => _CachedCoverImageState();
}

class _CachedCoverImageState extends State<_CachedCoverImage> {
  late Future<String?> _pathFuture;

  @override
  void initState() {
    super.initState();
    _pathFuture = _resolve();
  }

  @override
  void didUpdateWidget(_CachedCoverImage oldWidget) {
    super.didUpdateWidget(oldWidget);
    // The release details (US-74) can arrive after first build and supply a
    // cover URL the local item lacks — re-resolve when that happens.
    if (oldWidget.coverUrl != widget.coverUrl ||
        oldWidget.releaseId != widget.releaseId) {
      setState(() {
        _pathFuture = _resolve();
      });
    }
  }

  Future<String?> _resolve() => widget.thumbnailCacheService.getOrFetch(
    widget.releaseId,
    widget.coverUrl,
  );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AspectRatio(
      aspectRatio: 1,
      child: ClipRRect(
        borderRadius: widget.borderRadius,
        child: FutureBuilder<String?>(
          future: _pathFuture,
          builder: (_, snapshot) {
            final path = snapshot.data;
            if (path != null) {
              return Image.file(
                File(path),
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => _coverPlaceholder(context, theme),
              );
            }
            return _coverPlaceholder(context, theme);
          },
        ),
      ),
    );
  }
}

class _TitleArtist extends StatelessWidget {
  const _TitleArtist({required this.item});

  final CollectionItem item;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          item.title.isEmpty ? context.l10n.untitled : item.title,
          style: theme.textTheme.headlineSmall,
        ),
        if (item.artist.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(
            item.artist,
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
  const _InfoRows({required this.item, this.detail});

  final CollectionItem item;

  /// Discogs release details. Preferred over the local item's sparse fields
  /// when available (imported items have no label/format/country locally).
  final ReleaseDetail? detail;

  String? _firstNonEmpty(String? a, String? b) {
    if (a != null && a.trim().isNotEmpty) return a;
    if (b != null && b.trim().isNotEmpty) return b;
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final label = _firstNonEmpty(detail?.label, item.label);
    final catno = _firstNonEmpty(detail?.catno, item.catno);
    final String? labelCatno;
    if (label != null && catno != null) {
      labelCatno = '$label — $catno';
    } else {
      labelCatno = label ?? catno;
    }

    final format = _firstNonEmpty(detail?.format, item.format);
    final country = _firstNonEmpty(detail?.country, item.country);
    final year = detail?.year ?? item.year;
    final genres = detail?.genres ?? const <String>[];
    final styles = detail?.styles ?? const <String>[];

    return Column(
      children: [
        if (labelCatno != null) _InfoRow(context.l10n.filterLabel, labelCatno),
        if (format != null) _InfoRow(context.l10n.filterFormat, format),
        if (country != null) _InfoRow(context.l10n.detailCountry, country),
        if (year != null) _InfoRow(context.l10n.detailReleased, '$year'),
        if (genres.isNotEmpty)
          _InfoRow(context.l10n.filterGenre, genres.join(', ')),
        if (styles.isNotEmpty)
          _InfoRow(context.l10n.filterStyle, styles.join(', ')),
        if (item.discogsReleaseId > 0)
          _InfoRow(context.l10n.detailDiscogsId, '${item.discogsReleaseId}'),
        _InfoRow(context.l10n.detailMedia, item.mediaCondition.label),
        _InfoRow(context.l10n.detailSleeve, item.sleeveCondition.label),
        if (item.storageLocation != null && item.storageLocation!.isNotEmpty)
          _InfoRow(context.l10n.detailLocation, item.storageLocation!),
        _InfoRow(
          context.l10n.detailStatus,
          syncStatusLabel(context.l10n, item.syncStatus),
        ),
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

class _TagsSection extends StatelessWidget {
  const _TagsSection({required this.tags});

  final List<String> tags;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Divider(height: 1),
        _SectionHeader(context.l10n.detailTags),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: Wrap(
            spacing: 8,
            runSpacing: 4,
            children: tags.map((t) => Chip(label: Text(t))).toList(),
          ),
        ),
      ],
    );
  }
}

class _HistorySection extends StatelessWidget {
  const _HistorySection({required this.item});

  final CollectionItem item;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Divider(height: 1),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _InfoRow(
                context.l10n.detailAdded,
                formatDate(item.createdAt, locale),
              ),
              _InfoRow(
                context.l10n.detailUpdated,
                formatDate(item.updatedAt, locale),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Error/empty states
// ---------------------------------------------------------------------------

class _NotFoundBody extends StatelessWidget {
  const _NotFoundBody();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.search_off,
              size: 56,
              color: theme.colorScheme.outlineVariant,
            ),
            const SizedBox(height: 16),
            Text(
              context.l10n.detailNotFound,
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              context.l10n.detailNotFoundBody,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ErrorBody extends StatelessWidget {
  const _ErrorBody({required this.onRetry});

  final VoidCallback onRetry;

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
              context.l10n.detailLoadFailed,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 16),
            FilledButton.tonal(
              onPressed: onRetry,
              child: Text(context.l10n.actionRetry),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Shared primitive widgets
// ---------------------------------------------------------------------------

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
            width: 80,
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

// ---------------------------------------------------------------------------
// Helpers
// ---------------------------------------------------------------------------
