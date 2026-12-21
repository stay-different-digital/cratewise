import 'package:cratewise/application/services/ignored_duplicates_service.dart';
import 'package:cratewise/domain/models/collection_item.dart';
import 'package:cratewise/domain/models/wishlist_item.dart';
import 'package:cratewise/domain/repositories/collection_repository.dart';
import 'package:cratewise/domain/repositories/wishlist_repository.dart';
import 'package:cratewise/infrastructure/secure_storage/secure_key_value_store.dart';
import 'package:cratewise/presentation/screens/duplicates_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:cratewise/app/localization_delegates.dart';
import 'package:cratewise/l10n/app_localizations.dart';

class _Collection implements CollectionRepository {
  _Collection(this.items);
  final List<CollectionItem> items;
  @override
  Future<List<CollectionItem>> getAll() async => List.of(items);
  @override
  Future<CollectionItem?> getById(String id) async => null;
  @override
  Future<bool> containsRelease(int id) async => false;
  @override
  Future<void> add(CollectionItem item) async {}
  @override
  Future<void> update(CollectionItem item) async {}
  @override
  Future<void> remove(String id) async => items.removeWhere((i) => i.id == id);
  @override
  Future<void> deleteAll() async {}
}

class _Wishlist implements WishlistRepository {
  _Wishlist(this.items);
  final List<WishlistItem> items;
  @override
  Future<List<WishlistItem>> getAll() async => List.of(items);
  @override
  Future<WishlistItem?> getById(String id) async => null;
  @override
  Future<bool> containsRelease(int id) async => false;
  @override
  Future<void> add(WishlistItem item) async {}
  @override
  Future<void> update(WishlistItem item) async {}
  @override
  Future<void> remove(String id) async {}
  @override
  Future<void> deleteAll() async {}
}

class _Store implements SecureKeyValueStore {
  final values = <String, String>{};
  @override
  Future<String?> read({required String key}) async => values[key];
  @override
  Future<void> write({required String key, required String value}) async =>
      values[key] = value;
  @override
  Future<void> delete({required String key}) async => values.remove(key);
}

final _t = DateTime(2026, 3, 4);

CollectionItem _c(String id, int release, {String? location}) => CollectionItem(
  id: id,
  discogsReleaseId: release,
  artist: 'Miles Davis',
  title: 'Kind of Blue',
  year: 1959,
  mediaCondition: RecordCondition.nearMint,
  sleeveCondition: RecordCondition.veryGood,
  tags: const [],
  storageLocation: location,
  createdAt: _t,
  updatedAt: _t,
);

WishlistItem _w(String id, int release) => WishlistItem(
  id: id,
  discogsReleaseId: release,
  artist: 'John Coltrane',
  title: 'Blue Train',
  targetPrice: 25,
  createdAt: _t,
  updatedAt: _t,
);

Future<void> _pump(
  WidgetTester tester, {
  required _Collection collection,
  _Wishlist? wishlist,
  _Store? store,
}) async {
  final router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (_, _) => DuplicatesScreen(
          collectionRepository: collection,
          wishlistRepository: wishlist ?? _Wishlist([]),
          ignoredService: IgnoredDuplicatesService(store: store ?? _Store()),
        ),
      ),
      GoRoute(
        path: '/collection/:id',
        builder: (_, s) =>
            Scaffold(body: Text('collection detail ${s.pathParameters['id']}')),
      ),
    ],
  );
  await tester.pumpWidget(
    MaterialApp.router(
      localizationsDelegates: appLocalizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: router,
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('shows an empty state when there are no duplicates', (
    tester,
  ) async {
    await _pump(tester, collection: _Collection([_c('a', 1)]));
    expect(find.text('No possible duplicates found.'), findsOneWidget);
  });

  testWidgets('groups collection and wishlist duplicates with their details', (
    tester,
  ) async {
    await _pump(
      tester,
      collection: _Collection([_c('a', 1, location: 'Shelf A'), _c('b', 1)]),
      wishlist: _Wishlist([_w('x', 9), _w('y', 9)]),
    );
    expect(find.text('Collection'), findsOneWidget);
    expect(find.text('Wishlist'), findsOneWidget);
    expect(find.text('Same Discogs release'), findsNWidgets(2));
    expect(find.textContaining('Location: Shelf A'), findsOneWidget);
    expect(find.textContaining('Media/Sleeve: NM/VG'), findsNWidgets(2));
    expect(find.textContaining('Priority'), findsNothing);
    expect(find.textContaining('Target price: 25.00'), findsNWidgets(2));
  });

  testWidgets('"Keep as multiple copies" hides the group and remembers it', (
    tester,
  ) async {
    final store = _Store();
    final collection = _Collection([_c('a', 1), _c('b', 1)]);
    await _pump(tester, collection: collection, store: store);

    await tester.tap(find.text('Keep as multiple copies'));
    await tester.pumpAndSettle();
    expect(find.text('No possible duplicates found.'), findsOneWidget);

    // A fresh screen still hides it.
    await _pump(tester, collection: collection, store: store);
    expect(find.text('No possible duplicates found.'), findsOneWidget);
  });

  testWidgets('tapping an item opens its detail page; nothing is deleted', (
    tester,
  ) async {
    final collection = _Collection([_c('a', 1), _c('b', 1)]);
    await _pump(tester, collection: collection);

    await tester.tap(find.text('Miles Davis – Kind of Blue').first);
    await tester.pumpAndSettle();
    expect(find.text('collection detail a'), findsOneWidget);
    expect(collection.items, hasLength(2));
  });
}
