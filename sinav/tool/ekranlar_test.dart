// Netice Sınav ekran görüntüleri: build/ekranlar/*.png
// flutter test tool/ekranlar_test.dart
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/ads/ad_admin_screen.dart';
import 'package:netice_sinav/ads/ad_slot.dart';
import 'package:netice_sinav/ads/ads.dart';
import 'package:netice_sinav/core/content.dart';
import 'package:netice_sinav/core/duel.dart';
import 'package:netice_sinav/core/progress.dart';
import 'package:netice_sinav/ui/onboarding_screen.dart';
import 'package:netice_sinav/ui/daily_pack_screen.dart';
import 'package:netice_sinav/ui/duel_screen.dart';
import 'package:netice_sinav/ui/exam_day_screen.dart';
import 'package:netice_sinav/ui/focus_screen.dart';
import 'package:netice_sinav/ui/hap_screen.dart';
import 'package:netice_sinav/ui/quiz_screen.dart';
import 'package:netice_sinav/ui/scope.dart';
import 'package:netice_sinav/ui/shell.dart';
import 'package:netice_sinav/ui/theme.dart';
import 'package:netice_sinav/ui/topic_screen.dart';

import '../test/demo.dart';

Future<void> loadFonts() async {
  final loader = FontLoader('PlusJakartaSans');
  for (final w in ['400Regular', '500Medium', '600SemiBold', '700Bold', '800ExtraBold']) {
    loader.addFont(Future.value(ByteData.sublistView(File('assets/fonts/PlusJakartaSans_$w.ttf').readAsBytesSync())));
  }
  await loader.load();
  final emoji = File('/usr/share/fonts/truetype/noto/NotoColorEmoji.ttf');
  if (emoji.existsSync()) {
    await (FontLoader('Noto Color Emoji')..addFont(Future.value(ByteData.sublistView(emoji.readAsBytesSync())))).load();
  }
  final root = Platform.environment['FLUTTER_ROOT'] ?? '/home/claude/flutter';
  final icon = File('$root/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf');
  if (icon.existsSync()) {
    await (FontLoader('MaterialIcons')..addFont(Future.value(ByteData.sublistView(icon.readAsBytesSync())))).load();
  }
}

Widget app(Progress p, bool night, Widget home) => ProgressScope(
      progress: p,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: buildTheme(night ? SinavColors.night : SinavColors.day),
        home: home,
      ),
    );

Future<void> shot(WidgetTester tester, Widget w, Size size, String name, {Future<void> Function()? then}) async {
  tester.view.physicalSize = size * 2;
  tester.view.devicePixelRatio = 2;
  tester.view.padding = size.width < 600 ? const FakeViewPadding(top: 48, bottom: 40) : FakeViewPadding.zero;
  tester.view.viewPadding = tester.view.padding;
  await tester.pumpWidget(const SizedBox());
  await tester.pumpWidget(RepaintBoundary(key: const ValueKey('shot'), child: w));
  await tester.pump(const Duration(seconds: 1));
  if (then != null) {
    await then();
  }
  await tester.pump(const Duration(seconds: 1));
  await tester.runAsync(() async {
    final b = tester.renderObject<RenderRepaintBoundary>(find.byKey(const ValueKey('shot')));
    final img = await b.toImage(pixelRatio: 2);
    final data = await img.toByteData(format: ui.ImageByteFormat.png);
    final f = File('build/ekranlar/$name.png');
    f.parent.createSync(recursive: true);
    f.writeAsBytesSync(data!.buffer.asUint8List());
  });
}

