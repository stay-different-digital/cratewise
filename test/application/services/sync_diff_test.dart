import 'package:cratewise/application/services/sync_diff.dart';
import 'package:cratewise/domain/models/collection_item.dart';
import 'package:cratewise/domain/models/pending_discogs_deletion.dart';
import 'package:cratewise/domain/models/sync_fields.dart';
import 'package:cratewise/domain/models/sync_preview.dart';
import 'package:cratewise/domain/models/wishlist_item.dart';
import 'package:cratewise/infrastructure/discogs/dto/discogs_collection_item.dart';
import 'package:cratewise/infrastructure/discogs/dto/discogs_wantlist_item.dart';
import 'package:flutter_test/flutter_test.dart';

final _t = DateTime(2026);
const _nm = 'Near Mint (NM or M-)';
const _vg = 'Very Good (VG)';

CollectionItem _local(
  String id,
  int release, {
  int? instance,
  RecordCondition media = RecordCondition.notSet,
  String? notes,
  SyncFields? baseline,
}) => CollectionItem(
  id: id,
  discogsReleaseId: release,
  discogsInstanceId: instance,
  artist: 'A',
  title: 'T$release',
  mediaCondition: media,
  sleeveCondition: RecordCondition.notSet,
  notes: notes,
  tags: const [],
  syncBaseline: baseline,
  createdAt: _t,
  updatedAt: _t,
);

DiscogsCollectionItemDto _remote(
  int release,
  int instance, {
  SyncFields fields = const SyncFields(),
}) => DiscogsCollectionItemDto(
  releaseId: release,
  instanceId: instance,
  dateAdded: '',
  rating: 0,
  folderId: 1,
  title: 'T$release',
  artist: 'A',
  label: '',
  catno: '',
  format: '',
  genres: const [],
  fields: fields,
);

SyncChange _only(List<SyncChange> c) {
  expect(c, hasLength(1));
  return c.single;
}

