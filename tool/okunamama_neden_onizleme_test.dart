// Okunamama nedenleri önizlemesi: Okunamayan kâğıtlar bölümünde nedenlere
// göre özet ve süzgeç, kâğıdın asıl nedeni ve çözüm önerileri, kitapçık türü
// boş/çift işaretli kâğıdın kontrolü. Telefon + masaüstü.
//   flutter test tool/okunamama_neden_onizleme_test.dart [--dart-define=LANG_SHOT=en]
// Görseller build/screenshots/okunamama/*.png
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:material_ui/material_ui.dart';
import 'package:netice/core/models.dart';
import 'package:netice/core/store.dart';
import 'package:netice/l10n/l10n.dart';
import 'package:netice/main.dart';
import 'package:netice/omr/form_raster.dart';
import 'package:netice/omr/omr_reader.dart';
import 'package:netice/omr/scan_diagnosis.dart';
import 'package:netice/ui/review_screen.dart';
import 'package:netice/ui/unread_scans.dart';

import 'okunamayan_onizleme_test.dart' show shot;
import 'screenshots_test.dart' show loadFonts;

const _lang = String.fromEnvironment('LANG_SHOT', defaultValue: 'tr');

void main() {
  testWidgets('okunamama nedenleri önizleme', timeout: const Timeout(Duration(minutes: 20)), (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(() => loadFonts(_lang));
    L10n.use(_lang);
    final store = AppStore();
    await tester.runAsync(() => store.load(dir: Directory.systemTemp.createTempSync('okunamama')));
    store.onboardingDone = true;
    store.ratePrompted = true;
    store.hidePromo(const Duration(days: 3650));
    AppStore.showDemoNotice = false;
    store.exams.clear();
    store.students.clear();
    store.sheets.clear();
    store.unreadScans.clear();
    const key = 'ABCDEABCDEEDCBAEDCBA';
    final exam = Exam.fromKeyString(id: 'tarih_9a', name: 'TARİH 1. YAZILI', className: '9-A', key: key)
        .copyWith(bookletOrders: [List.generate(20, (i) => (i * 7 + 3) % 20)]);
    store.exams.add(exam);
    const names = [('Ada', 'Yılmaz'), ('Can', 'Kaya'), ('Ece', 'Demir'), ('Mert', 'Şahin'), ('Nur', 'Çelik'), ('Ali', 'Aydın')];
    for (final (i, (f, l)) in names.indexed) {
      store.students.add(Student(id: 's$i', firstName: f, lastName: l, number: '${101 + i}', className: '9-A'));
    }
    final rnd = math.Random(4);
    for (var i = 1; i < 4; i++) {
      store.sheets.add(Sheet(examId: exam.id, studentId: 's$i', booklet: i % 2, answers: [
        for (var q = 0; q < 20; q++) Answer(MarkState.filled, {rnd.nextDouble() < 0.8 ? key.codeUnitAt(q) - 65 : rnd.nextInt(5)}),
      ]));
    }
    // Kitapçık türü işaretlenmemiş B kâğıdı (öğrenci B'nin doğrularını işaretlemiş).
    final bKey = exam.questionsOf(1);
    final printed = [
      for (var q = 0; q < 20; q++) Answer(MarkState.filled, {q == 4 || q == 11 ? (bKey[q].correct.first + 1) % 5 : bKey[q].correct.first}),
    ];
    final raster = FormRaster(layoutFor(exam));
    final r = OmrResult(questions: [for (final a in printed) OmrQuestion(a, const [])], studentNumber: '000101', markers: const [], bookletIssue: 'blank');
    final sheet = store.addScan(exam, r);
    await tester.runAsync(() async {
      await store.attachSheetImage(
          sheet,
          img.encodeJpg(
              raster.render(answers: {for (var q = 0; q < 20; q++) q: printed[q].marked.toList()}, studentNumber: '000101'),
              quality: 80));
      final form = raster.render(answers: {0: [1], 3: [2], 7: [4]});
      Future<void> add(String src, ScanCause c, img.Image im) => store.addUnreadScan(exam.id, src, 'Kâğıdın dört köşesindeki siyah kareler bulunamadı.',
          region: tr('formun dört köşesindeki siyah kareler'), cause: c.name, jpeg: img.encodeJpg(img.copyResize(im, width: 700), quality: 70));
      await add('tarama_9A.pdf · s.4', ScanCause.blurry, img.gaussianBlur(form.clone(), radius: 14));
      await add('tarama_9A.pdf · s.9', ScanCause.blurry, img.gaussianBlur(form.clone(), radius: 18));
      await add('tarama_9A.pdf · s.12', ScanCause.faint, img.adjustColor(form.clone(), contrast: 0.25, brightness: 1.3));
      await add('tarama_9A.pdf · s.15', ScanCause.cornersMissing, img.copyCrop(form.clone(), x: 160, y: 0, width: form.width - 160, height: form.height));
      final blank = img.Image(width: form.width, height: form.height, numChannels: 3);
      img.fill(blank, color: img.ColorRgb8(248, 248, 246));
      await add('tarama_9A.pdf · s.16', ScanCause.blank, blank);
      await add('IMG_2041.jpg', ScanCause.tooDark, img.adjustColor(form.clone(), brightness: 0.25));
    });
    store.setThemeMode('light');
    Directory('build/screenshots/okunamama').createSync(recursive: true);
    NavigatorState nav() => tester.state<NavigatorState>(find.byType(Navigator).first);
    Future<void> push(Widget w) async {
      nav().push(MaterialPageRoute(builder: (_) => w));
      await tester.pumpAndSettle();
    }

    const desk = Size(1440, 1000), phone = Size(390, 844), phoneTall = Size(390, 1500);
    await shot(tester, NeticeApp(store: store, splash: false), phoneTall, 'okunamama/telefon_nedenler', then: () => push(const UnreadScansScreen()));
    await shot(tester, NeticeApp(store: store, splash: false), desk, 'okunamama/masaustu_nedenler', then: () => push(const UnreadScansScreen()));
    await shot(tester, NeticeApp(store: store, splash: false), desk, 'okunamama/masaustu_bulanik_suzgec', then: () async {
      await push(const UnreadScansScreen());
      await tester.tap(find.textContaining(tr(ScanCause.blurry.title)).first);
      await tester.pumpAndSettle();
    });
    final faint = store.unreadScans.firstWhere((u) => u.cause == 'faint');
    await shot(tester, NeticeApp(store: store, splash: false), phoneTall, 'okunamama/telefon_kagit_soluk', then: () => push(UnreadScanScreen(scan: faint)));
    await shot(tester, NeticeApp(store: store, splash: false), desk, 'okunamama/masaustu_kagit_soluk', then: () => push(UnreadScanScreen(scan: faint)));
    for (final (name, size) in [('masaustu', const Size(1100, 900)), ('telefon', phone)]) {
      await shot(tester, NeticeApp(store: store, splash: false), size, 'okunamama/${name}_kitapcik_kontrol',
          then: () => push(Scaffold(appBar: AppBar(title: Text(exam.name)), body: ReviewList(exam: exam))));
    }
    debugDisableShadows = true;
  });
}
