// Reklam Merkezi önizlemesi: Netice Sınav / Kolluk reklam yerlerinin gerçek ekranı.
//   flutter test tool/reklam_yerleri_test.dart [--dart-define=PHONE=true] [--dart-define=NETICE_APP=kolluk]
// Çıktı: build/yer/<sinav|kolluk>_<tel|pc>_<sayfa>_<bicim>.png + .json (reklamın ekrandaki yeri, 0–1).
// WebP'ye çevirme: python3 tool/site/reklam_yerleri.py
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/ads/ad_slot.dart';
import 'package:netice_sinav/ads/ads.dart';
import 'package:netice_sinav/core/content.dart';
import 'package:netice_sinav/core/flavor.dart';
import 'package:netice_sinav/core/kolluk_kutuphane.dart';
import 'package:netice_sinav/ui/daily_pack_screen.dart';
import 'package:netice_sinav/ui/duel_screen.dart';
import 'package:netice_sinav/ui/exam_day_screen.dart';
import 'package:netice_sinav/ui/hap_screen.dart';
import 'package:netice_sinav/ui/notebook_screen.dart';
import 'package:netice_sinav/ui/quiz_screen.dart';
import 'package:netice_sinav/ui/shell.dart';
import 'package:netice_sinav/ui/tests_screen.dart';
import 'package:netice_sinav/ui/topic_screen.dart';

import '../test/demo.dart';
import 'ekranlar_test.dart' show app, loadFonts;

const _phone = bool.fromEnvironment('PHONE');

