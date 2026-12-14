// Canlı yarışma (kuran ekranı) ve süre uyarıları önizlemesi.
// flutter test tool/yarisma_onizleme_test.dart → build/yarisma/*.png
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/content.dart';
import 'package:netice_sinav/core/live_race.dart';
import 'package:netice_sinav/ui/live_race_screen.dart';
import 'package:netice_sinav/ui/quiz_screen.dart';
import 'package:netice_sinav/ui/time_alert_screen.dart';

import '../test/demo.dart';
import 'ekranlar_test.dart' show app, loadFonts;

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
    final f = File('build/yarisma/$name.png');
    f.parent.createSync(recursive: true);
    f.writeAsBytesSync(data!.buffer.asUint8List());
  });
}

Future<void> _settle(WidgetTester tester) async {
  for (var k = 0; k < 6; k++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

LiveRace _race() {
  final qs = Content.questionsOf('kpss_lisans').where((q) => q.options.length <= 5).skip(40).take(10).toList();
  final r = LiveRace(questions: qs, seconds: 20, title: 'KPSS Lisans', random: math.Random(4));
  r.addHost('Deniz', '⭐');
  for (final (n, a) in [('Elif', '🦊'), ('Mert', '🐼'), ('Zeynep', '🦉'), ('Can', '🚀'), ('Ayşe', '🐝'), ('Burak', '🐯'), ('Selin', '🦋')]) {
    r.join(pin: r.pin, nick: n, avatar: a);
  }
  return r;
}

void main() {
  testWidgets('yarisma', timeout: Timeout.none, (tester) async {
    debugDisableShadows = false;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('plugins.flutter.io/path_provider'), (c) async => Directory.systemTemp.createTempSync('pre').path);
    await tester.runAsync(loadFonts);
    for (final (size, d) in [(const Size(390, 844), 'telefon'), (const Size(1366, 820), 'bilgisayar')]) {
      for (final night in [false, true]) {
        tester.view.physicalSize = size * 2;
        tester.view.devicePixelRatio = 2;
        final tag = '${d}_${night ? 'gece' : 'gunduz'}';
        Future<void> show(Widget w, String name) async {
          await tester.pumpWidget(const SizedBox());
          await tester.pumpWidget(RepaintBoundary(key: const ValueKey('shot'), child: app(demoProgress(), night, w)));
          await _settle(tester);
          await _save(tester, '${name}_$tag');
        }

        await show(const LiveRaceSetupScreen(), '1_kurulum');
        final r = _race();
        await show(LiveRaceHostScreen(race: r, offline: true, auto: false, music: false), '2_oda');
        r.start();
        final t0 = DateTime.now();
        for (final (k, p) in r.players.skip(1).take(5).indexed) {
          r.answer(p, k.isEven ? r.current!.answer : (r.current!.answer + 1) % r.current!.options.length, t0.add(Duration(milliseconds: 1500 + k * 900)));
        }
        await show(LiveRaceHostScreen(race: r, offline: true, auto: false, music: false), '3_soru');
        r.answer(r.hostPlayer!, r.current!.answer);
        r.reveal();
        await show(LiveRaceHostScreen(race: r, offline: true, auto: false, music: false), '4_cevap');
        r.board();
        r.next();
        for (final (k, p) in r.players.indexed) {
          r.answer(p, k % 3 == 0 ? (r.current!.answer + 1) % r.current!.options.length : r.current!.answer, DateTime.now().add(Duration(milliseconds: 800 + k * 700)));
        }
        r.reveal();
        r.board();
        await show(LiveRaceHostScreen(race: r, offline: true, auto: false, music: false), '5_siralama');
        while (r.phase != LivePhase.podium) {
          if (r.phase == LivePhase.question) {
            for (final (k, p) in r.players.indexed) {
              r.answer(p, (k + r.index) % 4 == 0 ? 0 : r.current!.answer, DateTime.now().add(Duration(milliseconds: 500 + k * 400)));
            }
          }
          r.next();
        }
        await show(LiveRaceHostScreen(race: r, offline: true, auto: false, music: false), '6_kursu');
        await show(const TimeAlertScreen(), '7_sure_ayarlari');
        // Süre uyarısı: 5 dakika kala çıkan yazı.
        await tester.pumpWidget(const SizedBox());
        final qs = Content.questionsOf('kpss_lisans').take(20).toList();
        await tester.pumpWidget(RepaintBoundary(
          key: const ValueKey('shot'),
          child: app(demoProgress(), night, QuizScreen(title: 'KPSS Lisans deneme', examId: 'kpss_lisans', questions: qs, mode: QuizMode.exam, timeLimit: 302)),
        ));
        await tester.pump(const Duration(seconds: 1));
        await tester.pump(const Duration(seconds: 1));
        await _settle(tester);
        await _save(tester, '8_sure_uyarisi_$tag');
        await tester.pumpWidget(const SizedBox());
        await tester.pump(const Duration(seconds: 5));
      }
    }
  });
}
