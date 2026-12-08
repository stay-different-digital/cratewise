import 'package:material_ui/material_ui.dart';

import '../../domain/models/wishlist_item.dart';
import '../../l10n/app_localizations.dart';

class AppNavRail extends StatelessWidget {
  const AppNavRail({
    super.key,
    required this.selectedIndex,
    required this.onDestinationSelected,
    this.onWishlistItemDropped,
  });

  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;

  /// When set, the Collection destination accepts wishlist items dragged from
  /// the wishlist grid (US-122).
  final ValueChanged<WishlistItem>? onWishlistItemDropped;

  Widget _collectionIcon(IconData icon) {
    final onDrop = onWishlistItemDropped;
    if (onDrop == null) return Icon(icon);
    return DragTarget<WishlistItem>(
      key: const Key('collection-drop-target'),
      onAcceptWithDetails: (details) => onDrop(details.data),
      builder: (context, candidates, _) {
        final hovering = candidates.isNotEmpty;
        // A larger box than the bare icon so the drop is easy to hit with a
        // finger or trackpad; it lights up while an item hovers over it.
        return Container(
          width: 56,
          height: 40,
          decoration: hovering
              ? BoxDecoration(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(16),
                )
              : null,
          child: Icon(hovering ? Icons.library_add : icon),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return NavigationRail(
      selectedIndex: selectedIndex,
      onDestinationSelected: onDestinationSelected,
      labelType: NavigationRailLabelType.all,
      destinations: [
        NavigationRailDestination(
          icon: const Icon(Icons.search_outlined),
          selectedIcon: const Icon(Icons.search),
          label: Text(l10n.navSearch),
        ),
        NavigationRailDestination(
          icon: _collectionIcon(Icons.album_outlined),
          selectedIcon: _collectionIcon(Icons.album),
          label: Text(l10n.navCollection),
        ),
        NavigationRailDestination(
          icon: const Icon(Icons.bookmark_border),
          selectedIcon: const Icon(Icons.bookmark),
          label: Text(l10n.navWishlist),
        ),
        NavigationRailDestination(
          icon: const Icon(Icons.bar_chart_outlined),
          selectedIcon: const Icon(Icons.bar_chart),
          label: Text(l10n.navStatistics),
        ),
        NavigationRailDestination(
          icon: const Icon(Icons.settings_outlined),
          selectedIcon: const Icon(Icons.settings),
          label: Text(l10n.navSettings),
        ),
      ],
    );
  }
}
