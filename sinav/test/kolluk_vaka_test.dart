import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/kolluk_kutuphane.dart';
import 'package:netice_sinav/core/kolluk_tutanak.dart';
import 'package:netice_sinav/core/kolluk_vaka.dart';
import 'package:netice_sinav/ui/kolluk_vaka_screen.dart';
import 'package:netice_sinav/ui/scope.dart';
import 'package:netice_sinav/ui/theme.dart';

import 'demo.dart';

void main() {
  final k = KollukKutuphane.instance;
  setUpAll(() => k.testIcinKur(File(kollukKutuphaneAsset).readAsBytesSync()));

  Iterable<VakaMadde> dayanaklar() sync* {
    for (final b in vakaOrtakAdimlar) {
      for (final a in b.adimlar) {
        if (a.dayanak != null) yield a.dayanak!;
      }
    }
    for (final v in kollukVakalari) {
      for (final s in v.suclar) {
        yield s.madde;
      }
      for (final b in v.bolumler) {
        for (final a in b.adimlar) {
          if (a.dayanak != null) yield a.dayanak!;
        }
      }
    }
  }

  test('vaka rehberi: kimlikler eşsiz, kategoriler geçerli, içerik dolu', () {
    expect(kollukVakalari.length, greaterThanOrEqualTo(20));
    expect(kollukVakalari.map((v) => v.id).toSet().length, kollukVakalari.length);
    for (final v in kollukVakalari) {
      expect(vakaKategorileri, contains(v.kategori), reason: v.id);
      expect(v.suclar, isNotEmpty, reason: v.id);
      expect(v.bolumler.length, greaterThanOrEqualTo(3), reason: v.id);
      expect(v.sikayet.trim(), isNotEmpty, reason: v.id);
      expect(v.uzlasma.trim(), isNotEmpty, reason: v.id);
      for (final b in v.bolumler) {
        expect(b.adimlar, isNotEmpty, reason: '${v.id}: ${b.baslik}');
      }
      expect(kollukVaka(v.id), same(v));
    }
  });

  test('vaka rehberi: her dayanak kütüphanede açılır', () {
    var n = 0;
    for (final d in dayanaklar()) {
      n++;
      final m = k.bul(d.kanun);
      expect(m, isNotNull, reason: d.kanun);
      expect(d.maddeNo, isNotEmpty, reason: '${d.kanun} ${d.madde}');
      expect(k.maddelerOf(m!).any((x) => x.no == d.maddeNo), isTrue, reason: '${d.kanun} ${d.madde}');
      expect(vakaDayanakAdi(d), isNot(startsWith('km_')), reason: d.kanun);
    }
    expect(n, greaterThan(150));
  });

  test('vaka rehberi: tutanak bağlantıları geçerli, yasak sözcük yok', () {
    for (final v in kollukVakalari) {
      for (final t in v.tutanaklar) {
        expect(kollukTutanakAdi(t), isNotNull, reason: '${v.id}: $t');
      }
      final metin = [v.ad, v.ozet, v.sikayet, v.uzlasma, for (final b in v.bolumler) ...b.adimlar.map((a) => a.metin)].join(' ');
      expect(metin.toUpperCase().contains('POMEM'), isFalse);
    }
  });

  testWidgets('vaka ekranı: arama, ayrıntı, işaretleme dar ekranda taşmadan', (tester) async {
    tester.view.physicalSize = const Size(360 * 3, 740 * 3);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProgressScope(
        progress: demoProgress(),
        child: MaterialApp(theme: buildTheme(SinavColors.night), home: const KollukVakaScreen()),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await tester.enterText(find.byKey(const ValueKey('vaka-ara')), 'kapkaç');
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('vaka-hirsizlik')), findsOneWidget);
    expect(find.byKey(const ValueKey('vaka-tehdit')), findsNothing);
    await tester.enterText(find.byKey(const ValueKey('vaka-ara')), '');
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const ValueKey('vaka-kasten_yaralama')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('vaka-kasten_yaralama')));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.textContaining(RegExp(r'^0/\d+ ')), findsOneWidget);
    await tester.scrollUntilVisible(find.byKey(const ValueKey('vaka-sikayet')), 300, scrollable: find.byType(Scrollable).first);
    final ilk = find.text(kollukVaka('kasten_yaralama')!.bolumler.first.adimlar.first.metin);
    await tester.ensureVisible(ilk);
    await tester.pumpAndSettle();
    await tester.tap(ilk);
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.check_circle_rounded), findsOneWidget);
    await tester.ensureVisible(find.byKey(const ValueKey('vaka-ortak-goster')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('vaka-ortak-goster')));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
