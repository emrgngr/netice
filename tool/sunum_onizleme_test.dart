// Sunum şablonlarının önizlemesi:
//   flutter test tool/sunum_onizleme_test.dart
// build/screenshots/sunum/ klasörüne her şablon için örnek slaytlar ve
// tüm şablonların kapak panosunu yazar.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/bank/presentation.dart';
import 'package:netice/l10n/l10n.dart';
import 'package:netice/ui/present/slide_theme.dart';
import 'package:netice/ui/present/slide_view.dart';

import 'package:netice/bank/bank_models.dart';
import 'package:netice/bank/bank_store.dart';
import 'package:netice/core/store.dart';
import 'package:netice/main.dart';
import 'package:netice/reports/presentation_export.dart';
import 'package:netice/ui/present/presentation_screens.dart';
import 'package:netice/ui/theme.dart';

import 'screenshots_test.dart' show loadFonts, shot;

/// pubspec.yaml'daki tüm yazı tiplerini yükler (şablonlar farklı yazı tipleri kullanır).
Future<void> loadAllFonts() async {
  final lines = File('pubspec.yaml').readAsLinesSync();
  String? family;
  final files = <String, List<String>>{};
  for (final l in lines) {
    final f = RegExp(r'^\s*- family:\s*(.+)$').firstMatch(l);
    if (f != null) family = f[1]!.trim();
    final a = RegExp(r'^\s*- asset:\s*(.+\.(?:ttf|otf))$').firstMatch(l);
    if (a != null && family != null) (files[family] ??= []).add(a[1]!.trim());
  }
  for (final e in files.entries) {
    final loader = FontLoader(e.key);
    for (final f in e.value) {
      if (File(f).existsSync()) loader.addFont(Future.value(ByteData.sublistView(File(f).readAsBytesSync())));
    }
    await loader.load();
  }
}

Deck sampleDeck({String theme = 'ferah'}) => Deck(
      id: 'ornek',
      name: 'Hücre ve Organeller',
      subtitle: 'Biyoloji · 9. sınıf · 2. ünite',
      author: 'Atatürk Anadolu Lisesi',
      themeId: theme,
      showSource: true,
      created: DateTime(2026, 12, 3),
      updated: DateTime(2026, 12, 3),
      slides: const [
        DeckSlide(kind: SlideKind.cover),
        DeckSlide(kind: SlideKind.section, title: 'Hücrenin yapısı', text: 'Zar, sitoplazma ve çekirdek'),
        DeckSlide(
          kind: SlideKind.keyFact,
          title: 'Hap bilgi',
          text: '**Mitokondri** hücrenin enerji santralidir: besinlerdeki enerjiyi ATP\'ye dönüştürür.',
          source: 'Organeller · s. 4',
        ),
        DeckSlide(
          kind: SlideKind.bullets,
          title: 'Hücre zarının görevleri',
          points: [
            'Hücreyi dış ortamdan **ayırır** ve korur',
            '**Seçici geçirgendir**: her madde geçemez',
            'Hücreler arası **iletişimi** sağlar',
            'Madde alışverişini **düzenler**',
          ],
          source: 'Hücre zarı · s. 2',
        ),
        DeckSlide(
          kind: SlideKind.definition,
          term: 'Osmoz',
          text: 'Suyun seçici geçirgen zardan, **az yoğun** ortamdan çok yoğun ortama geçmesidir.',
        ),
        DeckSlide(
          kind: SlideKind.compare,
          title: 'Bitki ve hayvan hücresi',
          left: SlideColumn(title: 'Bitki hücresi', points: ['**Hücre duvarı** var', 'Kloroplast bulunur', 'Büyük merkezi koful']),
          right: SlideColumn(title: 'Hayvan hücresi', points: ['Hücre duvarı yok', '**Sentrozom** bulunur', 'Küçük ve çok sayıda koful']),
        ),
        DeckSlide(kind: SlideKind.stats, title: 'Sayılarla hücre', stats: [
          SlideStat('37 trilyon', 'İnsan vücudundaki yaklaşık hücre sayısı'),
          SlideStat('1665', 'Robert Hooke hücreyi ilk kez gözlemledi'),
          SlideStat('%70', 'Hücrenin büyük kısmı sudur'),
        ]),
        DeckSlide(kind: SlideKind.steps, title: 'Protein sentezi', points: [
          'DNA\'daki bilgi **mRNA**\'ya kopyalanır',
          'mRNA çekirdekten sitoplazmaya geçer',
          '**Ribozom** mRNA\'yı okur',
          'tRNA amino asitleri taşır',
          'Amino asitler birleşip **protein** oluşur',
        ]),
        DeckSlide(
          kind: SlideKind.remember,
          title: 'Unutma!',
          text: 'Ribozom **zarsız** bir organeldir; bakterilerde de bulunur. Sık karıştırılır!',
        ),
        DeckSlide(
          kind: SlideKind.question,
          title: 'Kontrol sorusu',
          text: 'Aşağıdakilerden hangisi yalnızca bitki hücrelerinde bulunur?',
          choices: ['Mitokondri', 'Kloroplast', 'Ribozom', 'Golgi cisimciği'],
          answer: 1,
          explanation: 'Kloroplast fotosentez yapan bitki hücrelerine özgüdür.',
        ),
        DeckSlide(kind: SlideKind.quote, text: 'Hücre, canlılığın gösterildiği en küçük yapı birimidir.', source: 'Hücre teorisi'),
        DeckSlide(kind: SlideKind.summary, title: 'Özet', points: [
          'Hücre canlının **en küçük** yapı birimidir',
          'Zar seçici geçirgendir',
          'Mitokondri enerji üretir',
          'Bitkide hücre duvarı ve kloroplast var',
          'Protein sentezi ribozomda olur',
        ]),
        DeckSlide(kind: SlideKind.end, title: 'Teşekkürler', text: 'Sorularınız?'),
      ],
    );