void main() {
  group('diffCollection', () {
    test('identical linked items produce no change', () {
      expect(
        diffCollection(
          local: [_local('a', 1, instance: 10, notes: 'x')],
          remote: [_remote(1, 10, fields: const SyncFields(notes: 'x'))],
        ),
        isEmpty,
      );
    });

    test('local-only unlinked item is localNew; remote-only is remoteNew', () {
      final c = diffCollection(
        local: [_local('a', 1)],
        remote: [_remote(2, 20)],
      );
      expect(c.map((x) => x.kind), [
        SyncChangeKind.remoteNew,
        SyncChangeKind.localNew,
      ]);
      expect(c.every((x) => !x.needsChoice), isTrue);
    });

    test('only local moved from the baseline → localChanged', () {
      final change = _only(
        diffCollection(
          local: [
            _local(
              'a',
              1,
              instance: 10,
              media: RecordCondition.nearMint,
              baseline: const SyncFields(),
            ),
          ],
          remote: [_remote(1, 10)],
        ),
      );
      expect(change.kind, SyncChangeKind.localChanged);
      expect(change.defaultChoice, SyncChoice.keepLocal);
    });

    test('only Discogs moved from the baseline → remoteChanged', () {
      final change = _only(
        diffCollection(
          local: [_local('a', 1, instance: 10, baseline: const SyncFields())],
          remote: [_remote(1, 10, fields: const SyncFields(media: _nm))],
        ),
      );
      expect(change.kind, SyncChangeKind.remoteChanged);
      expect(change.defaultChoice, SyncChoice.takeRemote);
    });

    test('both moved → conflict that needs a choice, default skip', () {
      final change = _only(
        diffCollection(
          local: [
            _local(
              'a',
              1,
              instance: 10,
              media: RecordCondition.nearMint,
              baseline: const SyncFields(),
            ),
          ],
          remote: [_remote(1, 10, fields: const SyncFields(media: _vg))],
        ),
      );
      expect(change.kind, SyncChangeKind.conflict);
      expect(change.reason, SyncConflictReason.bothChanged);
      expect(change.needsChoice, isTrue);
      expect(change.defaultChoice, SyncChoice.skip);
    });

    test('a difference without baseline is a conflict (first sync)', () {
      final change = _only(
        diffCollection(
          local: [_local('a', 1, instance: 10, notes: 'mine')],
          remote: [_remote(1, 10, fields: const SyncFields(notes: 'theirs'))],
        ),
      );
      expect(change.reason, SyncConflictReason.noBaseline);
    });

    test('Discogs values the app cannot hold are unsupported', () {
      final change = _only(
        diffCollection(
          local: [_local('a', 1, instance: 10, baseline: const SyncFields())],
          remote: [_remote(1, 10, fields: const SyncFields(sleeve: 'Generic'))],
        ),
      );
      expect(change.kind, SyncChangeKind.unsupported);
      expect(change.defaultChoice, SyncChoice.skip);
    });

    test('tombstoned instance still on Discogs → pendingDeletion, opt-in', () {
      final change = _only(
        diffCollection(
          local: const [],
          remote: [_remote(1, 10)],
          tombstones: [
            PendingDiscogsDeletion(
              id: 't',
              entityType: DeletionEntityType.collection,
              discogsReleaseId: 1,
              discogsInstanceId: 10,
              artist: 'A',
              title: 'T1',
              createdAt: _t,
            ),
          ],
        ),
      );
      expect(change.kind, SyncChangeKind.pendingDeletion);
      expect(change.needsChoice, isTrue);
      expect(change.defaultChoice, SyncChoice.skip);
    });

    test('linked item gone from Discogs → conflict removedOnDiscogs', () {
      final change = _only(
        diffCollection(local: [_local('a', 1, instance: 10)], remote: const []),
      );
      expect(change.reason, SyncConflictReason.removedOnDiscogs);
    });

    test('unlinked local copy + Discogs instance → duplicate; one instance '
        'claims one copy', () {
      final c = diffCollection(
        local: [_local('a', 1), _local('b', 1)],
        remote: [_remote(1, 10)],
      );
      expect(c.map((x) => x.kind), [
        SyncChangeKind.duplicate,
        SyncChangeKind.localNew,
      ]);
      expect(c.first.localId, 'a');
      expect(c.first.needsChoice, isFalse);
      expect(c.first.defaultChoice, SyncChoice.keepLocal);
    });

    test('duplicate with differing fields needs a choice', () {
      final change = _only(
        diffCollection(
          local: [_local('a', 1, notes: 'mine')],
          remote: [_remote(1, 10, fields: const SyncFields(notes: 'theirs'))],
        ),
      );
      expect(change.kind, SyncChangeKind.duplicate);
      expect(change.needsChoice, isTrue);
    });
  });

  group('diffWishlist', () {
    WishlistItem w(int release, {String? notes, SyncFields? baseline}) =>
        WishlistItem(
          id: 'w$release',
          discogsReleaseId: release,
          artist: 'A',
          title: 'T',
          priority: WishlistPriority.medium,
          notes: notes,
          syncBaseline: baseline,
          createdAt: _t,
          updatedAt: _t,
        );
    DiscogsWantlistItemDto r(int release, {String? notes}) =>
        DiscogsWantlistItemDto(
          releaseId: release,
          dateAdded: '',
          rating: 0,
          title: 'T',
          artist: 'A',
          label: '',
          catno: '',
          format: '',
          genres: const [],
          notes: notes,
        );

    test('notes changed on Discogs only → remoteChanged', () {
      final change = _only(
        diffWishlist(
          local: [w(1, baseline: const SyncFields())],
          remote: [r(1, notes: 'new')],
        ),
      );
      expect(change.kind, SyncChangeKind.remoteChanged);
    });

    test('never-synced local item is localNew; synced one gone from '
        'Discogs is a conflict', () {
      final c = diffWishlist(
        local: [
          w(1),
          w(2, baseline: const SyncFields()),
        ],
        remote: const [],
      );
      expect(c.map((x) => x.kind), [
        SyncChangeKind.localNew,
        SyncChangeKind.conflict,
      ]);
    });

    test('tombstoned release still wanted → pendingDeletion', () {
      final change = _only(
        diffWishlist(
          local: const [],
          remote: [r(1)],
          tombstones: [
            PendingDiscogsDeletion(
              id: 't',
              entityType: DeletionEntityType.wishlist,
              discogsReleaseId: 1,
              artist: 'A',
              title: 'T',
              createdAt: _t,
            ),
          ],
        ),
      );
      expect(change.kind, SyncChangeKind.pendingDeletion);
    });
  });

  group('SyncFields', () {
    test('maps local items to Discogs spelling', () {
      final f = SyncFields.ofCollection(
        _local('a', 1, media: RecordCondition.nearMint, notes: 'n'),
      );
      expect(f, const SyncFields(media: _nm, notes: 'n'));
    });

    test('conditionFromLabel: known, empty and unsupported labels', () {
      expect(SyncFields.conditionFromLabel(_vg), RecordCondition.veryGood);
      expect(SyncFields.conditionFromLabel(''), RecordCondition.notSet);
      expect(SyncFields.conditionFromLabel('No Cover'), isNull);
    });
  });

  test('collection DTO reads Discogs fields 1–3 from notes', () {
    final dto = DiscogsCollectionItemDto.fromJson({
      'id': 1,
      'instance_id': 10,
      'basic_information': {'title': 'T'},
      'notes': [
        {'field_id': 1, 'value': _nm},
        {'field_id': 3, 'value': 'hello'},
        {'field_id': 4, 'value': '120'},
      ],
    });
    expect(dto.fields, const SyncFields(media: _nm, notes: 'hello'));
  });
}
