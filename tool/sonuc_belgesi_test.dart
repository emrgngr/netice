// Sınıf sonuç belgesi (Excel) ve okunan formlar toplu çıktısı: ekran
// görüntüleri, örnek .xlsx ve örnek PDF'ler.
//   flutter test tool/sonuc_belgesi_test.dart [--dart-define=THEMES=light,dark] [--dart-define=LANG_SHOT=en]
// Çıktılar build/screenshots/sonuc/ ve build/sonuc/
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:material_ui/material_ui.dart';
import 'package:netice/core/class_results_xlsx.dart';
import 'package:netice/core/common_exam.dart';
import 'package:netice/core/marked_batch.dart';
import 'package:netice/core/store.dart';
import 'package:netice/l10n/l10n.dart';
import 'package:netice/main.dart';
import 'package:netice/omr/form_raster.dart';
import 'package:netice/reports/pdf_documents.dart';
import 'package:netice/ui/class_results_xlsx_screen.dart';
import 'package:netice/ui/marked_batch_screen.dart';
import 'package:netice/ui/student_bundle_screen.dart';

import 'screenshots_test.dart' show loadFonts, shot;

void main() {
  testWidgets('sınıf sonuç belgesi ve okunan formlar', timeout: const Timeout(Duration(minutes: 20)), (tester) async {
    const themes = String.fromEnvironment('THEMES', defaultValue: 'light,dark');
    const lang = String.fromEnvironment('LANG_SHOT', defaultValue: 'tr');
    debugDisableShadows = false;
    await tester.runAsync(() => loadFonts(lang));
    L10n.use(lang);
    Directory('build/screenshots/sonuc').createSync(recursive: true);
    Directory('build/sonuc').createSync(recursive: true);
    final store = AppStore();
    await tester.runAsync(() => store.load(dir: Directory.systemTemp.createTempSync('sonuc')));
    store.onboardingDone = true;
    store.ratePrompted = true;
    store.hidePromo(const Duration(days: 3650));
    AppStore.showDemoNotice = false;
    final exam = store.exams.firstWhere((e) => !e.kidForm && !e.isMultiSubject && store.resultsOf(e).length > 5);

    // Aynı sınav diğer şubelere de verilmiş gibi: her şubeye ortak sınav kopyası ve kâğıtlar.
    final rnd = math.Random(7);
    final base = store.resultsOf(exam);
    for (final c in store.classNames.where((c) => c != exam.className && store.studentsOf(c).length > 3).take(2)) {
      final e = examForClass(store, exam, c);
      final kids = store.studentsOf(c);
      for (final (i, s) in kids.indexed) {
        if (i == kids.length - 1) continue; // biri sınava girmemiş olsun
        final src = base[rnd.nextInt(base.length)].sheet;
        store.restoreSheet(store.sheets.length, src.copyWith(examId: e.id, studentId: s.id));
      }
    }
    final siblings = classExamsOf(store, store.examById(exam.id)!);

    // Okutulmuş gibi kâğıt görüntüleri.
    await tester.runAsync(() async {
      for (final e in siblings) {
        for (final r in store.resultsOf(e)) {
          final raster = FormRaster(layoutFor(e, mini: r.sheet.mini, classic: r.sheet.classicForm));
          final im = raster.render(
            answers: {for (var i = 0; i < r.sheet.answers.length; i++) i: r.sheet.answers[i].marked.toList()},
            studentNumber: store.studentById[r.sheet.studentId]?.number.padLeft(6, '0'),
          );
          await store.attachSheetImage(r.sheet, img.encodeJpg(im, quality: 80));
        }
      }
    });

    // Örnek Excel: bütün sayfalar.
    final inputs = [for (final e in siblings) ClassXlsxInput(e, store.resultsOf(e), store.studentsOf(e.className))];
    final sheets = buildClassResultSheets(inputs,
        students: store.studentById, school: store.reportSchool, o: const ClassXlsxOptions(items: true, standard: true));
    File('build/sonuc/sinif_sonuc_belgesi${lang == 'tr' ? '' : '_$lang'}.xlsx')
        .writeAsBytesSync(writeStyledXlsx(sheets, title: exam.name, rtl: L10n.rtl));

    // Örnek okunan formlar PDF'leri: tek ve çift düzen.
    final groups = markedExamGroups(store);
    final g = groups.firstWhere((g) => g.exams.any((e) => e.id == exam.id));
    for (final (name, o) in [
      ('okunan_formlar_tek', const MarkedOptions()),
      ('okunan_formlar_iki', const MarkedOptions(layout: MarkedLayout.two, divider: MarkedDivider.perClass)),
    ]) {
      final plan = planMarkedSheets(store, [g], markedClasses(store, [g]), o, hasImage: (r) => store.sheetImageFile(r.sheet) != null);
      // Örnek kısa olsun: her sınıftan ilk 3 kâğıt.
      final items = <MarkedItem>[];
      for (final c in {for (final i in plan.items) i.className}) {
        items.addAll(plan.items.where((i) => i.className == c).take(3));
      }
      final pdf = await tester.runAsync(() => buildMarkedSheetsPdf(layoutMarkedPages(items, o),
          options: o,
          image: (it) => renderMarkedSheet(store, it.exam, it.result, width: 1000),
          school: store.reportSchool));
      File('build/sonuc/$name${lang == 'tr' ? '' : '_$lang'}.pdf').writeAsBytesSync(pdf!);
    }

    for (final theme in themes.split(',')) {
      store.setThemeMode(theme);
      for (final (name, size) in [('telefon', const Size(390, 2200)), ('masaustu', const Size(1440, 1000))]) {
        await shot(tester, NeticeApp(store: store, splash: false), size, 'sonuc/${lang}_${theme}_excel_$name', then: () async {
          tester.state<NavigatorState>(find.byType(Navigator).first)
              .push(MaterialPageRoute(builder: (_) => ClassResultsXlsxScreen(examId: exam.id)));
          await tester.pumpAndSettle();
        });
        await shot(tester, NeticeApp(store: store, splash: false), size == const Size(390, 2200) ? const Size(390, 2600) : size,
            'sonuc/${lang}_${theme}_formlar_$name', then: () async {
          tester.state<NavigatorState>(find.byType(Navigator).first)
              .push(MaterialPageRoute(builder: (_) => const MarkedBatchScreen()));
          await tester.pumpAndSettle();
        });
      }
    }
    debugDisableShadows = true;
  });
}
