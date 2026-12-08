import 'package:cratewise/application/use_cases/add_to_collection_use_case.dart';
import 'package:cratewise/application/use_cases/move_wishlist_to_collection_use_case.dart';
import 'package:cratewise/domain/models/wishlist_item.dart';
import 'package:cratewise/infrastructure/local_database/app_database.dart';
import 'package:cratewise/infrastructure/local_database/local_collection_repository.dart';
import 'package:cratewise/infrastructure/local_database/local_wishlist_repository.dart';
import 'package:cratewise/l10n/app_localizations.dart';
import 'package:drift/native.dart';
import 'package:cratewise/presentation/screens/home_shell_screen.dart';
import 'package:cratewise/shared/tab_reselect_notifier.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:cratewise/app/localization_delegates.dart';

/// Shell with five lightweight branches in the app's tab order, so tab taps
/// can be tested without the real screens (US-139).
Widget _app({
  MoveWishlistToCollectionUseCase? moveUseCase,
  Widget Function(String path)? page,
}) {
  StatefulShellBranch branch(String path) => StatefulShellBranch(
    routes: [
      GoRoute(
        path: path,
        builder: (_, _) => page?.call(path) ?? Text(path),
        routes: [
          GoRoute(path: 'detail', builder: (_, _) => Text('$path/detail')),
        ],
      ),
    ],
  );
  final router = GoRouter(
    initialLocation: '/search',
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (_, _, shell) => HomeShellScreen(
          navigationShell: shell,
          moveToCollectionUseCase: moveUseCase,
        ),
        branches: [
          branch('/search'),
          branch('/collection'),
          branch('/wishlist'),
          branch('/statistics'),
          branch('/settings'),
        ],
      ),
    ],
  );
  return MaterialApp.router(
    localizationsDelegates: appLocalizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    routerConfig: router,
  );
}

