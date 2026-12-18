import 'dart:async';

import 'package:cratewise/shared/tab_reselect_notifier.dart';
import 'package:flutter_test/flutter_test.dart';

/// Runs around every test file: the shared search term (US-182) is global,
/// so reset it before each test to keep tests independent.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  setUp(() => sharedSearchTerm.value = '');
  await testMain();
}
