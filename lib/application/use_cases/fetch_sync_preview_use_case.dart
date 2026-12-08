import '../../domain/models/pending_discogs_deletion.dart';
import '../../domain/models/sync_preview.dart';
import '../../domain/repositories/collection_repository.dart';
import '../../domain/repositories/pending_discogs_deletion_repository.dart';
import '../../domain/repositories/token_storage.dart';
import '../../domain/repositories/wishlist_repository.dart';
import '../../infrastructure/discogs/discogs_api_client.dart';
import '../../infrastructure/discogs/dto/discogs_collection_item.dart';
import '../../infrastructure/discogs/dto/discogs_wantlist_item.dart';
import '../../infrastructure/secure_storage/discogs_token_storage.dart';
import '../../shared/errors/app_error.dart';
import '../services/sync_diff.dart';

const _kRateLimitRetryDelay = Duration(seconds: 60);
const _kMaxPageRetries = 3;

sealed class FetchSyncPreviewResult {
  const FetchSyncPreviewResult();
}

class SyncPreviewReady extends FetchSyncPreviewResult {
  const SyncPreviewReady(this.preview);
  final SyncPreview preview;
}

class SyncPreviewNoToken extends FetchSyncPreviewResult {
  const SyncPreviewNoToken();
}

/// No connection: the screen shows the local state and blocks syncing.
class SyncPreviewOffline extends FetchSyncPreviewResult {
  const SyncPreviewOffline();
}

class SyncPreviewRateLimited extends FetchSyncPreviewResult {
  const SyncPreviewRateLimited();
}

/// [error] is an [AppError]; its message never contains the token.
class SyncPreviewFailed extends FetchSyncPreviewResult {
  const SyncPreviewFailed(this.error);
  final AppError error;
}

/// Reads the whole Discogs collection and wantlist (read-only) and builds
/// the two-way sync preview (US-119). Uses the same 429 policy as the
/// import previews: wait 60 s, at most 3 retries per page.
class FetchSyncPreviewUseCase {
  FetchSyncPreviewUseCase({
    required this._collection,
    required this._wishlist,
    required this._deletions,
    TokenStorage? storage,
    DiscogsApiClient? apiClient,
    Future<void> Function(Duration)? delay,
  }) : _storage = storage ?? DiscogsTokenStorage(),
       _apiClient = apiClient ?? DiscogsApiClient.shared,
       _delay = delay ?? Future<void>.delayed;

  final CollectionRepository _collection;
  final WishlistRepository _wishlist;
  final PendingDiscogsDeletionRepository _deletions;
  final TokenStorage _storage;
  final DiscogsApiClient _apiClient;
  final Future<void> Function(Duration) _delay;

  Future<FetchSyncPreviewResult> execute() async {
    try {
      final token = await _storage.loadToken();
      final username = await _storage.loadUsername();
      if (token == null || username == null) return const SyncPreviewNoToken();

      final remoteCollection = <DiscogsCollectionItemDto>[];
      await _allPages((page) async {
        final dto = await _apiClient.fetchCollectionPage(
          username,
          token,
          page: page,
          perPage: 100,
        );
        remoteCollection.addAll(dto.items);
        return dto.totalPages;
      });
      final remoteWants = <DiscogsWantlistItemDto>[];
      await _allPages((page) async {
        final dto = await _apiClient.fetchWantlistPage(
          username,
          token,
          page: page,
          perPage: 100,
        );
        remoteWants.addAll(dto.items);
        return dto.totalPages;
      });

      return SyncPreviewReady(
        SyncPreview(
          collection: diffCollection(
            local: await _collection.getAll(),
            remote: remoteCollection,
            tombstones: await _deletions.getByType(
              DeletionEntityType.collection,
            ),
          ),
          wishlist: diffWishlist(
            local: await _wishlist.getAll(),
            remote: remoteWants,
            tombstones: await _deletions.getByType(DeletionEntityType.wishlist),
          ),
        ),
      );
    } on _RateLimitExhausted {
      return const SyncPreviewRateLimited();
    } on NetworkError {
      return const SyncPreviewOffline();
    } on AppError catch (e) {
      await _storage.clearIfRevoked(e);
      return SyncPreviewFailed(e);
    }
  }

  /// Calls [fetch] for page 1..n, where [fetch] returns the total page count.
  Future<void> _allPages(Future<int> Function(int page) fetch) async {
    var page = 1;
    var totalPages = 1;
    do {
      var attempts = 0;
      while (true) {
        try {
          totalPages = await fetch(page);
          break;
        } on RateLimitedError {
          if (attempts >= _kMaxPageRetries) throw _RateLimitExhausted();
          attempts++;
          await _delay(_kRateLimitRetryDelay);
        }
      }
      page++;
    } while (page <= totalPages);
  }
}

class _RateLimitExhausted implements Exception {}