void main() {
  group('HomeShellScreen — Search tab reselect (US-139)', () {
    for (final (name, size) in [
      ('bottom bar', const Size(390, 844)),
      ('nav rail', const Size(1024, 768)),
    ]) {
      testWidgets('$name: tapping the active Search tab notifies', (
        tester,
      ) async {
        tester.view.physicalSize = size;
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        await tester.pumpWidget(_app());
        await tester.pumpAndSettle();
        final before = searchTabReselectedNotifier.value;

        await tester.tap(find.text('Search'));
        await tester.pumpAndSettle();

        expect(searchTabReselectedNotifier.value, before + 1);
      });

      testWidgets('$name: arriving from another tab does not notify', (
        tester,
      ) async {
        tester.view.physicalSize = size;
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        await tester.pumpWidget(_app());
        await tester.pumpAndSettle();
        await tester.tap(find.text('Collection'));
        await tester.pumpAndSettle();
        final before = searchTabReselectedNotifier.value;

        await tester.tap(find.text('Search'));
        await tester.pumpAndSettle();
        // Re-tapping another active tab doesn't notify either.
        await tester.tap(find.text('Settings'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Settings'));
        await tester.pumpAndSettle();

        expect(searchTabReselectedNotifier.value, before);
      });
    }
  });

  group('HomeShellScreen — keyboard shortcuts (US-122)', () {
    Future<void> cmd(WidgetTester tester, LogicalKeyboardKey key) async {
      await tester.sendKeyDownEvent(LogicalKeyboardKey.metaLeft);
      await tester.sendKeyEvent(key);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.metaLeft);
      await tester.pumpAndSettle();
    }

    Future<void> pumpWide(WidgetTester tester) async {
      tester.view.physicalSize = const Size(1024, 768);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(_app());
      await tester.pumpAndSettle();
    }

    testWidgets('⌘1–⌘5 and ⌘, switch tabs', (tester) async {
      await pumpWide(tester);
      await cmd(tester, LogicalKeyboardKey.digit2);
      expect(find.text('/collection'), findsOneWidget);
      await cmd(tester, LogicalKeyboardKey.digit4);
      expect(find.text('/statistics'), findsOneWidget);
      await cmd(tester, LogicalKeyboardKey.comma);
      expect(find.text('/settings'), findsOneWidget);
    });

    testWidgets('Ctrl works like ⌘', (tester) async {
      await pumpWide(tester);
      await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.digit3);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      await tester.pumpAndSettle();
      expect(find.text('/wishlist'), findsOneWidget);
    });

    testWidgets('⌘F opens Search and requests search focus', (tester) async {
      await pumpWide(tester);
      await cmd(tester, LogicalKeyboardKey.digit2);
      final before = searchFocusRequestedNotifier.value;
      await cmd(tester, LogicalKeyboardKey.keyF);
      expect(find.text('/search'), findsOneWidget);
      expect(searchFocusRequestedNotifier.value, before + 1);
    });

    testWidgets('⌘[ and Esc go back from a detail', (tester) async {
      await pumpWide(tester);
      final router = GoRouter.of(tester.element(find.text('/search')));
      router.go('/collection/detail');
      await tester.pumpAndSettle();
      await cmd(tester, LogicalKeyboardKey.bracketLeft);
      expect(find.text('/collection'), findsOneWidget);

      router.go('/collection/detail');
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(find.text('/collection'), findsOneWidget);
      // Nothing left to pop: Esc is a no-op.
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(find.text('/collection'), findsOneWidget);
    });

    testWidgets('⌘/ lists the shortcuts', (tester) async {
      await pumpWide(tester);
      await cmd(tester, LogicalKeyboardKey.slash);
      expect(find.text('Keyboard shortcuts'), findsOneWidget);
      expect(find.text('⌘F'), findsOneWidget);
    });
  });

  testWidgets('Split View resize keeps the tab and its detail (US-122)', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(1024, 768);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(_app());
    await tester.pumpAndSettle();
    GoRouter.of(tester.element(find.text('/search'))).go('/wishlist/detail');
    await tester.pumpAndSettle();
    expect(find.byType(NavigationRail), findsOneWidget);

    for (final width in [320.0, 507.0, 694.0, 1024.0, 320.0]) {
      tester.view.physicalSize = Size(width, 768);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: 'width $width');
      expect(find.text('/wishlist/detail'), findsOneWidget);
    }
    expect(find.byType(NavigationBar), findsOneWidget);
  });

  testWidgets('dragging a wishlist card onto Collection moves it (US-122)', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1024, 768);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final wishlist = LocalWishlistRepository(db);
    final collection = LocalCollectionRepository(db);
    final item = WishlistItem(
      id: 'w1',
      discogsReleaseId: 1758356,
      artist: 'Rick Astley',
      title: 'Never Gonna Give You Up',
      priority: WishlistPriority.medium,
      createdAt: DateTime(2026, 1, 1),
      updatedAt: DateTime(2026, 1, 1),
    );
    await tester.runAsync(() => wishlist.add(item));

    await tester.pumpWidget(
      _app(
        moveUseCase: MoveWishlistToCollectionUseCase(
          AddToCollectionUseCase(collection),
          wishlist,
        ),
        page: (path) => path == '/search'
            ? Draggable<WishlistItem>(
                data: item,
                feedback: const Text('dragging'),
                child: const Text('card'),
              )
            : Text(path),
      ),
    );
    await tester.pumpAndSettle();

    final gesture = await tester.startGesture(
      tester.getCenter(find.text('card')),
    );
    await gesture.moveTo(
      tester.getCenter(find.byKey(const Key('collection-drop-target'))),
    );
    await tester.pump();
    // Hover state: the target lights up with the "add" icon.
    expect(find.byIcon(Icons.library_add), findsOneWidget);

    await tester.runAsync(() async {
      await gesture.up();
      await Future<void>.delayed(const Duration(milliseconds: 200));
    });
    await tester.pumpAndSettle();

    expect(find.text('Moved to your collection.'), findsOneWidget);
    final (inWishlist, owned) =
        await tester.runAsync(
              () async => (
                await wishlist.getById('w1'),
                await collection.containsRelease(1758356),
              ),
            )
            as (WishlistItem?, bool);
    expect(inWishlist, isNull);
    expect(owned, isTrue);
  });
}
