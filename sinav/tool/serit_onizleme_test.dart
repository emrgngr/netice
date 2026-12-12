// Deneme çözme ekranı soru şeridi önizlemesi: telefon, tablet, bilgisayar; gündüz ve gece.
// flutter test tool/serit_onizleme_test.dart --dart-define=CIKTI=once|sonra → build/serit/<CIKTI>/*.png
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/content.dart';
import 'package:netice_sinav/l10n/l10n.dart';
import 'package:netice_sinav/ui/quiz_screen.dart';
import 'package:netice_sinav/ui/tests_screen.dart';

import '../test/demo.dart';
import 'ekranlar_test.dart' show app, loadFonts;

const _cikti = String.fromEnvironment('CIKTI', defaultValue: 'sonra');
const _sinav = String.fromEnvironment('SINAV', defaultValue: 'yds');

Future<void> _save(WidgetTester tester, String name) async {
  final x = tester.takeException();
  if (x != null) {
    // ignore: avoid_print
    print('HATA $name: ${'$x'.split('\n').first}');
  }
  await tester.runAsync(() async {
    final b = tester.renderObject<RenderRepaintBoundary>(find.byKey(const ValueKey('shot')));
    final img = await b.toImage(pixelRatio: 2);
    final data = await img.toByteData(format: ui.ImageByteFormat.png);
    final f = File('build/serit/$_cikti/$name.png');
    f.parent.createSync(recursive: true);
    f.writeAsBytesSync(data!.buffer.asUint8List());
  });
}

Future<void> _settle(WidgetTester tester) async {
  for (var k = 0; k < 8; k++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  testWidgets('serit', timeout: Timeout.none, (tester) async {
    debugDisableShadows = false;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('plugins.flutter.io/path_provider'), (c) async => Directory.systemTemp.createTempSync('pre').path);
    await tester.runAsync(loadFonts);
    final exam = Content.exam(_sinav);
    final qs = mixedMock(exam.id, exam.questionCount, math.Random(7));
    for (final night in [false, true]) {
      for (final (size, d) in [(const Size(390, 844), 'telefon'), (const Size(820, 1180), 'tablet'), (const Size(1366, 820), 'bilgisayar')]) {
        tester.view.physicalSize = size * 2;
        tester.view.devicePixelRatio = 2;
        tester.view.padding = size.width < 600 ? const FakeViewPadding(top: 48, bottom: 40) : FakeViewPadding.zero;
        tester.view.viewPadding = tester.view.padding;
        await tester.pumpWidget(const SizedBox());
        final p = demoProgress();
        await tester.pumpWidget(RepaintBoundary(
          key: const ValueKey('shot'),
          child: app(p, night, QuizScreen(title: tr('{0} karma deneme', [exam.name]), examId: exam.id, questions: qs, mode: QuizMode.exam, timeLimit: exam.minutes * 60)),
        ));
        await _settle(tester);
        // 1–8: 4. soru boş bırakılır, 3 ve 4 işaretlenir (yeni ekranda), 9. soruya gelinir.
        for (var k = 0; k < 8; k++) {
          if (k != 3) {
            await tester.tap(find.text(String.fromCharCode(65 + (k % 4))).first);
            await tester.pump();
          }
          final mark = find.text(tr('İşaretle'));
          if ((k == 2 || k == 3) && mark.evaluate().isNotEmpty) {
            await tester.tap(mark.first);
            await tester.pump();
          }
          await tester.tap(find.text(tr('Sonraki')).first);
          await _settle(tester);
        }
        final name = '${d}_${night ? 'gece' : 'gunduz'}';
        await _save(tester, name);
        final grid = find.text(tr('Tüm sorular'));
        if (size.width < 1100 && grid.evaluate().isNotEmpty) {
          await tester.tap(grid.first);
          await _settle(tester);
          await _save(tester, '${name}_tum_sorular');
        }
      }
    }
    debugDisableShadows = true;
  });
}
