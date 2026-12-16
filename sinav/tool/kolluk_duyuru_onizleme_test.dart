// Kolluk resmî duyurular önizlemesi: telefon + bilgisayar, gündüz + gece.
// flutter test tool/kolluk_duyuru_onizleme_test.dart → build/kolluk_duyuru/*.png
// Örnek başlıklar kurumların sayfalarında 2026-12-16'da görünenlerdir.
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/kolluk_duyuru.dart';
import 'package:netice_sinav/core/kolluk_sartlar.dart';
import 'package:netice_sinav/ui/kolluk_duyuru_screen.dart';
import 'package:netice_sinav/ui/netice_kolluk_screen.dart';

import '../test/demo.dart';
import 'ekranlar_test.dart' show app, loadFonts;

Future<void> _shot(WidgetTester tester, Widget w, Size size, String name, {Future<void> Function()? sonra}) async {
  tester.view.physicalSize = size * 2;
  tester.view.devicePixelRatio = 2;
  await tester.pumpWidget(const SizedBox());
  await tester.pumpWidget(RepaintBoundary(key: const ValueKey('shot'), child: w));
  await tester.pump(const Duration(seconds: 1));
  await tester.pump(const Duration(seconds: 1));
  if (sonra != null) await sonra();
  final x = tester.takeException();
  if (x != null) {
    // ignore: avoid_print
    print('HATA $name: ${'$x'.split('\n').first}');
  }
  await tester.runAsync(() async {
    final b = tester.renderObject<RenderRepaintBoundary>(find.byKey(const ValueKey('shot')));
    final img = await b.toImage(pixelRatio: 1.5);
    final data = await img.toByteData(format: ui.ImageByteFormat.png);
    final f = File('build/kolluk_duyuru/$name.png');
    f.parent.createSync(recursive: true);
    f.writeAsBytesSync(data!.buffer.asUint8List());
  });
  await tester.pumpWidget(const SizedBox());
}

List<Duyuru> ornekDuyurular() {
  final n = DateTime(2026, 12, 16, 8);
  Duyuru d(String ku, String k, String b, DateTime t, {String tur = 'duyuru', String o = ''}) =>
      Duyuru(url: 'https://example.org/${b.hashCode}', kaynak: k, kurum: ku, tur: tur, baslik: b, tarih: t, ozet: o, ilk: n);
  return [
    d('msb', 'msb_temin', 'HAVA KUVVETLERİ KOMUTANLIĞINA EN AZ DÖRT YIL SÜRELİ FAKÜLTE VEYA YÜKSEKOKUL MEZUNU VE PİLOT LİSANSINA SAHİP OLANLARDAN 2026 YILI PİLOT SINIFI MUVAZZAF SUBAY ADAYI TEMİNİ', DateTime(2026, 12, 14)),
    d('pa', 'pa_duyuru', '2026 Yılı 1416 Bursları Başvuru ve Tercih Kılavuzu', DateTime(2026, 12, 14),
        o: 'Millî Eğitim Bakanlığı Yükseköğretim ve Yurt Dışı Eğitim Genel Müdürlüğü tarafından yürütülen 1416 Bursları kapsamında 2026 yılı başvuruları başlamıştır.'),
    d('egm', 'egm_duyuru', 'EGM Merkez ve Taşra Teşkilatında İstihdam Edilmek Üzere İŞKUR Aracılığıyla 16 Sürekli İşçi Alımı Sonucu', DateTime(2026, 12, 15)),
    d('jsga', 'jsga_duyuru', 'Kriminalistik Tezli Yüksek Lisans Programına Yapılan Değerlendirme Sınav Sonuçları Açıklanmıştır', DateTime(2026, 12, 11)),
    d('msb', 'msb_temin', '2026 YILI DENİZ SINIFI MUVAZZAF SUBAY ADAYI TEMİNİ YAZILI SINAVI SONUÇ DUYURUSU', DateTime(2026, 12, 10)),
    d('msb', 'msb_temin', 'KARA KUVVETLERİ KOMUTANLIĞI 2026 YILI (2026/5 DÖNEM) UZMAN ERBAŞ TEMİNİ', DateTime(2026, 12, 9)),
    d('sg', 'sg_duyuru', 'Sahil Güvenlik Komutanlığı 2026 Yılı Açıktan Devlet Memuru Temini Başvuru Sonuçları', DateTime(2026, 12, 8)),
    d('jandarma', 'jandarma_haber', 'Özbekistan Cumhuriyeti Millî Muhafızlar Komutanlığı Heyetinin Ziyareti', DateTime(2026, 12, 1), tur: 'haber'),
    d('jandarma', 'jandarma_duyuru', '2027 Yılı Uzman Erbaş Temini', DateTime(2026, 11, 23)),
    d('icisleri', 'icisleri_duyuru', 'Bakanlık Merkez ve Taşra Teşkilatında Çalıştırılmak Üzere 4/B Sözleşmeli Personel Alımına İlişkin Başvuru Süresinin Uzatılması Hakkında Duyuru', DateTime(2026, 12, 11)),
    d('egm', 'egm_duyuru', '2026-2. Dönem Sözleşmeli Uçak Pilotu Alımı', DateTime(2026, 12, 4)),
    d('kkk', 'kkk_duyuru', 'Tracia-2026 Tatbikatı Basın Duyurusu', DateTime(2026, 11, 9), tur: 'haber'),
    d('cte', 'cte_duyuru', '334 Sözleşmeli Personel Yerleştirme Sonuçlarına İlişkin Duyuru', DateTime(2026, 11, 19)),
    d('pa', 'pa_haber', 'Polis Akademisi Başkanlığımız ile Jandarma ve Sahil Güvenlik Akademisi Başkanlığı Arasında Kurumsal İş Birliği Protokolü', DateTime(2026, 12, 8), tur: 'haber'),
  ];
}

