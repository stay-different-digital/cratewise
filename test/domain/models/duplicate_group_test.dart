import 'package:cratewise/domain/models/collection_item.dart';
import 'package:cratewise/domain/models/duplicate_group.dart';
import 'package:cratewise/domain/models/wishlist_item.dart';
import 'package:flutter_test/flutter_test.dart';

final _t = DateTime(2026);

CollectionItem _c(
  String id,
  int release, {
  String artist = 'Miles Davis',
  String title = 'Kind of Blue',
  int? year = 1959,
}) => CollectionItem(
  id: id,
  discogsReleaseId: release,
  artist: artist,
  title: title,
  year: year,
  mediaCondition: RecordCondition.notSet,
  sleeveCondition: RecordCondition.notSet,
  tags: const [],
  createdAt: _t,
  updatedAt: _t,
);

WishlistItem _w(String id, int release, {String title = 'Blue Train'}) =>
    WishlistItem(
      id: id,
      discogsReleaseId: release,
      artist: 'John Coltrane',
      title: title,
      year: 1957,
      priority: WishlistPriority.medium,
      createdAt: _t,
      updatedAt: _t,
    );

void main() {
  group('findCollectionDuplicates', () {
    test('empty and single-item lists have no groups', () {
      expect(findCollectionDuplicates([]), isEmpty);
      expect(findCollectionDuplicates([_c('a', 1)]), isEmpty);
    });

    test('same release ID is a strong match', () {
      final groups = findCollectionDuplicates([
        _c('a', 1),
        _c('b', 1),
        _c('c', 2, title: 'Other'),
      ]);
      expect(groups, hasLength(1));
      expect(groups.single.match, DuplicateMatch.strong);
      expect(groups.single.key, 'collection:release:1');
      expect(groups.single.items.map((i) => i.id), ['a', 'b']);
    });

    test('same artist/title/year on different releases is a soft match, '
        'ignoring case and punctuation', () {
      final groups = findCollectionDuplicates([
        _c('a', 1),
        _c('b', 2, artist: 'MILES  DAVIS', title: 'Kind Of Blue!'),
      ]);
      expect(groups, hasLength(1));
      expect(groups.single.match, DuplicateMatch.soft);
      expect(
        groups.single.key,
        'collection:soft:miles davis|kind of blue|1959',
      );
    });

    test('a different year is not a soft match', () {
      expect(
        findCollectionDuplicates([_c('a', 1), _c('b', 2, year: 1997)]),
        isEmpty,
      );
    });

    test('copies of one release do not also form a soft group', () {
      final groups = findCollectionDuplicates([_c('a', 1), _c('b', 1)]);
      expect(groups.map((g) => g.match), [DuplicateMatch.strong]);
    });

    test('ignored groups are left out (false-positive suppression)', () {
      final items = [_c('a', 1), _c('b', 1), _c('c', 2)];
      expect(findCollectionDuplicates(items), hasLength(2));
      final groups = findCollectionDuplicates(
        items,
        ignoredKeys: {'collection:release:1'},
      );
      expect(groups.single.match, DuplicateMatch.soft);
    });
  });

  group('findWishlistDuplicates', () {
    test('uses its own key scope so collection ignores do not apply', () {
      final items = [_w('a', 5), _w('b', 5)];
      expect(findWishlistDuplicates(items).single.key, 'wishlist:release:5');
      expect(
        findWishlistDuplicates(items, ignoredKeys: {'collection:release:5'}),
        hasLength(1),
      );
    });

    test('finds soft matches', () {
      final groups = findWishlistDuplicates([_w('a', 5), _w('b', 6)]);
      expect(groups.single.match, DuplicateMatch.soft);
    });
  });
}
