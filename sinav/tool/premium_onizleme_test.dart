// Netice Sınav premium kart düzeni önizlemesi: seçili sayfalar telefon + bilgisayar, gündüz + gece.
// flutter test tool/premium_onizleme_test.dart [--dart-define=CIKTI=build/premium/sonra] → build/premium/<CIKTI>/*.png
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/content.dart';
import 'package:netice_sinav/core/progress.dart';
import 'package:netice_sinav/ui/library_screen.dart';
import 'package:netice_sinav/ui/pro_screen.dart';
import 'package:netice_sinav/ui/quiz_screen.dart';
import 'package:netice_sinav/ui/shell.dart';
import 'package:netice_sinav/ui/word_games_screen.dart';
import 'package:netice_sinav/ads/ad_admin_screen.dart';
import 'package:netice_sinav/ui/exam_picker.dart';
import 'package:netice_sinav/ui/onboarding_screen.dart';
import 'package:netice_sinav/ui/security_screen.dart';
import 'package:netice_sinav/ui/tools_screen.dart';
import 'package:netice_sinav/ui/calendar_screen.dart';
import 'package:netice_sinav/ui/guide_screens.dart';

import '../test/demo.dart';
import 'ekranlar_test.dart' show app, loadFonts;

const _cikti = String.fromEnvironment('CIKTI', defaultValue: 'sonra');
const _only = String.fromEnvironment('ONLY');

Future<void> _shot(WidgetTester tester, Widget w, Size size, String name, {Future<void> Function()? then}) async {
  tester.view.physicalSize = size * 2;
  tester.view.devicePixelRatio = 2;
  tester.view.padding = size.width < 600 ? const FakeViewPadding(top: 48, bottom: 40) : FakeViewPadding.zero;
  tester.view.viewPadding = tester.view.padding;
  await tester.pumpWidget(const SizedBox());
  await tester.pumpWidget(RepaintBoundary(key: const ValueKey('shot'), child: w));
  await tester.pump(const Duration(seconds: 1));
  // Çizimler ilk çekimde de hazır olsun.
  await tester.runAsync(() async {
    for (final e in find.byType(Image).evaluate()) {
      await precacheImage((e.widget as Image).image, e, onError: (_, _) {});
    }
  });
  if (then != null) await then();
  await tester.pump(const Duration(seconds: 1));
  final x = tester.takeException();
  if (x != null) {
    // ignore: avoid_print
    print('HATA $name: ${'$x'.split('\n').first}');
  }
  await tester.runAsync(() async {
    final b = tester.renderObject<RenderRepaintBoundary>(find.byKey(const ValueKey('shot')));
    final img = await b.toImage(pixelRatio: 2);
    final data = await img.toByteData(format: ui.ImageByteFormat.png);
    final f = File('build/premium/$_cikti/$name.png');
    f.parent.createSync(recursive: true);
    f.writeAsBytesSync(data!.buffer.asUint8List());
  });
}

void main() {
  testWidgets('premium', timeout: Timeout.none, (tester) async {
    debugDisableShadows = false;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('plugins.flutter.io/path_provider'), (c) async => Directory.systemTemp.createTempSync('pre').path);
    await tester.runAsync(loadFonts);
    const tel = Size(390, 844);
    const pc = Size(1366, 820);
    final ekranlar = <String, Widget Function(Progress)>{
      'ana': (_) => const Shell(),
      'calis': (_) => const Shell(initialTab: 1),
      'deneme': (_) => const Shell(initialTab: 2),
      'profil': (_) => const Shell(initialTab: 4),
      'pro': (_) => const ProScreen(),
      'kelime': (_) => const WordGamesScreen(),
      'kutuphane': (_) => const LibraryScreen(),
      'sonuc': (p) => ResultScreen(result: p.results.last, questions: Content.questionsOf('kpss_lisans').take(18).toList(), answers: List.generate(18, (i) => i % 4)),
      'reklam_yonetimi': (_) => const AdAdminScreen(),
      'ilk_acilis': (_) => const OnboardingScreen(),
      'okuma_ses': (_) => const ReadingSettingsScreen(),
      'nobet': (_) => const ShiftScreen(),
      'takvim': (_) => const CalendarScreen(),
      'soru_yontemi': (_) => const QuestionMethodScreen(),
    };
    for (final night in [false, true]) {
      for (final (size, d) in [(tel, 'tel'), (pc, 'pc')]) {
        for (final e in ekranlar.entries) {
          if (_only.isNotEmpty && !_only.split(',').contains(e.key)) continue;
          final p = e.key == 'ilk_acilis' ? demoProgress(fresh: true) : demoProgress();
          await _shot(tester, app(p, night, e.value(p)), size, '${d}_${e.key}_${night ? 'gece' : 'gunduz'}');
        }
        if (_only.isEmpty || _only.contains('sinav_secimi')) {
          final p = demoProgress();
          await _shot(tester, app(p, night, const Shell()), size, '${d}_sinav_secimi_${night ? 'gece' : 'gunduz'}', then: () async {
            ExamPicker.open(tester.element(find.byType(Shell)));
            await tester.pump();
            await tester.pump(const Duration(milliseconds: 800));
          });
        }
      }
    }
    debugDisableShadows = true;
  });
}
