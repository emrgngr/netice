// Netice Sınav'daki kolluk vitrini (tam kütüphane yerine "Netice Kolluk'u indir"
// kartı) → build/kolluk_vitrin/*.png. Seçeneksiz (Netice Sınav derlemesi):
//   flutter test tool/kolluk/vitrin_onizleme_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/ui/netice_kolluk_screen.dart';

import '../../test/demo.dart';
import '../ekranlar_test.dart' show app, loadFonts, shot;

void main() {
  testWidgets('kolluk vitrini', (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(loadFonts);
    for (final night in [false, true]) {
      final m = night ? 'gece' : 'gunduz';
      await shot(tester, app(demoProgress(), night, const NeticeKollukScreen()), const Size(390, 1500), '../kolluk_vitrin/tel_basla_$m');
      await shot(tester, app(demoProgress(), night, const NeticeKollukScreen(sekme: KollukSekme.mevzuat)), const Size(390, 900),
          '../kolluk_vitrin/tel_mevzuat_$m');
      await shot(tester, app(demoProgress(), night, const NeticeKollukScreen()), const Size(1400, 1000), '../kolluk_vitrin/pc_basla_$m');
    }
    debugDisableShadows = true;
  });
}
