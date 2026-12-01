// Reklam düzenleyicide slider görsellerini ekleme/çıkarma/sıralama denetimi ve önizlemesi:
//   flutter test tool/ad_slider_edit_preview_test.dart
// Görüntüler build/screenshots/slider_duzenle_*.png olarak yazılır.
import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart' show RenderRepaintBoundary;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/core/ads.dart';
import 'package:netice/core/store.dart';
import 'package:netice/main.dart';
import 'package:netice/ui/ad_admin_screen.dart';
import 'package:netice/ui/theme.dart';

import 'screenshots_test.dart' show loadFonts;

Future<void> _shot(WidgetTester tester, Widget app, Size size, String name) async {
  tester.view.physicalSize = size * 2;
  tester.view.devicePixelRatio = 2;
  await tester.pumpWidget(const SizedBox());
  await tester.pumpWidget(RepaintBoundary(key: const ValueKey('shot'), child: app));
  for (var i = 0; i < 5; i++) {
    await tester.pump(const Duration(milliseconds: 200));
  }
  await tester.runAsync(() async {
    for (final e in find.byType(Image).evaluate()) {
      try {
        await precacheImage((e.widget as Image).image, e).timeout(const Duration(seconds: 3));
      } catch (_) {
        // Yüklenemeyen görsel boş kalır.
      }
    }
  });
  await tester.pump(const Duration(milliseconds: 200));
  await tester.runAsync(() async {
    final b = tester.renderObject<RenderRepaintBoundary>(find.byKey(const ValueKey('shot')));
    final img = await b.toImage(pixelRatio: 2);
    final data = await img.toByteData(format: ui.ImageByteFormat.png);
    File('build/screenshots/$name.png').writeAsBytesSync(data!.buffer.asUint8List());
  });
}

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

