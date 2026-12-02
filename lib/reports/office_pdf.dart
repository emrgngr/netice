// Word (.docx) ve tablo (.xlsx, .xls, .ods) dosyalarını, Kütüphane'de
// "Orijinal belge" olarak sayfa sayfa gösterebilmek için PDF'e çevirir.
// Word'de yazı biçimi (kalın, eğik, altı çizili, renk, boyut, vurgu),
// başlıklar, hizalama, girinti, madde/numaralı listeler, tablolar (hücre
// rengi, birleşik hücre), resimler, sayfa boyutu ve kenar boşlukları korunur.
// Tablo dosyalarında her sayfa ızgaralı bir tablo olarak çizilir.

import 'dart:convert';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:xml/xml.dart';

import '../core/spreadsheet.dart';
import 'pdf_documents.dart' show pdfTheme;

/// Desteklenen dosyayı PDF'e çevirir; desteklenmiyorsa ya da okunamazsa null.
Future<Uint8List?> officeToPdf(Uint8List bytes, String fileName) async {
  final ext = fileName.contains('.') ? fileName.substring(fileName.lastIndexOf('.') + 1).toLowerCase() : '';
  try {
    if (ext == 'docx' || ext == 'docm' || ext == 'dotx') return await docxToPdf(bytes);
    if (ext == 'xlsx' || ext == 'xls' || ext == 'ods' || ext == 'xlsm') return await sheetsToPdf(bytes, fileName);
  } catch (_) {}
  return null;
}

// ———————————————————————————————————————————————————————————— Word

/// Yazı biçimi (Word'deki rPr).
class _Run {
  bool b = false, i = false, u = false, strike = false;
  double? size; // pt
  PdfColor? color;
  PdfColor? back;
  String vert = ''; // superscript / subscript
  bool caps = false;

  _Run copy() => _Run()
    ..b = b
    ..i = i
    ..u = u
    ..strike = strike
    ..size = size
    ..color = color
    ..back = back
    ..vert = vert
    ..caps = caps;
}

/// Paragraf biçimi (pPr).
class _Para {
  String jc = '';
  double before = 0, after = 8, line = 1.08; // pt, pt, çarpan
  double left = 0, right = 0, first = 0; // pt
  String? numId;
  int ilvl = 0;
  PdfColor? shade;
  bool keepNext = false;
  bool contextual = false;
  PdfColor? borderTop, borderBottom;

  _Para copy() => _Para()
    ..jc = jc
    ..before = before
    ..after = after
    ..line = line
    ..left = left
    ..right = right
    ..first = first
    ..numId = numId
    ..ilvl = ilvl
    ..shade = shade
    ..keepNext = keepNext
    ..contextual = contextual
    ..borderTop = borderTop
    ..borderBottom = borderBottom;
}

class _Style {
  final String? basedOn;
  final XmlElement? pPr, rPr;
  _Style(this.basedOn, this.pPr, this.rPr);
}

const _highlights = {
  'yellow': 0xFFFFFF00,
  'green': 0xFF00FF00,
  'cyan': 0xFF00FFFF,
  'magenta': 0xFFFF00FF,
  'blue': 0xFF0000FF,
  'red': 0xFFFF0000,
  'darkBlue': 0xFF000080,
  'darkCyan': 0xFF008080,
  'darkGreen': 0xFF008000,
  'darkMagenta': 0xFF800080,
  'darkRed': 0xFF800000,
  'darkYellow': 0xFF808000,
  'darkGray': 0xFF808080,
  'lightGray': 0xFFC0C0C0,
  'black': 0xFF000000,
};

PdfColor? _hex(String? v) {
  if (v == null || v == 'auto' || !RegExp(r'^[0-9A-Fa-f]{6}$').hasMatch(v)) return null;
  return PdfColor.fromInt(0xFF000000 | int.parse(v, radix: 16));
}

Iterable<XmlElement> _kids(XmlElement e, String local) => e.childElements.where((c) => c.name.local == local);
XmlElement? _kid(XmlElement? e, String local) => e == null ? null : _kids(e, local).firstOrNull;
String? _val(XmlElement? e, [String attr = 'val']) {
  if (e == null) return null;
  for (final a in e.attributes) {
    if (a.name.local == attr) return a.value;
  }
  return null;
}

