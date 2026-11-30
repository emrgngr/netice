// Rapor/belge yakınlaştırma düğmeleri önizlemesi ve denetimi:
//   pdftoppm -r 170 -png -f 1 -l 2 <rapor.pdf> build/zoomtest/p
//   flutter test tool/yakinlastirma_test.dart
// Çıktı: build/screenshots/yakinlastirma_*.png
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:printing/printing.dart';
import 'package:netice/ui/theme.dart';
import 'package:netice/ui/zoom_view.dart';

import 'screenshots_test.dart' show loadFonts, shot;

void main() {
  testWidgets('yakınlaştırma', (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(() => loadFonts());
    final files = (Directory('build/zoomtest').listSync().whereType<File>().where((f) => f.path.endsWith('.png')).toList()
      ..sort((a, b) => a.path.compareTo(b.path)));
    final pages = <PdfPreviewPageData>[];
    for (final f in files) {
      final bytes = f.readAsBytesSync();
      final img = await tester.runAsync(() async => (await (await ui.instantiateImageCodec(bytes)).getNextFrame()).image);
      pages.add(PdfPreviewPageData(image: MemoryImage(bytes), width: img!.width, height: img.height));
    }

    Widget app(bool dark, Widget body) => MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: dark ? NTheme.dark() : NTheme.light(),
          home: Builder(builder: (context) {
            final t = Theme.of(context);
            return Scaffold(
              appBar: AppBar(title: const Text('Sınav sonuç raporu')),
              body: Column(children: [
                Expanded(child: ColoredBox(color: t.scaffoldBackgroundColor, child: body)),
                Container(
                  height: 48,
                  color: NColors.ink,
                  child: const Row(mainAxisAlignment: MainAxisAlignment.end, children: [
                    Icon(Icons.print, color: Colors.white),
                    SizedBox(width: 20),
                    Icon(Icons.share, color: Colors.white),
                    SizedBox(width: 16),
                  ]),
                ),
              ]),
            );
          }),
        );

    Widget pdf() => ZoomablePdfPages(
          pages: pages,
          pageDecoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(6),
            boxShadow: [BoxShadow(color: NColors.ink.withValues(alpha: 0.18), blurRadius: 18, offset: const Offset(0, 6))],
          ),
        );

    for (final dark in [false, true]) {
      final m = dark ? 'gece' : 'gunduz';
      await shot(tester, app(dark, pdf()), const Size(390, 844), 'yakinlastirma_telefon_${m}_1_sigdir');
      await shot(tester, app(dark, pdf()), const Size(390, 844), 'yakinlastirma_telefon_${m}_2_buyuk', then: () async {
        // Tablonun üstüne çift dokunma: %200, sonra + ile %250.
        final top = tester.getTopLeft(find.byType(ZoomablePdfPages));
        final at = top + const Offset(300, 140);
        await tester.tapAt(at);
        await tester.pump(const Duration(milliseconds: 60));
        await tester.tapAt(at);
        await tester.pumpAndSettle();
        expect(find.text('%200'), findsOneWidget);
        await tester.tap(find.byIcon(Icons.add_rounded));
        await tester.pumpAndSettle();
        expect(find.text('%250'), findsOneWidget);
      });
      await shot(tester, app(dark, pdf()), const Size(1280, 800), 'yakinlastirma_masaustu_${m}_1_sigdir');
      await shot(tester, app(dark, pdf()), const Size(1280, 800), 'yakinlastirma_masaustu_${m}_2_ctrl', then: () async {
        // Ctrl + tekerlek: yakınlaşır.
        await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
        final center = tester.getCenter(find.byType(ZoomablePdfPages));
        final pointer = TestPointer(1, PointerDeviceKind.mouse);
        for (var i = 0; i < 3; i++) {
          await tester.sendEventToBinding(pointer.hover(center));
          await tester.sendEventToBinding(pointer.scroll(const Offset(0, -120)));
          await tester.pump();
        }
        await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
        await tester.pumpAndSettle();
        // Ctrl + = bir adım daha.
        await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
        await tester.sendKeyEvent(LogicalKeyboardKey.equal);
        await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
        await tester.pumpAndSettle();
        final pct = tester.widget<Text>(find.textContaining('%').last).data!;
        expect(int.parse(pct.substring(1)), greaterThan(180));
      });
    }

    // Görüntü (işaretli kâğıt / form) ekranı.
    final page = files.first.readAsBytesSync();
    Widget img() => ZoomableImageView(child: Center(child: Padding(padding: const EdgeInsets.all(12), child: Image.memory(page))));
    await shot(tester, app(false, img()), const Size(390, 844), 'yakinlastirma_gorsel_telefon', then: () async {
      await tester.tap(find.byIcon(Icons.add_rounded));
      await tester.pumpAndSettle();
      await tester.tap(find.byIcon(Icons.add_rounded));
      await tester.pumpAndSettle();
      expect(find.text('%156'), findsOneWidget);
    });
    debugDisableShadows = true;
  });
}
