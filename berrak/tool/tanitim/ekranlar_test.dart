// Videoların ekranları: flutter test tool/tanitim/ekranlar_test.dart --dart-define=CIKTI=/tmp/tanitim
// nokta.json: düğmelerin ekrandaki yeri (0–1); imleç oraya gider.
import 'dart:convert';
import 'dart:io';

import 'package:berrak/core/cookies.dart';
import 'package:berrak/core/history.dart';
import 'package:berrak/ui/desktop/shell.dart';
import 'package:berrak/ui/phone/phone_home.dart';
import 'package:berrak/ui/phone/phone_swipe.dart';
import 'package:berrak/ui/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../onizleme_test.dart' show FakeLibrary, desktop, fonts, out, reach, shoot, show;

final points = <String, List<double>>{};

void main() {
  setUpAll(fonts);
  tearDownAll(() => File('$out/nokta.json').writeAsStringSync(jsonEncode(points)));

  void point(WidgetTester t, String name, Finder f) {
    final c = t.getCenter(f), s = t.view.physicalSize / t.view.devicePixelRatio;
    points[name] = [c.dx / s.width, c.dy / s.height];
  }

  Future<void> tap(WidgetTester t, Finder f) async {
    await t.tap(f);
    await t.pump();
    await t.pump(const Duration(milliseconds: 600));
  }

  Finder menu(String x) => find.text(x).first;
  Finder button(String x) => find.widgetWithText(FilledButton, x).last;

  testWidgets('bilgisayar', (t) async {
    final s = desktop();
    s.prefs.theme = 'gunduz';
    // İlk açılış: henüz bakım yapılmamış. Çerezde açık tarayıcı uyarısı olmasın.
    final checked = s.checked;
    s.checked = null;
    s.cookies = CookieScan(s.cookies!.sites);
    await show(t, const Size(1360, 860), s.prefs, DesktopShell(state: s));
    await shoot(t, 'pc_ana');
    point(t, 'tara', find.byType(GoldButton));
    point(t, 'halka', find.byType(DiskRing));
    for (final e in const {
      'onbellek': 'Önbellek temizliği', 'dosyalar': 'Dosyalarım', 'kutu': 'Geri getirme kutusu', 'rapor': 'Raporlar', 'ayarlar': 'Ayarlar'
    }.entries) {
      point(t, 'menu_${e.key}', menu(e.value));
    }
    await tap(t, menu('Önbellek temizliği'));
    await shoot(t, 'pc_onbellek');
    point(t, 'temizle', button('Temizle'));
    point(t, 'kart_chrome', find.text('Chrome önbelleği'));
    point(t, 'kart_edge', find.textContaining('Önce Edge'));
    await tap(t, button('Temizle'));
    await shoot(t, 'pc_onbellek_onay');
    point(t, 'onayla', button('Temizle'));
    await tap(t, find.text('Vazgeç'));
    final found = s.junk;
    s.junk = [];
    await tap(t, menu('Ana sayfa'));
    await tap(t, menu('Önbellek temizliği'));
    await shoot(t, 'pc_tertemiz');
    s.junk = found;
    s.checked = checked;
    await tap(t, menu('Çerezler'));
    await shoot(t, 'pc_cerez');
    point(t, 'izleyici', find.text('İzleyicileri seç'));
    point(t, 'cerez_kart', find.text('reklam-agi.example'));
    await tap(t, find.text('İzleyicileri seç'));
    await shoot(t, 'pc_cerez_secili');
    point(t, 'cerez_sil', button('Çerezleri sil'));
    await tap(t, menu('Dosyalarım'));
    await shoot(t, 'pc_ayni');
    point(t, 'fazla', find.text('Fazla kopyaları seç'));
    for (final x in ['Büyük dosyalar', 'Eski indirilenler', 'Çöp belgeler', 'Boş klasörler', 'Aynı dosyalar']) {
      point(t, 'sekme_$x', find.text(x).first);
    }
    await tap(t, find.text('Fazla kopyaları seç'));
    await shoot(t, 'pc_ayni_secili');
    point(t, 'tasi', button('Kutuya taşı'));
    await tap(t, find.text('Büyük dosyalar').first);
    await shoot(t, 'pc_buyuk');
    await tap(t, find.text('Çöp belgeler').first);
    await shoot(t, 'pc_cop');
    point(t, 'cop_dosya', find.text('ofis_kurulum.exe'));
    await tap(t, find.text('Boş klasörler').first);
    await shoot(t, 'pc_bos');
    await tap(t, menu('Geri getirme kutusu'));
    await shoot(t, 'pc_kutu');
    final item = find.textContaining('Rapor kopyası');
    point(t, 'kutu_dosya', item);
    await tap(t, item);
    await shoot(t, 'pc_kutu_secili');
    point(t, 'geri', button('Eski yerine koy'));
    await tap(t, menu('Programlar'));
    await shoot(t, 'pc_programlar');
    point(t, 'kaldir', find.text('Kaldır').first);
    await tap(t, menu('Başlangıç'));
    await shoot(t, 'pc_baslangic');
    point(t, 'anahtar', find.byType(Switch).first);
    await tap(t, menu('Raporlar'));
    await shoot(t, 'pc_rapor');
    point(t, 'pdf', button('PDF rapor al'));
    point(t, 'donem', find.text('Son 30 gün'));
    await tap(t, menu('Ayarlar'));
    await shoot(t, 'pc_ayarlar');
    point(t, 'kurum', find.text('Rapor bilgileri'));
    await reach(t, 'Zamanlanmış bakım');
    await shoot(t, 'pc_bakim');
    point(t, 'hafta', find.text('Her pazartesi'));
    s.prefs.schedule = 'hafta';
    await tap(t, menu('Ana sayfa'));
    await tap(t, menu('Ayarlar'));
    await reach(t, 'Zamanlanmış bakım');
    await shoot(t, 'pc_bakim_acik');
    await tap(t, menu('Ana sayfa'));
    await shoot(t, 'pc_sonuc');
    final scroll = Scrollable.of(t.element(find.text('Yer açma önerileri'))).position;
    scroll.jumpTo(560.0.clamp(0, scroll.maxScrollExtent));
    await t.pump();
    await shoot(t, 'pc_oneri');
    point(t, 'oneri', find.text('Yer açma önerileri'));
  });

  testWidgets('telefon', (t) async {
    final store = Store(Directory.systemTemp.createTempSync('tanitim').path)..prefs.theme = 'gunduz';
    await show(t, const Size(412, 860), store.prefs, PhoneHome(store: store, library: FakeLibrary()));
    await shoot(t, 'tel_ana');
    point(t, 't_tara', find.byType(GoldButton));
    await tap(t, find.byType(GoldButton));
    await shoot(t, 'tel_sonuc');
    await reach(t, 'Benzer fotoğraflar');
    await shoot(t, 'tel_kartlar');
    point(t, 't_benzer', find.text('Benzer fotoğraflar'));
    await tap(t, find.text('Benzer fotoğraflar'));
    await shoot(t, 'tel_benzer');
    point(t, 't_oneri', find.text('Öneriler dışındakileri seç'));
    await tap(t, find.text('Öneriler dışındakileri seç'));
    await shoot(t, 'tel_benzer_secili');
    point(t, 't_sil', button('Sil'));
    await tap(t, find.byTooltip('Geri'));
    await t.pump(const Duration(seconds: 1));
    await reach(t, 'Büyük videolar');
    point(t, 't_video', find.text('Büyük videolar'));
    await tap(t, find.text('Büyük videolar'));
    await t.pump(const Duration(seconds: 1));
    await shoot(t, 'tel_video');
    Future<void> back() async {
      await tap(t, find.byTooltip('Geri').last);
      await t.pump(const Duration(seconds: 1));
    }

    Future<void> open(String card, String image) async {
      await reach(t, card);
      await tap(t, find.text(card));
      await t.pump(const Duration(seconds: 1));
      await shoot(t, image);
    }

    await back();
    await open('Bulanık fotoğraflar', 'tel_bulanik');
    await back();
    await open('Videoları küçült', 'tel_kucult');
    await tap(t, find.text('Hepsi'));
    await shoot(t, 'tel_kucult_secili');
    point(t, 't_kucult', find.text('Küçült'));
    await tap(t, find.text('Küçült'));
    await t.pump(const Duration(seconds: 1));
    await shoot(t, 'tel_kucultuldu');
    point(t, 't_eski', find.text('Eskilerini sil'));
    await back();
    await open('Bir daha dolmasın', 'tel_rehber');
    await back();
    await open('Kaydırarak ayıkla', 'tel_kaydir');
    await tap(t, find.text('Aralık 2026'));
    await t.pump(const Duration(seconds: 1));
    await shoot(t, 'tel_deste');
    point(t, 't_deste', find.byType(SwipeDeck));
    for (final (name, dx) in [('tel_deste_sag', 110.0), ('tel_deste_sol', -110.0)]) {
      final g = await t.startGesture(t.getCenter(find.byType(SwipeDeck)));
      await g.moveBy(Offset(dx.sign * 30, 0));
      await g.moveBy(Offset(dx, 10));
      await t.pump();
      await shoot(t, name);
      await g.up();
      await t.pump();
      await t.pump(const Duration(milliseconds: 400));
      await t.pump();
    }
  });
}
