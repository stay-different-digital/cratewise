import 'package:material_ui/material_ui.dart';
import 'package:uuid/uuid.dart';

import '../../domain/models/added_date_sort.dart';
import '../../domain/models/cached_release_metadata.dart';
import '../../domain/models/format_types.dart';
import '../../domain/models/saved_search.dart';
import '../../domain/models/sync_status.dart';
import '../../domain/models/wishlist_filter_set.dart';
import '../../domain/models/wishlist_item.dart';
import '../../domain/repositories/saved_search_repository.dart';
import '../../l10n/app_localizations.dart';
import 'filter_sheet_parts.dart';
import '../../app/localization_delegates.dart';

/// What the wishlist filter sheet returns on Apply: the filters and the sort
/// order (US-164).
typedef WishlistFilterResult = ({WishlistFilterSet filter, AddedDateSort sort});

class WishlistFilterSheet extends StatefulWidget {
  const WishlistFilterSheet({
    super.key,
    required this.current,
    required this.items,
    required this.metadata,
    this.sort = AddedDateSort.newestFirst,
    this.savedSearchRepository,
  });

  final WishlistFilterSet current;
  final AddedDateSort sort;
  final List<WishlistItem> items;
  final List<CachedReleaseMetadata> metadata;
  final SavedSearchRepository? savedSearchRepository;

  @override
  State<WishlistFilterSheet> createState() => _WishlistFilterSheetState();
}

// ---------------------------------------------------------------------------
// Shared sheet helpers (duplicated from collection_filter_sheet to keep private)
// ---------------------------------------------------------------------------

class _SheetHandle extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Center(
    child: Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      width: 32,
      height: 4,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.outlineVariant,
        borderRadius: BorderRadius.circular(2),
      ),
    ),
  );
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.chips});
  final String title;
  final List<Widget> chips;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: const EdgeInsets.only(top: 12, bottom: 6),
        child: Text(title, style: Theme.of(context).textTheme.labelLarge),
      ),
      Wrap(spacing: 8, runSpacing: 4, children: chips),
    ],
  );
}

class _Chip extends StatelessWidget {
  const _Chip({
    required this.label,
    required this.selected,
    required this.onTap,
  });
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => FilterChip(
    label: Text(label),
    selected: selected,
    onSelected: (_) => onTap(),
  );
}

// ---------------------------------------------------------------------------

class _WishlistFilterSheetState extends State<WishlistFilterSheet> {
  late AddedDateSort _sort = widget.sort;
  late Set<int> _decades;
  late Set<String> _formats;
  late Set<String> _labels;
  late Set<String> _genres;
  late Set<String> _styles;
  late Set<SyncStatus> _syncStatuses;
  late bool? _hasTargetPrice;
  late bool? _hasCover;

  late List<int> _availableDecades;
  late List<String> _availableFormats;
  late List<String> _availableLabels;
  late List<String> _availableGenres;
  late List<String> _availableStyles;

  @override
  void initState() {
    super.initState();
    final f = widget.current;
    _decades = Set.from(f.decades);
    _formats = Set.from(f.formats);
    _labels = Set.from(f.labels);
    _genres = Set.from(f.genres);
    _styles = Set.from(f.styles);
    _syncStatuses = Set.from(f.syncStatuses);
    _hasTargetPrice = f.hasTargetPrice;
    _hasCover = f.hasCover;

    _availableDecades =
        widget.items
            .where((i) => i.year != null)
            .map((i) => (i.year! ~/ 10) * 10)
            .toSet()
            .toList()
          ..sort();
    // One chip per format type (US-147), as in the collection filter.
    _availableFormats =
        widget.items.expand((i) => formatTypes(i.format)).toSet().toList()
          ..sort();
    _availableLabels =
        widget.items
            .where((i) => i.label != null)
            .map((i) => i.label!)
            .toSet()
            .toList()
          ..sort();
    final metaMap = {for (final m in widget.metadata) m.discogsReleaseId: m};
    final releaseIds = widget.items.map((i) => i.discogsReleaseId).toSet();
    _availableGenres =
        releaseIds
            .expand((id) => metaMap[id]?.genres ?? const <String>[])
            .toSet()
            .toList()
          ..sort();
    _availableStyles =
        releaseIds
            .expand((id) => metaMap[id]?.styles ?? const <String>[])
            .toSet()
            .toList()
          ..sort();
  }

  WishlistFilterSet get _current => WishlistFilterSet(
    decades: Set.unmodifiable(_decades),
    formats: Set.unmodifiable(_formats),
    labels: Set.unmodifiable(_labels),
    genres: Set.unmodifiable(_genres),
    styles: Set.unmodifiable(_styles),
    syncStatuses: Set.unmodifiable(_syncStatuses),
    hasTargetPrice: _hasTargetPrice,
    hasCover: _hasCover,
  );

