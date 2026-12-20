// Üst menü önizlemesi: flutter test tool/ust_menu_preview_test.dart
// Görüntüler build/screenshots/ustmenu_*.png olarak yazılır.
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/core/ads.dart';
import 'package:netice/core/store.dart';
import 'package:netice/main.dart';
import 'package:netice/ui/ad_slot.dart';
import 'package:netice/ui/app_menu.dart';
import 'package:netice/ui/home_screen.dart';

import 'screenshots_test.dart' show loadFonts, shot;

void main() {
  testWidgets('üst menü önizlemesi', (tester) async {
    debugDisableShadows = false;
    AdSlot.debugNoVideo = true;
    await tester.runAsync(loadFonts);
    final store = AppStore();
    await tester.runAsync(() => store.load(dir: Directory.systemTemp.createTempSync('ustmenu')));
    store.onboardingDone = true;
    store.ratePrompted = true;
    AdService.instance.debugSet(const [], const {}, settings: const AdSettings(promoCard: false));

    Future<void> Function() goTab(int i) => () async {
      homeGoTab(tester.element(find.byType(Scaffold).first), i);
      await tester.pumpAndSettle();
    };
    Future<void> openMenu() async {
      AppMenuDrawer.open(tester.element(find.byType(Scaffold).first));
      await tester.pumpAndSettle();
    }

    const phone = Size(390, 844);
    const pc = Size(1440, 900);
    final names = ['ana', 'siniflar', 'kutuphane', 'profil', 'ayarlar'];
    for (final dark in [false, true]) {
      store.themeMode = dark ? 'dark' : 'light';
      final n = dark ? 'gece' : 'gunduz';
      for (var i = 0; i < 5; i++) {
        await shot(tester, NeticeApp(store: store, splash: false), phone, 'ustmenu_tel_${i}_${names[i]}_$n', then: i == 0 ? null : goTab(i));
      }
      await shot(tester, NeticeApp(store: store, splash: false), phone, 'ustmenu_tel_5_menu_$n', then: openMenu);
      debugDefaultTargetPlatformOverride = TargetPlatform.windows;
      await shot(tester, NeticeApp(store: store, splash: false), pc, 'ustmenu_pc_ana_$n');
      debugDefaultTargetPlatformOverride = null;
    }
    store.themeMode = 'light';
    AdService.instance.debugSet(const [], const {});
    debugDisableShadows = true;
  });
}
