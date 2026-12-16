// Rakiplerde olmayan Netice Kolluk özellikleri: saha senaryoları, aday ön
// kontrolü (boy-kilo, renk görme), kolluk mülakat soruları → build/kolluk_rakip/*.png
// flutter test tool/kolluk/rakip_onizleme_test.dart --dart-define=NETICE_APP=kolluk
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/flavor.dart';
import 'package:netice_sinav/core/kolluk_senaryo.dart';
import 'package:netice_sinav/core/progress.dart';
import 'package:netice_sinav/l10n/l10n.dart';
import 'package:netice_sinav/ui/kolluk_aday_kontrol_screen.dart';
import 'package:netice_sinav/ui/kolluk_senaryo_screen.dart';
import 'package:netice_sinav/ui/security_screen.dart';

import '../../test/demo.dart';
import '../ekranlar_test.dart' show app, loadFonts, shot;

Progress _p() {
  final p = demoProgress();
  p.exams
    ..clear()
    ..addAll(['guv_polis_okullari', 'guv_polis_akademisi', 'guv_jsga', 'guv_bekci']);
  p.activeExam = AppFlavor.defaultExam;
  return p;
}

void main() {
  testWidgets('netice kolluk rakip farkı', (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(loadFonts);
    const tel = Size(390, 844);
    const pc = Size(1366, 820);
    for (final night in [false, true]) {
      final m = night ? 'gece' : 'gunduz';
      await shot(tester, app(_p(), night, const KollukSenaryoScreen()), tel, '../kolluk_rakip/tel_01_senaryolar_$m');
      await shot(tester, app(_p(), night, KollukSenaryoOyna(senaryo: kollukSenaryolari.first)), tel, '../kolluk_rakip/tel_02_senaryo_soru_$m');
      await shot(tester, app(_p(), night, KollukSenaryoOyna(senaryo: kollukSenaryolari.first)), tel, '../kolluk_rakip/tel_03_senaryo_cevap_$m', then: () async {
        await tester.tap(find.byKey(const ValueKey('senaryo-secenek-1')));
        await tester.pump(const Duration(milliseconds: 600));
      });
      await shot(tester, app(_p(), night, const KollukAdayKontrolScreen()), tel, '../kolluk_rakip/tel_04_boy_kilo_$m', then: () async {
        await tester.enterText(find.byType(TextField).at(0), '176');
        await tester.enterText(find.byType(TextField).at(1), '74');
        await tester.pump(const Duration(milliseconds: 300));
      });
      await shot(tester, app(_p(), night, const KollukAdayKontrolScreen(sekme: 1)), tel, '../kolluk_rakip/tel_05_renk_gorme_$m', then: () async {
        final b = find.byKey(const ValueKey('renk-basla'));
        if (b.evaluate().isNotEmpty) await tester.tap(b);
        await tester.pump(const Duration(milliseconds: 600));
      });
      await shot(tester, app(_p(), night, const InterviewScreen()), tel, '../kolluk_rakip/tel_06_mulakat_$m', then: () async {
        await tester.tap(find.text(tr('Olay ve durum soruları')));
        await tester.pump(const Duration(milliseconds: 600));
      });
      await shot(tester, app(_p(), night, KollukSenaryoOyna(senaryo: kollukSenaryolari[2])), pc, '../kolluk_rakip/pc_01_senaryo_$m', then: () async {
        await tester.tap(find.byKey(const ValueKey('senaryo-secenek-0')));
        await tester.pump(const Duration(milliseconds: 600));
      });
    }
    debugDisableShadows = true;
  }, timeout: const Timeout(Duration(minutes: 45)));
}
