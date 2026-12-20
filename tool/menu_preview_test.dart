// Hamburger menü önizlemesi: flutter test tool/menu_preview_test.dart
// Görüntüler build/screenshots/menu_*.png olarak yazılır.
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/core/ads.dart';
import 'package:netice/core/store.dart';
import 'package:netice/main.dart';
import 'package:netice/ui/ad_slot.dart';
import 'package:netice/ui/app_menu.dart';

import 'screenshots_test.dart' show loadFonts, shot;

void main() {
  testWidgets('menü önizlemesi', (tester) async {
    debugDisableShadows = false;
    AdSlot.debugNoVideo = true;
    await tester.runAsync(loadFonts);
    final store = AppStore();
    await tester.runAsync(() => store.load(dir: Directory.systemTemp.createTempSync('menu')));
    store.onboardingDone = true;
    store.ratePrompted = true;
    AdService.instance.debugSet(const [], const {}, settings: const AdSettings(promoCard: false));

    Future<void> open() async {
      await tester.tap(find.byTooltip('Tüm menü').first);
      await tester.pumpAndSettle();
    }

    Future<void> openDesktop() async {
      await tester.tap(find.byTooltip('Tüm menü').first);
      await tester.pumpAndSettle();
    }

    Future<void> scrolled() async {
      await open();
      await tester.drag(find.byType(ListView).last, const Offset(0, -900));
      await tester.pumpAndSettle();
    }

    const phone = Size(390, 844);
    const pc = Size(1440, 900);
    for (final dark in [false, true]) {
      store.themeMode = dark ? 'dark' : 'light';
      final n = dark ? 'gece' : 'gunduz';
      AppMenuDrawer.debugQuery = null;
      await shot(tester, NeticeApp(store: store, splash: false), phone, 'menu_1_telefon_ana_$n');
      await shot(tester, NeticeApp(store: store, splash: false), phone, 'menu_2_telefon_menu_$n', then: open);
      await shot(tester, NeticeApp(store: store, splash: false), phone, 'menu_3_telefon_menu_asagi_$n', then: scrolled);
      AppMenuDrawer.debugQuery = 'karne';
      await shot(tester, NeticeApp(store: store, splash: false), phone, 'menu_4_telefon_ara_$n', then: open);
      AppMenuDrawer.debugQuery = null;
      debugDefaultTargetPlatformOverride = TargetPlatform.windows;
      await shot(tester, NeticeApp(store: store, splash: false), pc, 'menu_5_masaustu_ana_$n');
      await shot(tester, NeticeApp(store: store, splash: false), pc, 'menu_6_masaustu_menu_$n', then: openDesktop);
      debugDefaultTargetPlatformOverride = null;
    }
    store.themeMode = 'light';
    AdService.instance.debugSet(const [], const {});
    debugDisableShadows = true;
  });
}
