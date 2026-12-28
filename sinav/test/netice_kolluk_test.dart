import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/flavor.dart';
import 'package:netice_sinav/core/kolluk_rehber.dart';
import 'package:netice_sinav/core/kolluk_sozluk.dart';
import 'package:netice_sinav/core/progress.dart';
import 'package:netice_sinav/ui/netice_kolluk_screen.dart';
import 'package:netice_sinav/ui/quiz_screen.dart';
import 'package:netice_sinav/ui/scope.dart';
import 'package:netice_sinav/ui/theme.dart';

import 'demo.dart';

Widget _app(Progress p, Widget home, {bool dark = false}) => ProgressScope(
      progress: p,
      child: MaterialApp(theme: buildTheme(dark ? SinavColors.night : SinavColors.day), home: home),
    );

Future<void> _sekme(WidgetTester tester, KollukSekme s) async {
  DefaultTabController.of(tester.element(find.byType(TabBarView))).animateTo(kollukGorunenSekmeler.indexOf(s));
  await tester.pumpAndSettle();
}

void main() {
  _sinavimTesti();
  test('sözlük: tekil terimler, geçerli alan ve dayanak', () {
    final terimler = kollukSozluk.map((t) => '${t.alan}|${t.terim.toLowerCase()}').toList();
    expect(terimler.toSet().length, terimler.length, reason: 'aynı alanda aynı terim iki kez');
    expect(kollukSozluk.length, greaterThanOrEqualTo(500));
    expect(kollukSozlukResmi.every((t) => t.konu.startsWith('km_')), isTrue);
    expect(kollukSozluk.map((t) => t.id).toSet().length, kollukSozluk.length);
    for (final t in kollukSozluk) {
      expect(kollukSozlukAlanlari, contains(t.alan), reason: t.terim);
      expect(t.tanim.trim(), isNotEmpty);
      expect(t.dayanak.trim(), isNotEmpty, reason: t.terim);
      expect(t.tanim.contains('POMEM') || t.terim.contains('POMEM'), isFalse);
    }
    for (final a in kollukSozlukAlanlari) {
      expect(kollukSozluk.where((t) => t.alan == a).length, greaterThanOrEqualTo(3), reason: a);
    }
  });

  test('sözlük testi ve kanun numarası testi doğru cevaplı, şıkları tekil', () {
    for (var seed = 0; seed < 20; seed++) {
      final qs = [...kollukSozlukTesti(20, seed: seed), ...kanunNumarasiTesti(kollukNumaraliKanunlar(kollukKanunlari), 20, seed: seed)];
      expect(qs.length, 40);
      for (final q in qs) {
        expect(q.options.length, 4, reason: q.text);
        expect(q.options.toSet().length, 4, reason: q.text);
        expect(q.answer, inInclusiveRange(0, 3));
      }
    }
    // Sözlük testinde doğru şık tanımın terimi.
    final q = kollukSozlukTesti(1, seed: 1).single;
    final t = kollukSozluk.firstWhere((t) => q.text.contains(t.tanim));
    expect(q.options[q.answer], t.terim);
  });

  testWidgets('Netice Kolluk: tüm sekmeler açılır, testler başlar', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.6;
    addTearDown(tester.view.reset);
    final p = demoProgress()..setActiveExam('guv_polis_akademisi');
    await tester.pumpWidget(_app(p, const NeticeKollukScreen()));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('netice-kolluk-hero')), findsOneWidget);
    // POMEM yalnız aday görevinin adında geçer (kullanıcı kararı 2026-12-19).
    expect(find.textContaining('POMEM').evaluate().every((e) => (e.widget as Text).data == 'POMEM öğrenci adayı'), isTrue);

    for (final s in kollukGorunenSekmeler) {
      await _sekme(tester, s);
      expect(tester.takeException(), isNull, reason: s.name);
    }

    // Sözlükte arama.
    await _sekme(tester, KollukSekme.sozluk);
    await tester.enterText(find.byKey(const ValueKey('kolluk-sozluk-ara')), 'suçüstü');
    await tester.pumpAndSettle();
    expect(find.text('Suçüstü'), findsOneWidget);

    // Soru bankası: kanun numarası testi açılır.
    await _sekme(tester, KollukSekme.soru);
    await tester.tap(find.byKey(const ValueKey('kanun-no-testi')));
    await tester.pumpAndSettle();
    // Önce soru sayısı sorulur; 10 seçilip başlatılır.
    await tester.tap(find.byKey(const ValueKey('soru-sayisi-10')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('soru-sayisi-basla')));
    await tester.pumpAndSettle();
    expect(find.byType(QuizScreen), findsOneWidget);
    expect(tester.widget<QuizScreen>(find.byType(QuizScreen)).questions.length, 10);
  });

  testWidgets('Netice Kolluk gece görünümünde ve dar ekranda taşmadan açılır', (tester) async {
    tester.view.physicalSize = const Size(360 * 3, 740 * 3);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(_app(demoProgress(), const NeticeKollukScreen(), dark: true));
    await tester.pumpAndSettle();
    for (final s in kollukGorunenSekmeler) {
      await _sekme(tester, s);
      expect(tester.takeException(), isNull, reason: s.name);
    }
  });

  testWidgets('Madde kartları: konu listesi, arama ve uzun kart taşmadan açılır', (tester) async {
    tester.view.physicalSize = const Size(360 * 3, 740 * 3);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final n = kollukSayilar();
    expect(n.madde, greaterThan(4000));
    expect(n.ozet, greaterThan(400));
    expect(kollukSureleri().length, greaterThan(500));
    await tester.pumpWidget(_app(demoProgress(), const KollukMaddeKartlariScreen(), dark: true));
    await tester.pumpAndSettle();
    expect(find.byType(ListTile), findsWidgets);
    await tester.enterText(find.byKey(const ValueKey('kolluk-madde-ara')), 'nezarethane');
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await tester.tap(find.text('Bulunanlarla çalış'));
    await tester.pumpAndSettle();
    // Kartı çevir: uzun resmî metin taşmamalı.
    await tester.tap(find.text('Çevirmek için dokun'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('Vitrin: tam kütüphane yalnız Netice Kolluk\'ta; Sınav\'da indirme kartı', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.6;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(_app(demoProgress(), const NeticeKollukScreen()));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('ksekme-kutuphane')), AppFlavor.kolluk ? findsOneWidget : findsNothing);
    expect(find.byKey(const ValueKey('kolluk-indir-karti')), AppFlavor.kolluk ? findsNothing : findsOneWidget);
    // Soru bankası ve ders anlatımları iki uygulamada da var.
    expect(find.byKey(const ValueKey('ksekme-soru')), findsOneWidget);
    expect(find.byKey(const ValueKey('ksekme-anlatim')), findsOneWidget);
  });
}

