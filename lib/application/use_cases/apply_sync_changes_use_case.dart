import 'package:uuid/uuid.dart';

import '../../domain/models/collection_item.dart';
import '../../domain/models/import_export_job.dart';
import '../../domain/models/import_export_job_type.dart';
import '../../domain/models/import_export_row_result.dart';
import '../../domain/models/import_export_status.dart';
import '../../domain/models/pending_discogs_deletion.dart';
import '../../domain/models/sync_fields.dart';
import '../../domain/models/sync_preview.dart';
import '../../domain/models/sync_status.dart';
import '../../domain/models/wishlist_item.dart';
import '../../domain/repositories/collection_repository.dart';
import '../../domain/repositories/import_export_job_repository.dart';
import '../../domain/repositories/import_export_row_result_repository.dart';
import '../../domain/repositories/pending_discogs_deletion_repository.dart';
import '../../domain/repositories/token_storage.dart';
import '../../domain/repositories/wishlist_repository.dart';
import '../../infrastructure/discogs/discogs_api_client.dart';
import '../../infrastructure/secure_storage/discogs_token_storage.dart';
import '../../shared/errors/app_error.dart';

const _kRateLimitRetryDelay = Duration(seconds: 60);
const _kMaxRetries = 3;

/// Discogs' default collection field ids.
const _kMediaField = 1;
const _kSleeveField = 2;
const _kNotesField = 3;

/// New collection entries go to folder 1 ("Uncategorized"), like exports.
const _kDefaultFolder = 1;

sealed class ApplySyncResult {
  const ApplySyncResult();
}

class ApplySyncDone extends ApplySyncResult {
  const ApplySyncDone({
    required this.applied,
    required this.skipped,
    required this.failed,
    required this.stoppedEarly,
  });

  final int applied;
  final int skipped;
  final int failed;

  /// The run stopped on a lost connection or a revoked token; whatever is
  /// left shows up again in the next preview.
  final bool stoppedEarly;
}

class ApplySyncNoToken extends ApplySyncResult {
  const ApplySyncNoToken();
}

/// Carries out a reviewed two-way sync (US-119).
///
/// Resumable and idempotent: every record is written to Discogs first and
/// only then saved locally together with its new baseline. A retry after a
/// partial run builds a fresh preview, in which the finished records no
/// longer appear, so nothing is written twice.
class ApplySyncChangesUseCase {
  ApplySyncChangesUseCase({
    required this._collection,
    required this._wishlist,
    required this._deletions,
    required this._jobs,
    required this._rows,
    TokenStorage? storage,
    DiscogsApiClient? apiClient,
    Future<void> Function(Duration)? delay,
    String Function()? idGenerator,
  }) : _storage = storage ?? DiscogsTokenStorage(),
       _api = apiClient ?? DiscogsApiClient.shared,
       _delay = delay ?? Future<void>.delayed,
       _newId = idGenerator ?? (() => const Uuid().v4());

  final CollectionRepository _collection;
  final WishlistRepository _wishlist;
  final PendingDiscogsDeletionRepository _deletions;
  final ImportExportJobRepository _jobs;
  final ImportExportRowResultRepository _rows;
  final TokenStorage _storage;
  final DiscogsApiClient _api;
  final Future<void> Function(Duration) _delay;
  final String Function() _newId;

  late String _token;
  late String _user;

  /// [choices] holds the user's picks; anything missing uses
  /// [SyncChange.defaultChoice].
  Future<ApplySyncResult> execute(
    SyncPreview preview,
    Map<SyncChange, SyncChoice> choices, {
    void Function(int current, int total)? onProgress,
  }) async {
    final token = await _storage.loadToken();
    final user = await _storage.loadUsername();
    if (token == null || user == null) return const ApplySyncNoToken();
    _token = token;
    _user = user;

    final work = [
      for (final c in preview.collection) (c, true),
      for (final c in preview.wishlist) (c, false),
    ];
    final now = DateTime.now();
    final job = ImportExportJob(
      id: _newId(),
      jobType: ImportExportJobType.twoWaySyncWithDiscogs,
      source: 'Cratewise',
      target: 'Discogs',
      status: ImportExportStatus.running,
      totalItems: work.length,
      createdAt: now,
      updatedAt: now,
    );
    await _jobs.add(job);

    var applied = 0, skipped = 0, failed = 0;
    var stoppedEarly = false;
    for (var i = 0; i < work.length; i++) {
      onProgress?.call(i + 1, work.length);
      final (change, isCollection) = work[i];
      final label = '${change.artist} – ${change.title}';
      final choice = choices[change] ?? change.defaultChoice;
      if (choice == SyncChoice.skip ||
          change.kind == SyncChangeKind.unsupported) {
        await _rows.addResult(
          job.id,
          SkippedRow(rowIndex: i, reason: 'Skipped'),
        );
        skipped++;
        continue;
      }
      try {
        if (isCollection) {
          await _applyCollection(change, choice);
        } else {
          await _applyWishlist(change, choice);
        }
        await _rows.addResult(
          job.id,
          ValidRow(rowIndex: i, description: label),
        );
        applied++;
      } on AppError catch (e) {
        await _storage.clearIfRevoked(e);
        await _rows.addResult(
          job.id,
          FailedRow(rowIndex: i, safeErrorMessage: _safeMessage(e)),
        );
        failed++;
        if (e is NetworkError || e is InvalidTokenError || e is NoTokenError) {
          stoppedEarly = true;
          break;
        }
      } on _NotesNotCleared {
        await _rows.addResult(
          job.id,
          FailedRow(
            rowIndex: i,
            safeErrorMessage: "Discogs can't clear wantlist notes",
          ),
        );
        failed++;
      } catch (e, st) {
        // E.g. the local item was deleted after the preview was built.
        logSwallowed(e, st, 'ApplySyncChangesUseCase');
        await _rows.addResult(
          job.id,
          FailedRow(
            rowIndex: i,
            safeErrorMessage: 'Could not sync this record',
          ),
        );
        failed++;
      }
    }

    await _jobs.update(
      job.copyWith(
        status: failed > 0
            ? ImportExportStatus.completedWithErrors
            : ImportExportStatus.completed,
        validItems: applied,
        skippedItems: skipped,
        failedItems: failed,
        updatedAt: DateTime.now(),
      ),
    );
    return ApplySyncDone(
      applied: applied,
      skipped: skipped,
      failed: failed,
      stoppedEarly: stoppedEarly,
    );
  }

