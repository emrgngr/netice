// Videoların ekranları: flutter test tool/tanitim/ekranlar_test.dart --dart-define=CIKTI=/tmp/tanitim
// nokta.json: düğmelerin ekrandaki yeri (0–1); imleç oraya gider.
import 'dart:convert';
import 'dart:io';

import 'package:berrak/core/history.dart';
import 'package:berrak/ui/desktop/shell.dart';
import 'package:berrak/ui/phone/phone_home.dart';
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
    await tap(t, menu('Dosyalarım'));
    await shoot(t, 'pc_ayni');
    point(t, 'fazla', find.text('Fazla kopyaları seç'));
    for (final x in ['Büyük dosyalar', 'Eski indirilenler', 'Boş klasörler', 'Aynı dosyalar']) {
      point(t, 'sekme_$x', find.text(x).first);
    }
    await tap(t, find.text('Fazla kopyaları seç'));
    await shoot(t, 'pc_ayni_secili');
    point(t, 'tasi', button('Kutuya taşı'));
    await tap(t, find.text('Büyük dosyalar').first);
    await shoot(t, 'pc_buyuk');
    await tap(t, find.text('Boş klasörler').first);
    await shoot(t, 'pc_bos');
    await tap(t, menu('Geri getirme kutusu'));
    await shoot(t, 'pc_kutu');
    final item = find.textContaining('Rapor kopyası');
    point(t, 'kutu_dosya', item);
    await tap(t, item);
    await shoot(t, 'pc_kutu_secili');
    point(t, 'geri', button('Eski yerine koy'));
    await tap(t, menu('Raporlar'));
    await shoot(t, 'pc_rapor');
    point(t, 'pdf', button('PDF rapor al'));
    point(t, 'donem', find.text('Son 30 gün'));
    await tap(t, menu('Ayarlar'));
    await shoot(t, 'pc_ayarlar');
    point(t, 'kurum', find.text('Rapor bilgileri'));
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
  });
}
