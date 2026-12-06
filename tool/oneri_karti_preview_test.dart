// Öneri kartını panelden yönetme önizlemesi:
//   flutter test tool/oneri_karti_preview_test.dart
// Görüntüler build/screenshots/ok_*.png olarak yazılır.
import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/core/ad_admin.dart';
import 'package:netice/core/ads.dart';
import 'package:netice/core/promo.dart';
import 'package:netice/core/store.dart';
import 'package:netice/main.dart';
import 'package:netice/ui/ad_admin_screen.dart';
import 'package:netice/ui/ad_slot.dart';
import 'package:netice/ui/promo_card.dart';
import 'package:netice/ui/promo_editor_screen.dart';
import 'package:netice/ui/theme.dart';

import 'screenshots_test.dart' show loadFonts, shot;

Widget _themed(AppStore store, Widget home, {bool dark = false}) => StoreScope(
  store: store,
  child: MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: NTheme.light(),
    darkTheme: NTheme.dark(),
    themeMode: dark ? ThemeMode.dark : ThemeMode.light,
    home: home,
  ),
);

const _img = 'https://raw.githubusercontent.com/emrgngr/netice/main/promo/img';
const _med = 'https://raw.githubusercontent.com/emrgngr/netice/reklamlar/reklam/medya';

void main() {
  final feed = PromoFeed(
    store: 'SepetMix',
    url: 'https://www.sepetmix.com',
    items: [
      const PromoItem(
        title: 'Magic Patch 25\'li Ağrı Bandı',
        price: '1.600 TL',
        url: 'https://www.sepetmix.com/magic-patch-25-li-agri-bandi-TKU1602906',
        image: '$_img/magic_patch.jpg',
      ),
      const PromoItem(
        title: 'Aselya Güneş Kremi',
        price: '299 TL',
        url: 'https://www.sepetmix.com/aselya-gunes-kremi-TKU1202889',
        image: '$_img/aselya_gunes_kremi.jpg',
      ),
      const PromoItem(
        title: 'Okula dönüş kırtasiye seti',
        subtitle: 'Defter, kalem, silgi',
        price: '249 TL',
        url: 'https://www.sepetmix.com/kirtasiye',
        image: '$_med/oneri_2.jpg',
      ),
      const PromoItem(
        title: 'Şifacı Anne Kuyruk ve Bamya Tohumu Yağlı Bitkisel Karışım (Krem)',
        price: '918,64 TL',
        url: 'https://www.sepetmix.com/sifaci-anne',
        image: '$_img/kuyruk_bamya_tohumu.jpg',
      ),
    ],
  );

  test('öneri listesi ayarlarla yayınlanır ve geri okunur', () {
    final s = AdSettings(promo: feed, promoCount: 2, promoShuffle: true);
    final back = AdSettings.fromJson(s.toJson());
    expect(back.promo!.store, 'SepetMix');
    expect(back.promo!.items.length, 4);
    expect(back.promo!.items[2].subtitle, 'Defter, kalem, silgi');
    expect(back.promoCount, 2);
    expect(back.promoShuffle, isTrue);
    // Eski yayınlar (liste yok) hazır listeyle çalışmaya devam eder.
    final old = AdSettings.fromJson({'oneriKarti': true});
    expect(old.promo, isNull);
    expect(old.promoCount, 0);
    expect(const AdSettings().toJson().containsKey('oneriListesi'), isFalse);
    // Kartta gösterilecek ürünler.
    expect(feed.visible(0).length, 4);
    expect(feed.visible(2).map((e) => e.title), [feed.items[0].title, feed.items[1].title]);
    expect(feed.visible(2, shuffle: true, seed: 3).map((e) => e.title), [feed.items[3].title, feed.items[0].title]);
    expect(feed.visible(9).length, 4);
    expect(s.copyWith(clearPromo: true).promo, isNull);
  });

  testWidgets('öneri kartı yönetimi önizlemesi', (tester) async {
    debugDisableShadows = false;
    AdSlot.debugNoVideo = true;
    AdSlot.debugCountry = 'TR';
    AdSlot.debugDesktop = false;
    await tester.runAsync(loadFonts);
    final store = AppStore();
    await tester.runAsync(() => store.load(dir: Directory.systemTemp.createTempSync('ok')));
    store.onboardingDone = true;
    store.ratePrompted = true;

    await tester.runAsync(AdAdmin.instance.load);
    final settings = AdSettings(promo: feed, promoCount: 3);
    AdAdmin.instance.drafts = const [];
    AdAdmin.instance.settings = settings;
    AdAdmin.instance.dirty = true;
    AdService.instance.debugSet(const [], {'$_med/oneri_2.jpg': File('test/fixtures/ads/kart.jpg')}, settings: settings);

    // Görseller önceden çözülür (yoksa ekran görüntüsü beklerken takılır).
    await tester.runAsync(() async {
      final done = Completer<void>();
      FileImage(File('test/fixtures/ads/kart.jpg'))
          .resolve(ImageConfiguration.empty)
          .addListener(ImageStreamListener((_, _) => done.complete(), onError: (e, _) => done.completeError(e)));
      await done.future;
    });

    // 1) Reklam yönetimi > Ayarlar: yeni "Öneri kartını düzenle" satırı.
    await shot(
      tester,
      _themed(store, const AdAdminScreen(initialTab: 4)),
      const Size(390, 2500),
      'ok_1_ayarlar',
    );

    // 2) Öneri kartı düzenleme ekranı (gündüz ve gece).
    await shot(tester, _themed(store, const PromoEditorScreen()), const Size(390, 1750), 'ok_2_duzenle');
    await shot(tester, _themed(store, const PromoEditorScreen(), dark: true), const Size(390, 1750), 'ok_3_duzenle_gece');

    // 3) Sayıyı azalt: kartta 2 ürün.
    await shot(
      tester,
      _themed(store, const PromoEditorScreen()),
      const Size(390, 1100),
      'ok_4_sayi_azalt',
      then: () async {
        await tester.tap(find.byKey(const ValueKey('oneri-azalt')));
        await tester.pumpAndSettle();
      },
    );
    expect(AdAdmin.instance.settings.promoCount, 2);

    // 4) Ürün ekleme sayfası.
    await shot(
      tester,
      _themed(store, PromoItemEditor(item: feed.items[2])),
      const Size(390, 1150),
      'ok_5_urun_duzenle',
    );

    // 5) Bilgisayar.
    await shot(tester, _themed(store, const PromoEditorScreen()), const Size(1280, 900), 'ok_6_bilgisayar');

    // 6) Kullanıcının ana sayfada gördüğü kart (yayından sonra).
    AdService.instance.debugSet(
      const [],
      {'$_med/oneri_2.jpg': File('test/fixtures/ads/kart.jpg')},
      settings: AdSettings(promo: feed, promoCount: 3),
    );
    await shot(
      tester,
      _themed(
        store,
        Scaffold(
          appBar: AppBar(title: const Text('Ana sayfa')),
          body: ListView(padding: const EdgeInsets.all(16), children: const [PromoCard()]),
        ),
      ),
      const Size(390, 420),
      'ok_7_ana_sayfa_karti',
    );
    debugDisableShadows = true;
  });
}
