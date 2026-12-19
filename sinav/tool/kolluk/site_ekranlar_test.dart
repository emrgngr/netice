// Sitenin Ekranlar sayfası için Netice Kolluk ekranları (telefon + bilgisayar, gündüz + gece).
// Çıktı: build/ekranlar_kolluk/[<dil>/]<tel|pc>_<ad>_<gunduz|gece>.png
// Liste: tool/site/ekranlar.json ("kolluk" ürünü); JPG'ye çevirme: tool/site/ekranlar.py.
//   flutter test tool/kolluk/site_ekranlar_test.dart --dart-define=NETICE_APP=kolluk [--dart-define=DIL=en] [--dart-define=ONLY=pc_ana_gece]
import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/flavor.dart';
import 'package:netice_sinav/core/kolluk_duyuru.dart';
import 'package:netice_sinav/core/kolluk_kutuphane.dart';
import 'package:netice_sinav/core/progress.dart';
import 'package:netice_sinav/l10n/l10n.dart';
import 'package:netice_sinav/ui/kolluk_araclar.dart';
import 'package:netice_sinav/ui/kolluk_duyuru_screen.dart';
import 'package:netice_sinav/ui/kolluk_kutuphane_screen.dart';
import 'package:netice_sinav/ui/kolluk_senaryo_screen.dart';
import 'package:netice_sinav/ui/kolluk_tercuman_screen.dart';
import 'package:netice_sinav/ui/kolluk_vaka_screen.dart';
import 'package:netice_sinav/ui/shell.dart';

import '../../test/demo.dart';
import '../ekranlar_test.dart' show app, loadFonts, shot;
import '../kolluk_duyuru_onizleme_test.dart' show ornekDuyurular;

const _dil = String.fromEnvironment('DIL', defaultValue: 'tr');

/// Yalnız bazı ekranlar: --dart-define=ONLY=pc_profil_gece,tel_ana_gunduz (boşsa hepsi).
const _only = String.fromEnvironment('ONLY');

Progress _p() {
  final p = demoProgress();
  p.exams
    ..clear()
    ..addAll(['guv_polis_okullari', 'guv_polis_akademisi', 'guv_jsga', 'guv_bekci']);
  p.activeExam = AppFlavor.defaultExam;
  return p;
}

/// shot() build/ekranlar/[<dil>/] altına yazar; buradan build/ekranlar_kolluk/[<dil>/] altına yönlendirilir.
String _ad(String ad) => _dil == 'tr' ? '../ekranlar_kolluk/$ad' : '../../ekranlar_kolluk/$_dil/$ad';

void main() {
  if (_dil != 'tr') {
    Map<String, String> load(String c) => (jsonDecode(File('assets/l10n/$c.json').readAsStringSync()) as Map).cast<String, String>();
    L10n.debugSet(_dil, {...load('en'), ...load(_dil)});
  }
  testWidgets('kolluk site ekranlari', (tester) async {
    expect(AppFlavor.kolluk, isTrue, reason: '--dart-define=NETICE_APP=kolluk ile çalıştırın');
    debugDisableShadows = false;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('plugins.flutter.io/path_provider'),
      (c) async => Directory.systemTemp.createTempSync('kol').path,
    );
    await tester.runAsync(loadFonts);
    // Testte internet yok: duyurular örnek veriyle dolu görünsün.
    // ignore: invalid_use_of_visible_for_testing_member
    final cfg = KollukDuyurular.yapilandirmaOku(jsonDecode(File('assets/kolluk_duyuru/kaynaklar.json').readAsStringSync()) as Map);
    final duyuru = KollukDuyurular.instance
      ..kaynaklar = cfg.kaynaklar
      // ignore: invalid_use_of_visible_for_testing_member
      ..debugSet(ornekDuyurular(), kurumlar: cfg.kurumlar, yenilendi: DateTime(2026, 12, 16, 8, 30));
    for (final k in cfg.kaynaklar) {
      duyuru.durum[k.id] = KaynakDurum(son: DateTime(2026, 12, 16, 8, 30), adet: 8);
    }
    final k = KollukKutuphane.instance..testIcinKur(File(kollukKutuphaneAsset).readAsBytesSync());
    final cmk = k.bul('km_cmk')!;
    final m91 = k.maddelerOf(cmk).indexWhere((x) => x.no == '91');

    // Ad, tool/site/ekranlar.json'daki "tel"/"pc" değeriyle aynı olmalı.
    final ekranlar = <(String, Widget Function(), Future<void> Function()?)>[
      ('ana', () => const Shell(), null),
      ('mevzuat', () => const Shell(initialTab: 1), null),
      ('kutuphane_ara', () => const KollukKutuphaneScreen(sorgu: 'gözaltı süresi'), null),
      ('okuyucu', () => KollukMevzuatScreen(mevzuat: cmk, madde: m91, sorgu: 'gözaltı'), null),
      ('kutuphane', () => const KollukKutuphaneScreen(), null),
      ('saha', () => const Shell(initialTab: 2), null),
      ('vaka', () => const KollukVakaScreen(), null),
      ('vaka_detay', () => const KollukVakaDetay(id: 'kasten_yaralama'), null),
      ('sure', () => const KollukSureHesapScreen(), null),
      (
        'kontrol',
        () => const KollukKontrolScreen(),
        () async {
          await tester.tap(find.byKey(const ValueKey('kontrol-yakalama')));
          await tester.pumpAndSettle();
        }
      ),
      (
        'tutanak',
        () => const KollukTutanakScreen(),
        () async {
          await tester.tap(find.byKey(const ValueKey('tutanak-yakalama')));
          await tester.pumpAndSettle();
        }
      ),
      ('senaryo', () => const KollukSenaryoScreen(), null),
      ('tercuman', () => const KollukTercumanScreen(), null),
      ('sinav', () => const Shell(initialTab: 3), null),
      ('duyuru', () => const KollukDuyuruScreen(), null),
      ('sartlar', () => const KollukDuyuruScreen(sekme: 1), null),
      ('uygun', () => const KollukDuyuruScreen(sekme: 2), null),
      ('profil', () => const Shell(initialTab: 4), null),
    ];
    const boylar = [(Size(390, 844), 'tel'), (Size(1366, 820), 'pc')];
    for (final night in [false, true]) {
      final m = night ? 'gece' : 'gunduz';
      for (final (boy, cihaz) in boylar) {
        for (final (ad, w, then) in ekranlar) {
          if (_only.isNotEmpty && !_only.split(',').contains('${cihaz}_${ad}_$m')) continue;
          await shot(tester, app(_p(), night, w()), boy, _ad('${cihaz}_${ad}_$m'), then: then);
        }
      }
    }
    debugDisableShadows = true;
  }, timeout: Timeout.none);
}
