// Word (.docx) belgelerinin alt bilgisindeki resmî mağaza rozetleri ve
// indirme karekodu. Rozetler PDF'tekiyle aynı kurallarla (10 mm yükseklik,
// App Store önce, aralarında rozet boyunun 1/4'ü boşluk) resim olarak eklenir;
// her rozet kendi mağaza sayfasına bağlantıdır.
import 'dart:typed_data';

import 'package:image/image.dart' as img;
import 'package:qr/qr.dart';

import '../core/doc_badges.dart';
import '../core/legal.dart';
import '../l10n/l10n.dart';
import 'brand_footer.dart';

/// Alt bilgi parçası: footer XML'ine girecek paragraf(lar), footer'ın
/// ilişki (rels) satırları ve word/media/ altına konacak resimler.
class DocxBadgeFooter {
  final String paragraphs;
  final String rels;
  final List<(String, Uint8List)> media;
  const DocxBadgeFooter(this.paragraphs, this.rels, this.media);

  static const namespaces = 'xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main" '
      'xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships" '
      'xmlns:wp="http://schemas.openxmlformats.org/drawingml/2006/wordprocessingDrawing" '
      'xmlns:a="http://schemas.openxmlformats.org/drawingml/2006/main" '
      'xmlns:pic="http://schemas.openxmlformats.org/drawingml/2006/picture"';

  /// footer1.xml.rels dosyasının tamamı.
  String get relsFile => '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
      '<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">$rels</Relationships>';
}

String _x(String s) => s.replaceAll('&', '&amp;').replaceAll('<', '&lt;').replaceAll('>', '&gt;').replaceAll('"', '&quot;');

Uint8List? _qrPng(String data) {
  try {
    final q = QrImage(QrCode.fromData(data: data, errorCorrectLevel: QrErrorCorrectLevel.M));
    const scale = 12, quiet = 2;
    final n = q.moduleCount;
    final im = img.Image(width: (n + quiet * 2) * scale, height: (n + quiet * 2) * scale)..clear(img.ColorRgb8(255, 255, 255));
    for (var y = 0; y < n; y++) {
      for (var x = 0; x < n; x++) {
        if (q.isDark(y, x)) {
          img.fillRect(im,
              x1: (x + quiet) * scale, y1: (y + quiet) * scale, x2: (x + quiet + 1) * scale - 1, y2: (y + quiet + 1) * scale - 1,
              color: img.ColorRgb8(15, 27, 61));
        }
      }
    }
    return Uint8List.fromList(img.encodePng(im));
  } catch (_) {
    return null;
  }
}

