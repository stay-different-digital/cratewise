import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../app/app_repositories.dart';
import '../../application/services/discogs_auto_sync_service.dart';
import '../../application/use_cases/add_to_collection_use_case.dart';
import '../../application/use_cases/move_wishlist_to_collection_use_case.dart';
import '../../domain/models/wishlist_item.dart';
import '../../shared/import_notifier.dart';
import '../../shared/tab_reselect_notifier.dart';
import '../widgets/app_bottom_nav.dart';
import '../widgets/app_nav_rail.dart';
import '../../app/localization_delegates.dart';
import '../../l10n/app_localizations.dart';

const _kWideBreakpoint = 700.0;
const _kSearchTab = 0;
const _kSettingsTab = 4;

/// Shortcut list shown by ⌘/ (US-122). Flutter can't fill the iPadOS ⌘-hold
/// overlay, so this dialog is how the shortcuts are discovered.
List<(String, String)> _shortcutHelp(AppLocalizations l10n) => [
  ('⌘F', l10n.navSearch),
  ('⌘1 – ⌘5', l10n.shortcutSwitchTab),
  ('⌘,', l10n.navSettings),
  (l10n.shortcutBackKeys, l10n.shortcutBack),
  (l10n.shortcutReturnKey, l10n.shortcutOpen),
  ('⌘/', l10n.shortcutShowList),
];

class HomeShellScreen extends StatelessWidget {
  const HomeShellScreen({
    super.key,
    required this.navigationShell,
    this.moveToCollectionUseCase,
  });

  final StatefulNavigationShell navigationShell;

  /// Injected in tests; production builds it from [AppRepositoriesScope].
  final MoveWishlistToCollectionUseCase? moveToCollectionUseCase;

  MoveWishlistToCollectionUseCase? _moveUseCase(BuildContext context) {
    if (moveToCollectionUseCase != null) return moveToCollectionUseCase;
    final repos = AppRepositoriesScope.maybeOf(context);
    if (repos == null) return null;
    return MoveWishlistToCollectionUseCase(
      AddToCollectionUseCase(
        repos.collection,
        autoSync: DiscogsAutoSyncService.shared,
      ),
      repos.wishlist,
    );
  }

  /// Drop of a wishlist card on the Collection rail icon (US-122).
  Future<void> _onWishlistItemDropped(
    BuildContext context,
    MoveWishlistToCollectionUseCase useCase,
    WishlistItem item,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    final result = await useCase.execute(item);
    // Both lists reload, just like after an import.
    wishlistImportNotifier.value++;
    collectionImportNotifier.value++;
    messenger.showSnackBar(
      SnackBar(content: Text(moveToCollectionMessage(result))),
    );
  }

  void _onTabSelected(int index) {
    final reselected = index == navigationShell.currentIndex;
    // Notify before navigating: the search screen tells "detail still on top"
    // (this tap only returns to the results) from "already on the results"
    // (this tap clears the search) by whether its route is current (US-139).
    if (reselected && index == _kSearchTab) {
      searchTabReselectedNotifier.value++;
    }
    navigationShell.goBranch(index, initialLocation: reselected);
  }

  /// ⌘ on Apple keyboards, Ctrl elsewhere (Android tablets, simulators).
  static Iterable<SingleActivator> _cmd(LogicalKeyboardKey key) => [
    SingleActivator(key, meta: true),
    SingleActivator(key, control: true),
  ];

  Map<ShortcutActivator, VoidCallback> _bindings(BuildContext context) {
    void back() {
      final router = GoRouter.of(context);
      if (router.canPop()) router.pop();
    }

    const digits = [
      LogicalKeyboardKey.digit1,
      LogicalKeyboardKey.digit2,
      LogicalKeyboardKey.digit3,
      LogicalKeyboardKey.digit4,
      LogicalKeyboardKey.digit5,
    ];
    return {
      for (final a in _cmd(LogicalKeyboardKey.keyF))
        a: () {
          // initialLocation pops an open detail, so the box is visible.
          navigationShell.goBranch(_kSearchTab, initialLocation: true);
          searchFocusRequestedNotifier.value++;
        },
      for (final (i, key) in digits.indexed)
        for (final a in _cmd(key)) a: () => _onTabSelected(i),
      for (final a in _cmd(LogicalKeyboardKey.comma))
        a: () => _onTabSelected(_kSettingsTab),
      for (final a in _cmd(LogicalKeyboardKey.bracketLeft)) a: back,
      const SingleActivator(LogicalKeyboardKey.escape): back,
      for (final a in _cmd(LogicalKeyboardKey.slash))
        a: () => _showShortcutHelp(context),
    };
  }

  static void _showShortcutHelp(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.l10n.shortcutsTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final (keys, action) in _shortcutHelp(context.l10n))
              ListTile(dense: true, title: Text(action), trailing: Text(keys)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(context.l10n.actionClose),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Focus sits above the tabs, so the shortcuts work wherever focus is
    // inside the shell, including in text fields (US-122).
    return CallbackShortcuts(
      bindings: _bindings(context),
      child: Focus(autofocus: true, child: _buildLayout(context)),
    );
  }

  Widget _buildLayout(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= _kWideBreakpoint;

    if (isWide) {
      final moveUseCase = _moveUseCase(context);
      return Scaffold(
        // No static title bar (US-83): the freed ~56dp goes to tab content.
        // With the AppBar gone the top inset is no longer handled for us, so
        // the content must claim the status-bar area via SafeArea(top: true).
        body: Row(
          children: [
            AppNavRail(
              selectedIndex: navigationShell.currentIndex,
              onDestinationSelected: _onTabSelected,
              onWishlistItemDropped: moveUseCase == null
                  ? null
                  : (item) =>
                        _onWishlistItemDropped(context, moveUseCase, item),
            ),
            const VerticalDivider(width: 1, thickness: 1),
            Expanded(child: SafeArea(child: navigationShell)),
          ],
        ),
      );
    }

    return Scaffold(
      // No static title bar (US-83); SafeArea now handles the top inset that
      // the removed AppBar used to cover.
      body: SafeArea(child: navigationShell),
      bottomNavigationBar: AppBottomNav(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: _onTabSelected,
      ),
    );
  }
}
