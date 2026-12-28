/// Tutanakların matbu (resmî form) düzeninde belge modeli ve iki çıktısı:
///
/// * Word (.docx): kullanıcı Word, LibreOffice ya da telefondaki ofis
///   uygulamasında açıp üzerinde değişiklik yapabilir. Times New Roman 12,
///   A4, kenarlıklı alan tablosu, imza tablosu, sayfa numarası.
/// * PDF: aynı düzen, yazdırmaya hazır.
///
/// Düzen Resmî Yazışmalarda Uygulanacak Usul ve Esaslar Hakkında Yönetmelik'in
/// genel biçimine (T.C. ve kurum başlığı ortada, Times New Roman 12, A4) ve
/// mevzuat eklerindeki tutanak formlarına göre kurulmuştur.
library;

import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../l10n/l10n.dart';
import 'delil.dart';

/// Bir alan satırı: etiket ve değer.
class TSatir {
  final String etiket;
  final String deger;
  final bool uzun;
  const TSatir(this.etiket, this.deger, {this.uzun = false});

  /// Değerdeki numaralı delil dökümü (yoksa boş); çıktıda çizelge olur.
  DelilMetni get delil => DelilMetni.coz(deger);

  /// Alan tablosunda görünen metin: döküm varsa yerine çizelgeye gönderme.
  String get tabloMetni {
    final d = delil;
    if (d.kayitlar.isEmpty) return deger;
    return [if (d.on.isNotEmpty) d.on, tr('{0} kalem; ayrıntılı dökümü aşağıdaki çizelgededir.', [d.kayitlar.length]), if (d.son.isNotEmpty) d.son].join('\n');
  }
}

/// Bir bölüm (başlık boşsa başlıksız tablo).
class TBolum {
  final String baslik;
  final List<TSatir> satirlar;
  const TBolum(this.baslik, this.satirlar);
}

class TutanakBelge {
  /// Ortada üst başlık: T.C., bakanlık / kurum, birim.
  final List<String> ust;

  /// Sağ üstte ek numarası (EK-A…).
  final String? ek;
  final String baslik;
  final String? altBaslik;
  final String dayanak;
  final List<TBolum> bolumler;
  final List<String> govde;
  final String kapanis;

  /// İmza satırları: (görevi, ad soyad).
  final List<(String, String)> imza;
  final List<String> dipnot;
  final String? kaynak;

  /// Başlığın altında küçük not (ör. Düzenleyen birim).
  final String? not;

  const TutanakBelge({
    required this.ust,
    this.ek,
    required this.baslik,
    this.altBaslik,
    required this.dayanak,
    required this.bolumler,
    this.govde = const [],
    required this.kapanis,
    this.imza = const [],
    this.dipnot = const [],
    this.kaynak,
    this.not,
  });

  /// Boş alanın yerine yazılan doldurma çizgisi.
  static const bos = '……………………………………';

  /// Dosya adı: "Ust_ve_esya_aramasi_tutanagi".
  String get dosyaAdi {
    const harf = {'ç': 'c', 'ğ': 'g', 'ı': 'i', 'İ': 'I', 'ö': 'o', 'ş': 's', 'ü': 'u', 'Ç': 'C', 'Ğ': 'G', 'Ö': 'O', 'Ş': 'S', 'Ü': 'U', 'â': 'a', 'î': 'i', 'û': 'u', 'Â': 'A', 'Î': 'I', 'Û': 'U'};
    var s = baslik.split('').map((c) => harf[c] ?? c).join();
    s = s.replaceAll(RegExp(r'[^A-Za-z0-9]+'), '_').replaceAll(RegExp(r'^_+|_+$'), '');
    if (s.length > 60) s = s.substring(0, 60);
    return s.isEmpty ? 'Tutanak' : '${s[0]}${s.substring(1).toLowerCase()}';
  }

  // -------------------------------------------------------------------------
  // Word (.docx)
  // -------------------------------------------------------------------------

