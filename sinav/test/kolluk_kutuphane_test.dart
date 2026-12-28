import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/kolluk_kutuphane.dart';
import 'package:netice_sinav/ui/kolluk_kutuphane_screen.dart';
import 'package:netice_sinav/ui/scope.dart';
import 'package:netice_sinav/ui/theme.dart';

import 'demo.dart';

void main() {
  final k = KollukKutuphane.instance;

  setUpAll(() {
    final sw = Stopwatch()..start();
    k.testIcinKur(File(kollukKutuphaneAsset).readAsBytesSync());
    // ignore: avoid_print
    print('Kütüphane kuruldu: ${k.mevzuat.length} metin, ${k.maddeler.length} madde, ${k.sozcukSayisi} sözcük, ${sw.elapsedMilliseconds} ms');
  });

  test('bütün kolluk mevzuatı var, künyeli', () {
    expect(k.mevzuat.length, greaterThanOrEqualTo(120));
    expect(k.maddeler.length, greaterThan(7000));
    for (final m in k.mevzuat) {
      expect(m.adet, greaterThan(0), reason: m.id);
      expect(m.gun, isNotNull, reason: m.id);
      expect(m.url, startsWith('https://'), reason: m.id);
    }
    final pvsk = k.bul('km_pvsk')!;
    expect(pvsk.no, '2559');
    expect(k.maddelerOf(pvsk).any((x) => x.no == '4/A' && x.baslik.contains('Durdurma')), isTrue);
    final cmk = k.bul('km_cmk')!;
    expect(k.maddelerOf(cmk).firstWhere((x) => x.no == '91').baslik, contains('Gözaltı'));
  });

  test('internetten gelen yeni metin eskisinin yerine geçer; eski ya da bozuk olan alınmaz', () {
    final gz = File(kollukKutuphaneAsset).readAsBytesSync();
    addTearDown(() => k.testIcinKur(gz));
    final sayi = k.mevzuat.length, sira = k.bul('km_arama')!.sira;
    String metin(String gun, {String id = 'km_arama'}) => jsonEncode({
      'id': id,
      'ad': 'Adlî ve Önleme Aramaları Yönetmeliği',
      'gun': gun,
      'm': [
        {'n': '1', 'b': 'Amaç', 'x': 'Yepyeni denemecümlesi.'},
      ],
    });
    k.testIcinKur(gz, {'km_arama': metin('2099-01-01'), 'km_cmk': 'bozuk', 'km_pvsk': metin('2099-01-01'), 'km_ktk': metin('2020-01-01', id: 'km_ktk')});
    expect(k.mevzuat.length, sayi);
    expect((k.bul('km_arama')!.adet, k.bul('km_arama')!.sira), (1, sira));
    expect(k.ara('denemecümlesi').isabetler.length, 1);
    for (final id in ['km_cmk', 'km_pvsk', 'km_ktk']) {
      expect(k.bul(id)!.adet, greaterThan(20), reason: id);
    }
    expect(k.tazelenecekler({'km_arama': '2098-01-01', 'km_cmk': '2098-01-01', '../x': '2099-01-01', 'km_yok': '2099-01-01', 'km_ktk': 5}).keys, ['km_cmk']);
    expect(k.tazelenecekler('bozuk'), isEmpty);
  });

  test('katlama uzunluğu korur, Türkçe harfler eşleşir', () {
    const s = 'İÇİŞLERİ Bakanlığı ŞÜPHELİ ığdır';
    final f = kutuphaneKatla(s);
    expect(f.length, s.length);
    expect(f, 'icisleri bakanligi supheli igdir');
  });

  test('sözcük başı, tam ifade ve herhangi biri', () {
    final a = k.ara('gözaltı süresi');
    expect(a.isabetler, isNotEmpty);
    expect(a.isabetler.any((i) => k.mevzuat[i.madde.mevzuat].id == 'km_cmk' && i.madde.no == '91'), isTrue);
    // Önek: "gözalt" gözaltına, gözaltında… da bulur.
    expect(k.ara('gözalt').isabetler.length, greaterThanOrEqualTo(a.isabetler.length));
    final t = k.ara('kırk sekiz saat', bicim: KAramaBicim.tamIfade);
    expect(t.isabetler, isNotEmpty);
    for (final i in t.isabetler) {
      expect(i.madde.katli, contains('kirk sekiz saat'));
    }
    final tirnak = k.ara('"kırk sekiz saat"');
    expect(tirnak.isabetler.length, t.isabetler.length);
    final h = k.ara('rulet tombala', bicim: KAramaBicim.herhangi);
    expect(h.isabetler.length, greaterThanOrEqualTo(k.ara('rulet tombala').isabetler.length));
    expect(k.ara('qqqxyzw').isabetler, isEmpty);
  });

  test('vurgu yerleri metinde doğru yeri gösterir', () {
    final s = k.ara('zor kullanma');
    expect(s.isabetler, isNotEmpty);
    for (final i in s.isabetler.take(50)) {
      final t = '${i.madde.baslik}\n${i.madde.metin}';
      for (var x = 0; x < i.yerler.length; x += 2) {
        final parca = kutuphaneKatla(t.substring(i.yerler[x], i.yerler[x] + i.yerler[x + 1]));
        expect(parca == 'zor' || parca == 'kullanma' || parca.startsWith('zor') || parca.startsWith('kullanma'), isTrue, reason: parca);
      }
    }
  });

  test('süzgeçler: grup ve tek metin', () {
    final g = k.ara('ceza', gruplar: {'Trafik'});
    expect(g.isabetler.every((i) => k.mevzuat[i.madde.mevzuat].grup == 'Trafik'), isTrue);
    final ktk = k.bul('km_ktk')!;
    final tek = k.metindeAra('sürücü belgesi', ktk.sira);
    expect(tek.isabetler.every((i) => i.madde.mevzuat == ktk.sira), isTrue);
    // Metin sırasıyla.
    for (var x = 1; x < tek.isabetler.length; x++) {
      expect(tek.isabetler[x].madde.sira, greaterThan(tek.isabetler[x - 1].madde.sira));
    }
  });

  test('arama milisaniyeler içinde', () {
    const sorgular = [
      'gözaltı',
      'zor kullanma',
      'a',
      'kolluk görevlisi',
      'polis',
      'madde',
      'mülki amir',
      '"gecikmesinde sakınca bulunan"',
      'silah ruhsatı',
      'e',
      'disiplin cezası',
      'yakalama',
    ];
    for (final q in sorgular) {
      k.ara(q); // ısınma
    }
    final sureler = <int>[];
    for (final q in sorgular) {
      final sw = Stopwatch()..start();
      final s = k.ara(q);
      sureler.add(sw.elapsedMicroseconds);
      // ignore: avoid_print
      print('"$q": ${s.isabetler.length} madde, ${s.gecis} geçiş, ${(sw.elapsedMicroseconds / 1000).toStringAsFixed(1)} ms');
    }
    sureler.sort();
    // Ortanca arama 50 ms'nin altında (JIT test ortamında bile; uygulamada daha hızlı).
    expect(sureler[sureler.length ~/ 2], lessThan(50000));
  });

  testWidgets('kütüphane ekranı: ara, sonuca dokun, maddede vurgulu aç, metinde bul', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.6;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProgressScope(
        progress: demoProgress(),
        child: MaterialApp(theme: buildTheme(SinavColors.day), home: const KollukKutuphaneScreen()),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('kutuphane-ust')), findsOneWidget);
    await tester.enterText(find.byKey(const ValueKey('kutuphane-ara')), 'kimlik sorma');
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('kutuphane-ozet')), findsOneWidget);
    expect(find.textContaining(' · Madde '), findsWidgets);
    await tester.tap(find.textContaining(' · Madde ').first);
    await tester.pumpAndSettle();
    expect(find.byType(KollukMevzuatScreen), findsOneWidget);
    expect(find.byKey(const ValueKey('okuyucu-bul-sayac')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('okuyucu-sonraki')));
    await tester.pumpAndSettle();
    await tester.pumpWidget(
      ProgressScope(
        progress: demoProgress(),
        child: MaterialApp(
          key: const ValueKey('ikinci'),
          theme: buildTheme(SinavColors.night),
          home: KollukMevzuatScreen(mevzuat: k.bul('km_pvsk')!),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('okuyucu-kunye')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('okuyucu-icindekiler')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const ValueKey('icindekiler-ara')), '4/A');
    await tester.pumpAndSettle();
    await tester.tap(find.text('m. 4/A'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('kmadde-4')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
