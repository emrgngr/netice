// Açılış sahnesi seçenekleri: kareler ve video kareleri.
// flutter test tool/acilis_secenekleri_test.dart [--dart-define=STYLES=tarama,zumrut] [--dart-define=VIDEO=true]
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/ui/splash_screen.dart';
import 'package:netice/ui/theme.dart';

import 'screenshots_test.dart' show loadFonts, shot;

const _styles = String.fromEnvironment('STYLES', defaultValue: 'klasik,tarama,zumrut,izgara,vitrin');
const _video = bool.fromEnvironment('VIDEO');
const _frames = String.fromEnvironment('FRAMES', defaultValue: '0.2,0.4,0.55,0.9');
const _devices = String.fromEnvironment('DEVICES', defaultValue: 'tel,pc');

void main() {
  testWidgets('açılış seçenekleri', (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(loadFonts);
    for (final style in _styles.split(',')) {
      for (final night in [false, true]) {
        for (final dev in _devices.split(',')) {
          final size = dev == 'tel' ? const Size(390, 844) : const Size(1366, 820);
          final times = _video ? [for (var i = 0; i <= 96; i++) i / 96] : [for (final f in _frames.split(',')) double.parse(f)];
          for (final (i, f) in times.indexed) {
            await shot(
                tester,
                MaterialApp(
                    debugShowCheckedModeBanner: false,
                    theme: NTheme.light(),
                    home: SplashScreen(next: const SizedBox(), night: night, freezeAt: f, style: style)),
                size,
                _video
                    ? 'acilis_video/${style}_${dev}_${night ? 'gece' : 'gunduz'}/f_${i.toString().padLeft(3, '0')}'
                    : 'acilis_secenek/${style}_${dev}_${night ? 'gece' : 'gunduz'}_${(f * 100).round()}');
          }
        }
      }
    }
    debugDisableShadows = true;
  });
}
