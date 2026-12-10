// Çözüm yolu önizlemeleri: build/cozum/*.png
// flutter test tool/cozum_onizleme_test.dart
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/ai.dart';
import 'package:netice_sinav/core/content.dart';
import 'package:netice_sinav/core/solve.dart';
import 'package:netice_sinav/ui/quiz_screen.dart';
import 'package:netice_sinav/ui/solve_screen.dart';

import '../test/demo.dart';
import 'ekranlar_test.dart' show app, loadFonts;

Future<void> _shot(WidgetTester tester, Widget w, Size size, String name, {Future<void> Function()? then}) async {
  tester.view.physicalSize = size * 2;
  tester.view.devicePixelRatio = 2;
  tester.view.padding = FakeViewPadding.zero;
  tester.view.viewPadding = FakeViewPadding.zero;
  await tester.pumpWidget(const SizedBox());
  await tester.pumpWidget(RepaintBoundary(key: const ValueKey('shot'), child: w));
  await tester.pump(const Duration(seconds: 1));
  if (then != null) await then();
  await tester.pump(const Duration(seconds: 1));
  await tester.pump(const Duration(seconds: 1));
  await tester.runAsync(() async {
    final b = tester.renderObject<RenderRepaintBoundary>(find.byKey(const ValueKey('shot')));
    final img = await b.toImage(pixelRatio: 2);
    final data = await img.toByteData(format: ui.ImageByteFormat.png);
    final f = File('build/cozum/$name.png');
    f.parent.createSync(recursive: true);
    f.writeAsBytesSync(data!.buffer.asUint8List());
  });
}

void main() {
  testWidgets('çözüm yolu önizleme', (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(loadFonts);
    SinavAi.client = MockClient((r) async => http.Response(jsonEncode(aiSolveOrnek), 200, headers: {'content-type': 'application/json; charset=utf-8'}));
    final q = Content.question('q_osm_9')!;
    final topic = Content.topicOfQuestion(q.id)!;
    for (final night in [false, true]) {
      final m = night ? 'gece' : 'gunduz';
      final p = demoProgress();
      SolutionBook.instance.debugClear();

      // 1) Cevap gizli: iki ipucu alınmış, bir yanlış deneme.
      await _shot(tester, app(p, night, SolveScreen(q: q, knownChoice: false, hideAnswer: true)), const Size(390, 1900), '1_tel_ipucu_dene_$m', then: () async {
        await tester.tap(find.textContaining('İpucu al (1/'));
        await tester.pump();
        await tester.tap(find.textContaining('Bir ipucu daha (2/'));
        await tester.pump();
        await tester.tap(find.textContaining('Bir ipucu daha (3/'));
        await tester.pump();
        final wrong = [for (var i = 0; i < q.options.length; i++) if (i != q.answer) i].last;
        await tester.tap(find.text(q.options[wrong]).last, warnIfMissed: false);
        await tester.pump();
      });

      // 2) Yanlış cevaptan sonra: öğretmen anlatımı açık, tüm adımlar.
      p.solveAuto = true;
      p.setMistake(q.id, MistakeKind.misread.id);
      await _shot(tester, app(p, night, SolveScreen(q: q, chosen: 0)), const Size(390, 4300), '2_tel_cozum_yolu_tam_$m', then: () async {
        await tester.pump(const Duration(milliseconds: 300));
        await tester.tap(find.text('Hepsini göster'));
        await tester.pump();
      });

      // 3) Bilgisayar: iki sütun.
      await _shot(tester, app(p, night, SolveScreen(q: q, chosen: 0)), const Size(1440, 2350), '3_pc_cozum_yolu_$m', then: () async {
        await tester.pump(const Duration(milliseconds: 300));
        await tester.tap(find.text('Hepsini göster'));
        await tester.pump();
      });

      // 4) Konu testinde cevaplamadan önce ipucu.
      final idx = topic.questions.indexWhere((x) => x.id == q.id);
      final qs = [...topic.questions.skip(idx), ...topic.questions.take(idx)];
      await _shot(tester, app(p, night, QuizScreen(title: topic.title, examId: 'kpss_lisans', questions: qs, mode: QuizMode.practice)), const Size(390, 1100), '4_tel_testte_ipucu_$m',
          then: () async {
        await tester.tap(find.text('Takıldım: ipucu ver'));
        await tester.pump();
        await tester.tap(find.textContaining('Bir ipucu daha (2/'));
        await tester.pump();
        await tester.tap(find.textContaining('Bir ipucu daha (3/'));
        await tester.pump();
      });

      // 5) Çözüm defteri ve hata türleri.
      p.setMistake('q_osm_1', MistakeKind.unknown.id);
      p.setMistake('q_osm_2', MistakeKind.misread.id);
      p.setMistake('q_osm_3', MistakeKind.twoOptions.id);
      p.markSelfSolved('q_osm_4');
      p.hintsUsed = 7;
      await _shot(tester, app(p, night, const SolutionBookScreen()), const Size(390, 1400), '5_tel_cozum_defteri_$m');
      p.solveAuto = null;
    }
    SinavAi.client = null;
    debugDisableShadows = true;
  });
}
