// Okunamayan kâğıtlar önizlemesi: masaüstü sınıf sınıf sınav listesi,
// "okutulmadı" uyarısı ve öğrenci ayrıntısı, Okunamayan kâğıtlar bölümü
// (yatay/dikey), okunamayan kâğıt, elle giriş, kontrol ekranında kitapçık ve
// kâğıt önizlemesi. Telefon + masaüstü.
//   flutter test tool/okunamayan_onizleme_test.dart [--dart-define=LANG_SHOT=en]
// Görseller build/screenshots/okunamayan/*.png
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
import 'package:netice/ui/review_screen.dart';
import 'package:netice/ui/unread_scans.dart';

import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';

import 'screenshots_test.dart' show loadFonts;

Future<void> shot(WidgetTester tester, Widget app, Size size, String name, {Future<void> Function()? then}) async {
  tester.view.physicalSize = size * 2;
  tester.view.devicePixelRatio = 2;
  tester.view.padding = size.width < 600 ? const FakeViewPadding(top: 48, bottom: 96) : FakeViewPadding.zero;
  tester.view.viewPadding = tester.view.padding;
  await tester.pumpWidget(const SizedBox());
  await tester.pumpWidget(RepaintBoundary(key: const ValueKey('shot'), child: app));
  await tester.pumpAndSettle();
  if (then != null) {
    await then();
    await tester.pumpAndSettle();
  }
  debugPrint('P1');
  await tester.runAsync(() async {
    for (final e in find.byType(Image).evaluate()) {
      await precacheImage((e.widget as Image).image, e).timeout(const Duration(seconds: 10), onTimeout: () => debugPrint('TIMEOUT ${(e.widget as Image).image}'));
    }
  });
  debugPrint('P2');
  await tester.pump(const Duration(milliseconds: 100));
  await tester.pumpAndSettle();
  debugPrint('P3');
  await tester.runAsync(() async {
    final boundary = tester.renderObject<RenderRepaintBoundary>(find.byKey(const ValueKey('shot')));
    final image = await boundary.toImage(pixelRatio: 2);
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    File('build/screenshots/$name.png').writeAsBytesSync(data!.buffer.asUint8List());
  });
}

const _lang = String.fromEnvironment('LANG_SHOT', defaultValue: 'tr');
const _first = ['Ada', 'Can', 'Ece', 'Mert', 'Nur', 'Ali', 'Zeynep', 'Emir', 'Elif', 'Yusuf', 'Defne', 'Kerem', 'Asya', 'Ömer'];
const _last = ['Yılmaz', 'Kaya', 'Demir', 'Şahin', 'Çelik', 'Aydın', 'Arslan', 'Doğan', 'Kılıç', 'Koç', 'Kurt', 'Öztürk'];

