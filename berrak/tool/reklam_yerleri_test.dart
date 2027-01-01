// ignore_for_file: invalid_use_of_visible_for_testing_member
// Reklam Merkezi önizlemesi: Berrak'taki reklam yerlerinin gerçek ekranı.
//   flutter test tool/reklam_yerleri_test.dart
// Çıktı: build/yer/berrak_<tel|pc>_<sayfa>_<bicim>.png + .json (reklamın ekrandaki yeri, 0–1).
// Sonra: python3 tool/site/reklam_yerleri.py
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:berrak/ads/ad_slot.dart';
import 'package:berrak/ads/ads.dart';
import 'package:berrak/core/history.dart';
import 'package:berrak/main.dart';
import 'package:berrak/ui/desktop/shell.dart';
import 'package:berrak/ui/phone/phone_home.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:material_ui/material_ui.dart';

import 'onizleme_test.dart' show FakeLibrary, desktop, fonts;

void main() {
  setUpAll(fonts);
  for (final phone in [true, false]) {
    testWidgets(phone ? 'telefon' : 'bilgisayar', (t) async {
      final size = phone ? const Size(412, 892) : const Size(1440, 900);
      final out = Directory('build/yer')..createSync(recursive: true), on = 'berrak_${phone ? 'tel' : 'pc'}';
      final places = <String, List<double>>{}, key = GlobalKey();
      t.view
        ..physicalSize = size
        ..devicePixelRatio = 1;
      addTearDown(t.view.reset);
      for (final p in AdPlacement.all) {
        if (phone && p.page != AdPage.home) continue;
        final f = File('${out.path}/_yer_${p.format.name}.png')
          ..writeAsBytesSync(img.encodePng(img.fill(img.Image(width: 1200, height: 1200 ~/ p.format.ratio), color: img.ColorRgb8(221, 229, 225))));
        // Görsel sahte saatin dışında açılmalı; yoksa önizleme sonsuza dek bekler.
        await t.runAsync(() async {
          final done = Completer<void>();
          FileImage(f).resolve(ImageConfiguration.empty).addListener(ImageStreamListener((_, _) => done.complete()));
          await done.future;
        });
        const u = 'https://o.test/y.png';
        final ad = Ad(id: 'x', media: const [u], format: p.format, pages: [p.page.key]);
        AdService.instance.debugSet([ad], {u: f});
        final Widget home;
        final Prefs prefs;
        if (phone) {
          final store = Store(Directory.systemTemp.createTempSync('yer').path);
          prefs = store.prefs;
          home = PhoneHome(store: store, library: FakeLibrary());
        } else {
          final s = desktop();
          if (p.page == AdPage.junk) s.junk = [];
          prefs = s.prefs;
          home = DesktopShell(state: s, initial: switch (p.page) { AdPage.home => pHome, AdPage.junk => pJunk, AdPage.box => pBox, AdPage.report => pReport });
        }
        prefs.theme = 'gunduz';
        await t.pumpWidget(RepaintBoundary(key: key, child: BerrakApp(key: UniqueKey(), prefs: prefs, home: home)));
        final view = find.byType(AdView);
        for (var i = 0; i < 40 && view.evaluate().isEmpty; i++) {
          final s = t.state<ScrollableState>(find.byType(Scrollable).last).position;
          s.jumpTo((s.pixels + 300).clamp(0, s.maxScrollExtent));
          await t.pump(const Duration(milliseconds: 50));
        }
        if (p.format == AdFormat.card) await Scrollable.ensureVisible(view.evaluate().single, alignment: .55);
        await t.pump();
        await t.runAsync(() async {
          for (final e in find.byType(Image).evaluate()) {
            await precacheImage((e.widget as Image).image, e, onError: (_, _) {});
          }
        });
        await t.pump(const Duration(milliseconds: 1200));
        await t.pump(const Duration(milliseconds: 600));
        await t.runAsync(() async {
          final i = await (key.currentContext!.findRenderObject()! as RenderRepaintBoundary).toImage(pixelRatio: phone ? 1.6 : 1);
          File('${out.path}/${on}_${p.page.key}_${p.format.name}.png')
              .writeAsBytesSync((await i.toByteData(format: ui.ImageByteFormat.png))!.buffer.asUint8List());
        });
        final r = t.getRect(view);
        places['${p.page.key}/${p.format.name}'] = [r.left / size.width, r.top / size.height, r.width / size.width, r.height / size.height];
      }
      File('${out.path}/$on.json').writeAsStringSync(jsonEncode(places));
      expect(places, hasLength(phone ? 1 : AdPlacement.all.length));
      AdService.instance.debugSet(const [], const {});
      await t.pumpWidget(const SizedBox());
    });
  }
}
