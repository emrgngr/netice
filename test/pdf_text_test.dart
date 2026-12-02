import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:netice/core/doc_text.dart';

/// Tek sayfalık, sıkıştırmasız bir PDF (içerik akışı verilir).
Uint8List _pdf(String content) {
  final objs = [
    '<< /Type /Catalog /Pages 2 0 R >>',
    '<< /Type /Pages /Kids [3 0 R] /Count 1 >>',
    '<< /Type /Page /Parent 2 0 R /MediaBox [0 0 595 842] /Resources << /Font << /F1 5 0 R >> >> /Contents 4 0 R >>',
    '<< /Length ${content.length} >>\nstream\n$content\nendstream',
    '<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica /FirstChar 32 /Widths [278 278 355 556 556 889 667 191 333 333 389 584 278 333 278 278 556 556 556 556 556 556 556 556 556 556 278 278 584 584 584 556 1015 667 667 722 722 667 611 778 722 278 500 667 556 833 722 778 667 778 722 667 611 722 667 944 667 667 611 278 278 278 469 556 333 556 556 500 556 556 278 556 556 222 222 500 222 833 556 556 556 556 333 500 278 556 500 722 500 500 500] >>',
  ];
  final b = StringBuffer('%PDF-1.4\n');
  for (var i = 0; i < objs.length; i++) {
    b.write('${i + 1} 0 obj\n${objs[i]}\nendobj\n');
  }
  b.write('trailer\n<< /Root 1 0 R >>\n%%EOF');
  return Uint8List.fromList(latin1.encode(b.toString()));
}

void main() {
  test('harfleri tek tek konumlayan PDF (Chrome, harf aralıklı başlık) boşluksuz okunur', () {
    final t = pdfText(File('test/fixtures/harf_aralikli.pdf').readAsBytesSync());
    expect(t, contains('ÖĞRENCİ DERS NOTU · 1. HAFTA'));
    expect(t, contains('Mesleki Yazışma-1 Resmî Yazının Temelleri ve Yazışma Ortamları'));
    expect(t, contains('Bu notu nasıl kullanmalısın?'));
  });

  test('harf harf Td ile yazılan metinde gerçek kelime aralığı korunur', () {
    // "ab cd": her harf ayrı Td; b ile c arasında boşluk karakteri yok ama geniş aralık var.
    final t = pdfText(_pdf('BT /F1 10 Tf 1 0 0 1 50 700 Tm (a) Tj 5.56 0 Td (b) Tj 10 0 Td (c) Tj 5 0 Td (d) Tj ET'));
    expect(t.trim(), 'ab cd');
  });

  test('ActualText işaretli içerik (ToUnicode\'suz glif) doğru harfle okunur', () {
    final t = pdfText(_pdf('BT /F1 10 Tf 1 0 0 1 50 700 Tm (Y) Tj 6.67 0 Td '
        '/Span << /ActualText (a) >> BDC (\\001) Tj EMC 5.56 0 Td (z) Tj 5 0 Td '
        '/Span << /ActualText <FEFF0131> >> BDC (\\002) Tj EMC ET'));
    expect(t.trim(), 'Yazı');
  });
}