/// Rozetli alt bilgi; kapalıysa ya da rozetler yüklenmediyse null.
/// [textWidthTwips]: sayfanın yazı alanı genişliği (sığmayan rozet alt satıra geçer).
DocxBadgeFooter? docxBadgeFooter({int textWidthTwips = 10106, DocBadgePrefs? prefs}) {
  final p = prefs ?? DocBadgePrefs.current;
  if (!p.enabled || !p.word) return null;
  final a = BrandAssets.current;
  const emuPerMm = 36000;
  final hEmu = (p.heightMm * emuPerMm).round();
  final gapTw = (p.heightMm / 4 * 56.7).round(); // 1 mm = 56,7 twip
  final media = <(String, Uint8List)>[];
  final rels = StringBuffer();
  var id = 0;
  String picture(Uint8List png, double aspect, String name, String url) {
    id++;
    final file = 'rozet_$id.png';
    media.add((file, png));
    rels.write('<Relationship Id="rIdBadgeImg$id" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/image" Target="media/$file"/>');
    rels.write('<Relationship Id="rIdBadgeLink$id" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/hyperlink" Target="${_x(url)}" TargetMode="External"/>');
    final w = (hEmu * aspect).round();
    final h = aspect == 1 ? (hEmu * 1.3).round() : hEmu;
    final wq = aspect == 1 ? h : w;
    return '<w:r><w:drawing><wp:inline distT="0" distB="0" distL="0" distR="0"><wp:extent cx="$wq" cy="$h"/>'
        '<wp:docPr id="${900 + id}" name="${_x(name)}" descr="${_x(name)}"><a:hlinkClick xmlns:a="http://schemas.openxmlformats.org/drawingml/2006/main" r:id="rIdBadgeLink$id"/></wp:docPr>'
        '<a:graphic><a:graphicData uri="http://schemas.openxmlformats.org/drawingml/2006/picture"><pic:pic>'
        '<pic:nvPicPr><pic:cNvPr id="${900 + id}" name="$file"/><pic:cNvPicPr/></pic:nvPicPr>'
        '<pic:blipFill><a:blip r:embed="rIdBadgeImg$id"/><a:stretch><a:fillRect/></a:stretch></pic:blipFill>'
        '<pic:spPr><a:xfrm><a:off x="0" y="0"/><a:ext cx="$wq" cy="$h"/></a:xfrm><a:prstGeom prst="rect"><a:avLst/></a:prstGeom></pic:spPr>'
        '</pic:pic></a:graphicData></a:graphic></wp:inline></w:drawing></w:r>';
  }

  // Rozetler arası boşluk (rozet boyunun 1/4'ü): harf aralığı genişletilmiş tek boşluk.
  String gap() => '<w:r><w:rPr><w:spacing w:val="$gapTw"/><w:sz w:val="2"/></w:rPr><w:t xml:space="preserve"> </w:t></w:r>';

  final stores = [
    for (final s in p.visibleStores)
      if (a.png[s.id] != null) s,
  ];
  if (stores.isEmpty && !p.qr) return null;
  final soon = [for (final s in stores) if (!s.live) s.name];
  final jc = switch (p.align) { 'start' => 'left', 'center' => 'center', _ => 'right' };
  final out = StringBuffer();
  if (p.slogan) {
    out.write('<w:p><w:pPr><w:jc w:val="$jc"/><w:spacing w:before="60" w:after="${gapTw ~/ 2}"/></w:pPr>'
        '<w:r><w:rPr><w:b/><w:color w:val="0F1B3D"/><w:sz w:val="15"/></w:rPr><w:t xml:space="preserve">${_x(tr('Netice ile hazırlandı'))}  ·  </w:t></w:r>'
        '<w:r><w:rPr><w:color w:val="6B7280"/><w:sz w:val="15"/></w:rPr><w:t xml:space="preserve">${_x(tr('Optik kâğıtları telefonla okutun, sonuç ve karne saniyeler içinde.'))}  </w:t></w:r>'
        '<w:r><w:rPr><w:b/><w:color w:val="047857"/><w:sz w:val="15"/></w:rPr><w:t xml:space="preserve">${_x(tr('Ücretsiz indirin'))}</w:t></w:r>'
        '${soon.isEmpty ? '' : '<w:r><w:rPr><w:b/><w:color w:val="0F1B3D"/><w:sz w:val="15"/></w:rPr><w:t xml:space="preserve">  ·  ${_x(tr('Yakında: {0}', [soon.join(', ')]))}</w:t></w:r>'}'
        '</w:p>');
  }
  // Satırlara böl (rozetler küçültülmez).
  final avail = textWidthTwips - (p.qr ? (p.heightMm * 1.3 * 56.7).round() + gapTw : 0);
  final rows = <List<StoreLink>>[];
  var row = <StoreLink>[];
  var used = 0;
  for (final s in stores) {
    final w = (p.heightMm * 56.7 * a.aspect(s.id)).round();
    final need = row.isEmpty ? w : used + gapTw + w;
    if (row.isNotEmpty && need > avail) {
      rows.add(row);
      row = [s];
      used = w;
    } else {
      row.add(s);
      used = need;
    }
  }
  if (row.isNotEmpty) rows.add(row);
  final qr = p.qr ? _qrPng(downloadPageUrl) : null;
  for (var i = 0; i < (rows.isEmpty ? 1 : rows.length); i++) {
    out.write('<w:p><w:pPr><w:jc w:val="$jc"/><w:spacing w:before="0" w:after="${i == rows.length - 1 ? 0 : gapTw ~/ 2}"/></w:pPr>');
    if (i == 0 && qr != null) out.write('${picture(qr, 1, tr('Karekodu okutun'), downloadPageUrl)}${gap()}');
    if (rows.isNotEmpty) {
      for (var j = 0; j < rows[i].length; j++) {
        final s = rows[i][j];
        if (j > 0) out.write(gap());
        out.write(picture(a.png[s.id]!, a.aspect(s.id), s.name, s.url));
      }
    }
    out.write('</w:p>');
  }
  return DocxBadgeFooter(out.toString(), rels.toString(), media);
}
