import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:netice/bank/bank_models.dart';
import 'package:netice/core/models.dart';
import 'package:netice/core/pdf_pages.dart';
import 'package:netice/reports/notes_pdf.dart';

/// "Çalışma föyü" (bütün notlardan PDF): uzun notlar, uzun görseller ve
/// çok sayfalı föyler hatasız oluşmalı; önizleme sayfa sayısını doğru
/// okumalı (sayfalar ekrana geldikçe tek tek çizilir).
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  BankNote note(String id, String body, {List<String> images = const []}) => BankNote(
        id: id,
        subject: 'Fen Bilimleri',
        topic: 'Konu $id',
        body: body,
        imageIds: images,
        created: DateTime(2026),
        updated: DateTime(2026),
      );

  test('uzun satırlar cümle sınırından bölünür', () {
    final long = 'Hücre canlının en küçük yapı birimidir. ' * 200;
    final parts = splitLongLine(long);
    expect(parts.length, greaterThan(5));
    expect(parts.every((p) => p.length <= 1200), isTrue);
    expect(parts.join(' ').replaceAll(RegExp(r'\s+'), ' ').trim(), long.replaceAll(RegExp(r'\s+'), ' ').trim());
    expect(splitLongLine('kısa'), ['kısa']);
  });

  test('bir sayfadan uzun notlar ve uzun görsellerle föy oluşur', () async {
    final tall = Uint8List.fromList(img.encodeJpg(img.Image(width: 300, height: 3000)..clear(img.ColorRgb8(200, 220, 240))));
    final notes = [
      // PDF'ten alınmış tek paragraflık çok uzun metin.
      note('a', 'Fotosentez bitkilerin besin üretmesidir. ' * 600),
      // Yüzlerce satırlık not.
      note('b', [for (var i = 0; i < 400; i++) 'Satır $i: mitoz ve mayoz bölünme karşılaştırması.'].join('\n')),
      note('c', 'Kısa not', images: ['tall']),
      for (var i = 0; i < 60; i++) note('n$i', 'Hap bilgi $i\n\nAçıklama satırı.\n• Madde bir\n• Madde iki'),
    ];
    final pdf = await buildNotesPdf(
      title: 'Çalışma föyü',
      school: const SchoolInfo(),
      sections: [NotesSection('', notes)],
      image: (id) => id == 'tall' ? tall : null,
    );
    final pages = pdfPageCount(pdf);
    expect(pages, isNotNull);
    expect(pages!, greaterThan(20));

    final one = await buildNoteDocumentPdf(note: notes.first, school: const SchoolInfo(), image: (_) => tall);
    expect(pdfPageCount(one)!, greaterThan(3));
  });
}
