// Açılış animasyonunun kareleri:
//   flutter test tool/acilis_video_test.dart --dart-define=CIHAZ=tel|pc --dart-define=GECE=true --dart-define=KARE=30
import 'dart:io';
import 'dart:ui' as ui;

import 'package:berrak/ui/splash.dart';
import 'package:berrak/ui/theme.dart';
import 'package:flutter/animation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

const pc = String.fromEnvironment('CIHAZ', defaultValue: 'tel') == 'pc';
const night = bool.fromEnvironment('GECE');
const fps = int.fromEnvironment('KARE', defaultValue: 30);
// Tanıtım filminin kapanışı için başka boy: EN=1920 BOY=1080 (piksel).
const w = int.fromEnvironment('EN'), h = int.fromEnvironment('BOY');
const out = String.fromEnvironment('CIKTI', defaultValue: '/tmp/acilis');

void main() {
  testWidgets('kareler', (t) async {
    const scale = w > 0 ? (w > h ? 1.25 : 2.4) : pc ? 1.0 : 1.8;
    final size = w > 0 ? const ui.Size(w / scale, h / scale) : pc ? const ui.Size(1280, 800) : const ui.Size(400, 860);
    await t.runAsync(() async {
      final f = FontLoader('PlusJakartaSans');
      f.addFont(File('assets/fonts/PlusJakartaSans_800ExtraBold.ttf').readAsBytes().then((b) => ByteData.sublistView(b)));
      await f.load();
      final dir = Directory('$out/${w > 0 ? '${w}x$h' : pc ? 'pc' : 'tel'}_${night ? 'gece' : 'gunduz'}')..createSync(recursive: true);
      final n = Splash.length.inMilliseconds * fps ~/ 1000;
      for (var i = 0; i <= n; i++) {
        final r = ui.PictureRecorder();
        final c = ui.Canvas(r)..scale(scale);
        SplashPainter(AlwaysStoppedAnimation(i / n), night ? C.night : C.day).paint(c, size);
        final img = await r.endRecording().toImage((size.width * scale).round(), (size.height * scale).round());
        final b = await img.toByteData(format: ui.ImageByteFormat.png);
        File('${dir.path}/${i.toString().padLeft(4, '0')}.png').writeAsBytesSync(b!.buffer.asUint8List());
        img.dispose();
      }
    });
  }, timeout: const Timeout(Duration(minutes: 5)));
}
