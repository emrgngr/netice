import 'dart:io';

import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/kolluk_ses.dart';
import 'package:netice_sinav/core/kolluk_tutanak.dart';
import 'package:netice_sinav/core/kolluk_tutanak_ornek.dart';
import 'package:netice_sinav/l10n/l10n.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:xml/xml.dart';
import 'dart:convert' show jsonDecode, utf8;
import 'package:netice_sinav/ui/kolluk_araclar.dart';
import 'package:netice_sinav/ui/scope.dart';
import 'package:netice_sinav/ui/theme.dart';

import 'demo.dart';

void main() {
  // Alan adı aynı zamanda alanın anahtarıdır: çeviride iki alan aynı ada düşerse
  // birine yazılan diğerine de geçer. Görevli satırı da adın başından tanınır.
  test('tutanaklar her dilde: alan adları tekil, görevli alanları tanınır', () {
    addTearDown(() => L10n.debugSet('tr', const {}));
    for (final l in AppLanguage.all.where((l) => l.code != 'tr')) {
      final m = (jsonDecode(File('assets/l10n/${l.code}.json').readAsStringSync()) as Map).cast<String, String>();
      L10n.debugSet(l.code, m);
      for (final t in kollukTutanaklari()) {
        final gorulen = <String>{};
        final cift = [for (final a in t.alanlar) if (!gorulen.add(a)) a];
        expect(cift, isEmpty, reason: '${l.code} ${t.id}: aynı alan iki kez');
      }
      for (final (bas, tam) in [
        ('Görevli (', 'Görevli (ad soyad, sicil, birim)'),
        ('Tutanağı düzenleyen', 'Tutanağı düzenleyen (adı soyadı, sicil, rütbe)'),
        ('Düzenleyen görevli', 'Düzenleyen görevli/görevliler (adı soyadı, sicil no)'),
      ]) {
        expect(m, contains(tam));
        expect(tr(tam), startsWith(tr(bas)), reason: '${l.code}: $tam');
      }
    }
  });

  test('tutanak şablonları: tekil kimlik, geçerli kategori ve alanlar', () {
    final l = kollukTutanaklari();
    expect(l.length, greaterThanOrEqualTo(50));
    expect(l.map((t) => t.id).toSet().length, l.length);
    final kat = kollukTutanakKategorileri();
    for (final t in l) {
      expect(kat, contains(t.kategori), reason: t.id);
      expect(RegExp(r'^[a-z_]+$').hasMatch(t.id), isTrue, reason: t.id);
      expect(t.alanlar.toSet().length, t.alanlar.length, reason: '${t.id}: aynı alan iki kez');
      expect(t.alanlar.toSet().containsAll(t.uzun), isTrue, reason: '${t.id}: uzun alan listede yok');
      expect(t.dayanak, isNotEmpty);
      expect(t.imza, isNotEmpty, reason: t.id);
      final m = t.metin({for (final a in t.alanlar) a: 'X'});
      expect(m, startsWith(KollukTutanakSablon.buyuk(t.ad)));
      expect(m, isNot(contains('……………\n\n')), reason: t.id);
    }
    for (final k in kat) {
      expect(l.where((t) => t.kategori == k), isNotEmpty, reason: k);
    }
    expect(KollukTutanakSablon.buyuk('ifade tutanağı'), 'İFADE TUTANAĞI');
    // İmza satırı alandaki adı alır.
    final yak = l.firstWhere((t) => t.id == 'yakalama');
    final m = yak.metin({yak.alanlar[2]: 'Ali Kaya 123', yak.alanlar[3]: 'Veli Can'});
    expect(m, contains(': Ali Kaya 123    '));
    expect(m, contains(': Veli Can    '));
  });

  test('resmî formlar: ilk kategori, yönetmelik metni, yer tutucular', () {
    final l = kollukTutanaklari();
    final kat = kollukTutanakKategorileri();
    final resmi = l.where((t) => t.kategori == kat.first).toList();
    expect(resmi.map((t) => t.id), containsAll(['resmi_ek_a', 'resmi_ek_c', 'resmi_ek_d', 'resmi_trafik_savci_sevk', 'resmi_trafik_men', 'resmi_trafik_belge_geri']));
    for (final t in resmi) {
      expect(t.resmi, isTrue, reason: t.id);
      expect(t.kaynak, isNotNull, reason: t.id);
      // Bölümlerdeki her alan tutanakta var.
      for (final (_, al) in t.bolumler) {
        expect(t.alanlar.toSet().containsAll(al), isTrue, reason: '${t.id}: bölümde olmayan alan');
      }
      // Yer tutucular gerçek alan adı.
      for (final p in [...t.govde, t.kapanisMetni]) {
        for (final m in RegExp(r'«([^»]+)»').allMatches(p)) {
          expect(t.alanlar, contains(m[1]), reason: '${t.id}: ${m[1]}');
        }
      }
    }
    final a = resmi.firstWhere((t) => t.id == 'resmi_ek_a');
    final m = a.metin({'Olay': 'Kızılay hırsızlık', 'Yakalamaya neden olan suç': 'hırsızlık'});
    expect(m, contains('Kızılay hırsızlık olayı ile ilgili olarak hırsızlık suçu şüphesi'));
    expect(m, contains('II- İsnat edilen suç hakkında açıklamada bulunmama, yani susma hakkına sahipsiniz.'));
    expect(m, contains('ŞAHSIN KİMLİK BİLGİLERİ'));
    final b = a.belge({'Soyadı': 'KAYA'}, kimlik: {'kurum': 'Ankara İl Emniyet Müdürlüğü', 'birim': 'Merkez Karakolu'});
    expect(b.ust, ['T.C.', 'İÇİŞLERİ BAKANLIĞI']);
    expect(b.ek, 'EK-A');
    expect(b.baslik, 'YAKALAMA VE GÖZALTINA ALMA TUTANAĞI');
    expect(b.not, 'Düzenleyen birim: Merkez Karakolu');
    expect(b.bolumler.first.satirlar.first.deger, 'KAYA');
    // Resmî olmayan tutanak: başlıkta görevlinin kurumu ve birimi.
    final ust = l.firstWhere((t) => t.id == 'ust').belge({}, kimlik: {'kurum': 'Ankara İl Emniyet Müdürlüğü', 'birim': 'Merkez Karakolu'});
    expect(ust.ust, ['T.C.', 'ANKARA İL EMNİYET MÜDÜRLÜĞÜ', 'MERKEZ KARAKOLU']);
    expect(ust.dosyaAdi, 'Ust_ve_esya_aramasi_tutanagi');
  });

  test('Word (.docx) ve PDF: geçerli dosya, içerik yerinde', () async {
    final t = kollukTutanaklari().firstWhere((t) => t.id == 'resmi_ek_d');
    final b = t.belge({'Adı ve soyadı': 'Ali <Veli> & Can', 'Soruldu / cevaben (ifade)': 'Birinci satır\nİkinci satır'});
    final arc = ZipDecoder().decodeBytes(b.docx());
    final names = arc.files.map((f) => f.name).toSet();
    expect(names, containsAll(['[Content_Types].xml', '_rels/.rels', 'word/document.xml', 'word/styles.xml', 'word/footer1.xml', 'word/_rels/document.xml.rels']));
    for (final f in arc.files.where((f) => f.name.endsWith('.xml') || f.name.endsWith('.rels'))) {
      XmlDocument.parse(String.fromCharCodes(f.content)); // bozuk XML'de hata atar
    }
    final doc = XmlDocument.parse(utf8.decode(arc.findFile('word/document.xml')!.content));
    final metin = doc.findAllElements('w:t').map((e) => e.innerText).join('|');
    expect(metin, contains('İFADE TUTANAĞI'));
    expect(metin, contains('Ali <Veli> & Can'));
    expect(metin, contains('Birinci satır|İkinci satır'));
    expect(metin, contains('İfade veren'));
    final font = pw.Font.ttf(File('assets/fonts/extra/PTSerif-Regular.ttf').readAsBytesSync().buffer.asByteData());
    final bold = pw.Font.ttf(File('assets/fonts/extra/PTSerif-Bold.ttf').readAsBytesSync().buffer.asByteData());
    final pdf = await b.pdfFontlarla(font, bold);
    expect(String.fromCharCodes(pdf.sublist(0, 5)), '%PDF-');
    // Uzun tutanak birden çok sayfaya taşar, hata vermez.
    final uzun = t.belge({'Soruldu / cevaben (ifade)': List.filled(400, 'Uzun ifade cümlesi.').join(' ')});
    expect((await uzun.pdfFontlarla(font, bold)).length, greaterThan(1000));
  });

  test('sesle tutanak: söylenen noktalama, numara gizleme', () {
    expect(sesNoktalama('saat on dörtte virgül Kızılay meydanında nokta yeni satır şahıs durduruldu'), 'saat on dörtte, Kızılay meydanında.\nşahıs durduruldu');
    expect(sesNoktalama('adres iki nokta Atatürk caddesi'), 'adres: Atatürk caddesi');
    expect(sesNoktalama('arama noktası'), 'arama noktası');
    final h = <String, String>{};
    final g = tutanakGizle('TC 12345678901 tel 0532 123 45 67, yine 12345678901', h);
    expect(g, 'TC [TC1] tel [TEL1], yine [TC1]');
    expect(tutanakGizle('ikinci 23456789012', h), 'ikinci [TC2]');
    expect(tutanakGeriKoy('[TC1] ve [TEL1]', h), '12345678901 ve 0532 123 45 67');
  });

  testWidgets('tutanak ekranı: arama, kategori ve taslak dar ekranda taşmadan', (tester) async {
    tester.view.physicalSize = const Size(360 * 3, 740 * 3);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final p = demoProgress()..setKollukKimlik({'ad': 'Ali Kaya', 'rutbe': 'Komiser Yardımcısı', 'sicil': '123', 'birim': 'Merkez Karakolu'});
    await tester.pumpWidget(ProgressScope(
      progress: p,
      child: MaterialApp(theme: buildTheme(SinavColors.night), home: const KollukTutanakScreen()),
    ));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await tester.enterText(find.byKey(const ValueKey('tutanak-ara')), 'alkol');
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('tutanak-alkol')), findsOneWidget);
    expect(find.byKey(const ValueKey('tutanak-yakalama')), findsNothing);
    await tester.ensureVisible(find.byKey(const ValueKey('tutanak-alkol')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('tutanak-alkol')));
    await tester.pumpAndSettle();
    // Görevli bilgisi ve tarih kendiliğinden dolar.
    expect(find.text('Komiser Yardımcısı Ali Kaya (sicil 123)'), findsOneWidget);
    expect(find.textContaining(RegExp(r'^\d\d\.\d\d\.\d{4} \d\d:\d\d$')), findsOneWidget);
    await tester.enterText(find.byType(TextField).first, '16.12.2026 14:30');
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.textContaining('ALKOL ÖLÇÜM TUTANAĞI'), 300, scrollable: find.byType(Scrollable).first);
    expect(find.textContaining('ALKOL ÖLÇÜM TUTANAĞI'), findsOneWidget);
    expect(find.textContaining('16.12.2026 14:30'), findsWidgets);
    expect(find.textContaining('Düzenleyen birim: Merkez Karakolu'), findsOneWidget);
    // Aynı olayın sonraki tutanağına yer bilgisi taşınır.
    await tester.scrollUntilVisible(find.byType(TextField).at(1), -300, scrollable: find.byType(Scrollable).first);
    await tester.enterText(find.byType(TextField).at(1), 'Atatürk Cad. No 5');
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const ValueKey('tutanak-ara')), 'alkol testini');
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const ValueKey('tutanak-alkol_ret')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('tutanak-alkol_ret')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('tutanak-tasinan')), findsOneWidget);
    expect(find.text('Atatürk Cad. No 5'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('resmî form ekranı: bölümler, çıktı penceresi, sesle doldur Pro', (tester) async {
    tester.view.physicalSize = const Size(400 * 3, 860 * 3);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final p = demoProgress()..setKollukKimlik({'ad': 'Ali Kaya', 'rutbe': 'Komiser Yardımcısı', 'sicil': '123', 'birim': 'Merkez Karakolu'});
    await tester.pumpWidget(ProgressScope(
      progress: p,
      child: MaterialApp(theme: buildTheme(SinavColors.day), home: const KollukTutanakScreen()),
    ));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const ValueKey('tutanak-ara')), 'EK-A');
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const ValueKey('tutanak-resmi_ek_a')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('tutanak-resmi_ek_a')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('tutanak-resmi')), findsOneWidget);
    expect(find.text('Şahsın kimlik bilgileri'), findsOneWidget);
    // Görevli satırı kendiliğinden.
    expect(find.text('Komiser Yardımcısı Ali Kaya (sicil 123)'), findsWidgets);
    // Alanlarda mikrofon.
    expect(find.byIcon(Icons.mic_none_rounded), findsWidgets);
    // Sesle doldur Pro'ya özel.
    await tester.tap(find.byKey(const ValueKey('sesle-doldur')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('sesle-pro')), findsOneWidget);
    await tester.tap(find.text('Kapat'));
    await tester.pumpAndSettle();
    // Çıktı penceresi: Word ve PDF için Paylaş ve Kaydet.
    await tester.tap(find.byKey(const ValueKey('tutanak-cikti')));
    await tester.pumpAndSettle();
    for (final k in ['cikti-word-paylas', 'cikti-word-kaydet', 'cikti-pdf-paylas', 'cikti-pdf-yazdir', 'cikti-pdf-kaydet', 'cikti-metin-kopyala']) {
      expect(find.byKey(ValueKey(k)), findsOneWidget, reason: k);
    }
    expect(tester.takeException(), isNull);
  });

  test('her tutanağın 3 kurgusal örneği: alanlar eksiksiz ve sırası şablonla aynı', () {
    final ornek = kollukTutanakOrnekleriCoz(File('assets/kolluk_tutanak/ornekler.json').readAsStringSync());
    final hepsi = kollukTutanaklari();
    expect(ornek.keys.toSet(), hepsi.map((t) => t.id).toSet());
    for (final t in hepsi) {
      final l = ornek[t.id]!;
      expect(l.length, 3, reason: t.id);
      expect(l.map((o) => o.baslik).toSet().length, 3, reason: '${t.id}: başlıklar farklı olmalı');
      for (final o in l) {
        expect(o.degerler.keys.toList(), t.alanlar, reason: '${t.id} / ${o.baslik}');
        expect(o.degerler.values.every((v) => v.trim().isNotEmpty), isTrue, reason: '${t.id} / ${o.baslik}');
        expect(o.not.length, greaterThan(40), reason: '${t.id} / ${o.baslik}: ders notu');
        expect(o.kurum.isNotEmpty && o.birim.isNotEmpty, isTrue);
        final v = o.sablonaGore(t);
        final m = t.metin(v, birim: o.birim);
        expect(m.contains('«'), isFalse, reason: '${t.id}: doldurulmamış yer tutucu');
        expect(o.belge(t).dipnot.last, startsWith('ÖRNEKTİR'));
        expect(o.belge(t).docx(), isNotEmpty);
      }
    }
  });

  testWidgets('örnek tutanak: kart, ders notu ve forma aktarma', (tester) async {
    tester.view.physicalSize = const Size(400 * 3, 860 * 3);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final yuk = await tester.runAsync(kollukTutanakOrnekleri);
    expect(yuk!["ust"], hasLength(3));
    final p = demoProgress();
    await tester.pumpWidget(ProgressScope(
      progress: p,
      child: MaterialApp(theme: buildTheme(SinavColors.night), home: const KollukTutanakScreen()),
    ));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const ValueKey('tutanak-ara')), 'üst ve eşya');
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const ValueKey('tutanak-ust')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('tutanak-ust')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('tutanak-ornekler')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('tutanak-ornek-1')));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.byKey(const ValueKey('ornek-ders-notu')), findsOneWidget);
    expect(find.textContaining('ÜST VE EŞYA ARAMASI TUTANAĞI'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('ornek-sec-2')));
    await tester.pumpAndSettle();
    expect(find.textContaining('Gülizar ÖZ'), findsWidgets);
    await tester.tap(find.byKey(const ValueKey('ornek-aktar')));
    await tester.pumpAndSettle();
    expect(find.text('Gülizar ÖZ, T.C. 23523523523'), findsOneWidget);
  });
}

