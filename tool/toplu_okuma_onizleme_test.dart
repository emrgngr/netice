// Tüm sınıfları toplu okutma önizlemesi: okutma biçimi penceresi, toplu
// okuma ekranı (sınıf ilerleme kartları, sınıf rozetleri, sınıfı bulunamayan
// kâğıt), "Kâğıt kimin?" penceresi ve Ayarlar > Okuma. Telefon + masaüstü,
// gündüz + gece.
//   flutter test tool/toplu_okuma_onizleme_test.dart [--dart-define=LANG_SHOT=en]
// Görseller build/toplu_okuma/*.png
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart' show debugDefaultTargetPlatformOverride;
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/core/models.dart';
import 'package:netice/core/store.dart';
import 'package:netice/l10n/l10n.dart';
import 'package:netice/main.dart';
import 'package:netice/omr/omr_reader.dart';
import 'package:netice/ui/bulk_scan_ui.dart';
import 'package:netice/ui/scan_screen.dart';
import 'package:netice/ui/settings_screen.dart';
import 'package:netice/ui/theme.dart';

import 'screenshots_test.dart' show loadFonts;

const _lang = String.fromEnvironment('LANG_SHOT', defaultValue: 'tr');

const _first = ['Ada', 'Can', 'Ece', 'Mert', 'Nur', 'Ali', 'Zeynep', 'Emir', 'Elif', 'Yusuf', 'Defne', 'Kerem', 'Asya', 'Ömer'];
const _last = ['Yılmaz', 'Kaya', 'Demir', 'Şahin', 'Çelik', 'Aydın', 'Arslan', 'Doğan', 'Kılıç', 'Koç', 'Kurt', 'Öztürk'];

