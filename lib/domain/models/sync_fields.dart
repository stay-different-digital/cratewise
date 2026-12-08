import 'collection_item.dart';
import 'wishlist_item.dart';

/// The fields that exist both locally and on Discogs and can be synced in
/// both directions (US-119), in Discogs' own spelling: conditions are the
/// Discogs dropdown labels (`RecordCondition.label`), '' means "not set".
///
/// Stored per item as the *baseline*: the values both sides agreed on at the
/// last sync. Comparing each side to the baseline tells which side changed.
class SyncFields {
  const SyncFields({this.media = '', this.sleeve = '', this.notes = ''});

  /// Wishlist items only carry [notes].
  final String media;
  final String sleeve;
  final String notes;

  factory SyncFields.ofCollection(CollectionItem i) => SyncFields(
    media: _condition(i.mediaCondition),
    sleeve: _condition(i.sleeveCondition),
    notes: i.notes ?? '',
  );

  factory SyncFields.ofWishlist(WishlistItem i) =>
      SyncFields(notes: i.notes ?? '');

  static String _condition(RecordCondition c) =>
      c == RecordCondition.notSet ? '' : c.label;

  /// Local condition for a Discogs label; null when the app has no matching
  /// value (e.g. Discogs' sleeve options "Generic" and "No Cover").
  static RecordCondition? conditionFromLabel(String label) {
    if (label.isEmpty) return RecordCondition.notSet;
    for (final c in RecordCondition.values) {
      if (c != RecordCondition.notSet && c.label == label) return c;
    }
    return null;
  }

  Map<String, String> toJson() => {
    'media': media,
    'sleeve': sleeve,
    'notes': notes,
  };

  factory SyncFields.fromJson(Map<String, dynamic> json) => SyncFields(
    media: json['media'] as String? ?? '',
    sleeve: json['sleeve'] as String? ?? '',
    notes: json['notes'] as String? ?? '',
  );

  @override
  bool operator ==(Object other) =>
      other is SyncFields &&
      other.media == media &&
      other.sleeve == sleeve &&
      other.notes == notes;

  @override
  int get hashCode => Object.hash(media, sleeve, notes);

  @override
  String toString() => 'SyncFields($media, $sleeve, $notes)';
}
