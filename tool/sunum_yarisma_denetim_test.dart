// Nottan sunum ve sunumdan yarışma akışlarının uçtan uca denetimi:
//   flutter test tool/sunum_yarisma_denetim_test.dart
// build/screenshots/denetim/ klasörüne gerçek akışın ekranlarını (telefon ve
// masaüstü, gündüz ve gece) ve her not türünden çıkan slaytları yazar.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/bank/ai_questions.dart';
import 'package:netice/bank/bank_models.dart';
import 'package:netice/bank/bank_store.dart';
import 'package:netice/bank/presentation.dart';
import 'package:netice/core/store.dart';
import 'package:netice/l10n/l10n.dart';
import 'package:netice/main.dart';
import 'package:netice/ui/present/presentation_screens.dart';
import 'package:netice/ui/present/slide_view.dart';
import 'package:netice/ui/race_screen.dart';
import 'package:netice/ui/theme.dart';

import 'screenshots_test.dart' show loadFonts, shot;
import 'sunum_onizleme_test.dart' show loadAllFonts;

const _pdf = '''Biyoloji 9 – Hücre Ünitesi
Sayfa 1
HÜCRE ZARI
Hücre zarı hücreyi dış ortamdan ayıran, seçici geçirgen bir yapıdır. Zar fosfolipit
çift tabakası ve proteinlerden oluşur.
• Madde alışverişini düzenler
• Hücreler arası iletişimi sağlar
• Hücreye şekil verir
Osmoz: Suyun seçici geçirgen zardan az yoğun ortamdan çok yoğun ortama geçmesidir.
Biyoloji 9 – Hücre Ünitesi
Sayfa 2
MİTOKONDRİ
Mitokondri hücrenin enerji santralidir. Oksijenli solunum burada gerçekleşir ve ATP üretilir.
İnsan vücudunda yaklaşık 37 trilyon hücre vardır.
Bir kas hücresinde 2000 kadar mitokondri bulunabilir.
Dikkat: Mitokondri kendi DNA'sına sahiptir, bu yüzden kendini eşleyebilir.
Biyoloji 9 – Hücre Ünitesi
Sayfa 3
RİBOZOM
Ribozom zarsız bir organeldir ve protein sentezi yapar. Tüm canlı hücrelerde bulunur.
1. mRNA ribozoma bağlanır
2. tRNA amino asitleri taşır
3. Peptit bağları kurulur
4. Protein zinciri oluşur
''';

const _word = '''# Kuvvet ve Hareket
## Kuvvet
Kuvvet, cisimlerin şeklini, hareket yönünü veya süratini değiştiren etkidir. Birimi Newton'dur (N).
Kuvvet dinamometre ile ölçülür.
## Newton'un Hareket Yasaları
1. Eylemsizlik: Bir cisme net kuvvet etki etmezse cisim durumunu korur.
2. Temel yasa: Net kuvvet, kütle ile ivmenin çarpımına eşittir.
3. Etki-tepki: Her etkiye eşit ve zıt yönde bir tepki vardır.
## Sürtünme
Sürtünme kuvveti harekete zıt yöndedir. Önemli: Sürtünme her zaman zararlı değildir; yürümemizi sağlar.
''';

const _yazili = "Osmanlı Devleti 1299 yılında Söğüt ve Domaniç çevresinde kuruldu. Kurucusu Osman Bey'dir. "
    'Orhan Bey döneminde ilk düzenli ordu (Yaya ve Müsellem) kuruldu ve ilk Osmanlı parası basıldı. '
    "1326'da Bursa fethedildi ve başkent yapıldı. I. Murat döneminde Edirne alındı, 1363'te başkent oldu. "
    'Kapıkulu ocağı ve devşirme sistemi bu dönemde kuruldu. '
    "Yıldırım Bayezid 1402 Ankara Savaşı'nda Timur'a yenildi ve Fetret Devri başladı. "
    "Unutma: Fetret Devri 11 yıl sürmüştür ve Osmanlı'nın ilk taht kavgasıdır.";

