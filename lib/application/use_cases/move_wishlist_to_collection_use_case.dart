import '../../domain/models/release_detail.dart';
import '../../domain/models/wishlist_item.dart';
import '../../domain/repositories/wishlist_repository.dart';
import 'add_to_collection_use_case.dart';

enum MoveToCollectionResult { moved, alreadyOwned, addFailed, removeFailed }

/// Moves a wishlist item into the collection (US-86, US-122 drag-and-drop).
///
/// Adds first and only removes it from the wishlist if the add succeeded (or
/// it was already owned), so a failure never loses the entry. Local-only: no
/// Discogs wantlist tombstone, mirroring the default of the remove flow.
class MoveWishlistToCollectionUseCase {
  MoveWishlistToCollectionUseCase(this._add, this._wishlist);

  final AddToCollectionUseCase _add;
  final WishlistRepository _wishlist;

  /// [detail] is the richer Discogs detail when already loaded; otherwise the
  /// item's own fields are used so the move never waits on the network.
  Future<MoveToCollectionResult> execute(
    WishlistItem item, {
    ReleaseDetail? detail,
  }) async {
    final release = detail != null && detail.id == item.discogsReleaseId
        ? detail
        : ReleaseDetail(
            id: item.discogsReleaseId,
            title: item.title,
            artist: item.artist,
            label: item.label ?? '',
            catno: item.catno ?? '',
            format: item.format ?? '',
            country: item.country ?? '',
            genres: const [],
            styles: const [],
            tracklist: const [],
            identifiers: const [],
            year: item.year,
            coverUrl: item.coverUrl,
          );
    final result = await _add.execute(release);
    if (result is AddToCollectionStorageError) {
      return MoveToCollectionResult.addFailed;
    }
    try {
      await _wishlist.remove(item.id);
    } catch (_) {
      return MoveToCollectionResult.removeFailed;
    }
    return result is AddToCollectionDuplicate
        ? MoveToCollectionResult.alreadyOwned
        : MoveToCollectionResult.moved;
  }
}

/// Snackbar text for a move result; shared by the detail button and the
/// drag-and-drop target so both say the same thing.
String moveToCollectionMessage(MoveToCollectionResult result) =>
    switch (result) {
      MoveToCollectionResult.moved => 'Moved to your collection.',
      MoveToCollectionResult.alreadyOwned =>
        'Already in your collection — removed from wishlist.',
      MoveToCollectionResult.addFailed =>
        'Could not add to your collection. Your wishlist is unchanged.',
      MoveToCollectionResult.removeFailed =>
        'Added to your collection, but could not remove it from the '
            'wishlist. Please remove it manually.',
    };
