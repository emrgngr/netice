// Sınav bilgi kartı önizlemesi → build/sinav_bilgi/*.png
// flutter test tool/sinav_bilgi_onizleme_test.dart [--dart-define=NETICE_APP=kolluk]
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/flavor.dart';
import 'package:netice_sinav/ui/shell.dart';
import 'package:netice_sinav/ui/sinav_bilgi_screen.dart';

import '../test/demo.dart';
import 'ekranlar_test.dart' show app, loadFonts, shot;

void main() {
  testWidgets('sınav bilgi kartı', (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(loadFonts);
    final kolluk = AppFlavor.kolluk;
    final on = kolluk ? 'kolluk' : 'sinav';
    final sinavlar = kolluk ? ['guv_komiser_terfi', 'guv_itfaiye', 'guv_ozel_guvenlik'] : ['kpss_lisans', 'oabt_turkce', 'tus'];
    const tel = Size(390, 2000), pc = Size(1366, 1700);
    for (final id in sinavlar) {
      final p = demoProgress()..setActiveExam(id);
      await shot(tester, app(p, false, SinavBilgiScreen(examId: id)), tel, '../sinav_bilgi/${on}_tel_$id');
    }
    final p = demoProgress()..setActiveExam(sinavlar.first);
    await shot(tester, app(p, true, SinavBilgiScreen(examId: sinavlar.first)), tel, '../sinav_bilgi/${on}_tel_gece');
    await shot(tester, app(p, false, SinavBilgiScreen(examId: sinavlar.first)), pc, '../sinav_bilgi/${on}_pc');
    await shot(tester, app(p, false, Shell(initialTab: kolluk ? 3 : 1)), tel, '../sinav_bilgi/${on}_tel_bolum');
    debugDisableShadows = true;
  });
}
