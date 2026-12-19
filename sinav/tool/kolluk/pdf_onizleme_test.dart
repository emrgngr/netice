// Netice Kolluk ve Netice Sınav PDF örnekleri → build/pdf_kolluk/*.pdf
// flutter test tool/kolluk/pdf_onizleme_test.dart --dart-define=NETICE_APP=kolluk
// (NETICE_APP olmadan Netice Sınav markasıyla üretilir.)
// Sayfa görüntüleri: pdftoppm -r 50 -png build/pdf_kolluk/tutanak.pdf build/pdf_kolluk/tutanak
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:netice_sinav/core/content.dart';
import 'package:netice_sinav/core/kolluk_basucu.dart';
import 'package:netice_sinav/core/kolluk_kutuphane.dart';
import 'package:netice_sinav/core/kolluk_rehber.dart';
import 'package:netice_sinav/core/kolluk_senaryo.dart';
import 'package:netice_sinav/core/kolluk_tutanak.dart';
import 'package:netice_sinav/core/kolluk_vaka.dart';
import 'package:netice_sinav/core/lesson.dart';
import 'package:netice_sinav/core/models.dart';
import 'package:netice_sinav/core/pdf_export.dart';
import 'package:netice_sinav/core/pdf_pages.dart';
import 'package:netice_sinav/ui/kolluk_araclar.dart';
import 'package:netice_sinav/ui/kolluk_basucu_screen.dart';
import 'package:netice_sinav/ui/kolluk_kutuphane_screen.dart';
import 'package:netice_sinav/ui/kolluk_rehber_screen.dart';
import 'package:netice_sinav/ui/kolluk_senaryo_screen.dart';
import 'package:netice_sinav/ui/kolluk_vaka_screen.dart';

Future<void> _yaz(String ad, PdfRequest req, [PdfOptions? opt]) async {
  final b = await buildStudyPdf(req, opt ?? PdfOptions(questions: false, haps: false, answerKey: false, explanations: false));
  final f = File('build/pdf_kolluk/$ad.pdf');
  f.parent.createSync(recursive: true);
  f.writeAsBytesSync(b);
  // ignore: avoid_print
  print('$ad: ${(b.length / 1024).round()} KB, ${pdfPageCount(b)} sayfa');
  expect(pdfPageCount(b), greaterThan(0));
}

PdfRequest _belge(String ad, String baslik, List<LessonBlock> b, {String alt = ''}) =>
    PdfRequest(title: baslik, subtitle: alt, fileName: pdfFileName(baslik), blocks: b);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('tutanak', () async {
    final t = kollukTutanaklari().firstWhere((t) => t.id == 'yakalama');
    final v = {for (final a in t.alanlar) a: ''};
    v[t.alanlar.first] = '19 Aralık 2026 10:30';
    await _yaz('tutanak', _belge('tutanak', KollukTutanakSablon.buyuk(t.ad), t.pdfBloklari(v, birim: 'Çankaya İlçe Emniyet Müdürlüğü'), alt: t.kategori));
  });

  test('kontrol listesi', () async {
    final k = kollukKontrolleri().first;
    await _yaz('kontrol', _belge('kontrol', k.ad, kontrolPdf(k), alt: k.ozet));
  });

  test('vaka', () async {
    final v = kollukVakalari.first;
    await _yaz('vaka', _belge('vaka', v.ad, vakaPdf(v, ortak: true), alt: v.kategori));
  });

  test('saha kartı', () async {
    final k = sahaKartlari.first;
    await _yaz('saha', _belge('saha', k.id, sahaKartiPdf(k)));
  });

  test('teşkilat', () async {
    final t = kollukTeskilatlari.first;
    await _yaz('teskilat', _belge('teskilat', t.ad, teskilatPdf(t, kollukHatalari.take(6).toList(), yanlisBilinenler.take(6).toList()), alt: t.bagli));
  });

  test('senaryo', () async {
    final qs = [for (final s in kollukSenaryolari.take(3)) ...senaryoSorulari(s, olayIle: true)];
    await _yaz('senaryo', PdfRequest(title: 'Saha senaryoları', fileName: 'senaryo', questions: qs), PdfOptions());
  });

  test('ders (birden çok konu)', () async {
    final s = kollukMevzuat.first;
    final konular = [for (final t in s.topics) (t, s.name)];
    await _yaz('ders', PdfRequest(title: s.name, fileName: 'ders', topics: await pdfTopics(konular)), PdfOptions(questionLimit: 5));
  });

  test('soru bankası bölümü', () async {
    final s = kollukMevzuat.first;
    final qs = <Question>[for (final t in s.topics) ...t.questions].take(60).toList();
    await _yaz('sorular', PdfRequest(title: s.name, fileName: 'sorular', questions: qs), PdfOptions());
  });

  test('resmî metin', () async {
    final k = KollukKutuphane.instance;
    await k.hazirla();
    final m = k.bul('km_pvsk') ?? k.mevzuat.first;
    await _yaz('mevzuat', _belge('mevzuat', m.ad, mevzuatPdf(m, k.maddelerOf(m)), alt: m.turAdi));
  });

  test('sınav konusu', () async {
    final t = Content.topic('islamiyet_oncesi') ?? Content.exams.expand((e) => Content.subjectsOf(e.id)).first.topics.first;
    await _yaz('konu', PdfRequest(title: t.title, fileName: 'konu', topics: await pdfTopics([(t, '')])), PdfOptions(questionLimit: 5));
  });
}
