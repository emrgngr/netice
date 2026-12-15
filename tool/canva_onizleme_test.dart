// Canva premium çizimlerinin uygulama ve programdaki yerleşimi (önce/sonra).
//   flutter test tool/canva_onizleme_test.dart --dart-define=CIKTI=sonra
// Çıktılar build/screenshots/canva_<CIKTI>_*.png.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/core/store.dart';
import 'package:netice/main.dart';
import 'package:netice/ui/help_screen.dart';
import 'package:netice/ui/onboarding_screen.dart';
import 'package:netice/ui/term_screen.dart';
import 'package:netice/ui/theme.dart';

import 'screenshots_test.dart' show loadFonts, shot;

const _cikti = String.fromEnvironment('CIKTI', defaultValue: 'sonra');

void main() {
  testWidgets('canva önizleme', timeout: const Timeout(Duration(minutes: 8)), (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(loadFonts);
    final store = AppStore();
    await tester.runAsync(() => store.load(dir: Directory.systemTemp.createTempSync('canva')));
    store.onboardingDone = true;
    store.ratePrompted = true;
    store.hidePromo(const Duration(days: 3650));
    AppStore.showDemoNotice = false;
    store.clearDemo();

    Widget themed(Widget home, {bool dark = false}) => StoreScope(
        store: store,
        child: MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: dark ? NTheme.dark() : NTheme.light(),
            home: home));

    for (final dark in [false, true]) {
      final g = dark ? 'gece' : 'gunduz';
      store.themeMode = dark ? 'dark' : 'light';
      await shot(tester, themed(const OnboardingScreen(), dark: dark), const Size(390, 844), 'canva_${_cikti}_tel_hosgeldin_$g');
      await shot(tester, NeticeApp(store: store, splash: false), const Size(390, 1300), 'canva_${_cikti}_tel_ana_bos_$g');
      await shot(tester, NeticeApp(store: store, splash: false), const Size(1440, 1250), 'canva_${_cikti}_pc_ana_bos_$g');
      await shot(tester, themed(const TermScreen(), dark: dark), const Size(390, 1000), 'canva_${_cikti}_tel_donem_bos_$g');
      await shot(tester, themed(const HelpScreen(), dark: dark), const Size(390, 900), 'canva_${_cikti}_tel_yardim_$g');
    }
    AppStore.showDemoNotice = true;
    debugDisableShadows = true;
  });
}
