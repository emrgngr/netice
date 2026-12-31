import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/content.dart';
import 'package:netice_sinav/core/flavor.dart';
import 'package:netice_sinav/core/mevzuat_degisiklik.dart';
import 'package:netice_sinav/core/mevzuat_kaynak.dart';
import 'package:netice_sinav/core/progress.dart';
import 'package:netice_sinav/ui/scope.dart';
import 'package:netice_sinav/ui/mevzuat_screen.dart';
import 'package:netice_sinav/ui/theme.dart';


void main() {
  tearDown(() => MevzuatIzleme.instance.debugSet(null));

  test('kanunlar.json ile Dart listesi aynı', () {
    final j = jsonDecode(File('../tool/mevzuat/kanunlar.json').readAsStringSync()) as Map;
    final list = (j['kanunlar'] as List).cast<Map>();
    expect(kanunlar.length, list.length, reason: 'python3 tool/mevzuat/izle.py --dart-yaz');
    for (var i = 0; i < list.length; i++) {
      final e = list[i], k = kanunlar[i];
      expect(k.id, e['id']);
      expect(k.ad, e['ad']);
      expect(k.kisa, e['kisa'] ?? e['ad']);
      expect(k.no, e['no']);
      expect(k.tur, e['tur']);
      expect(k.tertip, e['tertip']);
      expect(k.dogrula, e['dogrula'] ?? false);
      expect(k.konular, (e['konular'] as List).cast<String>());
    }
    expect(kanunlar.map((k) => k.id).toSet().length, kanunlar.length);
  });

  test('konu kimlikleri içerikte var', () {
    for (final k in kanunlar) {
      for (final t in k.konular) {
        expect(Content.topic(t), isNotNull, reason: '${k.id}: bilinmeyen konu $t');
      }
    }
  });

  test('adres ve konuya göre kanunlar', () {
    expect(kanun('anayasa')!.url.toString(), 'https://www.mevzuat.gov.tr/mevzuat?MevzuatNo=2709&MevzuatTur=1&MevzuatTertip=5');
    expect(kanun('pvsk')!.url.toString(), 'https://www.mevzuat.gov.tr/mevzuat?MevzuatNo=2559&MevzuatTur=1&MevzuatTertip=3');
    expect(mevzuatUrl(no: 657).queryParameters, {'MevzuatNo': '657', 'MevzuatTur': '1', 'MevzuatTertip': '5'});
    expect(kanunlarOf('huk_ceza_genel').map((k) => k.id), containsAll(['tck', 'infaz', 'kabahatler']));
    expect(kanunlarOf('trafik_kurallari').map((k) => k.id), ['ktk']);
    expect(kanunlarOf('matematik_yok'), isEmpty);
  });

  test('mevzuat_izleme.json ayrıştırma', () {
    final d = parseIzleme({
      'anayasa': {'hash': 'abc', 'son_kontrol': '2026-12-05', 'son_degisim': '2026-11-20', 'url_ok': true},
      'tck': {'hash': 'def', 'son_kontrol': '2026-12-05', 'son_degisim': null, 'url_ok': false},
      'eski': {'son_kontrol': 'bozuk', 'son_degisim': '2025-01-01'},
      'bozuk': 'x',
    });
    expect(d.keys, ['anayasa', 'tck', 'eski']);
    final now = DateTime(2026, 12, 6);
    expect(d['anayasa']!.hash, 'abc');
    expect(d['anayasa']!.sonKontrol, DateTime(2026, 12, 5));
    expect(d['anayasa']!.yeniDegisti(now), isTrue);
    expect(d['anayasa']!.yeniDegisti(DateTime(2027, 2, 1)), isFalse);
    expect(d['tck']!.urlOk, isFalse);
    expect(d['tck']!.yeniDegisti(now), isFalse);
    expect(d['eski']!.sonKontrol, isNull);
    expect(d['eski']!.urlOk, isTrue);
    expect(d['eski']!.yeniDegisti(now), isFalse);
    expect(parseIzleme(null), isEmpty);
    expect(parseIzleme([1, 2]), isEmpty);

    MevzuatIzleme.instance.debugSet({
      'anayasa': {'son_kontrol': '2026-11-28'},
      'tck': {'son_kontrol': '2026-12-05'},
    });
    expect(MevzuatIzleme.instance.sonKontrol, DateTime(2026, 12, 5));
  });

  testWidgets('Güncel mevzuat ekranı: rozet ve bağlantı', (tester) async {
    final today = DateTime.now().toIso8601String().substring(0, 10);
    MevzuatIzleme.instance.debugSet({
      'anayasa': {'hash': 'a', 'son_kontrol': today, 'son_degisim': today, 'url_ok': true},
    });
    await tester.pumpWidget(MaterialApp(
      theme: buildTheme(SinavColors.day),
      home: const MevzuatScreen(topicId: 'anayasa_temel'),
    ));
    await tester.pump();
    expect(find.text('Türkiye Cumhuriyeti Anayasası'), findsOneWidget);
    expect(find.text('Değişti'), findsOneWidget);
    expect(find.text('Bu konuyla ilgili'), findsOneWidget);

    await tester.pumpWidget(MaterialApp(
      theme: buildTheme(SinavColors.night),
      home: const Scaffold(body: Column(children: [MevzuatLinkChip(topicId: 'trafik_kurallari'), MevzuatLinkChip(topicId: 'yok')])),
    ));
    expect(find.textContaining('mevzuat.gov.tr'), findsOneWidget);
    expect(find.textContaining('KTK'), findsOneWidget);
  });

  test('gözden geçirilen konularda uyarı kalkar, yeni değişiklikte yine çıkar', () {
    // 29–30 Aralık 2026'da görülen değişiklikler; dersler 31 Aralık'ta düzeltildi.
    final d = parseIzleme({
      'arama': {'son_degisim': '2026-12-29'},
      'msu_harp_yon': {'son_degisim': '2026-12-29'},
      'jsga': {'son_degisim': '2026-12-30'},
    });
    for (final t in ['km_arama', 'km_harp_okullari', 'km_jsga']) {
      expect(konuGuncellik(t, d)!.guncellenmeli, isFalse, reason: t);
    }
    expect(konuGuncellik('km_arama', d)!.metinTarihi, DateTime(2026, 12, 31));
    expect(konuGuncellik('km_arama', parseIzleme({'arama': {'son_degisim': '2027-02-01'}}))!.guncellenmeli, isTrue);
  });

  testWidgets('Değişti uyarısı: güncelleme ve değişikliği okuma düğmeleri', (tester) async {
    addTearDown(() => DegisiklikService.instance.debugSet(null));
    MevzuatIzleme.instance.debugSet({
      'arama': {'son_kontrol': '2027-02-02', 'son_degisim': '2027-02-01'},
    });
    DegisiklikService.instance.debugSet({
      'degisiklikler': [
        {
          'id': 'yeni', 'tespit': '2027-02-01', 'baslik': 'Arama yönetmeliği değişti',
          'uygulamalar': [AppFlavor.feedName], 'konular': ['km_arama'],
        },
      ],
    });
    await tester.binding.setSurfaceSize(const Size(360, 700));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(ProgressScope(
      progress: Progress(),
      child: MaterialApp(
        theme: buildTheme(SinavColors.day),
        home: const Scaffold(body: Padding(padding: EdgeInsets.all(16), child: KonuGuncellikSatiri(topicId: 'km_arama'))),
      ),
    ));
    await tester.pump();
    expect(find.text('Adlî ve Önleme Aramaları Yönetmeliği değişti. Güncel içerik yeni sürümle gelir.'), findsOneWidget);
    expect(find.text('Uygulamayı güncelle'), findsOneWidget);
    await tester.tap(find.text('Değişikliği oku'));
    await tester.pumpAndSettle();
    expect(find.text('Arama yönetmeliği değişti'), findsOneWidget);
    // Duyurusu olmayan değişiklikte resmî metne götürür.
    DegisiklikService.instance.debugSet({'degisiklikler': []});
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Değişikliği oku'), findsNothing);
    expect(find.text('Resmî metni aç'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
