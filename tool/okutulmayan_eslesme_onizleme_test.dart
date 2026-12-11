// Okutulmayan öğrenci / öğrencisi bulunamayan kâğıt önizlemesi (2026-12-11):
// öğrenci ayrıntısında büyük kâğıt kartları, "En olası", başka sınıfın kâğıdı
// uyarısı ve "H sınıfına taşı", formun tam ekran görünümü, kontrol bekleyen
// küçük resimlerde büyüteç. Telefon + masaüstü.
//   flutter test tool/okutulmayan_eslesme_onizleme_test.dart [--dart-define=LANG_SHOT=en]
// Görseller build/screenshots/okutulmayan/*.png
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
import 'package:netice/ui/form_image_page.dart';
import 'package:netice/ui/unread_scans.dart';

import 'okunamayan_onizleme_test.dart' show shot;
import 'screenshots_test.dart' show loadFonts;

const _lang = String.fromEnvironment('LANG_SHOT', defaultValue: 'tr');

void main() {
  testWidgets('okutulmayan eşleşme önizleme', timeout: const Timeout(Duration(minutes: 20)), (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(() => loadFonts(_lang));
    L10n.use(_lang);
    final store = AppStore();
    await tester.runAsync(() => store.load(dir: Directory.systemTemp.createTempSync('okutulmayan')));
    store.onboardingDone = true;
    store.ratePrompted = true;
    store.hidePromo(const Duration(days: 3650));
    AppStore.showDemoNotice = false;
    store.exams.clear();
    store.students.clear();
    store.sheets.clear();
    const key = 'ABCDEABCDEEDCBAEDCBA';
    final e = Exam.fromKeyString(
      id: 'e_E',
      name: 'ANAYASAL DÜZEN VE İDARİ YAPI',
      className: 'E',
      key: key,
      date: DateTime(2026, 12, 11),
    ).copyWith(numberDigits: 10, bookletOrders: [List.generate(20, (i) => 19 - i)]);
    store.exams.add(e);
    final rnd = math.Random(5);
    const names = [('ZÜLKÜF CAN', 'DEMİR', '23330173'), ('RESUL', 'ÖZTAŞ', '23330190'), ('YUSUF', 'AK', '23330194')];
    for (final (f, l, n) in names) {
      store.students.add(Student(id: 'st_$n', firstName: f, lastName: l, number: n, className: 'E'));
    }
    for (var k = 0; k < 10; k++) {
      final n = '${23330160 + k}';
      store.students.add(Student(id: 'st_$n', firstName: 'ÖĞRENCİ', lastName: '${k + 1}', number: n, className: 'E'));
      store.sheets.add(
        Sheet(
          examId: e.id,
          studentId: 'st_$n',
          answers: [
            for (var q = 0; q < 20; q++) Answer(MarkState.filled, {rnd.nextInt(5)}),
          ],
        ),
      );
    }
    store.students.add(const Student(id: 'st_kaan', firstName: 'Kaan', lastName: 'SARICA', number: '23330299', className: 'H'));
    final raster = FormRaster(layoutFor(e));
    final unmatched = <Sheet>[];
    for (final read in ['0023330299', '0023330197', '0023330290', '00233301?3']) {
      final answers = [for (var q = 0; q < 20; q++) key.codeUnitAt(q) - 65];
      final sh = Sheet(
        examId: e.id,
        studentId: null,
        readNumber: read,
        answers: [
          for (final a in answers) Answer(MarkState.filled, {a}),
        ],
      );
      store.sheets.add(sh);
      unmatched.add(sh);
      final im = raster.render(
        answers: {
          for (var p = 0; p < 20; p++) p: [answers[p]],
        },
        studentNumber: read.replaceAll('?', ' '),
      );
      await tester.runAsync(() => store.attachSheetImage(sh, img.encodeJpg(im, quality: 82)));
    }
    final resul = store.students.firstWhere((s) => s.number == '23330190');

    store.setThemeMode('light');
    Directory('build/screenshots/okutulmayan').createSync(recursive: true);
    NavigatorState nav() => tester.state<NavigatorState>(find.byType(Navigator).first);
    Future<void> push(Widget w) async {
      nav().push(MaterialPageRoute(builder: (_) => w));
      await tester.pumpAndSettle();
    }

    Future<void> missing() async {
      await push(Scaffold(appBar: AppBar(title: Text(tr('Okunamayan kâğıtlar')))));
      showMissingStudent(tester.element(find.byType(Scaffold).last), e, resul);
      await tester.pumpAndSettle();
    }

    const desk = Size(1440, 1000), phone = Size(390, 1500);
    for (final (n, size) in [('masaustu', desk), ('telefon', phone)]) {
      await shot(tester, NeticeApp(store: store, splash: false), size, 'okutulmayan/${n}_ogrenci', then: missing);
      await shot(
        tester,
        NeticeApp(store: store, splash: false),
        size == phone ? const Size(390, 844) : desk,
        'okutulmayan/${n}_tam_form',
        then: () => push(
          FormImagePage(
            file: store.sheetImageFile(store.sheets.firstWhere((s) => s.readNumber == '0023330197')),
            title: tr('Okunan no: {0}', ['0023330197']),
            subtitle: '${e.name} · E',
            actionLabel: tr('Bu kâğıt {0} adlı öğrencinin', [resul.fullName]),
            onAction: () {},
          ),
        ),
      );
    }
  });
}
