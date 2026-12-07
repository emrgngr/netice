// Büyük fotoğrafları telefonun kendi görüntü çözücüsüyle, istenen boyuta
// küçülterek açar.
//
// image paketinin decodeImage'i görseli Dart belleğinde TAM boyutta açar:
// 48 MP bir telefon fotoğrafı tek başına ~200 MB tutar ve uygulama
// "Out of Memory" verir (logo yükleme, görsel kesme). Burada çözücüye hedef
// boyut verilir; telefon görseli daha açarken küçültür, bellek az kullanılır.

import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:image/image.dart' as img;

/// [bytes] görselini en uzun kenarı en çok [maxSide] piksel olacak biçimde
/// açar (küçükse olduğu gibi). Açılamazsa null.
Future<ui.Image?> decodeScaled(Uint8List bytes, int maxSide) async {
  try {
    // Arabellek çözücüye devredilir; çözücü kendisi bırakır.
    final buf = await ui.ImmutableBuffer.fromUint8List(bytes);
    final codec = await ui.instantiateImageCodecWithSize(buf, getTargetSize: (w, h) {
      final big = math.max(w, h);
      if (big <= maxSide) return ui.TargetImageSize(width: w, height: h);
      final s = maxSide / big;
      return ui.TargetImageSize(width: math.max(1, (w * s).round()), height: math.max(1, (h * s).round()));
    });
    final frame = await codec.getNextFrame();
    codec.dispose();
    return frame.image;
  } catch (_) {
    return null;
  }
}

/// Küçültülmüş PNG (saydamlık korunur). Açılamazsa null.
Future<Uint8List?> shrinkToPng(Uint8List bytes, int maxSide) async {
  final im = await decodeScaled(bytes, maxSide);
  if (im == null) return null;
  try {
    final d = await im.toByteData(format: ui.ImageByteFormat.png);
    return d?.buffer.asUint8List();
  } finally {
    im.dispose();
  }
}

/// Küçültülmüş görseli image paketinin biçimine çevirir (ham RGBA,
/// yeniden sıkıştırma yok). Ayrı iş parçacığına gönderilebilir.
Future<img.Image?> decodeScaledImage(Uint8List bytes, int maxSide) async {
  final im = await decodeScaled(bytes, maxSide);
  if (im == null) return null;
  try {
    final d = await im.toByteData(format: ui.ImageByteFormat.rawStraightRgba);
    if (d == null) return null;
    return img.Image.fromBytes(width: im.width, height: im.height, bytes: d.buffer, numChannels: 4, order: img.ChannelOrder.rgba);
  } finally {
    im.dispose();
  }
}