  Future<void> _saveFilter() async {
    final repo = widget.savedSearchRepository;
    if (repo == null) return;
    final controller = TextEditingController();
    final name = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(context.l10n.filterSaveTooltip),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: InputDecoration(hintText: context.l10n.filterNameHint),
          onSubmitted: (v) => Navigator.of(ctx).pop(v.trim()),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(context.l10n.actionCancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(controller.text.trim()),
            child: Text(context.l10n.actionSave),
          ),
        ],
      ),
    );
    if (name == null || name.isEmpty) return;
    await repo.save(
      SavedSearch(
        id: const Uuid().v4(),
        name: name,
        type: SavedSearchType.wishlistFilter,
        payloadJson: _current.toJsonString(),
        schemaVersion: 1,
        createdAt: DateTime.now(),
        lastUsedAt: DateTime.now(),
      ),
    );
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.filterSavedSnack(name))),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.7,
      minChildSize: 0.4,
      maxChildSize: 0.95,
      builder: (context, scrollController) => Column(
        children: [
          _SheetHandle(),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    context.l10n.filterWishlistTitle,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                if (widget.savedSearchRepository != null)
                  IconButton(
                    key: const Key('save-filter-button'),
                    icon: const Icon(Icons.bookmark_add_outlined),
                    tooltip: context.l10n.filterSaveTooltip,
                    onPressed: _saveFilter,
                  ),
                TextButton(
                  key: const Key('clear-all-button'),
                  onPressed: () => setState(() {
                    _sort = AddedDateSort.newestFirst;
                    _decades.clear();
                    _formats.clear();
                    _labels.clear();
                    _genres.clear();
                    _styles.clear();
                    _syncStatuses.clear();
                    _hasTargetPrice = null;
                    _hasCover = null;
                  }),
                  child: Text(context.l10n.filtersClearAll),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: ListView(
              controller: scrollController,
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              children: [
                // Same sort section as Search and Collection (US-164).
                SortSection<AddedDateSort>(
                  title: AppLocalizations.of(context)!.sortTitle,
                  options: [
                    (
                      value: AddedDateSort.newestFirst,
                      label: AppLocalizations.of(context)!.sortNewestFirst,
                    ),
                    (
                      value: AddedDateSort.oldestFirst,
                      label: AppLocalizations.of(context)!.sortOldestFirst,
                    ),
                  ],
                  selected: _sort,
                  onChanged: (s) => setState(() => _sort = s),
                ),
                if (_availableDecades.isNotEmpty)
                  _Section(
                    title: context.l10n.filterDecade,
                    chips: _availableDecades
                        .map(
                          (d) => _Chip(
                            label: '${d}s',
                            selected: _decades.contains(d),
                            onTap: () => setState(
                              () => _decades.contains(d)
                                  ? _decades.remove(d)
                                  : _decades.add(d),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                if (_availableFormats.isNotEmpty)
                  _Section(
                    title: context.l10n.filterFormat,
                    chips: _availableFormats
                        .map(
                          (f) => _Chip(
                            label: f,
                            selected: _formats.contains(f),
                            onTap: () => setState(
                              () => _formats.contains(f)
                                  ? _formats.remove(f)
                                  : _formats.add(f),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                if (_availableLabels.isNotEmpty)
                  _Section(
                    title: context.l10n.filterLabel,
                    chips: _availableLabels
                        .map(
                          (l) => _Chip(
                            label: l,
                            selected: _labels.contains(l),
                            onTap: () => setState(
                              () => _labels.contains(l)
                                  ? _labels.remove(l)
                                  : _labels.add(l),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                if (_availableGenres.isNotEmpty)
                  _Section(
                    title: context.l10n.filterGenre,
                    chips: _availableGenres
                        .map(
                          (g) => _Chip(
                            label: g,
                            selected: _genres.contains(g),
                            onTap: () => setState(
                              () => _genres.contains(g)
                                  ? _genres.remove(g)
                                  : _genres.add(g),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                if (_availableStyles.isNotEmpty)
                  _Section(
                    title: context.l10n.filterStyle,
                    chips: _availableStyles
                        .map(
                          (s) => _Chip(
                            label: s,
                            selected: _styles.contains(s),
                            onTap: () => setState(
                              () => _styles.contains(s)
                                  ? _styles.remove(s)
                                  : _styles.add(s),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                _Section(
                  title: context.l10n.filterSyncStatus,
                  chips: SyncStatus.values
                      .map(
                        (s) => _Chip(
                          label: syncStatusLabel(context.l10n, s),
                          selected: _syncStatuses.contains(s),
                          onTap: () => setState(
                            () => _syncStatuses.contains(s)
                                ? _syncStatuses.remove(s)
                                : _syncStatuses.add(s),
                          ),
                        ),
                      )
                      .toList(),
                ),
                _Section(
                  title: context.l10n.filterTargetPrice,
                  chips: [
                    _Chip(
                      label: context.l10n.filterHasTargetPrice,
                      selected: _hasTargetPrice == true,
                      onTap: () => setState(
                        () => _hasTargetPrice = _hasTargetPrice == true
                            ? null
                            : true,
                      ),
                    ),
                    _Chip(
                      label: context.l10n.filterNoTargetPrice,
                      selected: _hasTargetPrice == false,
                      onTap: () => setState(
                        () => _hasTargetPrice = _hasTargetPrice == false
                            ? null
                            : false,
                      ),
                    ),
                  ],
                ),
                _Section(
                  title: context.l10n.filterCoverImage,
                  chips: [
                    _Chip(
                      label: context.l10n.filterHasCover,
                      selected: _hasCover == true,
                      onTap: () => setState(
                        () => _hasCover = _hasCover == true ? null : true,
                      ),
                    ),
                    _Chip(
                      label: context.l10n.filterNoCover,
                      selected: _hasCover == false,
                      onTap: () => setState(
                        () => _hasCover = _hasCover == false ? null : false,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Padding(
            padding: EdgeInsets.fromLTRB(
              16,
              8,
              16,
              8 + MediaQuery.of(context).viewInsets.bottom,
            ),
            child: SizedBox(
              width: double.infinity,
              child: FilledButton(
                key: const Key('apply-filter-button'),
                onPressed: () => Navigator.of(
                  context,
                ).pop<WishlistFilterResult>((filter: _current, sort: _sort)),
                child: Text(context.l10n.filtersApply),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