void main() {
  testWidgets('kolluk duyuru önizleme', timeout: Timeout.none, (tester) async {
    debugDisableShadows = false;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('plugins.flutter.io/path_provider'), (c) async => Directory.systemTemp.createTempSync('kd').path);
    await tester.runAsync(loadFonts);
    // Önizleme aracı (tool/) da bir testtir; analiz yalnız test/ klasörünü test sayar.
    // ignore: invalid_use_of_visible_for_testing_member
    final cfg = KollukDuyurular.yapilandirmaOku(jsonDecode(File('assets/kolluk_duyuru/kaynaklar.json').readAsStringSync()) as Map);
    final s = KollukDuyurular.instance
      ..kaynaklar = cfg.kaynaklar
      ..debugSet(ornekDuyurular(), kurumlar: cfg.kurumlar, yenilendi: DateTime(2026, 12, 16, 8, 30));
    for (final k in cfg.kaynaklar) {
      s.durum[k.id] = KaynakDurum(son: DateTime(2026, 12, 16, 8, 30), adet: 8);
    }
    for (final night in [false, true]) {
      final g = night ? 'gece' : 'gunduz';
      final p = demoProgress()..setActiveExam('guv_msu');
      await _shot(tester, app(p, night, const NeticeKollukScreen()), const Size(390, 1100), 'tel_1_basla_$g');
      await _shot(tester, app(p, night, const KollukDuyuruScreen()), const Size(390, 1700), 'tel_2_duyurular_$g');
      await _shot(tester, app(p, night, const KollukDuyuruScreen(sekme: 1)), const Size(390, 1500), 'tel_3_sartlar_$g');
      await _shot(tester, app(p, night, const KollukSartScreen(sinav: 'guv_msu')), const Size(390, 2100), 'tel_4_msu_sartlari_$g');
      await _shot(tester, app(p, night, const KollukSartScreen(sinav: 'guv_polis_akademisi')), const Size(390, 6200), 'tel_5_polis_akademisi_$g');
      await _shot(tester, app(p, night, const KollukSartScreen(sinav: 'guv_polis_okullari')), const Size(390, 4300), 'tel_6_polis_okullari_$g');
      KollukDuyuruScreen.debugUygunluk(dogum: DateTime(2004, 6, 15), ogrenim: Ogrenim.lise, askerlik: true, yil: 2027);
      await _shot(tester, app(p, night, const KollukDuyuruScreen(sekme: 2)), const Size(390, 3600), 'tel_7_uygun_muyum_$g');
      await _shot(tester, app(p, night, const KollukSartScreen(sinav: 'guv_itfaiye')), const Size(390, 3600), 'tel_8_itfaiye_$g');
      await _shot(tester, app(p, night, const NeticeKollukScreen()), const Size(1366, 900), 'pc_1_basla_$g');
      await _shot(tester, app(p, night, const KollukDuyuruScreen()), const Size(1366, 1300), 'pc_2_duyurular_$g');
      await _shot(tester, app(p, night, const KollukSartScreen(sinav: 'guv_bekci')), const Size(1366, 2300), 'pc_3_bekci_sartlari_$g');
      await _shot(tester, app(p, night, const KollukDuyuruScreen(sekme: 1)), const Size(1366, 1500), 'pc_4_sinav_rehberi_$g');
      await _shot(tester, app(p, night, const KollukKarsilastirScreen()), const Size(1500, 1900), 'pc_5_karsilastirma_$g');
      await _shot(tester, app(p, night, const KollukDuyuruScreen(sekme: 2)), const Size(1366, 2600), 'pc_6_uygun_muyum_$g');
    }
    debugDisableShadows = true;
  });
}
