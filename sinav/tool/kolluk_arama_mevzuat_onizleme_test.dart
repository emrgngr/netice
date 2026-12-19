import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/kolluk_kutuphane.dart';
import 'package:netice_sinav/ui/app_menu.dart';

import '../test/demo.dart';
import 'ekranlar_test.dart' show app, loadFonts;

Future<void> _save(WidgetTester tester, String name) async {
  await tester.runAsync(() async {
    final b = tester.renderObject<RenderRepaintBoundary>(find.byKey(const ValueKey('shot')));
    final img = await b.toImage(pixelRatio: 2);
    final data = await img.toByteData(format: ui.ImageByteFormat.png);
    final f = File('/mnt/project-files/netice/kolluk-arama-mevzuat/$name.png');
    f.parent.createSync(recursive: true);
    f.writeAsBytesSync(data!.buffer.asUint8List());
  });
}

void main() {
  testWidgets('arama mevzuat önizleme', (tester) async {
    await tester.runAsync(loadFonts);
    // ignore: invalid_use_of_visible_for_testing_member
    KollukKutuphane.instance.testIcinKur(File(kollukKutuphaneAsset).readAsBytesSync());
    for (final night in [false, true]) {
      for (final (size, dev) in const [(Size(390, 1500), 'tel'), (Size(1366, 1100), 'pc')]) {
        tester.view.physicalSize = size * 2;
        tester.view.devicePixelRatio = 2;
        await tester.pumpWidget(const SizedBox());
        await tester.pumpWidget(RepaintBoundary(key: const ValueKey('shot'), child: app(demoProgress(), night, const SearchScreen(query: 'ifade alma'))));
        await tester.pump(const Duration(milliseconds: 300));
        await tester.pump(const Duration(seconds: 1));
        final p = find.byKey(const ValueKey('arama-mevzuat'), skipOffstage: false);
        if (p.evaluate().isNotEmpty) {
          await tester.ensureVisible(p);
          await tester.pump(const Duration(seconds: 1));
        }
        await _save(tester, 'ifade_alma_${dev}_${night ? 'gece' : 'gunduz'}');
      }
    }
    addTearDown(tester.view.reset);
  });
}
