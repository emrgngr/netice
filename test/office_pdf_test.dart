import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:netice/core/doc_text.dart';
import 'package:netice/reports/office_pdf.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('Word belgesi biçimiyle PDF sayfalarına çevrilir', () async {
    final pdf = await officeToPdf(File('test/fixtures/ornek_not.docx').readAsBytesSync(), 'ornek_not.docx');
    expect(pdf, isNotNull);
    final out = Platform.environment['OFIS_PDF'];
    if (out != null) File('$out/word.pdf').writeAsBytesSync(pdf!);
    final text = pdfText(pdf!);
    for (final s in ['Mesleki Yazışma', 'resmî yazının', 'Muhatap', 'Başlığı yaz.', 'E-12345678-010.01', 'Şekil 1']) {
      expect(text, contains(s));
    }
  });

  test('Excel dosyası ızgaralı tablo olarak PDF olur', () async {
    final pdf = await officeToPdf(File('test/fixtures/ornek_tablo.xlsx').readAsBytesSync(), 'ornek_tablo.xlsx');
    expect(pdf, isNotNull);
    final out = Platform.environment['OFIS_PDF'];
    if (out != null) File('$out/excel.pdf').writeAsBytesSync(pdf!);
    final text = pdfText(pdf!);
    for (final s in ['9-A Notlar', 'Ayşe Yılmaz', 'Matematik', 'Konular', 'Bölümleri sayar']) {
      expect(text, contains(s));
    }
  });

  test('desteklenmeyen dosya null döner', () async {
    expect(await officeToPdf(File('test/fixtures/ornek_tablo.xlsx').readAsBytesSync(), 'x.txt'), isNull);
  });
}