  /// Word belgesi (.docx, Office Open XML). Dış paket gerekmez.
  Uint8List docx() {
    final a = Archive();
    void add(String name, String text) {
      final b = utf8.encode(text);
      a.addFile(ArchiveFile(name, b.length, b));
    }

    add('[Content_Types].xml', _contentTypes);
    add('_rels/.rels', _rels);
    add('word/_rels/document.xml.rels', _docRels);
    add('word/styles.xml', _styles);
    add('word/settings.xml', _settings);
    add('word/footer1.xml', _footer);
    add('docProps/core.xml', _core(baslik));
    add('word/document.xml', _documentXml());
    return Uint8List.fromList(ZipEncoder().encode(a));
  }

  static String _x(String s) => s.replaceAll('&', '&amp;').replaceAll('<', '&lt;').replaceAll('>', '&gt;').replaceAll('"', '&quot;');

  /// Bir metin parçası; satır sonları `<w:br/>` olur.
  static String _run(String t, {bool b = false, bool i = false, int? sz, String? renk}) {
    final pr = [if (b) '<w:b/>', if (i) '<w:i/>', if (renk != null) '<w:color w:val="$renk"/>', if (sz != null) '<w:sz w:val="$sz"/><w:szCs w:val="$sz"/>'].join();
    final parts = t.split('\n');
    final buf = StringBuffer('<w:r>${pr.isEmpty ? '' : '<w:rPr>$pr</w:rPr>'}');
    for (var k = 0; k < parts.length; k++) {
      if (k > 0) buf.write('<w:br/>');
      buf.write('<w:t xml:space="preserve">${_x(parts[k])}</w:t>');
    }
    buf.write('</w:r>');
    return buf.toString();
  }

  static String _p(String runs, {String jc = 'left', int before = 0, int after = 80, int? ilk, bool keep = false}) =>
      '<w:p><w:pPr>${keep ? '<w:keepNext/>' : ''}<w:spacing w:before="$before" w:after="$after"/>${ilk == null ? '' : '<w:ind w:firstLine="$ilk"/>'}<w:jc w:val="$jc"/></w:pPr>$runs</w:p>';

  static String _hucre(String icerik, int w, {String? dolgu, int span = 1}) =>
      '<w:tc><w:tcPr><w:tcW w:w="$w" w:type="dxa"/>${span > 1 ? '<w:gridSpan w:val="$span"/>' : ''}${dolgu == null ? '' : '<w:shd w:val="clear" w:color="auto" w:fill="$dolgu"/>'}<w:vAlign w:val="center"/></w:tcPr>$icerik</w:tc>';

  static String _tablo(List<int> genislik, String satirlar, {bool kenar = true}) {
    final b = kenar ? 'single' : 'nil';
    return '<w:tbl><w:tblPr><w:tblW w:w="${genislik.fold<int>(0, (x, y) => x + y)}" w:type="dxa"/><w:tblLayout w:type="fixed"/>'
        '<w:tblBorders><w:top w:val="$b" w:sz="4" w:color="000000"/><w:left w:val="$b" w:sz="4" w:color="000000"/><w:bottom w:val="$b" w:sz="4" w:color="000000"/>'
        '<w:right w:val="$b" w:sz="4" w:color="000000"/><w:insideH w:val="$b" w:sz="4" w:color="000000"/><w:insideV w:val="$b" w:sz="4" w:color="000000"/></w:tblBorders>'
        '<w:tblCellMar><w:top w:w="40" w:type="dxa"/><w:left w:w="90" w:type="dxa"/><w:bottom w:w="40" w:type="dxa"/><w:right w:w="90" w:type="dxa"/></w:tblCellMar></w:tblPr>'
        '<w:tblGrid>${genislik.map((g) => '<w:gridCol w:w="$g"/>').join()}</w:tblGrid>$satirlar</w:tbl>';
  }

  /// A4, 2 cm kenar: yazı alanı 9638 twip.
  static const _genis = 9638;

