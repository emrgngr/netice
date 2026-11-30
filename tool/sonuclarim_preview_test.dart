// Sonuçlarım önizlemesi: flutter test tool/sonuclarim_preview_test.dart
// Görüntüler build/screenshots/sonuclarim_*.png olarak yazılır.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/core/report.dart';
import 'package:netice/core/result_codes.dart';
import 'package:netice/core/results_inbox.dart';
import 'package:netice/core/results_publish.dart';
import 'package:netice/core/store.dart';
import 'package:netice/main.dart';
import 'package:netice/reports/result_slips_pdf.dart';
import 'package:netice/ui/offline_results_screen.dart';
import 'package:netice/ui/results_inbox_screen.dart';
import 'package:netice/ui/results_publish_screen.dart';
import 'package:netice/ui/theme.dart';

import 'screenshots_test.dart' show loadFonts, shot;

void main() {
  testWidgets('Sonuçlarım önizlemesi', (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(loadFonts);
    final store = AppStore();
    await tester.runAsync(() => store.load(dir: Directory.systemTemp.createTempSync('sonuclarim')));
    store.onboardingDone = true;
    final exam = store.exams.first;
    final results = store.resultsOf(exam).where((r) => store.studentById[r.sheet.studentId] != null).toList();
    final report = ExamReport.build(exam, results);
    ResultCodes.dirOverride = Directory.systemTemp.createTempSync('kodlar');
    ResultsInbox.dirOverride = Directory.systemTemp.createTempSync('kutu');
    final codes = await tester.runAsync(
        () => ResultCodes.instance.codesFor(exam.id, [for (final r in results) r.sheet.studentId!]));
    final items = [
      for (final r in results)
        SlipItem(
          store.studentById[r.sheet.studentId]!,
          codes![r.sheet.studentId]!,
          buildResultPayload(
              exam: exam,
              result: r,
              student: store.studentById[r.sheet.studentId]!,
              report: report,
              school: store.reportSchool,
              options: const ResultShareOptions(rank: true, message: 'Hareket konusunda çok iyisin; enerjiye biraz daha çalışalım.'),
              language: 'tr'),
        ),
    ];
    Widget app(Widget home, {bool dark = false}) => StoreScope(
          store: store,
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: NTheme.light(),
            darkTheme: NTheme.dark(),
            themeMode: dark ? ThemeMode.dark : ThemeMode.light,
            home: home,
          ),
        );
    for (final dark in [false, true]) {
      final n = dark ? '_gece' : '';
      await shot(tester, app(ResultsPublishScreen(examId: exam.id), dark: dark), const Size(420, 1900), 'sonuclarim_1_egitmen$n');
      await shot(tester, app(OfflineResultsScreen(examId: exam.id), dark: dark), const Size(420, 1700), 'sonuclarim_5_telefonsuz$n');
      await shot(
          tester,
          app(Scaffold(body: SingleChildScrollView(padding: const EdgeInsets.all(16), child: ResultView(data: items.first.data))), dark: dark),
          const Size(420, 1000),
          'sonuclarim_3_uygulama_sonuc$n');
    }
    await tester.runAsync(() async {
      for (final it in items.take(2)) {
        await ResultsInbox.instance.add(SavedResult(link: 'https://neticeoptik.com/sonuc#AX${it.code}', secret: '1', data: it.data, added: DateTime(2026, 11, 30)));
      }
    });
    await shot(tester, app(const ResultsInboxScreen()), const Size(420, 844), 'sonuclarim_2_uygulama_liste');
    final kiosk = ResultKioskScreen(
        title: 'Sonuç köşesi', examTitle: '${exam.name} · ${exam.className}', items: items, seconds: 60, board: false, exitPin: '');
    await shot(tester, app(kiosk), const Size(1366, 820), 'sonuclarim_6_sonuc_kosesi');
    await shot(tester, app(kiosk), const Size(1366, 820), 'sonuclarim_7_sonuc_kosesi_sonuc', then: () async {
      for (final ch in items.first.code.split('')) {
        await tester.tap(find.widgetWithText(FilledButton, ch).first);
        await tester.pump();
      }
    });
    final board = ResultKioskScreen(
        title: 'Akıllı tahta', examTitle: '${exam.name} · ${exam.className}', items: items, seconds: 15, board: true, exitPin: '1234');
    await shot(tester, app(board), const Size(1600, 900), 'sonuclarim_8_tahta_bireysel', then: () async {
      for (final ch in items[1].code.substring(0, 3).split('')) {
        await tester.tap(find.widgetWithText(FilledButton, ch).first);
        await tester.pump();
      }
    });
    await shot(tester, app(board), const Size(1600, 900), 'sonuclarim_9_tahta_bulanik', then: () async {
      for (final ch in items[1].code.split('')) {
        await tester.tap(find.widgetWithText(FilledButton, ch).first);
        await tester.pump();
      }
    });
    await shot(tester, app(ClassBoardScreen(exam: exam, items: items, exitPin: '')), const Size(1600, 900), 'sonuclarim_10_tahta_sinif');
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 70));

    // PDF'ler.
    final out = Directory('build/test_output')..createSync(recursive: true);
    await tester.runAsync(() async {
      File('${out.path}/kapali_fis.pdf').writeAsBytesSync(await buildSealedSlipsPdf(exam: exam, items: items, school: store.reportSchool));
      File('${out.path}/kodlu_liste.pdf').writeAsBytesSync(await buildCodedListPdf(exam: exam, items: items, school: store.reportSchool));
      File('${out.path}/kod_kartlari.pdf').writeAsBytesSync(await buildCodeCardsPdf(exam: exam, items: items, school: store.reportSchool));
    });
    debugDisableShadows = true;
  });
}
