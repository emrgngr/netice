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
    for (final night in [false, true]) {
      final m = night ? 'gece' : 'gunduz';
      // Premium tasarım: Canva çizimli kahraman kartlar (lacivert-altın takım).
      await shot(tester, app(_p(), night, const KollukDuyuruScreen(sekme: 1)), tel, '../kolluk_uygulama/tel_06_sartlar_$m');
      await shot(tester, app(_p(), night, const KollukDuyuruScreen(sekme: 2)), tel, '../kolluk_uygulama/tel_07_uygun_$m');
      await shot(tester, app(_p(), night, const KollukKutuphaneScreen()), tel, '../kolluk_uygulama/tel_08_kutuphane_$m');
      await shot(tester, app(_p(), night, const KollukDuyuruScreen(sekme: 1)), pc, '../kolluk_uygulama/pc_04_sartlar_$m');
      await shot(tester, app(_p(), night, SplashScreen(night: night, freezeAt: .97)), tel, '../kolluk_uygulama/tel_00_acilis_$m');
      await shot(tester, app(_p(), night, SplashScreen(night: night, freezeAt: .97)), pc, '../kolluk_uygulama/pc_00_acilis_$m');
      await shot(tester, app(demoProgress(fresh: true), night, const OnboardingScreen()), tel, '../kolluk_uygulama/tel_01_ilk_acilis_$m');
      await shot(tester, app(_p(), night, const Shell()), tel, '../kolluk_uygulama/tel_02_ana_$m');
      await shot(tester, app(_p(), night, const Shell()), tel, '../kolluk_uygulama/tel_03_akademi_$m', then: () async {
        await tester.tap(find.text(tr('Akademi')).last);
      });
      await shot(tester, app(_p(), night, const Shell()), tel, '../kolluk_uygulama/tel_04_deneme_$m', then: () async {
        await tester.tap(find.text(tr('Deneme')).last);
      });
      await shot(tester, app(_p(), night, const Shell()), pc, '../kolluk_uygulama/pc_02_ana_$m');
      await shot(tester, app(_p(), night, const Shell()), pc, '../kolluk_uygulama/pc_03_akademi_$m', then: () async {
        await tester.tap(find.text(tr('Akademi')).last);
      });
    }
    // Menü açık kalır; bu yüzden en sonda.
      await shot(tester, app(_p(), false, const Shell(initialTab: 0)), tel, '../kolluk_uygulama/tel_05_menu_gunduz', then: () async {
        AppMenuDrawer.open(tester.element(find.byType(Shell)));
        await tester.pump(const Duration(seconds: 1));
      });
    debugDisableShadows = true;
  }, timeout: const Timeout(Duration(minutes: 45)));
}
