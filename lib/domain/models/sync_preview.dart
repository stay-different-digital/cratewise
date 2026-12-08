import 'sync_fields.dart';

/// What a two-way sync would do with one record (US-119).
enum SyncChangeKind {
  /// Only local: would be added to Discogs.
  localNew,

  /// Only on Discogs: would be added locally.
  remoteNew,

  /// Changed locally since the last sync: would be sent to Discogs.
  localChanged,

  /// Changed on Discogs since the last sync: would be taken over locally.
  remoteChanged,

  /// Deleted locally, still on Discogs, awaiting removal there (US-72).
  pendingDeletion,

  /// An unlinked local copy of a release that is also on Discogs: they would
  /// be linked. Needs a choice when their fields differ.
  duplicate,

  /// Both sides changed, there is no baseline yet, or the record disappeared
  /// from Discogs. Never resolved without the user's choice.
  conflict,

  /// A Discogs value the app can't represent (e.g. sleeve "Generic").
  unsupported,
}

/// Why a [SyncChangeKind.conflict] is a conflict.
enum SyncConflictReason { bothChanged, noBaseline, removedOnDiscogs }

/// The user's choice for a record that needs one.
enum SyncChoice { keepLocal, takeRemote, skip }

class SyncChange {
  const SyncChange({
    required this.kind,
    required this.releaseId,
    required this.artist,
    required this.title,
    this.localId,
    this.instanceId,
    this.local,
    this.remote,
    this.reason,
    this.year,
    this.thumbUrl,
    this.dateAdded,
    this.folderId,
  });

  final SyncChangeKind kind;
  final int releaseId;
  final String artist;
  final String title;

  /// Local item id, when the record exists locally.
  final String? localId;

  /// Discogs collection instance id (collection only).
  final int? instanceId;

  /// Synced field values on each side, when that side has the record.
  final SyncFields? local;
  final SyncFields? remote;

  final SyncConflictReason? reason;

  /// Discogs details, set when the record is on Discogs; used to create the
  /// local item and to address the collection instance's folder.
  final int? year;
  final String? thumbUrl;
  final DateTime? dateAdded;
  final int? folderId;

  /// Whether the user must pick a direction before anything is written.
  /// Removing something from Discogs is destructive, so it is opt-in too.
  bool get needsChoice => switch (kind) {
    SyncChangeKind.conflict || SyncChangeKind.pendingDeletion => true,
    SyncChangeKind.duplicate => local != remote,
    _ => false,
  };

  /// What happens when the user doesn't choose: the safe default.
  SyncChoice get defaultChoice => switch (kind) {
    SyncChangeKind.localNew || SyncChangeKind.localChanged => .keepLocal,
    SyncChangeKind.remoteNew || SyncChangeKind.remoteChanged => .takeRemote,
    SyncChangeKind.duplicate when !needsChoice => .keepLocal,
    _ => .skip,
  };
}

class SyncPreview {
  const SyncPreview({required this.collection, required this.wishlist});

  final List<SyncChange> collection;
  final List<SyncChange> wishlist;

  bool get isEmpty => collection.isEmpty && wishlist.isEmpty;
}
