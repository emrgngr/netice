// Kullanıcının gönderdiği gerçek yan tarama (2026-12-02): yatay A4 kâğıt
// dikey sayfaya sığdırılmış, düşük çözünürlük. Dört yönde ve farklı
// boyutlarda okunmalı (telefonda galeri/PDF, masaüstünde dosya okuma).
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:netice/omr/omr_reader.dart';
import 'package:netice/omr/sheet_reader.dart';

void main() {
  const spec = ReadSpec(questions: 20, choices: 5, booklets: 2, digits: 10);
  // 19 ve 20. sorular örnekte uygulama yazısının altında kalıyor.
  const answers = '144402132002403443';
  final src = img.decodeJpg(File('test/fixtures/yan_tarama_ornek.jpg').readAsBytesSync())!;

  String read(img.Image im) {
    final g = GrayImage.decode(img.encodeJpg(im, quality: 75))!;
    final r = readSheet(g, spec, fromFile: true);
    return '${r.studentNumber} ${r.questions.take(18).map((q) => q.answer.marked.join()).join()}';
  }

  for (final rot in [0, 90, 180, 270]) {
    test('yan tarama örneği $rot° döndürülmüş okunur', () {
      for (final w in [1131, 800, 600]) {
        final im = img.copyResize(src, width: w, height: (w * src.height / src.width).round(), interpolation: img.Interpolation.average);
        expect(read(rot == 0 ? im : img.copyRotate(im, angle: rot)), '0023330127 $answers', reason: 'genişlik $w');
      }
    });
  }

  test('yan tarama örneği farklı sayfa oranlarında okunur', () {
    for (final ar in [0.8, 0.9, 1.1, 1.25]) {
      for (final rot in [0, 180]) {
        final im = img.copyResize(src, width: 900, height: (900 * src.height / src.width * ar).round(), interpolation: img.Interpolation.average);
        expect(read(rot == 0 ? im : img.copyRotate(im, angle: rot)), '0023330127 $answers', reason: 'oran $ar, $rot°');
      }
    }
  });
}
