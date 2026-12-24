// Netice Sınav ekran görüntüleri: build/ekranlar/*.png
// flutter test tool/ekranlar_test.dart
import 'dart:convert';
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
import 'package:netice_sinav/core/library.dart';
import 'package:netice_sinav/core/podcast.dart';
import 'package:netice_sinav/core/podcast_player.dart';
import 'package:netice_sinav/ui/library_screen.dart';
import 'package:netice_sinav/ui/podcast_screen.dart';
import 'package:netice_sinav/core/progress.dart';
import 'package:netice_sinav/l10n/l10n.dart';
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
import 'package:netice_sinav/ui/tools_screen.dart';
import 'package:netice_sinav/ui/score_screen.dart';
import 'package:netice_sinav/ui/calendar_screen.dart';
import 'package:netice_sinav/ui/collection_screen.dart';
import 'package:netice_sinav/ui/word_games_screen.dart';
import 'package:netice_sinav/ui/share_card.dart';
import 'package:netice_sinav/ui/ai_screens.dart';
import 'package:netice_sinav/ui/solve_screen.dart';
import 'package:netice_sinav/core/solve.dart';
import 'package:netice_sinav/ui/splash_screen.dart';
import 'package:netice_sinav/ui/community_screens.dart';
import 'package:netice_sinav/ui/guide_screens.dart';
import 'package:netice_sinav/ui/help_screen.dart';
import 'package:netice_sinav/core/community.dart';
import 'package:netice_sinav/core/ai.dart';
import 'package:netice_sinav/core/mevzuat.dart';
import 'package:netice_sinav/core/security.dart';
import 'package:netice_sinav/core/updates.dart';
import 'package:netice_sinav/ui/security_screen.dart';
import 'package:netice_sinav/ui/update_ui.dart';
import 'package:netice_sinav/ui/app_menu.dart';
import 'package:netice_sinav/ui/exam_picker.dart';
import 'package:netice_sinav/ui/tests_screen.dart';
import 'package:netice_sinav/ui/netice_kolluk_screen.dart';
import 'package:netice_sinav/ui/kolluk_basucu_screen.dart';
import 'package:netice_sinav/ui/kolluk_rehber_screen.dart';
import 'package:netice_sinav/core/kolluk_basucu.dart';
import 'package:netice_sinav/ui/live_race_screen.dart';
import 'package:netice_sinav/ui/time_alert_screen.dart';
import 'package:netice_sinav/core/live_race.dart';
import 'dart:math' as math;
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import '../test/demo.dart';

Future<void> loadFonts() async {
  final loader = FontLoader('PlusJakartaSans');
  for (final w in ['400Regular', '500Medium', '600SemiBold', '700Bold', '800ExtraBold']) {
    loader.addFont(Future.value(ByteData.sublistView(File('assets/fonts/PlusJakartaSans_$w.ttf').readAsBytesSync())));
  }
  await loader.load();
  for (final (fam, files) in const [
    ('AtkinsonHyperlegible', ['AtkinsonHyperlegibleNext-Regular', 'AtkinsonHyperlegibleNext-Bold']),
    ('Lexend', ['Lexend-Regular', 'Lexend-Bold']),
    ('Andika', ['Andika-Regular', 'Andika-Bold']),
    ('Anton', ['Anton-Regular']),
    ('DejaVuSans', ['DejaVuSans', 'DejaVuSans-Bold']),
  ]) {
    final l = FontLoader(fam);
    for (final f in files) {
      l.addFont(Future.value(ByteData.sublistView(File('assets/fonts/$f.ttf').readAsBytesSync())));
    }
    await l.load();
  }
  // Başka dilde ekranlar: Latin dışı yazılar (Kiril, Arapça, Çince, Japonca, Korece, Hintçe) için
  // Noto yazı tipi 'NotoDil' adıyla yüklenir (temadaki yedek yazı tipi listesinde; cihazda sistem yazı tipi kullanılır).
  final noto = switch (_dil) {
    'ar' => ['NotoSansArabic-Regular', 'NotoSansArabic-Bold'],
    'zh' => ['NotoSansSC-Regular'],
    'ja' => ['NotoSansJP-Regular'],
    'ko' => ['NotoSansKR-Regular'],
    'hi' => ['NotoSansDevanagari-Regular'],
    _ => ['NotoSans-Regular', 'NotoSans-Bold'],
  };
  final nl = FontLoader('NotoDil');
  for (final f in noto) {
    final file = File('../assets/pdf_fonts/$f.ttf');
    if (file.existsSync()) nl.addFont(Future.value(ByteData.sublistView(file.readAsBytesSync())));
  }
  await nl.load();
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
        locale: L10n.locale,
        supportedLocales: [for (final l in AppLanguage.all) Locale(l.code)],
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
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
  // Çizimler (kupa vb.) ilk çekimde de hazır olsun; yoksa yeri boş çıkar.
  await tester.runAsync(() async {
    for (final e in find.byType(Image).evaluate()) {
      await precacheImage((e.widget as Image).image, e, onError: (_, _) {});
    }
  });
  await tester.pump(const Duration(seconds: 1));
  await tester.runAsync(() async {
    final b = tester.renderObject<RenderRepaintBoundary>(find.byKey(const ValueKey('shot')));
    final img = await b.toImage(pixelRatio: 2);
    final data = await img.toByteData(format: ui.ImageByteFormat.png);
    final f = File(_dil == 'tr' ? 'build/ekranlar/$name.png' : 'build/ekranlar/$_dil/$name.png');
    f.parent.createSync(recursive: true);
    f.writeAsBytesSync(data!.buffer.asUint8List());
  });
}

/// Başka dilde ekranlar: flutter test tool/ekranlar_test.dart --dart-define=DIL=de → build/ekranlar/de/
const _dil = String.fromEnvironment('DIL', defaultValue: 'tr');

