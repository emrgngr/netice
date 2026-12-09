// Notu "Tek dosya / Bölüm bölüm" okuma, belge ekleme seçimi, bölümden sunum,
// bölüm seçici ve görsel slaytlar (zaman çizelgesi, grafik, kavram haritası,
// döngü) önizlemesi:
//   flutter test tool/not_gorunum_onizleme_test.dart
// build/screenshots/not-gorunum/ klasörüne yazar (telefon + masaüstü, gündüz + gece).
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/bank/bank_models.dart';
import 'package:netice/bank/bank_store.dart';
import 'package:netice/bank/note_split.dart';
import 'package:netice/bank/presentation.dart';
import 'package:netice/core/store.dart';
import 'package:netice/l10n/l10n.dart';
import 'package:netice/main.dart';
import 'package:netice/ui/bank/note_import.dart';
import 'package:netice/ui/bank/note_screens.dart';
import 'package:netice/ui/bank/section_select.dart';
import 'package:netice/ui/present/presentation_screens.dart';
import 'package:netice/ui/present/slide_theme.dart';
import 'package:netice/ui/present/slide_view.dart';
import 'package:netice/ui/theme.dart';

import 'screenshots_test.dart' show loadFonts, shot;
import 'sunum_onizleme_test.dart' show loadAllFonts;

const _madde = 'Bu Kanunun uygulanmasında kamu düzeninin korunması, kişi hak ve özgürlüklerinin güvence altına alınması '
    've suç işlenmesinin önlenmesi esastır. İlgili kurumlar bu amaçla gerekli tedbirleri alır ve koordinasyonu sağlar.';

String _kanun() {
  final b = StringBuffer('ÖRNEK USUL KANUNU\nKanun Numarası: 5999\n\n');
  const kisim = ['BİRİNCİ KISIM', 'İKİNCİ KISIM', 'ÜÇÜNCÜ KISIM', 'DÖRDÜNCÜ KISIM', 'BEŞİNCİ KISIM', 'ALTINCI KISIM'];
  const ad = ['GENEL HÜKÜMLER', 'GÖREV VE YETKİ', 'SORUŞTURMA EVRESİ', 'KOVUŞTURMA EVRESİ', 'KANUN YOLLARI', 'SON HÜKÜMLER'];
  var m = 1;
  for (var i = 0; i < kisim.length; i++) {
    b.writeln('${kisim[i]}\n${ad[i]}\n');
    for (var k = 0; k < 6; k++) {
      b.writeln('MADDE ${m++} – (1) $_madde\n(2) $_madde\n');
    }
  }
  return b.toString();
}

Future<void> _slides(WidgetTester tester, List<DeckSlide> slides, String theme, DeckRatio ratio, String name) async {
  final deck = Deck(
    id: 'v',
    name: 'Örnek Usul Kanunu',
    themeId: theme,
    ratio: ratio,
    created: DateTime(2026, 12, 9),
    updated: DateTime(2026, 12, 9),
    slides: slides,
  );
  final th = SlideView.themeOf(deck);
  final portrait = ratio == DeckRatio.portrait;
  final size = portrait ? const Size(2200, 1000) : const Size(2000, 1180);
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  await tester.pumpWidget(const SizedBox());
  await tester.pumpWidget(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: RepaintBoundary(
      key: const ValueKey('s'),
      child: ColoredBox(
        color: const Color(0xFFE5E7EB),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: GridView.count(
            crossAxisCount: portrait ? 4 : 2,
            mainAxisSpacing: 20,
            crossAxisSpacing: 20,
            childAspectRatio: ratio.value,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              for (final (i, s) in slides.indexed) SlideView(deck: deck, slide: s, number: i + 1, total: slides.length, theme: th, image: (_) => null),
            ],
          ),
        ),
      ),
    ),
  ));
  await tester.pumpAndSettle();
  await tester.runAsync(() async {
    final b = tester.renderObject<RenderRepaintBoundary>(find.byKey(const ValueKey('s')));
    final img = await b.toImage(pixelRatio: 1);
    final data = await img.toByteData(format: ui.ImageByteFormat.png);
    File('build/screenshots/not-gorunum/$name.png').writeAsBytesSync(data!.buffer.asUint8List());
  });
}