Future<void> _grid(WidgetTester tester, Deck d, String name) async {
  // ignore: avoid_print
  print('ızgara $name');
  final vis = d.visible;
  final rows = (vis.length / 4).ceil();
  final size = Size(2048, 24 + rows * (1952 / 4 * 9 / 16 + 20) + 4);
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  tester.view.padding = FakeViewPadding.zero;
  await tester.pumpWidget(const SizedBox());
  await tester.pumpWidget(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: RepaintBoundary(
      key: const ValueKey('g'),
      child: ColoredBox(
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
              for (final (i, s) in vis.indexed)
                SlideView(deck: d, slide: s, number: i + 1, total: vis.length, theme: SlideView.themeOf(d), image: (_) => null, reveal: s.kind == SlideKind.question),
            ],
          ),
        ),
      ),
    ),
  ));
  await tester.pumpAndSettle();
  await tester.runAsync(() async {
    final b = tester.renderObject<RenderRepaintBoundary>(find.byKey(const ValueKey('g')));
    final img = await b.toImage(pixelRatio: 1);
    final data = await img.toByteData(format: ui.ImageByteFormat.png);
    File('build/screenshots/denetim/$name.png').writeAsBytesSync(data!.buffer.asUint8List());
  });
}

void main() {
  testWidgets('nottan sunum ve sunumdan yarışma', timeout: const Timeout(Duration(minutes: 20)), (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(loadFonts);
    await tester.runAsync(loadAllFonts);
    // ignore: avoid_print
    print('yazı tipleri yüklendi');
    L10n.use('tr');
    Directory('build/screenshots/denetim').createSync(recursive: true);
    final dir = Directory.systemTemp.createTempSync('denetim');
    final store = AppStore();
    await tester.runAsync(() => store.load(dir: dir));
    // ignore: avoid_print
    print('adım: ${'await tester.runAsync(() => st'}');
    store.onboardingDone = true;
    store.ratePrompted = true;
    final b = BankStore.instance;
    await tester.runAsync(() => b.load(dir: dir));
    // ignore: avoid_print
    print('adım: ${'await tester.runAsync(() => b.'}');
    // Sayaç gerçek zamanlı bölgede kurulur; yoksa kaydı sahte saatte bekler.
    await tester.runAsync(() async {
      // ignore: invalid_use_of_visible_for_testing_member
      AiUsage.instance = AiUsage.forTest();
      await AiUsage.instance.load(dir: dir);
    });
    // ignore: avoid_print
    print('adım: ${'await tester.runAsync(() => Ai'}');
    AiUsage.instance.consent = true;
    final now = DateTime(2026, 12, 5);
    BankNote note(String id, String title, String body, {String subject = '', List<String> images = const []}) =>
        BankNote(id: id, title: title, subject: subject, grade: '9. sınıf', body: body, imageIds: images, created: now, updated: now);
    final pdf = note('pdf', 'Hücre ve Organeller (PDF)', _pdf, subject: 'Biyoloji');
    final word = note('word', 'Kuvvet ve Hareket (Word)', _word, subject: 'Fizik');
    final yazili = note('yazili', 'Osmanlı Kuruluş Dönemi (yazılı not)', _yazili, subject: 'Tarih');
    final photo = note('foto', 'Tahta fotoğrafı', '', images: ['yok']);
    b.addNotes([pdf, word, yazili, photo]);
    // ignore: avoid_print
    print('adım: ${'b.addNotes([pdf, word, yazili,'}');
    // Bu nottan daha önce bankaya eklenmiş sorular internetsiz sunumda kontrol sorusu olur.
    b.addQuestions([
      for (final (i, (q, ch, c)) in [
        ('Hücrenin enerji santrali hangisidir?', ['Ribozom', 'Mitokondri', 'Golgi', 'Lizozom'], 1),
        ('Hangisi zarsız bir organeldir?', ['Ribozom', 'Mitokondri', 'Kloroplast', 'Çekirdek'], 0),
      ].indexed)
        BankQuestion(id: 'pq$i', subject: 'Biyoloji', text: q, choices: ch, choiceCount: 4, correct: {c}, noteId: 'pdf', created: now, updated: now),
    ]);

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

    // 1) Her not türünden internetsiz sunum: slaytların tamamı.
    for (final (n, theme) in [(pdf, 'ferah'), (word, 'okyanus'), (yazili, 'akademik')]) {
      final content = slidesFromText(n.body, o: const DeckOptions(count: 12));
      final d = newDeck(name: n.displayTitle, subtitle: n.subject, noteId: n.id, content: content, themeId: theme);
      await _grid(tester, d, 'slaytlar_${n.id}');
    }

    Future<void> offline() async {
      await tester.tap(find.text('Başlıklardan (internetsiz)').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Sunumu hazırla'));
      await tester.pumpAndSettle();
    }

    // 2) Gerçek akış: hazırlama ekranı → internetsiz hazırla → düzenleyici.
    for (final dark in [false, true]) {
      final g = dark ? '_gece' : '';
      await shot(tester, app(DeckSetupScreen(note: pdf), dark: dark), phone, 'denetim/1_telefon_hazirla$g');
      await shot(tester, app(DeckSetupScreen(note: pdf), dark: dark), desk, 'denetim/2_masaustu_hazirla$g');
      await shot(tester, app(DeckSetupScreen(note: pdf), dark: dark), phone, 'denetim/3_telefon_hazirlandi$g', then: offline);
      await shot(tester, app(DeckSetupScreen(note: word), dark: dark), desk, 'denetim/4_masaustu_hazirlandi$g', then: offline);
    }
    final made = b.decks.firstWhere((d) => d.noteId == 'pdf');
    expect(made.slides.where((s) => s.kind == SlideKind.question), hasLength(2), reason: 'bankadaki 2 soru kontrol sorusu olmalı');

    // 3) Fotoğraf notu internetsiz yolda: yazı yok, açık uyarı.
    await shot(tester, app(DeckSetupScreen(note: photo)), phone, 'denetim/5_telefon_foto_internetsiz', then: offline);

    // 3b) Yapay zekâ hizmeti yanıt vermezse (testte her istek HTTP 400 alır): sunum yine hazırlanır, uyarı çıkar.
    await shot(tester, app(DeckSetupScreen(note: yazili)), phone, 'denetim/5b_telefon_yz_yanit_yok', then: () async {
      await tester.tap(find.text('Sunumu hazırla'));
      for (var i = 0; i < 20 && !b.decks.any((d) => d.noteId == 'yazili'); i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 300)));
        await tester.pump(const Duration(milliseconds: 100));
      }
      await tester.pump(const Duration(milliseconds: 600));
    });
    expect(b.decks.any((d) => d.noteId == 'yazili'), isTrue, reason: 'hizmet yanıt vermezse de sunum hazırlanmalı');
    b.removeDecks([for (final d in b.decks) if (d.noteId == 'yazili') d.id]);

    // 4) Yapay zekâ hakkı bitmişse: uyarı + "Başlıklardan (internetsiz)" düğmesi.
    // Bu platformda Pro ücretsiz sayılabilir: deneme ve aylık hakkın ikisi de bitirilir.
    AiUsage.instance
      ..trialUsed = AiUsage.trialLimit
      ..month = AiUsage.monthOf(DateTime.now())
      ..monthUsed = AiUsage.aiMonthlyLimit;
    await shot(tester, app(DeckSetupScreen(note: yazili)), phone, 'denetim/6_telefon_hak_bitti', then: () async {
      await tester.tap(find.text('Sunumu hazırla'));
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(find.text('Başlıklardan (internetsiz)').last, 200, scrollable: find.byType(Scrollable).first);
    });
    expect(find.text('Başlıklardan (internetsiz)'), findsNWidgets(2));
    await tester.tap(find.text('Başlıklardan (internetsiz)').last);
    await tester.pumpAndSettle();
    expect(b.decks.any((d) => d.noteId == 'yazili'), isTrue, reason: 'hak bitince de internetsiz sunum hazırlanmalı');
    AiUsage.instance
      ..trialUsed = 0
      ..monthUsed = 0;

    // 5) Sunum: gece, masaüstü ve telefon.
    await shot(tester, app(DeckPresentScreen(deck: made, start: 3), dark: true), desk, 'denetim/7_masaustu_sunum_gece');
    final q = made.visible.indexWhere((s) => s.kind == SlideKind.question);
    await shot(tester, app(DeckPresentScreen(deck: made, start: q)), phone, 'denetim/8_telefon_kontrol_sorusu');

    // 6) Sunumdan yarışma: iki kez başlatılınca bankada soru çoğalmaz.
    final before = b.questions.length;
    for (final dark in [false, true]) {
      final g = dark ? '_gece' : '';
      await shot(tester, app(DeckEditorScreen(deckId: made.id), dark: dark), phone, 'denetim/9_telefon_sunumdan_yarisma$g', then: () async {
        await tester.tap(find.byTooltip('Diğer'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Kontrol sorularıyla yarışma başlat'));
      });
    }
    expect(b.questions.length, before, reason: 'sunumdaki sorular zaten bankada; yeniden eklenmemeli');
    await shot(tester, app(RaceScreen(questionIds: const ['pq0', 'pq1'], title: made.name), dark: true), desk, 'denetim/10_masaustu_yarisma_kurulum_gece');

    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 4));
    debugDisableShadows = true;
  });
}