void main() {
  if (_dil != 'tr') {
    Map<String, String> load(String c) => (jsonDecode(File('assets/l10n/$c.json').readAsStringSync()) as Map).cast<String, String>();
    L10n.debugSet(_dil, {...load('en'), ...load(_dil)});
  }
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
        await tester.tap(find.text(tr('Çalış')).last);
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
        await tester.tap(find.text(tr('Deneme')).last);
      });
      await shot(tester, app(p, night, const Shell()), tel, 'tel_08_defter_$m', then: () async {
        await tester.tap(find.text(tr('Defter')).last);
      });
      await shot(tester, app(p, night, const Shell()), tel, 'tel_09_profil_rozetler_$m', then: () async {
        await tester.tap(find.text(tr('Profil')).last);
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
        await tester.tap(find.text(tr('Çalış')).last);
      });
      // Bilgisayar ekranları (masaüstü tanıtım videoları için).
      await shot(tester, app(demoProgress(fresh: true), night, const OnboardingScreen()), pc, 'pc_00_ilk_acilis_$m');
      await shot(tester, app(p, night, TopicScreen(topic: topic)), pc, 'pc_03_konu_ozeti_$m');
      await shot(tester, app(p, night, HapScreen(title: topic.title, haps: topic.haps)), pc, 'pc_04_hap_bilgi_$m');
      await shot(tester, app(p, night, QuizScreen(title: topic.title, examId: 'kpss_lisans', questions: topic.questions, mode: QuizMode.practice)), pc,
          'pc_05_soru_$m', then: () async {
        await tester.tap(find.text('Bursa\'nın başkent yapılması').first);
      });
      await shot(tester, app(p, night, ResultScreen(result: last, questions: Content.questionsOf('kpss_lisans').take(18).toList(), answers: List.generate(18, (i) => i % 5 == 0 ? null : (i % 3)))), pc,
          'pc_06_sonuc_$m');
      await shot(tester, app(p, night, const Shell()), pc, 'pc_07_deneme_$m', then: () async {
        await tester.tap(find.text(tr('Deneme')).last);
      });
      await shot(tester, app(p, night, const Shell()), pc, 'pc_08_defter_$m', then: () async {
        await tester.tap(find.text(tr('Defter')).last);
      });
      await shot(tester, app(p, night, const Shell()), pc, 'pc_09_profil_rozetler_$m', then: () async {
        await tester.tap(find.text(tr('Profil')).last);
      });
      await shot(tester, app(p, night, const DailyPackScreen()), pc, 'pc_10_gunluk_paket_$m');
      await shot(tester, app(p, night, const DuelScreen()), pc, 'pc_11_duello_$m');
      await shot(tester, app(p, night, const ExamDayScreen()), pc, 'pc_12_sinav_gunu_$m');
      await shot(tester, app(p, night, const FocusScreen()), pc, 'pc_13_odak_$m');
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
            await tester.tap(find.text(tr('Cevabı göster')));
            await tester.pump(const Duration(milliseconds: 500));
            await tester.tap(find.text(tr('Biliyorum')));
            await tester.pump(const Duration(milliseconds: 500));
          }
          await decode();
        });
      }
      AdService.instance.debugSet([], {});
    }
    // Kütüphane ve podcast.
    PodcastPlayer.debugSilent = true;
    final lib = Library.instance..debugNoSave = true;
    lib.notes.clear();
    lib.episodes.clear();
    final note = lib.addNote('Anayasa hukuku: temel kavramlar', _demoNote, file: 'anayasa_notlari.pdf');
    lib.addNote('YDS: Passive voice', 'The passive voice is used when the action is more important than the doer. It is formed with be and the past participle. '
        'In academic texts the passive is very common because it sounds objective. Modal verbs can also be used in the passive form, such as can be done.');
    final ep = PodcastBuilder.fromText(id: 'not:${note.id}:orta', title: note.title, text: note.body, source: 'not:${note.id}');
    lib.saveEpisode(ep);
    final ep2 = PodcastBuilder.fromTopic(topic);
    lib.saveEpisode(ep2);
    lib.setPosition(ep2.id, 3, 1);
    lib.setPosition(ep.id, 2, 2);
    for (final night in [false, true]) {
      final m = night ? 'gece' : 'gunduz';
      final p = demoProgress();
      await shot(tester, app(p, night, const LibraryScreen()), tel, 'tel_30_kutuphane_podcast_$m');
      await shot(tester, app(p, night, PodcastScreen(episode: ep, autoplay: false)), tel, 'tel_31_podcast_oynatici_$m', then: () async {
        await tester.pump(const Duration(milliseconds: 500));
      });
      await shot(tester, app(p, night, PodcastScreen(episode: ep2, autoplay: false)), tel, 'tel_32_studyo_sesleri_$m', then: () async {
        showStudioVoicePicker(tester.element(find.byType(PodcastScreen)), ep2);
        for (var i = 0; i < 6; i++) {
          await tester.pump(const Duration(milliseconds: 200));
        }
      });
      await shot(tester, app(p, night, const LibraryScreen()), pc, 'pc_30_kutuphane_podcast_$m');
      await shot(tester, app(p, night, PodcastScreen(episode: ep2, autoplay: false)), pc, 'pc_31_podcast_oynatici_$m', then: () async {
        await tester.pump(const Duration(milliseconds: 500));
      });
    }
    // Düello kodu örneği konsola
    // ignore: avoid_print
    print(Duel.create('kpss_lisans').withResult(8, 312).code);
    debugDisableShadows = true;
  });

  // Öneri belgesi araçları: puan hesaplama, cevap kontrolü, takvim, koleksiyon,
  // konu haritası, kelime oyunları, paylaşılabilir kartlar, okuma ve ses.
  testWidgets('araçlar', (tester) async {
    debugDisableShadows = false;
    final topic = Content.topic('osmanli_kurulus')!;
    await tester.runAsync(loadFonts);
    const tel = Size(390, 844);
    const pc = Size(1366, 820);
    Future<void> fillScore() async {
      final fields = find.byType(TextField);
      const vals = ['26', '3', '21', '6', '22', '4', '14', '3', '8', '1', '5', '1'];
      for (var k = 0; k < vals.length && k < fields.evaluate().length; k++) {
        await tester.enterText(fields.at(k), vals[k]);
      }
      await tester.pump();
    }

    for (final night in [false, true]) {
      final m = night ? 'gece' : 'gunduz';
      final p = demoProgress();
      p.applyDates['kpss_lisans'] = [dayKey(DateTime.now().subtract(const Duration(days: 2))), dayKey(DateTime.now().add(const Duration(days: 6)))];
      for (var k = 0; k < 30; k++) {
        p.studyHours.update('21', (v) => v + 1, ifAbsent: () => 1);
      }
      await shot(tester, app(p, night, const ToolsScreen()), tel, 'tel_40_araclar_$m');
      await shot(tester, app(p, night, const ScoreScreen()), tel, 'tel_41_puan_hesaplama_$m', then: fillScore);
      await shot(tester, app(p, night, const ScoreScreen(tab: 1)), tel, 'tel_42_cevap_kontrolu_$m', then: () async {
        final f = find.byType(TextField);
        await tester.enterText(f.at(0), 'ABCDEABCDEABCDEABCDEABCDEABCDEEDCBAEDCBAEDCBAEDCBAEDCBAEDCBA' * 2);
        await tester.enterText(f.at(1), 'ABCDEABCDAABCDEAB-DEABCDEABC-EEDCBAEDCBAEDCB-EDCBAEDDBAEDCBA' * 2);
        await tester.pump();
      });
      await shot(tester, app(p, night, const CalendarScreen()), tel, 'tel_43_sinav_takvimi_$m');
      await shot(tester, app(p, night, const CollectionScreen()), tel, 'tel_44_hap_koleksiyonu_$m');
      await shot(tester, app(p, night, const ConquerScreen()), tel, 'tel_45_konu_haritasi_$m');
      await shot(tester, app(p, night, const WordGamesScreen()), tel, 'tel_46_kelime_oyunlari_$m');
      await shot(tester, app(p, night, ShareCardScreen(kind: ShareKind.result, result: p.results.last)), tel, 'tel_47_sonuc_karti_$m');
      await shot(tester, app(p, night, const ShareCardScreen(kind: ShareKind.weekly)), tel, 'tel_48_haftalik_ozet_$m');
      await shot(tester, app(p, night, const ReadingSettingsScreen()), tel, 'tel_49_okuma_ses_$m');
      await shot(tester, app(p, night, QuizScreen(title: topic.title, examId: 'kpss_lisans', questions: topic.questions, mode: QuizMode.exam)), tel, 'tel_50_karalama_$m',
          then: () async {
        await tester.tap(find.byIcon(Icons.draw_outlined));
        await tester.pump();
        final g = tester.getCenter(find.text(topic.questions.first.text));
        await tester.dragFrom(g + const Offset(-120, 10), const Offset(180, 30));
        await tester.dragFrom(g + const Offset(40, 60), const Offset(-60, 120));
        await tester.pump();
      });
      SinavAi.client = MockClient((r) async => http.Response(
          jsonEncode((jsonDecode(r.body) as Map)['kind'] == 'solve' ? aiSolveOrnek : _aiExplain), 200,
          headers: {'content-type': 'application/json; charset=utf-8'}));
      // Çözüm yolu ekranları: örnek öğretmen anlatımıyla aynı soru (olumsuz köklü).
      Future<void> tapSeen(Finder f) async {
        await tester.ensureVisible(f);
        await tester.pump();
        await tester.tap(f);
        await tester.pump();
      }

      final q0 = Content.question('q_osm_9') ?? topic.questions.first;
      SolutionBook.instance.debugClear();
      p.solveAuto = true;
      await shot(tester, app(p, night, SolveScreen(q: q0, chosen: (q0.answer + 1) % q0.options.length)), tel, 'tel_51_cozum_yolu_$m');
      await shot(tester, app(p, night, SolveScreen(q: q0, chosen: (q0.answer + 1) % q0.options.length)), pc, 'pc_51_cozum_yolu_$m');
      // Çözüm yolu: öğretmen anlatımının adımları (4. adıma kaydırılmış).
      await shot(tester, app(p, night, SolveScreen(q: q0, chosen: (q0.answer + 1) % q0.options.length)), tel, 'tel_57_ogretmen_anlatimi_$m', then: () async {
        await tester.pump(const Duration(milliseconds: 300));
        await tapSeen(find.text(tr('Hepsini göster')));
        await tester.tap(find.text(tr('Çöz')).first);
        await tester.pumpAndSettle();
      });
      p.solveAuto = null;
      SolutionBook.instance.debugClear();
      // Cevap gizli: kademeli ipucu ve kendin dene.
      final nh = SolvePlan.of(q0).hints.length;
      await shot(tester, app(p, night, SolveScreen(q: q0, knownChoice: false, hideAnswer: true)), tel, 'tel_54_cozum_ipucu_$m', then: () async {
        await tapSeen(find.textContaining(tr('İpucu al ({0}/{1})', [1, nh])));
        await tapSeen(find.textContaining(tr('Bir ipucu daha ({0}/{1})', [2, nh])));
        await tapSeen(find.textContaining(tr('Bir ipucu daha ({0}/{1})', [3, nh])));
        await tester.tap(find.text(tr('İpucu')).first);
        await tester.pumpAndSettle();
      });
      // Konu testinde cevaplamadan önce "Takıldım: ipucu ver".
      final i0 = topic.questions.indexWhere((x) => x.id == q0.id);
      final qs0 = i0 < 0 ? topic.questions : [...topic.questions.skip(i0), ...topic.questions.take(i0)];
      await shot(tester, app(p, night, QuizScreen(title: topic.title, examId: 'kpss_lisans', questions: qs0, mode: QuizMode.practice)), tel, 'tel_55_testte_ipucu_$m',
          then: () async {
        await tapSeen(find.text(tr('Takıldım: ipucu ver')));
        await tapSeen(find.textContaining(tr('Bir ipucu daha ({0}/{1})', [2, nh])));
        await tapSeen(find.textContaining(tr('Bir ipucu daha ({0}/{1})', [3, nh])));
        await tester.ensureVisible(find.text(tr('Çözüm yolu')));
        await tester.pumpAndSettle();
      });
      // Çözüm defteri ve hata türleri.
      SolutionBook.instance.put(q0.id, SolveMode.full, aiSolveOrnek.cast<String, dynamic>());
      final mk = {...p.mistakes};
      p.mistakes
        ..[q0.id] = MistakeKind.misread.id
        ..[topic.questions[1].id] = MistakeKind.unknown.id
        ..[topic.questions[2].id] = MistakeKind.misread.id
        ..[topic.questions[3].id] = MistakeKind.twoOptions.id;
      p.selfSolved.addAll([topic.questions[4].id, topic.questions[5].id]);
      p.hintsUsed = 9;
      await shot(tester, app(p, night, const SolutionBookScreen()), tel, 'tel_56_cozum_defteri_$m');
      await shot(tester, app(p, night, const SolutionBookScreen()), pc, 'pc_56_cozum_defteri_$m');
      p.mistakes
        ..clear()
        ..addAll(mk);
      SolutionBook.instance.debugClear();
      p.aiPlan = jsonEncode({..._aiPlan, 'exam': p.activeExam, 'made': DateTime.now().toIso8601String()});
      await shot(tester, app(p, night, const WeeklyPlanScreen()), tel, 'tel_52_haftalik_plan_$m');
      await shot(tester, app(p, night, const PhotoSolveScreen()), tel, 'tel_53_fotograftan_soru_$m');
      await shot(tester, app(p, night, const WeeklyPlanScreen()), pc, 'pc_52_haftalik_plan_$m');
      SinavAi.client = null;
      await shot(tester, app(p, night, const ToolsScreen()), pc, 'pc_40_araclar_$m');
      await shot(tester, app(p, night, const ScoreScreen()), pc, 'pc_41_puan_hesaplama_$m', then: fillScore);
      await shot(tester, app(p, night, const ConquerScreen()), pc, 'pc_45_konu_haritasi_$m');
      await shot(tester, app(p, night, const CollectionScreen()), pc, 'pc_44_hap_koleksiyonu_$m');
    }
    debugDisableShadows = true;
  });

  testWidgets('açılış', (tester) async {
    await tester.runAsync(loadFonts);
    const tel = Size(390, 844);
    const pc = Size(1366, 820);
    final p = demoProgress();
    for (final style in ['sinav', 'tarama']) {
      for (final night in [false, true]) {
        final m = night ? 'gece' : 'gunduz';
        for (final t in [0.10, 0.30, 0.50, 0.62, 0.70, 0.80, 0.97]) {
          final k = (t * 100).round().toString().padLeft(2, '0');
          await shot(tester, app(p, night, SplashScreen(style: style, night: night, freezeAt: t)), tel, 'acilis/${style}_tel_${m}_$k');
        }
        await shot(tester, app(p, night, SplashScreen(style: style, night: night, freezeAt: 0.97)), pc, 'acilis/${style}_pc_${m}_97');
        await shot(tester, app(p, night, SplashScreen(style: style, night: night, freezeAt: 0.40)), pc, 'acilis/${style}_pc_${m}_40');
      }
    }
  });

  // 1.0.1: Güvenlik ve Askerî bölümü, mevzuat kartı, yeni sürüm kartı, LGS dersleri (tanıtım videoları).
  testWidgets('güvenlik', (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(loadFonts);
    const tel = Size(390, 844);
    const pc = Size(1366, 820);
    Progress guvenlik() {
      final p = demoProgress();
      p.finishOnboarding(selected: ['guv_polis_akademisi', 'guv_jsga', 'guv_msu', 'kpss_lisans'], active: 'guv_polis_akademisi', target: 80, goal: 40, name: 'Deniz');
      final now = DateTime.now();
      p.updateSecurity((s) {
        s.targets['parkur'] = 85;
        for (final (i, ms) in [99800, 96400, 93100, 91200, 88700, 86900].indexed) {
          s.logs.add(FitnessLog(date: now.subtract(Duration(days: 30 - i * 5)), kind: 'parkur', ms: ms));
        }
        for (final (i, v) in [3, 4, 4, 5].indexed) {
          s.ratings.add(InterviewRating(date: now.subtract(Duration(days: 8 - i * 2)), questionId: 'k${i + 1}', score: v, seconds: 70 + i * 10));
        }
        s.shift = '12/36';
        final d = now.subtract(const Duration(days: 1));
        s.shiftStart = DateTime(d.year, d.month, d.day, 8).toIso8601String();
      });
      return p;
    }

    Future<void> run() async {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 1400)));
      await tester.pump(const Duration(milliseconds: 200));
    }

    for (final night in [false, true]) {
      final m = night ? 'gece' : 'gunduz';
      for (final (size, d) in [(tel, 'tel'), (pc, 'pc')]) {
        final p = guvenlik();
        await shot(tester, app(p, night, const SecurityScreen()), size, '${d}_70_guvenlik_merkezi_$m');
        await shot(tester, app(p, night, const SecurityScreen()), size, '${d}_71_guvenlik_sinavlari_$m', then: () async {
          await tester.drag(find.byType(Scrollable).first, Offset(0, d == 'tel' ? -520 : -300));
          await tester.pump(const Duration(milliseconds: 600));
        });
        await shot(tester, app(p, night, const FitnessScreen()), size, '${d}_72_kronometre_$m', then: () async {
          await tester.tap(find.text(tr('Başlat')));
          await run();
          await tester.tap(find.text(tr('Tur')));
          await run();
          await tester.tap(find.text(tr('Durdur')));
          await tester.pump(const Duration(milliseconds: 200));
        });
        await shot(tester, app(p, night, const InterviewScreen(seed: 7)), size, '${d}_73_mulakat_provasi_$m', then: () async {
          await tester.tap(find.text(tr('Provaya başla')));
          await tester.pump(const Duration(seconds: 6));
        });
        await shot(tester, app(p, night, const ShiftScreen()), size, '${d}_74_nobet_modu_$m');
        // Mevzuat güncelleme kartı ve yeni sürüm kartı ana sayfada.
        final h = demoProgress();
        MevzuatService.instance.debugSet({
          'guncellemeler': [
            {
              'id': 'demo_anayasa',
              'tarih': '2026-11-20',
              'baslik': 'Anayasa değişikliği yürürlüğe girdi',
              'metin': 'Yasama ve yürütme ile ilgili maddeler değişti. İlgili konu özetleri güncellendi; artık geçerli olmayan sorular testlerden kaldırıldı.',
              'konular': ['yasama', 'yurutme'],
              'gecersizSorular': ['demo_1', 'demo_2', 'demo_3', 'demo_4'],
            },
          ],
        });
        await shot(tester, app(h, night, const Shell()), size, '${d}_75_mevzuat_karti_$m');
        MevzuatService.instance.debugSet(null);
        UpdateService.instance.debugSetLatest('1.0.2');
        await shot(tester, app(h, night, const Shell()), size, '${d}_76_yeni_surum_karti_$m');
        UpdateService.instance.debugSetLatest(null);
        await shot(tester, app(h, night, const Shell()), size, '${d}_77_yenilikler_$m', then: () async {
          showDialog<void>(context: tester.element(find.byType(Shell)), builder: (_) => WhatsNewDialog(version: '1.0.1', items: releaseNotes().first.items));
          await tester.pump(const Duration(milliseconds: 600));
        });
        // LGS: Fen Bilimleri, T.C. İnkılap Tarihi, Din Kültürü.
        final l = demoProgress()..setActiveExam('lgs');
        await shot(tester, app(l, night, const Shell()), size, '${d}_78_lgs_dersler_$m', then: () async {
          await tester.tap(find.text(tr('Çalış')).last);
          await tester.pump(const Duration(milliseconds: 600));
          final fen = find.text('Fen Bilimleri');
          if (fen.evaluate().isEmpty) {
            await tester.scrollUntilVisible(fen, 300, scrollable: find.byType(Scrollable).first);
          }
          await tester.ensureVisible(fen.first);
          await tester.drag(find.byType(Scrollable).first, const Offset(0, 120));
          await tester.pump(const Duration(milliseconds: 600));
        });
      }
    }
    debugDisableShadows = true;
  });

  // 1.0.2–1.0.7 yenilikleri (tanıtım videoları): konu anlatımı, menü, arama,
  // resmî çıkmış sorular, MEBİ kısayolu, resmî sınav takvimi.
  testWidgets('yenilikler', (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(loadFonts);
    const tel = Size(390, 844);
    const pc = Size(1366, 820);
    final topic = Content.topic('osmanli_kurulus')!;
    final lgsTopic = Content.topicsOf('lgs').firstWhere((t) => t.title.isNotEmpty);
    for (final night in [false, true]) {
      final m = night ? 'gece' : 'gunduz';
      for (final (size, d) in [(tel, 'tel'), (pc, 'pc')]) {
        final p = demoProgress();
        await shot(tester, app(p, night, TopicScreen(topic: topic)), size, '${d}_80_konu_anlatimi_$m', then: () async {
          await tester.drag(find.byType(Scrollable).first, Offset(0, d == 'tel' ? -900 : -600));
          await tester.pump(const Duration(milliseconds: 600));
        });
        await shot(tester, app(p, night, const Shell()), size, '${d}_81_menu_$m', then: () async {
          AppMenuDrawer.open(tester.element(find.byType(Shell)));
          await tester.pump(const Duration(milliseconds: 800));
        });
        await shot(tester, app(p, night, const SearchScreen(query: 'Lozan')), size, '${d}_82_arama_$m', then: () async {
          await tester.pump(const Duration(milliseconds: 800));
        });
        await shot(tester, app(p, night, const OfficialPapersScreen()), size, '${d}_83_cikmis_sorular_$m');
        final l = demoProgress()..finishOnboarding(selected: ['lgs', 'yks_tyt'], active: 'lgs', target: 450, goal: 40, name: 'Ece');
        await shot(tester, app(l, night, TopicScreen(topic: lgsTopic)), size, '${d}_84_mebi_$m');
        await shot(tester, app(p, night, const CalendarScreen()), size, '${d}_85_resmi_takvim_$m');
        // Yardım: kullanım kılavuzu, videolar, sık sorulanlar (rehber videosu ve kılavuz PDF'i için).
        await shot(tester, app(p, night, const HelpScreen()), size, '${d}_90_kilavuz_$m', then: () async {
          await tester.tap(find.byType(ExpansionTile).first);
          await tester.pump(const Duration(milliseconds: 800));
        });
        await shot(tester, app(p, night, const HelpScreen(initialTab: 1)), size, '${d}_91_videolar_$m');
        await shot(tester, app(p, night, const HelpScreen(initialTab: 2)), size, '${d}_92_sss_$m');
      }
    }
    debugDisableShadows = true;
  });

  // 1.0.8+ yenilikleri (kılavuz ve rehber videoları): ulusal/uluslararası sınav listesi,
  // açık kaynaklar ve lisanslar, deneme soru şeridi ve Tüm sorular paneli.
  testWidgets('dunya ve serit', (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(loadFonts);
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('plugins.flutter.io/path_provider'), (c) async => Directory.systemTemp.createTempSync('ek').path);
    const tel = Size(390, 844);
    const pc = Size(1366, 820);
    final exam = Content.exam('kpss_lisans');
    final qs = mixedMock(exam.id, exam.questionCount, math.Random(7));
    for (final night in [false, true]) {
      final m = night ? 'gece' : 'gunduz';
      for (final (size, d) in [(tel, 'tel'), (pc, 'pc')]) {
        final p = demoProgress();
        for (final (focus, n) in [(null, '86_sinav_listesi'), ('uluslararasi', '87_uluslararasi')]) {
          await shot(tester, app(p, night, Builder(builder: (c) => Scaffold(body: Center(child: TextButton(onPressed: () => ExamPicker.open(c, focus: focus), child: const Text('aç')))))),
              size, '${d}_${n}_$m', then: () async {
            await tester.tap(find.text('aç'));
            for (var i = 0; i < 12; i++) {
              await tester.pump(const Duration(milliseconds: 100));
            }
          });
        }
        await shot(tester, app(p, night, const OpenSourcesScreen()), size, '${d}_88_acik_kaynaklar_$m');
        Future<void> coz() async {
          for (var k = 0; k < 8; k++) {
            if (k != 3) {
              await tester.tap(find.text(String.fromCharCode(65 + (k % 4))).first);
              await tester.pump();
            }
            final mark = find.text(tr('İşaretle'));
            if ((k == 2 || k == 3) && mark.evaluate().isNotEmpty) {
              await tester.tap(mark.first);
              await tester.pump();
            }
            await tester.tap(find.text(tr('Sonraki')).first);
            for (var i = 0; i < 8; i++) {
              await tester.pump(const Duration(milliseconds: 100));
            }
          }
        }
        Widget quiz() => app(p, night, QuizScreen(title: tr('{0} karma deneme', [exam.name]), examId: exam.id, questions: qs, mode: QuizMode.exam, timeLimit: exam.minutes * 60));
        await shot(tester, quiz(), size, '${d}_58_soru_seridi_$m', then: coz);
        if (d == 'tel') {
          await shot(tester, quiz(), size, '${d}_59_tum_sorular_$m', then: () async {
            await coz();
            await tester.tap(find.text(tr('Tüm sorular')).first);
            for (var i = 0; i < 8; i++) {
              await tester.pump(const Duration(milliseconds: 100));
            }
          });
        }
      }
    }
    debugDisableShadows = true;
  });

  // Kolluk rehberi (site Ekranlar galerisi): aramada kaynaklı "Hızlı cevap" kartı ve mevzuat konusu.
  testWidgets('kolluk', (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(loadFonts);
    const tel = Size(390, 844);
    const pc = Size(1366, 820);
    final konu = Content.topic('km_gozalti');
    for (final night in [false, true]) {
      final m = night ? 'gece' : 'gunduz';
      for (final (size, d) in [(tel, 'tel'), (pc, 'pc')]) {
        final p = demoProgress();
        // Arama, uygulamadaki gibi bir sayfanın üstüne açılır (geri tuşu görünür).
        for (final (q, n) in const [('ifade alma', '93_hizli_cevap'), ('silah ruhsatı', '94_hizli_cevap_ruhsat')]) {
          await shot(tester, app(p, night, Builder(builder: (c) => Scaffold(body: Center(child: TextButton(onPressed: () => SearchScreen.open(c, query: q), child: const Text('aç')))))),
              size, '${d}_${n}_$m', then: () async {
            await tester.tap(find.text('aç'));
            for (var i = 0; i < 12; i++) {
              await tester.pump(const Duration(milliseconds: 100));
            }
            FocusManager.instance.primaryFocus?.unfocus();
            await tester.pump(const Duration(milliseconds: 300));
          });
        }
        if (konu != null) await shot(tester, app(p, night, TopicScreen(topic: konu)), size, '${d}_95_kolluk_konu_$m');
      }
    }
    debugDisableShadows = true;
  });

  // Netice Kolluk bölümü, canlı yarışma ve süre uyarıları (kılavuz, rehber videoları, site).
  testWidgets('netice kolluk ve yarisma', (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(loadFonts);
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('plugins.flutter.io/path_provider'), (c) async => Directory.systemTemp.createTempSync('ky').path);
    const tel = Size(390, 844);
    const pc = Size(1366, 820);
    LiveRace race() {
      final qs = Content.questionsOf('kpss_lisans').where((q) => q.options.length <= 5).skip(40).take(10).toList();
      final r = LiveRace(questions: qs, seconds: 20, title: 'KPSS Lisans', random: math.Random(4));
      r.addHost('Deniz', '⭐');
      for (final (n, a) in [('Elif', '🦊'), ('Mert', '🐼'), ('Zeynep', '🦉'), ('Can', '🚀'), ('Ayşe', '🐝'), ('Burak', '🐯'), ('Selin', '🦋')]) {
        r.join(pin: r.pin, nick: n, avatar: a);
      }
      return r;
    }

    for (final night in [false, true]) {
      final m = night ? 'gece' : 'gunduz';
      for (final (size, d) in [(tel, 'tel'), (pc, 'pc')]) {
        final p = demoProgress();
        await shot(tester, app(p, night, const NeticeKollukScreen()), size, '${d}_96_netice_kolluk_$m');
        await shot(tester, app(p, night, const NeticeKollukScreen(sekme: KollukSekme.mevzuat)), size, '${d}_96b_kolluk_mevzuat_$m');
        await shot(tester, app(p, night, const LiveRaceSetupScreen()), size, '${d}_97_canli_yarisma_$m');
        final r = race();
        await shot(tester, app(p, night, LiveRaceHostScreen(race: r, offline: true, auto: false, music: false)), size, '${d}_97b_yarisma_oda_$m');
        r.start();
        final t0 = DateTime.now();
        for (final (k, pl) in r.players.indexed) {
          r.answer(pl, k.isEven ? r.current!.answer : (r.current!.answer + 1) % r.current!.options.length, t0.add(Duration(milliseconds: 1500 + k * 900)));
        }
        r.reveal();
        r.board();
        await shot(tester, app(p, night, LiveRaceHostScreen(race: r, offline: true, auto: false, music: false)), size, '${d}_97c_yarisma_siralama_$m');
        await tester.pumpWidget(const SizedBox());
        await shot(tester, app(p, night, const TimeAlertScreen()), size, '${d}_98_sure_uyarilari_$m');
      }
    }
    debugDisableShadows = true;
  });

  // Netice Kolluk sekmeleri (kılavuz "Netice Kolluk" bölümü ve Netice Kolluk tanıtım videoları).
  testWidgets('netice kolluk sekmeler', (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(loadFonts);
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('plugins.flutter.io/path_provider'), (c) async => Directory.systemTemp.createTempSync('ks').path);
    const tel = Size(390, 844);
    const pc = Size(1366, 820);
    for (final night in [false, true]) {
      final m = night ? 'gece' : 'gunduz';
      for (final (size, d) in [(tel, 'tel'), (pc, 'pc')]) {
        final p = demoProgress();
        for (final (s, n) in const [
          (KollukSekme.teskilat, '96c_kolluk_teskilat'),
          (KollukSekme.hatalar, '96d_kolluk_hatalar'),
          (KollukSekme.anlatim, '96e_kolluk_anlatim'),
          (KollukSekme.hap, '96f_kolluk_hap'),
          (KollukSekme.soru, '96g_kolluk_soru'),
          (KollukSekme.sozluk, '96h_kolluk_sozluk'),
          (KollukSekme.kariyer, '96i_kolluk_kariyer'),
        ]) {
          await shot(tester, app(p, night, NeticeKollukScreen(sekme: s)), size, '${d}_${n}_$m');
        }
        await shot(tester, app(p, night, TeskilatDetayScreen(teskilat: kollukTeskilatlari.first)), size, '${d}_96j_teskilat_detay_$m');
        await shot(tester, app(p, night, const KollukRehberiScreen()), size, '${d}_96k_kolluk_rehberi_$m');
        await tester.pumpWidget(const SizedBox());
      }
    }
    debugDisableShadows = true;
  });

  testWidgets('topluluk', (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(loadFonts);
    const tel = Size(390, 844);
    const pc = Size(1366, 820);
    final names = ['Kartal', 'Elif.K', 'Mert 34', 'Zeynep', 'Ayaz', 'Deniz', 'Ece_06', 'Can', 'Nisa', 'Emir', 'Defne', 'Yusuf', 'Asel', 'Ömer', 'Duru'];
    final ends = DateTime.now().add(const Duration(days: 2, hours: 5)).millisecondsSinceEpoch;
    Community.client = MockClient((r) async {
      final path = r.url.path;
      Object body;
      if (path == '/t/lig') {
        body = {
          'week': '2026-W49', 'ends': ends, 'tier': 2, 'up': 5, 'down': 5,
          'players': [for (var i = 0; i < names.length; i++) {'nick': i == 6 ? 'Zeynep' : i == 3 ? 'Ece_06' : names[i], 'xp': i == 6 ? 1445 : 2400 - i * 130 - (i * i * 3), 'me': i == 6}],
        };
      } else if (path == '/t/deneme') {
        body = {'week': '2026-W49', 'ends': ends, 'done': true, 'net': 41.25, 'rank': 128, 'percentile': 87, 'count': 1012, 'avg': 29.4, 'best': 57.5, 'total': 60, 'histogram': [8, 21, 64, 132, 210, 248, 180, 96, 41, 12]};
      } else if (path == '/t/grup') {
        body = {
          'code': 'K7M2QX', 'name': '12-A KPSS Kursu', 'exam': 'kpss_lisans', 'task': 'Bu hafta Paragraf konusundan 200 soru ve Türkiye geneli deneme.', 'owner': true, 'mockAvg': 38.6, 'mockCount': 9,
          'members': [
            for (var i = 0; i < 6; i++)
              {
                'nick': names[i + 1], 'xp': 1900 - i * 210, 'net': i < 4 ? 44.0 - i * 3.5 : null, 'me': false,
                if (i != 4) 'stats': {'minutes': 320 - i * 40, 'answered': 410 - i * 50, 'correct': 300 - i * 45, 'streak': 12 - i, 'weak': i.isEven ? ['Paragraf', 'Sayı problemleri'] : ['Coğrafi konum'], 'days': [40, 75, 60, 90, 30, 110, 55 - i * 5]},
                if (i == 4) 'private': true,
              },
          ],
        };
      } else if (path == '/t/kurumlar') {
        body = {'week': '2026-W49', 'ends': ends, 'groups': [
          {'name': 'Ankara Kızılay Kurs Merkezi', 'members': 48, 'avg': 44.12},
          {'name': '12-A KPSS Kursu', 'members': 9, 'avg': 38.6},
          {'name': 'İzmir Bornova Etüt', 'members': 22, 'avg': 36.25},
          {'name': 'Trabzon Gençlik Kursu', 'members': 15, 'avg': 33.8},
          {'name': 'Konya Meram Dershanesi', 'members': 31, 'avg': 31.05},
        ]};
      } else if (path == '/t/yorum') {
        body = {'q': 'x', 'comments': [
          {'id': 1, 'nick': 'Elif.K', 'text': 'Önce "değildir" kelimesinin altını çizdim. Sonra her şıkkı Orhan Bey dönemine ait mi diye tek tek kontrol ettim; devşirme I. Murat dönemi.', 'likes': 24, 'liked': true, 'mine': false, 'created': 0},
          {'id': 2, 'nick': 'Mert 34', 'text': 'Kısaca: Orhan Bey = ilk para, ilk medrese, ilk düzenli ordu. Devşirme ve Pençik I. Murat.', 'likes': 11, 'liked': false, 'mine': false, 'created': 0},
          {'id': 3, 'nick': 'Zeynep', 'text': 'Ben bunu hap bilgi kartlarıyla ezberledim, deneme sınavlarında hep çıkıyor.', 'likes': 3, 'liked': false, 'mine': true, 'created': 0},
        ]};
      } else if (path == '/t/oda') {
        body = {'room': 'genel', 'count': 27, 'everywhere': 140, 'people': [for (var i = 0; i < 12; i++) {'nick': names[i], 'left': 20 - i, 'me': i == 0}]};
      } else {
        body = {'ok': true};
      }
      return http.Response(jsonEncode(body), 200, headers: {'content-type': 'application/json; charset=utf-8'});
    });
    for (final night in [false, true]) {
      final m = night ? 'gece' : 'gunduz';
      final p = demoProgress()..nickname = 'Zeynep';
      p.groups.add(const CommunityGroup(code: 'K7M2QX', name: '12-A KPSS Kursu', exam: 'kpss_lisans', ownerKey: 'xxxxxxxxxxxxxxxxxxxxxxxx'));
      p.prefs.addAll([
        {'kurum': 'Adalet Bakanlığı · Zabıt Kâtibi', 'il': 'Ankara', 'kod': '2010101', 'not': 'Geçen dönem 84,1'},
        {'kurum': 'Sağlık Bakanlığı · VHKİ', 'il': 'İzmir', 'kod': '', 'not': ''},
        {'kurum': 'Milli Eğitim Bakanlığı · Memur', 'il': 'Ankara', 'kod': '', 'not': 'Nitelik 4001'},
      ]);
      await shot(tester, app(p, night, const CommunityScreen()), tel, 'tel_60_topluluk_$m');
      await shot(tester, app(p, night, const LeagueScreen()), tel, 'tel_61_lig_$m');
      p.markMock('${Community.isoWeek(DateTime.now())}:${p.activeExam}');
      await shot(tester, app(p, night, const NationalMockScreen()), tel, 'tel_62_turkiye_geneli_$m');
      await shot(tester, app(p, night, GroupScreen(group: p.groups.first)), tel, 'tel_63_ogretmen_panosu_$m', then: () async {
        await tester.tap(find.text('Elif.K').first);
        await tester.pump(const Duration(seconds: 1));
      });
      await shot(tester, app(p, night, const InstitutionsScreen()), tel, 'tel_64_kurum_ligi_$m');
      await shot(tester, app(p, night, const CommentsScreen(q: 'q', title: 'Tartışma', hint: 'Bu soruyu nasıl çözdün?', questionText: 'Aşağıdakilerden hangisi Orhan Bey döneminde gerçekleşen gelişmelerden biri değildir?')), tel, 'tel_65_tartisma_$m');
      await shot(tester, app(p, night, const PreferenceGuideScreen()), tel, 'tel_66_tercih_rehberi_$m');
      await shot(tester, app(p, night, const ShortLessonsScreen()), tel, 'tel_67_kisa_anlatim_$m', then: () async {
        await tester.pump(const Duration(seconds: 4));
      });
      await shot(tester, app(p, night, const LeagueScreen()), pc, 'pc_61_lig_$m');
      await shot(tester, app(p, night, GroupScreen(group: p.groups.first)), pc, 'pc_63_ogretmen_panosu_$m');
    }
    Community.client = null;
    debugDisableShadows = true;
  });
}

