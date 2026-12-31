import 'dart:typed_data';

import 'package:berrak/core/photo_groups.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;

Uint8List pic(int Function(int x, int y) l, [int size = 72]) {
  final i = img.Image(width: size, height: size);
  for (final p in i) {
    final v = l(p.x * 72 ~/ size, p.y * 72 ~/ size).clamp(0, 255);
    p.setRgb(v, v, v);
  }
  return img.encodePng(i);
}

void main() {
  final t = DateTime(2026, 5, 1, 12);

  test('bit farkı', () {
    expect(hamming(0, 0), 0);
    expect(hamming(-1, 0), 64);
    expect(hamming(0x8000000000000000, 1), 2);
  });

  test('aynı kare açık ve küçük hâliyle eşleşir, başka kare eşleşmez, düz renk iz vermez', () {
    int a(int x, int y) => (x * 7 + y * 3) % 200;
    final h1 = photoHash(pic(a))!, h2 = photoHash(pic((x, y) => a(x, y) + 12, 144))!;
    final h3 = photoHash(pic((x, y) => 255 - (x * 2 + y) % 251))!;
    expect(hamming(h1, h2), lessThanOrEqualTo(7));
    expect(hamming(h1, h3), greaterThan(7));
    expect(photoHash(pic((_, _) => 120)), isNull);
  });

  test('seri çekim gruplanır, uzak tarihteki az benzer gruplanmaz, en büyük öne gelir', () {
    final g = groupSimilar([
      PhotoPrint('a', 0, t, 100),
      PhotoPrint('b', 7, t.add(const Duration(minutes: 1)), 200),
      PhotoPrint('c', 7, t.add(const Duration(days: 9)), 300),
      PhotoPrint('d', -1, t, 100),
    ]);
    expect([for (final x in g) [for (final p in x) p.id]], [['b', 'a']]);
  });
}
