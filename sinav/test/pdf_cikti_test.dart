import 'package:flutter_test/flutter_test.dart';
import 'package:netice_sinav/core/content.dart';
import 'package:netice_sinav/core/pdf_export.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('konu PDF olur (anlatım, hap, soru, cevap anahtarı)', () async {
    final t = Content.topicsOf('kpss_lisans').first;
    final s = Content.subjectOfTopic(t.id)!.name;
    final b = await buildStudyPdf(
      PdfRequest(title: t.title, subtitle: s, fileName: 'x', topics: await pdfTopics([(t, s)])),
      PdfOptions(questionLimit: 10),
    );
    expect(String.fromCharCodes(b.take(5)), '%PDF-');
    expect(b.length, greaterThan(10000));
  });

  test('çözülmüş test sonucu PDF olur', () async {
    final qs = Content.questionsOf('kpss_lisans').take(12).toList();
    final b = await buildStudyPdf(
      PdfRequest(title: 'Sonuç', fileName: 'x', questions: qs, answers: [for (var i = 0; i < qs.length; i++) i.isEven ? qs[i].answer : null]),
      PdfOptions(),
    );
    expect(String.fromCharCodes(b.take(5)), '%PDF-');
  });

  test('dosya adı güvenli', () {
    expect(pdfFileName('KPSS · Tarih/Coğrafya'), 'Netice_Sinav_KPSS_Tarih_Coğrafya');
  });
}