bool _on(XmlElement? e) {
  if (e == null) return false;
  final v = _val(e);
  return v == null || !(v == '0' || v == 'false' || v == 'off' || v == 'none');
}

double? _num(String? v) => v == null ? null : double.tryParse(v);

Future<Uint8List> docxToPdf(Uint8List bytes) async {
  final zip = ZipDecoder().decodeBytes(bytes);
  XmlDocument? xml(String name) {
    final f = zip.findFile(name);
    if (f == null) return null;
    return XmlDocument.parse(utf8.decode(f.content as List<int>, allowMalformed: true));
  }

  final doc = xml('word/document.xml');
  if (doc == null) throw const FormatException('word/document.xml yok');

  // İlişkiler (resimler).
  final rels = <String, String>{};
  for (final r in xml('word/_rels/document.xml.rels')?.rootElement.childElements ?? const <XmlElement>[]) {
    final id = r.getAttribute('Id'), target = r.getAttribute('Target');
    if (id != null && target != null) rels[id] = target.startsWith('/') ? target.substring(1) : 'word/$target';
  }
  Uint8List? media(String? rid) {
    final path = rels[rid];
    if (path == null) return null;
    final f = zip.findFile(path.replaceAll(RegExp(r'[^/]+/\.\./'), ''));
    if (f == null) return null;
    final b = Uint8List.fromList(f.content as List<int>);
    // Yalnız PNG ve JPEG çizilebilir (EMF/WMF atlanır).
    final png = b.length > 4 && b[0] == 0x89 && b[1] == 0x50;
    final jpg = b.length > 3 && b[0] == 0xFF && b[1] == 0xD8;
    return png || jpg ? b : null;
  }

  // Stiller.
  final styles = <String, _Style>{};
  XmlElement? defRPr, defPPr;
  String? defaultParaStyle;
  String? defaultFont;
  final st = xml('word/styles.xml')?.rootElement;
  if (st != null) {
    final dd = _kid(st, 'docDefaults');
    defRPr = _kid(_kid(dd, 'rPrDefault'), 'rPr');
    defPPr = _kid(_kid(dd, 'pPrDefault'), 'pPr');
    defaultFont = _val(_kid(defRPr, 'rFonts'), 'ascii');
    for (final s in _kids(st, 'style')) {
      final id = _val(s, 'styleId');
      if (id == null) continue;
      styles[id] = _Style(_val(_kid(s, 'basedOn')), _kid(s, 'pPr'), _kid(s, 'rPr'));
      if (_val(s, 'type') == 'paragraph' && _val(s, 'default') == '1') defaultParaStyle = id;
      if (_val(s, 'type') == 'paragraph' && _val(s, 'default') == '1') {
        defaultFont = _val(_kid(_kid(s, 'rPr'), 'rFonts'), 'ascii') ?? defaultFont;
      }
    }
  }
  // Tema yazı tipi (Calibri/Cambria…) docDefaults'ta "asciiTheme" ile gelir.
  final themeFont = xml('word/theme/theme1.xml')?.findAllElements('latin', namespaceUri: '*').firstOrNull?.getAttribute('typeface');
  defaultFont ??= themeFont;

  // Numaralandırma.
  final absFmt = <String, Map<int, (String, String, int)>>{}; // abstractId → ilvl → (numFmt, lvlText, start)
  final numToAbs = <String, String>{};
  final nm = xml('word/numbering.xml')?.rootElement;
  if (nm != null) {
    for (final a in _kids(nm, 'abstractNum')) {
      final id = _val(a, 'abstractNumId');
      if (id == null) continue;
      absFmt[id] = {
        for (final l in _kids(a, 'lvl'))
          int.tryParse(_val(l, 'ilvl') ?? '0') ?? 0: (
            _val(_kid(l, 'numFmt')) ?? 'bullet',
            _val(_kid(l, 'lvlText')) ?? '•',
            int.tryParse(_val(_kid(l, 'start')) ?? '1') ?? 1,
          ),
      };
    }
    for (final n in _kids(nm, 'num')) {
      final id = _val(n, 'numId'), abs = _val(_kid(n, 'abstractNumId'));
      if (id != null && abs != null) numToAbs[id] = abs;
    }
  }
  final counters = <String, List<int>>{};

  void applyR(_Run r, XmlElement? rPr) {
    if (rPr == null) return;
    for (final c in rPr.childElements) {
      switch (c.name.local) {
        case 'b':
          r.b = _on(c);
        case 'i':
          r.i = _on(c);
        case 'u':
          r.u = _on(c);
        case 'strike' || 'dstrike':
          r.strike = _on(c);
        case 'caps':
          r.caps = _on(c);
        case 'sz':
          final v = _num(_val(c));
          if (v != null) r.size = v / 2;
        case 'color':
          r.color = _hex(_val(c)) ?? r.color;
        case 'highlight':
          final h = _highlights[_val(c)];
          if (h != null) r.back = PdfColor.fromInt(h);
        case 'shd':
          r.back = _hex(_val(c, 'fill')) ?? r.back;
        case 'vertAlign':
          r.vert = _val(c) ?? '';
      }
    }
  }

  void applyP(_Para p, XmlElement? pPr) {
    if (pPr == null) return;
    for (final c in pPr.childElements) {
      switch (c.name.local) {
        case 'jc':
          p.jc = _val(c) ?? '';
        case 'spacing':
          final b = _num(_val(c, 'before')), a = _num(_val(c, 'after')), l = _num(_val(c, 'line'));
          if (b != null) p.before = b / 20;
          if (a != null) p.after = a / 20;
          if (l != null && (_val(c, 'lineRule') ?? 'auto') == 'auto') p.line = l / 240;
        case 'ind':
          final l = _num(_val(c, 'left') ?? _val(c, 'start')), r = _num(_val(c, 'right') ?? _val(c, 'end'));
          final f = _num(_val(c, 'firstLine')), h = _num(_val(c, 'hanging'));
          if (l != null) p.left = l / 20;
          if (r != null) p.right = r / 20;
          if (f != null) p.first = f / 20;
          if (h != null) p.first = -h / 20;
        case 'numPr':
          final id = _val(_kid(c, 'numId'));
          if (id != null) p.numId = id == '0' ? null : id;
          p.ilvl = int.tryParse(_val(_kid(c, 'ilvl')) ?? '') ?? p.ilvl;
        case 'shd':
          p.shade = _hex(_val(c, 'fill')) ?? p.shade;
        case 'keepNext':
          p.keepNext = _on(c);
        case 'contextualSpacing':
          p.contextual = _on(c);
        case 'pBdr':
          PdfColor? line(String k) {
            final b = _kid(c, k);
            if (b == null || const {'nil', 'none'}.contains(_val(b))) return null;
            return _hex(_val(b, 'color')) ?? PdfColors.black;
          }
          p.borderTop = line('top');
          p.borderBottom = line('bottom');
      }
    }
  }

  // Stil zinciri (basedOn) uygulanarak paragraf ve yazı biçimi.
  (_Para, _Run) styleOf(String? id) {
    final chain = <_Style>[];
    var cur = id ?? defaultParaStyle;
    final seen = <String>{};
    while (cur != null && seen.add(cur)) {
      final s = styles[cur];
      if (s == null) break;
      chain.insert(0, s);
      cur = s.basedOn;
    }
    final p = _Para();
    final r = _Run()..size = 11;
    applyP(p, defPPr);
    applyR(r, defRPr);
    for (final s in chain) {
      applyP(p, s.pPr);
      applyR(r, s.rPr);
    }
    return (p, r);
  }

  final styleCache = <String?, (_Para, _Run)>{};

  // Sayfa.
  final sect = doc.findAllElements('sectPr', namespaceUri: '*').lastOrNull;
  final pgSz = _kid(sect, 'pgSz'), pgMar = _kid(sect, 'pgMar');
  final pw0 = (_num(_val(pgSz, 'w')) ?? 11906) / 20, ph0 = (_num(_val(pgSz, 'h')) ?? 16838) / 20;
  final landscape = _val(pgSz, 'orient') == 'landscape';
  final pageW = landscape ? math.max(pw0, ph0) : pw0, pageH = landscape ? math.min(pw0, ph0) : ph0;
  double mar(String k, double d) => math.max(18, math.min(144, (_num(_val(pgMar, k)) ?? d * 20) / 20));
  final format = PdfPageFormat(pageW, pageH,
      marginLeft: mar('left', 72), marginRight: mar('right', 72), marginTop: mar('top', 72), marginBottom: mar('bottom', 72));
  final contentW = format.availableWidth;

  final f = (defaultFont ?? '').toLowerCase();
  final serif = RegExp(r'times|cambria|georgia|garamond|book antiqua|palatino|serif').hasMatch(f);
  final theme = await pdfTheme(serif ? 'times' : 'arial');

  String marker(_Para p) {
    final abs = numToAbs[p.numId];
    final lvls = abs == null ? null : absFmt[abs];
    final lv = lvls?[p.ilvl] ?? ('bullet', '•', 1);
    final cs = counters.putIfAbsent(p.numId!, () => List.filled(9, 0));
    final il = p.ilvl.clamp(0, 8);
    cs[il]++;
    for (var k = il + 1; k < 9; k++) {
      cs[k] = 0;
    }
    if (lv.$1 == 'bullet') {
      final t = lv.$2;
      // Wingdings/Symbol madde işaretleri yazı tipinde yok: sade nokta.
      return t.runes.every((c) => c < 0xF000) && t.trim().isNotEmpty ? t : '•';
    }
    String fmt(int n, String kind) => switch (kind) {
          'lowerLetter' => String.fromCharCode(96 + ((n - 1) % 26) + 1),
          'upperLetter' => String.fromCharCode(64 + ((n - 1) % 26) + 1),
          'lowerRoman' => _roman(n).toLowerCase(),
          'upperRoman' => _roman(n),
          'none' => '',
          _ => '$n',
        };
    return lv.$2.replaceAllMapped(RegExp(r'%(\d)'), (m) {
      final k = int.parse(m.group(1)!) - 1;
      final l = lvls?[k] ?? ('decimal', '', 1);
      final n = (k == il ? cs[k] : math.max(1, cs[k])) + l.$3 - 1;
      return fmt(n, l.$1);
    });
  }

  pw.TextStyle styleFor(_Run r) => pw.TextStyle(
        fontSize: (r.size ?? 11) * (r.vert.isEmpty ? 1 : 0.65),
        fontWeight: r.b ? pw.FontWeight.bold : pw.FontWeight.normal,
        fontStyle: r.i ? pw.FontStyle.italic : pw.FontStyle.normal,
        color: r.color ?? PdfColors.black,
        background: r.back == null ? null : pw.BoxDecoration(color: r.back),
        decoration: pw.TextDecoration.combine([
          if (r.u) pw.TextDecoration.underline,
          if (r.strike) pw.TextDecoration.lineThrough,
        ]),
      );

  final pageBreak = <bool>[false];

  /// Bir paragrafın parçaları (yazı ve satır içi resimler).
  List<pw.InlineSpan> spans(XmlElement p, _Run base, double maxW) {
    final out = <pw.InlineSpan>[];
    void run(XmlElement r, _Run inherited) {
      final rr = inherited.copy();
      final rPr = _kid(r, 'rPr');
      final rs = _val(_kid(rPr, 'rStyle'));
      if (rs != null && styles[rs] != null) applyR(rr, styles[rs]!.rPr);
      applyR(rr, rPr);
      final style = styleFor(rr);
      for (final c in r.childElements) {
        switch (c.name.local) {
          case 't':
            var t = c.innerText;
            if (rr.caps) t = t.toUpperCase();
            if (t.isNotEmpty) out.add(pw.TextSpan(text: t, style: style, baseline: rr.vert == 'superscript' ? (rr.size ?? 11) * 0.35 : 0));
          case 'tab':
            out.add(pw.TextSpan(text: '    ', style: style));
          case 'br' || 'cr':
            if (_val(c, 'type') == 'page') {
              pageBreak[0] = true;
            } else {
              out.add(pw.TextSpan(text: '\n', style: style));
            }
          case 'sym':
            out.add(pw.TextSpan(text: '•', style: style));
          case 'drawing' || 'pict' || 'object':
            final blip = c.descendants.whereType<XmlElement>().where((e) => e.name.local == 'blip' || e.name.local == 'imagedata').firstOrNull;
            final rid = blip == null ? null : (_val(blip, 'embed') ?? _val(blip, 'id'));
            final img = media(rid);
            if (img == null) continue;
            final ext = c.descendants.whereType<XmlElement>().where((e) => e.name.local == 'extent').firstOrNull;
            var w = (_num(_val(ext, 'cx')) ?? 0) / 12700, h = (_num(_val(ext, 'cy')) ?? 0) / 12700;
            if (w <= 0 || h <= 0) {
              w = maxW * 0.6;
              h = w * 0.66;
            }
            if (w > maxW) {
              h *= maxW / w;
              w = maxW;
            }
            final maxH = format.availableHeight * 0.9;
            if (h > maxH) {
              w *= maxH / h;
              h = maxH;
            }
            out.add(pw.WidgetSpan(child: pw.Image(pw.MemoryImage(img), width: w, height: h, fit: pw.BoxFit.contain), baseline: 0));
        }
      }
    }

    void walk(XmlElement e) {
      for (final c in e.childElements) {
        switch (c.name.local) {
          case 'r':
            run(c, base);
          case 'hyperlink' || 'smartTag' || 'ins' || 'fldSimple' || 'sdt' || 'sdtContent' || 'customXml':
            walk(c);
        }
      }
    }

    walk(p);
    return out;
  }

  /// [prevStyle]/[nextStyle]: komşu paragrafların stili ("aynı stildeki
  /// paragraflar arasında boşluk bırakma" ayarı için). [inCell]: tablo hücresi.
  pw.Widget paragraph(XmlElement p, double maxW, {String? prevStyle, String? nextStyle, bool inCell = false}) {
    final pPr = _kid(p, 'pPr');
    final sid = _val(_kid(pPr, 'pStyle'));
    final (sp, sr) = styleCache[sid] ??= styleOf(sid);
    final para = sp.copy();
    // Hücre içinde Word'ün tablo stili boşlukları sıfırlar.
    if (inCell) {
      para.after = 0;
      para.before = 0;
      para.line = 1;
    }
    // Numaralı stilin girintisi numaralandırmadan önce gelir.
    applyP(para, pPr);
    if (para.contextual) {
      final key = sid ?? defaultParaStyle;
      if (prevStyle == key) para.before = 0;
      if (nextStyle == key) para.after = 0;
    }
    final r = sr.copy();
    final parts = spans(p, r, maxW - para.left - para.right);
    final style = styleFor(r);
    final empty = parts.isEmpty;
    final align = switch (para.jc) {
      'center' => pw.TextAlign.center,
      'right' || 'end' => pw.TextAlign.right,
      'both' || 'distribute' => pw.TextAlign.justify,
      _ => pw.TextAlign.left,
    };
    final size = r.size ?? 11;
    final lineSpacing = math.max(0.0, (para.line - 1) * size);
    pw.Widget body;
    if (para.numId != null && !empty) {
      final m = marker(para);
      final hang = para.first < 0 ? -para.first : 18.0;
      body = pw.Padding(
        padding: pw.EdgeInsets.only(left: math.max(0, para.left - hang), right: para.right),
        child: pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
          pw.SizedBox(width: hang, child: pw.Text(m, style: style)),
          pw.Expanded(child: pw.RichText(text: pw.TextSpan(children: parts, style: style.copyWith(lineSpacing: lineSpacing)), textAlign: align)),
        ]),
      );
    } else {
      body = pw.Padding(
        padding: pw.EdgeInsets.only(left: math.max(0, para.left + math.min(0, para.first)), right: para.right),
        child: empty
            ? pw.SizedBox(height: size * 1.15)
            : pw.SizedBox(
                width: double.infinity,
                child: pw.RichText(
                  text: pw.TextSpan(
                    children: [if (para.first > 0) pw.WidgetSpan(child: pw.SizedBox(width: para.first)), ...parts],
                    style: style.copyWith(lineSpacing: lineSpacing),
                  ),
                  textAlign: align,
                  overflow: pw.TextOverflow.span,
                ),
              ),
      );
    }
    return pw.Container(
      margin: pw.EdgeInsets.only(top: math.min(para.before, 48), bottom: math.min(para.after, 48)),
      padding: pw.EdgeInsets.only(top: para.borderTop == null ? 0 : 2, bottom: para.borderBottom == null ? 0 : 3),
      decoration: pw.BoxDecoration(
        color: para.shade,
        border: pw.Border(
          top: para.borderTop == null ? pw.BorderSide.none : pw.BorderSide(color: para.borderTop!, width: 0.75),
          bottom: para.borderBottom == null ? pw.BorderSide.none : pw.BorderSide(color: para.borderBottom!, width: 0.75),
        ),
      ),
      child: body,
    );
  }

  late final List<pw.Widget> Function(XmlElement e, double maxW, {bool inCell}) blocks;

  pw.Widget table(XmlElement t, double maxW) {
    final tblGrid = _kid(t, 'tblGrid');
    final grid = [if (tblGrid != null) for (final g in _kids(tblGrid, 'gridCol')) _num(_val(g, 'w')) ?? 0];
    final total = grid.fold(0.0, (a, b) => a + b);
    final widths = total > 0 ? [for (final g in grid) g / total * maxW] : <double>[];
    final tblPr = _kid(t, 'tblPr');
    final borders = _kid(tblPr, 'tblBorders');
    final tStyle = _val(_kid(tblPr, 'tblStyle')) ?? '';
    final noBorder = borders != null && borders.childElements.every((b) => const {'nil', 'none'}.contains(_val(b)));
    final drawBorder = !noBorder && (borders != null || tStyle.isNotEmpty);
    final rows = <pw.TableRow>[];
    var cols = 0;
    for (final tr in _kids(t, 'tr')) {
      final cells = <pw.Widget>[];
      var col = 0;
      for (final tc in _kids(tr, 'tc')) {
        final tcPr = _kid(tc, 'tcPr');
        final span = int.tryParse(_val(_kid(tcPr, 'gridSpan')) ?? '1') ?? 1;
        final w = widths.length >= col + span ? widths.sublist(col, col + span).fold(0.0, (a, b) => a + b) : maxW / 3;
        final fill = _hex(_val(_kid(tcPr, 'shd'), 'fill'));
        final merged = _kid(tcPr, 'vMerge') != null && _val(_kid(tcPr, 'vMerge')) != 'restart';
        final inner = merged ? <pw.Widget>[] : blocks(tc, math.max(20, w - 8), inCell: true);
        final cell = pw.Container(
          color: fill,
          padding: const pw.EdgeInsets.fromLTRB(4, 3, 4, 3),
          child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.stretch, children: inner),
        );
        // Birleşik hücre: kapladığı sütunlar kadar boş hücre eklenir.
        cells.add(cell);
        for (var k = 1; k < span; k++) {
          cells.add(pw.Container(color: fill));
        }
        col += span;
      }
      cols = math.max(cols, col);
      rows.add(pw.TableRow(children: cells, verticalAlignment: pw.TableCellVerticalAlignment.full));
    }
    for (final r in rows) {
      while (r.children.length < cols) {
        r.children.add(pw.SizedBox());
      }
    }
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 8),
      child: pw.Table(
        border: drawBorder ? pw.TableBorder.all(color: PdfColors.grey700, width: 0.5) : null,
        columnWidths: {for (var k = 0; k < cols; k++) k: k < widths.length ? pw.FixedColumnWidth(widths[k]) : const pw.FlexColumnWidth()},
        children: rows,
      ),
    );
  }

  List<pw.Widget> blocksImpl(XmlElement e, double maxW, {bool inCell = false}) {
    final out = <pw.Widget>[];
    final kids = e.childElements.toList();
    String? styleAt(int k) {
      if (k < 0 || k >= kids.length || kids[k].name.local != 'p') return null;
      return _val(_kid(_kid(kids[k], 'pPr'), 'pStyle')) ?? defaultParaStyle;
    }

    for (final (k, c) in kids.indexed) {
      switch (c.name.local) {
        case 'p':
          pageBreak[0] = false;
          final w = paragraph(c, maxW, prevStyle: styleAt(k - 1), nextStyle: styleAt(k + 1), inCell: inCell);
          final pbBefore = _on(_kid(_kid(c, 'pPr'), 'pageBreakBefore'));
          if (pbBefore) out.add(pw.NewPage());
          out.add(w);
          if (pageBreak[0]) out.add(pw.NewPage());
        case 'tbl':
          out.add(table(c, maxW));
        case 'sdt' || 'sdtContent' || 'customXml' || 'ins':
          out.addAll(blocksImpl(c, maxW, inCell: inCell));
      }
    }
    return out;
  }

  blocks = blocksImpl;
  final body = _kid(doc.rootElement, 'body') ?? doc.rootElement;
  final content = blocksImpl(body, contentW);

  final pdf = pw.Document(theme: theme);
  pdf.addPage(pw.MultiPage(pageFormat: format, maxPages: 400, build: (_) => content.isEmpty ? [pw.SizedBox()] : content));
  return pdf.save();
}


