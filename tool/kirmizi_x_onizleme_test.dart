// Kırmızı X önizlemesi: okuma listesinde tespit edilemeyen öğrenci ve
// okunamayan form satırları (telefon + masaüstü).
//   flutter test tool/kirmizi_x_onizleme_test.dart
// Görseller build/kirmizi_x/*.png
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart' show debugDefaultTargetPlatformOverride;
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/core/models.dart';
import 'package:netice/core/store.dart';
import 'package:netice/l10n/l10n.dart';
import 'package:netice/main.dart';
import 'package:netice/ui/scan_screen.dart';
import 'package:netice/ui/settings_screen.dart';
import 'package:netice/ui/theme.dart';

import 'screenshots_test.dart' show loadFonts;

void main() {
  testWidgets('kırmızı X', (tester) async {
    await tester.runAsync(loadFonts);
    L10n.use('tr');
    final store = AppStore();
    await tester.runAsync(() => store.load(dir: Directory.systemTemp.createTempSync('kirmizi')));
    store.onboardingDone = true;
    final exam = store.examById('demo_exam')!;
    final have = store.sheetsOf(exam.id).where((s) => s.studentId != null).toList();
    final ok = have[0];
    final auto = have[1];
    final lost = have[2];
    final st = store.studentById[lost.studentId]!;
    // Öğrenci numarasının iki hanesi boş bırakılmış kâğıt.
    final n = st.number.padLeft(exam.numberDigits, '0');
    final read = [for (var i = 0; i < n.length; i++) (i >= n.length - 3) ? '?' : n[i]].join();
    store.sheets.remove(lost);
    final unknown = Sheet(examId: exam.id, answers: lost.answers, readNumber: read);
    store.sheets.add(unknown);
    final autoSt = store.studentById[auto.studentId]!;
    final an = autoSt.number.padLeft(exam.numberDigits, '0');
    final autoSheet = Sheet(
        examId: exam.id,
        studentId: auto.studentId,
        answers: auto.answers,
        readNumber: '${an.substring(0, 2)}?${an.substring(3)}',
        autoMatch: 'number');
    store.sheets[store.sheets.indexOf(auto)] = autoSheet;
    final preview = <(String, Sheet?, String?, String?)>[
      ('tarama.pdf · s.7', null, tr('Kâğıdın dört köşesindeki siyah kareler bulunamadı. Kâğıdın tamamı görünecek şekilde biraz uzaklaştırın.'),
          tr('formun dört köşesindeki siyah kareler')),
      ('tarama.pdf · s.6', unknown, null, null),
      ('tarama.pdf · s.5', autoSheet, null, null),
      ('tarama.pdf · s.4', ok, null, null),
    ];
    Directory('build/kirmizi_x').createSync(recursive: true);
    for (final (name, size, platform) in [
      ('telefon', const Size(390, 844), TargetPlatform.android),
      ('masaustu', const Size(1280, 800), TargetPlatform.windows),
    ]) {
      debugDefaultTargetPlatformOverride = platform;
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
            home: ScanScreen(examId: exam.id, preview: preview),
          ),
        ),
      ));
      await tester.pumpAndSettle();
      await tester.runAsync(() async {
        final b = tester.renderObject<RenderRepaintBoundary>(find.byKey(const ValueKey('k')));
        final img = await b.toImage(pixelRatio: 2);
        final d = await img.toByteData(format: ui.ImageByteFormat.png);
        File('build/kirmizi_x/$name.png').writeAsBytesSync(d!.buffer.asUint8List());
      });
    }
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('uyarı sesi ayarı', (tester) async {
    await tester.runAsync(loadFonts);
    L10n.use('tr');
    final store = AppStore();
    await tester.runAsync(() => store.load(dir: Directory.systemTemp.createTempSync('uyari_ayar')));
    store.onboardingDone = true;
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    for (final dark in [false, true]) {
      await tester.pumpWidget(const SizedBox());
      tester.view.physicalSize = const Size(390, 844) * 2;
      tester.view.devicePixelRatio = 2;
      await tester.pumpWidget(RepaintBoundary(
        key: const ValueKey('a'),
        child: StoreScope(
          store: store,
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: dark ? NTheme.dark() : NTheme.light(),
            home: const SettingsScreen(),
          ),
        ),
      ));
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(find.text('Okuma titreşimi'), 200, scrollable: find.byType(Scrollable).first);
      await tester.runAsync(() => Scrollable.ensureVisible(tester.element(find.text('Okuma sesi')), alignment: 0.1));
      await tester.pumpAndSettle();
      await tester.runAsync(() async {
        final b = tester.renderObject<RenderRepaintBoundary>(find.byKey(const ValueKey('a')));
        final img = await b.toImage(pixelRatio: 2);
        final d = await img.toByteData(format: ui.ImageByteFormat.png);
        File('build/kirmizi_x/ayar_${dark ? 'gece' : 'gunduz'}.png').writeAsBytesSync(d!.buffer.asUint8List());
      });
    }
    debugDefaultTargetPlatformOverride = null;
  });
}
