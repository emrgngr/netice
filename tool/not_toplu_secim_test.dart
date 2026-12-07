// Kütüphane > Notlar: toplu seçim ve "Soru oluştur" şeridinin ekran görüntüleri.
//   flutter test tool/not_toplu_secim_test.dart
// Çıktılar build/screenshots/not_secim/*.png
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/bank/bank_models.dart';
import 'package:netice/bank/bank_store.dart';
import 'package:netice/core/store.dart';
import 'package:netice/l10n/l10n.dart';
import 'package:netice/main.dart';
import 'package:netice/ui/bank/library_screen.dart';
import 'package:netice/ui/bank/topic_to_exam_screen.dart';

import 'screenshots_test.dart' show loadFonts, shot;

void main() {
  testWidgets('notlarda toplu seçim', timeout: const Timeout(Duration(minutes: 20)), (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(loadFonts);
    L10n.use(const String.fromEnvironment('LANG_SHOT', defaultValue: 'tr'));
    final store = AppStore();
    final dir = Directory.systemTemp.createTempSync('not_secim');
    await tester.runAsync(() => store.load(dir: dir));
    store.onboardingDone = true;
    store.ratePrompted = true;
    store.hidePromo(const Duration(days: 3650));
    AppStore.showDemoNotice = false;
    final b = BankStore.instance;
    await tester.runAsync(() => b.load(dir: dir));
    final now = DateTime.now();
    final units = ['Greetings & alphabet', 'Numbers & colours', 'Family', 'Daily routines', 'Food & drinks', 'My house', 'Animals', 'Weather'];
    for (final (i, u) in units.indexed) {
      b.upsertNote(BankNote(
        id: 'n$i',
        subject: 'İngilizce',
        grade: 'A1',
        topic: u,
        title: 'UNIT ${(i + 1).toString().padLeft(2, '0')} / $u',
        body: 'UNIT ${i + 1} / $u — konu anlatımı, örnek cümleler ve alıştırmalar. I am tired. They are ready. Kendi örnek cümlenizi yazın.',
        source: 'ingilizce_a1.pdf',
        origin: NoteOrigin.pdf,
        created: now,
        updated: now,
      ));
    }
    b.upsertNote(BankNote(id: 'w1', subject: 'İngilizce', title: 'Ünite özeti', body: 'Word belgesinden gelen özet.', origin: NoteOrigin.word, created: now, updated: now));
    b.upsertNote(BankNote(id: 'h1', subject: 'İngilizce', kind: NoteKind.tip, title: 'To be hap bilgi', body: 'am / is / are', origin: NoteOrigin.written, created: now, updated: now));
    final out = Directory('build/screenshots/not_secim')..createSync(recursive: true);

    Future<void> page(String name, Size size, {Future<void> Function()? after}) async {
      await shot(tester, NeticeApp(store: store, splash: false), size, 'not_secim/$name', then: () async {
        tester.state<NavigatorState>(find.byType(Navigator).first).push(MaterialPageRoute(builder: (_) => const LibraryScreen(initialTab: 1)));
        await tester.pumpAndSettle();
        await after?.call();
      });
    }

    Future<void> startSelect() async {
      await tester.tap(find.widgetWithText(ActionChip, 'Seç'));
      await tester.pumpAndSettle();
    }

    Future<void> selectAll() async {
      await startSelect();
      await tester.tap(find.textContaining('Tümünü seç ·'));
      await tester.pumpAndSettle();
    }

    for (final dark in [false, true]) {
      store.themeMode = dark ? 'dark' : 'light';
      final th = dark ? 'gece' : 'gunduz';
      for (final (dev, size) in [('telefon', const Size(390, 844)), ('masaustu', const Size(1440, 900))]) {
        await page('${th}_${dev}_1_once', size);
        await page('${th}_${dev}_2_secim_acik', size, after: startSelect);
        await page('${th}_${dev}_3_tumu_secili', size, after: () async {
          await selectAll();
          expect(find.text('Seçili 10 nottan soru oluştur'), findsOneWidget);
        });
        await page('${th}_${dev}_4_pdf_secili', size, after: () async {
          await startSelect();
          await tester.tap(find.textContaining('PDF ·'));
          await tester.pumpAndSettle();
          expect(find.text('Seçili 8 nottan soru oluştur'), findsOneWidget);
        });
        await page('${th}_${dev}_4b_iki_not', size, after: () async {
          await startSelect();
          await tester.tap(find.textContaining('To be hap', findRichText: true).first);
          await tester.pumpAndSettle();
          await tester.tap(find.textContaining('UNIT 08', findRichText: true).first);
          await tester.pumpAndSettle();
          expect(find.text('Seçili 2 nottan soru oluştur'), findsOneWidget);
        });
        await shot(tester, NeticeApp(store: store, splash: false), size, 'not_secim/${th}_${dev}_6_konudan_sinava_secici', then: () async {
          tester.state<NavigatorState>(find.byType(Navigator).first).push(MaterialPageRoute(builder: (_) => const TopicToExamScreen()));
          await tester.pumpAndSettle();
          await tester.tap(find.textContaining('Kütüphanemden not seç'));
          await tester.pumpAndSettle();
          await tester.tap(find.textContaining('UNIT 08', findRichText: true).first);
          await tester.tap(find.textContaining('UNIT 07', findRichText: true).first);
          await tester.tap(find.textContaining('UNIT 06', findRichText: true).first);
          await tester.pumpAndSettle();
          expect(find.text('3 notla devam et'), findsOneWidget);
        });
        await shot(tester, NeticeApp(store: store, splash: false), size, 'not_secim/${th}_${dev}_7_konudan_sinava_uc_not', then: () async {
          tester.state<NavigatorState>(find.byType(Navigator).first).push(MaterialPageRoute(builder: (_) => const TopicToExamScreen()));
          await tester.pumpAndSettle();
          await tester.tap(find.textContaining('Kütüphanemden not seç'));
          await tester.pumpAndSettle();
          await tester.tap(find.textContaining('UNIT 08', findRichText: true).first);
          await tester.tap(find.textContaining('UNIT 07', findRichText: true).first);
          await tester.tap(find.textContaining('UNIT 06', findRichText: true).first);
          await tester.pumpAndSettle();
          await tester.tap(find.text('3 notla devam et'));
          await tester.pumpAndSettle();
          expect(find.text('3 not seçildi'), findsOneWidget);
        });
        await page('${th}_${dev}_5_soru_olustur', size, after: () async {
          await selectAll();
          await tester.runAsync(() async {
            await tester.tap(find.text('Seçili 10 nottan soru oluştur'));
            await Future<void>.delayed(const Duration(milliseconds: 300));
          });
          await tester.pumpAndSettle();
          expect(find.text('10 not seçildi'), findsOneWidget);
        });
      }
    }
    expect(out.listSync().length, 32);
    debugDisableShadows = true;
  });
}
