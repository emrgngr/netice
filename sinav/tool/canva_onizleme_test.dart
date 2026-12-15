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
    }
    debugDisableShadows = true;
  });
}
