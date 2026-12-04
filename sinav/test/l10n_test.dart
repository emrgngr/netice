import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:netice_sinav/l10n/l10n.dart';

void main() {
  test('çeviri tabloları: yer tutucular ve anahtarlar', () {
    final source = (jsonDecode(File('tool/l10n/_kaynak.json').readAsStringSync()) as List).cast<String>().toSet();
    final ph = RegExp(r'\{\d+\}');
    for (final l in AppLanguage.all.where((l) => l.code != 'tr')) {
      final f = File('assets/l10n/${l.code}.json');
      expect(f.existsSync(), isTrue, reason: '${l.code}.json yok');
      final m = (jsonDecode(f.readAsStringSync()) as Map).cast<String, String>();
      for (final e in m.entries) {
        expect(source.contains(e.key), isTrue, reason: '${l.code}: koddan kalkmış metin: ${e.key}');
        final a = ph.allMatches(e.key).map((x) => x[0]).toList()..sort();
        final b = ph.allMatches(e.value).map((x) => x[0]).toList()..sort();
        expect(b, a, reason: '${l.code}: yer tutucu uyuşmuyor: ${e.key}');
      }
    }
  });

  test('tr: çeviri ve yer tutucu', () {
    L10n.debugSet('en', {'{0} gün kaldı': '{0} days left'});
    expect(tr('{0} gün kaldı', [5]), '5 days left');
    expect(tr('Bilinmeyen'), 'Bilinmeyen');
    L10n.debugSet('tr', const {});
    expect(tr('{0} gün kaldı', [5]), '5 gün kaldı');
  });
}
