// Açılış animasyonunun karelerini çıkarır (önizleme videosu için):
//   flutter test tool/acilis_video_test.dart --dart-define=SAHNE=sinav --dart-define=GECE=0
//   → build/acilis_video/<sahne>_<gunduz|gece>/0000.png ... (25 kare/sn)
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../test/demo.dart';
import 'package:netice_sinav/ui/splash_screen.dart';

import 'ekranlar_test.dart' as e;

void main() {
  testWidgets('açılış kareleri', (tester) async {
    await tester.runAsync(e.loadFonts);
    const sahne = String.fromEnvironment('SAHNE', defaultValue: 'sinav');
    const gece = bool.fromEnvironment('GECE');
    final p = demoProgress();
    const n = 80; // 3,2 sn × 25
    for (var i = 0; i <= n; i++) {
      await e.shot(tester, e.app(p, gece, SplashScreen(style: sahne, night: gece, freezeAt: i / n)), const Size(390, 844),
          '../acilis_video/${sahne}_${gece ? 'gece' : 'gunduz'}/${i.toString().padLeft(4, '0')}');
    }
  });
}
