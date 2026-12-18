// İlk açılış: isteğe bağlı sınav tercihi (Netice Sınav ve Netice Kolluk) önizlemesi → build/ilk_acilis/*.png
// flutter test tool/ilk_acilis_onizleme_test.dart
// flutter test tool/ilk_acilis_onizleme_test.dart --dart-define=NETICE_APP=kolluk
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/flavor.dart';
import 'package:netice_sinav/l10n/l10n.dart';
import 'package:netice_sinav/ui/onboarding_screen.dart';

import '../test/demo.dart';
import 'ekranlar_test.dart' show app, loadFonts, shot;

void main() {
  testWidgets('ilk açılış sınav tercihi', (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(loadFonts);
    const tel = Size(390, 844);
    final on = AppFlavor.kolluk ? 'kolluk' : 'sinav';
    Future<void> ileri(int kez) async {
      await tester.tap(find.text(tr('Başlayalım')));
      await tester.pump(const Duration(seconds: 1));
      for (var i = 1; i < kez; i++) {
        await tester.tap(find.byType(FilledButton));
        await tester.pump(const Duration(seconds: 1));
      }
    }

    for (final night in [false, true]) {
      final m = night ? 'gece' : 'gunduz';
      // Sınav adımı, hiçbir şey seçilmemişken: ""Seçmeden devam et".
      await shot(tester, app(demoProgress(fresh: true), night, const OnboardingScreen()), tel, '../ilk_acilis/${on}_sinav_secimi_$m', then: () => ileri(AppFlavor.kolluk ? 2 : 1));
      if (AppFlavor.kolluk) {
        await shot(tester, app(demoProgress(fresh: true), night, const OnboardingScreen()), tel, '../ilk_acilis/${on}_gorev_$m', then: () => ileri(1));
      } else {
        await shot(tester, app(demoProgress(fresh: true), night, const OnboardingScreen()), tel, '../ilk_acilis/${on}_plan_secimsiz_$m', then: () => ileri(2));
      }
    }

    // Seçmeden devam: hiçbir şey seçmeden bitirilince uygulama varsayılan sınavla açılır.
    final p = demoProgress(fresh: true);
    await tester.pumpWidget(app(p, false, const OnboardingScreen()));
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.text(tr('Başlayalım')));
    await tester.pump(const Duration(seconds: 1));
    for (var i = 0; i < 2 && !p.onboarded; i++) {
      await tester.tap(find.byKey(const ValueKey('ilk-ileri')));
      await tester.pump(const Duration(seconds: 1));
    }
    expect(p.onboarded, isTrue);
    expect(p.exams, isNotEmpty);
    debugDisableShadows = true;
  });
}