  // ---------------------------------------------------------------------------
  // Collection
  // ---------------------------------------------------------------------------

  Future<void> _applyCollection(SyncChange c, SyncChoice choice) async {
    final keep = choice == SyncChoice.keepLocal;
    switch (c.kind) {
      case SyncChangeKind.pendingDeletion:
        await _retry(
          () => _api.removeFromCollection(
            _user,
            c.releaseId,
            c.instanceId!,
            _token,
          ),
        );
        // Only this copy's tombstone; other copies may still be pending.
        for (final t in await _deletions.getByType(
          DeletionEntityType.collection,
        )) {
          if (t.discogsReleaseId == c.releaseId &&
              (t.discogsInstanceId == null ||
                  t.discogsInstanceId == c.instanceId)) {
            await _deletions.remove(t.id);
          }
        }
      case SyncChangeKind.remoteNew:
        await _collection.add(_newCollectionItem(c));
      case SyncChangeKind.localNew:
        await _addCollectionToDiscogs(c);
      case SyncChangeKind.conflict
          when c.reason == SyncConflictReason.removedOnDiscogs:
        keep
            ? await _addCollectionToDiscogs(c)
            : await _collection.remove(c.localId!);
      default:
        // localChanged, remoteChanged, conflict, duplicate.
        final item = (await _collection.getById(c.localId!))!;
        final local = SyncFields.ofCollection(item);
        if (keep) {
          await _pushCollectionFields(
            folderId: c.folderId ?? _kDefaultFolder,
            releaseId: c.releaseId,
            instanceId: c.instanceId!,
            from: local,
            onDiscogs: c.remote ?? const SyncFields(),
          );
          await _saveCollection(c.instanceId!, item);
        } else {
          final taken = _takeRemote(item, c.remote!);
          await _saveCollection(c.instanceId!, taken);
        }
    }
  }

  Future<void> _addCollectionToDiscogs(SyncChange c) async {
    final item = (await _collection.getById(c.localId!))!;
    final instanceId = await _retry(
      () => _api.addToCollection(_user, c.releaseId, _token),
    );
    if (instanceId == null) throw const UnexpectedApiError(201);
    await _pushCollectionFields(
      folderId: _kDefaultFolder,
      releaseId: c.releaseId,
      instanceId: instanceId,
      from: SyncFields.ofCollection(item),
      onDiscogs: const SyncFields(),
    );
    await _saveCollection(instanceId, item);
  }

  /// Sends only the fields that differ from what Discogs has.
  Future<void> _pushCollectionFields({
    required int folderId,
    required int releaseId,
    required int instanceId,
    required SyncFields from,
    required SyncFields onDiscogs,
  }) async {
    for (final (field, value, current) in [
      (_kMediaField, from.media, onDiscogs.media),
      (_kSleeveField, from.sleeve, onDiscogs.sleeve),
      (_kNotesField, from.notes, onDiscogs.notes),
    ]) {
      if (value == current) continue;
      await _retry(
        () => _api.editCollectionField(
          _user,
          folderId: folderId,
          releaseId: releaseId,
          instanceId: instanceId,
          fieldId: field,
          value: value,
          token: _token,
        ),
      );
    }
  }

  /// Takes the Discogs values, except ones the app can't hold.
  CollectionItem _takeRemote(CollectionItem item, SyncFields remote) =>
      item.copyWith(
        mediaCondition:
            SyncFields.conditionFromLabel(remote.media) ?? item.mediaCondition,
        sleeveCondition:
            SyncFields.conditionFromLabel(remote.sleeve) ??
            item.sleeveCondition,
        notes: remote.notes,
      );