void main() {
  testWidgets('slider görselleri: çıkar, sırala, hepsi görünür', timeout: const Timeout(Duration(minutes: 3)), (
    tester,
  ) async {
    debugDisableShadows = false;
    await tester.runAsync(loadFonts);
    final store = AppStore();
    await tester.runAsync(() => store.load(dir: Directory.systemTemp.createTempSync('slider_duzenle')));
    store.onboardingDone = true;
    store.ratePrompted = true;

    final src = [for (var i = 1; i <= 3; i++) File('test/fixtures/ads/slider$i.jpg').absolute.path];
    // 9 görsel: 10'luk sınırın bir eksiği, "Görsel ekle" kutusu hâlâ görünmeli.
    await tester.runAsync(() async {
      for (final f in src) {
        final done = Completer<void>();
        FileImage(File(f))
            .resolve(ImageConfiguration.empty)
            .addListener(ImageStreamListener((_, _) => done.complete(), onError: (e, _) => done.completeError(e)));
        await done.future;
      }
    });
    final nine = [for (var i = 0; i < 9; i++) src[i % 3]];
    Ad ad(List<String> s) =>
        Ad(id: 'deneme', name: 'Deneme slider', type: AdType.slider, media: s.first, slides: s, seconds: 3);

    for (final (size, label) in [(const Size(390, 1400), 'telefon'), (const Size(1280, 1000), 'bilgisayar')]) {
      for (final dark in [false, true]) {
        await _shot(
          tester,
          _themed(store, AdEditScreen(ad: ad(nine)), dark: dark),
          size,
          'slider_duzenle_${label}_${dark ? 'gece' : 'gunduz'}',
        );
        // Tüm küçük resimler ve "Görsel ekle" ekranda, kaydırmadan erişilebilir.
        final add = find.text('Görsel ekle');
        expect(add, findsOneWidget);
        expect(find.byTooltip('Bu görseli çıkar'), findsNWidgets(9));
        final r = tester.getRect(add);
        expect(r.right <= size.width && r.left >= 0, isTrue, reason: '$label: Görsel ekle ekran dışında');
      }
    }

    // Video görünüm seçenekleri.
    for (final (size, label) in [(const Size(390, 2000), 'telefon'), (const Size(1280, 1500), 'bilgisayar')]) {
      await _shot(
        tester,
        _themed(
          store,
          AdEditScreen(
            ad: const Ad(
              id: 'vid',
              name: 'Deneme video',
              type: AdType.video,
              media: 'https://x/v.mp4',
              videoFit: VideoFit.color,
            ),
          ),
        ),
        size,
        'video_secenekleri_$label',
      );
      expect(find.text('Videonun alana yerleşimi'), findsOneWidget);
      expect(find.text('Zemin rengi'), findsOneWidget);
    }

    // Çıkarma ve sıralama.
    tester.view.physicalSize = const Size(390, 1400) * 2;
    await tester.pumpWidget(_themed(store, AdEditScreen(ad: ad([src[0], src[1], src[2]]))));
    await tester.pump();
    expect(find.text('3 görsel · 3 saniyede bir değişir'), findsOneWidget);
    await tester.tap(find.byTooltip('Bu görseli çıkar').at(1));
    await tester.pump();
    expect(find.text('2 görsel · 3 saniyede bir değişir'), findsOneWidget);
    List<String> order() => [
      for (final e
          in find
              .byWidgetPredicate(
                (w) =>
                    w.key is ValueKey<(String, int, String)> &&
                    (w.key! as ValueKey<(String, int, String)>).value.$1 == 'slayt',
              )
              .evaluate())
        (e.widget.key! as ValueKey<(String, int, String)>).value.$3,
    ];
    expect(order(), [src[0], src[2]]);
    // Son görseli öne al: sıra 1,3 → 3,1.
    await tester.tap(find.byTooltip('Öne al').at(1));
    await tester.pump();
    expect(order(), [src[2], src[0]]);
    // Bir tane daha çıkarınca kaydetmeye izin verilmez (en az 2 görsel).
    await tester.tap(find.byTooltip('Bu görseli çıkar').first);
    await tester.pump();
    expect(find.text('Görselleri seç').evaluate().isEmpty, isTrue);
    expect(find.byTooltip('Bu görseli çıkar'), findsOneWidget);
    await tester.tap(find.text('Kaydet'));
    await tester.pump();
    expect(find.text('Slider için en az 2 görsel ekleyin.'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 5));

    // Her görsele ayrı satış sayfası bağlantısı: sırayla birlikte taşınır ve kaydedilir.
    Ad? saved;
    await tester.pumpWidget(
      _themed(
        store,
        Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: FilledButton(
                onPressed: () async =>
                    saved = await Navigator.of(context)
                        .push<Ad>(MaterialPageRoute(builder: (_) => AdEditScreen(ad: ad([src[0], src[1], src[2]])))),
                child: const Text('aç'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('aç'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    final fields = find.widgetWithText(TextFormField, 'Satış sayfası adresi');
    expect(fields, findsNWidgets(3));
    await tester.enterText(fields.at(0), 'https://a.com/urun');
    await tester.enterText(fields.at(2), 'https://c.com/urun');
    await tester.pump();
    // 3. görseli öne al: bağlantısı da onunla gider.
    await tester.tap(find.byTooltip('Öne al').at(2));
    await tester.pump();
    await tester.tap(find.text('Kaydet').first);
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(saved, isNotNull);
    expect(saved!.slides, [src[0], src[2], src[1]]);
    expect(saved!.slideLinks, ['https://a.com/urun', 'https://c.com/urun', '']);
    // Yanlış adres kaydedilmez.
    await tester.tap(find.text('aç'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    await tester.enterText(find.widgetWithText(TextFormField, 'Satış sayfası adresi').at(1), 'a.com');
    await tester.tap(find.text('Kaydet').first);
    await tester.pump();
    expect(find.text('2. görselin bağlantısı http:// ya da https:// ile başlamalı.'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 5));
    tester.view.resetPhysicalSize();
    debugDisableShadows = true;
  });
}
