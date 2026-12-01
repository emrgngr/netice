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

    // Çıkarma ve sıralama.
    tester.view.physicalSize = const Size(390, 1400) * 2;
    await tester.pumpWidget(_themed(store, AdEditScreen(ad: ad([src[0], src[1], src[2]]))));
    await tester.pump();
    expect(find.text('3 görsel · 3 saniyede bir değişir'), findsOneWidget);
    await tester.tap(find.byTooltip('Bu görseli çıkar').at(1));
    await tester.pump();
    expect(find.text('2 görsel · 3 saniyede bir değişir'), findsOneWidget);
    List<String> order() => [
      for (final e in find.byWidgetPredicate((w) => w.key is ValueKey<(String, int, String)>).evaluate())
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
    tester.view.resetPhysicalSize();
    debugDisableShadows = true;
  });
}
