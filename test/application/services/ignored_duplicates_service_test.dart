import 'package:cratewise/application/services/ignored_duplicates_service.dart';
import 'package:cratewise/infrastructure/secure_storage/secure_key_value_store.dart';
import 'package:flutter_test/flutter_test.dart';

class _Store implements SecureKeyValueStore {
  final values = <String, String>{};
  bool failReads = false;
  @override
  Future<String?> read({required String key}) async {
    if (failReads) throw Exception('keychain locked');
    return values[key];
  }

  @override
  Future<void> write({required String key, required String value}) async =>
      values[key] = value;
  @override
  Future<void> delete({required String key}) async => values.remove(key);
}

void main() {
  test('ignored keys survive a new service instance', () async {
    final store = _Store();
    await IgnoredDuplicatesService(store: store).ignore('collection:release:1');
    await IgnoredDuplicatesService(store: store).ignore('wishlist:release:2');
    expect(await IgnoredDuplicatesService(store: store).load(), {
      'collection:release:1',
      'wishlist:release:2',
    });
  });

  test('load returns an empty set when the store fails', () async {
    final store = _Store()..failReads = true;
    expect(await IgnoredDuplicatesService(store: store).load(), isEmpty);
  });

  test('ignore never overwrites the list after a failed read', () async {
    final store = _Store();
    final service = IgnoredDuplicatesService(store: store);
    await service.ignore('a');
    store.failReads = true;
    await expectLater(service.ignore('b'), throwsException);
    store.failReads = false;
    expect(await service.load(), {'a'});
  });
}
