// Yabancı dil tanıtımlarının uygulamadaki görünümü (yayın listesinden, gerçek AdSlot ile).
// flutter test tool/yabanci_reklam_onizleme_test.dart --dart-define=DAL=/tmp/rk --dart-define=CIKTI=/tmp/onizleme
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/core/ads.dart';
import 'package:netice/core/store.dart';
import 'package:netice/l10n/l10n.dart';
import 'package:netice/main.dart';
import 'package:netice/ui/ad_slot.dart';

const dal = String.fromEnvironment('DAL', defaultValue: '/tmp/rk');
const cikti = String.fromEnvironment('CIKTI', defaultValue: '/tmp/onizleme');

void main() {
  testWidgets('her dilde yalnız o dilin tanıtımı görünür', (tester) async {
    final j = jsonDecode(File('$dal/reklam/reklamlar.json').readAsStringSync());
    final ads = Ad.listFromJson(j);
    const ham = 'https://raw.githubusercontent.com/emrgngr/netice/reklamlar/';
    final files = {
      for (final a in ads)
        for (final s in a.sources) s: File(s.replaceFirst(ham, '$dal/')),
    };
    for (final f in files.values) {
      expect(f.existsSync(), isTrue, reason: f.path);
    }
    AdSlot.debugNoVideo = true;
    AdService.instance.debugSet(ads, files, settings: AdSettings.fromJson((j as Map)['ayarlar']));
    addTearDown(() {
      AdService.instance.debugSet(const [], const {});
      L10n.use('tr');
    });
    tester.view.physicalSize = const Size(780, 760);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    Directory(cikti).createSync(recursive: true);

    for (final l in AppLanguage.all.where((l) => l.code != 'tr')) {
      L10n.use(l.code);
      for (final ulke in [l.code == 'de' ? 'DE' : 'US', 'TR']) {
        final aud = AdAudience(lang: l.code, country: ulke, now: DateTime(2026, 12, 23, 12));
        for (final p in AdPlacement.all) {
          expect(AdService.instance.adsFor(p.page, p.format, aud).map((a) => a.id), [
            'yd_${p.banner ? 'serit' : 'kart'}_${l.code}',
          ]);
        }
      }
      final key = GlobalKey();
      // Görseller çizimden önce çözülür (test saatinde dosya okuma ilerlemez).
      await tester.runAsync(() async {
        for (final f in files.entries.where((e) => e.key.contains('_${l.code}_')).map((e) => e.value)) {
          final done = Completer<void>();
          FileImage(f)
              .resolve(ImageConfiguration.empty)
              .addListener(
                ImageStreamListener(
                  (_, _) => done.isCompleted ? null : done.complete(),
                  onError: (e, _) => done.completeError(e),
                ),
              );
          await done.future;
        }
      });
      await tester.pumpWidget(
        RepaintBoundary(
          key: key,
          child: StoreScope(
            store: AppStore(),
            child: MaterialApp(
              key: ValueKey(l.code),
              debugShowCheckedModeBanner: false,
              builder: (_, c) => Directionality(textDirection: L10n.direction, child: c!),
              home: const Scaffold(
                body: Padding(
                  padding: EdgeInsets.all(10),
                  child: Column(children: [AdSlot.card(AdPage.home), AdSlot.banner(AdPage.home)]),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 600));
      await tester.runAsync(() async {
        final b = key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
        final im = await b.toImage(pixelRatio: 2);
        final d = await im.toByteData(format: ui.ImageByteFormat.png);
        File('$cikti/${l.code}.png').writeAsBytesSync(d!.buffer.asUint8List());
      });
      await tester.pumpWidget(const SizedBox());
    }
    // Türkiye'deki Türkçe kullanıcı yabancı dil tanıtımı görmez.
    final tr = AdAudience(lang: 'tr', country: 'TR', now: DateTime(2026, 12, 23, 12));
    for (final p in AdPlacement.all) {
      expect(AdService.instance.adsFor(p.page, p.format, tr).where((a) => a.id.startsWith('yd_')), isEmpty);
    }
  });
}
