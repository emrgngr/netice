import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../core/models.dart';
import '../core/result_codes.dart';
import '../l10n/l10n.dart';
import 'pdf_documents.dart' show pdfTheme;

const _ink = PdfColor.fromInt(0xFF0F1B3D);
const _green = PdfColor.fromInt(0xFF059669);
const _red = PdfColor.fromInt(0xFFDC2626);
const _muted = PdfColor.fromInt(0xFF6B7280);
const _line = PdfColor.fromInt(0xFFD5D0C4);
const _chip = PdfColor.fromInt(0xFFEFF2F7);

/// Telefonsuz dağıtımda bir öğrenci: kâğıttaki ad, kişisel kod ve sonuç
/// (Sonuçlarım karekoduyla aynı kısa veri; bkz. buildResultPayload).
class SlipItem {
  final Student student;
  final String code;
  final Map<String, Object?> data;
  const SlipItem(this.student, this.code, this.data);
}

String _num(Object? v) {
  if (v is! num) return '${v ?? ''}';
  final s = v == v.roundToDouble() ? v.toInt().toString() : v.toStringAsFixed(2).replaceFirst(RegExp(r'0$'), '');
  return const {'en', 'zh', 'ja', 'ko', 'hi'}.contains(L10n.code) ? s : s.replaceAll('.', ',');
}

pw.TextDirection get _dir => L10n.rtl ? pw.TextDirection.rtl : pw.TextDirection.ltr;

