// Yazı tipi ve yazı boyutu seçenekleri önizlemesi (Ayarlar > Görünüm) ve
// her yazı tipiyle örnek sınav raporu.
//   flutter test tool/yazi_tipi_onizleme_test.dart
// Görseller build/yazi_tipi/*.png, raporlar build/yazi_tipi/*.pdf
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart' show debugDefaultTargetPlatformOverride;
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/core/font_downloads.dart';
import 'package:netice/core/fonts.dart';
import 'package:netice/core/models.dart';
import 'package:netice/core/scoring.dart';
import 'package:netice/core/store.dart';
import 'package:netice/l10n/l10n.dart';
import 'package:netice/main.dart';
import 'package:netice/reports/pdf_documents.dart';
import 'package:netice/ui/font_library_screen.dart';
import 'package:netice/ui/settings_screen.dart';
import 'package:netice/ui/theme.dart';

import 'screenshots_test.dart' show loadFonts;

/// pubspec.yaml'daki ek yazı tipi ailelerini test ortamına yükler.
Future<void> loadExtraFonts() async {
  for (final f in AppFont.bundled) {
    if (f.file == null) continue;
    final l = FontLoader(f.family);
    for (final bold in [false, true]) {
      l.addFont(Future.value(ByteData.sublistView(File(f.asset(bold: bold)!).readAsBytesSync())));
    }
    await l.load();
  }
}

void main() {
  testWidgets('yazı tipi ayarları', (tester) async {
    await tester.runAsync(() async {
      await loadFonts();
      await loadExtraFonts();
    });
    L10n.use('tr');
    FontDownloads.dir = Directory.systemTemp.createTempSync('indirilen');
    FontDownloads.allowNetwork = false;
    await tester.runAsync(FontCatalog.load);
    final store = AppStore();
    final dir = Directory.systemTemp.createTempSync('yazi_tipi');
    await tester.runAsync(() => store.load(dir: dir));
    store.onboardingDone = true;
    Directory('build/yazi_tipi').createSync(recursive: true);
    debugDefaultTargetPlatformOverride = TargetPlatform.android;

    Future<void> shot(String name, {required bool dark, Size size = const Size(390, 844), Widget? home, Future<void> Function()? then}) async {
      await tester.pumpWidget(const SizedBox());
      tester.view.physicalSize = size * 2;
      tester.view.devicePixelRatio = 2;
      NTheme.family = AppFont.of(store.uiFont).family;
      final scale = store.uiTextScale;
      await tester.pumpWidget(RepaintBoundary(
        key: const ValueKey('a'),
        child: StoreScope(
          store: store,
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: dark ? NTheme.dark() : NTheme.light(),
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(scale)),
              child: child!,
            ),
            home: home ?? const SettingsScreen(),
          ),
        ),
      ));
      await tester.pumpAndSettle();
      if (home == null) {
        await tester.scrollUntilVisible(find.text('Belgelerin yazı tipi'), 300, scrollable: find.byType(Scrollable).first);
        await tester.runAsync(() => Scrollable.ensureVisible(tester.element(find.text('Yazı tipi').first), alignment: 0.02));
        await tester.pumpAndSettle();
      } else {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 300)));
        await tester.pumpAndSettle();
      }
      if (then != null) {
        await then();
        await tester.pumpAndSettle();
      }
      await tester.runAsync(() async {
        final b = tester.renderObject<RenderRepaintBoundary>(find.byKey(const ValueKey('a')));
        final img = await b.toImage(pixelRatio: 2);
        final d = await img.toByteData(format: ui.ImageByteFormat.png);
        File('build/yazi_tipi/$name.png').writeAsBytesSync(d!.buffer.asUint8List());
      });
    }

    await shot('1_telefon_netice_normal', dark: false);
    store.setUiFont('nunito');
    await shot('2_telefon_nunito_el_yazisi', dark: false, then: () => tester.tap(find.text('El yazısı').first));
    store.setUiFont('lexend');
    store.setUiTextScale(1.35);
    await shot('3_telefon_lexend_kolay_okunur_gece', dark: true, then: () => tester.tap(find.text('Kolay okunur').first));
    store.setUiFont('robotoslab');
    store.setUiTextScale(1.0);
    await shot('4_masaustu_tumu', dark: false, size: const Size(1280, 1400),
        then: () => tester.tap(find.textContaining('Tümünü göster').first));
    await shot('5_telefon_kutuphane', dark: false, home: const FontLibraryScreen(selected: 'robotoslab'));
    await shot('6_telefon_kutuphane_arama_gece', dark: true, home: const FontLibraryScreen(selected: 'robotoslab'), then: () async {
      await tester.enterText(find.byType(TextField), 'slab');
      await tester.tap(find.text('Tırnaklı').first);
    });

    debugDefaultTargetPlatformOverride = null;
  });

  test('her yazı tipiyle sınav raporu', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    L10n.use('tr');
    final exam = Exam.fromKeyString(id: 'x', name: 'Matematik 1. yazılı', className: '9-A', key: 'ABCDEABCDEABCDEABCDE');
    final sheets = [
      for (var i = 0; i < 6; i++)
        Sheet(examId: 'x', studentId: null, answers: [for (var q = 0; q < 20; q++) Answer.choice((q * i) % 5)])
    ];
    final results = Scorer.scoreAll(exam, sheets);
    for (final f in AppFont.bundled) {
      final school = SchoolInfo(name: 'Atatürk Anadolu Lisesi', province: 'Ankara', district: 'Çankaya', fontFamily: f.key);
      final pdf = await buildResultsPdf(exam: exam, results: results, students: const {}, school: school);
      expect(pdf.length, greaterThan(1000));
      File('build/yazi_tipi/rapor_${f.key}.pdf')
        ..createSync(recursive: true)
        ..writeAsBytesSync(pdf);
    }
  });
}