Future<void> _bekle(WidgetTester tester) async {
  for (var i = 0; i < 12; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  testWidgets('reklam yerleri', timeout: Timeout.none, (tester) async {
    const size = _phone ? Size(412, 892) : Size(1440, 900);
    final on = '${AppFlavor.kolluk ? 'kolluk' : 'sinav'}_${_phone ? 'tel' : 'pc'}';
    debugDisableShadows = false;
    AdSlot.debugNoVideo = true;
    AdSlot.debugCountry = 'TR';
    AdSlot.debugDesktop = !_phone;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('plugins.flutter.io/path_provider'),
      (_) async => Directory.systemTemp.createTempSync('yer').path,
    );
    await tester.runAsync(loadFonts);
    // ignore: invalid_use_of_visible_for_testing_member
    if (AppFlavor.kolluk) KollukKutuphane.instance.testIcinKur(File(kollukKutuphaneAsset).readAsBytesSync());
    final out = Directory('build/yer')..createSync(recursive: true);

    // Yer tutucu reklam: sayfada gerçek boyu kadar yer kaplar, merkez üzerine kullanıcının reklamını çizer.
    final dosya = <AdFormat, File>{};
    await tester.runAsync(() async {
      for (final f in AdFormat.values) {
        final r = ui.PictureRecorder();
        final w = 1200.0, h = 1200 / f.ratio;
        Canvas(r).drawRect(Rect.fromLTWH(0, 0, w, h), Paint()..color = const Color(0xFFDDE5E1));
        final img = await r.endRecording().toImage(w.round(), h.round());
        final data = await img.toByteData(format: ui.ImageByteFormat.png);
        final file = File('${out.path}/_yer_${f.name}.png')..writeAsBytesSync(data!.buffer.asUint8List());
        dosya[f] = file;
        final c = Completer<void>();
        FileImage(file).resolve(ImageConfiguration.empty).addListener(ImageStreamListener((_, _) => c.complete()));
        await c.future;
      }
    });

    // ONLY=deneme/card,defter/banner: yalnız bu yerler; ötekilerin son hâli kalır.
    const only = String.fromEnvironment('ONLY');
    final eski = File('${out.path}/$on.json');
    final yerler = <String, List<double>>{
      if (only.isNotEmpty && eski.existsSync())
        for (final e in (jsonDecode(eski.readAsStringSync()) as Map<String, dynamic>).entries) e.key: (e.value as List).cast<double>(),
    };
    final sorun = <String>[];
    for (final p in AdPlacement.all) {
      final key = '${p.page.key}/${p.format.name}';
      if (only.isNotEmpty && !only.split(',').contains(key)) continue;
      final reklam = Ad(id: 'x', name: 'x', type: AdType.image, media: dosya[p.format]!.path, format: p.format, pages: [p.page]);
      AdService.instance.debugSet([reklam], {reklam.media: dosya[p.format]!});
      final pr = demoProgress();
      if (AppFlavor.kolluk) {
        pr.exams
          ..clear()
          ..addAll(['guv_polis_okullari', 'guv_polis_akademisi', 'guv_jsga', 'guv_bekci']);
        pr.activeExam = AppFlavor.defaultExam;
      }
      final topic = Content.topicsOf(pr.activeExam).firstOrNull ?? Content.subjects.first.topics.first;
      final sorular = Content.questionsOf(pr.activeExam).take(18).toList();
      final paket = DailyPackScreen();
      final sayfa = p.format == AdFormat.fullscreen
          ? AdInterstitial(ad: reklam, files: [dosya[p.format]!])
          : switch (p.page) {
              AdPage.home => const Shell(initialTab: 0),
              AdPage.study => const Shell(initialTab: 1),
              AdPage.tests => AppFlavor.kolluk ? const TestsScreen() : const Shell(initialTab: 2),
              AdPage.notebook => AppFlavor.kolluk ? const NotebookScreen() : const Shell(initialTab: 3),
              AdPage.profile => const Shell(initialTab: 4),
              AdPage.topic => TopicScreen(topic: topic),
              AdPage.hap => HapScreen(title: topic.title, haps: topic.haps),
              AdPage.result => ResultScreen(result: pr.results.last, questions: sorular, answers: List.generate(sorular.length, (i) => i % 5 == 0 ? null : (i % 3))),
              AdPage.duel => const DuelScreen(),
              AdPage.examDay => const ExamDayScreen(),
              AdPage.dailyPack => paket,
            };
      final ad = find.byWidgetPredicate((w) => w is AdView && w.ad.id == 'x');
      final old = FlutterError.onError;
      FlutterError.onError = (d) => sorun.add('$key: ${d.exceptionAsString().split('\n').first}');
      try {
        if (p.format == AdFormat.native) AdService.instance.highlight(p);
        tester.view.physicalSize = size;
        tester.view.devicePixelRatio = 1;
        tester.view.padding = _phone ? const FakeViewPadding(top: 24, bottom: 24) : FakeViewPadding.zero;
        tester.view.viewPadding = tester.view.padding;
        await tester.pumpWidget(const SizedBox());
        await tester.pumpWidget(RepaintBoundary(key: const ValueKey('shot'), child: app(pr, false, sayfa)));
        await _bekle(tester);
        // Günlük paketin reklamı son adımda.
        if (p.page == AdPage.dailyPack && p.format == AdFormat.card) {
          (tester.state(find.byType(DailyPackScreen)) as dynamic).setState(() => (tester.state(find.byType(DailyPackScreen)) as dynamic).step = 3);
          await _bekle(tester);
        }
        for (var i = 0; i < 40 && ad.evaluate().isEmpty; i++) {
          final s = find
              .byType(Scrollable)
              .evaluate()
              .map((e) => (e as StatefulElement).state as ScrollableState)
              .where((s) => s.position.axis == Axis.vertical && s.position.pixels < s.position.maxScrollExtent);
          if (s.isEmpty) break;
          final st = s.reduce((a, b) => a.position.maxScrollExtent > b.position.maxScrollExtent ? a : b);
          st.position.jumpTo((st.position.pixels + 300).clamp(0, st.position.maxScrollExtent));
          await tester.pump(const Duration(milliseconds: 100));
        }
        if (ad.evaluate().isNotEmpty && p.format == AdFormat.card) {
          await Scrollable.ensureVisible(ad.evaluate().last, alignment: 0.45);
        }
        await tester.runAsync(() async {
          for (final e in find.byType(Image).evaluate()) {
            await precacheImage((e.widget as Image).image, e, onError: (_, _) {});
          }
        });
        await _bekle(tester);
        await tester.runAsync(() async {
          final img = await tester
              .renderObject<RenderRepaintBoundary>(find.byKey(const ValueKey('shot')))
              .toImage(pixelRatio: _phone ? 1.6 : 1);
          final data = await img.toByteData(format: ui.ImageByteFormat.png);
          File('${out.path}/${on}_${key.replaceAll('/', '_')}.png').writeAsBytesSync(data!.buffer.asUint8List());
        });
        if (ad.evaluate().isEmpty) {
          sorun.add('$key: REKLAM BULUNAMADI');
        } else {
          final r = tester.getRect(ad.last);
          yerler[key] = [r.left / size.width, r.top / size.height, r.width / size.width, r.height / size.height];
        }
      } catch (e) {
        sorun.add('$key: ${'$e'.split('\n').first}');
      } finally {
        FlutterError.onError = old;
      }
    }
    File('${out.path}/$on.json').writeAsStringSync(jsonEncode(yerler));
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 90));
    AdService.instance.debugSet(const [], const {});
    debugDisableShadows = true;
    // ignore: avoid_print
    print('YER ${yerler.length}/${AdPlacement.all.length} SORUN ${sorun.length}\n${sorun.join('\n')}');
  });
}
