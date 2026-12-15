// Netice Sınav menüsünde Canva premium görselleri (önce/sonra).
//   flutter test tool/canva_onizleme_test.dart --dart-define=CIKTI=sonra
// Çıktılar build/canva/<CIKTI>_*.png.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/ui/app_menu.dart';
import 'package:netice_sinav/ui/collection_screen.dart';
import 'package:netice_sinav/ui/community_screens.dart';
import 'package:netice_sinav/ui/duel_screen.dart';
import 'package:netice_sinav/ui/exam_day_screen.dart';
import 'package:netice_sinav/ui/home_screen.dart';
import 'package:netice_sinav/ui/kolluk_rehber_screen.dart';
import 'package:netice_sinav/ui/library_screen.dart';
import 'package:netice_sinav/ui/live_race_screen.dart';
import 'package:netice_sinav/ui/question_bank_screen.dart';
import 'package:netice_sinav/ui/score_screen.dart';
import 'package:netice_sinav/ui/security_screen.dart';
import 'package:netice_sinav/ui/tests_screen.dart';
import 'package:netice_sinav/ui/word_games_screen.dart';

import '../test/demo.dart';
import 'ekranlar_test.dart' show app, loadFonts;

const _cikti = String.fromEnvironment('CIKTI', defaultValue: 'sonra');

Future<void> _shot(WidgetTester tester, Widget w, Size size, String name) async {
  tester.view.physicalSize = size * 2;
  tester.view.devicePixelRatio = 2;
  await tester.pumpWidget(const SizedBox());
  await tester.pumpWidget(RepaintBoundary(key: const ValueKey('shot'), child: w));
  await tester.pump(const Duration(seconds: 1));
  await tester.runAsync(() async {
    for (final e in find.byType(Image).evaluate()) {
      await precacheImage((e.widget as Image).image, e);
    }
  });
  await tester.pump(const Duration(seconds: 1));
  tester.takeException();
  await tester.runAsync(() async {
    final b = tester.renderObject<RenderRepaintBoundary>(find.byKey(const ValueKey('shot')));
    final img = await b.toImage(pixelRatio: 2);
    final data = await img.toByteData(format: ui.ImageByteFormat.png);
    final f = File('build/canva/${_cikti}_$name.png');
    f.parent.createSync(recursive: true);
    f.writeAsBytesSync(data!.buffer.asUint8List());
  });
}

void main() {
  testWidgets('canva önizleme', timeout: Timeout.none, (tester) async {
    debugDisableShadows = false;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        const MethodChannel('plugins.flutter.io/path_provider'), (c) async => Directory.systemTemp.createTempSync('cv').path);
    await tester.runAsync(loadFonts);
    for (final night in [false, true]) {
      final g = night ? 'gece' : 'gunduz';
      final p = demoProgress();
      await _shot(tester, app(p, night, Builder(builder: (ctx) => Align(alignment: Alignment.centerLeft, child: AppMenuDrawer(origin: ctx)))),
          const Size(390, 640), 'tel_menu_$g');
      final ekranlar = <String, Widget>{
        'ana': const Scaffold(body: HomeScreen()),
        'duello': const DuelScreen(),
        'kelime': const WordGamesScreen(),
        'sinav_gunu': const ExamDayScreen(),
        'denemeler': const TestsScreen(),
        'soru_bankasi': const QuestionBankScreen(),
        'guvenlik': const SecurityScreen(),
        'kolluk_rehberi': const KollukRehberiScreen(),
        'kutuphane': const LibraryScreen(),
        'koleksiyon': const CollectionScreen(),
        'fethet': const ConquerScreen(),
        'topluluk': const CommunityScreen(),
        'canli_yarisma': const LiveRaceSetupScreen(),
        'puan': const ScoreScreen(),
      };
      for (final e in ekranlar.entries) {
        await _shot(tester, app(p, night, e.value), const Size(390, 700), 'tel_${e.key}_$g');
        await _shot(tester, app(p, night, e.value), const Size(1280, 720), 'pc_${e.key}_$g');
      }
    }
    debugDisableShadows = true;
  });
}
