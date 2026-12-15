// Canva premium çizimlerinin uygulama ve programdaki yerleşimi (önce/sonra).
//   flutter test tool/canva_onizleme_test.dart --dart-define=CIKTI=sonra
// Çıktılar build/screenshots/canva_<CIKTI>_*.png.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/core/store.dart';
import 'package:netice/main.dart';
import 'package:netice/ui/deneme_screen.dart';
import 'package:netice/ui/general_stats_screen.dart';
import 'package:netice/ui/help_screen.dart';
import 'package:netice/ui/onboarding_screen.dart';
import 'package:netice/ui/profile_screen.dart';
import 'package:netice/ui/term_screen.dart';
import 'package:netice/ui/theme.dart';
import 'package:netice/ui/why_screen.dart';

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

  testWidgets('canva önizleme üst paneller', timeout: const Timeout(Duration(minutes: 8)), (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(loadFonts);
    final store = AppStore();
    await tester.runAsync(() => store.load(dir: Directory.systemTemp.createTempSync('canva2')));
    store.onboardingDone = true;
    store.ratePrompted = true;
    store.hidePromo(const Duration(days: 3650));
    AppStore.showDemoNotice = false;

    Widget themed(Widget home, {bool dark = false}) => StoreScope(
        store: store,
        child: MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: dark ? NTheme.dark() : NTheme.light(),
            home: home));
    final examId = store.exams.isEmpty ? '' : store.exams.first.id;
    final ekranlar = <String, Widget>{
      'neden': const WhyNeticeScreen(),
      'genel_istatistik': const GeneralStatsScreen(),
      'profil': const ProfileScreen(),
      if (examId.isNotEmpty) 'deneme': DenemeScreen(examId: examId),
    };
    for (final dark in [false, true]) {
      final g = dark ? 'gece' : 'gunduz';
      store.themeMode = dark ? 'dark' : 'light';
      await shotP(tester, NeticeApp(store: store, splash: false), const Size(390, 1100), 'canva_${_cikti}_tel_ana_dolu_$g');
      await shotP(tester, NeticeApp(store: store, splash: false), const Size(1440, 1000), 'canva_${_cikti}_pc_ana_dolu_$g');
      for (final e in ekranlar.entries) {
        await shotP(tester, themed(e.value, dark: dark), const Size(390, 760), 'canva_${_cikti}_tel_${e.key}_$g');
        await shotP(tester, themed(e.value, dark: dark), const Size(1280, 760), 'canva_${_cikti}_pc_${e.key}_$g');
      }
    }
    AppStore.showDemoNotice = true;
    debugDisableShadows = true;
  });
}

/// Sürekli canlanan öğeler olan ekranlar için: pumpAndSettle yerine sabit süre ilerletir.
Future<void> shotP(WidgetTester tester, Widget app, Size size, String name) async {
  tester.view.physicalSize = size * 2;
  tester.view.devicePixelRatio = 2;
  tester.view.padding = size.width < 600 ? const FakeViewPadding(top: 48, bottom: 96) : FakeViewPadding.zero;
  tester.view.viewPadding = tester.view.padding;
  await tester.pumpWidget(const SizedBox());
  await tester.pumpWidget(RepaintBoundary(key: const ValueKey('shot'), child: app));
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 200));
  }
  await tester.runAsync(() async {
    for (final e in find.byType(Image).evaluate()) {
      await precacheImage((e.widget as Image).image, e);
    }
  });
  for (var i = 0; i < 5; i++) {
    await tester.pump(const Duration(milliseconds: 200));
  }
  await tester.runAsync(() async {
    final boundary = tester.renderObject<RenderRepaintBoundary>(find.byKey(const ValueKey('shot')));
    final image = await boundary.toImage(pixelRatio: 2);
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    Directory('build/screenshots').createSync(recursive: true);
    File('build/screenshots/$name.png').writeAsBytesSync(data!.buffer.asUint8List());
  });
}
