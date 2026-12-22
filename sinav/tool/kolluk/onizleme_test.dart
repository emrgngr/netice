// Netice Kolluk (üçüncü uygulama) ekran önizlemeleri → build/kolluk_uygulama/*.png
// flutter test tool/kolluk/onizleme_test.dart --dart-define=NETICE_APP=kolluk
import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/flavor.dart';
import 'package:netice_sinav/core/kolluk_duyuru.dart';
import 'package:netice_sinav/core/kolluk_kutuphane.dart';
import 'package:netice_sinav/core/progress.dart';
import 'package:netice_sinav/l10n/l10n.dart';
import 'package:netice_sinav/ui/app_menu.dart';
import 'package:netice_sinav/ui/kolluk_duyuru_screen.dart';
import 'package:netice_sinav/ui/kolluk_kutuphane_screen.dart';
import 'package:netice_sinav/ui/kolluk_araclar.dart';
import 'package:netice_sinav/ui/kolluk_senaryo_screen.dart';
import 'package:netice_sinav/ui/kolluk_tercuman_screen.dart';
import 'package:netice_sinav/ui/kolluk_vaka_screen.dart';
import 'package:netice_sinav/ui/onboarding_screen.dart';
import 'package:netice_sinav/ui/shell.dart';
import 'package:netice_sinav/ui/splash_screen.dart';

import '../../test/demo.dart';
import '../ekranlar_test.dart' show app, loadFonts, shot;
import '../kolluk_duyuru_onizleme_test.dart' show ornekDuyurular;

/// demoProgress() binlerce cevabı işler (~45 sn): bütün ekranlar aynı örnek kullanıcıyı paylaşır.
Progress? _ortak;
Progress _p() => _ortak ??= _kur();

Progress _kur() {
  final p = demoProgress();
  p.exams
    ..clear()
    ..addAll(['guv_polis_okullari', 'guv_polis_akademisi', 'guv_jsga', 'guv_bekci']);
  p.activeExam = AppFlavor.defaultExam;
  return p;
}

