// Konu özetleri ve hap bilgilerden çalışma föyü PDF'i. Sınav analizinde
// zayıf konular için de kullanılır ("Çalışılması gereken konular").

import 'dart:math' as math;
import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../bank/bank_models.dart';
import '../bank/note_outline.dart';
import '../core/models.dart';
import '../l10n/l10n.dart';
import 'brand_footer.dart';
import 'pdf_documents.dart' show pdfTheme;

const _ink = PdfColor.fromInt(0xFF0F1B3D);
const _emerald = PdfColor.fromInt(0xFF10B981);
const _amber = PdfColor.fromInt(0xFFF59E0B);
const _muted = PdfColor.fromInt(0xFF6B7280);

/// Çalışma föyü ayarları (Çalışma föyü ekranında seçilir).
class WorksheetOptions {
  /// Yazı boyutu çarpanı (0.85 küçük, 1 normal, 1.2 büyük).
  final double scale;

  /// Notlardaki görseller föye girsin mi?
  final bool images;

  /// Her notun altına çizgili "Notlarım" alanı.
  final int noteLines;

  const WorksheetOptions({this.scale = 1, this.images = true, this.noteLines = 0});
}

/// Föydeki bir bölüm: başlık (ör. zayıf konu) ve notları.
class NotesSection {
  final String title;
  final String? subtitle;
  final List<BankNote> notes;
  const NotesSection(this.title, this.notes, {this.subtitle});
}

