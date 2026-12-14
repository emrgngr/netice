// Okunamama nedenleri açıkça: nedenler özeti (her nedende "Ne yapmalı"),
// her kâğıt kartında neden + ilk öneri, kâğıt ayrıntısında ölçülen değer,
// köşe kareleri haritası ve görüntüdeki öteki kusurlar. Telefon + masaüstü,
// gündüz + gece.
//   flutter test tool/okunamama_aciklik_onizleme_test.dart [--dart-define=LANG_SHOT=en]
// Görseller build/screenshots/okunamama-acik/*.png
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
import 'package:netice/ui/unread_scans.dart';

import 'okunamayan_onizleme_test.dart' show shot;
import 'screenshots_test.dart' show loadFonts;

const _lang = String.fromEnvironment('LANG_SHOT', defaultValue: 'tr');

void main() {
  testWidgets('okunamama nedenleri açıkça önizleme', timeout: const Timeout(Duration(minutes: 20)), (tester) async {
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
          region: tr('formun dört köşesindeki siyah kareler'), cause: c.name, jpeg: img.encodeJpg(img.copyResize(im, width: im.width < 760 ? im.width : 760), quality: 70));
      await add('tarama_9A.pdf · s.4', ScanCause.blurry, img.gaussianBlur(form.clone(), radius: 14));
      await add('tarama_9A.pdf · s.9', ScanCause.blurry, img.gaussianBlur(form.clone(), radius: 18));
      await add('tarama_9A.pdf · s.12', ScanCause.faint, img.adjustColor(form.clone(), contrast: 0.25, brightness: 1.3));
      await add('tarama_9A.pdf · s.15', ScanCause.cornersMissing, img.copyCrop(form.clone(), x: 160, y: 0, width: form.width - 160, height: form.height));
      final blank = img.Image(width: form.width, height: form.height, numChannels: 3);
      img.fill(blank, color: img.ColorRgb8(248, 248, 246));
      await add('tarama_9A.pdf · s.16', ScanCause.blank, blank);
      await add('IMG_2041.jpg', ScanCause.tooDark, img.adjustColor(form.clone(), brightness: 0.25));
      await add('WhatsApp_0412.jpg', ScanCause.lowRes, img.copyResize(form.clone(), width: 520));
      // Bulanık ve aynı zamanda soluk: ayrıntıda ikisi birden görünür.
      await add('tarama_9A.pdf · s.21', ScanCause.blurry,
          img.gaussianBlur(img.adjustColor(form.clone(), contrast: 0.08, brightness: 1.6), radius: 30));
    });
    await tester.runAsync(() async {
      for (final u in store.unreadScans) {
        final r = await reportOf(store, u);
        debugPrint('${u.source} ${u.cause} -> ${r?.cause} also=${r?.also} corners=${r?.corners} ${r?.stats}');
      }
    });
    Directory('build/screenshots/okunamama-acik').createSync(recursive: true);
    NavigatorState nav() => tester.state<NavigatorState>(find.byType(Navigator).first);
    Future<void> push(Widget w) async {
      nav().push(MaterialPageRoute(builder: (_) => w));
      await tester.pumpAndSettle();
    }

    const desk = Size(1440, 1000), phoneTall = Size(390, 1700);
    UnreadScan by(String src) => store.unreadScans.firstWhere((u) => u.source == src);
    for (final mode in ['light', 'dark']) {
      store.setThemeMode(mode);
      final g = mode == 'light' ? 'gunduz' : 'gece';
      await shot(tester, NeticeApp(store: store, splash: false), phoneTall, 'okunamama-acik/telefon_liste_$g', then: () => push(const UnreadScansScreen(show: UnreadScansScreen.showUnread)));
      await shot(tester, NeticeApp(store: store, splash: false), desk, 'okunamama-acik/masaustu_liste_$g', then: () => push(const UnreadScansScreen(show: UnreadScansScreen.showUnread)));
      await shot(tester, NeticeApp(store: store, splash: false), phoneTall, 'okunamama-acik/telefon_kose_$g', then: () => push(UnreadScanScreen(scan: by('tarama_9A.pdf · s.15'))));
      await shot(tester, NeticeApp(store: store, splash: false), desk, 'okunamama-acik/masaustu_bulanik_soluk_$g', then: () => push(UnreadScanScreen(scan: by('tarama_9A.pdf · s.21'))));
      await shot(tester, NeticeApp(store: store, splash: false), phoneTall, 'okunamama-acik/telefon_dusuk_cozunurluk_$g', then: () => push(UnreadScanScreen(scan: by('WhatsApp_0412.jpg'))));
    }
    debugDisableShadows = true;
  });
}
