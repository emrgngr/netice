// Ders ders toplu optik form (boş ve okunan): ekran görüntüleri ve örnek PDF.
//   flutter test tool/ders_ders_test.dart
// Çıktılar build/screenshots/ders/ ve build/ders/
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:material_ui/material_ui.dart';
import 'package:netice/core/batch_forms.dart';
import 'package:netice/core/common_exam.dart';
import 'package:netice/core/marked_batch.dart';
import 'package:netice/core/store.dart';
import 'package:netice/l10n/l10n.dart';
import 'package:netice/main.dart';
import 'package:netice/omr/form_raster.dart';
import 'package:netice/reports/pdf_documents.dart';
import 'package:netice/ui/batch_forms_screen.dart';
import 'package:netice/ui/marked_batch_screen.dart';
import 'package:netice/ui/student_bundle_screen.dart';

import 'screenshots_test.dart' show loadFonts, shot;

void main() {
  testWidgets('ders ders toplu optik form', timeout: const Timeout(Duration(minutes: 20)), (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(() => loadFonts('tr'));
    L10n.use('tr');
    Directory('build/screenshots/ders').createSync(recursive: true);
    Directory('build/ders').createSync(recursive: true);
    final store = AppStore();
    await tester.runAsync(() => store.load(dir: Directory.systemTemp.createTempSync('ders')));
    store.onboardingDone = true;
    store.ratePrompted = true;
    store.hidePromo(const Duration(days: 3650));
    AppStore.showDemoNotice = false;
    // Her ders bütün sınıflarda olsun.
    for (final e in [...store.exams.where((e) => !e.kidForm)]) {
      for (final c in store.classNames) {
        examForClass(store, e, c);
      }
    }
    // Okunan kâğıtlara görüntü.
    await tester.runAsync(() async {
      for (final e in store.exams) {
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

    // Boş formlar: derse göre, her dersin başında ayırıcı. Örnek kısa: her ders × sınıftan 1 form.
    final groups = [for (final g in batchExamGroups(store.exams)) if (!g.kid && !g.otherForm) g];
    const o = BatchFormOptions(order: BatchOrder.examClass, divider: BatchDivider.perGroup, dividerList: true);
    final plan = planBatchForms(store, groups, store.classNames, o);
    final short = <BatchPage>[];
    var forms = 0;
    for (final p in plan.pages) {
      if (p is BatchFormPage) {
        if (forms++ % 1000 > 0) continue;
      } else {
        forms = 0;
      }
      short.add(p);
    }
    final pdf = await tester.runAsync(() => buildBatchFormsPdf(short, school: store.reportSchool));
    File('build/ders/bos_formlar_ders_ders.pdf').writeAsBytesSync(pdf!);

    // Okunan formlar: derse göre, her dersin başında ayırıcı.
    final mg = markedExamGroups(store);
    const mo = MarkedOptions(order: MarkedOrder.examClass, divider: MarkedDivider.perExam, layout: MarkedLayout.two);
    final mp = planMarkedSheets(store, mg, markedClasses(store, mg), mo, hasImage: (r) => store.sheetImageFile(r.sheet) != null);
    final items = <MarkedItem>[];
    for (final g in {for (final i in mp.items) i.group.key}) {
      items.addAll(mp.items.where((i) => i.group.key == g).take(2));
    }
    final mpdf = await tester.runAsync(() => buildMarkedSheetsPdf(layoutMarkedPages(items, mo),
        options: mo, image: (it) => renderMarkedSheet(store, it.exam, it.result, width: 900), school: store.reportSchool));
    File('build/ders/okunan_formlar_ders_ders.pdf').writeAsBytesSync(mpdf!);

    store.setThemeMode('light');
    for (final (name, size) in [('telefon', const Size(390, 3000)), ('masaustu', const Size(1440, 1300))]) {
      await shot(tester, NeticeApp(store: store, splash: false), size, 'ders/bos_$name', then: () async {
        tester.state<NavigatorState>(find.byType(Navigator).first).push(MaterialPageRoute(builder: (_) => const BatchFormsScreen()));
        await tester.pumpAndSettle();
        for (final t in ['Derse göre', 'Ders başına ayrı PDF']) {
          await tester.ensureVisible(find.text(t).last);
          await tester.tap(find.text(t).last);
          await tester.pumpAndSettle();
        }
        await tester.drag(find.byType(Scrollable).first, const Offset(0, 5000));
        await tester.pumpAndSettle();
      });
      await shot(tester, NeticeApp(store: store, splash: false), size, 'ders/okunan_$name', then: () async {
        tester.state<NavigatorState>(find.byType(Navigator).first).push(MaterialPageRoute(builder: (_) => const MarkedBatchScreen()));
        await tester.pumpAndSettle();
        for (final t in ['Derse göre', 'Her ders', 'Ders başına ayrı PDF']) {
          await tester.ensureVisible(find.text(t).last);
          await tester.tap(find.text(t).last);
          await tester.pumpAndSettle();
        }
        await tester.drag(find.byType(Scrollable).first, const Offset(0, 5000));
        await tester.pumpAndSettle();
      });
    }
    debugDisableShadows = true;
  });
}
