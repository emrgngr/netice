import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../core/models.dart';
import '../core/results_link.dart';
import '../core/results_publish.dart';
import '../l10n/l10n.dart';
import 'pdf_documents.dart' show pdfTheme;

const _ink = PdfColor.fromInt(0xFF0F1B3D);
const _emerald = PdfColor.fromInt(0xFF10B981);
const _muted = PdfColor.fromInt(0xFF6B7280);
const _line = PdfColor.fromInt(0xFFD5D0C4);
const _soft = PdfColor.fromInt(0xFFF1F7F4);

/// Sonuçlarım kartlarının yerleşimi.
enum ResultCardLayout {
  /// A4'te 8 kart (2 × 4), kesme çizgili.
  eight,

  /// A4'te 4 büyük kart (2 × 2).
  four,

  /// Her öğrenciye bir sayfa (A5 yatay), büyük karekod.
  single,
}

/// Öğrenciye karekodu açarken ne yazacağını söyleyen cümle.
String resultKeyPrompt(ResultKeyType t) => switch (t) {
      ResultKeyType.pin => tr('Bu karttaki 6 haneli şifreyi yazın.'),
      ResultKeyType.number => tr('Okul numaranızı yazın.'),
      ResultKeyType.phone => tr('Velinizin telefon numarasının son 4 hanesini yazın.'),
      ResultKeyType.nationalId => tr('Kimlik numaranızın son 4 hanesini yazın.'),
      ResultKeyType.shared => tr('Eğitmeninizin söylediği şifreyi yazın.'),
    };

