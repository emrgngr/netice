// Netice Kolluk saha araçları önizlemesi → build/kolluk_uygulama/tel_1*.png
// flutter test tool/kolluk/araclar_onizleme_test.dart --dart-define=NETICE_APP=kolluk
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/ui/kolluk_araclar.dart';
import 'package:netice_sinav/ui/onboarding_screen.dart';
import 'package:netice_sinav/ui/shell.dart';

import '../../test/demo.dart';
import '../ekranlar_test.dart' show app, loadFonts, shot;

void main() {
  testWidgets('kolluk saha araçları', (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(loadFonts);
    const tel = Size(390, 844);
    for (final night in [false, true]) {
      final m = night ? 'gece' : 'gunduz';
      await shot(tester, app(demoProgress(fresh: true), night, const OnboardingScreen()), tel, '../kolluk_uygulama/tel_01b_gorev_secimi_$m', then: () async {
        await tester.tap(find.text('Başlayalım'));
        await tester.pump(const Duration(seconds: 1));
        await tester.tap(find.byKey(const ValueKey('ilk-gorev-polis')));
        await tester.pump(const Duration(milliseconds: 500));
      });
      await shot(tester, app(demoProgress(), night, const KollukSureHesapScreen()), tel, '../kolluk_uygulama/tel_10_sure_$m');
      await shot(tester, app(demoProgress(), night, const KollukKontrolScreen()), tel, '../kolluk_uygulama/tel_11_kontrol_$m', then: () async {
        await tester.tap(find.byKey(const ValueKey('kontrol-yakalama')));
        await tester.pumpAndSettle();
      });
      await shot(tester, app(demoProgress(), night, const KollukTutanakScreen()), tel, '../kolluk_uygulama/tel_12_tutanak_$m', then: () async {
        await tester.tap(find.byKey(const ValueKey('tutanak-yakalama')));
        await tester.pumpAndSettle();
      });
      await shot(tester, app(demoProgress(), night, const NedenNeticeKollukScreen()), const Size(390, 1250), '../kolluk_uygulama/tel_13_neden_$m');
    }
    debugDisableShadows = true;
  });

  testWidgets('kolluk ana sayfa', (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(loadFonts);
    for (final night in [false, true]) {
      final m = night ? 'gece' : 'gunduz';
      await shot(tester, app(demoProgress(), night, const Shell()), const Size(390, 2600), '../kolluk_uygulama/tel_02b_ana_tam_$m');
      await shot(tester, app(demoProgress(), night, const Shell()), const Size(1366, 820), '../kolluk_uygulama/pc_02_ana_$m');
    }
    debugDisableShadows = true;
  });
}