void main() {
  testWidgets('not görünümü, bölüm seçici, görsel slaytlar', timeout: const Timeout(Duration(minutes: 20)), (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(loadFonts);
    await tester.runAsync(loadAllFonts);
    L10n.use('tr');
    Directory('build/screenshots/not-gorunum').createSync(recursive: true);

    // Görsel slaytlar.
    const visual = [
      DeckSlide(kind: SlideKind.timeline, title: 'Kronolojik gelişim', stats: [
        SlideStat('1926', 'Ceza Kanunu kabul edildi'),
        SlideStat('1929', 'Usul kanunu yürürlüğe girdi'),
        SlideStat('2004', 'Yeni Türk Ceza Kanunu kabul edildi'),
        SlideStat('2005', 'Ceza Muhakemesi Kanunu yürürlüğe girdi'),
        SlideStat('2014', 'Uzlaştırma hükümleri genişletildi'),
        SlideStat('2024', 'Yargı paketi ile değişiklikler'),
      ]),
      DeckSlide(kind: SlideKind.chart, title: 'Sayısal karşılaştırma', text: 'Dosyaların sonuçlanma oranı (%)', stats: [
        SlideStat('%62', 'Uzlaşma ile sonuçlanan'),
        SlideStat('%21', 'Kovuşturmaya yer olmadığı'),
        SlideStat('%11', 'Kamu davası açılan'),
        SlideStat('%6', 'Diğer'),
      ]),
      DeckSlide(kind: SlideKind.conceptMap, title: 'Temel kavramlar ve ilişkileri', term: 'Ceza muhakemesi', points: [
        'Soruşturma: kovuşturmaya yer olup olmadığına karar verilene kadar',
        'Kovuşturma: iddianamenin kabulüyle başlar',
        'Şüpheli: soruşturma evresindeki kişi',
        'Sanık: kovuşturma başlamasından itibaren',
        'Müdafi: savunmayı yapan avukat',
      ]),
      DeckSlide(kind: SlideKind.cycle, title: 'Mevzuat yapım süreci', points: ['Taslak hazırlığı', 'Görüş alma', 'Meclis görüşmesi', 'Yayım ve yürürlük', 'Uygulama ve değerlendirme']),
    ];
    for (final th in ['ferah', 'gece', 'akademik', 'kurumsal']) {
      await _slides(tester, visual, th, DeckRatio.wide, 'g_gorsel_$th');
    }
    await _slides(tester, visual, 'ferah', DeckRatio.portrait, 'g_gorsel_dikey');

    // İnternetsiz (başlıklardan) sunumun görsel slaytları da çizilsin.
    const nufus = 'NÜFUS\nKentsel nüfus oranı %75 düzeyindedir. Kırsal nüfus oranı %25 olarak ölçülmüştür. Genç nüfus oranı %30 civarındadır.\n'
        'Demografi: Nüfusun yapısını ve değişimini inceleyen bilim dalıdır.\n'
        'Göç: Bireylerin sürekli ya da geçici olarak yer değiştirmesidir.\n'
        'Doğurganlık: Bir kadının yaşamı boyunca doğurduğu ortalama çocuk sayısıdır.\n'
        'TARİH\n1927 yılında ilk nüfus sayımı yapıldı. 1950 yılında nüfus 20 milyonu geçti. 1985 yılında nüfus 50 milyona ulaştı. 2007 yılında adrese dayalı sistem kuruldu.\n'
        'Dikkat: Göç ile seyahat birbirine karıştırılmamalıdır.\n';
    final off = slidesFromText(nufus, o: const DeckOptions(count: 10));
    await _slides(tester, off.take(8).toList(), 'akademik', DeckRatio.wide, 'g_internetsiz_akademik');

    // Ekranlar.
    final store = AppStore();
    final dir = Directory.systemTemp.createTempSync('notgor');
    await tester.runAsync(() => store.load(dir: dir));
    store.onboardingDone = true;
    store.ratePrompted = true;
    final b = BankStore.instance;
    await tester.runAsync(() => b.load(dir: dir));
    final text = _kanun();
    final now = DateTime(2026, 12, 9);
    final whole = BankNote(
      id: 'w',
      title: 'Örnek Usul Kanunu',
      subject: 'Hukuk',
      body: text,
      source: 'Örnek Usul Kanunu.pdf',
      origin: NoteOrigin.pdf,
      created: now,
      updated: now,
    );
    final parts = splitNoteText(text, target: 1500, max: 2500);
    final split = [
      for (final (i, p) in parts.indexed)
        BankNote(
          id: 'p$i',
          title: 'Örnek Usul Kanunu 2 · ${p.title.isEmpty ? 'Bölüm ${i + 1}' : p.title}',
          subject: 'Hukuk',
          body: p.body,
          source: 'Örnek Usul Kanunu 2.pdf',
          origin: NoteOrigin.pdf,
          docId: 'doc2',
          created: now,
          updated: now,
        ),
    ];
    b.addNotes([whole, ...split]);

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
    Future<void> scroll(double dy) async {
      await tester.drag(find.byType(Scrollable).first, Offset(0, -dy));
      await tester.pumpAndSettle();
    }

    for (final dark in [false, true]) {
      final g = dark ? 'gece' : 'gunduz';
      b.setNoteWhole(false);
      await shot(tester, app(const NoteViewScreen(noteId: 'w'), dark: dark), phone, 'not-gorunum/a1_tel_bolum_bolum_$g', then: () => scroll(420));
      await shot(tester, app(const NoteViewScreen(noteId: 'w'), dark: dark), desk, 'not-gorunum/a2_pc_bolum_bolum_$g');
      b.setNoteWhole(true);
      await shot(tester, app(const NoteViewScreen(noteId: 'w'), dark: dark), phone, 'not-gorunum/a3_tel_tek_dosya_$g', then: () => scroll(420));
      await shot(tester, app(const NoteViewScreen(noteId: 'p1'), dark: dark), desk, 'not-gorunum/a4_pc_bolunmus_tek_dosya_$g');
      b.setNoteWhole(false);
      await shot(tester, app(const NoteViewScreen(noteId: 'p1'), dark: dark), phone, 'not-gorunum/a5_tel_bolunmus_bolum_$g');

      // Sunum: kapsam ve bölüm seçici.
      await shot(tester, app(DeckSetupScreen(note: whole), dark: dark), desk, 'not-gorunum/b1_pc_sunum_kapsam_$g', then: () async {
        await tester.tap(find.text('Seçtiğim bölümler'));
        await tester.pumpAndSettle();
        await tester.tap(find.byTooltip('Baştan buraya kadar seç').at(2));
        await tester.pumpAndSettle();
      });
      await shot(tester, app(DeckSetupScreen(note: split[2]), dark: dark), phone, 'not-gorunum/b2_tel_sunum_bolumler_$g', then: () => scroll(250));
      await shot(tester, app(DeckSetupScreen(note: whole), dark: dark), phone, 'not-gorunum/b3_tel_sunum_dil_$g', then: () => scroll(700));

      // Belge ekleme: tek not / bölüm bölüm.
      List<NoteDraft> drafts() => [
        for (final p in parts.take(8)) NoteDraft('Örnek Usul Kanunu.pdf', NoteOrigin.pdf, 'Örnek Usul Kanunu · ${p.title}', p.body, docId: 'd'),
      ];
      await shot(tester, app(DocImportScreen(drafts: drafts()), dark: dark), phone, 'not-gorunum/c1_tel_ekleme_$g');
      await shot(tester, app(DocImportScreen(drafts: drafts()), dark: dark), desk, 'not-gorunum/c2_pc_ekleme_tek_not_$g', then: () async {
        await tester.tap(find.text('Tek not (tamamı)'));
        await tester.pumpAndSettle();
      });

      // Ortak bölüm seçici penceresi.
      await shot(
        tester,
        app(Builder(builder: (context) => Scaffold(body: Center(child: FilledButton(onPressed: () => pickSections(context, titles: [for (final p in parts) p.title.isEmpty ? 'Bölüm' : p.title], initial: {1, 2, 3}), child: const Text('aç'))))), dark: dark),
        phone,
        'not-gorunum/d1_tel_bolum_secici_$g',
        then: () async {
          await tester.tap(find.text('aç'));
          await tester.pumpAndSettle();
        },
      );
    }
    expect(SlideTheme.all, isNotEmpty);
    debugDisableShadows = true;
  });
}
