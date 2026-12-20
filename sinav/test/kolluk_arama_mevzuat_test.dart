import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/flavor.dart';
import 'package:netice_sinav/core/kolluk_kutuphane.dart';
import 'package:netice_sinav/ui/app_menu.dart';
import 'package:netice_sinav/ui/kolluk_kutuphane_screen.dart';
import 'package:netice_sinav/ui/scope.dart';
import 'package:netice_sinav/ui/theme.dart';

import 'demo.dart';

/// Netice Kolluk arama kutusu: yazılan ifadenin geçtiği bütün mevzuat, kaynağı
/// ve kütüphanedeki yoluyla anında görünür. (flutter test --dart-define=NETICE_APP=kolluk)
void main() {
  final k = KollukKutuphane.instance;
  setUpAll(() => k.testIcinKur(File(kollukKutuphaneAsset).readAsBytesSync()));

  test('yol: kütüphane › metin › bölüm › madde', () {
    final cmk = k.bul('km_cmk')!;
    final md = k.maddelerOf(cmk).firstWhere((x) => x.no == '147');
    final yol = kutuphaneYolu(cmk, md);
    expect(yol.first, 'Kolluk kütüphanesi');
    expect(yol[1], cmk.gorunenKisa);
    expect(yol.last, 'Madde 147');
    expect(yol.length, greaterThanOrEqualTo(4));
  });

  testWidgets('arama: "ifade alma" geçen bütün mevzuat kaynağı ve yoluyla', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.6;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(ProgressScope(
      progress: demoProgress(),
      child: MaterialApp(
        theme: buildTheme(SinavColors.day),
        home: Builder(builder: (c) => Scaffold(body: Center(child: FilledButton(onPressed: () => SearchScreen.open(c, query: 'ifade alma'), child: const Text('ara'))))),
      ),
    ));
    await tester.tap(find.text('ara'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'ifade alma');
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pumpAndSettle();
    // Panel öneri ve hızlı cevabın altında: liste tembel kurulur, görünene kadar kaydır.
    final liste = find.descendant(of: find.byType(SearchScreen), matching: find.byType(Scrollable)).first;
    await tester.scrollUntilVisible(find.byKey(const ValueKey('arama-mevzuat-kutuphane')), 300, scrollable: liste);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('arama-mevzuat'), skipOffstage: false), findsOneWidget);
    final r = k.ara('ifade alma');
    final metin = {for (final i in r.isabetler) i.madde.mevzuat}.length;
    // ignore: avoid_print
    print('"ifade alma": $metin metin, ${r.isabetler.length} madde');
    expect(metin, greaterThan(3));
    expect(find.textContaining('$metin metinde ${r.isabetler.length} madde', findRichText: true), findsOneWidget);
    expect(find.textContaining('Kolluk kütüphanesi › ', skipOffstage: false), findsWidgets);
    // Bütün metinler gösterilebilir.
    final hepsi = find.byKey(const ValueKey('arama-mevzuat-hepsi'), skipOffstage: false);
    if (hepsi.evaluate().isNotEmpty) {
      await tester.ensureVisible(hepsi);
      await tester.pumpAndSettle();
      await tester.tap(hepsi);
      await tester.pumpAndSettle();
    }
    for (final s in {for (final i in r.isabetler) i.madde.mevzuat}) {
      expect(find.byKey(ValueKey('arama-mevzuat-${k.mevzuat[s].id}'), skipOffstage: false), findsOneWidget);
    }
    // Maddeye dokununca okuyucu ifadesi vurgulu açılır.
    final ilk = r.isabetler.first;
    final key = find.byKey(ValueKey('arama-madde-${k.mevzuat[ilk.madde.mevzuat].id}-${ilk.madde.sira}'), skipOffstage: false);
    await tester.ensureVisible(key);
    await tester.pumpAndSettle();
    await tester.tap(key);
    await tester.pumpAndSettle();
    expect(find.byType(SearchScreen), findsNothing);
    expect(find.byType(KollukMevzuatScreen), findsOneWidget);
    expect(tester.takeException(), isNull);
  }, skip: !AppFlavor.kolluk);
}
