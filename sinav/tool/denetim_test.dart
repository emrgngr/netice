// Netice Sınav sayfa sayfa denetim: her ekranı telefon + bilgisayar, gündüz + gece
// açar; taşma/çökme hatalarını toplar, ekran görüntüsü alır ve ana ekranlardaki
// her dokunulabilir öğeye tek tek basıp açılan sayfayı da denetler.
// flutter test tool/denetim_test.dart  → build/denetim/*.png + build/denetim/rapor.txt
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/ads/ad_admin_screen.dart';
import 'package:netice_sinav/ads/promo_editor_screen.dart';
import 'package:netice_sinav/core/ai.dart';
import 'package:netice_sinav/core/community.dart';
import 'package:netice_sinav/core/content.dart';
import 'package:netice_sinav/core/progress.dart';
import 'package:netice_sinav/l10n/l10n.dart';
import 'package:netice_sinav/ui/ai_screens.dart';

import 'kesik.dart';
import 'package:netice_sinav/ui/solve_screen.dart';
import 'package:netice_sinav/ui/app_menu.dart';
import 'package:netice_sinav/ui/calendar_screen.dart';
import 'package:netice_sinav/ui/collection_screen.dart';
import 'package:netice_sinav/ui/community_screens.dart';
import 'package:netice_sinav/ui/daily_pack_screen.dart';
import 'package:netice_sinav/ui/duel_screen.dart';
import 'package:netice_sinav/ui/exam_day_screen.dart';
import 'package:netice_sinav/ui/exam_picker.dart';
import 'package:netice_sinav/ui/focus_screen.dart';
import 'package:netice_sinav/ui/guide_screens.dart';
import 'package:netice_sinav/ui/hap_screen.dart';
import 'package:netice_sinav/ui/library_screen.dart';
import 'package:netice_sinav/ui/mevzuat_screen.dart';
import 'package:netice_sinav/ui/onboarding_screen.dart';
import 'package:netice_sinav/ui/pro_screen.dart';
import 'package:netice_sinav/ui/quiz_screen.dart';
import 'package:netice_sinav/ui/report.dart';
import 'package:netice_sinav/ui/score_screen.dart';
import 'package:netice_sinav/ui/security_screen.dart';
import 'package:netice_sinav/ui/share_card.dart';
import 'package:netice_sinav/ui/shell.dart';
import 'package:netice_sinav/ui/tools_screen.dart';
import 'package:netice_sinav/ui/topic_screen.dart';
import 'package:netice_sinav/ui/word_games_screen.dart';

import '../test/demo.dart';
import 'ekranlar_test.dart' show app, loadFonts;

final _rapor = <String>[];
final _hatalar = <String>[];
String _yer = '';

void _not(String s) {
  _rapor.add(s);
  // ignore: avoid_print
  print(s);
}

Future<void> _gor(WidgetTester tester, String name) async {
  await tester.runAsync(() async {
    final b = tester.renderObject<RenderRepaintBoundary>(find.byKey(const ValueKey('shot')));
    final img = await b.toImage(pixelRatio: 1);
    final data = await img.toByteData(format: ui.ImageByteFormat.png);
    final f = File('$_kok/$name.png');
    f.parent.createSync(recursive: true);
    f.writeAsBytesSync(data!.buffer.asUint8List());
  });
}

/// Bekleyen hatayı (taşma, çökme) alıp rapora yazar.
void _al(WidgetTester tester) {
  if (const bool.fromEnvironment('KESIK')) {
    final k = <String>[];
    kesikTopla(_yer, k);
    for (final s in k) {
      if (_hatalar.contains(s)) continue;
      _hatalar.add(s);
      File('$_kok/hatalar.txt')
        ..createSync(recursive: true)
        ..writeAsStringSync('$s\n', mode: FileMode.append);
    }
  }
  final x = tester.takeException();
  if (x == null) return;
  final m = '$x'.split('\n').first;
  if (m.contains('MissingPluginException')) return;
  final s = '[$_yer] $m';
  if (_hatalar.contains(s)) return;
  _hatalar.add(s);
  File('$_kok/hatalar.txt')
    ..createSync(recursive: true)
    ..writeAsStringSync('$s\n', mode: FileMode.append);
}