void main() {
  testWidgets('toplu okuma önizleme', (tester) async {
    await tester.runAsync(() => loadFonts(_lang));
    L10n.use(_lang);
    final store = AppStore();
    await tester.runAsync(() => store.load(dir: Directory.systemTemp.createTempSync('toplu')));
    store.onboardingDone = true;
    store.exams.clear();
    store.students.clear();
    store.sheets.clear();
    final classes = [for (final c in 'ABCDEFGHI'.split('')) '9-$c'];
    final key = 'ABCDEABCDEABCDEABCDE';
    final exams = [
      for (final (i, c) in classes.indexed)
        Exam.fromKeyString(id: 'fizik_$i', name: 'Fizik', className: c, key: key).copyWith(commonId: 'ortak_fizik'),
    ];
    store.exams.insertAll(0, exams);
    final rnd = math.Random(7);
    var no = 100;
    for (final c in classes) {
      for (var k = 0; k < 30; k++) {
        no++;
        store.students.add(Student(
          id: 'st_$no',
          firstName: _first[rnd.nextInt(_first.length)],
          lastName: _last[rnd.nextInt(_last.length)],
          number: '$no',
          className: c,
        ));
      }
    }
    // Aynı numara iki sınıfta (sınıfı bulunamayan kâğıt örneği).
    store.students.add(const Student(id: 'dup', firstName: 'Deniz', lastName: 'Ak', number: '105', className: '9-F'));

    OmrResult read(String? number, int seed) => OmrResult(
          questions: [
            for (var q = 0; q < 20; q++)
              OmrQuestion(
                  Answer(MarkState.filled, {rnd.nextDouble() < 0.72 ? q % 5 : (q * seed + seed) % 5}), const []),
          ],
          studentNumber: number != null && !number.contains('?') ? number : null,
          numberPattern: number,
          markers: const [],
        );
    final bulk = BulkScan(store.classGroupOf(exams.first));
    final entries = <(String, Sheet?, String?, String?)>[];
    // Karışık sırayla okunan kâğıtlar (her sınıftan birkaç tane).
    final order = [
      for (var c = 0; c < classes.length; c++)
        for (var k = 0; k < 30; k++)
          if (rnd.nextDouble() < (c < 3 ? 1.0 : 0.6)) 101 + c * 30 + k,
    ]..shuffle(rnd);
    for (final (i, n) in order.indexed) {
      final sh = store.addScan(exams.first, read('$n', i + 1), bulk: bulk);
      if (i >= order.length - 6) entries.insert(0, ('tarama.pdf · s.${i + 1}', sh, null, null));
    }
    final lost = store.addScan(exams.first, read('105', 999), bulk: bulk);
    entries.insert(0, ('tarama.pdf · s.${order.length + 1}', lost, null, null));
    final missing = store.addScan(exams.first, read('9?7', 998), bulk: bulk);
    entries.insert(2, ('tarama.pdf · s.${order.length + 2}', missing, null, null));

    final out = Directory('build/toplu_okuma${_lang == 'tr' ? '' : '/$_lang'}')..createSync(recursive: true);
    Future<void> shot(String name) => tester.runAsync(() async {
          final b = tester.renderObject<RenderRepaintBoundary>(find.byKey(const ValueKey('k')));
          final img = await b.toImage(pixelRatio: 2);
          final d = await img.toByteData(format: ui.ImageByteFormat.png);
          File('${out.path}/$name.png').writeAsBytesSync(d!.buffer.asUint8List());
        });
    Future<void> pump(Widget home, {required Size size, required bool dark}) async {
      await tester.pumpWidget(const SizedBox());
      tester.view.physicalSize = size * 2;
      tester.view.devicePixelRatio = 2;
      await tester.pumpWidget(RepaintBoundary(
        key: const ValueKey('k'),
        child: StoreScope(
          store: store,
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: NTheme.light(),
            darkTheme: NTheme.dark(),
            themeMode: dark ? ThemeMode.dark : ThemeMode.light,
            locale: Locale(_lang),
            home: home,
          ),
        ),
      ));
      await tester.pumpAndSettle();
    }

    for (final (dev, size, platform) in [
      ('telefon', const Size(390, 844), TargetPlatform.android),
      ('masaustu', const Size(1280, 800), TargetPlatform.windows),
    ]) {
      debugDefaultTargetPlatformOverride = platform;
      for (final dark in [false, true]) {
        final mode = dark ? 'gece' : 'gunduz';
        // 1) Okutma biçimi penceresi.
        await pump(
          Builder(
            builder: (ctx) => Scaffold(
              body: Center(
                child: FilledButton(
                  key: const Key('ac'),
                  onPressed: () => showScanModeSheet(ctx, exams.first),
                  child: const Text('Okut'),
                ),
              ),
            ),
          ),
          size: size,
          dark: dark,
        );
        await tester.tap(find.byKey(const Key('ac')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('toplu_sec')));
        await tester.pumpAndSettle();
        await shot('1_secim_${dev}_$mode');

        // 2) "Kâğıt kimin?" penceresi.
        await pump(
          Builder(
            builder: (ctx) => Scaffold(
              body: Center(
                child: FilledButton(
                  key: const Key('ac'),
                  onPressed: () => showPlaceSheet(ctx, lost, bulk.exams),
                  child: const Text('Seç'),
                ),
              ),
            ),
          ),
          size: size,
          dark: dark,
        );
        await tester.tap(find.byKey(const Key('ac')));
        await tester.pumpAndSettle();
        await shot('3_kagit_kimin_${dev}_$mode');

        // 3) Ayarlar > Okuma.
        if (dev == 'telefon') {
          await pump(const SettingsScreen(), size: size, dark: dark);
          final title = find.byKey(const Key('okut_ask'));
          await tester.scrollUntilVisible(title, 200, scrollable: find.byType(Scrollable).first);
          await tester.runAsync(() => Scrollable.ensureVisible(tester.element(title), alignment: 0.3));
          await tester.pumpAndSettle();
          await shot('4_ayarlar_${dev}_$mode');
        }
      }
      // 4) Toplu okuma ekranı (her zaman koyu zemin).
      await pump(
        ScanScreen(examId: exams.first.id, preview: entries, classIds: [for (final e in exams) e.id]),
        size: size,
        dark: false,
      );
      await shot('2_toplu_okuma_$dev');
    }
    debugDefaultTargetPlatformOverride = null;
  });
}
