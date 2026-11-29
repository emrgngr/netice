import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:netice/omr/form_layout.dart';
import 'package:netice/omr/form_raster.dart';
import 'package:netice/omr/omr_reader.dart';
import 'package:netice/omr/sheet_reader.dart';

/// Tarayıcıda yan (yatay) konmuş kâğıtlar: tarama yan, ters ya da yatay
/// taranıp dikey A4 sayfaya sığdırılmış (köşe kareleri uzun dikdörtgen) olsa da
/// dosyadan/PDF'ten okuma doğru yönde okur.
void main() {
  const spec = ReadSpec(questions: 20, choices: 5, booklets: 2, digits: 10);
  final layout = FormLayout(questionCount: 20, choiceCount: 5, booklets: 2, digits: 10);
  final rnd = math.Random(3);
  final key = {for (var q = 0; q < 20; q++) q: [rnd.nextInt(5)]};
  final form = FormRaster(layout).render(answers: key, studentNumber: '0023330127', booklet: 1);

  /// Tarayıcı camı: kâğıt hafif eğik, kenarda gri pay, hafif bulanık JPEG.
  img.Image scan(int turns, {bool squeeze = false}) {
    final bg = img.Image(width: form.width + 60, height: form.height + 60, numChannels: 3);
    img.fill(bg, color: img.ColorRgb8(215, 215, 212));
    img.compositeImage(bg, form, dstX: 30, dstY: 30);
    var im = img.copyRotate(bg, angle: 90 * turns + 1.2, interpolation: img.Interpolation.linear);
    if (squeeze) im = img.copyResize(im, width: im.height, height: im.width, interpolation: img.Interpolation.average);
    im = img.gaussianBlur(im, radius: 1);
    return img.decodeJpg(img.encodeJpg(im, quality: 70))!;
  }

  void expectRead(img.Image im, String label) {
    final g = GrayImage.fromImage(im);
    final r = readSheet(g, spec, fromFile: true);
    expect(r.studentNumber, '0023330127', reason: label);
    expect(r.booklet, 1, reason: label);
    for (var q = 0; q < 20; q++) {
      expect(r.questions[q].answer.marked, key[q]!.toSet(), reason: '$label: soru ${q + 1}');
    }
    // Kontrol ekranındaki düzleştirilmiş görüntü dik A4 olur.
    final jpeg = img.decodeJpg(sheetJpeg(g, r, spec))!;
    expect(jpeg.height > jpeg.width, isTrue, reason: label);
  }

  for (final turns in [0, 1, 2, 3]) {
    test('tarama: ${turns * 90}° dönük', () => expectRead(scan(turns), '${turns * 90}°'));
  }
  for (final turns in [1, 3]) {
    test('yatay tarama dikey sayfaya sığdırılmış: ${turns * 90}°', () => expectRead(scan(turns, squeeze: true), 'sıkıştırılmış ${turns * 90}°'));
  }

  test('canlı kamera karesi ek deneme yapmaz (hızlı kalır)', () {
    expect(() => readSheet(GrayImage.fromImage(scan(1, squeeze: true)), spec), throwsA(isA<OmrException>()));
  });
}
