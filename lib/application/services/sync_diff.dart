import '../../domain/models/collection_item.dart';
import '../../domain/models/pending_discogs_deletion.dart';
import '../../domain/models/sync_fields.dart';
import '../../domain/models/sync_preview.dart';
import '../../domain/models/wishlist_item.dart';
import '../../infrastructure/discogs/dto/discogs_collection_item.dart';
import '../../infrastructure/discogs/dto/discogs_wantlist_item.dart';

/// Pure classification of local vs Discogs records for the two-way sync
/// preview (US-119). Writes nothing; the UI only renders the result.
///
/// Rules are conservative: a difference is only a one-way change when the
/// stored baseline proves which side moved; otherwise it is a conflict.

List<SyncChange> diffCollection({
  required List<CollectionItem> local,
  required List<DiscogsCollectionItemDto> remote,
  List<PendingDiscogsDeletion> tombstones = const [],
}) {
  final changes = <SyncChange>[];
  final linked = {
    for (final l in local)
      if (l.discogsInstanceId != null) l.discogsInstanceId!: l,
  };
  final unlinkedByRelease = <int, List<CollectionItem>>{};
  for (final l in local) {
    if (l.discogsInstanceId == null) {
      unlinkedByRelease.putIfAbsent(l.discogsReleaseId, () => []).add(l);
    }
  }
  final remoteInstances = {for (final r in remote) r.instanceId};

  for (final r in remote) {
    final deleted = tombstones.any(
      (t) =>
          t.entityType == DeletionEntityType.collection &&
          t.discogsReleaseId == r.releaseId &&
          (t.discogsInstanceId == null || t.discogsInstanceId == r.instanceId),
    );
    final pair = linked[r.instanceId];
    final copies = unlinkedByRelease[r.releaseId];
    if (deleted) {
      changes.add(_remoteOnly(r, SyncChangeKind.pendingDeletion));
    } else if (pair != null) {
      final change = _comparePair(
        local: SyncFields.ofCollection(pair),
        remote: r.fields,
        baseline: pair.syncBaseline,
        releaseId: r.releaseId,
        artist: pair.artist,
        title: pair.title,
        localId: pair.id,
        instanceId: r.instanceId,
        folderId: r.folderId,
      );
      if (change != null) changes.add(change);
    } else if (copies != null && copies.isNotEmpty) {
      final copy = copies.removeAt(0);
      changes.add(
        SyncChange(
          kind: _unsupported(r.fields)
              ? SyncChangeKind.unsupported
              : SyncChangeKind.duplicate,
          releaseId: r.releaseId,
          artist: copy.artist,
          title: copy.title,
          localId: copy.id,
          instanceId: r.instanceId,
          local: SyncFields.ofCollection(copy),
          remote: r.fields,
          folderId: r.folderId,
          dateAdded: DateTime.tryParse(r.dateAdded),
        ),
      );
    } else {
      changes.add(_remoteOnly(r, SyncChangeKind.remoteNew));
    }
  }

  for (final l in local) {
    final instance = l.discogsInstanceId;
    if (instance != null && !remoteInstances.contains(instance)) {
      changes.add(
        _localOnly(
          l.discogsReleaseId,
          l.artist,
          l.title,
          l.id,
          SyncFields.ofCollection(l),
          kind: SyncChangeKind.conflict,
          reason: SyncConflictReason.removedOnDiscogs,
          instanceId: instance,
        ),
      );
    }
  }
  for (final copies in unlinkedByRelease.values) {
    for (final l in copies) {
      changes.add(
        _localOnly(
          l.discogsReleaseId,
          l.artist,
          l.title,
          l.id,
          SyncFields.ofCollection(l),
          kind: SyncChangeKind.localNew,
        ),
      );
    }
  }
  return changes;
}

