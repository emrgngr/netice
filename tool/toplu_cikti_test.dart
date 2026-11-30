// Toplu öğrenci belgeleri: ekran görüntüleri ve örnek PDF.
//   flutter test tool/toplu_cikti_test.dart [--dart-define=THEMES=light,dark] [--dart-define=LANG_SHOT=en]
// Çıktılar build/screenshots/toplu/ ve build/toplu/ornek_toplu_belgeler.pdf
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:material_ui/material_ui.dart';
import 'package:netice/core/store.dart';
import 'package:netice/l10n/l10n.dart';
import 'package:netice/main.dart';
import 'package:netice/omr/form_raster.dart';
import 'package:netice/reports/student_bundle.dart';
import 'package:netice/ui/student_bundle_screen.dart';

import 'screenshots_test.dart' show loadFonts, shot;

void main() {
  testWidgets('toplu öğrenci belgeleri', timeout: const Timeout(Duration(minutes: 15)), (tester) async {
    const themes = String.fromEnvironment('THEMES', defaultValue: 'light,dark');
    const lang = String.fromEnvironment('LANG_SHOT', defaultValue: 'tr');
    debugDisableShadows = false;
    await tester.runAsync(() => loadFonts(lang));
    L10n.use(lang);
    Directory('build/screenshots/toplu').createSync(recursive: true);
    Directory('build/toplu').createSync(recursive: true);
    final store = AppStore();
    await tester.runAsync(() => store.load(dir: Directory.systemTemp.createTempSync('toplu')));
    store.onboardingDone = true;
    store.ratePrompted = true;
    store.hidePromo(const Duration(days: 3650));
    AppStore.showDemoNotice = false;
    final exam = store.exams.firstWhere((e) => !e.kidForm && !e.isMultiSubject && store.resultsOf(e).length > 5);

    // Okutulmuş gibi kâğıt görüntüleri: her öğrencinin cevaplarıyla doldurulmuş form.
    await tester.runAsync(() async {
      for (final r in store.resultsOf(exam)) {
        final raster = FormRaster(layoutFor(exam, mini: r.sheet.mini, classic: r.sheet.classicForm));
        final im = raster.render(
          answers: {for (var i = 0; i < r.sheet.answers.length; i++) i: r.sheet.answers[i].marked.toList()},
          studentNumber: store.studentById[r.sheet.studentId]?.number.padLeft(6, '0'),
        );
        await store.attachSheetImage(r.sheet, img.encodeJpg(im, quality: 80));
      }
    });

    // Örnek PDF: ilk 4 öğrenci, numara sırası, öğrenci öğrenci, ayraç sayfalı.
    final data = bundleDataFor(store, exam);
    final order = data.sorted(data.candidates.map((s) => s.id), BundleSort.number).take(4).toList();
    final pdf = await tester.runAsync(() => buildStudentBundlePdf(data,
        order: order,
        docs: [StudentDoc.card, StudentDoc.history, StudentDoc.sheet, StudentDoc.answers, StudentDoc.reflection, StudentDoc.term],
        options: const BundleOptions(dividers: true)));
    File('build/toplu/ornek_toplu_belgeler${lang == 'tr' ? '' : '_$lang'}.pdf').writeAsBytesSync(pdf!);
    final zip = await tester.runAsync(() => buildStudentBundleZip(data, order: order, docs: [StudentDoc.card, StudentDoc.history]));
    File('build/toplu/ornek_ayri_pdf.zip').writeAsBytesSync(zip!);

    for (final theme in themes.split(',')) {
      store.setThemeMode(theme);
      for (final (name, size, picked) in [
        ('telefon', const Size(390, 2600), false),
        ('telefon_secili', const Size(390, 2900), true),
        ('masaustu', const Size(1440, 1500), false),
      ]) {
        await shot(tester, NeticeApp(store: store, splash: false), size, 'toplu/${lang}_${theme}_$name', then: () async {
          tester.state<NavigatorState>(find.byType(Navigator).first).push(MaterialPageRoute(
              builder: (_) => StudentBundleScreen(
                    examId: exam.id,
                    initialStudents: picked ? order.toSet() : const {},
                  )));
          await tester.pumpAndSettle();
        });
      }
    }
    debugDisableShadows = true;
  });
}