const _aiExplain = {
  'steps': [
    'Osmanlı Beyliği 1299 civarında Söğüt ve Domaniç çevresinde kuruldu; kurucusu Osman Bey kabul edilir.',
    'Bizans sınırında olması, gaza ve cihat anlayışıyla sürekli fetih yapmasını sağladı.',
    'Ahilik teşkilatı ve Türkmen göçleri beyliğin hızla büyümesine destek oldu.',
  ],
  'why_wrong': 'Seçtiğin şık Anadolu Selçuklu dönemine ait bir bilgi. Soru kuruluş dönemi Osmanlı Beyliğini soruyor; dönemleri karıştırmak bu sorunun en sık yapılan hatası.',
  'remember': 'Sınırda doğan beylik büyür: Bizans komşuluğu + gaza anlayışı = hızlı büyüme.',
  'practice_question': 'Osmanlının ilk başkenti neresidir?',
  'practice_answer': 'Bursa (1326, Orhan Bey döneminde alındı). Söğüt ise ilk merkezdir.',
  'note': '',
  'used': 4,
  'limit': 60,
};

const _aiPlan = {
  'advice': 'Zayıf konuların Osmanlı kuruluş ve anayasa. İlk üç gün bunlara ağırlık ver, cumartesi hafif tut.',
  'days': [
    {'title': 'Osmanlı kuruluş dönemi', 'tasks': ['Konu özetini oku', 'Hap bilgileri tekrar et', '30 soru çöz'], 'minutes': 90},
    {'title': 'Anayasa ve temel haklar', 'tasks': ['Konu özetini oku', '25 soru çöz', 'Yanlış defterini tekrar et'], 'minutes': 85},
    {'title': 'Coğrafya: iklim', 'tasks': ['Haritalı hap bilgiler', '40 soru çöz'], 'minutes': 80},
    {'title': 'Matematik: problemler', 'tasks': ['Yaş ve işçi problemleri', '20 dakikalık süreli mini test'], 'minutes': 75},
    {'title': 'Türkçe: paragraf', 'tasks': ['30 paragraf sorusu', 'Süre tutarak çöz'], 'minutes': 70},
    {'title': 'Hafif gün', 'tasks': ['Hap koleksiyonunu gözden geçir', 'Kelime oyunu'], 'minutes': 35},
    {'title': 'Haftalık deneme', 'tasks': ['Tam deneme çöz', 'Yanlışları açıkla ile incele'], 'minutes': 150},
  ],
};

