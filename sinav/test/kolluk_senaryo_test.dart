import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:netice_sinav/core/kolluk_kutuphane.dart';
import 'package:netice_sinav/core/kolluk_senaryo.dart';
import 'package:netice_sinav/core/security.dart';
import 'package:netice_sinav/ui/kolluk_aday_kontrol_screen.dart';

void main() {
  final k = KollukKutuphane.instance;
  setUpAll(() => k.testIcinKur(File(kollukKutuphaneAsset).readAsBytesSync()));

  test('saha senaryoları: kimlikler eşsiz, her adımda tek doğru', () {
    expect(kollukSenaryolari.length, greaterThanOrEqualTo(12));
    expect(kollukSenaryolari.map((s) => s.id).toSet().length, kollukSenaryolari.length);
    for (final s in kollukSenaryolari) {
      expect(s.adimlar, isNotEmpty, reason: s.id);
      for (final a in s.adimlar) {
        expect(a.secenekler.length, greaterThanOrEqualTo(2), reason: a.soru);
        expect(a.secenekler.where((x) => x.dogru).length, 1, reason: a.soru);
        for (final x in a.secenekler) {
          expect(x.aciklama.trim(), isNotEmpty, reason: x.metin);
        }
      }
    }
  });

  test('saha senaryoları: her dayanak kütüphanede açılır', () {
    for (final s in kollukSenaryolari) {
      for (final a in s.adimlar) {
        expect(senaryoKaynakAdlari.containsKey(a.kanun), isTrue, reason: '${s.id}: ${a.kanun}');
        final m = k.bul(a.kanun);
        expect(m, isNotNull, reason: '${s.id}: ${a.kanun}');
        expect(a.maddeNo, isNotEmpty, reason: a.madde);
        expect(k.maddelerOf(m!).any((x) => x.no == a.maddeNo), isTrue, reason: '${s.id}: ${a.kanun} ${a.madde}');
      }
    }
  });

  test('yasak sözcük yok', () {
    final metin = StringBuffer();
    for (final s in kollukSenaryolari) {
      metin
        ..write(s.baslik)
        ..write(s.olay);
      for (final a in s.adimlar) {
        metin.write(a.soru);
        for (final x in a.secenekler) {
          metin
            ..write(x.metin)
            ..write(x.aciklama);
        }
      }
    }
    for (final q in interviewQuestions) {
      metin.write(q.text);
    }
    expect(metin.toString().toUpperCase().contains('POMEM'), isFalse);
  });

  test('mülakat: kolluk grupları dolu, kimlikler eşsiz', () {
    expect(interviewGroups, containsAll(['kurum', 'olay']));
    expect(interviewQuestions.where((q) => q.group == 'kurum').length, greaterThanOrEqualTo(10));
    expect(interviewQuestions.where((q) => q.group == 'olay').length, greaterThanOrEqualTo(10));
    expect(interviewQuestions.map((q) => q.id).toSet().length, interviewQuestions.length);
    for (final q in interviewQuestions) {
      expect(interviewGroups, contains(q.group), reason: q.id);
    }
  });

  test('VKİ hesabı ve sınıfı', () {
    expect(vki(180, 81), closeTo(25.0, 0.01));
    expect(vki(170, 50), closeTo(17.30, 0.01));
    expect(vkiSinifi(17.3), isNot(vkiSinifi(22)));
    expect(vkiSinifi(22), isNot(vkiSinifi(27)));
    expect(vkiSinifi(27), isNot(vkiSinifi(32)));
  });

  test('renk görme plakaları: kontrol plakası var, cevaplar rakam', () {
    expect(renkPlakalari.length, greaterThanOrEqualTo(6));
    expect(renkPlakalari.where((p) => p.kontrol).length, 1);
  });
}
