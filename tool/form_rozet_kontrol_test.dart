// Optik formdaki mağaza rozetlerinin ve karekodun okumayı bozmadığını denetler:
//   flutter test tool/form_rozet_kontrol_test.dart        → PDF'leri üretir
//   for f in build/form_rozet/*.pdf; do pdftoppm -r 150 -png -f 1 -l 1 "$f" "${f%.pdf}"; done
//   flutter test tool/form_rozet_kontrol_test.dart        → PNG'leri doldurup okur
// Her form düz, 90/180/270 derece döndürülmüş, hafif eğik ve JPEG'e
// sıkıştırılmış hâliyle okunur.
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:netice/core/doc_badges.dart';
import 'package:netice/core/models.dart';
import 'package:netice/l10n/l10n.dart';
import 'package:netice/omr/form_layout.dart';
import 'package:netice/omr/kid_layout.dart';
import 'package:netice/omr/omr_reader.dart';
import 'package:netice/reports/brand_footer.dart';
import 'package:netice/reports/kid_pdf.dart';
import 'package:netice/reports/pdf_documents.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const key = 'ABCDEABCDEABCDEABCDEABCDEABCDEABCDEABCDE';
  final exam = Exam.fromKeyString(id: 'rozet', name: 'Rozet Denemesi', className: '9-A', key: key);
  const student = Student(id: '1', firstName: 'Ada', lastName: 'Er', number: '1042', className: '9-A');
  const school = SchoolInfo(name: 'Atatürk Anadolu Lisesi');
  final dir = Directory('build/form_rozet')..createSync(recursive: true);
  // Ad → (dil, ayar)
  final cases = <String, (String, DocBadgePrefs)>{
    'tr_rozetli': ('tr', const DocBadgePrefs()),
    'tr_karekodsuz': ('tr', const DocBadgePrefs(qr: false)),
    'en_rozetli': ('en', const DocBadgePrefs()),
    'ar_rozetli': ('ar', const DocBadgePrefs()),
    'de_rozetli': ('de', const DocBadgePrefs()),
    'ja_rozetli': ('ja', const DocBadgePrefs()),
    'kapali': ('tr', const DocBadgePrefs(enabled: false)),
  };

  test('formlar', () async {
    for (final e in cases.entries) {
      L10n.use(e.value.$1);
      await BrandAssets.load();
      DocBadgePrefs.current = e.value.$2;
      File('${dir.path}/${e.key}.pdf').writeAsBytesSync(await buildFormsPdf(exam, const [student], school: school));
      File('${dir.path}/${e.key}_anahtar.pdf').writeAsBytesSync(await buildAnswerKeyPdf(exam, school: school));
    }
    // Çocuk cevap kartları (dört kart, alttaki iki kartın altında şerit).
    L10n.use('tr');
    DocBadgePrefs.current = const DocBadgePrefs();
    final kid = Exam.fromKeyString(id: 'rozet_kid', name: 'Çocuk', className: '2-A', key: 'ABCABCABCA', choiceCount: 3);
    File('${dir.path}/cocuk_kartlari.pdf').writeAsBytesSync(await buildKidCardsPdf([
      (kid.copyWith(kidForm: true), const [student, student, student, student])
    ]));
    DocBadgePrefs.current = const DocBadgePrefs();
  });

  final layout = FormLayout(questionCount: key.length, choiceCount: 5, digits: exam.numberDigits);
  img.Image filled(img.Image im) {
    final pxPerMm = im.width / FormLayout.pageWidth;
    for (var q = 0; q < key.length; q++) {
      final p = layout.answerBubble(q, key.codeUnitAt(q) - 65);
      img.fillCircle(im, x: (p.x * pxPerMm).round(), y: (p.y * pxPerMm).round(), radius: (2.0 * pxPerMm).round(), color: img.ColorRgb8(30, 30, 30));
    }
    return im;
  }

  void expectRead(img.Image im, String why) {
    final r = OmrReader(layout).read(GrayImage.decode(Uint8List.fromList(img.encodePng(im)))!);
    for (var q = 0; q < key.length; q++) {
      expect(r.questions[q].answer.marked, {key.codeUnitAt(q) - 65}, reason: '$why soru ${q + 1}');
    }
    expect(r.code, isNotNull, reason: '$why makine kodu');
  }

  for (final name in cases.keys) {
    test('$name formu okunur (düz, döndürülmüş, eğik, JPEG)', () {
      final f = File('${dir.path}/$name-1.png');
      if (!f.existsSync()) return;
      final im = filled(img.decodeImage(f.readAsBytesSync())!);
      expectRead(im, '$name düz');
      for (final a in [90, 180, 270]) {
        expectRead(img.copyRotate(im, angle: a), '$name $a°');
      }
      final tilted = img.copyRotate(im, angle: 4, interpolation: img.Interpolation.linear);
      expectRead(tilted, '$name 4° eğik');
      final jpg = img.decodeJpg(img.encodeJpg(img.copyRotate(im, angle: -3, interpolation: img.Interpolation.linear), quality: 60))!;
      expectRead(jpg, '$name JPEG');
    });
  }

  test('çocuk kartı (alt sol kart + şerit) bulunur', () {
    final f = File('${dir.path}/cocuk_kartlari-1.png');
    if (!f.existsSync()) return;
    final im = img.decodeImage(f.readAsBytesSync())!;
    // Alt sol kart, sayfanın alt kenarına kadar (rozet şeridi dahil) kesilmiş gibi.
    final crop = img.copyCrop(im, x: 0, y: im.height ~/ 2, width: im.width ~/ 2, height: im.height ~/ 2);
    final r = KidReader(KidLayout(questionCount: 10, choiceCount: 3)).read(GrayImage.fromImage(crop));
    expect(r.questions.length, 10);
    expect(r.code, isNotNull, reason: 'çocuk kartı makine kodu');
  });
}
