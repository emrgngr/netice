import 'dart:typed_data';

import 'package:image/image.dart' as img;

/// Fotoğrafın 64 bitlik parmak izi: 9×8 gri küçük resimde komşu parlaklık
/// farkları. Benzer fotoğrafların izi birkaç bit ayrılır.
/// Düz renkli görüntünün izi ayırt edici olmadığından null döner.
int? photoHash(Uint8List thumb) {
  final d = img.decodeImage(thumb);
  if (d == null) return null;
  final s = img.copyResize(d, width: 9, height: 8, interpolation: img.Interpolation.average);
  var h = 0, lo = 1e9, hi = -1.0;
  for (var y = 0; y < 8; y++) {
    for (var x = 0; x < 9; x++) {
      final l = s.getPixel(x, y).luminance.toDouble();
      if (l < lo) lo = l;
      if (l > hi) hi = l;
      if (x < 8) h = (h << 1) | (l > s.getPixel(x + 1, y).luminance ? 1 : 0);
    }
  }
  return hi - lo < 12 ? null : h;
}

int hamming(int a, int b) {
  var x = a ^ b;
  x -= (x >>> 1) & 0x5555555555555555;
  x = (x & 0x3333333333333333) + ((x >>> 2) & 0x3333333333333333);
  x = (x + (x >>> 4)) & 0x0f0f0f0f0f0f0f0f;
  return (x * 0x0101010101010101) >>> 56;
}

class PhotoPrint {
  final String id;
  final int hash;
  final DateTime at;
  final int pixels;
  const PhotoPrint(this.id, this.hash, this.at, this.pixels);
}

/// Benzer fotoğraf kümeleri. Aynı saat içinde çekilenlerde küçük farka izin
/// verilir (seri çekim); farklı zamanlardakiler neredeyse aynı olmalıdır.
/// Her kümenin ilki, en yüksek çözünürlüklü olandır: saklanması önerilir.
List<List<PhotoPrint>> groupSimilar(List<PhotoPrint> all) {
  final list = [...all]..sort((a, b) => a.at.compareTo(b.at));
  final used = <int>{};
  final out = <List<PhotoPrint>>[];
  for (var i = 0; i < list.length; i++) {
    if (used.contains(i)) continue;
    final g = [list[i]];
    for (var k = i + 1; k < list.length; k++) {
      if (used.contains(k)) continue;
      final near = list[k].at.difference(list[i].at) < const Duration(hours: 1);
      if (hamming(list[i].hash, list[k].hash) <= (near ? 7 : 1)) {
        g.add(list[k]);
        used.add(k);
      }
    }
    if (g.length > 1) {
      g.sort((a, b) => b.pixels != a.pixels ? b.pixels.compareTo(a.pixels) : a.at.compareTo(b.at));
      out.add(g);
    }
  }
  return out;
}
