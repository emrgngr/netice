// Gece/gündüz seçim kutucukları önizlemesi (Ayarlar > Görünüm): 15 dil,
// telefon + masaüstü, gece + gündüz, en büyük yazı boyutu.
//   flutter test tool/tema_secimi_onizleme_test.dart
// Görseller build/tema_secimi/*.png (yalnız Görünüm kartı kırpılır).
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart' show debugDefaultTargetPlatformOverride;
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as im;
import 'package:material_ui/material_ui.dart';
import 'package:netice/core/store.dart';
import 'package:netice/l10n/l10n.dart';
import 'package:netice/main.dart';
import 'package:netice/ui/settings_screen.dart';
import 'package:netice/ui/theme.dart';

import 'screenshots_test.dart' show loadFonts;

void main() {
  testWidgets('tema seçimi', (tester) async {
    await tester.runAsync(loadFonts);
    final store = AppStore();
    await tester.runAsync(() => store.load(dir: Directory.systemTemp.createTempSync('tema')));
    store.onboardingDone = true;
    store.themeMode = 'auto';
    Directory('build/tema_secimi').createSync(recursive: true);
    final cases = <(String, Size, TargetPlatform, bool, double)>[
      for (final l in AppLanguage.all) (l.code, const Size(360, 800), TargetPlatform.android, false, 1.0),
      ('tr', const Size(360, 800), TargetPlatform.android, true, 1.0),
      ('de', const Size(360, 800), TargetPlatform.android, true, 1.0),
      ('tr', const Size(360, 800), TargetPlatform.android, false, 1.5),
      ('ru', const Size(360, 800), TargetPlatform.android, false, 1.5),
      ('de', const Size(360, 800), TargetPlatform.android, false, 1.5),
      ('tr', const Size(1280, 800), TargetPlatform.windows, false, 1.0),
      ('tr', const Size(1280, 800), TargetPlatform.windows, true, 1.0),
      ('de', const Size(1280, 800), TargetPlatform.windows, false, 1.0),
    ];
    for (final (code, size, platform, dark, scale) in cases) {
      L10n.use(code);
      debugDefaultTargetPlatformOverride = platform;
      await tester.pumpWidget(const SizedBox());
      tester.view.physicalSize = size * 2;
      tester.view.devicePixelRatio = 2;
      await tester.pumpWidget(RepaintBoundary(
        key: const ValueKey('k'),
        child: StoreScope(
          store: store,
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: dark ? NTheme.dark() : NTheme.light(),
            builder: (c, child) => Directionality(
              textDirection: code == 'ar' ? TextDirection.rtl : TextDirection.ltr,
              child: MediaQuery(data: MediaQuery.of(c).copyWith(textScaler: TextScaler.linear(scale)), child: child!),
            ),
            home: const SettingsScreen(),
          ),
        ),
      ));
      await tester.pumpAndSettle();
      final title = find.text(tr('Gece ve gündüz modu'));
      await tester.scrollUntilVisible(title, 200, scrollable: find.byType(Scrollable).first);
      await tester.runAsync(() => Scrollable.ensureVisible(tester.element(title), alignment: 0.1));
      await tester.pumpAndSettle();
      final card = find.ancestor(of: title, matching: find.byType(Card)).first;
      final r = tester.getRect(card).inflate(8);
      final name = '${platform == TargetPlatform.windows ? 'masaustu' : 'telefon${size.width.round()}'}_${code}_${dark ? 'gece' : 'gunduz'}${scale > 1 ? '_buyukyazi' : ''}';
      await tester.runAsync(() async {
        final b = tester.renderObject<RenderRepaintBoundary>(find.byKey(const ValueKey('k')));
        final img = await b.toImage(pixelRatio: 2);
        final d = await img.toByteData(format: ui.ImageByteFormat.png);
        final full = im.decodePng(d!.buffer.asUint8List())!;
        final crop = im.copyCrop(full,
            x: (r.left * 2).round().clamp(0, full.width - 1),
            y: (r.top * 2).round().clamp(0, full.height - 1),
            width: (r.width * 2).round().clamp(1, full.width),
            height: (r.height * 2).round().clamp(1, full.height));
        File('build/tema_secimi/$name.png').writeAsBytesSync(im.encodePng(crop));
      });
      expect(tester.takeException(), isNull, reason: name);
    }
    debugDefaultTargetPlatformOverride = null;
  });
}
