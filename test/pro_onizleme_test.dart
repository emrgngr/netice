// ignore_for_file: implementation_imports
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/core/pro.dart';
import 'package:netice/core/store.dart';
import 'package:netice/main.dart';
import 'package:netice/ui/exam_screen.dart';
import 'package:netice/ui/pro_preview_screen.dart';
import 'package:netice/ui/pro_screen.dart';
import 'package:netice/ui/report_preview_screen.dart';
import 'package:netice/ui/term_screen.dart';
import 'package:printing/printing.dart';
import 'package:printing/src/interface.dart';

class _FakePrinting extends PrintingPlatform {
  final pages = <List<int>?>[];

  @override
  Future<PrintingInfo> info() async => const PrintingInfo(canPrint: true, canShare: true, canRaster: true);

  @override
  Stream<PdfRaster> raster(Uint8List document, List<int>? pages, double dpi) async* {
    this.pages.add(pages);
    yield PdfRaster(20, 28, Uint8List(20 * 28 * 4));
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 25; i++) {
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
    await tester.pump(const Duration(milliseconds: 60));
  }
}

void main() {
  late AppStore store;
  late _FakePrinting printing;

  Future<BuildContext> start(WidgetTester tester, {required bool trialOver, bool empty = false}) async {
    AppStore.proFreeOnThisPlatform = false;
    printing = _FakePrinting();
    PrintingPlatform.instance = printing;
    store = AppStore();
    await tester.runAsync(() => store.load(dir: Directory.systemTemp.createTempSync('proOnizleme')));
    if (trialOver) store.trialStart = DateTime.now().subtract(const Duration(days: 40));
    if (empty) store.sheets.clear();
    expect(store.isPro, !trialOver);
    tester.view.physicalSize = const Size(400 * 2, 860 * 2);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    late BuildContext ctx;
    await tester.pumpWidget(StoreScope(
      store: store,
      child: MaterialApp(home: Builder(builder: (c) {
        ctx = c;
        return const SizedBox();
      })),
    ));
    return ctx;
  }

  testWidgets('deneme bitince karne filigranlı açılır, Pro olunca kendisi gelir', (tester) async {
    final ctx = await start(tester, trialOver: true);
    final exam = store.exams.firstWhere((e) => store.resultsOf(e).length > 5);
    final student = store.resultsOf(exam).map((r) => r.sheet.studentId).firstWhere((id) => store.studentById[id] != null)!;
    openCardsPreview(ctx, exam, studentId: student);
    await _settle(tester);
    expect(find.byType(ProPreviewScreen), findsOneWidget);
    expect(find.text('ÖNİZLEME'), findsWidgets);
    expect(find.text(store.studentById[student]!.fullName), findsOneWidget);
    // Yalnız ilk sayfa çizilir; yazdırma ve paylaşma yok.
    expect(printing.pages.every((p) => p != null && p.length == 1 && p.first == 0), isTrue);
    expect(find.byIcon(Icons.print), findsNothing);
    expect(find.byIcon(Icons.share), findsNothing);

    await tester.tap(find.byKey(const ValueKey('pro-ile-indir')));
    await _settle(tester);
    expect(find.byType(ProScreen), findsOneWidget);
    // Almadan geri dönen önizlemede kalır.
    Navigator.of(tester.element(find.byType(ProScreen))).pop();
    await _settle(tester);
    expect(find.byType(ProPreviewScreen), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('pro-ile-indir')));
    await _settle(tester);
    store.confirmPro(proYearlyId);
    Navigator.of(tester.element(find.byType(ProScreen))).pop();
    await _settle(tester);
    expect(find.byType(ProPreviewScreen), findsNothing);
    expect(tester.widget<StudentCardsPreview>(find.byType(StudentCardsPreview)).initialStudentId, student);
  });

  testWidgets('deneme bitince dönem raporu önizlemesi üç belgeyi gösterir', (tester) async {
    final ctx = await start(tester, trialOver: true);
    openTermReport(ctx);
    await _settle(tester);
    expect(find.byType(ProPreviewScreen), findsOneWidget);
    expect(find.byType(TermScreen), findsNothing);
    for (final label in ['Dönem kazanım karnesi', 'Kazanım takip çizelgesi', 'Dönem not çizelgesi']) {
      final before = printing.pages.length;
      await tester.tap(find.widgetWithText(ChoiceChip, label));
      await _settle(tester);
      expect(printing.pages.length, before + 2, reason: label);
      expect(find.text('ÖNİZLEME'), findsWidgets, reason: label);
    }
    await tester.tap(find.byKey(const ValueKey('pro-ile-indir')));
    await _settle(tester);
    store.confirmPro(proYearlyId);
    Navigator.of(tester.element(find.byType(ProScreen))).pop();
    await _settle(tester);
    expect(find.byType(TermScreen), findsOneWidget);
  });

  testWidgets('gösterilecek sonuç yoksa Pro tanıtımı açılır', (tester) async {
    final ctx = await start(tester, trialOver: true, empty: true);
    openTermReport(ctx);
    await _settle(tester);
    expect(find.byType(ProScreen), findsOneWidget);
    expect(find.byType(ProPreviewScreen), findsNothing);
  });

  testWidgets('denemede belgeler olduğu gibi açılır', (tester) async {
    final ctx = await start(tester, trialOver: false);
    openTermReport(ctx);
    await _settle(tester);
    expect(find.byType(TermScreen), findsOneWidget);
    expect(find.byType(ProPreviewScreen), findsNothing);
    expect(store.trialUsed, contains('termReport'));
  });
}