const _demoNote = '''
Anayasa Kavramı
Anayasa, devletin temel yapısını, organlarını ve bu organlar arasındaki ilişkileri düzenleyen en üst hukuk normudur. Bir ülkede kanunlar anayasaya aykırı olamaz. Anayasaya uygunluk denetimini Türkiye'de Anayasa Mahkemesi yapar.

Türk Anayasa Tarihi
İlk anayasamız 1876 Kanun-i Esasi'dir ve Birinci Meşrutiyet ile ilan edilmiştir. 1921 Teşkilat-ı Esasiye, olağanüstü dönemde hazırlanan kısa bir anayasadır ve egemenliğin kayıtsız şartsız millete ait olduğunu belirtir. 1924 Anayasası Cumhuriyet döneminin ilk anayasasıdır. 1961 Anayasası ile Anayasa Mahkemesi kurulmuştur. Bugün yürürlükte olan anayasa 1982 Anayasası'dır.

Temel Hak ve Özgürlükler
Temel haklar kişinin doğuştan sahip olduğu, devredilemez haklardır. Bu haklar ancak kanunla ve anayasada belirtilen sebeplerle sınırlanabilir. Sınırlama hakkın özüne dokunamaz; buna öz güvencesi denir. Olağanüstü hallerde bile yaşam hakkı, din ve vicdan özgürlüğü gibi çekirdek haklara dokunulamaz.

Yasama
Yasama yetkisi Türk milleti adına Türkiye Büyük Millet Meclisine aittir ve bu yetki devredilemez. Meclis 600 milletvekilinden oluşur. Milletvekili seçilme yaşı 18'dir. Seçimler beş yılda bir yapılır.
''';
