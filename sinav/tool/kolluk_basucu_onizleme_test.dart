// Netice Kolluk başucu bölümleri önizlemesi: teşkilatlar, teşkilat sayfası,
// sahada/masada hatalar, doğru bilinen yanlışlar; telefon + bilgisayar, gündüz + gece.
// flutter test tool/kolluk_basucu_onizleme_test.dart → build/kolluk_basucu/*.png
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/kolluk_basucu.dart';
import 'package:netice_sinav/ui/kolluk_basucu_screen.dart';
import 'package:netice_sinav/ui/netice_kolluk_screen.dart';

import '../test/demo.dart';
import 'ekranlar_test.dart' show app, loadFonts;

Future<void> _shot(WidgetTester tester, Widget w, Size size, String name) async {
  tester.view.physicalSize = size * 2;
  tester.view.devicePixelRatio = 2;
  await tester.pumpWidget(const SizedBox());
  await tester.pumpWidget(RepaintBoundary(key: const ValueKey('shot'), child: w));
  await tester.pump(const Duration(seconds: 1));
  await tester.pump(const Duration(seconds: 1));
  final x = tester.takeException();
  if (x != null) {
    // ignore: avoid_print
    print('HATA $name: ${'$x'.split('\n').first}');
  }
  await tester.runAsync(() async {
    final b = tester.renderObject<RenderRepaintBoundary>(find.byKey(const ValueKey('shot')));
    final img = await b.toImage(pixelRatio: 1.5);
    final data = await img.toByteData(format: ui.ImageByteFormat.png);
    final f = File('build/kolluk_basucu/$name.png');
    f.parent.createSync(recursive: true);
    f.writeAsBytesSync(data!.buffer.asUint8List());
  });
}

void main() {
  testWidgets('kolluk başucu', timeout: Timeout.none, (tester) async {
    debugDisableShadows = false;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('plugins.flutter.io/path_provider'), (c) async => Directory.systemTemp.createTempSync('kol').path);
    await tester.runAsync(loadFonts);
    for (final night in [false, true]) {
      final g = night ? 'gece' : 'gunduz';
      final p = demoProgress()..setActiveExam('guv_polis_okullari');
      await _shot(tester, app(p, night, const NeticeKollukScreen(sekme: KollukSekme.teskilat)), const Size(390, 2600), 'tel_1_teskilatlar_$g');
      await _shot(tester, app(p, night, const NeticeKollukScreen(sekme: KollukSekme.teskilat)), const Size(1366, 1700), 'pc_1_teskilatlar_$g');
      await _shot(tester, app(p, night, TeskilatDetayScreen(teskilat: kollukTeskilat('jandarma')!)), const Size(390, 3000), 'tel_2_jandarma_$g');
      await _shot(tester, app(p, night, TeskilatDetayScreen(teskilat: kollukTeskilat('bekci')!)), const Size(1366, 2400), 'pc_2_bekci_$g');
      for (var i = 0; i < 3; i++) {
        final ad = ['saha', 'masa', 'yanlislar'][i];
        await _shot(tester, app(p, night, KollukHatalarScreen(bolum: i)), const Size(390, 2200), 'tel_3_${i + 1}_${ad}_$g');
      }
      await _shot(tester, app(p, night, const KollukHatalarScreen(bolum: 2)), const Size(1366, 1400), 'pc_3_yanlislar_$g');
    }
    debugDisableShadows = true;
  });
}
