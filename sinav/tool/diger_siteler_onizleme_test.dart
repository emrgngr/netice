// "Diğer sitelerimiz" slider kartları önizlemesi (Netice Sınav / Kolluk profil sonu):
//   flutter test tool/diger_siteler_onizleme_test.dart → build/ekranlar/diger_siteler_*.png
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/ui/other_sites.dart';

import '../test/demo.dart';
import 'ekranlar_test.dart' show app, loadFonts, shot;

void main() {
  testWidgets('Diğer sitelerimiz önizlemesi', (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(loadFonts);
    final j = jsonDecode(File('assets/diger_siteler/diger-siteler.json').readAsStringSync());
    final sites = [for (final e in j['siteler']) OtherSite.fromJson(e)];
    expect(sites.length, 2);
    // Noktalar görünsün diye her siteye 3 görsel (aynı dosya).
    OtherSitesService.debugSites = [
      for (final s in sites)
        OtherSite(
          id: s.id, name: s.name, url: s.url, logo: s.logo, description: s.description,
          color: s.color, bullets: s.bullets, images: [for (var i = 0; i < 3; i++) s.images.first],
        ),
    ];
    Future<void> wait() async {
      for (var i = 0; i < 4; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 300)));
        await tester.pump();
      }
    }

    final p = demoProgress();
    Widget body() => const Scaffold(
        body: SingleChildScrollView(padding: EdgeInsets.fromLTRB(16, 60, 16, 30), child: OtherSitesSection()));
    for (final night in [false, true]) {
      final m = night ? 'gece' : 'gunduz';
      await shot(tester, app(p, night, body()), const Size(390, 1250), 'diger_siteler_tel_$m', then: wait);
      await shot(tester, app(p, night, body()), const Size(1280, 520), 'diger_siteler_pc_$m', then: wait);
    }
    debugDisableShadows = true;
  });
}
