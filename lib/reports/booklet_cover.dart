// Soru kitapçığı kapak sayfası tasarımları (Kitapçık oluşturucu > Kapak sayfası).
//
// Her tasarım A4 tuvalde çizilir; A5 ve Letter kâğıtta sayfaya sığdırılır.
// Yeşil zeminde yazı ve simgeler daima beyazdır.

import 'dart:math' as math;

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../bank/bank_models.dart';
import '../core/models.dart';
import '../l10n/l10n.dart';
import 'kid_pdf.dart';

const _ink = PdfColor.fromInt(0xFF0F1B3D);
const _navy = PdfColor.fromInt(0xFF13254F);
const _emerald = PdfColor.fromInt(0xFF059669);
const _emeraldDeep = PdfColor.fromInt(0xFF047857);
const _gold = PdfColor.fromInt(0xFFB8893B);
const _goldSoft = PdfColor.fromInt(0xFFF6EEDD);
const _muted = PdfColor.fromInt(0xFF6B7280);
const _soft = PdfColor.fromInt(0xFFF3F4F6);
const _line = PdfColor.fromInt(0xFFCBD0D8);
const _amber = PdfColor.fromInt(0xFFF59E0B);
const _white = PdfColors.white;

/// Kapakta gösterilecek her bilgi.
class CoverData {
  final CoverDesign design;
  final String title;
  final String subtitle;
  final List<String> letterhead;
  final String institution;
  final InstitutionType institutionType;
  final String academicYear;
  final DateTime date;
  final int durationMinutes;
  final int testCount;
  final int openCount;

  /// Kitapçık harfi (A–H); tek kitapçıkta null.
  final String? letter;
  final pw.ImageProvider? logo;
  final bool studentBox;
  final String groupLabel;
  final String teacher;
  final List<String> rules;

  /// Bölümler (ders adı, soru sayısı); tek derste boş.
  final List<(String, int)> sections;

  /// Klasik soruların puanları (üniversite tasarımındaki puan tablosu).
  final List<double> openPoints;
  final double totalScore;

  /// Başlıklarda kullanılacak tırnaklı (serif) yazı tipi; yoksa ana yazı tipi.
  final pw.Font? serif;

  const CoverData({
    required this.design,
    required this.title,
    this.subtitle = '',
    this.letterhead = const [],
    this.institution = '',
    this.institutionType = InstitutionType.school,
    this.academicYear = '',
    required this.date,
    this.durationMinutes = 0,
    this.testCount = 0,
    this.openCount = 0,
    this.letter,
    this.logo,
    this.studentBox = true,
    this.groupLabel = '',
    this.teacher = '',
    this.rules = const [],
    this.sections = const [],
    this.openPoints = const [],
    this.totalScore = 100,
    this.serif,
  });

  int get questionCount => testCount + openCount;
  String get group => groupLabel.trim().isNotEmpty ? groupLabel.trim() : tr('Sınıfı');
  String get shownTitle => title.trim().isEmpty ? tr('Sınav') : title.trim();
}

/// Kapaktaki kurallar: elle yazılmışsa onlar; yoksa yönergenin cümleleri ve
/// hazır kurallar.
List<String> coverRulesFor(BookletOptions o, {required int questionCount, required bool multi}) {
  final own = [for (final l in o.coverRules.split('\n')) if (l.trim().isNotEmpty) l.trim()];
  if (own.isNotEmpty) return own;
  if (o.coverDesign == CoverDesign.kids || o.kids) {
    return [
      tr('Her soruyu dikkatlice oku.'),
      tr('Doğru cevabın harfini yuvarlak içine al.'),
      tr('Emin olmadığın soruyu sona bırak.'),
      tr('Bitirince cevaplarını bir kez daha kontrol et.'),
    ];
  }
  final ins = o.instructions.trim();
  final fromInstructions = ins.isEmpty
      ? <String>[]
      : [for (final s in ins.split(RegExp(r'(?<=[.!?。])\s+'))) if (s.trim().isNotEmpty) s.trim()];
  return [
    if (fromInstructions.isNotEmpty) ...fromInstructions
    else ...[
      if (o.durationMinutes > 0) tr('Sınav süresi {0} dakikadır.', [o.durationMinutes]),
      tr('Bu kitapçıkta {0} soru vardır. Her sorunun yalnız bir doğru cevabı vardır.', [questionCount]),
      tr('Cevaplarınızı optik forma kurşun kalemle, daireyi tamamen doldurarak işaretleyiniz.'),
    ],
    if (multi) tr('Kitapçık türünüzü optik formdaki ilgili alana mutlaka işaretleyiniz.'),
    tr('Cep telefonu, hesap makinesi ve benzeri elektronik cihazlar sınav salonuna alınmaz.'),
    tr('Görevlilerin uyarılarına uyunuz; kopya girişiminde sınavınız geçersiz sayılır.'),
  ];
}

/// Kapak sayfası. Tasarım A4 ölçüsünde çizilir ve [format] sayfasına sığdırılır.
pw.Page bookletCoverPage(CoverData d, {required PdfPageFormat format, required pw.ThemeData theme, pw.TextDirection? dir}) {
  return pw.Page(
    pageTheme: pw.PageTheme(
      pageFormat: format.copyWith(marginLeft: 0, marginRight: 0, marginTop: 0, marginBottom: 0),
      margin: pw.EdgeInsets.zero,
      theme: theme,
      textDirection: dir ?? (L10n.rtl ? pw.TextDirection.rtl : pw.TextDirection.ltr),
    ),
    build: (c) {
      // pdf paketinde tek sayfaya sığmayan parçalar basılmaz. Uzun kural
      // listesi, çok ders ya da satırları yüksek yazılar (Arapça, Hintçe)
      // için tuval büyütülür, sonra sayfaya küçültülerek sığdırılır.
      final k = 1 +
          (L10n.rtl ? 0.24 : (L10n.code == 'hi' ? 0.14 : 0)) +
          math.max(0, d.rules.length - 6) * 0.05 +
          math.max(0, d.rules.fold(0, (a, r) => a + r.length) - 480) / 1500 +
          math.max(0, d.sections.length - 3) * 0.035;
      return pw.FittedBox(
        fit: pw.BoxFit.contain,
        child: pw.SizedBox(width: PdfPageFormat.a4.width * k, height: PdfPageFormat.a4.height * k, child: _CoverKit(d).build()),
      );
    },
  );
}

class _CoverKit {
  final CoverData d;
  _CoverKit(this.d);