Future<void> _ac(WidgetTester tester, Widget w, Size size) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  tester.view.padding = size.width < 600 ? const FakeViewPadding(top: 24, bottom: 20) : FakeViewPadding.zero;
  tester.view.viewPadding = tester.view.padding;
  await tester.pumpWidget(const SizedBox());
  _al(tester);
  await tester.pumpWidget(RepaintBoundary(key: const ValueKey('shot'), child: w));
  await tester.pump(const Duration(milliseconds: 600));
  _al(tester);
  await tester.pump(const Duration(milliseconds: 600));
  _al(tester);
}

/// Başka dilde denetim: --dart-define=DIL=de → build/denetim/de/ (yalnız sayfa açma bölümü; HIZLI=true gezintiyi atlar).
const _dil = String.fromEnvironment('DIL', defaultValue: 'tr');
const _hizli = bool.fromEnvironment('HIZLI');
String get _kok => _dil == 'tr' ? 'build/denetim' : 'build/denetim/$_dil';

void main() {
  if (_dil != 'tr') {
    Map<String, String> load(String c) => (jsonDecode(File('assets/l10n/$c.json').readAsStringSync()) as Map).cast<String, String>();
    L10n.debugSet(_dil, {...load('en'), ...load(_dil)});
  }
  testWidgets('denetim', timeout: Timeout.none, (tester) async {
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('plugins.flutter.io/path_provider'), (c) async => Directory.systemTemp.createTempSync('den').path);
    await tester.runAsync(loadFonts);
    Community.client = MockClient((r) async => http.Response(jsonEncode({'ok': true, 'players': [], 'comments': [], 'groups': [], 'people': []}), 200,
        headers: {'content-type': 'application/json; charset=utf-8'}));
    SinavAi.client = MockClient((r) async => http.Response('{}', 500));
    const tel = Size(390, 844);
    const kucuk = Size(320, 640);
    const pc = Size(1366, 820);
    final topic = Content.topic('osmanli_kurulus')!;

    final ekranlar = <String, Widget Function(Progress)>{
      'ilk_acilis': (_) => const OnboardingScreen(),
      'ana': (_) => const Shell(),
      'calis': (_) => const Shell(initialTab: 1),
      'deneme': (_) => const Shell(initialTab: 2),
      'defter': (_) => const Shell(initialTab: 3),
      'profil': (_) => const Shell(initialTab: 4),
      'konu': (_) => TopicScreen(topic: topic),
      'hap': (_) => HapScreen(title: topic.title, haps: topic.haps),
      'soru': (_) => QuizScreen(title: topic.title, examId: 'kpss_lisans', questions: topic.questions, mode: QuizMode.practice),
      'sinav_modu': (_) => QuizScreen(title: topic.title, examId: 'kpss_lisans', questions: topic.questions, mode: QuizMode.exam),
      'sonuc': (p) => ResultScreen(result: p.results.last, questions: Content.questionsOf('kpss_lisans').take(18).toList(), answers: List.generate(18, (i) => i % 4)),
      'araclar': (_) => const ToolsScreen(),
      'okuma_ses': (_) => const ReadingSettingsScreen(),
      'puan': (_) => const ScoreScreen(),
      'cevap_kontrol': (_) => const ScoreScreen(tab: 1),
      'takvim': (_) => const CalendarScreen(),
      'koleksiyon': (_) => const CollectionScreen(),
      'konu_haritasi': (_) => const ConquerScreen(),
      'kelime': (_) => const WordGamesScreen(),
      'paylas_sonuc': (p) => ShareCardScreen(kind: ShareKind.result, result: p.results.last),
      'paylas_hafta': (_) => const ShareCardScreen(kind: ShareKind.weekly),
      'gunluk_paket': (_) => const DailyPackScreen(),
      'duello': (_) => const DuelScreen(),
      'sinav_gunu': (_) => const ExamDayScreen(),
      'odak': (_) => const FocusScreen(),
      'kutuphane': (_) => const LibraryScreen(),
      'raporlarim': (_) => const MyReportsScreen(),
      'pro': (_) => const ProScreen(),
      'mevzuat': (_) => const MevzuatScreen(),
      'cozum_yolu': (_) => SolveScreen(q: topic.questions.first, chosen: 1),
      'cozum_yolu_gizli': (_) => SolveScreen(q: topic.questions.first, knownChoice: false, hideAnswer: true),
      'cozum_defteri': (_) => const SolutionBookScreen(),
      'fotograf': (_) => const PhotoSolveScreen(),
      'haftalik_plan': (_) => const WeeklyPlanScreen(),
      'topluluk': (_) => const CommunityScreen(),
      'lig': (_) => const LeagueScreen(),
      'turkiye_deneme': (_) => const NationalMockScreen(),
      'gruplar': (_) => const GroupsScreen(),
      'kurumlar': (_) => const InstitutionsScreen(),
      'hikayeler': (_) => const StoriesScreen(),
      'tercih': (_) => const PreferenceGuideScreen(),
      'kisa_anlatim': (_) => const ShortLessonsScreen(),
      'soru_yontemi': (_) => const QuestionMethodScreen(),
      'resmi_kitapcik': (_) => const OfficialPapersScreen(),
      'guvenlik': (_) => const SecurityScreen(),
      'kondisyon': (_) => const FitnessScreen(),
      'mulakat': (_) => const InterviewScreen(seed: 3),
      'nobet': (_) => const ShiftScreen(),
      'terfi_takvim': (_) => const PersonalDatesScreen(),
      'reklam_yonetimi': (_) => const AdAdminScreen(),
      'reklam_alanlar': (_) => const AdAdminScreen(initialTab: 1),
      'reklam_istatistik': (_) => const AdAdminScreen(initialTab: 2),
      'reklam_basvurular': (_) => const AdAdminScreen(initialTab: 3),
      'reklam_ayarlar': (_) => const AdAdminScreen(initialTab: 4),
      'reklam_yeni': (_) => const AdEditScreen(),
      'reklam_oneri_kartlari': (_) => const PromoEditorScreen(),
    };

    for (final night in [false, true]) {
      final m = night ? 'gece' : 'gunduz';
      for (final (size, d) in [(tel, 'tel'), (kucuk, 'kucuk'), (pc, 'pc')]) {
        for (final e in ekranlar.entries) {
          final p = e.key == 'ilk_acilis' ? demoProgress(fresh: true) : demoProgress();
          _yer = '${d}_${e.key}_$m';
          try {
            await _ac(tester, app(p, night, e.value(p)), size);
            if (d != 'kucuk') await _gor(tester, _yer);
            _al(tester);
          } catch (x) {
            _hatalar.add('[$_yer] ÇÖKTÜ: ${'$x'.split('\n').first}');
          }
        }
        // Sınav seçimi sayfası (alt pencere).
        final p = demoProgress();
        _yer = '${d}_sinav_secimi_$m';
        await _ac(tester, app(p, night, const Shell()), size);
        ExamPicker.open(tester.element(find.byType(Shell)));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 800));
        _al(tester);
        if (d != 'kucuk') await _gor(tester, _yer);
      }
    }

    if (_hizli) {
      File('$_kok/rapor.txt')
        ..createSync(recursive: true)
        ..writeAsStringSync(['HATALAR (${_hatalar.length}):', ..._hatalar].join('\n'));
      return;
    }
    // Gezinti: ana sekmelerdeki her dokunulabilir öğeye bas, açılan sayfayı denetle, geri dön.
    for (final (tab, ad) in [(0, 'ana'), (1, 'calis'), (2, 'deneme'), (3, 'defter'), (4, 'profil')]) {
      for (final night in [false, true]) {
        final m = night ? 'gece' : 'gunduz';
        var i = 0;
        while (i < 80) {
          final p = demoProgress();
          await _ac(tester, app(p, night, Shell(initialTab: tab)), tel);
          final hedef = find.byWidgetPredicate((w) => w is InkWell && w.onTap != null, skipOffstage: false);
          final n = hedef.evaluate().length;
          if (i >= n) break;
          _yer = 'gez_${ad}_${i}_$m';
          File('$_kok/son_yer.txt').writeAsStringSync(_yer);
          try {
            await tester.ensureVisible(hedef.at(i));
            await tester.pump(const Duration(milliseconds: 300));
            final hp = tester.getCenter(hedef.at(i));
            await tester.tapAt(hp);
            await tester.pump(const Duration(milliseconds: 700));
            _al(tester);
            await tester.pump(const Duration(milliseconds: 700));
            _al(tester);
            if (!night) await _gor(tester, _yer);
            final nav = tester.state<NavigatorState>(find.byType(Navigator).first);
            await nav.maybePop();
            await tester.pump(const Duration(milliseconds: 500));
            _al(tester);
          } catch (x) {
            _hatalar.add('[$_yer] ÇÖKTÜ: ${'$x'.split('\n').first}');
          }
          i++;
        }
        _not('$ad/$m: $i öğe denendi');
      }
    }

    // Sınav seçimi: tek sınav kalınca kaldırma reddedilir, ikinci sınav eklenince kaldırılabilir.
    {
      final p = demoProgress();
      p.finishOnboarding(selected: ['yds'], active: 'yds');
      final r1 = p.toggleExam('yds');
      p.toggleExam('kpss_lisans');
      final r2 = p.toggleExam('yds');
      _not('tek sınav: kaldırma=$r1 (false olmalı); ikinci eklendikten sonra kaldırma=$r2, seçili=${p.exams}, ana=${p.activeExam}');
    }

    // Menüden ve araç sayfalarından açılan her sayfa.
    Future<void> gez(String ad, Widget Function() kok, {Future<void> Function()? hazirla, Finder? icinde}) async {
      for (final night in [false, true]) {
        final m = night ? 'gece' : 'gunduz';
        var i = 0;
        while (i < 90) {
          final p = demoProgress();
          await _ac(tester, app(p, night, kok()), tel);
          if (hazirla != null) {
            await hazirla();
            await tester.pump(const Duration(milliseconds: 700));
          }
          final hedef = find.descendant(of: icinde ?? find.byType(MaterialApp), matching: find.byWidgetPredicate((w) => w is InkWell && w.onTap != null, skipOffstage: false), skipOffstage: false);
          final n = hedef.evaluate().length;
          if (i >= n) break;
          _yer = 'gez_${ad}_${i}_$m';
          File('$_kok/son_yer.txt').writeAsStringSync(_yer);
          try {
            await tester.ensureVisible(hedef.at(i));
            await tester.pump(const Duration(milliseconds: 300));
            await tester.tapAt(tester.getCenter(hedef.at(i)));
            await tester.pump(const Duration(milliseconds: 700));
            _al(tester);
            await tester.pump(const Duration(milliseconds: 700));
            _al(tester);
            if (!night) await _gor(tester, _yer);
          } catch (x) {
            _hatalar.add('[$_yer] ÇÖKTÜ: ${'$x'.split('\n').first}');
          }
          i++;
        }
        _not('$ad/$m: $i öğe denendi');
      }
    }

    await gez('menu', () => const Shell(), hazirla: () async {
      AppMenuDrawer.open(tester.element(find.byType(Shell)));
    }, icinde: find.byType(AppMenuDrawer, skipOffstage: false));
    await gez('araclar', () => const ToolsScreen());
    await gez('guvenlik', () => const SecurityScreen());
    await gez('topluluk', () => const CommunityScreen());
    for (final night in [false, true]) {
      for (final (size, d) in [(tel, 'tel'), (pc, 'pc')]) {
        _yer = '${d}_arama_${night ? 'gece' : 'gunduz'}';
        await _ac(tester, app(demoProgress(), night, const SearchScreen(query: 'osmanlı')), size);
        await _gor(tester, _yer);
        _yer = '${d}_menu_${night ? 'gece' : 'gunduz'}';
        await _ac(tester, app(demoProgress(), night, const Shell()), size);
        AppMenuDrawer.open(tester.element(find.byType(Shell)));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 800));
        _al(tester);
        await _gor(tester, _yer);
      }
    }

    Community.client = null;
    SinavAi.client = null;
    _al(tester);
    final f = File('$_kok/rapor.txt')..createSync(recursive: true);
    f.writeAsStringSync([..._rapor, '', 'HATALAR (${_hatalar.length}):', ..._hatalar].join('\n'));
    // ignore: avoid_print
    print('HATALAR: ${_hatalar.length}');
  });
}