/// Sonucun PDF gövdesi (puan, kutucuklar, ders ders, kazanımlar, soru soru).
pw.Widget resultBodyPdf(Map<String, Object?> d, {double scale = 1}) {
  final s = scale;
  final tiles = <(String, String)>[
    if (d['lv'] is String) ('${d['lv']}', tr('Düzey')),
    if (d['dyb'] case [final c, final w, final b]) ...[('$c', tr('Doğru')), ('$w', tr('Yanlış')), ('$b', tr('Boş'))],
    if (d['nt'] is num) (_num(d['nt']), tr('Net')),
    if (d['wp'] is num) (_num(d['wp']), tr('Ağırlıklı puan')),
    if (d['r'] is num) ('${d['r']}${d['rn'] is num ? ' / ${d['rn']}' : ''}', tr('Sıra')),
    if (d['av'] is num) (_num(d['av']), tr('Sınıf ortalaması')),
  ];
  final sections = (d['ds'] as List?)?.whereType<List>().toList() ?? const [];
  final outcomes = (d['k'] as List?)?.whereType<List>().toList() ?? const [];
  final answers = (d['q'] as String?) ?? '';
  pw.Widget title(String t) => pw.Padding(
        padding: pw.EdgeInsets.only(top: 8 * s, bottom: 4 * s),
        child: pw.Text(t, style: pw.TextStyle(fontSize: 9 * s, fontWeight: pw.FontWeight.bold, color: _ink)),
      );
  return pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
    pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
      if (d['p'] is num)
        pw.Container(
          padding: pw.EdgeInsets.symmetric(horizontal: 10 * s, vertical: 6 * s),
          margin: pw.EdgeInsets.only(right: 8 * s),
          decoration: pw.BoxDecoration(color: _green, borderRadius: pw.BorderRadius.circular(6 * s)),
          // Yeşil zeminde yazı daima beyaz.
          child: pw.Column(children: [
            pw.Text(_num(d['p']),
                style: pw.TextStyle(fontSize: 20 * s, fontWeight: pw.FontWeight.bold, color: PdfColors.white)),
            pw.Text('${tr('Puan')}${d['m'] is num ? ' / ${_num(d['m'])}' : ''}',
                style: pw.TextStyle(fontSize: 7 * s, color: PdfColors.white)),
          ]),
        ),
      pw.Expanded(
        child: pw.Wrap(spacing: 4 * s, runSpacing: 4 * s, children: [
          for (final (v, l) in tiles)
            pw.Container(
              width: 62 * s,
              padding: pw.EdgeInsets.symmetric(horizontal: 5 * s, vertical: 3 * s),
              decoration: pw.BoxDecoration(color: _chip, borderRadius: pw.BorderRadius.circular(4 * s)),
              child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
                pw.Text(v, maxLines: 1, style: pw.TextStyle(fontSize: 10 * s, fontWeight: pw.FontWeight.bold, color: _ink)),
                pw.Text(l, maxLines: 1, style: pw.TextStyle(fontSize: 6 * s, color: _muted)),
              ]),
            ),
        ]),
      ),
    ]),
    if (sections.isNotEmpty) ...[
      title(tr('Ders ders sonuçlar')),
      pw.TableHelper.fromTextArray(
        headers: [tr('Ders'), tr('Doğru'), tr('Yanlış'), tr('Boş'), tr('Net')],
        data: [
          for (final r in sections) [for (var i = 0; i < 5; i++) i < r.length ? (i == 0 ? '${r[i]}' : _num(r[i])) : ''],
        ],
        headerStyle: pw.TextStyle(fontSize: 7 * s, fontWeight: pw.FontWeight.bold),
        cellStyle: pw.TextStyle(fontSize: 7 * s),
        cellAlignments: {for (var i = 1; i < 5; i++) i: pw.Alignment.centerRight},
        border: pw.TableBorder(horizontalInside: const pw.BorderSide(color: _line, width: 0.4)),
        cellPadding: pw.EdgeInsets.symmetric(horizontal: 3 * s, vertical: 1.5 * s),
      ),
    ],
    if (outcomes.isNotEmpty) ...[
      title(tr('Kazanım / konu başarısı')),
      for (final o in outcomes.take(10))
        if (o.length >= 2 && o[1] is num)
          pw.Padding(
            padding: pw.EdgeInsets.only(bottom: 2 * s),
            child: pw.Row(children: [
              pw.Expanded(flex: 3, child: pw.Text('${o[0]}', maxLines: 1, style: pw.TextStyle(fontSize: 7 * s))),
              pw.Expanded(
                flex: 2,
                child: pw.Stack(children: [
                  pw.Container(height: 4 * s, color: _chip),
                  pw.Container(
                      height: 4 * s,
                      width: 90 * s * ((o[1] as num) / 100).clamp(0, 1).toDouble(),
                      color: _green),
                ]),
              ),
              pw.SizedBox(width: 26 * s, child: pw.Text(tr('%{0}', [o[1]]), textAlign: pw.TextAlign.right, style: pw.TextStyle(fontSize: 7 * s))),
            ]),
          ),
    ],
    if (answers.isNotEmpty) ...[
      title(tr('Soru soru')),
      pw.Wrap(spacing: 2 * s, runSpacing: 2 * s, children: [
        for (var i = 0; i < answers.length; i++)
          () {
            final (bg, fg, mark) = switch (answers[i]) {
              '+' => (_green, PdfColors.white, '+'),
              '-' => (_red, PdfColors.white, '-'),
              'x' => (_line, _muted, 'x'),
              _ => (_chip, _ink, '0'),
            };
            return pw.Container(
              width: 15 * s,
              height: 15 * s,
              alignment: pw.Alignment.center,
              decoration: pw.BoxDecoration(color: bg, borderRadius: pw.BorderRadius.circular(2.5 * s)),
              child: pw.Column(mainAxisAlignment: pw.MainAxisAlignment.center, children: [
                pw.Text('${i + 1}', style: pw.TextStyle(fontSize: 4.5 * s, color: fg)),
                pw.Text(mark, style: pw.TextStyle(fontSize: 6 * s, fontWeight: pw.FontWeight.bold, color: fg)),
              ]),
            );
          }(),
      ]),
      pw.SizedBox(height: 2 * s),
      pw.Text(tr('+ doğru, - yanlış, 0 boş, x iptal'), style: pw.TextStyle(fontSize: 6 * s, color: _muted)),
    ],
    if (d['msg'] is String) ...[
      title(tr('Eğitmeninizin notu')),
      pw.Text('${d['msg']}', style: pw.TextStyle(fontSize: 8 * s)),
    ],
  ]);
}