  pw.Widget build() => switch (d.design) {
        CoverDesign.simple => official(),
        CoverDesign.official => official(),
        CoverDesign.modern => modern(),
        CoverDesign.center => center(),
        CoverDesign.academy => academy(),
        CoverDesign.university => university(),
        CoverDesign.kids => kids(),
      };

  String up(String s) => SchoolInfo.upper(s);

  pw.TextStyle serif(double size, {PdfColor color = _ink, bool bold = true, double spacing = 0}) => pw.TextStyle(
        font: L10n.rtl ? null : d.serif,
        fontSize: size,
        fontWeight: bold ? pw.FontWeight.bold : pw.FontWeight.normal,
        color: color,
        letterSpacing: spacing,
      );

  String get dateText => L10n.date(d.date);
  String get durationText => d.durationMinutes > 0 ? tr('{0} dk', [d.durationMinutes]) : '—';
  String get bookletWord => d.letter == null ? tr('SORU KİTAPÇIĞI') : tr('{0} KİTAPÇIĞI', [d.letter!]);

  List<(String, String)> get facts => [
        (tr('Tarih'), dateText),
        (tr('Süre'), durationText),
        (tr('Soru sayısı'), '${d.questionCount}'),
        if (d.letter != null) (tr('Kitapçık türü'), d.letter!),
      ];

  pw.Widget logoBox(double size, {PdfColor? background, bool circle = false, PdfColor border = _line}) {
    if (d.logo == null) return pw.SizedBox(width: 0, height: 0);
    return pw.Container(
      width: size,
      height: size,
      padding: pw.EdgeInsets.all(size * 0.08),
      decoration: pw.BoxDecoration(
        color: background,
        shape: circle ? pw.BoxShape.circle : pw.BoxShape.rectangle,
        borderRadius: circle ? null : pw.BorderRadius.circular(size * 0.16),
        border: pw.Border.all(color: border, width: 0.8),
      ),
      child: pw.ClipRRect(
        horizontalRadius: circle ? size / 2 : 0,
        verticalRadius: circle ? size / 2 : 0,
        child: pw.Image(d.logo!, fit: pw.BoxFit.contain),
      ),
    );
  }

  /// Logo yoksa çizilen amblem: halka, defne dalları ve yıldız.
  pw.Widget emblem(double size, PdfColor main, PdfColor accent) => pw.CustomPaint(
        size: PdfPoint(size, size),
        painter: (canvas, s) {
          final cx = s.x / 2, cy = s.y / 2, r = s.x / 2;
          canvas
            ..setStrokeColor(main)
            ..setLineWidth(r * 0.06)
            ..drawEllipse(cx, cy, r * 0.94, r * 0.94)
            ..strokePath()
            ..setLineWidth(r * 0.02)
            ..drawEllipse(cx, cy, r * 0.8, r * 0.8)
            ..strokePath();
          // Defne yaprakları
          canvas.setFillColor(accent);
          for (final deg in [195, 212, 229, 246, 263, 277, 294, 311, 328, 345]) {
            final a = deg * math.pi / 180;
            canvas
              ..drawEllipse(cx + math.cos(a) * r * 0.62, cy + math.sin(a) * r * 0.62, r * 0.075, r * 0.075)
              ..fillPath();
          }
          // Yıldız
          final pts = <PdfPoint>[];
          for (var i = 0; i < 10; i++) {
            final rr = i.isEven ? r * 0.36 : r * 0.15;
            final a = math.pi / 2 + i * math.pi / 5;
            pts.add(PdfPoint(cx + rr * math.cos(a), cy + rr * math.sin(a)));
          }
          canvas
            ..setFillColor(main)
            ..moveTo(pts.first.x, pts.first.y);
          for (final p in pts.skip(1)) {
            canvas.lineTo(p.x, p.y);
          }
          canvas
            ..closePath()
            ..fillPath();
        },
      );

