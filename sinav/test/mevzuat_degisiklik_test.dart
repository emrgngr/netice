import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/content.dart';
import 'package:netice_sinav/core/flavor.dart';
import 'package:netice_sinav/core/kolluk_kutuphane.dart';
import 'package:netice_sinav/core/mevzuat_degisiklik.dart';
import 'package:netice_sinav/core/progress.dart';
import 'package:netice_sinav/main.dart';
import 'package:netice_sinav/ui/mevzuat_degisiklik_screen.dart';
import 'package:netice_sinav/ui/scope.dart';
import 'package:netice_sinav/ui/theme.dart';

import 'demo.dart';

/// demoProgress binlerce soru yanıtlar; burada gerekmez.
Progress _p() => demoProgress(fresh: true)..finishOnboarding(selected: ['kpss_lisans'], active: 'kpss_lisans', target: 75, goal: 40, name: 'Deniz');

Map<String, Object?> _kayit(String id, {List<String> konular = const [], List<String> uygulamalar = const ['sinav', 'kolluk'], String tarih = '2026-12-01'}) => {
      'id': id,
      'yururluk': tarih,
      'kanun': '1 sayılı Kanun',
      'baslik': 'Başlık $id',
      'kisa': 'Kısa $id',
      'ozet': 'Özet $id',
      'uygulamalar': uygulamalar,
      'konular': konular,
      'maddeler': [
        {'ad': 'X m. 1', 'konu': 'Konu', 'eski': 'Eski kural', 'yeni': 'Yeni kural', 'kanun': 'km_ktk', 'no': '48'},
      ],
      'kaynak': 'https://www.mevzuat.gov.tr/',
    };

