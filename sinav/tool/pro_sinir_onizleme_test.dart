// ignore_for_file: invalid_use_of_visible_for_testing_member
// Ücretsiz sürüm sınırları ve kilit ekranları önizlemesi.
// flutter test tool/pro_sinir_onizleme_test.dart [--dart-define=NETICE_APP=kolluk] → build/pro_sinir/*.png
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/content.dart';
import 'package:netice_sinav/core/flavor.dart';
import 'package:netice_sinav/core/kolluk_tutanak.dart';
import 'package:netice_sinav/core/pro.dart';
import 'package:netice_sinav/core/pro_sinir.dart';
import 'package:netice_sinav/ui/kolluk_tutanak_cikti.dart';
import 'package:netice_sinav/ui/pro_kilit.dart';
import 'package:netice_sinav/ui/pro_screen.dart';
import 'package:netice_sinav/ui/quiz_screen.dart';
import 'package:netice_sinav/ui/tests_screen.dart';
import 'package:netice_sinav/ui/theme.dart';

import '../test/demo.dart';
import 'ekranlar_test.dart' show app, loadFonts;

void main() {
  testWidgets('sınırlar', timeout: Timeout.none, (tester) async {
    debugDisableShadows = false;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('plugins.flutter.io/path_provider'), (c) async => Directory.systemTemp.createTempSync('pro').path);
    await tester.runAsync(loadFonts);
    const on = AppFlavor.kolluk ? 'kolluk' : 'sinav';
    final sinav = AppFlavor.kolluk ? AppFlavor.defaultExam : 'kpss_lisans';

    Future<void> shot(String name, Widget w, {Size size = const Size(390, 844), Future<void> Function()? sonra}) async {
      tester.view.physicalSize = size * 2;
      tester.view.devicePixelRatio = 2;
      await tester.pumpWidget(const SizedBox());
      await tester.pumpWidget(RepaintBoundary(key: const ValueKey('shot'), child: w));
      await tester.pump(const Duration(seconds: 1));
      if (sonra != null) await sonra();
      await tester.pump(const Duration(seconds: 1));
      await tester.pump(const Duration(seconds: 1));
      final x = tester.takeException();
      if (x != null) fail('$name: $x');
      await tester.runAsync(() async {
        final img = await tester.renderObject<RenderRepaintBoundary>(find.byKey(const ValueKey('shot'))).toImage(pixelRatio: 2);
        final data = await img.toByteData(format: ui.ImageByteFormat.png);
        (File('build/pro_sinir/${on}_$name.png')..parent.createSync(recursive: true)).writeAsBytesSync(data!.buffer.asUint8List());
      });
    }

    Widget ac(void Function(BuildContext) f) => Builder(
        builder: (ctx) => Scaffold(backgroundColor: ctx.c.bg, body: Center(child: TextButton(key: const ValueKey('ac'), onPressed: () => f(ctx), child: const Text('')))));
    Future<void> dokun() => tester.tap(find.byKey(const ValueKey('ac')));

    SinavPro.instance.debugSet(sales: true);
    for (final night in [false, true]) {
      final g = night ? 'gece' : 'gunduz';
      final p = demoProgress()..setActiveExam(sinav);
      final qs = Content.questionsOf(sinav).take(20).toList();
      ProSinir.instance.debugSet(acik: true, kullanilan: {Kota.soru: 50, Kota.deneme: 1, Kota.tutanak: 3});
      await shot('soru_kilit_$g', app(p, night, QuizScreen(title: AppFlavor.kolluk ? 'Konu testi' : 'KPSS konu testi', examId: sinav, questions: qs, mode: QuizMode.practice)), sonra: () async {
        await tester.tap(find.text(qs.first.options.first).first);
      });
      await shot('deneme_kilit_$g', app(p, night, const TestsScreen()), sonra: () async {
        await tester.tap(find.text('Denemeyi başlat'));
      });
      if (AppFlavor.kolluk) await shot('tutanak_kilit_$g', app(p, night, ac((c) => proKilitAc(c, Kota.tutanak))), sonra: dokun);
      ProSinir.instance.debugSet(acik: true, kullanilan: {Kota.soru: 42, Kota.tutanak: 1});
      await shot('soru_kalan_$g', app(p, night, QuizScreen(title: 'Konu testi', examId: sinav, questions: qs, mode: QuizMode.practice)));
      await shot('deneme_kalan_$g', app(p, night, const TestsScreen()));
      if (AppFlavor.kolluk) {
        final t = kollukTutanaklari().first;
        await shot('tutanak_kalan_$g', app(p, night, ac((c) => tutanakCiktiAl(c, t.belge(const {}, kimlik: const {}), ''))), sonra: dokun);
      }
      await shot('pro_ekrani_$g', app(p, night, const ProScreen()), size: const Size(390, 1000));
      ProSinir.instance.debugSet(acik: true, eski: true);
      await shot('gecis_$g', app(p, night, const Scaffold(body: SafeArea(child: Padding(padding: EdgeInsets.all(16), child: ProGecisKarti())))), size: const Size(390, 330));
    }
    SinavPro.instance.debugSet();
    ProSinir.instance.debugSet();
    await tester.pumpWidget(const SizedBox());
    debugDisableShadows = true;
  });
}