  /// Saves the linked, synced item; its own fields become the baseline.
  Future<void> _saveCollection(int instanceId, CollectionItem updated) =>
      _collection.update(
        updated.copyWith(
          discogsInstanceId: instanceId,
          syncStatus: SyncStatus.synced,
          syncBaseline: SyncFields.ofCollection(updated),
          updatedAt: DateTime.now(),
        ),
      );

  CollectionItem _newCollectionItem(SyncChange c) {
    final now = DateTime.now();
    final remote = c.remote ?? const SyncFields();
    final item = CollectionItem(
      id: _newId(),
      discogsReleaseId: c.releaseId,
      discogsInstanceId: c.instanceId,
      artist: c.artist,
      title: c.title,
      year: c.year,
      coverUrl: c.thumbUrl,
      mediaCondition:
          SyncFields.conditionFromLabel(remote.media) ?? RecordCondition.notSet,
      sleeveCondition:
          SyncFields.conditionFromLabel(remote.sleeve) ??
          RecordCondition.notSet,
      notes: remote.notes.isEmpty ? null : remote.notes,
      tags: const [],
      syncStatus: SyncStatus.synced,
      createdAt: c.dateAdded?.toLocal() ?? now,
      updatedAt: now,
    );
    return item.copyWith(syncBaseline: SyncFields.ofCollection(item));
  }

  // ---------------------------------------------------------------------------
  // Wishlist
  // ---------------------------------------------------------------------------

  Future<void> _applyWishlist(SyncChange c, SyncChoice choice) async {
    final keep = choice == SyncChoice.keepLocal;
    switch (c.kind) {
      case SyncChangeKind.pendingDeletion:
        await _retry(() => _api.removeFromWantlist(_user, c.releaseId, _token));
        await _deletions.removeByRelease(
          c.releaseId,
          DeletionEntityType.wishlist,
        );
      case SyncChangeKind.remoteNew:
        final now = DateTime.now();
        final notes = c.remote?.notes ?? '';
        await _wishlist.add(
          WishlistItem(
            id: _newId(),
            discogsReleaseId: c.releaseId,
            artist: c.artist,
            title: c.title,
            year: c.year,
            coverUrl: c.thumbUrl,
            priority: WishlistPriority.medium,
            notes: notes.isEmpty ? null : notes,
            syncStatus: SyncStatus.synced,
            syncBaseline: SyncFields(notes: notes),
            createdAt: c.dateAdded?.toLocal() ?? now,
            updatedAt: now,
          ),
        );
      case SyncChangeKind.localNew:
        await _addWishlistToDiscogs(c);
      case SyncChangeKind.conflict
          when c.reason == SyncConflictReason.removedOnDiscogs:
        keep
            ? await _addWishlistToDiscogs(c)
            : await _wishlist.remove(c.localId!);
      default:
        final item = (await _wishlist.getById(c.localId!))!;
        if (keep) {
          await _sendWantlistNotes(c.releaseId, item.notes ?? '');
          await _saveWishlist(item);
        } else {
          final notes = c.remote!.notes;
          await _saveWishlist(item.copyWith(notes: notes));
        }
    }
  }

  Future<void> _addWishlistToDiscogs(SyncChange c) async {
    final item = (await _wishlist.getById(c.localId!))!;
    await _retry(() => _api.addToWantlist(_user, c.releaseId, _token));
    final notes = item.notes ?? '';
    if (notes.isNotEmpty) await _sendWantlistNotes(c.releaseId, notes);
    await _saveWishlist(item);
  }

  Future<void> _sendWantlistNotes(int releaseId, String notes) async {
    final stored = await _retry(
      () => _api.editWantlistNotes(_user, releaseId, notes, _token),
    );
    // Discogs ignores empty notes, so clearing them there isn't possible.
    if (stored != notes) throw const _NotesNotCleared();
  }

  Future<void> _saveWishlist(WishlistItem item) => _wishlist.update(
    item.copyWith(
      syncStatus: SyncStatus.synced,
      syncBaseline: SyncFields.ofWishlist(item),
      updatedAt: DateTime.now(),
    ),
  );

  // ---------------------------------------------------------------------------

  /// Same 429 policy as the exports: wait 60 s, at most 3 retries.
  Future<T> _retry<T>(Future<T> Function() call) async {
    var attempts = 0;
    while (true) {
      try {
        return await call();
      } on RateLimitedError {
        if (attempts >= _kMaxRetries) rethrow;
        attempts++;
        await _delay(_kRateLimitRetryDelay);
      }
    }
  }

  static String _safeMessage(AppError e) => switch (e) {
    NetworkError() => 'No connection',
    InvalidTokenError() || NoTokenError() => 'Discogs account not linked',
    RateLimitedError() => 'Discogs is busy, try again later',
    DiscogsUnavailableError() => 'Discogs is unavailable',
    _ => 'Could not sync this record',
  };
}

class _NotesNotCleared implements Exception {
  const _NotesNotCleared();
}
