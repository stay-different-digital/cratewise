import 'collection_item.dart';
import 'wishlist_item.dart';

/// How two or more records were matched (US-120).
enum DuplicateMatch {
  /// Same Discogs release ID.
  strong,

  /// Different release IDs, but the same artist, title and year.
  soft,
}

/// Records that may be duplicates of each other.
///
/// [key] is stable across runs (it only depends on the release ID or on the
/// normalised artist/title/year), so a group the user marked as "keep as
/// multiple copies" can be remembered and hidden next time.
class DuplicateGroup<T> {
  const DuplicateGroup({
    required this.key,
    required this.match,
    required this.items,
  });

  final String key;
  final DuplicateMatch match;
  final List<T> items;
}

List<DuplicateGroup<CollectionItem>> findCollectionDuplicates(
  List<CollectionItem> items, {
  Set<String> ignoredKeys = const {},
}) => _findDuplicates(
  items,
  scope: 'collection',
  releaseId: (i) => i.discogsReleaseId,
  softKey: (i) => _softKey(i.artist, i.title, i.year),
  ignoredKeys: ignoredKeys,
);

List<DuplicateGroup<WishlistItem>> findWishlistDuplicates(
  List<WishlistItem> items, {
  Set<String> ignoredKeys = const {},
}) => _findDuplicates(
  items,
  scope: 'wishlist',
  releaseId: (i) => i.discogsReleaseId,
  softKey: (i) => _softKey(i.artist, i.title, i.year),
  ignoredKeys: ignoredKeys,
);

List<DuplicateGroup<T>> _findDuplicates<T>(
  List<T> items, {
  required String scope,
  required int Function(T) releaseId,
  required String Function(T) softKey,
  required Set<String> ignoredKeys,
}) {
  final byRelease = <int, List<T>>{};
  final bySoft = <String, List<T>>{};
  for (final item in items) {
    byRelease.putIfAbsent(releaseId(item), () => []).add(item);
    bySoft.putIfAbsent(softKey(item), () => []).add(item);
  }

  final groups = <DuplicateGroup<T>>[
    for (final e in byRelease.entries)
      if (e.value.length > 1)
        DuplicateGroup(
          key: '$scope:release:${e.key}',
          match: DuplicateMatch.strong,
          items: e.value,
        ),
    // A soft group only adds something when it spans different releases;
    // otherwise the strong group above already covers it.
    for (final e in bySoft.entries)
      if (e.value.map(releaseId).toSet().length > 1)
        DuplicateGroup(
          key: '$scope:soft:${e.key}',
          match: DuplicateMatch.soft,
          items: e.value,
        ),
  ];
  return [
    for (final g in groups)
      if (!ignoredKeys.contains(g.key)) g,
  ];
}

/// artist|title|year, ignoring case, punctuation and extra whitespace.
String _softKey(String artist, String title, int? year) =>
    '${_normalise(artist)}|${_normalise(title)}|${year ?? ''}';

String _normalise(String s) => s
    .toLowerCase()
    .replaceAll(RegExp(r'[^\p{L}\p{N}]+', unicode: true), ' ')
    .trim();
