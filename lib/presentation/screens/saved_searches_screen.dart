import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';

import '../../app/app_repositories.dart';
import '../../domain/models/saved_search.dart';
import '../../domain/repositories/saved_search_repository.dart';
import '../../app/localization_delegates.dart';
import '../../l10n/app_localizations.dart';

final _dateFmt = DateFormat.yMMMd();

class SavedSearchesScreen extends StatefulWidget {
  const SavedSearchesScreen({super.key, this.filterType, this.repository});

  /// When set, only shows saved searches of this type.
  final SavedSearchType? filterType;
  final SavedSearchRepository? repository;

  @override
  State<SavedSearchesScreen> createState() => _SavedSearchesScreenState();
}

class _SavedSearchesScreenState extends State<SavedSearchesScreen> {
  late final SavedSearchRepository _repository;
  List<SavedSearch> _items = const [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _repository =
        widget.repository ?? AppRepositoriesScope.of(context).savedSearch;
    _load();
  }

  Future<void> _load() async {
    final type = widget.filterType;
    final items = type == null
        ? await _repository.getAll()
        : await _repository.getByType(type);
    if (!mounted) return;
    setState(() {
      _items = items;
      _loading = false;
    });
  }

  Future<void> _rename(SavedSearch item) async {
    final controller = TextEditingController(text: item.name);
    final name = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(context.l10n.savedRename),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: InputDecoration(hintText: context.l10n.savedNameHint),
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
    if (name == null || name.isEmpty || !mounted) return;
    await _repository.updateName(item.id, name);
    _load();
  }

  Future<void> _delete(SavedSearch item) async {
    await _repository.remove(item.id);
    if (!mounted) return;
    setState(() => _items = _items.where((i) => i.id != item.id).toList());
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(context.l10n.savedDeleted(item.name)),
        // Since Flutter 3.29 a SnackBar with an action persists by default;
        // the undo offer must expire by itself (US-167).
        persist: false,
        action: SnackBarAction(
          label: context.l10n.actionUndo,
          onPressed: () async {
            await _repository.save(item);
            _load();
          },
        ),
      ),
    );
  }

  String _typeLabel(AppLocalizations l10n, SavedSearchType t) => switch (t) {
    SavedSearchType.discogsSearch => l10n.savedTypeSearch,
    SavedSearchType.collectionFilter => l10n.savedTypeCollectionFilter,
    SavedSearchType.wishlistFilter => l10n.savedTypeWishlistFilter,
  };

  void _open(SavedSearch item) {
    Navigator.of(context).pop(item);
  }

  @override
  Widget build(BuildContext context) {
    final title = widget.filterType == null
        ? context.l10n.savedSearchesTooltip
        : switch (widget.filterType!) {
            SavedSearchType.discogsSearch => context.l10n.savedSearchesTooltip,
            SavedSearchType.collectionFilter =>
              context.l10n.savedFiltersTooltip,
            SavedSearchType.wishlistFilter => context.l10n.savedFiltersTooltip,
          };

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _items.isEmpty
          ? _EmptyState(filterType: widget.filterType)
          : ListView.builder(
              itemCount: _items.length,
              itemBuilder: (context, index) {
                final item = _items[index];
                return Dismissible(
                  key: ValueKey(item.id),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 16),
                    color: Theme.of(context).colorScheme.error,
                    child: Icon(
                      Icons.delete_outline,
                      color: Theme.of(context).colorScheme.onError,
                    ),
                  ),
                  onDismissed: (_) => _delete(item),
                  child: ListTile(
                    leading: _TypeIcon(type: item.type),
                    title: Text(item.name),
                    subtitle: Text(
                      context.l10n.savedSubtitle(
                        _typeLabel(context.l10n, item.type),
                        _dateFmt.format(item.lastUsedAt),
                      ),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    trailing: PopupMenuButton<_Action>(
                      onSelected: (action) {
                        if (action == _Action.rename) _rename(item);
                        if (action == _Action.delete) _delete(item);
                      },
                      itemBuilder: (_) => [
                        PopupMenuItem(
                          value: _Action.rename,
                          child: Text(context.l10n.savedRename),
                        ),
                        PopupMenuItem(
                          value: _Action.delete,
                          child: Text(context.l10n.savedDelete),
                        ),
                      ],
                    ),
                    onTap: () => _open(item),
                  ),
                );
              },
            ),
    );
  }
}

enum _Action { rename, delete }

class _TypeIcon extends StatelessWidget {
  const _TypeIcon({required this.type});
  final SavedSearchType type;

  @override
  Widget build(BuildContext context) {
    final icon = switch (type) {
      SavedSearchType.discogsSearch => Icons.search,
      SavedSearchType.collectionFilter => Icons.filter_list,
      SavedSearchType.wishlistFilter => Icons.favorite_outline,
    };
    return CircleAvatar(
      backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
      child: Icon(
        icon,
        size: 18,
        color: Theme.of(context).colorScheme.onSecondaryContainer,
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.filterType});
  final SavedSearchType? filterType;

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
              Icons.bookmarks_outlined,
              size: 56,
              color: theme.colorScheme.outlineVariant,
            ),
            const SizedBox(height: 16),
            Text(
              filterType == null
                  ? context.l10n.savedNoSearches
                  : switch (filterType!) {
                      SavedSearchType.discogsSearch =>
                        context.l10n.savedNoSearches,
                      _ => context.l10n.savedNoFilters,
                    },
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              filterType == null || filterType == SavedSearchType.discogsSearch
                  ? context.l10n.savedSearchesHint
                  : context.l10n.savedFiltersHint,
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