void _sinavimTesti() {
  testWidgets('Sınavım: tüm kolluk sınavları listelenir, seçince içerik otomatik gelir', (tester) async {
    tester.view.physicalSize = const Size(390 * 3, 2400 * 3);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final p = demoProgress();
    await tester.pumpWidget(_app(p, const NeticeKollukScreen(sekme: KollukSekme.sinav, sekmeler: [KollukSekme.sinav])));
    await tester.pumpAndSettle();
    // Bütün kolluk sınavları bir kümede görünür.
    final kumedekiler = [for (final (_, _, l) in kollukSinavKumeleri()) ...l.map((e) => e.id)];
    expect(kumedekiler.toSet(), kollukSinavlari.map((e) => e.id).toSet());
    for (final e in kollukSinavlari) {
      expect(find.byKey(ValueKey('ksinav-${e.id}'), skipOffstage: false), findsOneWidget, reason: e.id);
    }
    // Her sınavın paketi boş değil: dersi, konusu ve sorusu var.
    for (final e in kollukSinavlari) {
      final n = KollukSinavPaketi(e.id);
      expect(n.dersler, isNotEmpty, reason: e.id);
      expect(n.soru, greaterThan(0), reason: e.id);
    }
    // Seçince etkin sınav olur, görev yolu eşleşir ve paket açılır.
    await tester.ensureVisible(find.byKey(const ValueKey('ksinav-guv_jsga')));
    await tester.tap(find.byKey(const ValueKey('ksinav-guv_jsga')));
    await tester.pumpAndSettle();
    expect(p.activeExam, 'guv_jsga');
    expect(p.kollukRol, 'jsga_aday');
    expect(find.byKey(const ValueKey('ksinav-paket')), findsOneWidget);
    expect(find.byKey(const ValueKey('ksinav-ders-kmev_askeri'), skipOffstage: false), findsOneWidget);
    expect(tester.takeException(), isNull);

    // Ders testi: soru sayısını kullanıcı seçer (elle 37).
    final dersTesti = find.descendant(of: find.byKey(const ValueKey('ksinav-ders-kmev_askeri')), matching: find.byType(TextButton));
    await tester.ensureVisible(dersTesti);
    await tester.pumpAndSettle();
    await tester.tap(dersTesti);
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const ValueKey('soru-sayisi-elle')), '37');
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('soru-sayisi-basla')));
    await tester.pumpAndSettle();
    expect(tester.widget<QuizScreen>(find.byType(QuizScreen)).questions.length, 37);
  });
}
