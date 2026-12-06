// Yapay zekânın çizdiği soru şekli (SVG) cihazda PNG'ye çevrilir; böylece
// kitapçık PDF'i, Word ve düzenleyici şekli sıradan bir soru görseli gibi kullanır.

import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../reports/pdf_documents.dart' show pdfTheme;

/// SVG'nin viewBox ölçüsü (yoksa 600×400).
(double, double) svgSize(String svg) {
  final m = RegExp(r'viewBox\s*=\s*"\s*[-\d.]+[\s,]+[-\d.]+[\s,]+([\d.]+)[\s,]+([\d.]+)\s*"').firstMatch(svg);
  final w = double.tryParse(m?.group(1) ?? '') ?? 600;
  final h = double.tryParse(m?.group(2) ?? '') ?? 400;
  return (w.clamp(40, 2000).toDouble(), h.clamp(40, 2000).toDouble());
}

/// SVG'yi tek sayfalık, şekil boyutunda PDF'e çizer.
/// Şekildeki yazılar (°, ğ, π…) için uygulamanın Unicode yazı tipi kullanılır.
Future<Uint8List> svgPdf(String svg) async {
  final (w, h) = svgSize(svg);
  final theme = await pdfTheme();
  final doc = pw.Document(theme: theme);
  doc.addPage(pw.Page(
    pageFormat: PdfPageFormat(w, h),
    margin: pw.EdgeInsets.zero,
    build: (_) => pw.Container(color: PdfColors.white, child: pw.SvgImage(
        svg: svg,
        width: w,
        height: h,
        customFontLookup: (family, style, weight) => weight == 'bold' || weight == '700' ? theme.defaultTextStyle.fontBold : theme.defaultTextStyle.font,
      )),
  ));
  return doc.save();
}

/// SVG'yi beyaz zeminli PNG'ye çevirir (yaklaşık 2 kat çözünürlük). Olmazsa null.
Future<Uint8List?> svgToPng(String svg, {double dpi = 144}) async {
  try {
    final bytes = await svgPdf(svg);
    await for (final r in Printing.raster(bytes, dpi: dpi)) {
      return await r.toPng();
    }
  } catch (_) {}
  return null;
}
