import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/app_repositories.dart';
import '../../app/router.dart';
import '../../application/services/ignored_duplicates_service.dart';
import '../../domain/models/collection_item.dart';
import '../../domain/models/duplicate_group.dart';
import '../../domain/models/wishlist_item.dart';
import '../../domain/repositories/collection_repository.dart';
import '../../domain/repositories/wishlist_repository.dart';
import '../../shared/errors/app_error.dart';
import '../../app/localization_delegates.dart';
import '../../l10n/app_localizations.dart';
import '../widgets/filter_sheet_parts.dart';

/// US-120: read-only review of possible duplicates in collection and
/// wishlist. Nothing is merged or deleted here; the user opens an item and
/// deletes it there, or marks the group as "keep as multiple copies".
class DuplicatesScreen extends StatefulWidget {
  const DuplicatesScreen({
    super.key,
    this.collectionRepository,
    this.wishlistRepository,
    this.ignoredService,
  });

  final CollectionRepository? collectionRepository;
  final WishlistRepository? wishlistRepository;
  final IgnoredDuplicatesService? ignoredService;

  @override
  State<DuplicatesScreen> createState() => _DuplicatesScreenState();
}

typedef _Groups = ({
  List<DuplicateGroup<CollectionItem>> collection,
  List<DuplicateGroup<WishlistItem>> wishlist,
});

class _DuplicatesScreenState extends State<DuplicatesScreen> {
  Future<_Groups>? _future;

  IgnoredDuplicatesService get _ignored =>
      widget.ignoredService ?? const IgnoredDuplicatesService();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _future ??= _load();
  }

  Future<_Groups> _load() async {
    final repos = AppRepositoriesScope.maybeOf(context);
    final collection = widget.collectionRepository ?? repos!.collection;
    final wishlist = widget.wishlistRepository ?? repos!.wishlist;
    final ignored = await _ignored.load();
    return (
      collection: findCollectionDuplicates(
        await collection.getAll(),
        ignoredKeys: ignored,
      ),
      wishlist: findWishlistDuplicates(
        await wishlist.getAll(),
        ignoredKeys: ignored,
      ),
    );
  }

  void _reload() {
    final future = _load();
    setState(() {
      _future = future;
    });
  }

  Future<void> _keep(String key) async {
    try {
      await _ignored.ignore(key);
    } catch (e, st) {
      logSwallowed(e, st, 'DuplicatesScreen');
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(context.l10n.dupSaveFailed)));
      }
      return;
    }
    if (mounted) _reload();
  }

  Future<void> _open(String path) async {
    await context.push(path);
    // The user may have deleted an item on the detail screen.
    if (mounted) _reload();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.settingsDuplicates)),
      body: FutureBuilder<_Groups>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text(context.l10n.dupLoadFailed));
          }
          final groups = snapshot.data;
          if (groups == null) {
            return const Center(child: CircularProgressIndicator());
          }
          if (groups.collection.isEmpty && groups.wishlist.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Text(context.l10n.dupNone),
              ),
            );
          }
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              if (groups.collection.isNotEmpty) ...[
                _header(context, context.l10n.navCollection),
                for (final g in groups.collection)
                  _GroupCard(
                    group: g,
                    onKeep: () => _keep(g.key),
                    children: [
                      for (final i in g.items)
                        _ItemTile(
                          title: '${i.artist} – ${i.title}',
                          details: _collectionDetails(context.l10n, i),
                          onTap: () => _open(AppRoutes.collectionDetail(i.id)),
                        ),
                    ],
                  ),
              ],
              if (groups.wishlist.isNotEmpty) ...[
                _header(context, context.l10n.navWishlist),
                for (final g in groups.wishlist)
                  _GroupCard(
                    group: g,
                    onKeep: () => _keep(g.key),
                    children: [
                      for (final i in g.items)
                        _ItemTile(
                          title: '${i.artist} – ${i.title}',
                          details: _wishlistDetails(context.l10n, i),
                          onTap: () => _open(AppRoutes.wishlistDetail(i.id)),
                        ),
                    ],
                  ),
              ],
            ],
          );
        },
      ),
    );
  }

  Widget _header(BuildContext context, String text) => Padding(
    padding: const EdgeInsets.only(top: 8, bottom: 8),
    child: Text(text, style: Theme.of(context).textTheme.titleMedium),
  );
}

String _release(AppLocalizations l10n, int id, int? year) =>
    '${l10n.dupRelease(id)}${year != null ? ' · $year' : ''}';

String _dates(AppLocalizations l10n, DateTime added, DateTime updated) =>
    '${l10n.detailAdded} ${_date(added)} · ${l10n.detailUpdated} ${_date(updated)}';

List<String> _collectionDetails(AppLocalizations l10n, CollectionItem i) => [
  _release(l10n, i.discogsReleaseId, i.year),
  '${l10n.detailMedia}/${l10n.detailSleeve}: '
      '${i.mediaCondition.abbreviation}/${i.sleeveCondition.abbreviation}',
  if (i.storageLocation?.isNotEmpty ?? false)
    '${l10n.detailLocation}: ${i.storageLocation}',
  if (i.tags.isNotEmpty) '${l10n.detailTags}: ${i.tags.join(', ')}',
  if (i.notes?.isNotEmpty ?? false) '${l10n.detailNotes}: ${i.notes}',
  '${l10n.detailStatus}: ${syncStatusLabel(l10n, i.syncStatus)}'
      '${i.discogsInstanceId != null ? ' · instance ${i.discogsInstanceId}' : ''}',
  _dates(l10n, i.createdAt, i.updatedAt),
];

List<String> _wishlistDetails(AppLocalizations l10n, WishlistItem i) => [
  _release(l10n, i.discogsReleaseId, i.year),
  if (i.targetPrice != null)
    '${l10n.filterTargetPrice}: ${i.targetPrice!.toStringAsFixed(2)}',
  if (i.notes?.isNotEmpty ?? false) '${l10n.detailNotes}: ${i.notes}',
  '${l10n.detailStatus}: ${syncStatusLabel(l10n, i.syncStatus)}',
  _dates(l10n, i.createdAt, i.updatedAt),
];

String _date(DateTime d) => d.toLocal().toIso8601String().substring(0, 10);

class _GroupCard extends StatelessWidget {
  const _GroupCard({
    required this.group,
    required this.onKeep,
    required this.children,
  });

  final DuplicateGroup<Object> group;
  final VoidCallback onKeep;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final reason = switch (group.match) {
      DuplicateMatch.strong => context.l10n.dupSameRelease,
      DuplicateMatch.soft => context.l10n.dupSameArtistTitleYear,
    };
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ListTile(title: Text(reason)),
          ...children,
          Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: TextButton(
                onPressed: onKeep,
                child: Text(context.l10n.dupKeepMultiple),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ItemTile extends StatelessWidget {
  const _ItemTile({
    required this.title,
    required this.details,
    required this.onTap,
  });

  final String title;
  final List<String> details;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => ListTile(
    title: Text(title),
    subtitle: Text(details.join('\n')),
    isThreeLine: true,
    trailing: const Icon(Icons.chevron_right),
    onTap: onTap,
  );
}
