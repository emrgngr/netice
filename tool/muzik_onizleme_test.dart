// Müzik bölümü önizleme görselleri (telefon ve masaüstü, gündüz ve gece).
//   flutter test tool/muzik_onizleme_test.dart
// Parça listesi build/muzik.json'dan (muzik-arsivi sürümündeki liste) okunur.
// Çıktılar build/screenshots/muzik/.
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/core/music.dart';
import 'package:netice/core/store.dart';
import 'package:netice/l10n/l10n.dart';
import 'package:netice/main.dart';
import 'package:netice/ui/music_screen.dart';

import 'screenshots_test.dart' show loadFonts, shot;

void main() {
  testWidgets('müzik önizleme', timeout: const Timeout(Duration(minutes: 5)), (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(loadFonts);
    L10n.use('tr');
    MusicService.testMode = true;
    final j = jsonDecode(File('build/muzik.json').readAsStringSync()) as Map<String, dynamic>;
    final tracks = [for (final p in j['parcalar'] as List) MusicTrack.fromJson(p as Map<String, dynamic>)];
    final music = MusicService.instance;
    Directory('build/screenshots/muzik').createSync(recursive: true);
    final store = AppStore();
    final dir = Directory.systemTemp.createTempSync('muzik');
    await tester.runAsync(() => store.load(dir: dir));
    store.onboardingDone = true;
    store.ratePrompted = true;
    store.hidePromo(const Duration(days: 3650));
    AppStore.showDemoNotice = false;
    for (final theme in ['light', 'dark']) {
      store.setThemeMode(theme);
      for (final (label, size) in [('telefon', const Size(390, 844)), ('masaustu', const Size(1440, 900))]) {
        // 1) Müzik sayfası, bir parça çalıyor.
        music.debugSetTracks(tracks, playingIndex: 1, isPlaying: true);
        music.position = const Duration(minutes: 1, seconds: 42);
        music.duration = Duration(seconds: tracks[1].seconds);
        music.collapsed = false;
        await shot(tester, NeticeApp(store: store, splash: false), size, 'muzik/${label}_${theme}_1_sayfa', then: () async {
          final nav = tester.state<NavigatorState>(find.byType(Navigator).first);
          nav.push(MaterialPageRoute(builder: (_) => const MusicScreen()));
          await tester.pumpAndSettle();
        });
        // 2) Ana sayfa, yüzen çalar.
        await shot(tester, NeticeApp(store: store, splash: false), size, 'muzik/${label}_${theme}_2_yuzen_calar');
        // 3) Ses düzeyi açık.
        await shot(tester, NeticeApp(store: store, splash: false), size, 'muzik/${label}_${theme}_3_ses', then: () async {
          await tester.tap(find.byKey(const Key('muzik_bar_ses')));
          await tester.pumpAndSettle();
        });
        // 4) Küçültülmüş çalar.
        music.collapsed = true;
        await shot(tester, NeticeApp(store: store, splash: false), size, 'muzik/${label}_${theme}_4_kucuk');
        music.collapsed = false;
      }
    }
    // 5) Henüz çalmıyor (varsayılan): sayfa açılışı.
    store.setThemeMode('light');
    music.debugSetTracks(tracks);
    await shot(tester, NeticeApp(store: store, splash: false), const Size(390, 844), 'muzik/telefon_light_0_kapali', then: () async {
      final nav = tester.state<NavigatorState>(find.byType(Navigator).first);
      nav.push(MaterialPageRoute(builder: (_) => const MusicScreen()));
      await tester.pumpAndSettle();
    });
    debugDisableShadows = true;
  });
}
