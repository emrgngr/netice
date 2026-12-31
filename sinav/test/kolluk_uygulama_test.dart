// Üçüncü uygulama (Netice Kolluk) derlemesi. Kolluk derlemesiyle çalıştırın:
//   flutter test test/kolluk_uygulama_test.dart --dart-define=NETICE_APP=kolluk
// Seçeneksiz çalışınca Netice Sınav'ın değişmediğini denetler.
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/ads/ad_slot.dart';
import 'package:netice_sinav/ads/ads.dart';
import 'package:netice_sinav/core/content.dart';
import 'package:netice_sinav/core/flavor.dart';
import 'package:netice_sinav/core/pro.dart';
import 'package:netice_sinav/l10n/l10n.dart';
import 'package:netice_sinav/ui/other_sites.dart';
import 'package:netice_sinav/ui/shell.dart';
import '../tool/ekranlar_test.dart' show app;
import 'demo.dart';

void main() {
  test('Netice Kolluk derleme betiği kolluk sınavlarının tüm derslerini bulur', () {
    final r = Process.runSync('python3', ['tool/kolluk/kimlik.py', '--denetle']);
    expect(r.exitCode, 0, reason: '${r.stdout}${r.stderr}');
  }, skip: Platform.isWindows);

  if (AppFlavor.kolluk) {
    test('Netice Kolluk: yalnız kolluk sınavları ve onların dersleri', () {
      expect(Content.exams, isNotEmpty);
      expect(Content.exams.every((e) => e.group == AppFlavor.kollukGroup), isTrue);
      expect(Content.exams.any((e) => e.id == AppFlavor.defaultExam), isTrue);
      final ids = {for (final e in Content.exams) ...e.subjectIds};
      expect(Content.subjects.every((s) => ids.contains(s.id)), isTrue);
      expect(Content.subjects.any((s) => s.id.startsWith('kmev_')), isTrue);
      expect(Content.subjects.any((s) => s.id == 'ielts'), isFalse);
      final secs = Content.sectionsFor('de');
      expect(secs.length, 1);
      expect(secs.single.groups.single.exams.length, Content.exams.length);
    });

    test('Netice Kolluk: ad, mağaza kimliği, Pro ürünleri', () {
      expect(AppFlavor.name, 'Netice Kolluk');
      expect(AppFlavor.storeId, 'com.netice.kolluk');
      L10n.debugSet('tr', const {});
      expect(tr('Netice Sınav resmî bir kurumla bağlantılı değildir.'), 'Netice Kolluk resmî bir kurumla bağlantılı değildir.');
      for (final p in ProPlan.values) {
        expect(p.productId, startsWith('netice_kolluk_'));
      }
    });

    testWidgets('Reklam yerleri: ana sayfada kart ve şerit, Mevzuat sekmesinde şerit', (tester) async {
      L10n.debugSet('tr', const {});
      tester.view.physicalSize = const Size(412, 1800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      Finder serit(AdPage s) => find.byWidgetPredicate((w) => w is AdBannerBar && w.page == s);
      for (final (sekme, sayfa) in [(0, AdPage.home), (1, AdPage.study), (2, null)]) {
        await tester.pumpWidget(const SizedBox());
        await tester.pumpWidget(app(demoProgress(), false, Shell(initialTab: sekme)));
        await tester.pump(const Duration(seconds: 1));
        expect(find.byType(AdBannerBar), sayfa == null ? findsNothing : findsOneWidget);
        if (sayfa != null) expect(serit(sayfa), findsOneWidget);
        final kart = find.byWidgetPredicate((w) => w is AdSlot && w.page == AdPage.home && w.format == AdFormat.card);
        expect(kart, sekme == 0 ? findsOneWidget : findsNothing);
      }
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 90));
    });

    testWidgets('Diğer sitelerimiz: bilgisayar yan menüsünde, denemede görünür, Pro alınınca gizli', (tester) async {
      L10n.debugSet('tr', const {});
      final sites = (jsonDecode(File('assets/diger_siteler/diger-siteler.json').readAsStringSync()) as Map)['siteler'] as List;
      OtherSitesService.debugSites = [for (final e in sites) OtherSite.fromJson(e as Map<String, dynamic>)];
      final pro = SinavPro.instance;
      addTearDown(() {
        OtherSitesService.debugSites = null;
        pro.debugSet();
      });
      tester.view.physicalSize = const Size(1366, 820);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      pro.debugSet(sales: true, installedAt: DateTime.now());
      expect(pro.inTrial, isTrue);
      await tester.pumpWidget(app(demoProgress(), false, const Shell(initialTab: 1)));
      await tester.pump(const Duration(milliseconds: 300));
      final baslik = find.descendant(of: find.byType(OtherSitesMenu), matching: find.text('DİĞER SİTELERİMİZ'));
      expect(baslik, findsOneWidget);

      pro.debugSet(sales: true, plan: ProPlan.yearly, verifiedAt: DateTime.now());
      await tester.pump(const Duration(milliseconds: 300));
      expect(baslik, findsNothing);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 10));
    });
  } else {
    test('Netice Sınav değişmedi: tüm sınavlar, adı, Pro ürünleri', () {
      expect(Content.exams.length, Content.allExams.length);
      expect(Content.exams.any((e) => e.group != 'Güvenlik'), isTrue);
      expect(AppFlavor.name, 'Netice Sınav');
      L10n.debugSet('tr', const {});
      expect(tr('Netice Sınav'), 'Netice Sınav');
      expect(ProPlan.yearly.productId, 'netice_sinav_pro_yillik');
    });
  }
}