void main() {
  testWidgets('netice kolluk uygulaması', (tester) async {
    debugDisableShadows = false;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('plugins.flutter.io/path_provider'),
      (c) async => Directory.systemTemp.createTempSync('kol').path,
    );
    await tester.runAsync(loadFonts);
    // Testte internet yok: duyuru ekranı ve ana sayfa kaydırıcısı örnek duyurularla dolu görünsün.
    // ignore: invalid_use_of_visible_for_testing_member
    final cfg = KollukDuyurular.yapilandirmaOku(jsonDecode(File('assets/kolluk_duyuru/kaynaklar.json').readAsStringSync()) as Map);
    final duyuru = KollukDuyurular.instance
      ..kaynaklar = cfg.kaynaklar
      // ignore: invalid_use_of_visible_for_testing_member
      ..debugSet(ornekDuyurular(), kurumlar: cfg.kurumlar, yenilendi: DateTime(2026, 12, 16, 8, 30));
    for (final k in cfg.kaynaklar) {
      duyuru.durum[k.id] = KaynakDurum(son: DateTime(2026, 12, 16, 8, 30), adet: 8);
    }
    const tel = Size(390, 844);
    const pc = Size(1366, 820);
    const telUzun = Size(390, 2300);
    final k = KollukKutuphane.instance..testIcinKur(File(kollukKutuphaneAsset).readAsBytesSync());
    final cmk = k.bul('km_cmk')!;
    final m91 = k.maddelerOf(cmk).indexWhere((x) => x.no == '91');
    // Kılavuz (gündüz) ve tanıtım videosu (gece) için: suç ve vaka rehberi, kütüphane araması ve okuyucu,
    // duyurular, senaryolar, tercüman, profil; telefon ve bilgisayar.
    for (final night in [false, true]) {
      final m = night ? 'gece' : 'gunduz';
      // Bilgisayar ekranları yalnız masaüstü videosu (gece) için.
      for (final (boy, on) in [(tel, 'tel'), if (night) (pc, 'pc')]) {
        await shot(tester, app(_p(), night, const KollukVakaScreen()), boy, '../kolluk_uygulama/${on}_14_vaka_$m');
        await shot(tester, app(_p(), night, const KollukVakaDetay(id: 'kasten_yaralama')), boy, '../kolluk_uygulama/${on}_15_vaka_detay_$m');
        await shot(tester, app(_p(), night, const KollukVakaDetay(id: 'aile_ici_siddet')), boy, '../kolluk_uygulama/${on}_15b_vaka_adimlar_$m', then: () async {
          await tester.drag(find.byType(Scrollable).first, const Offset(0, -620));
          await tester.pump(const Duration(milliseconds: 400));
        });
        await shot(tester, app(_p(), night, const KollukKutuphaneScreen(sorgu: 'gözaltı süresi')), boy, '../kolluk_uygulama/${on}_08c_kutuphane_ara_$m');
        await shot(tester, app(_p(), night, KollukMevzuatScreen(mevzuat: cmk, madde: m91, sorgu: 'gözaltı')), boy, '../kolluk_uygulama/${on}_08d_okuyucu_$m');
        await shot(tester, app(_p(), night, const KollukDuyuruScreen()), boy, '../kolluk_uygulama/${on}_18_duyuru_$m');
        await shot(tester, app(_p(), night, const KollukSenaryoScreen()), boy, '../kolluk_uygulama/${on}_16_senaryo_$m');
        await shot(tester, app(_p(), night, const KollukTercumanScreen()), boy, '../kolluk_uygulama/${on}_17_tercuman_$m');
        await shot(tester, app(_p(), night, const Shell(initialTab: 4)), boy, '../kolluk_uygulama/${on}_19_profil_$m');
      }
      if (!night) continue;
      for (final (ad, w) in [
        ('pc_06_sartlar', const KollukDuyuruScreen(sekme: 1)),
        ('pc_07_uygun', const KollukDuyuruScreen(sekme: 2)),
        ('pc_08_kutuphane', const KollukKutuphaneScreen()),
        ('pc_04_saha', const Shell(initialTab: 2)),
        ('pc_05_sinav', const Shell(initialTab: 3)),
      ]) {
        await shot(tester, app(_p(), night, w), pc, '../kolluk_uygulama/${ad}_$m');
      }
      await shot(tester, app(_p(), night, const KollukTutanakScreen()), pc, '../kolluk_uygulama/pc_12_tutanak_$m', then: () async {
        await tester.tap(find.byKey(const ValueKey('tutanak-yakalama')));
        await tester.pumpAndSettle();
      });
    }
    for (final night in [false, true]) {
      final m = night ? 'gece' : 'gunduz';
      await shot(tester, app(_p(), night, const KollukDuyuruScreen(sekme: 1)), tel, '../kolluk_uygulama/tel_06_sartlar_$m');
      await shot(tester, app(_p(), night, const KollukDuyuruScreen(sekme: 2)), tel, '../kolluk_uygulama/tel_07_uygun_$m');
      await shot(tester, app(_p(), night, const KollukKutuphaneScreen()), tel, '../kolluk_uygulama/tel_08_kutuphane_$m');
      await shot(tester, app(_p(), night, SplashScreen(night: night, freezeAt: .97)), tel, '../kolluk_uygulama/tel_00_acilis_$m');
      await shot(tester, app(demoProgress(fresh: true), night, const OnboardingScreen()), tel, '../kolluk_uygulama/tel_01_ilk_acilis_$m');
      await shot(tester, app(demoProgress(fresh: true), night, const OnboardingScreen()), tel, '../kolluk_uygulama/tel_01b_gorev_secimi_$m', then: () async {
        await tester.tap(find.text(tr('Başlayalım')));
        await tester.pump(const Duration(seconds: 1));
        await tester.tap(find.byKey(const ValueKey('ilk-gorev-polis')));
        await tester.pump(const Duration(milliseconds: 500));
      });
      await shot(tester, app(_p(), night, const Shell()), tel, '../kolluk_uygulama/tel_02_ana_$m');
      await shot(tester, app(_p(), night, const Shell()), telUzun, '../kolluk_uygulama/tel_02b_ana_tam_$m');
      for (final (i, ad) in [(1, 'mevzuat'), (2, 'saha'), (3, 'sinav')]) {
        await shot(tester, app(_p(), night, Shell(initialTab: i)), tel, '../kolluk_uygulama/tel_0${i + 2}_${ad}_$m');
      }
      await shot(tester, app(_p(), night, const Shell()), pc, '../kolluk_uygulama/pc_02_ana_$m');
      await shot(tester, app(_p(), night, const Shell(initialTab: 1)), pc, '../kolluk_uygulama/pc_03_mevzuat_$m');
    }
    // Saha araçları ve karşılaştırma.
    for (final night in [false, true]) {
      final m = night ? 'gece' : 'gunduz';
      await shot(tester, app(_p(), night, const KollukSureHesapScreen()), tel, '../kolluk_uygulama/tel_10_sure_$m');
      await shot(tester, app(_p(), night, const KollukKontrolScreen()), tel, '../kolluk_uygulama/tel_11_kontrol_$m', then: () async {
        await tester.tap(find.byKey(const ValueKey('kontrol-yakalama')));
        await tester.pumpAndSettle();
      });
      await shot(tester, app(_p(), night, const KollukTutanakScreen()), tel, '../kolluk_uygulama/tel_12_tutanak_$m', then: () async {
        await tester.tap(find.byKey(const ValueKey('tutanak-yakalama')));
        await tester.pumpAndSettle();
      });
      await shot(tester, app(_p(), night, const NedenNeticeKollukScreen()), const Size(390, 1300), '../kolluk_uygulama/tel_13_neden_$m');
    }
    // Menü açık kalır; bu yüzden en sonda.
    for (final night in [false, true]) {
      await shot(tester, app(_p(), night, const Shell(initialTab: 0)), const Size(390, 1900), '../kolluk_uygulama/tel_09_menu_${night ? 'gece' : 'gunduz'}', then: () async {
        AppMenuDrawer.open(tester.element(find.byType(Shell)));
        await tester.pump(const Duration(seconds: 1));
      });
    }
    debugDisableShadows = true;
  }, timeout: Timeout.none);
}