Future<Uint8List> buildNotesPdf({
  required String title,
  String? subtitle,
  required SchoolInfo school,
  required List<NotesSection> sections,
  required Uint8List? Function(String? id) image,
  WorksheetOptions options = const WorksheetOptions(),
}) async {
  final theme = await pdfTheme(school.fontFamily);
  final doc = pw.Document(title: title, author: 'Netice', theme: theme);
  final k = options.scale;
  final dir = L10n.rtl ? pw.TextDirection.rtl : pw.TextDirection.ltr;

  // Not kartı tek parça (Container) olursa bir sayfadan uzun notlar
  // sığmaz ve föy hiç oluşmaz. Kart satır satır parçalara bölünür; her
  // parça aynı zemin ve sol çizgiyle çizilir, MultiPage sayfa arasında böler.
  List<pw.Widget> note(BankNote n) {
    final tip = n.kind == NoteKind.tip;
    final color = tip ? _amber : _emerald;
    final bg = tip ? const PdfColor.fromInt(0xFFFFFBEB) : const PdfColor.fromInt(0xFFF0FDF7);
    final imgs = options.images ? [for (final id in n.imageIds) image(id)].whereType<Uint8List>().toList() : const <Uint8List>[];
    // Tam genişlik: zemin rengi ve sol çizgi her satırda aynı hizada olsun.
    pw.Widget part(pw.Widget child, {double top = 0, double bottom = 0}) => pw.Container(
          width: double.infinity,
          padding: pw.EdgeInsets.fromLTRB(12, top, 12, bottom),
          decoration: pw.BoxDecoration(color: bg, border: pw.Border(left: pw.BorderSide(color: color, width: 3))),
          child: child,
        );
    final parts = <pw.Widget>[
      part(
        top: 9,
        bottom: 2,
        pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
          pw.Row(children: [
            pw.Container(
              padding: const pw.EdgeInsets.symmetric(horizontal: 5, vertical: 1.5),
              decoration: pw.BoxDecoration(color: color, borderRadius: pw.BorderRadius.circular(6)),
              child: pw.Text(SchoolInfo.upper(n.kind.label), style: const pw.TextStyle(fontSize: 6.5, color: PdfColors.white)),
            ),
            pw.SizedBox(width: 6),
            pw.Expanded(child: pw.Text(n.displayTitle, style: pw.TextStyle(fontSize: 11 * k, fontWeight: pw.FontWeight.bold, color: _ink))),
          ]),
          if (n.topicLabel.isNotEmpty && n.topicLabel != n.displayTitle)
            pw.Padding(
              padding: const pw.EdgeInsets.only(top: 2),
              child: pw.Text([n.subject, n.grade, n.topicLabel].where((s) => s.trim().isNotEmpty).toSet().join(' · '),
                  style: pw.TextStyle(fontSize: 8 * k, color: _muted)),
            ),
        ]),
      ),
    ];
    // Gövde bir kez kırpılır: her satırda yeniden kırpmak (eski kod) uzun
    // notlarda (kanun metni vb.) her satır için metnin tamamını kopyalıyor,
    // föy dakikalarca donup bellek tükeniyordu.
    final body = n.body.replaceAll('\r\n', '\n').replaceAll('\r', '\n').trim();
    final bodyStyle = pw.TextStyle(fontSize: 9.5 * k, color: _ink, lineSpacing: 2 * k);
    var first = true;
    var blank = false;
    if (body.isNotEmpty) {
      for (final raw in body.split('\n')) {
        final t = raw.trimRight();
        if (t.trim().isEmpty) {
          // Art arda boş satırlar tek boşluk olsun (PDF'ten alınmış metinler).
          if (!blank) parts.add(part(pw.SizedBox(height: 6 * k)));
          blank = true;
          continue;
        }
        blank = false;
        for (final piece in splitLongLine(t)) {
          parts.add(part(top: first ? 3 : 0, pw.Text(piece, style: bodyStyle)));
          first = false;
        }
      }
    }
    for (final b in imgs) {
      final img = pw.MemoryImage(b);
      final w = math.min(480.0, (img.width ?? 600) * 0.55);
      parts.add(part(
        top: 6,
        // Uzun görseller sayfaya sığsın.
        pw.ConstrainedBox(
          constraints: pw.BoxConstraints(maxWidth: w, maxHeight: 600),
          child: pw.Image(img, fit: pw.BoxFit.contain, alignment: pw.Alignment.centerLeft),
        ),
      ));
    }
    parts.add(part(pw.SizedBox(height: 8)));
    parts.addAll(noteLines(options.noteLines));
    parts.add(pw.SizedBox(height: 10));
    return parts;
  }

  doc.addPage(pw.MultiPage(
    pageFormat: PdfPageFormat.a4,
    margin: const pw.EdgeInsets.fromLTRB(36, 32, 36, 30),
    textDirection: dir,
    header: (c) => c.pageNumber == 1
        ? pw.SizedBox()
        : pw.Padding(
            padding: const pw.EdgeInsets.only(bottom: 8),
            child: pw.Text(title, style: const pw.TextStyle(fontSize: 8, color: _muted)),
          ),
    footer: (c) => pw.Column(children: [
      pw.Row(children: [
        pw.Text(school.name.trim(), style: const pw.TextStyle(fontSize: 7.5, color: _muted)),
        pw.Spacer(),
        pw.Text('${c.pageNumber} / ${c.pagesCount}', style: const pw.TextStyle(fontSize: 7.5, color: _muted)),
      ]),
      pw.SizedBox(height: 3),
      brandStrip(ctx: c),
    ]),
    build: (c) => [
      pw.Container(
        padding: const pw.EdgeInsets.fromLTRB(16, 14, 16, 14),
        decoration: pw.BoxDecoration(color: _ink, borderRadius: pw.BorderRadius.circular(8)),
        child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
          pw.Text(title, style: pw.TextStyle(fontSize: 17, fontWeight: pw.FontWeight.bold, color: PdfColors.white)),
          if (subtitle != null && subtitle.trim().isNotEmpty)
            pw.Padding(
              padding: const pw.EdgeInsets.only(top: 3),
              child: pw.Text(subtitle, style: const pw.TextStyle(fontSize: 9.5, color: PdfColor.fromInt(0xFFB8C2DC))),
            ),
        ]),
      ),
      pw.SizedBox(height: 14),
      for (final s in sections) ...[
        if (s.title.isNotEmpty)
          pw.Padding(
            padding: const pw.EdgeInsets.only(top: 4, bottom: 6),
            child: pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.end, children: [
              pw.Expanded(child: pw.Text(s.title, style: pw.TextStyle(fontSize: 13, fontWeight: pw.FontWeight.bold, color: _ink))),
              if (s.subtitle != null) pw.Text(s.subtitle!, style: const pw.TextStyle(fontSize: 9, color: _muted)),
            ]),
          ),
        if (s.notes.isEmpty)
          pw.Padding(
            padding: const pw.EdgeInsets.only(bottom: 10),
            child: pw.Text(tr('Bu konu için henüz not eklenmemiş. Ders kitabındaki ilgili bölümü tekrar edin.'),
                style: const pw.TextStyle(fontSize: 9, color: _muted)),
          ),
        for (final n in s.notes) ...note(n),
      ],
    ],
  ));
  return doc.save();
}

