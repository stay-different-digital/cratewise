import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// US-181: user-facing text goes through AppLocalizations. Fails on a new
/// literal in Text(...), tooltip:, label:, title:, hintText:, labelText:,
/// helperText: or SnackBar content inside lib/presentation.
// ponytail: regex scan, not an analyzer plugin; misses strings built elsewhere.
final _pattern = RegExp(
  r"""(?:Text\(\s*|tooltip:\s*|labelText:\s*|hintText:\s*|helperText:\s*|title:\s*|label:\s*)'([^'$]*[A-Za-z]{2}[^']*)'""",
);

/// Literals that are proper names, not translatable text.
const _allowed = {'Discogs', 'Cratewise', 'CSV'};

void main() {
  test('no hardcoded user-facing strings in lib/presentation', () {
    final hits = <String>[];
    for (final f in Directory('lib/presentation').listSync(recursive: true)) {
      if (f is! File || !f.path.endsWith('.dart')) continue;
      final lines = f.readAsLinesSync();
      for (var i = 0; i < lines.length; i++) {
        for (final m in _pattern.allMatches(lines[i])) {
          if (!_allowed.contains(m.group(1))) {
            hits.add('${f.path}:${i + 1}: ${m.group(1)}');
          }
        }
      }
    }
    expect(hits, isEmpty, reason: 'Move these to lib/l10n/app_en.arb');
  });
}
