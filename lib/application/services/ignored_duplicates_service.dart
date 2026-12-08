import 'dart:convert';

import '../../infrastructure/secure_storage/secure_key_value_store.dart';
import '../../shared/errors/app_error.dart';

/// Remembers duplicate groups the user marked as "keep as multiple copies"
/// (US-120), by their stable [DuplicateGroup.key].
class IgnoredDuplicatesService {
  const IgnoredDuplicatesService({SecureKeyValueStore? store})
    : _store = store ?? const FlutterSecureKeyValueStore();

  // ponytail: one JSON list in the existing preference store; move to a Drift
  // table if this ever needs querying or grows past a few hundred keys.
  static const _key = 'ignored_duplicate_groups';

  final SecureKeyValueStore _store;

  Future<Set<String>> load() async {
    try {
      return await _read();
    } catch (e, st) {
      // Worst case the user sees an ignored group again; never block the list.
      logSwallowed(e, st, 'IgnoredDuplicatesService');
      return {};
    }
  }

  /// Throws if the stored list can't be read, so a read failure never
  /// overwrites the groups the user already ignored.
  Future<void> ignore(String groupKey) async {
    final keys = await _read()
      ..add(groupKey);
    await _store.write(key: _key, value: jsonEncode(keys.toList()..sort()));
  }

  Future<Set<String>> _read() async {
    final raw = await _store.read(key: _key);
    if (raw == null) return {};
    return (jsonDecode(raw) as List).cast<String>().toSet();
  }
}
