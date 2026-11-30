import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:netice/core/results_link.dart';

// Site sayfası denemesi için bağlantı üretir (SONUC_ORNEK=1 ile).
void main() {
  test('örnek bağlantı', () async {
    if (Platform.environment['SONUC_ORNEK'] == null) return;
    final p = {
      'l': 'tr', 'n': 'Ayşe Y.', 'i': 'Atatürk Anadolu Lisesi', 'c': '10-A', 's': '1. Dönem 2. Deneme', 'd': '2026-11-28',
      'p': 78.5, 'm': 100, 'lv': 'İyi', 'dyb': [32, 6, 2], 'nt': 30.5, 'r': 4, 'rn': 31, 'av': 64.2,
      'ds': [['Türkçe', 15, 3, 2, 14.25], ['Matematik', 10, 2, 0, 9.5], ['Fen Bilimleri', 7, 1, 0, 6.75]],
      'k': [['Paragrafta ana düşünce', 90], ['Üslü sayılar', 60], ['Kuvvet ve hareket', 45]],
      'q': '++-+0+++-++++x++-+++++++0++-+++++-+++++',
      'msg': 'Paragraf sorularında çok iyisin; üslü sayılara biraz daha çalışalım.',
    };
    final link = await ResultLink.encode(p, keyType: ResultKeyType.pin, secret: '482913', expires: DateTime(2027, 6, 30));
    final eski = await ResultLink.encode(p, keyType: ResultKeyType.phone, secret: '4567', expires: DateTime(2025, 1, 1));
    File('build/sonuc_ornek.txt').writeAsStringSync('$link\n$eski\n');
  });
}