  /// Çizelge sütun genişlikleri (twip); toplamı [_genis].
  static List<int> _sutunlar(DelilMetni d) {
    const no = 480;
    final c = d.cizelge;
    int enUzun(Iterable<int> x) => x.reduce((a, b) => a > b ? a : b);
    // Her sütun en uzun kelimesini bölmeden sığdırır (seri no, mühür no); kalan
    // yer hücrelerdeki yazının uzunluğuna göre paylaşılır.
    var enAz = [for (var k = 1; k < c.first.length; k++) enUzun([for (final r in c) for (final w in r[k].split(RegExp(r'[\s]+'))) w.length]).clamp(4, 17) * 98 + 190];
    final enAzTop = enAz.fold<int>(0, (a, b) => a + b);
    if (enAzTop > _genis - no) enAz = [for (final a in enAz) a * (_genis - no) ~/ enAzTop];
    final kalan = _genis - no - enAz.fold<int>(0, (a, b) => a + b);
    final agirlik = [for (var k = 1; k < c.first.length; k++) enUzun([for (final r in c) r[k].length]).clamp(6, 60)];
    final top = agirlik.fold<int>(0, (a, b) => a + b);
    final w = [no, for (final (k, a) in agirlik.indexed) enAz[k] + kalan * a ~/ top];
    w.last += _genis - w.fold<int>(0, (a, b) => a + b);
    return w;
  }

  String _documentXml() {
    final b = StringBuffer();
    if (ek != null) b.write(_p(_run(ek!, b: true), jc: 'right', after: 0));
    for (var k = 0; k < ust.length; k++) {
      b.write(_p(_run(ust[k], b: true), jc: 'center', after: 0));
    }
    b.write(_p(_run(baslik, b: true, sz: 26), jc: 'center', before: 200, after: altBaslik == null ? 60 : 0));
    if (altBaslik != null) b.write(_p(_run(altBaslik!, b: true), jc: 'center', after: 60));
    if (not != null) b.write(_p(_run(not!, sz: 20), jc: 'center', after: 0));
    b.write(_p(_run('${tr('Dayanak')}: $dayanak', i: true, sz: 18, renk: '444444'), jc: 'center', after: 160));
    for (final bol in bolumler) {
      final sat = StringBuffer();
      if (bol.baslik.isNotEmpty) {
        sat.write('<w:tr><w:trPr><w:cantSplit/></w:trPr>${_hucre(_p(_run(bol.baslik.toUpperCase().replaceAll('i', 'İ'), b: true, sz: 22), after: 0), _genis, dolgu: 'E7E6E6', span: 2)}</w:tr>');
      }
      for (final s in bol.satirlar) {
        final deger = s.deger.isEmpty ? (s.uzun ? '$bos\n$bos' : bos) : s.tabloMetni;
        sat.write('<w:tr><w:trPr><w:cantSplit/></w:trPr>'
            '${_hucre(_p(_run(s.etiket, b: true, sz: 22), after: 0), 3400, dolgu: 'F5F5F5')}'
            '${_hucre(_p(_run(deger, sz: 22), after: 0), _genis - 3400)}</w:tr>');
      }
      b.write(_tablo([3400, _genis - 3400], sat.toString()));
      b.write(_p('', after: 60));
      for (final s in bol.satirlar) {
        final d = s.delil;
        if (d.kayitlar.isEmpty) continue;
        final c = d.cizelge, w = _sutunlar(d);
        b.write(_p(_run('${tr('Döküm')}: ${s.etiket}', b: true, sz: 21), after: 40, keep: true));
        String satir(List<String> h, {bool bas = false}) =>
            '<w:tr><w:trPr><w:cantSplit/>${bas ? '<w:tblHeader/>' : ''}</w:trPr>${[for (var k = 0; k < h.length; k++) _hucre(_p(_run(h[k], b: bas || k == 0, sz: 17), after: 0), w[k], dolgu: bas ? 'E7E6E6' : null)].join()}</w:tr>';
        b.write(_tablo(w, [satir(c.first, bas: true), for (final r in c.skip(1)) satir(r)].join()));
        b.write(_p('', after: 60));
      }
    }
    for (final g in govde) {
      b.write(_p(_run(g), jc: 'both', ilk: 709, after: 100));
    }
    b.write(_p(_run(kapanis), jc: 'both', ilk: 709, before: 60, after: 240));
    if (imza.isNotEmpty) {
      // En fazla 3 imza yan yana; fazlası alt satıra.
      for (var i = 0; i < imza.length; i += 3) {
        final grup = imza.sublist(i, (i + 3).clamp(0, imza.length));
        final w = _genis ~/ grup.length;
        final h = grup.map((r) => _hucre(
            _p(_run(r.$1, b: true, sz: 22), jc: 'center', after: 40, keep: true) +
                _p(_run(r.$2.isEmpty ? tr('Adı soyadı') : r.$2, sz: 22, renk: r.$2.isEmpty ? '777777' : null), jc: 'center', after: 40, keep: true) +
                _p(_run(tr('İmza'), sz: 20, renk: '777777'), jc: 'center', before: 320, after: 0),
            w));
        b.write(_tablo(List.filled(grup.length, w), '<w:tr><w:trPr><w:cantSplit/></w:trPr>${h.join()}</w:tr>', kenar: false));
        b.write(_p('', after: 120));
      }
    }
    if (dipnot.isNotEmpty || kaynak != null) {
      b.write('<w:p><w:pPr><w:pBdr><w:top w:val="single" w:sz="4" w:space="4" w:color="000000"/></w:pBdr><w:spacing w:before="200" w:after="0"/></w:pPr></w:p>');
      for (final d in dipnot) {
        b.write(_p(_run(d, sz: 17), jc: 'both', after: 20));
      }
      if (kaynak != null) b.write(_p(_run('${tr('Kaynak')}: $kaynak', i: true, sz: 16, renk: '555555'), after: 0));
    }
    return '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
        '<w:document xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main" xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships">'
        '<w:body>$b<w:sectPr><w:footerReference w:type="default" r:id="rIdFooter1"/><w:pgSz w:w="11906" w:h="16838"/>'
        '<w:pgMar w:top="1134" w:right="1134" w:bottom="1134" w:left="1134" w:header="567" w:footer="567" w:gutter="0"/></w:sectPr></w:body></w:document>';
  }

