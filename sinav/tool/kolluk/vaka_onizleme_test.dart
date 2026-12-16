// Suç ve vaka rehberi önizlemesi → build/kolluk_vaka/*.png
// flutter test tool/kolluk/vaka_onizleme_test.dart --dart-define=NETICE_APP=kolluk
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/flavor.dart';
import 'package:netice_sinav/core/progress.dart';
import 'package:netice_sinav/ui/kolluk_vaka_screen.dart';

import '../../test/demo.dart';
import '../ekranlar_test.dart' show app, loadFonts, shot;

Progress _p() {
  final p = demoProgress();
  p.activeExam = AppFlavor.defaultExam;
  return p;
}

void main() {
  testWidgets('suç ve vaka rehberi', (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(loadFonts);
    const tel = Size(390, 844);
    const pc = Size(1366, 820);
    for (final night in [false, true]) {
      final m = night ? 'gece' : 'gunduz';
      await shot(tester, app(_p(), night, const KollukVakaScreen()), tel, '../kolluk_vaka/tel_01_liste_$m');
      await shot(tester, app(_p(), night, const KollukVakaDetay(id: 'kasten_yaralama')), tel, '../kolluk_vaka/tel_02_yaralama_$m');
      if (night) continue;
      await shot(tester, app(_p(), night, const KollukVakaDetay(id: 'aile_ici_siddet')), tel, '../kolluk_vaka/tel_03_aile_$m', then: () async {
        await tester.drag(find.byType(Scrollable).first, const Offset(0, -700));
        await tester.pump(const Duration(milliseconds: 400));
      });
      await shot(tester, app(_p(), night, const KollukVakaDetay(id: null)), tel, '../kolluk_vaka/tel_04_her_olayda_$m');
      if (night) continue;
      await shot(tester, app(_p(), night, const KollukVakaScreen()), pc, '../kolluk_vaka/pc_01_liste_$m');
      await shot(tester, app(_p(), night, const KollukVakaDetay(id: 'dolandiricilik')), pc, '../kolluk_vaka/pc_02_dolandiricilik_$m');
    }
    debugDisableShadows = true;
  }, timeout: const Timeout(Duration(minutes: 30)));
}