/// Notun altındaki çizgili "Notlarım" alanı (satır satır; sayfa sonunda bölünür).
List<pw.Widget> noteLines(int count) => [
      if (count > 0)
        pw.Padding(
          padding: const pw.EdgeInsets.only(top: 6, bottom: 2),
          child: pw.Text(tr('Notlarım'), style: pw.TextStyle(fontSize: 8.5, fontWeight: pw.FontWeight.bold, color: _muted)),
        ),
      for (var i = 0; i < count; i++)
        pw.Container(
          height: 20,
          decoration: const pw.BoxDecoration(border: pw.Border(bottom: pw.BorderSide(color: PdfColor.fromInt(0xFFCBD5E1), width: 0.6))),
        ),
    ];

/// Tek notun belge PDF'i: başlık, hazırlayan, bölümler, kaynakça ve
/// "© yıl Ad Soyad". Uzun notlar sayfalara bölünür (paragraf paragraf).
Future<Uint8List> buildNoteDocumentPdf({
  required BankNote note,
  required SchoolInfo school,
  required Uint8List? Function(String? id) image,
  DateTime? now,
  WorksheetOptions options = const WorksheetOptions(),
}) async {
  final k = options.scale;
  final theme = await pdfTheme(school.fontFamily);
  final author = note.author.trim();
  final doc = pw.Document(title: note.displayTitle, author: author.isEmpty ? 'Netice' : author, theme: theme);
  final dir = L10n.rtl ? pw.TextDirection.rtl : pw.TextDirection.ltr;
  final copy = copyrightLine(author, now);
  final meta = [note.subject, note.grade, note.topicLabel].where((s) => s.trim().isNotEmpty).toSet().join(' · ');
  final headings = {for (final h in noteHeadingsOf(note.body)) h};

  final body = <pw.Widget>[];
  for (final para in note.body.replaceAll('\r\n', '\n').replaceAll('\r', '\n').trim().split(RegExp(r'\n\s*\n'))) {
    final lines = [for (final l in para.split('\n')) if (l.trim().isNotEmpty) ...splitLongLine(l)];
    for (final l in lines) {
      final s = l.trim();
      if (headings.contains(s)) {
        body.add(pw.Padding(
          padding: const pw.EdgeInsets.only(top: 10, bottom: 4),
          child: pw.Text(s, style: pw.TextStyle(fontSize: 12.5 * k, fontWeight: pw.FontWeight.bold, color: _ink)),
        ));
      } else if (s.startsWith('• ') || s.startsWith('- ')) {
        body.add(pw.Padding(
          padding: const pw.EdgeInsets.only(left: 10, bottom: 2),
          child: pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
            pw.Text('•  ', style: pw.TextStyle(fontSize: 10 * k, color: _emerald)),
            pw.Expanded(child: pw.Text(s.substring(2).trim(), style: pw.TextStyle(fontSize: 10 * k, color: _ink, lineSpacing: 2 * k))),
          ]),
        ));
      } else {
        body.add(pw.Padding(
          padding: const pw.EdgeInsets.only(bottom: 3),
          child: pw.Text(s, style: pw.TextStyle(fontSize: 10 * k, color: _ink, lineSpacing: 2 * k)),
        ));
      }
    }
    body.add(pw.SizedBox(height: 4));
  }
  final imgs = options.images ? [for (final id in note.imageIds) image(id)].whereType<Uint8List>().toList() : const <Uint8List>[];
  final bib = bibliography(note.refs, note.citation);

  doc.addPage(pw.MultiPage(
    pageFormat: PdfPageFormat.a4,
    margin: const pw.EdgeInsets.fromLTRB(42, 36, 42, 30),
    textDirection: dir,
    header: (c) => c.pageNumber == 1
        ? pw.SizedBox()
        : pw.Padding(
            padding: const pw.EdgeInsets.only(bottom: 8),
            child: pw.Row(children: [
              pw.Expanded(child: pw.Text(note.displayTitle, style: const pw.TextStyle(fontSize: 8, color: _muted))),
              if (author.isNotEmpty) pw.Text(author, style: const pw.TextStyle(fontSize: 8, color: _muted)),
            ]),
          ),
    footer: (c) => pw.Column(children: [
      pw.Row(children: [
        pw.Text(copy.isNotEmpty ? copy : school.name.trim(), style: const pw.TextStyle(fontSize: 7.5, color: _muted)),
        pw.Spacer(),
        pw.Text('${c.pageNumber} / ${c.pagesCount}', style: const pw.TextStyle(fontSize: 7.5, color: _muted)),
      ]),
      pw.SizedBox(height: 3),
      brandStrip(ctx: c),
    ]),
    build: (c) => [
      pw.Container(
        padding: const pw.EdgeInsets.fromLTRB(18, 16, 18, 16),
        decoration: pw.BoxDecoration(color: _ink, borderRadius: pw.BorderRadius.circular(8)),
        child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
          if (meta.isNotEmpty) pw.Text(meta, style: const pw.TextStyle(fontSize: 9, color: PdfColor.fromInt(0xFFB8C2DC))),
          pw.SizedBox(height: 3),
          pw.Text(note.displayTitle, style: pw.TextStyle(fontSize: 19, fontWeight: pw.FontWeight.bold, color: PdfColors.white)),
          if (author.isNotEmpty)
            pw.Padding(
              padding: const pw.EdgeInsets.only(top: 6),
              child: pw.Text(tr('Hazırlayan: {0}', [author]), style: const pw.TextStyle(fontSize: 10.5, color: PdfColors.white)),
            ),
          if (school.name.trim().isNotEmpty)
            pw.Text(school.name.trim(), style: const pw.TextStyle(fontSize: 9, color: PdfColor.fromInt(0xFFB8C2DC))),
        ]),
      ),
      pw.SizedBox(height: 14),
      ...body,
      for (final b in imgs)
        pw.Padding(
          padding: const pw.EdgeInsets.only(top: 6),
          child: () {
            final img = pw.MemoryImage(b);
            final w = math.min(480.0, (img.width ?? 600) * 0.55);
            return pw.ConstrainedBox(
              constraints: pw.BoxConstraints(maxWidth: w, maxHeight: 600),
              child: pw.Image(img, fit: pw.BoxFit.contain, alignment: pw.Alignment.centerLeft),
            );
          }(),
        ),
      if (bib.isNotEmpty) ...[
        pw.Padding(
          padding: const pw.EdgeInsets.only(top: 14, bottom: 6),
          child: pw.Text('${tr('Kaynakça')} (${note.citation.label})', style: pw.TextStyle(fontSize: 12.5, fontWeight: pw.FontWeight.bold, color: _ink)),
        ),
        for (final line in bib)
          pw.Padding(
            padding: const pw.EdgeInsets.only(bottom: 4, left: 14),
            child: pw.Text(line, style: const pw.TextStyle(fontSize: 9, color: _ink, lineSpacing: 1.5)),
          ),
      ],
      ...noteLines(options.noteLines),
      if (copy.isNotEmpty)
        pw.Padding(
          padding: const pw.EdgeInsets.only(top: 16),
          child: pw.Text(tr('{0}. Bu not öğretmenin izniyle çoğaltılabilir.', [copy]), style: const pw.TextStyle(fontSize: 8.5, color: _muted)),
        ),
    ],
  ));
  return doc.save();
}

/// Not metnindeki başlık satırları (noteOutline ile aynı kural).
List<String> noteHeadingsOf(String body) => [for (final h in noteOutline(body)) h.title];

/// Bir sayfaya sığmayacak kadar uzun satırları (PDF'ten alınmış tek
/// paragraflık metinler) cümle sınırlarından parçalara böler; her parça
/// ayrı satır olarak basılır ve sayfa sonunda bölünebilir.
List<String> splitLongLine(String line, {int max = 1200}) {
  if (line.length <= max) return [line];
  final out = <String>[];
  var rest = line;
  while (rest.length > max) {
    var cut = -1;
    for (final sep in const ['. ', '! ', '? ', '; ', ', ', ' ']) {
      final i = rest.lastIndexOf(sep, max);
      if (i > max ~/ 3) {
        cut = i + sep.length;
        break;
      }
    }
    if (cut <= 0) cut = max;
    out.add(rest.substring(0, cut).trimRight());
    rest = rest.substring(cut).trimLeft();
  }
  if (rest.isNotEmpty) out.add(rest);
  return out;
}
