import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/content.dart';
import 'package:netice_sinav/core/sinav_denemesi.dart';
import 'package:netice_sinav/ui/scope.dart';
import 'package:netice_sinav/ui/sinav_denemesi_screen.dart';
import 'package:netice_sinav/ui/theme.dart';

import 'demo.dart';

void main() {
  test('polis, askerî öğrenci ve kamu sınavlarının deneme takımı var', () {
    (int, int) ilk(String id) => (DenemeTakimi.of(id).last.soru, DenemeTakimi.of(id).last.dakika);
    expect(ilk('guv_polis_okullari'), (120, 120));
    expect(ilk('guv_msu'), (120, 165));
    expect(ilk('kpss_lisans'), (120, 130));
    expect(ilk('yks_tyt'), (120, 165));
    expect(ilk('guv_jandarma_astsubay'), (120, 130));
    expect(DenemeTakimi.of('guv_polis_akademisi').first.soru, 100);
    // Yazılı sınavının dağılımı yayımlanmayan alımda uydurma deneme kurulmaz.
    expect(DenemeTakimi.of('guv_bekci'), isEmpty);
  });

  test('her takım: soru sayısı tam, tekrar yok, aynı numara aynı deneme', () {
    var takim = 0;
    for (final e in Content.exams) {
      for (final t in DenemeTakimi.of(e.id)) {
        takim++;
        expect(t.adet, inInclusiveRange(DenemeTakimi.enAz, DenemeTakimi.enCok));
        for (final no in {1, t.adet}) {
          final q = t.sorular(no);
          expect(q.length, t.soru, reason: '${e.id} ${t.tablo.baslik} $no');
          expect({for (final x in q) x.id}.length, q.length, reason: '${e.id} ${t.tablo.baslik} $no');
        }
      }
    }
    expect(takim, greaterThan(30));
    final msu = DenemeTakimi.of('guv_msu').first;
    expect([for (final q in msu.sorular(3)) q.id], [for (final q in msu.sorular(3)) q.id]);
    final hepsi = [for (var n = 1; n <= msu.adet; n++) ...msu.sorular(n).map((q) => q.id)];
    expect(hepsi.toSet().length, hepsi.length, reason: 'denemeler arasında tekrar');
  });

  testWidgets('deneme sayfası dar ekranda taşmaz; seçince başlat düğmesi çıkar', (t) async {
    t.view.physicalSize = const Size(320, 1800);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    final p = demoProgress(fresh: true);
    final takim = DenemeTakimi.of('guv_polis_okullari').last;
    p.denemeBitti(takim.anahtar(1), 72);
    await t.pumpWidget(ProgressScope(
      progress: p,
      child: MaterialApp(theme: buildTheme(SinavColors.day), home: DenemeTakimiScreen(takim: takim)),
    ));
    expect(find.text('En iyi sonucun: %72'), findsOneWidget);
    await t.tap(find.byKey(const ValueKey('deneme-2')));
    await t.pumpAndSettle();
    expect(find.byKey(const ValueKey('takim-baslat')), findsOneWidget);
    expect(t.takeException(), isNull);
  });
}