/// Kapalı sonuç fişi: A4 üç parça. Üst parça (ad) dışta kalır; alt parça
/// yukarı katlanınca ortadaki sonucu kapatır ve desenli yüzü sonucun
/// arkadan okunmasını zorlaştırır. Zımba/yapıştırma yerleri işaretlidir.
Future<Uint8List> buildSealedSlipsPdf({
  required Exam exam,
  required List<SlipItem> items,
  required SchoolInfo school,
  bool showCode = true,
}) async {
  final theme = await pdfTheme(school.fontFamily);
  final doc = pw.Document(theme: theme, title: tr('{0} kapalı sonuç fişleri', [exam.name]), author: tr('Netice'));
  const mm = PdfPageFormat.mm;
  const third = 99 * mm;
  pw.Widget fold(String text) => pw.Row(children: [
        pw.Expanded(child: pw.Divider(color: _muted, thickness: 0.6, borderStyle: pw.BorderStyle.dashed)),
        pw.Padding(padding: const pw.EdgeInsets.symmetric(horizontal: 6), child: pw.Text(text, style: const pw.TextStyle(fontSize: 6.5, color: _muted))),
        pw.Expanded(child: pw.Divider(color: _muted, thickness: 0.6, borderStyle: pw.BorderStyle.dashed)),
      ]);
  for (final it in items) {
    final s = it.student;
    doc.addPage(pw.Page(
      textDirection: _dir,
      pageFormat: PdfPageFormat.a4,
      margin: pw.EdgeInsets.zero,
      build: (_) => pw.Column(children: [
        // 1. Dışta kalan parça: alıcı.
        pw.Container(
          height: third,
          padding: const pw.EdgeInsets.fromLTRB(40, 34, 40, 16),
          child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
            pw.Text(school.name, style: const pw.TextStyle(fontSize: 9, color: _muted)),
            pw.SizedBox(height: 18),
            pw.Text(tr('KİŞİYE ÖZEL'), style: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold, color: _red, letterSpacing: 2)),
            pw.SizedBox(height: 4),
            pw.Text(s.fullName, style: pw.TextStyle(fontSize: 22, fontWeight: pw.FontWeight.bold, color: _ink)),
            pw.Text([if (s.className.isNotEmpty) s.className, if (s.number.isNotEmpty) s.number].join(' · '),
                style: const pw.TextStyle(fontSize: 11, color: _muted)),
            pw.Spacer(),
            pw.Text(tr('{0} sınav sonucu. Fişi yalnız sahibi açsın; katlı ve kapalı olarak teslim edin.', [exam.name]),
                style: const pw.TextStyle(fontSize: 8.5, color: _muted)),
          ]),
        ),
        fold(tr('1. katlama çizgisi')),
        // 2. Sonuç (içeride kalır).
        pw.Container(
          height: third - 10,
          padding: const pw.EdgeInsets.fromLTRB(40, 10, 40, 6),
          child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
            pw.Row(children: [
              pw.Expanded(
                child: pw.Text('${exam.name} · ${L10n.date(exam.date)}',
                    maxLines: 1, style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold, color: _ink)),
              ),
              if (showCode)
                pw.Text('${tr('Sonuç kodu')}: ${ResultCodes.pretty(it.code)}',
                    style: const pw.TextStyle(fontSize: 8, color: _muted, letterSpacing: 0.6)),
            ]),
            pw.SizedBox(height: 4),
            pw.Expanded(child: pw.ClipRect(child: resultBodyPdf(it.data, scale: 1))),
          ]),
        ),
        fold(tr('2. katlama çizgisi: alt parçayı yukarı katlayıp kenarlardan yapıştırın')),
        // 3. Örtü parçası: yoğun desen.
        pw.Expanded(
          child: pw.Stack(children: [
            pw.Positioned.fill(
              child: pw.CustomPaint(painter: (g, size) {
                g.setStrokeColor(const PdfColor.fromInt(0xFFB8C0D0));
                g.setLineWidth(0.9);
                for (var x = -size.y; x < size.x; x += 3.2) {
                  g.moveTo(x, 0);
                  g.lineTo(x + size.y, size.y);
                }
                for (var x = 0.0; x < size.x + size.y; x += 3.2) {
                  g.moveTo(x, 0);
                  g.lineTo(x - size.y, size.y);
                }
                g.strokePath();
              }),
            ),
            pw.Center(
              child: pw.Container(
                color: PdfColors.white,
                padding: const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                child: pw.Text(tr('Bu parça sonucu kapatır'), style: const pw.TextStyle(fontSize: 8, color: _muted)),
              ),
            ),
          ]),
        ),
      ]),
    ));
  }
  if (items.isEmpty) doc.addPage(pw.Page(build: (_) => pw.Center(child: pw.Text(tr('Henüz okunan kâğıt yok.')))));
  return doc.save();
}

