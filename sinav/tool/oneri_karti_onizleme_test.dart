// Netice Sınav öneri kartı yönetimi önizlemesi:
//   flutter test tool/oneri_karti_onizleme_test.dart → build/ekranlar/oneri_*.png
import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/ads/ad_admin.dart';
import 'package:netice_sinav/ads/ad_admin_screen.dart';
import 'package:netice_sinav/ads/ads.dart';
import 'package:netice_sinav/ads/promo_editor_screen.dart';
import 'package:netice_sinav/ui/promo_card.dart';

import '../test/demo.dart';
import 'ekranlar_test.dart' show app, loadFonts, shot;

const _med = 'https://raw.githubusercontent.com/emrgngr/netice/reklamlar/reklam/sinav_medya';

void main() {
  const feed = PromoFeed(
    store: 'SepetMix',
    url: 'https://www.sepetmix.com',
    items: [
      PromoItem(title: 'Magic Patch 25\'li Ağrı Bandı', price: '1.600 TL', url: 'https://www.sepetmix.com/a', image: '$_med/a.jpg'),
      PromoItem(title: 'Aselya Güneş Kremi', price: '299 TL', url: 'https://www.sepetmix.com/b', image: '$_med/b.jpg'),
      PromoItem(title: 'Bitkisel Karışım (Krem)', price: '918,64 TL', url: 'https://www.sepetmix.com/c', image: '$_med/c.jpg'),
    ],
  );

  test('öneri listesi Sınav ayarlarıyla yayınlanır ve geri okunur', () {
    final back = AdSettings.fromJson(const AdSettings(promo: feed, promoCount: 2).toJson());
    expect(back.promo!.items.length, 3);
    expect(back.promoCount, 2);
    expect(AdSettings.fromJson({'oneriKarti': true}).promo, isNull);
  });

  testWidgets('Sınav öneri kartı önizlemesi', (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(loadFonts);
    final files = {
      '$_med/a.jpg': File('../promo/img/magic_patch.jpg'),
      '$_med/b.jpg': File('../promo/img/aselya_gunes_kremi.jpg'),
      '$_med/c.jpg': File('../promo/img/kuyruk_bamya_tohumu.jpg'),
    };
    await tester.runAsync(() async {
      for (final f in files.values) {
        final done = Completer<void>();
        FileImage(f)
            .resolve(ImageConfiguration.empty)
            .addListener(ImageStreamListener((_, _) => done.complete(), onError: (e, _) => done.completeError(e)));
        await done.future;
      }
    });
    await tester.runAsync(AdAdmin.instance.load);
    const settings = AdSettings(promo: feed, promoCount: 2);
    AdAdmin.instance.drafts = const [];
    AdAdmin.instance.settings = settings;
    AdService.instance.debugSet(const [], files, settings: settings);

    final p = demoProgress();
    for (final night in [false, true]) {
      final m = night ? 'gece' : 'gunduz';
      await shot(tester, app(p, night, const PromoEditorScreen()), const Size(390, 1750), 'oneri_duzenle_$m');
      await shot(
        tester,
        app(p, night, const Scaffold(body: SafeArea(child: Padding(padding: EdgeInsets.all(16), child: PromoCard())))),
        const Size(390, 520),
        'oneri_kart_$m',
      );
    }
    await shot(tester, app(p, false, const AdAdminScreen(initialTab: 4)), const Size(390, 3000), 'oneri_ayarlar');
    debugDisableShadows = true;
  });
}
