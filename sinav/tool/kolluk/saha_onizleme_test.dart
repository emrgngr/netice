// Netice Kolluk "Saha becerileri" ekranları → build/kolluk_saha/*.png
// flutter test tool/kolluk/saha_onizleme_test.dart --dart-define=NETICE_APP=kolluk
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/flavor.dart';
import 'package:netice_sinav/core/progress.dart';
import 'package:netice_sinav/ui/kolluk_eskal_screen.dart';
import 'package:netice_sinav/ui/kolluk_fonetik_screen.dart';
import 'package:netice_sinav/ui/kolluk_nefes_screen.dart';
import 'package:netice_sinav/ui/kolluk_saha_screen.dart';
import 'package:netice_sinav/ui/kolluk_tercuman_screen.dart';

import '../../test/demo.dart';
import '../ekranlar_test.dart' show app, loadFonts, shot;

Progress _p() {
  final p = demoProgress();
  p.exams
    ..clear()
    ..addAll(['guv_polis_okullari', 'guv_polis_akademisi', 'guv_jsga', 'guv_bekci']);
  p.activeExam = AppFlavor.defaultExam;
  return p;
}

void main() {
  testWidgets('netice kolluk saha becerileri', (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(loadFonts);
    // Saha tercümanının Arapça/Farsça ve Çince cümleleri için (cihazda sistem yazı tipi kullanılır).
    await tester.runAsync(() async {
      final l = FontLoader('NotoDil');
      for (final f in ['NotoSansArabic-Regular', 'NotoSansArabic-Bold', 'NotoSansSC-Regular']) {
        final d = File('../assets/pdf_fonts/$f.ttf');
        if (d.existsSync()) l.addFont(Future.value(ByteData.sublistView(d.readAsBytesSync())));
      }
      await l.load();
    });
    const tel = Size(390, 844);
    const pc = Size(1366, 820);
    for (final night in [false, true]) {
      final m = night ? 'gece' : 'gunduz';
      await shot(tester, app(_p(), night, const KollukSahaScreen()), tel, '../kolluk_saha/tel_01_saha_$m');
      KollukTercumanScreen.dil = 'en';
      await shot(tester, app(_p(), night, const KollukTercumanScreen()), tel, '../kolluk_saha/tel_02_tercuman_$m');
      KollukTercumanScreen.dil = 'ar';
      await shot(tester, app(_p(), night, const KollukTercumanScreen(sekme: 1)), tel, '../kolluk_saha/tel_03_cevap_$m', then: () async {
        await tester.tap(find.byKey(const ValueKey('tercuman-c_yarali')));
      });
      await shot(tester, app(_p(), night, const KollukTercumanScreen()), tel, '../kolluk_saha/tel_04_goster_$m', then: () async {
        await tester.tap(find.byKey(const ValueKey('tercuman-dur')));
        await tester.pump(const Duration(milliseconds: 600));
      });
      KollukTercumanScreen.dil = 'en';
      await shot(tester, app(_p(), night, const KollukFonetikScreen()), tel, '../kolluk_saha/tel_05_fonetik_$m');
      await shot(tester, app(_p(), night, const KollukFonetikScreen(sekme: 1)), tel, '../kolluk_saha/tel_06_hecele_$m');
      await shot(tester, app(_p(), night, const KollukEskalScreen(tohum: 5)), tel, '../kolluk_saha/tel_07_eskal_$m', then: () async {
        await tester.tap(find.byKey(const ValueKey('eskal-Orta')));
        await tester.pump(const Duration(milliseconds: 300));
      });
      await shot(tester, app(_p(), night, const KollukNefesScreen()), tel, '../kolluk_saha/tel_08_nefes_$m', then: () async {
        await tester.tap(find.byKey(const ValueKey('nefes-basla')));
        await tester.pump(const Duration(milliseconds: 2500));
      });
      await shot(tester, app(_p(), night, const KollukSahaScreen()), pc, '../kolluk_saha/pc_01_saha_$m');
    }
    debugDisableShadows = true;
  }, timeout: const Timeout(Duration(minutes: 45)));
}