  pw.Widget letterhead({double size = 10, PdfColor color = _ink, pw.TextAlign align = pw.TextAlign.center, bool serifFont = false}) {
    final lines = d.letterhead.isNotEmpty ? d.letterhead : [if (d.institution.trim().isNotEmpty) d.institution.trim()];
    return pw.Column(
      crossAxisAlignment: align == pw.TextAlign.center ? pw.CrossAxisAlignment.center : pw.CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < lines.length; i++)
          pw.Text(lines[i],
              textAlign: align,
              style: serifFont
                  ? serif(i == 0 ? size + 1 : size, color: color)
                  : pw.TextStyle(fontSize: size, fontWeight: pw.FontWeight.bold, color: color)),
      ],
    );
  }

  /// Etiket solda, yazı alanı sağda: tablo biçiminde öğrenci bilgileri.
  pw.Widget fieldTable(List<String> labels, {PdfColor labelBg = _soft, PdfColor border = _line, double rowH = 26, PdfColor labelColor = _ink}) =>
      pw.Table(
        border: pw.TableBorder.all(color: border, width: 0.8),
        columnWidths: const {0: pw.FixedColumnWidth(120), 1: pw.FlexColumnWidth()},
        children: [
          for (final l in labels)
            pw.TableRow(children: [
              pw.Container(
                height: rowH,
                color: labelBg,
                padding: const pw.EdgeInsets.symmetric(horizontal: 8),
                alignment: pw.Alignment.centerLeft,
                child: pw.Text(l, style: pw.TextStyle(fontSize: 9.5, fontWeight: pw.FontWeight.bold, color: labelColor)),
              ),
              pw.SizedBox(height: rowH),
            ]),
        ],
      );

  /// Numaralı kurallar.
  pw.Widget rulesList({double size = 9, PdfColor numberBg = _ink, PdfColor numberFg = _white, PdfColor text = _ink, double gap = 5, int start = 0, int? end}) {
    final rs = d.rules.sublist(start, end ?? d.rules.length);
    return pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
      for (var i = 0; i < rs.length; i++)
        pw.Padding(
          padding: pw.EdgeInsets.only(bottom: gap),
          child: pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
            pw.Container(
              width: size + 6,
              height: size + 6,
              alignment: pw.Alignment.center,
              decoration: pw.BoxDecoration(color: numberBg, shape: pw.BoxShape.circle),
              child: pw.Text('${start + i + 1}', style: pw.TextStyle(fontSize: size - 1.5, fontWeight: pw.FontWeight.bold, color: numberFg)),
            ),
            pw.SizedBox(width: 7),
            pw.Expanded(child: pw.Padding(padding: const pw.EdgeInsets.only(top: 1), child: pw.Text(rs[i], style: pw.TextStyle(fontSize: size, color: text, lineSpacing: 1.5)))),
          ]),
        ),
    ]);
  }

  pw.Widget sectionsTable({PdfColor head = _ink, PdfColor headText = _white}) {
    if (d.sections.length < 2) return pw.SizedBox();
    var from = 1;
    final rows = <(String, String, String)>[];
    for (final (name, n) in d.sections) {
      rows.add((name, '$n', '$from–${from + n - 1}'));
      from += n;
    }
    final cell = const pw.TextStyle(fontSize: 9, color: _ink);
    final hs = pw.TextStyle(fontSize: 8.5, fontWeight: pw.FontWeight.bold, color: headText);
    pw.Widget c(String t, pw.TextStyle s, {pw.TextAlign a = pw.TextAlign.left}) =>
        pw.Padding(padding: const pw.EdgeInsets.symmetric(horizontal: 7, vertical: 4), child: pw.Text(t, style: s, textAlign: a));
    return pw.Table(
      border: pw.TableBorder.all(color: _line, width: 0.6),
      columnWidths: const {0: pw.FlexColumnWidth(3), 1: pw.FlexColumnWidth(1.2), 2: pw.FlexColumnWidth(1.4)},
      children: [
        pw.TableRow(decoration: pw.BoxDecoration(color: head), children: [
          c(tr('Test'), hs),
          c(tr('Soru sayısı'), hs, a: pw.TextAlign.center),
          c(tr('Soru no'), hs, a: pw.TextAlign.center),
        ]),
        for (var i = 0; i < rows.length; i++)
          pw.TableRow(decoration: pw.BoxDecoration(color: i.isOdd ? _soft : _white), children: [
            c(rows[i].$1, cell),
            c(rows[i].$2, cell, a: pw.TextAlign.center),
            c(rows[i].$3, cell, a: pw.TextAlign.center),
          ]),
      ],
    );
  }

  pw.Widget doNotOpen({PdfColor bg = _ink, PdfColor fg = _white, double size = 11}) => pw.Container(
        padding: const pw.EdgeInsets.symmetric(vertical: 9),
        alignment: pw.Alignment.center,
        decoration: pw.BoxDecoration(color: bg, borderRadius: pw.BorderRadius.circular(4)),
        child: pw.Text(up(tr('Sınav başlayana kadar kitapçığı açmayınız.')),
            textAlign: pw.TextAlign.center, style: pw.TextStyle(fontSize: size, fontWeight: pw.FontWeight.bold, color: fg, letterSpacing: 0.6)),
      );

  List<String> get studentLabels => [tr('Adı Soyadı'), tr('Numarası'), d.group, tr('İmza')];

  // ———————————————————————————— 1. Resmî

  pw.Widget official() {
    final letterBox = pw.Container(
      width: 92,
      padding: const pw.EdgeInsets.symmetric(vertical: 8),
      decoration: pw.BoxDecoration(border: pw.Border.all(color: _ink, width: 2), borderRadius: pw.BorderRadius.circular(4)),
      child: pw.Column(children: [
        pw.Text(d.letter ?? 'A', style: pw.TextStyle(fontSize: 46, fontWeight: pw.FontWeight.bold, color: _ink)),
        pw.Text(tr('KİTAPÇIK'), style: const pw.TextStyle(fontSize: 8, color: _ink, letterSpacing: 1.2)),
      ]),
    );
    pw.Widget fact(String l, String v) => pw.Expanded(
          child: pw.Container(
            padding: const pw.EdgeInsets.symmetric(vertical: 6, horizontal: 6),
            decoration: pw.BoxDecoration(border: pw.Border.all(color: _line, width: 0.7)),
            child: pw.Column(children: [
              pw.Text(up(l), style: const pw.TextStyle(fontSize: 7, color: _muted, letterSpacing: 0.5)),
              pw.SizedBox(height: 2),
              pw.Text(v, style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold, color: _ink)),
            ]),
          ),
        );
    return pw.Container(
      margin: const pw.EdgeInsets.all(28),
      padding: const pw.EdgeInsets.all(4),
      decoration: pw.BoxDecoration(border: pw.Border.all(color: _ink, width: 1.6)),
      child: pw.Container(
        padding: const pw.EdgeInsets.fromLTRB(26, 22, 26, 20),
        decoration: pw.BoxDecoration(border: pw.Border.all(color: _ink, width: 0.5)),
        child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.stretch, children: [
          pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.center, children: [
            pw.SizedBox(width: 62, child: d.logo != null ? logoBox(58) : pw.SizedBox()),
            pw.Expanded(child: letterhead(size: 10.5)),
            pw.SizedBox(width: 62),
          ]),
          if (d.academicYear.isNotEmpty) ...[
            pw.SizedBox(height: 4),
            pw.Text(tr('{0} EĞİTİM-ÖĞRETİM YILI', [d.academicYear]), textAlign: pw.TextAlign.center, style: const pw.TextStyle(fontSize: 9, color: _ink)),
          ],
          pw.SizedBox(height: 12),
          pw.Container(height: 1.4, color: _ink),
          pw.SizedBox(height: 2),
          pw.Container(height: 0.5, color: _ink),
          pw.SizedBox(height: 22),
          pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.center, children: [
            pw.Expanded(
              child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
                pw.Text(up(d.shownTitle), style: pw.TextStyle(fontSize: 22, fontWeight: pw.FontWeight.bold, color: _ink)),
                if (d.subtitle.trim().isNotEmpty) ...[
                  pw.SizedBox(height: 4),
                  pw.Text(d.subtitle.trim(), style: const pw.TextStyle(fontSize: 12, color: _muted)),
                ],
                pw.SizedBox(height: 8),
                pw.Text(bookletWord, style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold, color: _ink, letterSpacing: 1)),
              ]),
            ),
            if (d.letter != null) ...[pw.SizedBox(width: 14), letterBox],
          ]),
          pw.SizedBox(height: 18),
          pw.Row(children: [for (final (l, v) in facts.where((f) => f.$1 != tr('Kitapçık türü'))) fact(l, v)]),
          if (d.sections.length > 1) ...[pw.SizedBox(height: 12), sectionsTable()],
          if (d.studentBox) ...[
            pw.SizedBox(height: 16),
            pw.Text(up(tr('Öğrencinin')), style: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold, color: _ink, letterSpacing: 0.8)),
            pw.SizedBox(height: 4),
            fieldTable(studentLabels),
          ],
          pw.SizedBox(height: 16),
          pw.Container(
            padding: const pw.EdgeInsets.fromLTRB(12, 10, 12, 6),
            decoration: pw.BoxDecoration(border: pw.Border.all(color: _ink, width: 0.8)),
            child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
              pw.Text(up(tr('Sınava ilişkin kurallar')), style: pw.TextStyle(fontSize: 9.5, fontWeight: pw.FontWeight.bold, color: _ink, letterSpacing: 0.6)),
              pw.SizedBox(height: 8),
              rulesList(),
            ]),
          ),
          pw.Spacer(),
          doNotOpen(),
        ]),
      ),
    );
  }

  // ———————————————————————————— 2. Modern

  pw.Widget modern() {
    pw.Widget chip(String l, String v) => pw.Container(
          margin: const pw.EdgeInsets.only(right: 8),
          padding: const pw.EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: pw.BoxDecoration(
            border: pw.Border.all(color: _white, width: 0.9),
            borderRadius: pw.BorderRadius.circular(14),
          ),
          child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
            pw.Text(l, style: const pw.TextStyle(fontSize: 7.5, color: _white)),
            pw.Text(v, style: pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold, color: _white)),
          ]),
        );
    pw.Widget field(String l, {int flex = 1}) => pw.Expanded(
          flex: flex,
          child: pw.Container(
            height: 44,
            margin: const pw.EdgeInsets.symmetric(horizontal: 4),
            padding: const pw.EdgeInsets.fromLTRB(10, 6, 10, 6),
            decoration: pw.BoxDecoration(color: _soft, borderRadius: pw.BorderRadius.circular(10)),
            child: pw.Text(l, style: const pw.TextStyle(fontSize: 8, color: _muted)),
          ),
        );
    final instName = d.institution.trim().isNotEmpty ? d.institution.trim() : (d.letterhead.isNotEmpty ? d.letterhead.last : '');
    return pw.Stack(children: [
      pw.Positioned(
        left: 0,
        top: 0,
        right: 0,
        child: pw.Container(
          height: 360,
          decoration: const pw.BoxDecoration(
            gradient: pw.LinearGradient(colors: [_emeraldDeep, _emerald], begin: pw.Alignment.topLeft, end: pw.Alignment.bottomRight),
          ),
        ),
      ),
      // Dekor: saydam halkalar
      pw.Positioned(
        right: -70,
        top: -60,
        child: pw.Opacity(
          opacity: 0.12,
          child: pw.Container(width: 300, height: 300, decoration: pw.BoxDecoration(shape: pw.BoxShape.circle, border: pw.Border.all(color: _white, width: 34))),
        ),
      ),
      pw.Positioned(
        left: -40,
        top: 250,
        child: pw.Opacity(opacity: 0.10, child: pw.Container(width: 150, height: 150, decoration: const pw.BoxDecoration(shape: pw.BoxShape.circle, color: _white))),
      ),
      pw.Padding(
        padding: const pw.EdgeInsets.fromLTRB(46, 44, 46, 34),
        child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.stretch, children: [
          pw.Row(children: [
            if (d.logo != null) ...[logoBox(46, background: _white, border: _white), pw.SizedBox(width: 12)],
            pw.Expanded(
              child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
                if (instName.isNotEmpty) pw.Text(up(instName), style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold, color: _white, letterSpacing: 0.8)),
                if (d.academicYear.isNotEmpty) pw.Text(tr('{0} EĞİTİM-ÖĞRETİM YILI', [d.academicYear]), style: const pw.TextStyle(fontSize: 8.5, color: _white)),
              ]),
            ),
          ]),
          pw.SizedBox(height: 46),
          pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.end, children: [
            pw.Expanded(
              child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
                pw.Text(bookletWord, style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold, color: _white, letterSpacing: 2)),
                pw.SizedBox(height: 6),
                pw.Text(d.shownTitle, style: pw.TextStyle(fontSize: 32, fontWeight: pw.FontWeight.bold, color: _white, lineSpacing: 2)),
                if (d.subtitle.trim().isNotEmpty) ...[
                  pw.SizedBox(height: 4),
                  pw.Text(d.subtitle.trim(), style: const pw.TextStyle(fontSize: 13, color: _white)),
                ],
              ]),
            ),
            if (d.letter != null) ...[
              pw.SizedBox(width: 16),
              pw.Container(
                width: 112,
                height: 112,
                alignment: pw.Alignment.center,
                decoration: const pw.BoxDecoration(color: _white, shape: pw.BoxShape.circle),
                child: pw.Column(mainAxisSize: pw.MainAxisSize.min, children: [
                  pw.Text(d.letter!, style: pw.TextStyle(fontSize: 46, fontWeight: pw.FontWeight.bold, color: _emeraldDeep)),
                  pw.Text(tr('KİTAPÇIK'), style: const pw.TextStyle(fontSize: 7, color: _emeraldDeep, letterSpacing: 1.2)),
                ]),
              ),
            ],
          ]),
          pw.SizedBox(height: 26),
          pw.Row(children: [for (final (l, v) in facts.where((f) => f.$1 != tr('Kitapçık türü'))) chip(l, v)]),
          pw.SizedBox(height: 70),
          if (d.studentBox) ...[
            pw.Text(tr('Öğrenci bilgileri'), style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold, color: _ink)),
            pw.SizedBox(height: 8),
            pw.Row(children: [field(tr('Adı Soyadı'), flex: 3), field(tr('Numarası'))]),
            pw.SizedBox(height: 8),
            pw.Row(children: [field(d.group), field(tr('İmza'))]),
            pw.SizedBox(height: 22),
          ] else
            pw.SizedBox(height: 10),
          if (d.sections.length > 1) ...[sectionsTable(head: _emeraldDeep), pw.SizedBox(height: 18)],
          pw.Text(tr('Dikkat edilecekler'), style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold, color: _ink)),
          pw.SizedBox(height: 8),
          rulesList(size: 9.5, numberBg: _emerald, gap: 6),
          pw.Spacer(),
          pw.Row(children: [
            pw.Container(width: 26, height: 3, color: _emerald),
            pw.SizedBox(width: 8),
            pw.Expanded(
                child: pw.Text(tr('Sınav başlayana kadar kitapçığı açmayınız.'),
                    style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold, color: _ink))),
            pw.Text(tr('Başarılar dileriz.'), style: const pw.TextStyle(fontSize: 9, color: _muted)),
          ]),
        ]),
      ),
    ]);
  }

  // ———————————————————————————— 3. Sınav merkezi

  pw.Widget center() {
    pw.Widget corner() => pw.Container(
          width: 34,
          height: 34,
          alignment: pw.Alignment.center,
          color: _navy,
          child: pw.Text(d.letter ?? 'A', style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold, color: _white)),
        );
    final half = (d.rules.length + 1) ~/ 2;
    pw.Widget infoCell(String l, String v) => pw.Expanded(
          child: pw.Container(
            margin: const pw.EdgeInsets.only(right: 6),
            padding: const pw.EdgeInsets.symmetric(vertical: 6, horizontal: 8),
            decoration: const pw.BoxDecoration(color: _soft, border: pw.Border(left: pw.BorderSide(color: _navy, width: 3))),
            child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
              pw.Text(up(l), style: const pw.TextStyle(fontSize: 6.8, color: _muted, letterSpacing: 0.5)),
              pw.Text(v, style: pw.TextStyle(fontSize: 11.5, fontWeight: pw.FontWeight.bold, color: _ink)),
            ]),
          ),
        );
    return pw.Stack(children: [
      if (d.letter != null) ...[
        pw.Positioned(left: 18, top: 18, child: corner()),
        pw.Positioned(right: 18, top: 18, child: corner()),
        pw.Positioned(left: 18, bottom: 18, child: corner()),
        pw.Positioned(right: 18, bottom: 18, child: corner()),
      ],
      pw.Padding(
        padding: const pw.EdgeInsets.fromLTRB(64, 24, 64, 26),
        child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.stretch, children: [
          pw.Container(
            padding: const pw.EdgeInsets.fromLTRB(16, 14, 16, 14),
            color: _navy,
            child: pw.Row(children: [
              if (d.logo != null) ...[logoBox(48, background: _white, border: _white), pw.SizedBox(width: 12)],
              pw.Expanded(
                child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
                  for (final l in (d.letterhead.isNotEmpty ? d.letterhead : [d.institution]).where((e) => e.trim().isNotEmpty))
                    pw.Text(up(l), style: pw.TextStyle(fontSize: 8.5, fontWeight: pw.FontWeight.bold, color: _white, letterSpacing: 0.4)),
                ]),
              ),
            ]),
          ),
          pw.Container(height: 4, color: _amber),
          pw.SizedBox(height: 22),
          pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
            pw.Expanded(
              child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
                pw.Text(up(d.shownTitle), style: pw.TextStyle(fontSize: 21, fontWeight: pw.FontWeight.bold, color: _ink)),
                if (d.subtitle.trim().isNotEmpty) pw.Text(d.subtitle.trim(), style: const pw.TextStyle(fontSize: 11, color: _muted)),
                pw.SizedBox(height: 8),
                pw.Container(
                  padding: const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: pw.BoxDecoration(border: pw.Border.all(color: _navy, width: 1.2)),
                  child: pw.Text(up(tr('Soru kitapçığı')), style: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold, color: _navy, letterSpacing: 1.5)),
                ),
              ]),
            ),
            if (d.letter != null)
              pw.Container(
                width: 118,
                decoration: pw.BoxDecoration(border: pw.Border.all(color: _navy, width: 2)),
                child: pw.Column(children: [
                  pw.Container(
                    width: double.infinity,
                    color: _navy,
                    padding: const pw.EdgeInsets.symmetric(vertical: 4),
                    child: pw.Text(up(tr('Kitapçık türü')), textAlign: pw.TextAlign.center, style: pw.TextStyle(fontSize: 7.5, fontWeight: pw.FontWeight.bold, color: _white, letterSpacing: 0.8)),
                  ),
                  pw.Text(d.letter!, style: pw.TextStyle(fontSize: 54, fontWeight: pw.FontWeight.bold, color: _navy)),
                ]),
              ),
          ]),
          pw.SizedBox(height: 16),
          pw.Row(children: [
            infoCell(tr('Tarih'), dateText),
            infoCell(tr('Süre'), durationText),
            infoCell(tr('Soru sayısı'), '${d.questionCount}'),
          ]),
          if (d.studentBox) ...[
            pw.SizedBox(height: 16),
            pw.Container(
              color: _navy,
              padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: pw.Text(up(tr('Aday bilgileri')), style: pw.TextStyle(fontSize: 8.5, fontWeight: pw.FontWeight.bold, color: _white, letterSpacing: 0.8)),
            ),
            pw.Table(
              border: pw.TableBorder.all(color: _navy, width: 0.8),
              columnWidths: const {0: pw.FixedColumnWidth(110), 1: pw.FlexColumnWidth(2), 2: pw.FixedColumnWidth(70), 3: pw.FlexColumnWidth(1)},
              children: [
                for (final (a, b) in [
                  (tr('Adı Soyadı'), tr('Numarası')),
                  (d.group, tr('Salon no')),
                  (tr('İmza'), tr('Sıra no')),
                ])
                  pw.TableRow(children: [
                    pw.Container(height: 26, color: _soft, padding: const pw.EdgeInsets.symmetric(horizontal: 7), alignment: pw.Alignment.centerLeft, child: pw.Text(a, style: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold, color: _ink))),
                    pw.SizedBox(height: 26),
                    pw.Container(height: 26, color: _soft, padding: const pw.EdgeInsets.symmetric(horizontal: 7), alignment: pw.Alignment.centerLeft, child: pw.Text(b, style: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold, color: _ink))),
                    pw.SizedBox(height: 26),
                  ]),
              ],
            ),
          ],
          if (d.sections.length > 1) ...[pw.SizedBox(height: 14), sectionsTable(head: _navy)],
          pw.SizedBox(height: 16),
          pw.Container(
            padding: const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: const pw.BoxDecoration(color: PdfColor.fromInt(0xFFFFF4DB), border: pw.Border(left: pw.BorderSide(color: _amber, width: 4))),
            child: pw.Text(up(tr('Adayların dikkatine')), style: pw.TextStyle(fontSize: 9.5, fontWeight: pw.FontWeight.bold, color: _ink, letterSpacing: 0.8)),
          ),
          pw.SizedBox(height: 10),
          pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
            pw.Expanded(child: rulesList(size: 8.5, numberBg: _navy, end: half)),
            pw.SizedBox(width: 14),
            pw.Expanded(child: rulesList(size: 8.5, numberBg: _navy, start: half)),
          ]),
          pw.Spacer(),
          doNotOpen(bg: _navy, size: 12),
        ]),
      ),
    ]);
  }

  // ———————————————————————————— 4. Akademi / kurum (polis, askerî…)

  pw.Widget academy() {
    pw.Widget divider() => pw.Row(children: [
          pw.Expanded(child: pw.Container(height: 0.8, color: _gold)),
          pw.SizedBox(width: 6),
          pw.Transform.rotate(angle: math.pi / 4, child: pw.Container(width: 7, height: 7, color: _gold)),
          pw.SizedBox(width: 6),
          pw.Expanded(child: pw.Container(height: 0.8, color: _gold)),
        ]);
    pw.Widget line(String l) => pw.Padding(
          padding: const pw.EdgeInsets.only(bottom: 12),
          child: pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.end, children: [
            pw.SizedBox(width: 130, child: pw.Text(up(l), style: pw.TextStyle(fontSize: 8.5, fontWeight: pw.FontWeight.bold, color: _navy, letterSpacing: 0.6))),
            pw.Text(':', style: pw.TextStyle(fontSize: 9, color: _navy)),
            pw.SizedBox(width: 6),
            pw.Expanded(child: pw.Container(height: 0.8, color: _line)),
          ]),
        );
    final idLabel = switch (d.institutionType) {
      InstitutionType.police || InstitutionType.military => tr('Sicil / Numarası'),
      _ => tr('Numarası'),
    };
    return pw.Container(
      margin: const pw.EdgeInsets.all(22),
      padding: const pw.EdgeInsets.all(5),
      decoration: pw.BoxDecoration(border: pw.Border.all(color: _gold, width: 2.2)),
      child: pw.Container(
        padding: const pw.EdgeInsets.fromLTRB(34, 24, 34, 22),
        decoration: pw.BoxDecoration(border: pw.Border.all(color: _navy, width: 0.7)),
        child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.stretch, children: [
          pw.Align(
            alignment: pw.Alignment.centerRight,
            child: pw.Container(
              padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: pw.BoxDecoration(border: pw.Border.all(color: _navy, width: 0.8)),
              child: pw.Text(up(tr('Sınav evrakıdır')), style: pw.TextStyle(fontSize: 7, fontWeight: pw.FontWeight.bold, color: _navy, letterSpacing: 1)),
            ),
          ),
          pw.SizedBox(height: 6),
          pw.Center(
            child: d.logo != null
                ? logoBox(92, circle: true, border: _gold)
                : pw.Container(
                    width: 92,
                    height: 92,
                    padding: const pw.EdgeInsets.all(6),
                    decoration: pw.BoxDecoration(shape: pw.BoxShape.circle, color: _goldSoft, border: pw.Border.all(color: _gold, width: 1.2)),
                    child: emblem(80, _navy, _gold),
                  ),
          ),
          pw.SizedBox(height: 12),
          letterhead(size: 10.5, color: _navy, serifFont: true),
          if (d.academicYear.isNotEmpty) ...[
            pw.SizedBox(height: 3),
            pw.Text(tr('{0} EĞİTİM-ÖĞRETİM YILI', [d.academicYear]), textAlign: pw.TextAlign.center, style: serif(9, color: _navy, bold: false)),
          ],
          pw.SizedBox(height: 14),
          divider(),
          pw.SizedBox(height: 18),
          pw.Text(up(d.shownTitle), textAlign: pw.TextAlign.center, style: serif(25, color: _navy, spacing: 0.6)),
          if (d.subtitle.trim().isNotEmpty) ...[
            pw.SizedBox(height: 4),
            pw.Text(d.subtitle.trim(), textAlign: pw.TextAlign.center, style: serif(12.5, color: _gold, bold: false)),
          ],
          pw.SizedBox(height: 16),
          pw.Row(mainAxisAlignment: pw.MainAxisAlignment.center, children: [
            for (final (l, v) in facts.where((f) => f.$1 != tr('Kitapçık türü')))
              pw.Container(
                width: 110,
                margin: const pw.EdgeInsets.symmetric(horizontal: 4),
                padding: const pw.EdgeInsets.symmetric(vertical: 6),
                decoration: const pw.BoxDecoration(border: pw.Border(top: pw.BorderSide(color: _gold, width: 1.2), bottom: pw.BorderSide(color: _gold, width: 1.2))),
                child: pw.Column(children: [
                  pw.Text(up(l), style: const pw.TextStyle(fontSize: 7, color: _muted, letterSpacing: 0.8)),
                  pw.Text(v, style: serif(12, color: _navy)),
                ]),
              ),
            if (d.letter != null)
              pw.Container(
                width: 70,
                padding: const pw.EdgeInsets.symmetric(vertical: 4),
                margin: const pw.EdgeInsets.only(left: 10),
                alignment: pw.Alignment.center,
                decoration: pw.BoxDecoration(color: _navy, border: pw.Border.all(color: _gold, width: 2)),
                child: pw.Column(mainAxisAlignment: pw.MainAxisAlignment.center, children: [
                  pw.Text(d.letter!, style: serif(28, color: _white)),
                  pw.Text(tr('KİTAPÇIK'), style: const pw.TextStyle(fontSize: 6, color: _white, letterSpacing: 1)),
                ]),
              ),
          ]),
          if (d.studentBox) ...[
            pw.SizedBox(height: 26),
            line(tr('Adı Soyadı')),
            line(idLabel),
            line(d.group),
            line(tr('İmza')),
          ],
          if (d.sections.length > 1) ...[pw.SizedBox(height: 8), sectionsTable(head: _navy)],
          pw.SizedBox(height: 12),
          pw.Container(
            padding: const pw.EdgeInsets.fromLTRB(12, 9, 12, 4),
            decoration: const pw.BoxDecoration(color: _goldSoft, border: pw.Border(left: pw.BorderSide(color: _gold, width: 3))),
            child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
              pw.Text(up(tr('Sınav talimatı')), style: serif(10, color: _navy, spacing: 0.8)),
              pw.SizedBox(height: 7),
              rulesList(size: 8.8, numberBg: _navy),
            ]),
          ),
          pw.Spacer(),
          divider(),
          pw.SizedBox(height: 8),
          pw.Text(up(tr('Sınav başlayana kadar kitapçığı açmayınız.')), textAlign: pw.TextAlign.center, style: serif(11, color: _navy, spacing: 0.8)),
        ]),
      ),
    );
  }

  // ———————————————————————————— 5. Üniversite

  pw.Widget university() {
    pw.Widget meta(String l, String v) => pw.Padding(
          padding: const pw.EdgeInsets.only(bottom: 5),
          child: pw.Row(children: [
            pw.SizedBox(width: 105, child: pw.Text(l, style: const pw.TextStyle(fontSize: 9, color: _muted))),
            pw.Expanded(child: pw.Text(v, style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold, color: _ink))),
          ]),
        );
    // Puan tablosu: klasik sorular varsa soru soru, yoksa test + toplam.
    final heads = <String>[], points = <String>[];
    String fmt(double v) => v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toStringAsFixed(1).replaceAll('.', L10n.decimal);
    if (d.testCount > 0) {
      heads.add(tr('Test'));
      final openSum = d.openPoints.fold(0.0, (a, b) => a + b);
      points.add(fmt(d.totalScore - openSum));
    }
    for (var i = 0; i < d.openPoints.length && i < 10; i++) {
      heads.add('${d.testCount > 0 ? d.testCount + i + 1 : i + 1}');
      points.add(fmt(d.openPoints[i]));
    }
    heads.add(tr('Toplam'));
    points.add(fmt(d.totalScore));
    final small = const pw.TextStyle(fontSize: 7.5, color: _muted);
    final scoreTable = pw.Table(
      border: pw.TableBorder.all(color: _ink, width: 0.7),
      children: [
        pw.TableRow(decoration: const pw.BoxDecoration(color: _navy), children: [
          pw.Padding(padding: const pw.EdgeInsets.all(4), child: pw.Text(tr('Soru'), style: pw.TextStyle(fontSize: 8, fontWeight: pw.FontWeight.bold, color: _white))),
          for (final hd in heads)
            pw.Padding(padding: const pw.EdgeInsets.all(4), child: pw.Text(hd, textAlign: pw.TextAlign.center, style: pw.TextStyle(fontSize: 8, fontWeight: pw.FontWeight.bold, color: _white))),
        ]),
        pw.TableRow(children: [
          pw.Padding(padding: const pw.EdgeInsets.all(4), child: pw.Text(tr('Puan'), style: small)),
          for (final p in points) pw.Padding(padding: const pw.EdgeInsets.all(4), child: pw.Text(p, textAlign: pw.TextAlign.center, style: small)),
        ]),
        pw.TableRow(children: [
          pw.Container(height: 28, padding: const pw.EdgeInsets.all(4), child: pw.Text(tr('Alınan'), style: small)),
          for (final _ in points) pw.SizedBox(height: 28),
        ]),
      ],
    );
    return pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.stretch, children: [
      pw.Container(width: 16, color: _navy),
      pw.Container(width: 4, color: _emerald),
      pw.Expanded(
        child: pw.Padding(
          padding: const pw.EdgeInsets.fromLTRB(40, 44, 46, 34),
          child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.stretch, children: [
            pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.center, children: [
              if (d.logo != null) ...[logoBox(56), pw.SizedBox(width: 14)],
              pw.Expanded(child: letterhead(size: 10, align: pw.TextAlign.left, serifFont: true)),
            ]),
            pw.SizedBox(height: 18),
            pw.Container(height: 0.8, color: _ink),
            pw.SizedBox(height: 30),
            pw.Text(bookletWord, style: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold, color: _emerald, letterSpacing: 2)),
            pw.SizedBox(height: 6),
            pw.Text(d.shownTitle, style: serif(28, color: _ink)),
            if (d.subtitle.trim().isNotEmpty) ...[
              pw.SizedBox(height: 4),
              pw.Text(d.subtitle.trim(), style: serif(13, color: _muted, bold: false)),
            ],
            pw.SizedBox(height: 22),
            pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
              pw.Expanded(
                child: pw.Column(children: [
                  if (d.teacher.trim().isNotEmpty) meta(tr('Öğretim elemanı'), d.teacher.trim()),
                  meta(tr('Tarih'), dateText),
                  meta(tr('Süre'), durationText),
                  meta(tr('Soru sayısı'), d.openCount > 0 && d.testCount > 0 ? tr('Test: {0} · Klasik: {1}', [d.testCount, d.openCount]) : '${d.questionCount}'),
                  if (d.academicYear.isNotEmpty) meta(tr('Öğretim yılı'), d.academicYear),
                ]),
              ),
              if (d.letter != null)
                pw.Container(
                  width: 64,
                  height: 64,
                  alignment: pw.Alignment.center,
                  decoration: pw.BoxDecoration(border: pw.Border.all(color: _ink, width: 1.4), borderRadius: pw.BorderRadius.circular(8)),
                  child: pw.Text(d.letter!, style: serif(34, color: _ink)),
                ),
            ]),
            if (d.studentBox) ...[
              pw.SizedBox(height: 18),
              fieldTable([tr('Adı Soyadı'), tr('Öğrenci no'), d.groupLabel.trim().isNotEmpty ? d.groupLabel.trim() : tr('Bölüm / Program'), tr('İmza')], rowH: 25),
            ],
            pw.SizedBox(height: 16),
            scoreTable,
            pw.SizedBox(height: 18),
            pw.Text(tr('Açıklamalar'), style: pw.TextStyle(fontSize: 10.5, fontWeight: pw.FontWeight.bold, color: _ink)),
            pw.SizedBox(height: 6),
            for (final r in d.rules)
              pw.Padding(
                padding: const pw.EdgeInsets.only(bottom: 4),
                child: pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
                  pw.Container(width: 4, height: 4, margin: const pw.EdgeInsets.only(top: 4, right: 8), decoration: const pw.BoxDecoration(color: _emerald, shape: pw.BoxShape.circle)),
                  pw.Expanded(child: pw.Text(r, style: const pw.TextStyle(fontSize: 9, color: _ink, lineSpacing: 1.5))),
                ]),
              ),
            pw.Spacer(),
            pw.Container(height: 0.6, color: _line),
            pw.SizedBox(height: 6),
            pw.Row(children: [
              pw.Expanded(child: pw.Text(tr('Sınav başlayana kadar kitapçığı açmayınız.'), style: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold, color: _ink))),
              pw.Text(tr('Başarılar dileriz.'), style: const pw.TextStyle(fontSize: 9, color: _muted)),
            ]),
          ]),
        ),
      ),
    ]);
  }

  // ———————————————————————————— 6. Çocuk dostu

  pw.Widget kids() {
    final badges = kidBadgeColors;
    pw.Widget box(String l, {double hgt = 34}) => pw.Container(
          height: hgt,
          margin: const pw.EdgeInsets.only(bottom: 9),
          padding: const pw.EdgeInsets.symmetric(horizontal: 12),
          alignment: pw.Alignment.centerLeft,
          decoration: pw.BoxDecoration(
            color: _white,
            border: pw.Border.all(color: kidLine, width: 1.5, style: pw.BorderStyle.dashed),
            borderRadius: pw.BorderRadius.circular(12),
          ),
          child: pw.Text(l, style: const pw.TextStyle(fontSize: 12, color: kidMuted)),
        );
    pw.Widget cloud(double s) => pw.Opacity(
          opacity: 0.55,
          child: pw.Stack(children: [
            pw.Container(width: s, height: s * 0.42),
            pw.Positioned(left: 0, top: s * 0.14, child: pw.Container(width: s * 0.42, height: s * 0.28, decoration: const pw.BoxDecoration(color: _white, shape: pw.BoxShape.circle))),
            pw.Positioned(left: s * 0.24, top: 0, child: pw.Container(width: s * 0.46, height: s * 0.42, decoration: const pw.BoxDecoration(color: _white, shape: pw.BoxShape.circle))),
            pw.Positioned(left: s * 0.56, top: s * 0.12, child: pw.Container(width: s * 0.42, height: s * 0.30, decoration: const pw.BoxDecoration(color: _white, shape: pw.BoxShape.circle))),
          ]),
        );
    final n = d.questionCount;
    return pw.Stack(children: [
      pw.Positioned(
        left: 0,
        right: 0,
        top: 0,
        child: pw.Container(
          height: 370,
          decoration: pw.BoxDecoration(gradient: pw.LinearGradient(colors: [kidYellow, kidPink, kidBlue], begin: pw.Alignment.topLeft, end: pw.Alignment.bottomRight)),
        ),
      ),
      pw.Positioned(left: 30, top: 40, child: cloud(120)),
      pw.Positioned(right: 30, top: 150, child: cloud(140)),
      pw.Positioned(left: 40, top: 260, child: cloud(90)),
      pw.Positioned(right: 60, top: 36, child: kidStar(34)),
      pw.Positioned(left: 70, top: 150, child: kidStar(22)),
      pw.Positioned(right: 80, top: 250, child: kidStar(18)),
      pw.Positioned(
        left: 0,
        right: 0,
        top: 350,
        child: pw.Container(height: 40, decoration: pw.BoxDecoration(color: _white, borderRadius: pw.BorderRadius.circular(40))),
      ),
      pw.Padding(
        padding: const pw.EdgeInsets.fromLTRB(44, 40, 44, 34),
        child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.stretch, children: [
          pw.Row(children: [
            if (d.logo != null) ...[logoBox(44, background: _white, border: _white), pw.SizedBox(width: 10)],
            pw.Expanded(
              child: pw.Text(d.institution.trim().isNotEmpty ? d.institution.trim() : (d.letterhead.isNotEmpty ? d.letterhead.last : ''),
                  style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold, color: kidInk)),
            ),
          ]),
          pw.SizedBox(height: 40),
          pw.Center(
            child: pw.Container(
              width: 92,
              height: 92,
              alignment: pw.Alignment.center,
              decoration: const pw.BoxDecoration(color: _white, shape: pw.BoxShape.circle),
              child: kidStar(64),
            ),
          ),
          pw.SizedBox(height: 14),
          pw.Text(d.shownTitle, textAlign: pw.TextAlign.center, style: pw.TextStyle(fontSize: 34, fontWeight: pw.FontWeight.bold, color: kidInk)),
          if (d.subtitle.trim().isNotEmpty)
            pw.Text(d.subtitle.trim(), textAlign: pw.TextAlign.center, style: const pw.TextStyle(fontSize: 14, color: kidInk)),
          pw.SizedBox(height: 50),
          pw.Row(mainAxisAlignment: pw.MainAxisAlignment.center, children: [
            for (final (i, (l, v)) in [
              (tr('Tarih'), dateText),
              (tr('Süre'), durationText),
              (tr('soru'), '$n'),
            ].indexed)
              pw.Container(
                width: 120,
                margin: const pw.EdgeInsets.symmetric(horizontal: 6),
                padding: const pw.EdgeInsets.symmetric(vertical: 8),
                decoration: pw.BoxDecoration(color: badges[i % badges.length], borderRadius: pw.BorderRadius.circular(16)),
                child: pw.Column(children: [
                  pw.Text(v, style: pw.TextStyle(fontSize: 15, fontWeight: pw.FontWeight.bold, color: _white)),
                  pw.Text(l, style: const pw.TextStyle(fontSize: 9, color: _white)),
                ]),
              ),
          ]),
          pw.SizedBox(height: 24),
          if (d.studentBox) ...[
            box(tr('Adım Soyadım:')),
            pw.Row(children: [
              pw.Expanded(child: box(d.groupLabel.trim().isNotEmpty ? '${d.groupLabel.trim()}:' : tr('Sınıfım:'))),
              pw.SizedBox(width: 9),
              pw.Expanded(child: box(tr('Numaram:'))),
            ]),
          ],
          pw.SizedBox(height: 8),
          pw.Container(
            padding: const pw.EdgeInsets.fromLTRB(14, 12, 14, 6),
            decoration: pw.BoxDecoration(color: kidSoftBlue, borderRadius: pw.BorderRadius.circular(16)),
            child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
              pw.Row(children: [
                kidStar(14),
                pw.SizedBox(width: 6),
                pw.Text(tr('Unutma!'), style: pw.TextStyle(fontSize: 13, fontWeight: pw.FontWeight.bold, color: kidInk)),
              ]),
              pw.SizedBox(height: 7),
              for (final (i, r) in d.rules.take(4).indexed)
                pw.Padding(
                  padding: const pw.EdgeInsets.only(bottom: 6),
                  child: pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
                    pw.Container(
                      width: 18,
                      height: 18,
                      alignment: pw.Alignment.center,
                      decoration: pw.BoxDecoration(color: badges[i % badges.length], shape: pw.BoxShape.circle),
                      child: pw.Text('${i + 1}', style: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold, color: _white)),
                    ),
                    pw.SizedBox(width: 8),
                    pw.Expanded(child: pw.Text(r, style: const pw.TextStyle(fontSize: 11, color: kidInk))),
                  ]),
                ),
            ]),
          ),
          pw.Spacer(),
          pw.Center(child: pw.Text(tr('Hazır mısın? Başarılar!'), style: pw.TextStyle(fontSize: 15, fontWeight: pw.FontWeight.bold, color: kidRose))),
        ]),
      ),
    ]);
  }
}
