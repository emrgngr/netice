// Masaüstü Okut akışında reklam yerleşimi: flutter test tool/okut_reklam_test.dart
import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/core/ads.dart';
import 'package:netice/core/store.dart';
import 'package:netice/main.dart';
import 'package:netice/ui/ad_slot.dart';
import 'package:netice/ui/home_screen.dart';
import 'package:netice/ui/exam_screen.dart';

import 'screenshots_test.dart' show loadFonts, shot;

void main() {
  testWidgets('okut reklam', (tester) async {
    debugDisableShadows = false;
    AdSlot.debugNoVideo = true;
    AdSlot.debugDesktop = true;
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    await tester.runAsync(loadFonts);
    final store = AppStore();
    await tester.runAsync(() => store.load(dir: Directory.systemTemp.createTempSync('okutreklam')));
    store.onboardingDone = true;
    store.ratePrompted = true;
    store.hidePromo(const Duration(days: 3650));
    AppStore.showDemoNotice = false;
    const kart = 'https://raw.githubusercontent.com/emrgngr/netice/reklamlar/reklam/medya/kart.jpg';
    const serit = 'https://raw.githubusercontent.com/emrgngr/netice/reklamlar/reklam/medya/serit.jpg';
    AdService.instance.debugSet([
      const Ad(id: 'r1', name: 'kart', type: AdType.image, media: kart, link: 'https://ornek.com', format: AdFormat.card),
      const Ad(id: 'r2', name: 'serit', type: AdType.image, media: serit, link: 'https://ornek.com', format: AdFormat.banner),
    ], {kart: File('test/fixtures/ads/kart.jpg'), serit: File('test/fixtures/ads/serit.jpg')});
    await tester.runAsync(() async {
      for (final f in ['kart', 'serit']) {
        final done = Completer<void>();
        FileImage(File('test/fixtures/ads/$f.jpg')).resolve(ImageConfiguration.empty)
            .addListener(ImageStreamListener((_, _) => done.complete(), onError: (e, _) => done.completeError(e)));
        await done.future;
      }
    });
    const out = String.fromEnvironment('OUT', defaultValue: 'okut');
    Directory('build/screenshots/$out').createSync(recursive: true);
    for (final size in const [Size(1366, 768), Size(1920, 1080)]) {
      final tag = '${size.width.toInt()}';
      final app = NeticeApp(store: store, splash: false);
      await shot(tester, app, size, '$out/${tag}_1_pano');
      await shot(tester, app, size, '$out/${tag}_2_okut_secim', then: () async {
        startScanFlow(tester.element(find.byType(HomeScreen)));
        await tester.pumpAndSettle();
      });
      await shot(tester, app, size, '$out/${tag}_5_sinav', then: () async {
        tester.state<NavigatorState>(find.byType(Navigator).first)
            .push(MaterialPageRoute(builder: (_) => ExamScreen(examId: store.exams.first.id)));
        await tester.pumpAndSettle();
      });
      await shot(tester, app, size, '$out/${tag}_3_okut_ekrani', then: () async {
        startScanFlow(tester.element(find.byType(HomeScreen)));
        await tester.pumpAndSettle();
        await tester.tap(find.byType(ListTile).first);
        await tester.pumpAndSettle();
      });
      await shot(tester, app, size, '$out/${tag}_4_telefondan_al', then: () async {
        startScanFlow(tester.element(find.byType(HomeScreen)));
        await tester.pumpAndSettle();
        await tester.tap(find.byType(ListTile).first);
        await tester.pumpAndSettle();
        final b = find.text('Telefondan al');
        if (b.evaluate().isNotEmpty) {
          await tester.tap(b.last);
          await tester.runAsync(() => Future.delayed(const Duration(seconds: 2)));
          await tester.pumpAndSettle();
        }
      });
    }
    debugDefaultTargetPlatformOverride = null;
    debugDisableShadows = true;
  });
}
