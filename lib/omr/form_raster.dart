import 'package:image/image.dart' as img;

import '../core/id_fields.dart';
import 'form_code.dart';
import 'form_layout.dart';

/// Formu bir görüntüye çizer. Örnek (deneme) form, ekranda önizleme ve
/// okuma motorunun testleri için kullanılır. Basılı form için bkz.
/// `form_pdf.dart`.
class FormRaster {
  final FormLayout layout;

  /// Milimetre başına piksel (150 dpi ≈ 5.9).
  final double pxPerMm;

  FormRaster(this.layout, {this.pxPerMm = 150 / 25.4});

  int get width => (FormLayout.pageWidth * pxPerMm).round();
  int get height => (FormLayout.pageHeight * pxPerMm).round();

  /// Boş form. [answers] verilirse ilgili daireler doldurulur
  /// (soru indeksi → şık listesi). [studentNumber] 6 haneli olmalıdır.
  img.Image render({
    Map<int, List<int>> answers = const {},
    String? studentNumber,
    int fillShade = 45,
    int? booklet,
    FormCode? code,
    String? firstName,
    String? lastName,
    String? group,
    String? nationalId,
  }) {
    final im = img.Image(width: width, height: height, numChannels: 3);
    img.fill(im, color: img.ColorRgb8(255, 255, 255));

    for (final o in FormLayout.markerOrigins) {
      img.fillRect(
        im,
        x1: _p(o.x),
        y1: _p(o.y),
        x2: _p(o.x + FormLayout.markerSize),
        y2: _p(o.y + FormLayout.markerSize),
        color: img.ColorRgb8(0, 0, 0),
      );
    }

    final outline = img.ColorRgb8(120, 120, 120);
    final r = _p(layout.bubbleR);
    for (var q = 0; q < layout.questionCount; q++) {
      for (var c = 0; c < layout.choiceCount; c++) {
        final b = layout.answerBubble(q, c);
        img.drawCircle(im, x: _p(b.x), y: _p(b.y), radius: r, color: outline);
      }
    }
    final nr = _p(layout.numberR);
    for (var d = 0; d < layout.digits; d++) {
      for (var v = 0; v < 10; v++) {
        final b = layout.studentBubble(d, v);
        img.drawCircle(im, x: _p(b.x), y: _p(b.y), radius: nr, color: outline);
      }
    }

    if (layout.hasBooklets) {
      for (var k = 0; k < layout.booklets; k++) {
        final b = layout.bookletBubble(k);
        img.drawCircle(im, x: _p(b.x), y: _p(b.y), radius: _p(layout.bookletR), color: outline);
      }
    }

    // Kimlik bilgili formun ızgaraları.
    final geo = layout.idGeometry;
    final ids = layout.ids;
    final sr = _p(FormLayout.idBubbleR);
    void ring(Pt b) => img.drawCircle(im, x: _p(b.x), y: _p(b.y), radius: sr, color: outline);
    if (geo != null) {
      if (geo.name != null) {
        for (var part = 0; part < 2; part++) {
          for (var c = 0; c < IdFields.nameColumns; c++) {
            for (var row = 0; row < ids.alphabet.length; row++) {
              ring(geo.nameBubble(part, c, row));
            }
          }
        }
      }
      if (geo.group != null) {
        for (var c = 0; c < 3; c++) {
          for (var row = 0; row < (c < 2 ? 10 : ids.groupLetters.length); row++) {
            ring(geo.groupBubble(c, row));
          }
        }
      }
      if (geo.nationalId != null) {
        for (var d = 0; d < ids.idDigits; d++) {
          for (var v = 0; v < ids.idChars.length; v++) {
            ring(geo.idBubble(d, v));
          }
        }
      }
    }
    if (code != null) {
      final bits = code.encode();
      for (var i = 0; i < bits.length; i++) {
        if (!bits[i]) continue;
        final c = FormCode.cell(i);
        const h = FormCode.cellSize / 2;
        img.fillRect(im, x1: _p(c.x - h), y1: _p(c.y - h), x2: _p(c.x + h), y2: _p(c.y + h), color: img.ColorRgb8(0, 0, 0));
      }
    }

    final ink = img.ColorRgb8(fillShade, fillShade, fillShade);
    void fillBubble(Pt b) => img.fillCircle(im,
        x: _p(b.x), y: _p(b.y), radius: (r * 0.9).round(), color: ink);

    answers.forEach((q, choices) {
      for (final c in choices) {
        fillBubble(layout.answerBubble(q, c));
      }
    });
    void fillSmall(Pt b, double radius) =>
        img.fillCircle(im, x: _p(b.x), y: _p(b.y), radius: (_p(radius) * 0.9).round(), color: ink);
    if (booklet != null && layout.hasBooklets) fillSmall(layout.bookletBubble(booklet), layout.bookletR);
    if (studentNumber != null) {
      for (var d = 0; d < studentNumber.length && d < layout.digits; d++) {
        if (studentNumber[d] == ' ') continue;
        fillSmall(layout.studentBubble(d, int.parse(studentNumber[d])), layout.numberR);
      }
    }
    if (geo != null) {
      const s = FormLayout.idBubbleR;
      final letters = ids.alphabet;
      for (final (part, word) in [(0, firstName), (1, lastName)]) {
        if (word == null || geo.name == null) continue;
        for (var c = 0; c < word.length && c < IdFields.nameColumns; c++) {
          final row = letters.indexOf(word[c]);
          if (row >= 0) fillSmall(geo.nameBubble(part, c, row), s);
        }
      }
      if (group != null && geo.group != null) {
        // "09A" biçimi: iki hane ve şube harfi (boşluk = işaretsiz).
        for (var c = 0; c < 3 && c < group.length; c++) {
          final row = c < 2 ? int.tryParse(group[c]) : ids.groupLetters.indexOf(group[c]);
          if (row != null && row >= 0) fillSmall(geo.groupBubble(c, row), s);
        }
      }
      if (nationalId != null && geo.nationalId != null) {
        for (var d = 0; d < nationalId.length && d < ids.idDigits; d++) {
          final v = ids.idChars.indexOf(nationalId[d]);
          if (v >= 0) fillSmall(geo.idBubble(d, v), layout.idCharR);
        }
      }
    }
    return im;
  }

  int _p(double mm) => (mm * pxPerMm).round();
}
