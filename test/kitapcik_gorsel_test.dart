import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:netice/bank/bank_models.dart';
import 'package:netice/bank/booklet_builder.dart';
import 'package:netice/core/models.dart';
import 'package:netice/reports/booklet_pdf.dart';

/// Kitapçıkta aynı görsel (logo, soru görseli) belgeye bir kez gömülür;
/// A–D kitapçıklarında her kullanımda yeniden gömülünce PDF şişiyor ve
/// telefonda önizleme "Out of Memory" veriyordu.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('görseller her kitapçık türünde yeniden gömülmez', () async {
    final noise = img.Image(width: 900, height: 600);
    for (final p in noise) {
      p
        ..r = (p.x * 7 + p.y * 13) % 256
        ..g = (p.x * p.y) % 256
        ..b = (p.x ^ p.y) % 256;
    }
    final photo = Uint8List.fromList(img.encodeJpg(noise, quality: 90));
    final qs = [
      for (var i = 0; i < 12; i++)
        BankQuestion(
          id: 'q$i',
          subject: 'Fen',
          topic: 'Konu',
          text: 'Soru $i: Görseldeki deney düzeneğinde hangisi doğrudur?',
          imageId: 'g',
          choices: const ['Bir', 'İki', 'Üç', 'Dört'],
          correct: const {0},
          created: DateTime(2026),
          updated: DateTime(2026),
        ),
    ];
    final plan = BookletPlan.build(qs, const BookletOptions(title: 'Deneme', bookletCount: 4, logoId: 'g'));
    final pdf = await buildBookletPdf(plan, school: const SchoolInfo(), image: (id) => id == 'g' ? photo : null);
    // Görsel tek başına ~photo.length; 4 kitapçık × 12 soru + logo yeniden
    // gömülseydi 40 katını aşardı.
    expect(pdf.length, lessThan(photo.length * 4));
  });
}