/// Kesilip öğrencilere dağıtılan Sonuçlarım kartları.
Future<Uint8List> buildResultCardsPdf({
  required Exam exam,
  required List<PublishedResult> items,
  required ResultKeyType keyType,
  required SchoolInfo school,
  DateTime? expires,
  ResultCardLayout layout = ResultCardLayout.eight,

  /// Kişisel şifre kartta mı (yoksa en sonda eğitmene ayrı şifre listesi).
  bool pinOnCard = true,
}) async {
  final theme = await pdfTheme(school.fontFamily);
  final dir = L10n.rtl ? pw.TextDirection.rtl : pw.TextDirection.ltr;
  final doc = pw.Document(theme: theme, title: tr('{0} Sonuçlarım kartları', [exam.name]), author: tr('Netice'));
  const mm = PdfPageFormat.mm;
  final until = expires == null ? tr('Süresiz') : tr('Son gün: {0}', [L10n.date(expires)]);
  final qr = pw.Barcode.qrCode(errorCorrectLevel: pw.BarcodeQRCorrectionLevel.low);

  pw.Widget card(PublishedResult it, double w, double h, double qrSize, double scale) {
    final s = it.student;
    final fs = scale;
    final showPin = keyType == ResultKeyType.pin && pinOnCard && it.pin != null;
    return pw.Container(
      width: w,
      height: h,
      padding: pw.EdgeInsets.all(8 * fs),
      decoration: const pw.BoxDecoration(
        border: pw.Border(
          right: pw.BorderSide(color: _line, width: 0.6, style: pw.BorderStyle.dashed),
          bottom: pw.BorderSide(color: _line, width: 0.6, style: pw.BorderStyle.dashed),
        ),
      ),
      child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
        pw.Row(children: [
          pw.Container(
            padding: pw.EdgeInsets.symmetric(horizontal: 5 * fs, vertical: 1.5 * fs),
            decoration: pw.BoxDecoration(color: _emerald, borderRadius: pw.BorderRadius.circular(3 * fs)),
            // Yeşil zeminde yazı daima beyaz.
            child: pw.Text(tr('Sonuçlarım'),
                style: pw.TextStyle(fontSize: 7.5 * fs, fontWeight: pw.FontWeight.bold, color: PdfColors.white)),
          ),
          pw.SizedBox(width: 5 * fs),
          pw.Expanded(
            child: pw.Text(school.name, maxLines: 1, style: pw.TextStyle(fontSize: 6.5 * fs, color: _muted)),
          ),
        ]),
        pw.SizedBox(height: 4 * fs),
        pw.Text(s.fullName,
            maxLines: 1, style: pw.TextStyle(fontSize: 10.5 * fs, fontWeight: pw.FontWeight.bold, color: _ink)),
        pw.Text(
            [if (s.className.isNotEmpty) s.className, if (s.number.isNotEmpty) s.number, exam.name, L10n.date(exam.date)]
                .join(' · '),
            maxLines: 1,
            style: pw.TextStyle(fontSize: 6.5 * fs, color: _muted)),
        pw.SizedBox(height: 4 * fs),
        pw.Expanded(
          child: pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
            pw.SizedBox(
              width: qrSize,
              height: qrSize,
              child: pw.BarcodeWidget(barcode: qr, data: it.link, drawText: false, color: _ink),
            ),
            pw.SizedBox(width: 7 * fs),
            pw.Expanded(
              child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
                pw.Text(tr('1. Telefonunuzun kamerasıyla karekodu okutun.'), style: pw.TextStyle(fontSize: 7 * fs)),
                pw.SizedBox(height: 2 * fs),
                pw.Text('2. ${resultKeyPrompt(keyType)}', style: pw.TextStyle(fontSize: 7 * fs)),
                if (showPin) ...[
                  pw.SizedBox(height: 4 * fs),
                  pw.Container(
                    padding: pw.EdgeInsets.symmetric(horizontal: 6 * fs, vertical: 3 * fs),
                    decoration: pw.BoxDecoration(
                        color: _soft,
                        border: pw.Border.all(color: _emerald, width: 0.8),
                        borderRadius: pw.BorderRadius.circular(3 * fs)),
                    child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
                      pw.Text(tr('Şifre'), style: pw.TextStyle(fontSize: 6 * fs, color: _muted)),
                      // Dar kartta şifre iki satıra bölünmesin: sığmazsa küçülür.
                      pw.FittedBox(
                        fit: pw.BoxFit.scaleDown,
                        child: pw.Text('${it.pin!.substring(0, 3)} ${it.pin!.substring(3)}',
                            maxLines: 1,
                            style: pw.TextStyle(
                                fontSize: 13 * fs, fontWeight: pw.FontWeight.bold, color: _ink, letterSpacing: 1.5)),
                      ),
                    ]),
                  ),
                ],
                pw.Spacer(),
                pw.Text(until, style: pw.TextStyle(fontSize: 6.5 * fs, fontWeight: pw.FontWeight.bold, color: _ink)),
                pw.Text(tr('Netice uygulamasında da Sonuçlarım\'a ekleyebilirsiniz.'),
                    style: pw.TextStyle(fontSize: 5.8 * fs, color: _muted)),
              ]),
            ),
          ]),
        ),
        pw.SizedBox(height: 3 * fs),
        pw.Text(tr('Sonucunuz hiçbir sunucuda tutulmaz; yalnız bu karekodun içindedir. Kartı kimseyle paylaşmayın.'),
            style: pw.TextStyle(fontSize: 5.5 * fs, color: _muted)),
      ]),
    );
  }

  final (cols, rows, w, h, qrSize, scale, format) = switch (layout) {
    ResultCardLayout.eight => (2, 4, 105 * mm, 74.25 * mm, 36 * mm, 1.0, PdfPageFormat.a4),
    ResultCardLayout.four => (2, 2, 105 * mm, 148.5 * mm, 56 * mm, 1.35, PdfPageFormat.a4),
    ResultCardLayout.single => (1, 1, 210 * mm, 148 * mm, 80 * mm, 1.8, PdfPageFormat(210 * mm, 148 * mm)),
  };
  final per = cols * rows;
  // Kartlar sayfayı tam dolduruyordu (4 × 74,25 mm = 297 mm); yuvarlama
  // payıyla son satır sayfaya sığmıyor ve o öğrencilerin kartları hiç
  // basılmıyordu. Her karttan bir nokta (0,35 mm) kısılır.
  final cardH = h - 1;
  for (var p = 0; p < items.length; p += per) {
    final page = items.skip(p).take(per).toList();
    doc.addPage(pw.Page(
      textDirection: dir,
      pageFormat: format,
      margin: pw.EdgeInsets.zero,
      build: (_) => pw.Column(children: [
        for (var r = 0; r < (page.length / cols).ceil(); r++)
          pw.Row(children: [for (final it in page.skip(r * cols).take(cols)) card(it, w, cardH, qrSize, scale)]),
      ]),
    ));
  }
  if (keyType == ResultKeyType.pin && !pinOnCard) {
    doc.addPage(pw.MultiPage(
      textDirection: dir,
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.all(36),
      build: (_) => [
        pw.Text(tr('Şifre listesi (yalnız eğitmen için)'),
            style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold, color: _ink)),
        pw.Text('${exam.name} · ${exam.className} · $until', style: const pw.TextStyle(fontSize: 9, color: _muted)),
        pw.SizedBox(height: 10),
        pw.TableHelper.fromTextArray(
          headers: [tr('Öğrenci'), tr('Numara'), tr('Şifre')],
          data: [
            for (final it in items) [it.student.fullName, it.student.number, it.pin ?? ''],
          ],
          headerStyle: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold),
          cellStyle: const pw.TextStyle(fontSize: 9),
          border: pw.TableBorder.all(color: _line, width: 0.5),
        ),
      ],
    ));
  }
  if (items.isEmpty) {
    doc.addPage(pw.Page(textDirection: dir, build: (_) => pw.Center(child: pw.Text(tr('Henüz okunan kâğıt yok.')))));
  }
  return doc.save();
}