void main() {
  final s = DegisiklikService.instance;
  tearDown(() => s.debugSet(null));

  test('kendiliğinden bulunan kayıt: görüldüğü gün, kütüphane bağlantısı', () {
    final d = degisiklikleriCoz({
      'degisiklikler': [
        _kayit('elle', tarih: '2026-12-10'),
        {
          ..._kayit('oto'),
          'yururluk': null,
          'tespit': '2026-12-29',
          'maddeler': [
            {'ad': 'X ek m. 3', 'yeni': 'Yeni', 'kutuphane': 'km_ktk', 'madde': '3', 'maddeTur': 1},
          ],
        },
      ],
    }).first;
    expect((d.id, d.yururluk, d.tarih), ('oto', null, DateTime(2026, 12, 29)));
    expect((d.maddeler.single.kanun, d.maddeler.single.no, d.maddeler.single.tur), ('km_ktk', '3', KMaddeTur.ek));
  });

  testWidgets('profil kartı: izin yokken "Bildirimleri aç", reddedilince ayar yolu, açılınca tek satır', (t) async {
    TestDefaultBinaryMessenger m() => t.binding.defaultBinaryMessenger;
    const ch = MethodChannel('netice_sinav/hatirlatma');
    var izin = false, izinVer = false;
    final cagri = <String>[];
    m().setMockMethodCallHandler(ch, (c) async {
      cagri.add(c.method);
      if (c.method == 'izinDurumu') return izin;
      if (c.method == 'izin') return izin = izinVer;
      return null;
    });
    MevzuatBildirim.destekliTest = true;
    addTearDown(() {
      MevzuatBildirim.destekliTest = null;
      m().setMockMethodCallHandler(ch, null);
    });
    await t.pumpWidget(ProgressScope(progress: _p(), child: MaterialApp(theme: buildTheme(SinavColors.day), home: const Scaffold(body: BildirimleriAcKarti()))));
    await t.pumpAndSettle();
    await t.tap(find.byKey(const ValueKey('bildirimleri-ac')));
    await t.pumpAndSettle();
    await t.tap(find.text('Ayarları aç'));
    expect(cagri, contains('ayarAc'));
    // Ayarlardan dönüş: izin yeniden okunur.
    izinVer = true;
    izin = true;
    t.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    t.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await t.pumpAndSettle();
    expect(find.byKey(const ValueKey('bildirimleri-ac')), findsNothing);
    expect(find.text('Bildirimler açık: mevzuat değişince haberin olur.'), findsOneWidget);
  });

  test('ayrıştırma: bozuk ve başka uygulamanın kaydı atlanır, en yeni önce', () {
    final l = degisiklikleriCoz({
      'degisiklikler': [
        _kayit('a', tarih: '2026-01-01'),
        _kayit('b'),
        _kayit('b'),
        _kayit('c', uygulamalar: ['netice']),
        {'id': 'd'},
        'bozuk',
      ],
    });
    expect(l.map((d) => d.id), ['b', 'a']);
    expect(l.first.maddeler.single.eski, 'Eski kural');
    expect(degisiklikleriCoz(null), isEmpty);
    expect(degisiklikleriCoz({'degisiklikler': 3}), isEmpty);
  });

  test('uygulamayla gelen liste: konular ve maddeler gerçekten var', () async {
    final json = jsonDecode(File('assets/mevzuat_degisiklik/degisiklikler.json').readAsStringSync());
    final k = KollukKutuphane.instance;
    TestWidgetsFlutterBinding.ensureInitialized();
    await k.hazirla();
    for (final u in ['sinav', 'kolluk']) {
      final l = degisiklikleriCoz(json, uygulama: u);
      expect(l, isNotEmpty);
      for (final d in l) {
        expect(d.konular.where((id) => Content.topic(id) != null), isNotEmpty, reason: d.id);
        for (final m in d.maddeler) {
          final mevzuat = k.bul(m.kanun);
          expect(mevzuat, isNotNull, reason: m.ad);
          expect(k.maddelerOf(mevzuat!).any((x) => x.tur == KMaddeTur.madde && x.no == m.no), isTrue, reason: m.ad);
        }
      }
    }
    for (final id in [for (final e in (json as Map)['degisiklikler'] as List) ...((e as Map)['konular'] as List)]) {
      expect(Content.topic(id as String), isNotNull, reason: id);
    }
  });

  test('yalnız kendi konularındaki değişiklik gösterilir, görülen bir daha çıkmaz', () {
    final p = _p();
    expect(p.mevzuatHepsi, AppFlavor.kolluk);
    p.setMevzuatHepsi(false);
    final benim = DegisiklikService.konularim(p).first;
    s.debugSet({
      'degisiklikler': [
        _kayit('benim', konular: [benim]),
        _kayit('baska', konular: ['olmayan_konu']),
        _kayit('genel'),
      ],
    });
    expect(s.okunmamis(p).map((d) => d.id).toSet(), {'benim', 'genel'});
    p.markMevzuatSeen('benim');
    expect(s.okunmamis(p).map((d) => d.id), ['genel']);
    // "Bütün mevzuat": başka konunun değişikliği de gelir, telefon da onu izler.
    p.setMevzuatHepsi(true);
    expect(s.okunmamis(p).map((d) => d.id).toSet(), {'baska', 'genel'});
    expect(MevzuatBildirim.veri(p)['konular'], containsAll(['olmayan_konu', Content.subjects.last.topics.last.id]));
    p.setMevzuatHepsi(false);
    final v = MevzuatBildirim.veri(p);
    expect(v['uygulama'], AppFlavor.feedName);
    expect(v['bilinen'], ['baska', 'benim', 'genel']);
    expect(v['konular'], contains(benim));
  });

  testWidgets('ana sayfa kartı: tek değişiklikte bağlantı değişikliği açar ve kart kapanır', (t) async {
    t.view.physicalSize = const Size(390, 1600);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    s.debugSet({'degisiklikler': [_kayit('tek')]});
    await t.pumpWidget(SinavApp(progress: _p()));
    await t.pumpAndSettle();
    expect(find.text('Kısa tek'), findsOneWidget);
    final oku = find.byKey(const ValueKey('degisikligi-oku'));
    await t.ensureVisible(oku);
    await t.tap(oku);
    await t.pumpAndSettle();
    expect(find.text('Eski kural'), findsOneWidget);
    expect(find.text('Yeni kural'), findsOneWidget);
    expect(find.text('Maddenin tamamını oku'), findsOneWidget);
    Navigator.of(t.element(find.text('Eski kural'))).pop();
    await t.pumpAndSettle();
    expect(find.text('Kısa tek'), findsNothing);
  });

  testWidgets('liste ve okuma sayfası dar ekranda taşmaz', (t) async {
    t.view.physicalSize = const Size(320, 900);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    s.debugSet(jsonDecode(File('assets/mevzuat_degisiklik/degisiklikler.json').readAsStringSync()));
    for (final w in [const MevzuatDegisiklikListesi(), for (final d in s.liste) MevzuatDegisiklikEkrani(d: d)]) {
      await t.pumpWidget(ProgressScope(progress: _p(), child: MaterialApp(theme: buildTheme(SinavColors.day), home: w)));
      await t.pump(const Duration(milliseconds: 300));
      expect(t.takeException(), isNull);
    }
  });
}
