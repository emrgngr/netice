// Aramadaki "Hızlı cevap" kartı ekranları: build/hizli_cevap/*.png
// flutter test tool/hizli_cevap_test.dart --dart-define=SORGU="ifade alma"
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/ui/app_menu.dart';

import '../test/demo.dart';
import 'ekranlar_test.dart' show app, loadFonts;

const _sorgu = String.fromEnvironment('SORGU', defaultValue: 'ifade alma');

void main() {
  testWidgets('hizli cevap', (tester) async {
    await tester.runAsync(loadFonts);
    for (final night in [false, true]) {
      tester.view.physicalSize = const Size(390, 844) * 2;
      tester.view.devicePixelRatio = 2;
      await tester.pumpWidget(const SizedBox());
      await tester.pumpWidget(RepaintBoundary(key: const ValueKey('shot'), child: app(demoProgress(), night, const SearchScreen(query: _sorgu))));
      await tester.pump(const Duration(seconds: 1));
      await tester.runAsync(() async {
        final b = tester.renderObject<RenderRepaintBoundary>(find.byKey(const ValueKey('shot')));
        final img = await b.toImage(pixelRatio: 2);
        final data = await img.toByteData(format: ui.ImageByteFormat.png);
        final f = File('build/hizli_cevap/${_sorgu.replaceAll(' ', '_')}_${night ? 'gece' : 'gunduz'}.png');
        f.parent.createSync(recursive: true);
        f.writeAsBytesSync(data!.buffer.asUint8List());
      });
    }
  });
}
