// Netice Kolluk (üçüncü uygulama) ekran önizlemeleri → build/kolluk_uygulama/*.png
// flutter test tool/kolluk/onizleme_test.dart --dart-define=NETICE_APP=kolluk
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
import 'package:netice_sinav/ui/app_menu.dart';
import 'package:netice_sinav/ui/kolluk_duyuru_screen.dart';
import 'package:netice_sinav/ui/kolluk_kutuphane_screen.dart';
import 'package:netice_sinav/ui/kolluk_araclar.dart';
import 'package:netice_sinav/ui/kolluk_senaryo_screen.dart';
import 'package:netice_sinav/ui/kolluk_tercuman_screen.dart';
import 'package:netice_sinav/ui/kolluk_vaka_screen.dart';
import 'package:netice_sinav/ui/onboarding_screen.dart';
import 'package:netice_sinav/ui/shell.dart';
import 'package:netice_sinav/ui/splash_screen.dart';

import '../../test/demo.dart';
import '../ekranlar_test.dart' show app, loadFonts, shot;
import '../kolluk_duyuru_onizleme_test.dart' show ornekDuyurular;

Progress _p() {
  final p = demoProgress();
  p.exams
    ..clear()
    ..addAll(['guv_polis_okullari', 'guv_polis_akademisi', 'guv_jsga', 'guv_bekci']);
  p.activeExam = AppFlavor.defaultExam;
  return p;
}

void main() {
  testWidgets('canva A önizleme', (tester) async {
    debugDisableShadows = false;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('plugins.flutter.io/path_provider'),
      (c) async => Directory.systemTemp.createTempSync('kol').path,
    );
    await tester.runAsync(loadFonts);
    // Testte internet yok: duyuru ekranı ve ana sayfa kaydırıcısı örnek duyurularla dolu görünsün.
    // ignore: invalid_use_of_visible_for_testing_member
    final cfg = KollukDuyurular.yapilandirmaOku(jsonDecode(File('assets/kolluk_duyuru/kaynaklar.json').readAsStringSync()) as Map);
    final duyuru = KollukDuyurular.instance
      ..kaynaklar = cfg.kaynaklar
      // ignore: invalid_use_of_visible_for_testing_member
      ..debugSet(ornekDuyurular(), kurumlar: cfg.kurumlar, yenilendi: DateTime(2026, 12, 16, 8, 30));
    for (final k in cfg.kaynaklar) {
      duyuru.durum[k.id] = KaynakDurum(son: DateTime(2026, 12, 16, 8, 30), adet: 8);
    }
    const tel = Size(390, 844);
    const pc = Size(1366, 820);
    for (final night in [true, false]) {
      final m = night ? 'gece' : 'gunduz';
      await shot(tester, app(_p(), night, const Shell()), tel, '../kolluk_canva/tel_ana_$m');
      await shot(tester, app(_p(), night, const Shell()), const Size(390, 1500), '../kolluk_canva/tel_ana_uzun_$m');
      await shot(tester, app(_p(), night, const Shell(initialTab: 2)), tel, '../kolluk_canva/tel_saha_$m');
      await shot(tester, app(_p(), night, const Shell()), pc, '../kolluk_canva/pc_ana_$m');
    }
    debugDisableShadows = true;
  });
}