void main() {
  testWidgets('ekranlar', (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(loadFonts);
    const tel = Size(390, 844);
    const pc = Size(1366, 820);
    final topic = Content.topic('osmanli_kurulus')!;
    for (final night in [false, true]) {
      final m = night ? 'gece' : 'gunduz';
      final p = demoProgress();
      await shot(tester, app(p, night, const Shell()), tel, 'tel_01_ana_$m');
      await shot(tester, app(p, night, const Shell()), pc, 'pc_01_ana_$m');
      await shot(tester, app(p, night, const Shell()), tel, 'tel_02_calis_$m', then: () async {
        await tester.tap(find.text('Çalış').last);
      });
      await shot(tester, app(p, night, TopicScreen(topic: topic)), tel, 'tel_03_konu_ozeti_$m');
      await shot(tester, app(p, night, HapScreen(title: topic.title, haps: topic.haps)), tel, 'tel_04_hap_bilgi_$m');
      await shot(tester, app(p, night, QuizScreen(title: topic.title, examId: 'kpss_lisans', questions: topic.questions, mode: QuizMode.practice)), tel,
          'tel_05_soru_$m', then: () async {
        await tester.tap(find.text('Bursa\'nın başkent yapılması').first);
      });
      final last = p.results.last;
      await shot(tester, app(p, night, ResultScreen(result: last, questions: Content.questionsOf('kpss_lisans').take(18).toList(), answers: List.generate(18, (i) => i % 5 == 0 ? null : (i % 3)))), tel,
          'tel_06_sonuc_$m');
      await shot(tester, app(p, night, const Shell()), tel, 'tel_07_deneme_$m', then: () async {
        await tester.tap(find.text('Deneme').last);
      });
      await shot(tester, app(p, night, const Shell()), tel, 'tel_08_defter_$m', then: () async {
        await tester.tap(find.text('Defter').last);
      });
      await shot(tester, app(p, night, const Shell()), tel, 'tel_09_profil_rozetler_$m', then: () async {
        await tester.tap(find.text('Profil').last);
      });
      await shot(tester, app(p, night, const DailyPackScreen()), tel, 'tel_10_gunluk_paket_$m');
      await shot(tester, app(p, night, const DuelScreen()), tel, 'tel_11_duello_$m');
      await shot(tester, app(p, night, const ExamDayScreen()), tel, 'tel_12_sinav_gunu_$m');
      await shot(tester, app(p, night, const FocusScreen()), tel, 'tel_13_odak_$m');
      await shot(tester, app(demoProgress(fresh: true), night, const OnboardingScreen()), tel, 'tel_00_ilk_acilis_$m');
      for (final (i, n) in const [(0, 'reklamlar'), (1, 'alanlar'), (4, 'ayarlar')]) {
        await shot(tester, app(p, night, AdAdminScreen(initialTab: i)), tel, 'tel_20_reklam_yonetimi_${n}_$m');
      }
      await shot(tester, app(p, night, const AdAdminScreen()), pc, 'pc_20_reklam_yonetimi_$m');
      await shot(tester, app(p, night, const Shell()), pc, 'pc_02_konu_$m', then: () async {
        await tester.tap(find.text('Çalış').last);
      });
    }
    // Yeni reklam türleri: tam ekran ve sponsorlu hap kartı (örnek görsellerle).
    final dir = Directory('build/demo_reklam').absolute.path;
    final tam = Ad(id: 's_tam', type: AdType.image, media: '$dir/tam.png', format: AdFormat.fullscreen, cta: 'Hemen katıl', link: 'https://example.com');
    final hap = Ad(id: 's_hap', type: AdType.image, media: '$dir/hap.png', format: AdFormat.native, cta: 'İncele', link: 'https://example.com');
    if (File('$dir/tam.png').existsSync()) {
      AdService.instance.debugSet([tam, hap], {}, settings: const AdSettings(nativeEvery: 3));
      for (final night in [false, true]) {
        final m = night ? 'gece' : 'gunduz';
        final p = demoProgress();
        Future<void> decode() async {
          for (var k = 0; k < 3; k++) {
            await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 600)));
            await tester.pump(const Duration(milliseconds: 100));
          }
        }
        await shot(tester, app(p, night, AdInterstitial(ad: tam, files: [File(tam.media)])), tel, 'tel_21_tam_ekran_reklam_$m', then: decode);
        await shot(tester, app(p, night, HapScreen(title: topic.title, haps: topic.haps)), tel, 'tel_22_sponsorlu_hap_karti_$m', then: () async {
          for (var k = 0; k < 3; k++) {
            await tester.tap(find.text('Cevabı göster'));
            await tester.pump(const Duration(milliseconds: 500));
            await tester.tap(find.text('Biliyorum'));
            await tester.pump(const Duration(milliseconds: 500));
          }
          await decode();
        });
      }
      AdService.instance.debugSet([], {});
    }
    // Düello kodu örneği konsola
    // ignore: avoid_print
    print(Duel.create('kpss_lisans').withResult(8, 312).code);
    debugDisableShadows = true;
  });
}
