import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:netice/omr/form_code.dart';
import 'package:netice/omr/form_layout.dart';
import 'package:netice/omr/form_raster.dart';
import 'package:netice/omr/omr_reader.dart';
import 'package:netice/omr/sheet_reader.dart';

/// Silik basılmış (fotokopi) formlar tarayıcının besleyicisinden geçerken
/// hafifçe esneyip ters ya da yan taranınca daire çemberleri kâğıttan zor
/// ayrılır: yön çemberlerle bulunamaz, kâğıt ters okunurdu (2026-12-04,
/// 387 kâğıtlık toplu PDF'te "1D 0Y 19B"). Yön artık sol kenardaki makine
/// kodu şeridinden bulunur.
void main() {
  const spec = ReadSpec(questions: 20, choices: 5, booklets: 2, digits: 10);
  final layout = FormLayout(questionCount: 20, choiceCount: 5, booklets: 2, digits: 10);
  final rnd = math.Random(7);
  // Öğrenci yalnız son soruları işaretlemiş: ilk sorularda çember puanına
  // katkı yok.
  final key = {for (var q = 14; q < 20; q++) q: [rnd.nextInt(5)]};
  final code = FormCode(examCode: 4321, studentNumber: FormCode.keyOf('23330008'));
  final form = FormRaster(layout).render(
    answers: key,
    studentNumber: '0023330008',
    booklet: 0,
    fillShade: 15,
    code: code,
  );

  /// Silik baskı + besleyici esnemesi + yön + JPEG.
  img.Image scan(int turns, {double warp = 7, bool breakCode = false}) {
    final noise = math.Random(turns + 11);
    final w = form.width, h = form.height;
    final out = img.Image(width: w, height: h, numChannels: 3);
    // Şeritte iki kareyi sil (yırtık, leke): sağlama tutmaz.
    final src = breakCode ? form.clone() : form;
    if (breakCode) {
      final k = w / FormLayout.pageWidth;
      final ones = [for (var i = 1; i < FormCode.cells - 1; i++) if (code.encode()[i]) i];
      for (final i in [ones[2], ones[ones.length ~/ 2]]) {
        final c = FormCode.cell(i);
        img.fillRect(src, x1: ((c.x - 2) * k).round(), y1: ((c.y - 2) * k).round(), x2: ((c.x + 2) * k).round(), y2: ((c.y + 2) * k).round(), color: img.ColorRgb8(255, 255, 255));
      }
    }
    for (var y = 0; y < h; y++) {
      // Besleyici kâğıdı ortada ~1 mm esnetir.
      final sy = (y - warp * math.sin(math.pi * y / h)).round().clamp(0, h - 1);
      for (var x = 0; x < w; x++) {
        final p = src.getPixel(x, sy);
        var v = p.luminance.toInt();
        // Gri basılı çizgiler (daire çemberleri, yazılar) neredeyse kaybolur; siyah kareler ve kurşun kalem kalır.
        if (v > 30) v = 255 - ((255 - v) * 0.05).round();
        // Tarayıcı kumlanması.
        v = (v + noise.nextInt(31) - 15).clamp(0, 255);
        out.setPixelRgb(x, y, v, v, v);
      }
    }
    final rot = img.copyRotate(out, angle: 90 * turns + 0.4, interpolation: img.Interpolation.linear);
    final bg = img.Image(width: rot.width + 40, height: rot.height + 40, numChannels: 3);
    img.fill(bg, color: img.ColorRgb8(252, 252, 252));
    img.compositeImage(bg, rot, dstX: 20, dstY: 20);
    return img.decodeJpg(img.encodeJpg(bg, quality: 70))!;
  }

  for (final turns in [0, 1, 2, 3]) {
    test('silik ve esnemiş form ${turns * 90}° dönük: doğru yönde okunur', () {
      final r = readSheet(GrayImage.fromImage(scan(turns)), spec, fromFile: true);
      expect(r.studentNumber, '0023330008', reason: '${turns * 90}°');
      for (var q = 0; q < 20; q++) {
        expect(r.questions[q].answer.marked, (key[q] ?? const <int>[]).toSet(), reason: '${turns * 90}° soru ${q + 1}');
      }
    });
  }

  for (final turns in [1, 2, 3]) {
    test('şeritte kare eksik, kod sağlaması tutmuyor: yön yine şeritten bulunur (${turns * 90}°)', () {
      final g = GrayImage.fromImage(scan(turns, breakCode: true));
      final r = OmrReader(layout).read(g);
      expect(r.code, isNull, reason: 'deneme gerçekten sağlamasız olmalı');
      expect(r.studentNumber, '0023330008', reason: '${turns * 90}°');
    });
  }
}
