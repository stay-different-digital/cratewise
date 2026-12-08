import 'dart:convert';

import 'package:cratewise/application/services/sync_diff.dart';
import 'package:cratewise/application/use_cases/apply_sync_changes_use_case.dart';
import 'package:cratewise/domain/models/collection_item.dart';
import 'package:cratewise/domain/models/import_export_status.dart';
import 'package:cratewise/domain/models/pending_discogs_deletion.dart';
import 'package:cratewise/domain/models/sync_fields.dart';
import 'package:cratewise/domain/models/sync_preview.dart';
import 'package:cratewise/domain/models/sync_status.dart';
import 'package:cratewise/domain/models/wishlist_item.dart';
import 'package:cratewise/domain/repositories/token_storage.dart';
import 'package:cratewise/infrastructure/discogs/discogs_api_client.dart';
import 'package:cratewise/infrastructure/discogs/dto/discogs_collection_item.dart';
import 'package:cratewise/infrastructure/local_database/app_database.dart';
import 'package:cratewise/infrastructure/local_database/local_collection_repository.dart';
import 'package:cratewise/infrastructure/local_database/local_import_export_job_repository.dart';
import 'package:cratewise/infrastructure/local_database/local_import_export_row_result_repository.dart';
import 'package:cratewise/infrastructure/local_database/local_pending_discogs_deletion_repository.dart';
import 'package:cratewise/infrastructure/local_database/local_wishlist_repository.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

class _Tokens implements TokenStorage {
  @override
  Future<String?> loadToken() async => 'tok';
  @override
  Future<String?> loadUsername() async => 'digger';
  @override
  Future<void> saveCredentials({
    required String token,
    required String username,
  }) async {}
  @override
  Future<void> deleteCredentials() async {}
}

const _nm = 'Near Mint (NM or M-)';
final _t = DateTime(2026);

