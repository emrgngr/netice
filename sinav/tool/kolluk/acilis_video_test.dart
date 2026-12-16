// Netice Kolluk açılış animasyonunun kareleri (önizleme videosu için):
//   flutter test tool/kolluk/acilis_video_test.dart --dart-define=NETICE_APP=kolluk \
//     --dart-define=GECE=true --dart-define=PC=true
//   → build/kolluk_acilis/<tel|pc>_<gunduz|gece>/0000.png ... (25 kare/sn)
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../test/demo.dart';
import 'package:netice_sinav/ui/splash_screen.dart';

import '../ekranlar_test.dart' as e;

void main() {
  testWidgets('kolluk açılış kareleri', (tester) async {
    await tester.runAsync(e.loadFonts);
    const gece = bool.fromEnvironment('GECE');
    const pc = bool.fromEnvironment('PC');
    final p = demoProgress();
    const n = 80; // 3,2 sn × 25
    final boyut = pc ? const Size(1366, 820) : const Size(390, 844);
    for (var i = 0; i <= n; i++) {
      await e.shot(tester, e.app(p, gece, SplashScreen(night: gece, freezeAt: i / n)), boyut,
          '../kolluk_acilis/${pc ? 'pc' : 'tel'}_${gece ? 'gece' : 'gunduz'}/${i.toString().padLeft(4, '0')}');
    }
  });
}
