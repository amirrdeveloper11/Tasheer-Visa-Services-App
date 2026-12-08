import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

Map<String, dynamic> _load(String path) =>
    jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>;

void main() {
  final en = _load('lib/l10n/app_en.arb');
  final ar = _load('lib/l10n/app_ar.arb');
  Set<String> keys(Map<String, dynamic> m) =>
      m.keys.where((k) => !k.startsWith('@')).toSet();

  test('Arabic and English define exactly the same keys', () {
    expect(keys(ar), keys(en));
  });

  test('placeholders match between languages', () {
    final re = RegExp(r'\{(\w+)\}');
    for (final k in keys(en)) {
      final a = re.allMatches(en[k] as String).map((m) => m.group(1)).toSet();
      final b = re.allMatches(ar[k] as String).map((m) => m.group(1)).toSet();
      expect(b, a, reason: k);
    }
  });

  test('no empty translations', () {
    for (final k in keys(en)) {
      expect((en[k] as String).trim(), isNotEmpty, reason: 'en $k');
      expect((ar[k] as String).trim(), isNotEmpty, reason: 'ar $k');
    }
  });
}