void main() {
  testWidgets('okunamayan kâğıtlar önizleme', timeout: const Timeout(Duration(minutes: 20)), (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(() => loadFonts(_lang));
    L10n.use(_lang);
    final store = AppStore();
    await tester.runAsync(() => store.load(dir: Directory.systemTemp.createTempSync('okunamayan')));
    store.onboardingDone = true;
    store.ratePrompted = true;
    store.hidePromo(const Duration(days: 3650));
    AppStore.showDemoNotice = false;
    store.exams.clear();
    store.students.clear();
    store.sheets.clear();
    const classes = ['A', 'B', 'C', 'D'];
    const key = 'ABCDEABCDEEDCBAEDCBA';
    final rnd = math.Random(3);
    final exams = <Exam>[];
    for (final (name, common) in [('CEZA VE MUHAKEME HUKUKU', 'ceza'), ('SİLAH VE ATIŞ', 'silah'), ('MESLEKİ YAZIŞMA', 'yazisma')]) {
      for (final c in classes) {
        exams.add(Exam.fromKeyString(id: '${common}_$c', name: name, className: c, key: key)
            .copyWith(commonId: common, bookletOrders: [List.generate(20, (i) => 19 - i)], numberDigits: 10));
      }
    }
    store.exams.addAll(exams);
    var no = 23330000;
    for (final c in classes) {
      for (var k = 0; k < 14; k++) {
        no++;
        store.students.add(Student(
            id: 'st_$no', firstName: _first[rnd.nextInt(_first.length)], lastName: _last[rnd.nextInt(_last.length)], number: '$no', className: c));
      }
    }
    // Kâğıtlar: her sınıfta 1-2 öğrencinin kâğıdı yok.
    for (final e in exams) {
      final st = store.studentsOf(e.className);
      for (final (i, s) in st.indexed) {
        if (i == (e.id.hashCode % 7).abs() || (e.className == 'A' && i == 3)) continue;
        final booklet = i % 2;
        store.sheets.add(Sheet(
          examId: e.id,
          studentId: s.id,
          booklet: booklet,
          answers: [
            for (var q = 0; q < 20; q++)
              rnd.nextDouble() < 0.8 ? Answer(MarkState.filled, {key.codeUnitAt(q) - 65}) : Answer(MarkState.filled, {rnd.nextInt(5)}),
          ],
        ));
      }
    }
    // Kontrol bekleyen: B kitapçıklı bir kâğıtta 2. soru silik.
    final ceza = exams.first;
    final rs = store.sheetsOf(ceza.id).where((s) => s.booklet == 1).toList();
    final review = rs.first;
    final ans = [...review.answers];
    ans[18] = Answer(MarkState.uncertain, {0});
    store.replaceSheet(review, review.copyWith(answers: ans));
    final reviewSheet = store.sheetsOf(ceza.id).firstWhere((s) => s.answers.any((a) => a.needsReview));
    final raster = FormRaster(layoutFor(ceza));
    final printed = [for (var p = 0; p < 20; p++) reviewSheet.answers[ceza.bookletOrders.first[p]].marked.toList()];
    final im = raster.render(
      answers: {for (var p = 0; p < 20; p++) if (p != 1) p: printed[p]},
      studentNumber: store.studentById[reviewSheet.studentId]!.number,
      booklet: 1,
    );
    await tester.runAsync(() async {
      await store.attachSheetImage(reviewSheet, img.encodeJpg(im, quality: 80));
      // Okunamayan iki kâğıt: biri yan ve bulanık, biri kesik.
      final bad1 = img.gaussianBlur(img.copyRotate(raster.render(answers: {0: [1], 3: [2]}), angle: 90), radius: 2);
      await store.addUnreadScan(ceza.id, 'tarama_ceza_A.pdf · s.7', 'Kâğıdın dört köşesindeki siyah kareler bulunamadı. Kâğıdın tamamı görünecek şekilde biraz uzaklaştırın.',
          region: tr('köşe kareleri'), jpeg: img.encodeJpg(img.copyResize(bad1, width: 900), quality: 70));
      final bad2 = img.copyCrop(raster.render(answers: {2: [0], 5: [4]}), x: 0, y: 300, width: raster.render().width, height: 1400);
      await store.addUnreadScan('silah_B', 'tarama_silah_B.pdf · s.3', 'Formun köşeleri net görünmüyor. Kâğıdı düz bir zemine koyup tamamını çerçeveye alın.',
          region: tr('köşe kareleri'), jpeg: img.encodeJpg(img.copyResize(bad2, width: 900), quality: 70));
    });
    debugPrint('HAZIR');
    final unread = store.unreadScans.first;
    final missingA = store.missingStudents(ceza).first;

    store.setThemeMode('light');
    Directory('build/screenshots/okunamayan').createSync(recursive: true);
    NavigatorState nav() => tester.state<NavigatorState>(find.byType(Navigator).first);
    Future<void> push(Widget w) async {
      nav().push(MaterialPageRoute(builder: (_) => w));
      await tester.pumpAndSettle();
    }

    const desk = Size(1440, 900), phone = Size(390, 844), phoneTall = Size(390, 1700);
    // 1) Masaüstü: sınav listesi sınıf sınıf, "okutulmadı" uyarısı açık.
    store.setExamGrouping('class');
    debugPrint('SHOT');
    await shot(tester, NeticeApp(store: store, splash: false), desk, 'okunamayan/masaustu_sinif_sinif', then: () async {
      debugPrint('T1');
      await tester.tap(find.text(tr('Sınavlar')).first);
      await tester.pump(const Duration(seconds: 1));
      debugPrint('T2');
      await tester.pumpAndSettle();
      debugPrint('T3');
      await tester.tap(find.textContaining(tr('{0} öğrencinin kâğıdı okutulmadı', [store.missingStudents(ceza).length])).last);
      await tester.pumpAndSettle();
      debugPrint('T4');
    });
    // 2) Öğrenci ayrıntısı (köprü).
    debugPrint('SHOT');
    await shot(tester, NeticeApp(store: store, splash: false), desk, 'okunamayan/masaustu_ogrenci_ayrinti', then: () async {
      await tester.tap(find.text(tr('Sınavlar')).first);
      await tester.pumpAndSettle();
      await tester.tap(find.textContaining(tr('{0} öğrencinin kâğıdı okutulmadı', [store.missingStudents(ceza).length])).last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('${missingA.number} · ${missingA.fullName}').last);
      await tester.pumpAndSettle();
    });
    // 3) Okunamayan kâğıtlar bölümü: yatay ve dikey; masaüstü ve telefon.
    for (final (name, size) in [('masaustu', desk), ('telefon', phoneTall)]) {
      debugPrint('SHOT');
    await shot(tester, NeticeApp(store: store, splash: false), size, 'okunamayan/${name}_bolum_yatay', then: () => push(const UnreadScansScreen()));
      debugPrint('SHOT');
    await shot(tester, NeticeApp(store: store, splash: false), size, 'okunamayan/${name}_bolum_dikey', then: () async {
        await push(const UnreadScansScreen());
        await tester.tap(find.text(tr('Dikey')).last);
        await tester.pumpAndSettle();
      });
    }
    // 4) Okunamayan kâğıt ve elle giriş.
    debugPrint('SHOT');
    await shot(tester, NeticeApp(store: store, splash: false), desk, 'okunamayan/masaustu_kagit', then: () => push(UnreadScanScreen(scan: unread)));
    debugPrint('SHOT');
    await shot(tester, NeticeApp(store: store, splash: false), phone, 'okunamayan/telefon_kagit', then: () => push(UnreadScanScreen(scan: unread)));
    debugPrint('SHOT');
    await shot(tester, NeticeApp(store: store, splash: false), desk, 'okunamayan/masaustu_elle_gir',
        then: () => push(ManualEntryScreen(exam: ceza, from: unread, studentId: missingA.id)));
    debugPrint('SHOT');
    await shot(tester, NeticeApp(store: store, splash: false), phone, 'okunamayan/telefon_elle_gir',
        then: () => push(ManualEntryScreen(exam: ceza, from: unread, studentId: missingA.id)));
    // 5) Kontrol: kitapçık türü ve kâğıttaki görüntü.
    for (final (name, size) in [('masaustu', const Size(1100, 1000)), ('telefon', phoneTall)]) {
      debugPrint('SHOT');
    await shot(tester, NeticeApp(store: store, splash: false), size, 'okunamayan/${name}_kontrol',
          then: () => push(Scaffold(appBar: AppBar(title: Text(ceza.name)), body: ReviewList(exam: ceza))));
    }
    debugDisableShadows = true;
  });
}
