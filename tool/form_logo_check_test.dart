// Optik formdaki kurum logosunun okumayı bozmadığını denetler (CI dışı):
//   flutter test tool/form_logo_check_test.dart            → PDF'leri üretir
//   pdftoppm -r 150 -png build/form_logo/<ad>.pdf build/form_logo/<ad>
//   flutter test tool/form_logo_check_test.dart            → PNG'leri doldurup okur
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:netice/core/models.dart';
import 'package:netice/omr/form_layout.dart';
import 'package:netice/omr/omr_reader.dart';
import 'package:netice/reports/pdf_documents.dart';

/// Koyu, dolu bir logo (en kötü durum: köşe karesine benzeyen kara alanlar).
Uint8List darkLogo() {
  final im = img.Image(width: 300, height: 300)..clear(img.ColorRgb8(255, 255, 255));
  img.fillRect(im, x1: 10, y1: 10, x2: 290, y2: 290, color: img.ColorRgb8(10, 20, 50));
  img.fillCircle(im, x: 150, y: 150, radius: 90, color: img.ColorRgb8(200, 160, 60));
  return Uint8List.fromList(img.encodePng(im));
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const key = 'ABCDEABCDEABCDEABCDEABCDEABCDE';
  final exam = Exam.fromKeyString(id: 'logo', name: 'Logo Denemesi', className: '9-A', key: key);
  const student = Student(id: '1', firstName: 'Ada', lastName: 'Er', number: '1042', className: '9-A');
  const school = SchoolInfo(name: 'Atatürk Anadolu Lisesi');
  final dir = Directory('build/form_logo')..createSync(recursive: true);

  test('formlar', () async {
    File('${dir.path}/logolu.pdf').writeAsBytesSync(await buildFormsPdf(exam, const [student], school: school, logo: darkLogo()));
    File('${dir.path}/logosuz.pdf').writeAsBytesSync(await buildFormsPdf(exam, const [student], school: school));
  });

  for (final name in ['logolu', 'logosuz']) {
    test('$name formu okunur', () {
      final f = File('${dir.path}/$name-1.png');
      if (!f.existsSync()) return;
      final im = img.decodeImage(f.readAsBytesSync())!;
      final pxPerMm = im.width / FormLayout.pageWidth;
      final layout = FormLayout(questionCount: key.length, choiceCount: 5, digits: exam.numberDigits);
      for (var q = 0; q < key.length; q++) {
        final p = layout.answerBubble(q, key.codeUnitAt(q) - 65);
        img.fillCircle(im, x: (p.x * pxPerMm).round(), y: (p.y * pxPerMm).round(), radius: (2.0 * pxPerMm).round(), color: img.ColorRgb8(30, 30, 30));
      }
      final r = OmrReader(layout).read(GrayImage.decode(Uint8List.fromList(img.encodePng(im)))!);
      for (var q = 0; q < key.length; q++) {
        expect(r.questions[q].answer.marked, {key.codeUnitAt(q) - 65}, reason: '$name soru ${q + 1}');
      }
      expect(r.code, isNotNull, reason: '$name makine kodu');
    });
  }
}
