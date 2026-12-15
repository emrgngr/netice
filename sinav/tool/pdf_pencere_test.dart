// "PDF olarak al / paylaş" penceresi: build/pdf_pencere/*.png
// flutter test tool/pdf_pencere_test.dart
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/content.dart';
import 'package:netice_sinav/ui/pdf_export_sheet.dart';

import '../test/demo.dart';
import 'ekranlar_test.dart' show app, loadFonts;

void main() {
  testWidgets('pdf penceresi', (tester) async {
    await tester.runAsync(loadFonts);
    for (final night in [false, true]) {
      for (final mode in ['konu', 'sinav', 'sonuc']) {
        tester.view.physicalSize = const Size(390, 844) * 2;
        tester.view.devicePixelRatio = 2;
        await tester.pumpWidget(const SizedBox());
        await tester.pumpWidget(RepaintBoundary(
          key: const ValueKey('shot'),
          child: app(
            demoProgress(),
            night,
            Builder(
              builder: (context) => Scaffold(
                body: Center(
                  child: FilledButton(
                    onPressed: () {
                      final qs = Content.questionsOf('kpss_lisans').take(20).toList();
                      switch (mode) {
                        case 'konu':
                          PdfExport.topic(context, Content.topic('islamiyet_oncesi')!);
                        case 'sinav':
                          PdfExport.exam(context, 'kpss_lisans');
                        default:
                          PdfExport.result(context, 'KPSS karma deneme', qs, [for (final q in qs) q.answer]);
                      }
                    },
                    child: const Text('aç'),
                  ),
                ),
              ),
            ),
          ),
        ));
        await tester.tap(find.text('aç'));
        await tester.pump(const Duration(milliseconds: 500));
        await tester.pump(const Duration(seconds: 1));
        await tester.runAsync(() async {
          final b = tester.renderObject<RenderRepaintBoundary>(find.byKey(const ValueKey('shot')));
          final img = await b.toImage(pixelRatio: 2);
          final data = await img.toByteData(format: ui.ImageByteFormat.png);
          final f = File('build/pdf_pencere/${mode}_${night ? 'gece' : 'gunduz'}.png');
          f.parent.createSync(recursive: true);
          f.writeAsBytesSync(data!.buffer.asUint8List());
        });
      }
    }
    addTearDown(tester.view.reset);
  });
}
