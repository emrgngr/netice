// Okuma ve ses › Yazı tipi ve yazı tipi kütüphanesi önizlemesi
// → build/ekranlar/yazi_tipi/*.png
// flutter test tool/yazi_tipi_onizleme_test.dart [--dart-define=NETICE_APP=kolluk]
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:netice_sinav/core/flavor.dart';
import 'package:netice_sinav/core/font_downloads.dart';
import 'package:netice_sinav/ui/font_library_screen.dart';
import 'package:netice_sinav/ui/tools_screen.dart';

import '../test/demo.dart';
import 'ekranlar_test.dart' show app, loadFonts, shot;

/// pubspec.yaml'daki tüm yazı tipi ailelerini yükler (testte varsayılan olarak yüklenmezler).
Future<void> _allFamilies() async {
  final lines = File('pubspec.yaml').readAsLinesSync();
  String? fam;
  final files = <String, List<String>>{};
  for (final l in lines) {
    final m = RegExp(r'^\s+- family: (\S+)').firstMatch(l);
    if (m != null) fam = m.group(1);
    final a = RegExp(r'^\s+- asset: (assets/\S+\.ttf)').firstMatch(l);
    if (a != null && fam != null) (files[fam] ??= []).add(a.group(1)!);
  }
  for (final e in files.entries) {
    if (e.key == 'PlusJakartaSans') continue;
    final loader = FontLoader(e.key);
    for (final f in e.value) {
      loader.addFont(Future.value(ByteData.sublistView(File(f).readAsBytesSync())));
    }
    await loader.load();
  }
}

void main() {
  testWidgets('yazı tipi önizleme', (tester) async {
    FontDownloads.dir = Directory.systemTemp.createTempSync('fonts');
    FontDownloads.allowNetwork = false;
    await tester.runAsync(loadFonts);
    await tester.runAsync(_allFamilies);
    final out = AppFlavor.kolluk ? 'kolluk' : 'sinav';
    for (final night in [false, true]) {
      final g = night ? 'gece' : 'gunduz';
      await shot(tester, app(demoProgress(), night, const ReadingSettingsScreen()), const Size(390, 5200), 'yazi_tipi/${out}_tel_okuma_$g');
      await shot(tester, app(demoProgress(), night, const ReadingSettingsScreen()), const Size(1366, 2600), 'yazi_tipi/${out}_pc_okuma_$g');
      await shot(tester, app(demoProgress(), night, const FontLibraryScreen(selected: 'PlusJakartaSans')), const Size(390, 844),
          'yazi_tipi/${out}_tel_kutuphane_$g', then: () async {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 500)));
        await tester.pump(const Duration(seconds: 1));
      });
    }
    addTearDown(tester.view.reset);
  });
}
