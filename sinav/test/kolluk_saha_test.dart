import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:netice_sinav/core/kolluk_eskal.dart';
import 'package:netice_sinav/core/kolluk_fonetik.dart';
import 'package:netice_sinav/core/kolluk_tercuman.dart';

void main() {
  test('saha tercümanı: her cümle her dilde var, kimlikler eşsiz', () {
    final tum = [...tercumanCumleleri, ...tercumanCevaplari];
    expect(tum.map((x) => x.id).toSet().length, tum.length);
    for (final s in tum) {
      expect(s.m['tr'], isNotNull, reason: s.id);
      for (final d in tercumanDilleri) {
        expect(s.m[d.kod]?.trim(), isNotEmpty, reason: '${s.id} ${d.kod}');
      }
    }
    for (final s in tercumanCumleleri) {
      expect(tercumanBolumleri, contains(s.bolum), reason: s.id);
    }
    expect(tercumanDil('fa').sagdanSola, isTrue);
    expect(tercumanDil('xx').kod, 'en');
  });

  test('fonetik: plaka hecelenir, Türkçe harfler bulunur', () {
    expect(hecele('34 ABC 12'), ['Üç', 'Dört', 'Adana', 'Bolu', 'Ceyhan', 'Bir', 'İki']);
    expect(hecele('şiğ'), ['Şırnak', 'İzmir', 'Yumuşak G']);
    expect(hecele('06 ab', nato: true), ['Zero', 'Six', 'Alfa', 'Bravo']);
    expect(fonetikAlfabe.map((f) => f.harf).toSet().length, fonetikAlfabe.length);
    final r = math.Random(3);
    final bicim = RegExp(r'^(0[1-9]|[1-7][0-9]|80|81) [A-Z]{1,3} [1-9][0-9]{1,3}$');
    for (var i = 0; i < 300; i++) {
      final p = rastgelePlaka(r);
      expect(bicim.hasMatch(p), isTrue, reason: p);
      expect(p.contains(RegExp('[QWXÇĞIİÖŞÜ]')), isFalse, reason: p);
    }
  });

  test('eşkal: sorular geçerli, plaka ve yön her zaman sorulur', () {
    final r = math.Random(7);
    for (var n = 0; n < 200; n++) {
      final k = EskalKisi.rastgele(r);
      for (final s in eskalSeviyeler) {
        final q = eskalSorulari(k, s.soru, r);
        expect(q.length, s.soru);
        expect(q.any((x) => x.soru.contains('plaka')), isTrue);
        expect(q.any((x) => x.soru.contains('yöne')), isTrue);
        for (final x in q) {
          expect(x.secenekler.length, inInclusiveRange(3, 4), reason: x.soru);
          expect(x.secenekler.toSet().length, x.secenekler.length, reason: '${x.soru} ${x.secenekler}');
          expect(x.dogru, inInclusiveRange(0, x.secenekler.length - 1));
        }
        final plaka = q.firstWhere((x) => x.soru.contains('plaka'));
        expect(plaka.secenekler[plaka.dogru], k.plaka);
      }
    }
  });
}
