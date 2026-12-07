// ignore_for_file: implementation_imports
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/ui/zoom_view.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:printing/src/interface.dart';

/// Çizim isteklerini sayan sahte printing bileşeni.
class _FakePrinting extends PrintingPlatform {
  final calls = <List<int>?>[];

  @override
  Future<PrintingInfo> info() async => const PrintingInfo(canPrint: true, canShare: true, canRaster: true);

  @override
  Stream<PdfRaster> raster(Uint8List document, List<int>? pages, double dpi) async* {
    calls.add(pages);
    for (final _ in pages ?? List.filled(60, 0)) {
      yield PdfRaster(20, 28, Uint8List(20 * 28 * 4));
    }
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Önizleme bütün sayfaları aynı anda çizmemeli (uzun çalışma föyünde
/// telefonda "Out of Memory"); yalnız ekrandaki sayfalar tek tek çizilir.
void main() {
  testWidgets('uzun belgede yalnız görünen sayfalar çizilir', (tester) async {
    final fake = _FakePrinting();
    PrintingPlatform.instance = fake;

    final doc = pw.Document();
    for (var i = 0; i < 60; i++) {
      doc.addPage(pw.Page(pageFormat: PdfPageFormat.a4, build: (_) => pw.Text('Sayfa $i')));
    }
    final bytes = await doc.save();

    tester.view.physicalSize = const Size(390 * 3, 844 * 3);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(MaterialApp(
      home: Scaffold(body: ZoomPdfPreview(makePdf: (_) async => bytes, pdfFileName: 'foy.pdf')),
    ));
    for (var i = 0; i < 20; i++) {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
      await tester.pump();
    }

    expect(fake.calls, isNotEmpty);
    // Her istek tek sayfa ve yalnız ekrandakiler (60 sayfanın hepsi değil).
    expect(fake.calls.every((p) => p != null && p.length == 1), isTrue);
    expect(fake.calls.length, lessThan(8));
    expect(find.byIcon(Icons.print), findsOneWidget);
    expect(find.byIcon(Icons.share), findsOneWidget);

    // Aşağı kaydırınca sonraki sayfalar istenir.
    final before = fake.calls.length;
    await tester.drag(find.byType(ZoomablePdfPages), const Offset(0, -3000));
    for (var i = 0; i < 20; i++) {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
      await tester.pump();
    }
    expect(fake.calls.length, greaterThan(before));
    final asked = {for (final p in fake.calls) p!.single};
    expect(asked.length, lessThan(30));
    expect(asked.reduce((a, b) => a > b ? a : b), greaterThan(3));
    await tester.pump(const Duration(seconds: 1)); // çift dokunma sayacı
  });
}