/// Adsız kodlu ilan listesi: panoya asılır ya da projeksiyonda gösterilir.
/// Yalnız kodun son 4 karakteri görünür.
Future<Uint8List> buildCodedListPdf({
  required Exam exam,
  required List<SlipItem> items,
  required SchoolInfo school,
  bool landscape = false,
}) async {
  final theme = await pdfTheme(school.fontFamily);
  final doc = pw.Document(theme: theme, title: tr('{0} kodlu sonuç listesi', [exam.name]), author: tr('Netice'));
  final sorted = [...items]..sort((a, b) => ResultCodes.tail(a.code).compareTo(ResultCodes.tail(b.code)));
  final d0 = items.isEmpty ? const <String, Object?>{} : items.first.data;
  final hasScore = d0['p'] is num, hasCounts = d0['dyb'] is List, hasNet = d0['nt'] is num, hasLevel = d0['lv'] is String;
  doc.addPage(pw.MultiPage(
    textDirection: _dir,
    pageFormat: landscape ? PdfPageFormat.a4.landscape : PdfPageFormat.a4,
    margin: const pw.EdgeInsets.all(32),
    header: (_) => pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
      pw.Text(school.name, style: const pw.TextStyle(fontSize: 9, color: _muted)),
      pw.Text(tr('{0} sonuçları', [exam.name]), style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold, color: _ink)),
      pw.Text('${exam.className} · ${L10n.date(exam.date)}', style: const pw.TextStyle(fontSize: 10, color: _muted)),
      pw.SizedBox(height: 4),
      pw.Text(tr('Listede ad yoktur. Kendi sonucunuzu sonuç kodunuzun son 4 karakteriyle bulun.'),
          style: const pw.TextStyle(fontSize: 9, color: _muted)),
      pw.SizedBox(height: 10),
    ]),
    build: (_) => [
      pw.TableHelper.fromTextArray(
        headers: [
          tr('Kod'),
          if (hasScore) tr('Puan'),
          if (hasCounts) ...[tr('Doğru'), tr('Yanlış'), tr('Boş')],
          if (hasNet) tr('Net'),
          if (hasLevel) tr('Düzey'),
        ],
        data: [
          for (final it in sorted)
            [
              '•••• ${ResultCodes.tail(it.code)}',
              if (hasScore) _num(it.data['p']),
              if (hasCounts) ...[for (final v in (it.data['dyb'] as List? ?? const ['', '', ''])) '$v'],
              if (hasNet) _num(it.data['nt']),
              if (hasLevel) '${it.data['lv'] ?? ''}',
            ],
        ],
        headerStyle: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold, color: PdfColors.white),
        headerDecoration: const pw.BoxDecoration(color: _green),
        cellStyle: const pw.TextStyle(fontSize: 11),
        oddRowDecoration: const pw.BoxDecoration(color: _chip),
        cellAlignment: pw.Alignment.center,
        border: null,
        cellPadding: const pw.EdgeInsets.symmetric(horizontal: 6, vertical: 5),
      ),
    ],
  ));
  return doc.save();
}

/// Kod kartları: öğrenciye elden verilen küçük kartlar (A4'te 3 × 8).
Future<Uint8List> buildCodeCardsPdf({
  required Exam exam,
  required List<SlipItem> items,
  required SchoolInfo school,
}) async {
  final theme = await pdfTheme(school.fontFamily);
  final doc = pw.Document(theme: theme, title: tr('{0} sonuç kodları', [exam.name]), author: tr('Netice'));
  const mm = PdfPageFormat.mm;
  const per = 24;
  for (var p = 0; p < items.length; p += per) {
    final page = items.skip(p).take(per).toList();
    doc.addPage(pw.Page(
      textDirection: _dir,
      pageFormat: PdfPageFormat.a4,
      margin: pw.EdgeInsets.zero,
      build: (_) => pw.Column(children: [
        for (var r = 0; r < (page.length / 3).ceil(); r++)
          pw.Row(children: [
            for (final it in page.skip(r * 3).take(3))
              pw.Container(
                width: 70 * mm,
                // 8 × 37,125 mm sayfayı tam doldurur; son satır taşıp kaybolmasın.
                height: 37.125 * mm - 1,
                padding: const pw.EdgeInsets.fromLTRB(10, 8, 10, 6),
                decoration: const pw.BoxDecoration(
                  border: pw.Border(
                    right: pw.BorderSide(color: _line, width: 0.5, style: pw.BorderStyle.dashed),
                    bottom: pw.BorderSide(color: _line, width: 0.5, style: pw.BorderStyle.dashed),
                  ),
                ),
                child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
                  pw.Text(it.student.fullName,
                      maxLines: 1, style: pw.TextStyle(fontSize: 9.5, fontWeight: pw.FontWeight.bold, color: _ink)),
                  pw.Text('${exam.name} · ${L10n.date(exam.date)}', maxLines: 1, style: const pw.TextStyle(fontSize: 6.5, color: _muted)),
                  pw.Spacer(),
                  pw.Text(tr('Sonuç kodu'), style: const pw.TextStyle(fontSize: 6.5, color: _muted)),
                  pw.Text(ResultCodes.pretty(it.code),
                      style: pw.TextStyle(fontSize: 17, fontWeight: pw.FontWeight.bold, color: _ink, letterSpacing: 1.5)),
                  pw.SizedBox(height: 2),
                  pw.Text(tr('Sonuç köşesinde ya da akıllı tahtada bu kodu yazın. Kimseyle paylaşmayın.'),
                      style: const pw.TextStyle(fontSize: 5.8, color: _muted)),
                ]),
              ),
          ]),
      ]),
    ));
  }
  if (items.isEmpty) doc.addPage(pw.Page(build: (_) => pw.Center(child: pw.Text(tr('Henüz okunan kâğıt yok.')))));
  return doc.save();
}
