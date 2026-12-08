// Okunamayan / kontrol bekleyen kâğıtların ders ve sınıfa göre gruplanması ve
// toplu Excel analiz çıktısı: ekran görüntüleri (telefon + masaüstü, gündüz +
// gece) ve örnek .xlsx / .zip dosyaları.
//   flutter test tool/toplu_excel_onizleme_test.dart [--dart-define=LANG_SHOT=en]
// Çıktılar build/screenshots/toplu_excel/ ve build/toplu_excel/
import 'dart:io';
import 'dart:math' as math;

import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:material_ui/material_ui.dart';
import 'package:netice/core/class_results_xlsx.dart';
import 'package:netice/core/models.dart';
import 'package:netice/core/store.dart';
import 'package:netice/l10n/l10n.dart';
import 'package:netice/main.dart';
import 'package:netice/omr/form_raster.dart';
import 'package:netice/ui/bulk_results_xlsx_screen.dart';
import 'package:netice/ui/unread_scans.dart';

import 'okunamayan_onizleme_test.dart' show shot;
import 'screenshots_test.dart' show loadFonts;

const _lang = String.fromEnvironment('LANG_SHOT', defaultValue: 'tr');
const _first = ['Ada', 'Can', 'Ece', 'Mert', 'Nur', 'Ali', 'Zeynep', 'Emir', 'Elif', 'Yusuf', 'Defne', 'Kerem', 'Asya', 'Ömer'];
const _last = ['Yılmaz', 'Kaya', 'Demir', 'Şahin', 'Çelik', 'Aydın', 'Arslan', 'Doğan', 'Kılıç', 'Koç', 'Kurt', 'Öztürk'];

