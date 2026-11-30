import 'package:flutter_test/flutter_test.dart';
import 'dart:typed_data';

import 'package:image/image.dart' as img;
import 'package:netice/core/results_inbox.dart';
import 'package:netice/core/results_link.dart';
import 'package:qr/qr.dart';

void main() {
  test('Sonuç bağlantısı şifrelenir ve doğru anahtarla çözülür', () async {
    final payload = {'n': 'Ayşe Y.', 's': 'Matematik 1', 'p': 85.0, 'ds': [['Türkçe', 30, 5, 5, 28.75]]};
    final sw = Stopwatch()..start();
    final link = await ResultLink.encode(payload,
        keyType: ResultKeyType.pin, secret: '482 913', expires: DateTime(2027, 6, 30));
    // ignore: avoid_print
    print('şifreleme ${sw.elapsedMilliseconds} ms, ${link.length} karakter');
    expect(link, startsWith('${ResultLink.base}#'));
    final info = ResultLink.inspect(link)!;
    expect(info.keyType, ResultKeyType.pin);
    expect(info.expires, DateTime.utc(2027, 6, 30));
    expect(info.expiredAt(DateTime(2027, 6, 30, 23)), isFalse);
    expect(info.expiredAt(DateTime(2027, 7, 1, 1)), isTrue);
    expect(await ResultLink.decode(link, '482913'), payload);
    expect(await ResultLink.decode(link, '482914'), isNull);
    // Başlık (son gün) değiştirilirse açılmaz.
    final bozuk = link.replaceFirst('#AX', '#AY');
    if (bozuk != link) expect(await ResultLink.decode(bozuk, '482913'), isNull);
  });

  test('Kişisel şifre 6 hanelidir', () {
    for (var i = 0; i < 50; i++) {
      expect(ResultLink.randomPin(), matches(RegExp(r'^[1-9]\d{5}$')));
    }
  });

  test('Karekod fotoğraftan okunur', () async {
    final link = await ResultLink.encode({'n': 'Ali K.', 'q': '++-0' * 25}, keyType: ResultKeyType.number, secret: '1234');
    final qr = QrImage(QrCode.fromData(data: link, errorCorrectLevel: QrErrorCorrectLevel.L));
    const px = 8, quiet = 4;
    final size = (qr.moduleCount + quiet * 2) * px;
    final im = img.Image(width: size + 200, height: size + 300)..clear(img.ColorRgb8(240, 236, 228));
    for (var y = 0; y < qr.moduleCount; y++) {
      for (var x = 0; x < qr.moduleCount; x++) {
        if (qr.isDark(y, x)) {
          img.fillRect(im, x1: 100 + (x + quiet) * px, y1: 150 + (y + quiet) * px, x2: 100 + (x + quiet + 1) * px - 1,
              y2: 150 + (y + quiet + 1) * px - 1, color: img.ColorRgb8(15, 27, 61));
        }
      }
    }
    final text = await readQrFromImage(Uint8List.fromList(img.encodeJpg(im, quality: 85)));
    expect(text, link);
    expect(await ResultLink.decode(text!, '1234'), isNotNull);
  });
}
