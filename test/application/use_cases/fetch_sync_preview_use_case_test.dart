import 'dart:convert';

import 'package:cratewise/application/use_cases/fetch_sync_preview_use_case.dart';
import 'package:cratewise/domain/models/collection_item.dart';
import 'package:cratewise/domain/models/sync_fields.dart';
import 'package:cratewise/domain/models/sync_preview.dart';
import 'package:cratewise/domain/repositories/token_storage.dart';
import 'package:cratewise/infrastructure/discogs/discogs_api_client.dart';
import 'package:cratewise/infrastructure/local_database/app_database.dart';
import 'package:cratewise/infrastructure/local_database/local_collection_repository.dart';
import 'package:cratewise/infrastructure/local_database/local_pending_discogs_deletion_repository.dart';
import 'package:cratewise/infrastructure/local_database/local_wishlist_repository.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

const _secret = 'tok-SECRET-123';

class _Tokens implements TokenStorage {
  _Tokens({this.token = _secret});
  final String? token;
  @override
  Future<String?> loadToken() async => token;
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

Map<String, dynamic> _page(
  String key,
  List<Map<String, dynamic>> items, {
  int page = 1,
  int pages = 1,
}) => {
  'pagination': {'page': page, 'pages': pages, 'items': items.length},
  key: items,
};

Map<String, dynamic> _release(int id, int instance, {String notes = ''}) => {
  'id': id,
  'instance_id': instance,
  'basic_information': {
    'title': 'T$id',
    'artists': [
      {'name': 'A'},
    ],
  },
  if (notes.isNotEmpty)
    'notes': [
      {'field_id': 3, 'value': notes},
    ],
};

void main() {
  late AppDatabase db;
  late LocalCollectionRepository collection;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    collection = LocalCollectionRepository(db);
  });
  tearDown(() => db.close());

  FetchSyncPreviewUseCase useCase(
    Future<http.Response> Function(http.Request) handler, {
    TokenStorage? tokens,
    List<Duration>? delays,
  }) => FetchSyncPreviewUseCase(
    collection: collection,
    wishlist: LocalWishlistRepository(db),
    deletions: LocalPendingDiscogsDeletionRepository(db),
    storage: tokens ?? _Tokens(),
    apiClient: DiscogsApiClient(
      httpClient: MockClient(handler),
      delay: (_) async {},
    ),
    delay: (d) async => delays?.add(d),
  );

  test(
    'reads every page of both lists and classifies them; read-only',
    () async {
      await collection.add(
        CollectionItem(
          id: 'a',
          discogsReleaseId: 1,
          discogsInstanceId: 10,
          artist: 'A',
          title: 'T1',
          mediaCondition: RecordCondition.notSet,
          sleeveCondition: RecordCondition.notSet,
          tags: const [],
          syncBaseline: const SyncFields(),
          createdAt: DateTime(2026),
          updatedAt: DateTime(2026),
        ),
      );
      final methods = <String>{};
      final result = await useCase((req) async {
        methods.add(req.method);
        final page = int.parse(req.url.queryParameters['page']!);
        if (req.url.path.endsWith('/wants')) {
          return http.Response(jsonEncode(_page('wants', [])), 200);
        }
        final items = page == 1
            ? [_release(1, 10, notes: 'changed on Discogs')]
            : [_release(2, 20)];
        return http.Response(
          jsonEncode(_page('releases', items, page: page, pages: 2)),
          200,
        );
      }).execute();

      final preview = (result as SyncPreviewReady).preview;
      expect(preview.collection.map((c) => c.kind), [
        SyncChangeKind.remoteChanged,
        SyncChangeKind.remoteNew,
      ]);
      expect(preview.wishlist, isEmpty);
      expect(methods, {'GET'});
    },
  );

  test('no token → SyncPreviewNoToken without any request', () async {
    var calls = 0;
    final result = await useCase((_) async {
      calls++;
      return http.Response('{}', 200);
    }, tokens: _Tokens(token: null)).execute();
    expect(result, isA<SyncPreviewNoToken>());
    expect(calls, 0);
  });

  test('a network failure → SyncPreviewOffline', () async {
    final result = await useCase(
      (_) async => throw http.ClientException('no route'),
    ).execute();
    expect(result, isA<SyncPreviewOffline>());
  });

  test('429 waits 60 s and retries; gives up after 3 retries', () async {
    final delays = <Duration>[];
    final result = await useCase(
      (_) async => http.Response('', 429),
      delays: delays,
    ).execute();
    expect(result, isA<SyncPreviewRateLimited>());
    expect(delays, List.filled(3, const Duration(seconds: 60)));
  });

  test('errors never contain the token', () async {
    final result = await useCase(
      (_) async => http.Response('boom $_secret', 500),
    ).execute();
    expect(result, isA<SyncPreviewFailed>());
    expect(
      (result as SyncPreviewFailed).error.toString(),
      isNot(contains(_secret)),
    );
  });
}