void main() {
  testWidgets('toplu excel ve gruplu okunamayanlar', timeout: const Timeout(Duration(minutes: 30)), (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(() => loadFonts(_lang));
    L10n.use(_lang);
    final store = AppStore();
    await tester.runAsync(() => store.load(dir: Directory.systemTemp.createTempSync('toplu_excel')));
    store.onboardingDone = true;
    store.ratePrompted = true;
    store.hidePromo(const Duration(days: 3650));
    AppStore.showDemoNotice = false;
    store.exams.clear();
    store.students.clear();
    store.sheets.clear();
    const classes = ['9-A', '9-B', '9-C', '10-A'];
    const key = 'ABCDEABCDEEDCBAEDCBA';
    final rnd = math.Random(11);
    final exams = <Exam>[];
    for (final (name, common, skill) in [('Matematik', 'mat', 0.62), ('Fizik', 'fiz', 0.7), ('Türk Dili ve Edebiyatı', 'ede', 0.8), ('Tarih', 'tar', 0.75)]) {
      for (final c in classes) {
        if (common == 'tar' && c == '10-A') continue; // her sınıfa her ders verilmez
        exams.add(Exam.fromKeyString(id: '${common}_$c', name: name, className: c, key: key)
            .copyWith(commonId: common, numberDigits: 6, date: DateTime(2026, 12, 1 + exams.length % 6)));
      }
      _skill[common] = skill;
    }
    store.exams.addAll(exams);
    var no = 100;
    for (final c in classes) {
      for (var k = 0; k < 12; k++) {
        no++;
        store.students.add(Student(
            id: 'st_$no', firstName: _first[rnd.nextInt(_first.length)], lastName: _last[rnd.nextInt(_last.length)], number: '$no', className: c));
      }
    }
    for (final e in exams) {
      final st = store.studentsOf(e.className);
      final skill = _skill[e.commonId]! + (e.className.hashCode % 7) / 100;
      for (final (i, s) in st.indexed) {
        if (i == (e.id.hashCode % 9).abs()) continue; // biri girmemiş
        final own = skill + (i % 5 - 2) / 12;
        store.sheets.add(Sheet(
          examId: e.id,
          studentId: s.id,
          answers: [
            for (var q = 0; q < 20; q++)
              rnd.nextDouble() < own
                  ? Answer(MarkState.filled, {key.codeUnitAt(q) - 65})
                  : (rnd.nextDouble() < 0.3 ? const Answer(MarkState.blank, {}) : Answer(MarkState.filled, {rnd.nextInt(5)})),
          ],
        ));
      }
    }
    // Kontrol bekleyen kâğıtlar: farklı ders ve sınıflarda belirsiz işaret.
    final raster = FormRaster(layoutFor(exams.first));
    await tester.runAsync(() async {
      for (final (examId, n) in [('mat_9-A', 2), ('fiz_9-B', 1), ('ede_9-C', 2), ('mat_10-A', 1)]) {
        final list = store.sheetsOf(examId).take(n).toList();
        for (final sh in list) {
          final ans = [...sh.answers];
          ans[3] = const Answer(MarkState.uncertain, {1});
          final fixed = sh.copyWith(answers: ans);
          store.replaceSheet(sh, fixed);
          final s = store.sheetsOf(examId).firstWhere((x) => x.studentId == sh.studentId);
          final im = raster.render(
            answers: {for (var q = 0; q < 20; q++) q: s.answers[q].marked.toList()},
            studentNumber: store.studentById[s.studentId]!.number,
          );
          await store.attachSheetImage(s, img.encodeJpg(img.copyResize(im, width: 700), quality: 70));
        }
      }
      // Okunamayan kâğıtlar.
      final bad = img.gaussianBlur(img.copyRotate(raster.render(answers: {0: [1]}), angle: 90), radius: 2);
      for (final (examId, src) in [('mat_9-A', 'tarama_mat.pdf · s.4'), ('fiz_9-C', 'tarama_fizik.pdf · s.9'), ('ede_10-A', 'IMG_2231.jpg')]) {
        await store.addUnreadScan(examId, src, 'Kâğıdın dört köşesindeki siyah kareler bulunamadı.',
            jpeg: img.encodeJpg(img.copyResize(bad, width: 600), quality: 60));
      }
    });

    // Örnek dosyalar.
    Directory('build/toplu_excel').createSync(recursive: true);
    Directory('build/screenshots/toplu_excel').createSync(recursive: true);
    final subjects = bulkSubjectsOf(store);
    final data = BulkData(subjects, {for (final c in classes) c: store.studentsOf(c)}, students: store.studentById, school: store.reportSchool);
    for (final (name, o) in [
      ('tek_dosya', const BulkXlsxOptions(studentSheets: true, subjectSheets: true)),
      ('sinif_sinif', const BulkXlsxOptions(split: BulkSplit.perClass, studentSheets: true)),
      ('ogrenci_ogrenci', const BulkXlsxOptions(split: BulkSplit.perStudent)),
      ('ders_ders', const BulkXlsxOptions(split: BulkSplit.perSubject)),
    ]) {
      final files = planBulkXlsx(data, o);
      if (files.length == 1) {
        File('build/toplu_excel/${name}_$_lang.xlsx').writeAsBytesSync(writeStyledXlsx(files.first.build(), rtl: L10n.rtl));
      } else {
        final a = Archive();
        for (final f in files) {
          final b = writeStyledXlsx(f.build(), rtl: L10n.rtl);
          a.addFile(ArchiveFile(f.path, b.length, b));
        }
        File('build/toplu_excel/${name}_$_lang.zip').writeAsBytesSync(ZipEncoder().encode(a));
      }
    }

    NavigatorState nav() => tester.state<NavigatorState>(find.byType(Navigator).first);
    Future<void> push(Widget w) async {
      nav().push(MaterialPageRoute(builder: (_) => w));
      await tester.pumpAndSettle();
    }

    const desk = Size(1440, 1000), phoneTall = Size(390, 2000);
    for (final theme in ['light', 'dark']) {
      store.setThemeMode(theme);
      final p = '${_lang}_$theme';
      for (final (name, size) in [('masaustu', desk), ('telefon', phoneTall)]) {
        await shot(tester, NeticeApp(store: store, splash: false), size, 'toplu_excel/${p}_${name}_kontrol_sinif',
            then: () => push(const UnreadScansScreen(show: UnreadScansScreen.showReview)));
        await shot(tester, NeticeApp(store: store, splash: false), size, 'toplu_excel/${p}_${name}_hepsi_ders', then: () async {
          await push(const UnreadScansScreen());
          await tester.tap(find.text(tr('Derse göre')).last);
          await tester.pumpAndSettle();
        });
        await shot(tester, NeticeApp(store: store, splash: false), size == desk ? desk : const Size(390, 3200),
            'toplu_excel/${p}_${name}_excel_tek', then: () => push(const BulkResultsXlsxScreen()));
      }
      await shot(tester, NeticeApp(store: store, splash: false), desk, 'toplu_excel/${p}_masaustu_excel_ogrenci',
          then: () => push(const BulkResultsXlsxScreen(split: BulkSplit.perStudent)));
      await shot(tester, NeticeApp(store: store, splash: false), desk, 'toplu_excel/${p}_masaustu_excel_sinif', then: () async {
        await push(const BulkResultsXlsxScreen(split: BulkSplit.perClass));
        await tester.tap(find.text('9-A').last);
        await tester.pumpAndSettle();
      });
    }
    debugDisableShadows = true;
  });
}

final _skill = <String, double>{};