void main() {
  late AppDatabase db;
  late LocalCollectionRepository collection;
  late LocalWishlistRepository wishlist;
  late LocalPendingDiscogsDeletionRepository deletions;
  late LocalImportExportJobRepository jobs;
  late List<http.Request> requests;
  late List<Duration> delays;
  late Future<http.Response> Function(http.Request) respond;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    collection = LocalCollectionRepository(db);
    wishlist = LocalWishlistRepository(db);
    deletions = LocalPendingDiscogsDeletionRepository(db);
    jobs = LocalImportExportJobRepository(db);
    requests = [];
    delays = [];
    respond = (req) async => switch (req.method) {
      'POST' when req.url.path.endsWith('/releases/1') => http.Response(
        jsonEncode({'instance_id': 77}),
        201,
      ),
      'POST' when req.url.path.contains('/fields/') => http.Response('', 204),
      'POST' => http.Response(req.body.isEmpty ? '{}' : req.body, 200),
      'PUT' => http.Response('{}', 201),
      'DELETE' => http.Response('', 204),
      _ => http.Response('', 404),
    };
  });
  tearDown(() => db.close());

  ApplySyncChangesUseCase useCase() => ApplySyncChangesUseCase(
    collection: collection,
    wishlist: wishlist,
    deletions: deletions,
    jobs: jobs,
    rows: LocalImportExportRowResultRepository(db),
    storage: _Tokens(),
    apiClient: DiscogsApiClient(
      httpClient: MockClient((req) {
        requests.add(req);
        return respond(req);
      }),
      delay: (_) async {},
    ),
    delay: (d) async => delays.add(d),
  );

  CollectionItem local(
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
    title: 'T',
    mediaCondition: media,
    sleeveCondition: RecordCondition.notSet,
    notes: notes,
    tags: const [],
    syncBaseline: baseline,
    createdAt: _t,
    updatedAt: _t,
  );

  DiscogsCollectionItemDto remote(int release, int instance, SyncFields f) =>
      DiscogsCollectionItemDto(
        releaseId: release,
        instanceId: instance,
        dateAdded: '2025-05-01T10:00:00-07:00',
        rating: 0,
        folderId: 5,
        title: 'T',
        artist: 'A',
        label: '',
        catno: '',
        format: '',
        genres: const [],
        fields: f,
      );

  Future<ApplySyncDone> run(
    List<SyncChange> c, {
    List<SyncChange> w = const [],
    Map<SyncChange, SyncChoice> choices = const {},
  }) async =>
      await useCase().execute(SyncPreview(collection: c, wishlist: w), choices)
          as ApplySyncDone;

  test('local change sends only the changed field to the right folder, then '
      'nothing is left to sync', () async {
    await collection.add(
      local(
        'a',
        2,
        instance: 20,
        media: RecordCondition.nearMint,
        baseline: const SyncFields(),
      ),
    );
    final discogs = [remote(2, 20, const SyncFields())];
    final preview = diffCollection(
      local: await collection.getAll(),
      remote: discogs,
    );
    final done = await run(preview);

    expect(done.applied, 1);
    expect(requests.single.method, 'POST');
    expect(
      requests.single.url.path,
      '/users/digger/collection/folders/5/releases/2/instances/20/fields/1',
    );
    expect(requests.single.url.queryParameters['value'], _nm);

    // Idempotent: Discogs now has the value; a fresh diff is empty.
    final after = await collection.getById('a');
    expect(after!.syncBaseline, const SyncFields(media: _nm));
    expect(
      diffCollection(
        local: [after],
        remote: [remote(2, 20, const SyncFields(media: _nm))],
      ),
      isEmpty,
    );
  });

  test('remote change is taken over locally without any request', () async {
    await collection.add(
      local('a', 2, instance: 20, baseline: const SyncFields()),
    );
    final preview = diffCollection(
      local: await collection.getAll(),
      remote: [remote(2, 20, const SyncFields(media: _nm, notes: 'n'))],
    );
    await run(preview);
    final after = (await collection.getById('a'))!;
    expect(after.mediaCondition, RecordCondition.nearMint);
    expect(after.notes, 'n');
    expect(after.syncBaseline, const SyncFields(media: _nm, notes: 'n'));
    expect(requests, isEmpty);
  });

  test('remote-new record is created locally with its baseline', () async {
    final preview = diffCollection(
      local: const [],
      remote: [remote(3, 30, const SyncFields(notes: 'x'))],
    );
    await run(preview);
    final created = (await collection.getAll()).single;
    expect(created.discogsInstanceId, 30);
    expect(created.notes, 'x');
    expect(created.syncStatus, SyncStatus.synced);
    expect(created.syncBaseline, const SyncFields(notes: 'x'));
    expect(requests, isEmpty);
  });

  test('local-new record is added to Discogs and its fields pushed', () async {
    await collection.add(local('a', 1, notes: 'mine'));
    final preview = diffCollection(
      local: await collection.getAll(),
      remote: const [],
    );
    await run(preview);
    expect(requests.map((r) => r.url.path), [
      '/users/digger/collection/folders/1/releases/1',
      '/users/digger/collection/folders/1/releases/1/instances/77/fields/3',
    ]);
    final after = (await collection.getById('a'))!;
    expect(after.discogsInstanceId, 77);
    expect(after.syncStatus, SyncStatus.synced);
  });

  test('conflicts, skips and unsupported changes write nothing by '
      'default', () async {
    await collection.add(local('a', 1, instance: 10, notes: 'mine'));
    await collection.add(
      local('b', 2, instance: 20, baseline: const SyncFields()),
    );
    final preview = diffCollection(
      local: await collection.getAll(),
      remote: [
        remote(1, 10, const SyncFields(notes: 'theirs')),
        remote(2, 20, const SyncFields(sleeve: 'Generic')),
      ],
    );
    expect(preview.map((c) => c.kind), [
      SyncChangeKind.conflict,
      SyncChangeKind.unsupported,
    ]);
    final done = await run(preview);
    expect(done.skipped, 2);
    expect(requests, isEmpty);
  });

  test('a conflict resolved with "use Discogs" updates locally', () async {
    await collection.add(local('a', 1, instance: 10, notes: 'mine'));
    final preview = diffCollection(
      local: await collection.getAll(),
      remote: [remote(1, 10, const SyncFields(notes: 'theirs'))],
    );
    await run(preview, choices: {preview.single: SyncChoice.takeRemote});
    expect((await collection.getById('a'))!.notes, 'theirs');
  });

  test('pending removal is only sent when chosen, then the tombstone '
      'goes', () async {
    await deletions.add(
      PendingDiscogsDeletion(
        id: 't',
        entityType: DeletionEntityType.collection,
        discogsReleaseId: 1,
        discogsInstanceId: 10,
        artist: 'A',
        title: 'T',
        createdAt: _t,
      ),
    );
    final preview = diffCollection(
      local: const [],
      remote: [remote(1, 10, const SyncFields())],
      tombstones: await deletions.getByType(DeletionEntityType.collection),
    );
    await run(preview);
    expect(requests, isEmpty);

    await run(preview, choices: {preview.single: SyncChoice.keepLocal});
    expect(requests.single.method, 'DELETE');
    expect(await deletions.getByType(DeletionEntityType.collection), isEmpty);
  });

  test('wishlist: local notes change is sent to Discogs', () async {
    await wishlist.add(
      WishlistItem(
        id: 'w',
        discogsReleaseId: 9,
        artist: 'A',
        title: 'T',
        priority: WishlistPriority.medium,
        notes: 'new',
        syncBaseline: const SyncFields(),
        createdAt: _t,
        updatedAt: _t,
      ),
    );
    final change = SyncChange(
      kind: SyncChangeKind.localChanged,
      releaseId: 9,
      artist: 'A',
      title: 'T',
      localId: 'w',
      local: const SyncFields(notes: 'new'),
      remote: const SyncFields(),
    );
    await run(const [], w: [change]);
    expect(requests.single.url.path, '/users/digger/wants/9');
    expect(jsonDecode(requests.single.body), {'notes': 'new'});
    expect(
      (await wishlist.getById('w'))!.syncBaseline,
      const SyncFields(notes: 'new'),
    );
  });

  test('429 waits 60 s and retries the same request', () async {
    await collection.add(
      local('a', 2, instance: 20, notes: 'n', baseline: const SyncFields()),
    );
    var first = true;
    final normal = respond;
    respond = (req) async {
      if (first) {
        first = false;
        return http.Response('', 429);
      }
      return normal(req);
    };
    final preview = diffCollection(
      local: await collection.getAll(),
      remote: [remote(2, 20, const SyncFields())],
    );
    final done = await run(preview);
    expect(done.applied, 1);
    expect(delays, contains(const Duration(seconds: 60)));
    expect(requests, hasLength(2));
  });

  test('a lost connection stops the run and is recorded in the '
      'history', () async {
    await collection.add(local('a', 1));
    await collection.add(local('b', 2));
    respond = (_) async => throw http.ClientException('offline');
    final preview = diffCollection(
      local: await collection.getAll(),
      remote: const [],
    );
    final done = await run(preview);
    expect(done.stoppedEarly, isTrue);
    expect(done.failed, 1);
    expect(requests, hasLength(1));
    final job = (await jobs.getRecent()).single;
    expect(job.status, ImportExportStatus.completedWithErrors);
    expect(job.failedItems, 1);
    // Nothing changed locally, so the next preview shows both again.
    expect(
      (await collection.getAll()).every((i) => i.discogsInstanceId == null),
      isTrue,
    );
  });

  test('wishlist: Discogs not clearing notes is reported as failed, '
      'local stays unsynced', () async {
    await wishlist.add(
      WishlistItem(
        id: 'w',
        discogsReleaseId: 9,
        artist: 'A',
        title: 'T',
        priority: WishlistPriority.medium,
        syncBaseline: const SyncFields(notes: 'old'),
        createdAt: _t,
        updatedAt: _t,
      ),
    );
    respond = (_) async => http.Response(jsonEncode({'notes': 'old'}), 200);
    final change = SyncChange(
      kind: SyncChangeKind.localChanged,
      releaseId: 9,
      artist: 'A',
      title: 'T',
      localId: 'w',
      local: const SyncFields(),
      remote: const SyncFields(notes: 'old'),
    );
    final done = await run(const [], w: [change]);
    expect(done.failed, 1);
    expect(done.stoppedEarly, isFalse);
    expect(
      (await wishlist.getById('w'))!.syncBaseline,
      const SyncFields(notes: 'old'),
    );
  });
}
