// Netice Kolluk "Sınavım" sekmesi önizlemesi → build/kolluk_sinavim/*.png
// flutter test tool/kolluk/sinavim_onizleme_test.dart --dart-define=NETICE_APP=kolluk
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/ui/shell.dart';

import '../../test/demo.dart';
import '../ekranlar_test.dart' show app, loadFonts, shot;

void main() {
  testWidgets('kolluk sınavım', (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(loadFonts);
    for (final night in [false, true]) {
      final m = night ? 'gece' : 'gunduz';
      for (final (boy, on) in [(const Size(390, 2600), 'tel'), (const Size(1366, 1800), 'pc')]) {
        final p = demoProgress()..setActiveExam('guv_jsga');
        await shot(tester, app(p, night, const Shell(initialTab: 3)), boy, '../kolluk_sinavim/${on}_sinavim_$m');
      }
    }
    debugDisableShadows = true;
  });
}
