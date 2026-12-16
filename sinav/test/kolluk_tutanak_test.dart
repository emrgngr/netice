import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/kolluk_tutanak.dart';
import 'package:netice_sinav/ui/kolluk_araclar.dart';
import 'package:netice_sinav/ui/scope.dart';
import 'package:netice_sinav/ui/theme.dart';

import 'demo.dart';

void main() {
  test('tutanak şablonları: tekil kimlik, geçerli kategori ve alanlar', () {
    final l = kollukTutanaklari();
    expect(l.length, greaterThanOrEqualTo(50));
    expect(l.map((t) => t.id).toSet().length, l.length);
    final kat = kollukTutanakKategorileri();
    for (final t in l) {
      expect(kat, contains(t.kategori), reason: t.id);
      expect(RegExp(r'^[a-z_]+$').hasMatch(t.id), isTrue, reason: t.id);
      expect(t.alanlar.toSet().length, t.alanlar.length, reason: '${t.id}: aynı alan iki kez');
      expect(t.alanlar.toSet().containsAll(t.uzun), isTrue, reason: '${t.id}: uzun alan listede yok');
      expect(t.dayanak, isNotEmpty);
      expect(t.imza, isNotEmpty, reason: t.id);
      final m = t.metin({for (final a in t.alanlar) a: 'X'});
      expect(m, startsWith(KollukTutanakSablon.buyuk(t.ad)));
      expect(m, isNot(contains('……………\n\n')), reason: t.id);
    }
    for (final k in kat) {
      expect(l.where((t) => t.kategori == k), isNotEmpty, reason: k);
    }
    expect(KollukTutanakSablon.buyuk('ifade tutanağı'), 'İFADE TUTANAĞI');
    // İmza satırı alandaki adı alır.
    final yak = l.firstWhere((t) => t.id == 'yakalama');
    final m = yak.metin({yak.alanlar[2]: 'Ali Kaya 123', yak.alanlar[3]: 'Veli Can'});
    expect(m, contains(': Ali Kaya 123    '));
    expect(m, contains(': Veli Can    '));
  });

  testWidgets('tutanak ekranı: arama, kategori ve taslak dar ekranda taşmadan', (tester) async {
    tester.view.physicalSize = const Size(360 * 3, 740 * 3);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final p = demoProgress()..setKollukKimlik({'ad': 'Ali Kaya', 'rutbe': 'Komiser Yardımcısı', 'sicil': '123', 'birim': 'Merkez Karakolu'});
    await tester.pumpWidget(ProgressScope(
      progress: p,
      child: MaterialApp(theme: buildTheme(SinavColors.night), home: const KollukTutanakScreen()),
    ));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await tester.enterText(find.byKey(const ValueKey('tutanak-ara')), 'alkol');
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('tutanak-alkol')), findsOneWidget);
    expect(find.byKey(const ValueKey('tutanak-yakalama')), findsNothing);
    await tester.ensureVisible(find.byKey(const ValueKey('tutanak-alkol')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('tutanak-alkol')));
    await tester.pumpAndSettle();
    // Görevli bilgisi ve tarih kendiliğinden dolar.
    expect(find.text('Komiser Yardımcısı Ali Kaya (sicil 123)'), findsOneWidget);
    expect(find.textContaining(RegExp(r'^\d\d\.\d\d\.\d{4} \d\d:\d\d$')), findsOneWidget);
    await tester.enterText(find.byType(TextField).first, '16.12.2026 14:30');
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.textContaining('ALKOL ÖLÇÜM TUTANAĞI'), 300, scrollable: find.byType(Scrollable).first);
    expect(find.textContaining('ALKOL ÖLÇÜM TUTANAĞI'), findsOneWidget);
    expect(find.textContaining('16.12.2026 14:30'), findsWidgets);
    expect(find.textContaining('Düzenleyen birim: Merkez Karakolu'), findsOneWidget);
    // Aynı olayın sonraki tutanağına yer bilgisi taşınır.
    await tester.scrollUntilVisible(find.byType(TextField).at(1), -300, scrollable: find.byType(Scrollable).first);
    await tester.enterText(find.byType(TextField).at(1), 'Atatürk Cad. No 5');
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const ValueKey('tutanak-ara')), 'alkol testini');
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const ValueKey('tutanak-alkol_ret')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('tutanak-alkol_ret')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('tutanak-tasinan')), findsOneWidget);
    expect(find.text('Atatürk Cad. No 5'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