Future<void> _save(WidgetTester tester, Widget w, Size size, String name) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  await tester.pumpWidget(const SizedBox());
  await tester.pumpWidget(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: RepaintBoundary(key: const ValueKey('s'), child: w),
  ));
  await tester.pumpAndSettle();
  await tester.runAsync(() async {
    final b = tester.renderObject<RenderRepaintBoundary>(find.byKey(const ValueKey('s')));
    final img = await b.toImage(pixelRatio: 1);
    final data = await img.toByteData(format: ui.ImageByteFormat.png);
    File('build/screenshots/sunum/$name.png').writeAsBytesSync(data!.buffer.asUint8List());
  });
}

void main() {
  testWidgets('sunum şablonları', timeout: const Timeout(Duration(minutes: 20)), (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(loadFonts);
    await tester.runAsync(loadAllFonts);
    L10n.use('tr');
    Directory('build/screenshots/sunum').createSync(recursive: true);
    final only = const String.fromEnvironment('THEMES');
    final themes = [for (final t in SlideTheme.all) if (only.isEmpty || only.split(',').contains(t.id)) t];

    // Her şablon: 12 slayt, 4×3 ızgara.
    for (final th in themes) {
      final d = sampleDeck(theme: th.id);
      final vis = d.visible;
      final theme = SlideView.themeOf(d);
      await _save(
        tester,
        ColoredBox(
          color: const Color(0xFFE5E7EB),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: GridView.count(
              crossAxisCount: 4,
              mainAxisSpacing: 20,
              crossAxisSpacing: 20,
              childAspectRatio: 16 / 9,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                for (final (i, s) in vis.take(12).indexed)
                  SlideView(deck: d, slide: s, number: i + 1, total: vis.length, theme: theme, image: (_) => null, reveal: s.kind == SlideKind.question),
              ],
            ),
          ),
        ),
        const Size(2048, 900),
        'sablon_${th.id}',
      );
    }

    // Kapak panosu: tüm şablonlar.
    if (only.isEmpty) {
      await _save(
        tester,
        ColoredBox(
          color: const Color(0xFFE5E7EB),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: GridView.count(
              crossAxisCount: 5,
              mainAxisSpacing: 26,
              crossAxisSpacing: 20,
              childAspectRatio: 16 / 10.4,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                for (final th in SlideTheme.all)
                  Column(children: [
                    SlideView(
                      deck: sampleDeck(theme: th.id),
                      slide: const DeckSlide(kind: SlideKind.cover),
                      number: 1,
                      total: 12,
                      theme: th,
                      image: (_) => null,
                    ),
                    const SizedBox(height: 6),
                    Text(th.name, style: const TextStyle(fontFamily: 'PlusJakartaSans', fontSize: 18, fontWeight: FontWeight.w700, color: Color(0xFF111827))),
                  ]),
              ],
            ),
          ),
        ),
        const Size(2048, 1080),
        '0_tum_sablonlar',
      );
    }
  });

  testWidgets('sunum ekranları ve çıktılar', timeout: const Timeout(Duration(minutes: 20)), (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(loadFonts);
    await tester.runAsync(loadAllFonts);
    L10n.use('tr');
    Directory('build/screenshots/sunum').createSync(recursive: true);
    final store = AppStore();
    final dir = Directory.systemTemp.createTempSync('sunum');
    await tester.runAsync(() => store.load(dir: dir));
    store.onboardingDone = true;
    store.ratePrompted = true;
    final b = BankStore.instance;
    await tester.runAsync(() => b.load(dir: dir));
    final note = BankNote(
      id: 'n1',
      title: 'Hücre ve Organeller',
      subject: 'Biyoloji',
      grade: '9. sınıf',
      body: 'Hücre canlıların en küçük yapı birimidir.',
      created: DateTime(2026, 12, 3),
      updated: DateTime(2026, 12, 3),
    );
    b.addNotes([note]);
    final deck = sampleDeck(theme: 'ferah');
    final d2 = Deck.fromJson({...deck.toJson(), 'id': 'd2', 'name': 'Kuvvet ve Hareket', 'theme': 'okyanus'});
    final d3 = Deck.fromJson({...deck.toJson(), 'id': 'd3', 'name': 'Osmanlı Kuruluş Dönemi', 'theme': 'akademik'});
    final d4 = Deck.fromJson({...deck.toJson(), 'id': 'd4', 'name': 'Trafik Mevzuatı', 'theme': 'askeri'});
    for (final d in [d4, d3, d2, deck]) {
      b.upsertDeck(d);
    }
    const phone = Size(390, 844), desk = Size(1440, 900);
    Widget app(Widget home, {bool dark = false}) => StoreScope(
          store: store,
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: NTheme.light(),
            darkTheme: NTheme.dark(),
            themeMode: dark ? ThemeMode.dark : ThemeMode.light,
            home: home,
          ),
        );
    await shot(tester, app(DeckSetupScreen(note: note)), desk, 'sunum/e1_masaustu_hazirla');
    await shot(tester, app(DeckSetupScreen(note: note)), phone, 'sunum/e2_telefon_hazirla');
    await shot(tester, app(DeckEditorScreen(deckId: deck.id)), desk, 'sunum/e3_masaustu_duzenle');
    await shot(tester, app(DeckEditorScreen(deckId: deck.id)), phone, 'sunum/e4_telefon_duzenle');
    await shot(tester, app(DeckEditorScreen(deckId: deck.id)), desk, 'sunum/e5_sablon_secici', then: () async {
      await tester.tap(find.byTooltip('Tasarım'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Şablon değiştir'));
    });
    await shot(tester, app(DeckEditorScreen(deckId: deck.id)), desk, 'sunum/e6_tasarim', then: () async {
      await tester.tap(find.byTooltip('Tasarım'));
    });
    await shot(tester, app(SlideEditScreen(deck: deck, index: 2)), desk, 'sunum/e7_slayt_duzenle');
    await shot(tester, app(DeckPresentScreen(deck: deck, start: 9)), desk, 'sunum/e8_sunum_sunan_gorunumu', then: () async {
      await tester.sendKeyEvent(LogicalKeyboardKey.keyN);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyA);
    });
    await shot(tester, app(DeckPresentScreen(deck: deck, start: 2)), phone, 'sunum/e9_telefon_sunum');
    await shot(tester, app(const Scaffold(body: DecksTab())), desk, 'sunum/e10_kutuphane_sunumlar');

    // Çıktılar: ekran dışı çizim, PDF ve PowerPoint.
    await tester.runAsync(() async {
      final imgs = await renderDeck(deck, image: (_) => null, reveal: true);
      File('build/screenshots/sunum/cikti_slayt3.png').writeAsBytesSync(imgs[2]);
      File('build/screenshots/sunum/ornek.pptx').writeAsBytesSync(deckPptx(deck, imgs));
      for (final l in DeckPdfLayout.values) {
        File('build/screenshots/sunum/ornek_${l.name}.pdf').writeAsBytesSync(await deckPdf(deck, imgs, layout: l));
      }
    });
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 4));
  });
}