String _roman(int n) {
  const v = [1000, 900, 500, 400, 100, 90, 50, 40, 10, 9, 5, 4, 1];
  const s = ['M', 'CM', 'D', 'CD', 'C', 'XC', 'L', 'XL', 'X', 'IX', 'V', 'IV', 'I'];
  final b = StringBuffer();
  for (var k = 0; k < v.length; k++) {
    while (n >= v[k]) {
      b.write(s[k]);
      n -= v[k];
    }
  }
  return b.toString();
}

// ———————————————————————————————————————————————————————————— Tablo dosyası

Future<Uint8List> sheetsToPdf(Uint8List bytes, String fileName) async {
  final sheets = spreadsheetSheets(bytes, fileName);
  if (sheets == null) throw const FormatException('tablo değil');
  final theme = await pdfTheme('arial');
  final pdf = pw.Document(theme: theme);
  const grid = PdfColor.fromInt(0xFFBFC5CE);
  const head = PdfColor.fromInt(0xFFF1F3F6);
  for (final (name, raw) in sheets) {
    // Sondaki boş satır ve sütunlar atılır.
    final rows = [for (final r in raw) r];
    while (rows.isNotEmpty && rows.last.every((c) => c.trim().isEmpty)) {
      rows.removeLast();
    }
    var cols = 0;
    for (final r in rows) {
      for (var k = r.length - 1; k >= 0; k--) {
        if (r[k].trim().isNotEmpty) {
          cols = math.max(cols, k + 1);
          break;
        }
      }
    }
    if (rows.isEmpty || cols == 0) continue;
    // Sütun genişliği en uzun yazıya göre (sınırlı).
    final lens = List<double>.filled(cols, 3);
    for (final r in rows) {
      for (var k = 0; k < cols && k < r.length; k++) {
        lens[k] = math.max(lens[k], math.min(40, r[k].length.toDouble()));
      }
    }
    final totalLen = lens.fold(0.0, (a, b) => a + b) + 3;
    final format = totalLen > 95 ? PdfPageFormat.a4.landscape : PdfPageFormat.a4;
    final fmt = format.copyWith(marginLeft: 28, marginRight: 28, marginTop: 32, marginBottom: 32);
    final fs = (fmt.availableWidth / (totalLen * 0.56)).clamp(6.0, 10.0);
    String colName(int k) {
      var s = '';
      for (var n = k + 1; n > 0; n = (n - 1) ~/ 26) {
        s = String.fromCharCode(65 + (n - 1) % 26) + s;
      }
      return s;
    }

    pw.Widget cell(String t, {bool header = false, bool number = false}) => pw.Padding(
          padding: const pw.EdgeInsets.symmetric(horizontal: 3, vertical: 2),
          child: pw.Text(t,
              textAlign: number ? pw.TextAlign.right : (header ? pw.TextAlign.center : pw.TextAlign.left),
              style: pw.TextStyle(fontSize: fs, color: header ? PdfColors.grey700 : PdfColors.black)),
        );
    final isNum = RegExp(r'^-?[\d.,]+%?$');
    pdf.addPage(pw.MultiPage(
      pageFormat: fmt,
      maxPages: 400,
      header: (c) => pw.Padding(
        padding: const pw.EdgeInsets.only(bottom: 6),
        child: pw.Text(name.isEmpty ? fileName : name, style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold)),
      ),
      build: (_) => [
        pw.Table(
          border: pw.TableBorder.all(color: grid, width: 0.5),
          columnWidths: {
            0: const pw.FixedColumnWidth(22),
            for (var k = 0; k < cols; k++) k + 1: pw.FlexColumnWidth(lens[k]),
          },
          children: [
            pw.TableRow(
              repeat: true,
              decoration: const pw.BoxDecoration(color: head),
              children: [pw.SizedBox(), for (var k = 0; k < cols; k++) cell(colName(k), header: true)],
            ),
            for (final (i, r) in rows.indexed)
              pw.TableRow(children: [
                pw.Container(color: head, child: cell('${i + 1}', header: true)),
                for (var k = 0; k < cols; k++)
                  cell(k < r.length ? r[k] : '', number: k < r.length && isNum.hasMatch(r[k].trim())),
              ]),
          ],
        ),
      ],
    ));
  }
  if (pdf.document.pdfPageList.pages.isEmpty) {
    pdf.addPage(pw.Page(build: (_) => pw.Text(fileName)));
  }
  return pdf.save();
}
