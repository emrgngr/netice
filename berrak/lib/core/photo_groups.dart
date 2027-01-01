import 'dart:typed_data';

import 'package:image/image.dart' as img;

/// Fotoğrafın 64 bitlik parmak izi: 9×8 gri küçük resimde komşu parlaklık
/// farkları. Benzer fotoğrafların izi birkaç bit ayrılır.
/// Düz renkli görüntünün izi ayırt edici olmadığından null döner.
int? photoHash(Uint8List thumb) {
  final d = img.decodeImage(thumb);
  return d == null ? null : _hash(d);
}

/// Küçük resimden iz ve netlik birlikte çıkar (resim bir kez açılır).
({int? hash, bool blurry}) photoLook(Uint8List thumb) {
  final d = img.decodeImage(thumb);
  return d == null ? (hash: null, blurry: false) : (hash: _hash(d), blurry: _blurry(d));
}

/// Belirgin biçimde bulanık mı? Kenar gücü (Laplace) fotoğrafın kendi
/// karşıtlığına oranlanır; böylece loş ama net fotoğraf bulanık sayılmaz.
/// Düz renkli görüntü için karar verilmez.
bool _blurry(img.Image d) {
  final w = d.width, h = d.height;
  if (w < 32 || h < 32) return false;
  final l = Float64List(w * h);
  var i = 0;
  for (final p in d) {
    l[i++] = p.luminance.toDouble();
  }
  double spread(Iterable<double> v) {
    var n = 0, a = 0.0, b = 0.0;
    for (final x in v) {
      n++;
      a += x;
      b += x * x;
    }
    return b / n - (a / n) * (a / n);
  }

  final all = spread(l);
  if (all < 60) return false;
  Iterable<double> edges() sync* {
    for (var y = 1; y < h - 1; y++) {
      for (var x = 1; x < w - 1; x++) {
        final k = y * w + x;
        yield 4 * l[k] - l[k - 1] - l[k + 1] - l[k - w] - l[k + w];
      }
    }
  }

  return spread(edges()) / all < .02;
}

int? _hash(img.Image d) {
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
