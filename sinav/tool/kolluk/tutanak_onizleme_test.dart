// Tutanak taslakları önizlemesi → build/kolluk_tutanak/*.png
// flutter test tool/kolluk/tutanak_onizleme_test.dart --dart-define=NETICE_APP=kolluk
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/ui/kolluk_araclar.dart';

import '../../test/demo.dart';
import '../ekranlar_test.dart' show app, loadFonts, shot;

void main() {
  testWidgets('tutanak taslakları', (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(loadFonts);
    for (final night in [false, true]) {
      final m = night ? 'gece' : 'gunduz';
      await shot(tester, app(demoProgress(), night, const KollukTutanakScreen()), const Size(390, 2400), '../kolluk_tutanak/tel_liste_$m');
      await shot(tester, app(demoProgress(), night, const KollukTutanakScreen()), const Size(1400, 1800), '../kolluk_tutanak/pc_liste_$m');
      await shot(tester, app(demoProgress(), night, const KollukTutanakScreen()), const Size(390, 1500), '../kolluk_tutanak/tel_ifade_$m', then: () async {
        await tester.enterText(find.byKey(const ValueKey('tutanak-ara')), 'ifade');
        await tester.pumpAndSettle();
        await tester.ensureVisible(find.byKey(const ValueKey('tutanak-ifade')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('tutanak-ifade')));
        await tester.pumpAndSettle();
        await tester.enterText(find.byType(TextField).first, '16.12.2026 14:30');
        await tester.pumpAndSettle();
      });
    }
    debugDisableShadows = true;
  });
}
