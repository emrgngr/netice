// Netice Kolluk (üçüncü uygulama) ekran önizlemeleri → build/kolluk_uygulama/*.png
// flutter test tool/kolluk/onizleme_test.dart --dart-define=NETICE_APP=kolluk
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/flavor.dart';
import 'package:netice_sinav/core/progress.dart';
import 'package:netice_sinav/l10n/l10n.dart';
import 'package:netice_sinav/ui/app_menu.dart';
import 'package:netice_sinav/ui/kolluk_duyuru_screen.dart';
import 'package:netice_sinav/ui/kolluk_kutuphane_screen.dart';
import 'package:netice_sinav/ui/kolluk_araclar.dart';
import 'package:netice_sinav/ui/onboarding_screen.dart';
import 'package:netice_sinav/ui/shell.dart';
import 'package:netice_sinav/ui/splash_screen.dart';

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
  testWidgets('netice kolluk uygulaması', (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(loadFonts);
    const tel = Size(390, 844);
    const pc = Size(1366, 820);
    const telUzun = Size(390, 2300);
    for (final night in [false, true]) {
      final m = night ? 'gece' : 'gunduz';
      await shot(tester, app(_p(), night, const KollukDuyuruScreen(sekme: 1)), tel, '../kolluk_uygulama/tel_06_sartlar_$m');
      await shot(tester, app(_p(), night, const KollukDuyuruScreen(sekme: 2)), tel, '../kolluk_uygulama/tel_07_uygun_$m');
      await shot(tester, app(_p(), night, const KollukKutuphaneScreen()), tel, '../kolluk_uygulama/tel_08_kutuphane_$m');
      await shot(tester, app(_p(), night, SplashScreen(night: night, freezeAt: .97)), tel, '../kolluk_uygulama/tel_00_acilis_$m');
      await shot(tester, app(demoProgress(fresh: true), night, const OnboardingScreen()), tel, '../kolluk_uygulama/tel_01_ilk_acilis_$m');
      await shot(tester, app(demoProgress(fresh: true), night, const OnboardingScreen()), tel, '../kolluk_uygulama/tel_01b_gorev_secimi_$m', then: () async {
        await tester.tap(find.text(tr('Başlayalım')));
        await tester.pump(const Duration(seconds: 1));
        await tester.tap(find.byKey(const ValueKey('ilk-gorev-polis')));
        await tester.pump(const Duration(milliseconds: 500));
      });
      await shot(tester, app(_p(), night, const Shell()), tel, '../kolluk_uygulama/tel_02_ana_$m');
      await shot(tester, app(_p(), night, const Shell()), telUzun, '../kolluk_uygulama/tel_02b_ana_tam_$m');
      for (final (i, ad) in [(1, 'mevzuat'), (2, 'saha'), (3, 'sinav')]) {
        await shot(tester, app(_p(), night, Shell(initialTab: i)), tel, '../kolluk_uygulama/tel_0${i + 2}_${ad}_$m');
      }
      await shot(tester, app(_p(), night, const Shell()), pc, '../kolluk_uygulama/pc_02_ana_$m');
      await shot(tester, app(_p(), night, const Shell(initialTab: 1)), pc, '../kolluk_uygulama/pc_03_mevzuat_$m');
    }
    // Saha araçları ve karşılaştırma.
    for (final night in [false, true]) {
      final m = night ? 'gece' : 'gunduz';
      await shot(tester, app(_p(), night, const KollukSureHesapScreen()), tel, '../kolluk_uygulama/tel_10_sure_$m');
      await shot(tester, app(_p(), night, const KollukKontrolScreen()), tel, '../kolluk_uygulama/tel_11_kontrol_$m', then: () async {
        await tester.tap(find.byKey(const ValueKey('kontrol-yakalama')));
        await tester.pumpAndSettle();
      });
      await shot(tester, app(_p(), night, const KollukTutanakScreen()), tel, '../kolluk_uygulama/tel_12_tutanak_$m', then: () async {
        await tester.tap(find.byKey(const ValueKey('tutanak-yakalama')));
        await tester.pumpAndSettle();
      });
      await shot(tester, app(_p(), night, const NedenNeticeKollukScreen()), const Size(390, 1300), '../kolluk_uygulama/tel_13_neden_$m');
    }
    // Menü açık kalır; bu yüzden en sonda.
    for (final night in [false, true]) {
      await shot(tester, app(_p(), night, const Shell(initialTab: 0)), const Size(390, 1900), '../kolluk_uygulama/tel_09_menu_${night ? 'gece' : 'gunduz'}', then: () async {
        AppMenuDrawer.open(tester.element(find.byType(Shell)));
        await tester.pump(const Duration(seconds: 1));
      });
    }
    debugDisableShadows = true;
  }, timeout: const Timeout(Duration(minutes: 40)));
}
