import 'dart:convert';
import 'dart:io';

import 'package:berrak/ads/ad_slot.dart';
import 'package:berrak/ads/ads.dart';
import 'package:berrak/ui/theme.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:image/image.dart' as img;
import 'package:material_ui/material_ui.dart';

Map<String, Object> rec([Map<String, Object> x = const {}]) => {
      'id': 'om12345678abxm', 'ad': 'Deneme', 'tur': 'gorsel', 'dosya': 'https://ornek.test/a.png',
      'baglanti': 'https://www.neticeoptik.com/', 'bicim': 'kart', 'sayfalar': ['ana_sayfa'], 'aktif': true, 'sure': 8,
      'diller': ['tr'], 'ulkeler': ['TR'], ...x,
    };

void main() {
  final s = AdService.instance;
  final png = img.encodePng(img.Image(width: 160, height: 90));
  tearDown(() {
    s.debugStop();
    s.debugSet(const [], const {});
  });

  test('Reklam Merkezi kaydı okunur, bozuk ve güvensiz kayıt atlanır', () {
    final a = Ad.fromJson(rec({'tur': 'slider', 'gorseller': ['https://o.test/1.png', 'https://o.test/2.png'],
      'baglantilar': ['', 'https://o.test/iki'], 'oncelik': 5, 'saat': [22, 6], 'gunler': [1, 2]}))!;
    expect((a.type, a.media.length, a.weight), (AdType.slider, 2, 5));
    expect(a.weekdays, [1, 2]);
    expect((a.linkAt(0), a.linkAt(1)), ('https://www.neticeoptik.com/', 'https://o.test/iki'));
    expect(a.runs(DateTime(2027, 1, 4, 23), lang: 'tr', country: 'TR'), isTrue);
    expect(a.runs(DateTime(2027, 1, 4, 12), lang: 'tr', country: 'TR'), isFalse);
    expect(Ad.fromJson(rec({'dosya': 'http://o.test/a.png'})), isNull);
    expect(Ad.fromJson(rec({'bicim': 'tam_ekran'})), isNull);
    expect(Ad.fromJson(rec({'baglanti': 'file:///c:/x.exe'}))!.linkAt(0), '');
  });

  test('Türkçe reklam yalnız Türkiye\'de, tarihleri içinde', () {
    final a = Ad.fromJson(rec({'baslangic': '2027-01-05', 'bitis': '2027-01-06'}))!;
    expect(a.runs(DateTime(2027, 1, 6, 23), lang: 'tr', country: 'TR'), isTrue);
    expect(a.runs(DateTime(2027, 1, 7), lang: 'tr', country: 'TR'), isFalse);
    expect(a.runs(DateTime(2027, 1, 6), lang: 'tr', country: 'DE'), isFalse);
    expect(a.runs(DateTime(2027, 1, 6), lang: 'tr', country: ''), isFalse);
  });

  test('Liste iner, görsel saklanır, internet yokken durur, sayaç yalnız adet yollar', () async {
    final dir = Directory.systemTemp.createTempSync('berrak_reklam');
    s.country = 'TR';
    Object? sent;
    await s.start(dir.path, client: MockClient((r) async {
      if (r.method == 'POST') {
        sent = jsonDecode(r.body);
        return http.Response('{}', 200);
      }
      return r.url.path.endsWith('.json')
          ? http.Response(jsonEncode({'ayarlar': {'istatistik': true}, 'reklamlar': [rec({'gunlukSinir': 1})]}), 200)
          : http.Response.bytes(png, 200);
    }));
    final a = s.adsFor(AdPage.home, AdFormat.card).single;
    expect(s.adsFor(AdPage.report, AdFormat.card), isEmpty);
    s.seen(a);
    expect(s.adsFor(AdPage.home, AdFormat.card), isEmpty);
    expect(s.adsFor(AdPage.home, AdFormat.card, keep: a.id), hasLength(1));
    s.clicked(a);
    await s.flush();
    final l = (sent! as Map)['olaylar'] as List;
    expect(l.map((e) => (e as Map).keys.toSet()), everyElement({'gun', 'reklam', 'surum', 'tur', 'n'}));
    expect(l, hasLength(2));

    s.debugStop();
    s.debugSet(const [], const {});
    await s.start(dir.path, client: MockClient((_) async => throw const SocketException('yok')));
    expect(s.ads, hasLength(1));
    expect(s.filesFor(s.ads.single), isNotNull);
  });

  testWidgets('Reklam yoksa yer kaplamaz; varsa çıkar ve kapatılır', (t) async {
    await t.pumpWidget(MaterialApp(theme: theme(C.day), home: const Scaffold(body: Column(children: [AdSlot.card(AdPage.home)]))));
    expect(t.getSize(find.byType(AdSlot)).height, 0);
    final f = File('${Directory.systemTemp.createTempSync('r').path}/a.png')..writeAsBytesSync(png);
    s.debugSet([Ad.fromJson(rec({'dugme': 'İncele', 'kod': 'BERRAK10', 'gunlukSinir': 1}))!], {'https://ornek.test/a.png': f});
    await t.pump();
    await t.pump();
    expect(find.text('İncele'), findsOneWidget);
    expect(find.text('Reklam'), findsOneWidget);
    await t.tap(find.byTooltip('Reklamı kapat'));
    await t.pump();
    expect(t.getSize(find.byType(AdSlot)).height, 0);
  });

  for (final g in ['kaydir', 'sol', 'yakinlas', 'cevir', 'dikey']) {
    testWidgets('Kayan görsel: $g', (t) async {
      final d = Directory.systemTemp.createTempSync('r').path;
      final f = [for (var i = 0; i < 2; i++) File('$d/$i.png')..writeAsBytesSync(png)];
      final u = ['https://o.test/0.png', 'https://o.test/1.png'];
      s.debugSet([Ad.fromJson(rec({'tur': 'slider', 'gorseller': u, 'gecis': g, 'sure': 2}))!], {u[0]: f[0], u[1]: f[1]});
      await t.pumpWidget(MaterialApp(theme: theme(C.day), home: const Scaffold(body: Column(children: [AdSlot.card(AdPage.home)]))));
      for (var i = 0; i < 30; i++) {
        await t.pump(const Duration(milliseconds: 150));
      }
      expect(t.takeException(), isNull);
      await t.pumpWidget(const SizedBox());
    });
  }
}