List<SyncChange> diffWishlist({
  required List<WishlistItem> local,
  required List<DiscogsWantlistItemDto> remote,
  List<PendingDiscogsDeletion> tombstones = const [],
}) {
  final changes = <SyncChange>[];
  final localByRelease = {for (final l in local) l.discogsReleaseId: l};
  final remoteReleases = {for (final r in remote) r.releaseId};
  final deletedReleases = {
    for (final t in tombstones)
      if (t.entityType == DeletionEntityType.wishlist) t.discogsReleaseId,
  };

  for (final r in remote) {
    final remoteFields = SyncFields(notes: r.notes ?? '');
    final l = localByRelease[r.releaseId];
    if (deletedReleases.contains(r.releaseId)) {
      changes.add(
        SyncChange(
          kind: SyncChangeKind.pendingDeletion,
          releaseId: r.releaseId,
          artist: r.artist,
          title: r.title,
          remote: remoteFields,
        ),
      );
    } else if (l != null) {
      final change = _comparePair(
        local: SyncFields.ofWishlist(l),
        remote: remoteFields,
        baseline: l.syncBaseline,
        releaseId: r.releaseId,
        artist: l.artist,
        title: l.title,
        localId: l.id,
      );
      if (change != null) changes.add(change);
    } else {
      changes.add(
        SyncChange(
          kind: SyncChangeKind.remoteNew,
          releaseId: r.releaseId,
          artist: r.artist,
          title: r.title,
          remote: remoteFields,
          year: r.year,
          thumbUrl: r.thumbUrl,
          dateAdded: DateTime.tryParse(r.dateAdded),
        ),
      );
    }
  }

  for (final l in local) {
    if (remoteReleases.contains(l.discogsReleaseId)) continue;
    // Once on Discogs and now gone there: the user decides. Never-synced
    // items are simply new.
    final wasOnDiscogs = l.syncBaseline != null;
    changes.add(
      _localOnly(
        l.discogsReleaseId,
        l.artist,
        l.title,
        l.id,
        SyncFields.ofWishlist(l),
        kind: wasOnDiscogs ? SyncChangeKind.conflict : SyncChangeKind.localNew,
        reason: wasOnDiscogs ? SyncConflictReason.removedOnDiscogs : null,
      ),
    );
  }
  return changes;
}

SyncChange? _comparePair({
  required SyncFields local,
  required SyncFields remote,
  required SyncFields? baseline,
  required int releaseId,
  required String artist,
  required String title,
  required String localId,
  int? instanceId,
  int? folderId,
}) {
  if (local == remote) return null;
  SyncChange make(SyncChangeKind kind, [SyncConflictReason? reason]) =>
      SyncChange(
        kind: kind,
        releaseId: releaseId,
        artist: artist,
        title: title,
        localId: localId,
        instanceId: instanceId,
        local: local,
        remote: remote,
        reason: reason,
        folderId: folderId,
      );

  final remoteChanged = baseline == null || remote != baseline;
  if (remoteChanged && _unsupported(remote)) {
    return make(SyncChangeKind.unsupported);
  }
  if (baseline == null) {
    return make(SyncChangeKind.conflict, SyncConflictReason.noBaseline);
  }
  final localChanged = local != baseline;
  if (localChanged && remoteChanged) {
    return make(SyncChangeKind.conflict, SyncConflictReason.bothChanged);
  }
  return make(
    localChanged ? SyncChangeKind.localChanged : SyncChangeKind.remoteChanged,
  );
}

bool _unsupported(SyncFields f) =>
    SyncFields.conditionFromLabel(f.media) == null ||
    SyncFields.conditionFromLabel(f.sleeve) == null;

SyncChange _remoteOnly(DiscogsCollectionItemDto r, SyncChangeKind kind) =>
    SyncChange(
      kind: kind,
      releaseId: r.releaseId,
      artist: r.artist,
      title: r.title,
      instanceId: r.instanceId,
      remote: r.fields,
      folderId: r.folderId,
      year: r.year,
      thumbUrl: r.thumbUrl,
      dateAdded: DateTime.tryParse(r.dateAdded),
    );

SyncChange _localOnly(
  int releaseId,
  String artist,
  String title,
  String localId,
  SyncFields fields, {
  required SyncChangeKind kind,
  SyncConflictReason? reason,
  int? instanceId,
}) => SyncChange(
  kind: kind,
  releaseId: releaseId,
  artist: artist,
  title: title,
  localId: localId,
  instanceId: instanceId,
  local: fields,
  reason: reason,
);