  static const _contentTypes = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
      '<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">'
      '<Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>'
      '<Default Extension="xml" ContentType="application/xml"/>'
      '<Override PartName="/word/document.xml" ContentType="application/vnd.openxmlformats-officedocument.wordprocessingml.document.main+xml"/>'
      '<Override PartName="/word/styles.xml" ContentType="application/vnd.openxmlformats-officedocument.wordprocessingml.styles+xml"/>'
      '<Override PartName="/word/settings.xml" ContentType="application/vnd.openxmlformats-officedocument.wordprocessingml.settings+xml"/>'
      '<Override PartName="/word/footer1.xml" ContentType="application/vnd.openxmlformats-officedocument.wordprocessingml.footer+xml"/>'
      '<Override PartName="/docProps/core.xml" ContentType="application/vnd.openxmlformats-package.core-properties+xml"/>'
      '</Types>';

  static const _rels = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
      '<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">'
      '<Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument" Target="word/document.xml"/>'
      '<Relationship Id="rId2" Type="http://schemas.openxmlformats.org/package/2006/relationships/metadata/core-properties" Target="docProps/core.xml"/>'
      '</Relationships>';

  static const _docRels = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
      '<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">'
      '<Relationship Id="rIdStyles" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/styles" Target="styles.xml"/>'
      '<Relationship Id="rIdSettings" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/settings" Target="settings.xml"/>'
      '<Relationship Id="rIdFooter1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/footer" Target="footer1.xml"/>'
      '</Relationships>';

