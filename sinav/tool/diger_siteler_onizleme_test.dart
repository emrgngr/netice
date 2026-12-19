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
    OtherSitesService.debugSites = sites;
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
      await shot(tester, app(p, night, body()), const Size(1280, 860), 'diger_siteler_pc_$m', then: wait);
    }
    // Menünün en altı: telefon menüsü (açık/koyu) ve koyu bilgisayar yan menüsü.
    Widget menu({bool onDark = false}) => Scaffold(
      body: Container(
        width: 330,
        color: onDark ? const Color(0xFF0B1430) : null,
        padding: const EdgeInsets.fromLTRB(12, 60, 12, 20),
        child: SingleChildScrollView(child: OtherSitesMenu(onDark: onDark)),
      ),
    );
    for (final night in [false, true]) {
      await shot(tester, app(p, night, menu()), const Size(330, 560), 'diger_siteler_menu_${night ? 'gece' : 'gunduz'}', then: wait);
    }
    await shot(tester, app(p, false, menu(onDark: true)), const Size(330, 560), 'diger_siteler_menu_yan', then: wait);
    debugDisableShadows = true;
  });
}
