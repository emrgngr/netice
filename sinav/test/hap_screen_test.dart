import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/hap_calisma.dart';
import 'package:netice_sinav/core/models.dart';
import 'package:netice_sinav/ui/hap_calisma_screen.dart';
import 'package:netice_sinav/ui/hap_screen.dart';

import '../tool/ekranlar_test.dart' show app;
import 'demo.dart';

void main() {
  const haps = [
    Hap('t1', 'Birinci soru?', 'BIRINCI CEVAP'),
    Hap('t2', 'İkinci soru?', 'IKINCI CEVAP'),
    Hap('t3', 'Üçüncü soru?', 'UCUNCU CEVAP'),
  ];

  testWidgets('Hap bilgi: Biliyorum sonrası sıradaki kartın cevabı görünmez', (tester) async {
    final p = demoProgress();
    await tester.pumpWidget(app(p, false, const HapScreen(title: 'Hap', haps: haps)));
    await tester.pump(const Duration(milliseconds: 500));
    await tester.tap(find.text('Cevabı göster'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('BIRINCI CEVAP'), findsOneWidget);
    await tester.tap(find.text('Biliyorum'));
    // Geçişin her karesinde sıradaki kartın arka yüzü görünmemeli.
    for (var t = 0; t < 10; t++) {
      await tester.pump(const Duration(milliseconds: 50));
      expect(find.text('IKINCI CEVAP'), findsNothing);
    }
    expect(find.text('İkinci soru?'), findsOneWidget);
    await tester.tap(find.text('Cevabı göster'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    await tester.tap(find.text('Tekrar et'));
    for (var t = 0; t < 10; t++) {
      await tester.pump(const Duration(milliseconds: 50));
      expect(find.text('UCUNCU CEVAP'), findsNothing);
    }
  });

  testWidgets('Hap kart çalışması: Biliyorum sonrası sıradaki kartın cevabı görünmez', (tester) async {
    final p = demoProgress();
    final deste = [for (final h in haps) CalismaKarti(h.id, KartTur.hap, h.front, h.back)];
    await tester.pumpWidget(app(p, false, KartOturumuScreen(baslik: 'x', deste: deste)));
    await tester.pump(const Duration(milliseconds: 500));
    await tester.tap(find.byKey(const ValueKey('kart-cevir')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('BIRINCI CEVAP'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('kart-biliyorum')));
    for (var t = 0; t < 10; t++) {
      await tester.pump(const Duration(milliseconds: 50));
      expect(find.text('IKINCI CEVAP'), findsNothing);
    }
    expect(find.text('İkinci soru?'), findsOneWidget);
  });
}