  static const _styles = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
      '<w:styles xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main">'
      '<w:docDefaults><w:rPrDefault><w:rPr><w:rFonts w:ascii="Times New Roman" w:hAnsi="Times New Roman" w:eastAsia="Times New Roman" w:cs="Times New Roman"/>'
      '<w:sz w:val="24"/><w:szCs w:val="24"/><w:lang w:val="tr-TR" w:eastAsia="tr-TR" w:bidi="ar-SA"/></w:rPr></w:rPrDefault>'
      '<w:pPrDefault><w:pPr><w:spacing w:after="80" w:line="264" w:lineRule="auto"/></w:pPr></w:pPrDefault></w:docDefaults>'
      '<w:style w:type="paragraph" w:default="1" w:styleId="Normal"><w:name w:val="Normal"/><w:qFormat/></w:style>'
      '<w:style w:type="table" w:default="1" w:styleId="TableNormal"><w:name w:val="Normal Table"/><w:tblPr><w:tblInd w:w="0" w:type="dxa"/>'
      '<w:tblCellMar><w:top w:w="0" w:type="dxa"/><w:left w:w="108" w:type="dxa"/><w:bottom w:w="0" w:type="dxa"/><w:right w:w="108" w:type="dxa"/></w:tblCellMar></w:tblPr></w:style>'
      '</w:styles>';

  static const _settings = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
      '<w:settings xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main"><w:defaultTabStop w:val="709"/>'
      '<w:characterSpacingControl w:val="doNotCompress"/><w:themeFontLang w:val="tr-TR"/></w:settings>';

  static const _footer = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
      '<w:ftr xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main"><w:p><w:pPr><w:jc w:val="center"/></w:pPr>'
      '<w:r><w:rPr><w:sz w:val="18"/></w:rPr><w:fldChar w:fldCharType="begin"/></w:r><w:r><w:rPr><w:sz w:val="18"/></w:rPr><w:instrText xml:space="preserve"> PAGE </w:instrText></w:r>'
      '<w:r><w:rPr><w:sz w:val="18"/></w:rPr><w:fldChar w:fldCharType="separate"/></w:r><w:r><w:rPr><w:sz w:val="18"/></w:rPr><w:t>1</w:t></w:r><w:r><w:rPr><w:sz w:val="18"/></w:rPr><w:fldChar w:fldCharType="end"/></w:r>'
      '<w:r><w:rPr><w:sz w:val="18"/></w:rPr><w:t xml:space="preserve"> / </w:t></w:r>'
      '<w:r><w:rPr><w:sz w:val="18"/></w:rPr><w:fldChar w:fldCharType="begin"/></w:r><w:r><w:rPr><w:sz w:val="18"/></w:rPr><w:instrText xml:space="preserve"> NUMPAGES </w:instrText></w:r>'
      '<w:r><w:rPr><w:sz w:val="18"/></w:rPr><w:fldChar w:fldCharType="separate"/></w:r><w:r><w:rPr><w:sz w:val="18"/></w:rPr><w:t>1</w:t></w:r><w:r><w:rPr><w:sz w:val="18"/></w:rPr><w:fldChar w:fldCharType="end"/></w:r>'
      '</w:p></w:ftr>';

  static String _core(String title) => '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
      '<cp:coreProperties xmlns:cp="http://schemas.openxmlformats.org/package/2006/metadata/core-properties" xmlns:dc="http://purl.org/dc/elements/1.1/" '
      'xmlns:dcterms="http://purl.org/dc/terms/" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance">'
      '<dc:title>${_x(title)}</dc:title><dc:language>tr-TR</dc:language></cp:coreProperties>';

  // -------------------------------------------------------------------------
  // PDF
  // -------------------------------------------------------------------------

  /// Bu uzunluktan uzun değer PDF'te tablo dışında, paragraf olarak yazılır.
  static const _uzunSinir = 1700;

  static Map<String, ByteData>? _fontlar;

  /// Yazdırmaya hazır PDF (Word çıktısıyla aynı düzen; Türkçe karakterli serif yazı).
  Future<Uint8List> pdf() async {
    _fontlar ??= {
      'r': await rootBundle.load('assets/fonts/extra/PTSerif-Regular.ttf'),
      'b': await rootBundle.load('assets/fonts/extra/PTSerif-Bold.ttf'),
      'n': await rootBundle.load('assets/pdf_fonts/NotoSans-Regular.ttf'),
    };
    return pdfFontlarla(pw.Font.ttf(_fontlar!['r']!), pw.Font.ttf(_fontlar!['b']!), yedek: pw.Font.ttf(_fontlar!['n']!));
  }

  /// [pdf] ile aynı; yazı tipleri dışarıdan (testlerde).
  Future<Uint8List> pdfFontlarla(pw.Font reg, pw.Font bold, {pw.Font? yedek}) async {
    final doc = pw.Document(title: baslik, author: '', creator: 'Netice Kolluk');
    final tema = pw.ThemeData.withFont(base: reg, bold: bold, italic: reg, boldItalic: bold, fontFallback: [?yedek]);
    const gri = PdfColor.fromInt(0xFF555555);
    const zemin = PdfColor.fromInt(0xFFF2F2F2);
    const baslikZemin = PdfColor.fromInt(0xFFE4E4E4);
    final kenar = pw.TableBorder.all(width: .6);
    pw.Widget hucre(String t, {bool kalin = false, PdfColor? renk, bool soluk = false}) => pw.Container(
          color: renk,
          padding: const pw.EdgeInsets.symmetric(horizontal: 5, vertical: 3.5),
          child: pw.Text(t, style: pw.TextStyle(fontSize: 10.5, fontWeight: kalin ? pw.FontWeight.bold : null, color: soluk ? gri : null, lineSpacing: 1.5)),
        );
    doc.addPage(pw.MultiPage(
      theme: tema,
      pageFormat: PdfPageFormat.a4.copyWith(marginLeft: 56.7, marginRight: 56.7, marginTop: 50, marginBottom: 50),
      footer: (ctx) => pw.Align(
        alignment: pw.Alignment.center,
        child: pw.Text('${ctx.pageNumber} / ${ctx.pagesCount}', style: const pw.TextStyle(fontSize: 8.5, color: gri)),
      ),
      build: (ctx) => [
        if (ek != null) pw.Align(alignment: pw.Alignment.centerRight, child: pw.Text(ek!, style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 11))),
        for (final u in ust) pw.Center(child: pw.Text(u, textAlign: pw.TextAlign.center, style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 12))),
        pw.SizedBox(height: 10),
        pw.Center(child: pw.Text(baslik, textAlign: pw.TextAlign.center, style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 13.5))),
        if (altBaslik != null) pw.Center(child: pw.Text(altBaslik!, textAlign: pw.TextAlign.center, style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 12))),
        if (not != null) pw.Center(child: pw.Text(not!, style: const pw.TextStyle(fontSize: 10))),
        pw.SizedBox(height: 2),
        pw.Center(child: pw.Text('${tr('Dayanak')}: $dayanak', textAlign: pw.TextAlign.center, style: const pw.TextStyle(fontSize: 8.5, color: gri))),
        pw.SizedBox(height: 10),
        for (final bol in bolumler) ...[
          if (bol.baslik.isNotEmpty)
            pw.Container(
              width: double.infinity,
              decoration: pw.BoxDecoration(color: baslikZemin, border: pw.Border.all(width: .6)),
              padding: const pw.EdgeInsets.symmetric(horizontal: 5, vertical: 3.5),
              child: pw.Text(bol.baslik.toUpperCase().replaceAll('i', 'İ'), style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 10.5)),
            ),
          pw.Table(
            border: kenar,
            columnWidths: const {0: pw.FractionColumnWidth(.36), 1: pw.FractionColumnWidth(.64)},
            children: [
              for (final s in bol.satirlar)
                // full: etiketin zemini, yanındaki uzun değerle aynı boyda olsun.
                pw.TableRow(verticalAlignment: pw.TableCellVerticalAlignment.full, children: [
                  hucre(s.etiket, kalin: true, renk: zemin),
                  s.tabloMetni.length > _uzunSinir
                      ? hucre(tr('(aşağıda)'), soluk: true)
                      : hucre(s.deger.isEmpty ? (s.uzun ? '$bos\n$bos' : bos) : s.tabloMetni, soluk: s.deger.isEmpty),
                ]),
            ],
          ),
          // Sayfaya sığmayacak kadar uzun değerler (ifade, olayın özeti) tablonun
          // altında paragraf paragraf: sayfadan sayfaya taşabilir.
          for (final s in bol.satirlar.where((s) => s.tabloMetni.length > _uzunSinir)) ...[
            pw.Padding(
              padding: const pw.EdgeInsets.only(top: 6, bottom: 2),
              child: pw.Text(s.etiket, style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 10.5)),
            ),
            for (final para in s.tabloMetni.split(RegExp(r'\n+')).where((x) => x.trim().isNotEmpty))
              pw.Paragraph(text: para.trim(), textAlign: pw.TextAlign.justify, style: const pw.TextStyle(fontSize: 10.5, lineSpacing: 1.5), margin: const pw.EdgeInsets.only(bottom: 4)),
          ],
          pw.SizedBox(height: 8),
          for (final s in bol.satirlar.where((s) => s.delil.kayitlar.isNotEmpty)) ...[
            pw.Padding(
              padding: const pw.EdgeInsets.only(bottom: 3),
              child: pw.Text('${tr('Döküm')}: ${s.etiket}', style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 10)),
            ),
            pw.Table(
              border: kenar,
              columnWidths: {for (final (k, w) in _sutunlar(s.delil).indexed) k: pw.FixedColumnWidth(w / 20)},
              children: [
                for (final (n, r) in s.delil.cizelge.indexed)
                  pw.TableRow(repeat: n == 0, decoration: n == 0 ? const pw.BoxDecoration(color: baslikZemin) : null, children: [
                    for (final (k, h) in r.indexed)
                      pw.Padding(
                        padding: const pw.EdgeInsets.symmetric(horizontal: 3.5, vertical: 3),
                        child: pw.Text(h, style: pw.TextStyle(fontSize: 8.3, lineSpacing: 1, fontWeight: n == 0 || k == 0 ? pw.FontWeight.bold : null)),
                      ),
                  ]),
              ],
            ),
            pw.SizedBox(height: 8),
          ],
        ],
        for (final g in govde)
          pw.Padding(
            padding: const pw.EdgeInsets.only(bottom: 5),
            child: pw.Text('        $g', textAlign: pw.TextAlign.justify, style: const pw.TextStyle(fontSize: 11, lineSpacing: 2)),
          ),
        pw.Padding(
          padding: const pw.EdgeInsets.only(top: 3, bottom: 14),
          child: pw.Text('        $kapanis', textAlign: pw.TextAlign.justify, style: const pw.TextStyle(fontSize: 11, lineSpacing: 2)),
        ),
        for (var i = 0; i < imza.length; i += 3)
          pw.Padding(
            padding: const pw.EdgeInsets.only(bottom: 14),
            child: pw.Row(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                for (final r in imza.sublist(i, (i + 3).clamp(0, imza.length)))
                  pw.Expanded(
                    child: pw.Column(children: [
                      pw.Text(r.$1, textAlign: pw.TextAlign.center, style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 10.5)),
                      pw.SizedBox(height: 2),
                      pw.Text(r.$2.isEmpty ? tr('Adı soyadı') : r.$2, textAlign: pw.TextAlign.center, style: pw.TextStyle(fontSize: 10.5, color: r.$2.isEmpty ? gri : null)),
                      pw.SizedBox(height: 22),
                      pw.Text(tr('İmza'), style: const pw.TextStyle(fontSize: 9.5, color: gri)),
                    ]),
                  ),
              ],
            ),
          ),
        if (dipnot.isNotEmpty || kaynak != null) ...[
          pw.Divider(thickness: .6),
          for (final d in dipnot) pw.Text(d, textAlign: pw.TextAlign.justify, style: const pw.TextStyle(fontSize: 8.5, lineSpacing: 1)),
          if (kaynak != null) pw.Padding(padding: const pw.EdgeInsets.only(top: 3), child: pw.Text('${tr('Kaynak')}: $kaynak', style: const pw.TextStyle(fontSize: 8, color: gri))),
        ],
      ],
    ));
    return doc.save();
  }
}
