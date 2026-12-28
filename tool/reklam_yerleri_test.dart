// Reklam Merkezi önizlemesi (web-sitesi/yonetim/yer/): her reklam yerinin, reklam gösterirken gerçek ekranı.
//   flutter test tool/reklam_yerleri_test.dart [--dart-define=PHONE=true]
// Çıktı: build/screenshots/yer/netice_<tel|pc>_<sayfa>_<bicim>.png + netice_<tel|pc>.json (reklamın ekrandaki yeri, 0–1).
// WebP'ye çevirme: python3 tool/site/reklam_yerleri.py
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/bank/bank_store.dart';
import 'package:netice/core/ads.dart';
import 'package:netice/core/store.dart';
import 'package:netice/l10n/l10n.dart';
import 'package:netice/main.dart';
import 'package:netice/ui/ad_slot.dart';
import 'package:netice/ui/bank/booklet_wizard_screen.dart';
import 'package:netice/ui/bank/extract_screen.dart';
import 'package:netice/ui/bank/library_screen.dart';
import 'package:netice/ui/bank/ai_questions_screen.dart';
import 'package:netice/ui/bank/outcome_lists_screen.dart';
import 'package:netice/ui/bank/passage_screen.dart';
import 'package:netice/ui/bank/question_editor_screen.dart';
import 'package:netice/ui/batch_forms_screen.dart';
import 'package:netice/ui/compare_screen.dart';
import 'package:netice/ui/deneme_screen.dart';
import 'package:netice/ui/doc_badges_screen.dart';
import 'package:netice/ui/exam_screen.dart';
import 'package:netice/ui/exam_settings_screen.dart';
import 'package:netice/ui/font_library_screen.dart';
import 'package:netice/ui/grade_export_screen.dart';
import 'package:netice/ui/grade_scale_screen.dart';
import 'package:netice/ui/help_screen.dart';
import 'package:netice/ui/home_screen.dart';
import 'package:netice/ui/invite_screen.dart';
import 'package:netice/ui/lan_sync_screen.dart';
import 'package:netice/ui/mastery_screen.dart';
import 'package:netice/ui/music_find_screen.dart';
import 'package:netice/ui/music_screen.dart';
import 'package:netice/ui/new_exam_screen.dart';
import 'package:netice/ui/offline_results_screen.dart';
import 'package:netice/ui/open_scores_screen.dart';
import 'package:netice/ui/parent_send_screen.dart';
import 'package:netice/ui/phone_link_screen.dart';
import 'package:netice/ui/results_inbox_screen.dart';
import 'package:netice/ui/results_publish_screen.dart';
import 'package:netice/ui/rubric_screen.dart';
import 'package:netice/ui/sample_reports_screen.dart';
import 'package:netice/ui/school_screen.dart';
import 'package:netice/ui/sections_screen.dart';
import 'package:netice/ui/student_bundle_screen.dart';
import 'package:netice/ui/student_detail_screen.dart';
import 'package:netice/ui/teaching_screen.dart';
import 'package:netice/ui/template_screen.dart';
import 'package:netice/ui/term_screen.dart';
import 'package:netice/ui/video_guide_screen.dart';
import 'package:netice/ui/why_screen.dart';

import 'bank_preview_test.dart' show seedBank;
import 'screenshots_test.dart' show loadFonts;

/// screenshots_test.dart'taki shot gibi, ama durmayan canlandırması olan sayfalarda beklemez.
Future<void> _shot(WidgetTester tester, Widget app, Size size, String name, Future<void> Function() then) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  tester.view.padding = size.width < 600 ? const FakeViewPadding(top: 24, bottom: 24) : FakeViewPadding.zero;
  tester.view.viewPadding = tester.view.padding;
  await tester.pumpWidget(const SizedBox());
  await tester.pumpWidget(RepaintBoundary(key: const ValueKey('shot'), child: app));
  await _bekle(tester);
  await then();
  await tester.runAsync(() async {
    for (final e in find.byType(Image).evaluate()) {
      await precacheImage((e.widget as Image).image, e, onError: (_, _) {});
    }
  });
  await _bekle(tester);
  await tester.runAsync(() async {
    final image = await tester.renderObject<RenderRepaintBoundary>(find.byKey(const ValueKey('shot'))).toImage(pixelRatio: size.width < 600 ? 1.6 : 1);
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    File('build/screenshots/$name.png').writeAsBytesSync(data!.buffer.asUint8List());
  });
}

Future<void> _bekle(WidgetTester tester) async {
  for (var i = 0; i < 12; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

const _phone = bool.fromEnvironment('PHONE');

void main() {
  testWidgets('reklam yerleri', timeout: const Timeout(Duration(minutes: 30)), (tester) async {
    const size = _phone ? Size(412, 892) : Size(1440, 900);
    const on = _phone ? 'netice_tel' : 'netice_pc';
    debugDisableShadows = false;
    AdSlot.debugNoVideo = true;
    AdSlot.debugCountry = 'TR';
    AdSlot.debugDesktop = !_phone;
    await tester.runAsync(() => loadFonts('tr'));
    L10n.use('tr');
    final out = Directory('build/screenshots/yer')..createSync(recursive: true);
    final store = AppStore();
    final dir = Directory.systemTemp.createTempSync('yer');
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('plugins.flutter.io/path_provider'), (_) async => dir.path);
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('net.nfet.printing'), (_) async => null);
    await tester.runAsync(() => store.load(dir: dir));
    store.onboardingDone = true;
    store.ratePrompted = true;
    store.hidePromo(const Duration(days: 3650));
    AppStore.showDemoNotice = false;
    final b = BankStore.instance;
    await tester.runAsync(() async {
      await b.load(dir: dir);
      await seedBank(b);
    });
    store.setThemeMode('light');
    final exam = store.exams.first;
    final open = store.exams.where((e) => e.hasOpen).firstOrNull ?? exam;

    Widget sayfa(AdPlacement p) => switch (p.page) {
      AdPage.home => const HomeScreen(previewTab: 0),
      AdPage.classes => const HomeScreen(previewTab: 1),
      AdPage.profile => const HomeScreen(previewTab: 3),
      AdPage.settings => const HomeScreen(previewTab: 4),
      AdPage.help => p.banner ? const HomeScreen(previewTab: 2) : const HelpScreen(),
      AdPage.term => const TermScreen(),
      AdPage.compare => const CompareScreen(),
      AdPage.exam => ExamScreen(examId: exam.id),
      AdPage.student => StudentDetailScreen(studentId: store.students.first.id),
      AdPage.library => const LibraryScreen(),
      AdPage.booklet => BookletWizardScreen(booklet: b.bookletById('k1')),
      AdPage.extract => const ExtractQuestionsScreen(),
      AdPage.outcomes => const OutcomeListsScreen(),
      AdPage.passage => const PassageEditorScreen(),
      AdPage.questionEdit => QuestionEditorScreen(question: b.questionById('bq1')),
      AdPage.batchForms => const BatchFormsScreen(),
      AdPage.newExam => const NewExamScreen(),
      AdPage.gradeScale => const GradeScaleScreen(),
      AdPage.docBadges => const DocBadgesScreen(),
      AdPage.templates => const TemplateEditorScreen(),
      AdPage.fonts => const FontLibraryScreen(selected: 'PlusJakartaSans'),
      AdPage.school => const SchoolScreen(),
      AdPage.lanSync => LanSyncScreen(examId: exam.id),
      AdPage.phoneLink => const PhoneLinkScreen(),
      AdPage.music => const MusicScreen(),
      AdPage.musicFind => const MusicFindScreen(),
      AdPage.invite => const InviteScreen(),
      AdPage.samples => const SampleReportsScreen(),
      AdPage.videoGuide => const VideoGuideScreen(),
      AdPage.why => const WhyNeticeScreen(),
      AdPage.inbox => const ResultsInboxScreen(),
      AdPage.mastery => MasteryScreen(className: exam.className),
      AdPage.deneme => DenemeScreen(examId: exam.id),
      AdPage.examSettings => ExamSettingsScreen(examId: exam.id),
      AdPage.sections => SectionsScreen(examId: exam.id),
      AdPage.openScores => OpenScoresScreen(examId: open.id),
      AdPage.teaching => TeachingScreen(examId: exam.id),
      AdPage.bundle => StudentBundleScreen(examId: exam.id),
      AdPage.parentSend => ParentSendScreen(examId: exam.id),
      AdPage.publish => ResultsPublishScreen(examId: exam.id),
      AdPage.offline => OfflineResultsScreen(examId: exam.id),
      AdPage.gradeExport => ClassroomExportScreen(examId: exam.id),
      AdPage.aiQuestions => const AiQuestionsScreen(noteId: 'n3'),
      AdPage.rubric => const RubricEditor(title: '5. soru', initial: []),
    };

    // Yer tutucu reklam: sayfada gerçek boyu kadar yer kaplar.
    final dosya = {for (final f in [AdFormat.card, AdFormat.banner]) f: File('${Directory.systemTemp.createTempSync('yer').path}/${f.name}.png')};
    await tester.runAsync(() async {
      for (final MapEntry(key: b, value: f) in dosya.entries) {
        final w = 1200.0, h = b == AdFormat.card ? 675.0 : 240.0, kayit = ui.PictureRecorder();
        Canvas(kayit).drawRect(Rect.fromLTWH(0, 0, w, h), Paint()..color = const Color(0xFFDDE5E1));
        final resim = await kayit.endRecording().toImage(w.round(), h.round());
        f.writeAsBytesSync((await resim.toByteData(format: ui.ImageByteFormat.png))!.buffer.asUint8List());
        final c = Completer<void>();
        FileImage(f).resolve(ImageConfiguration.empty).addListener(ImageStreamListener((_, _) => c.complete()));
        await c.future;
      }
    });
    final yerler = <String, List<double>>{};
    final sorun = <String>[];
    const only = String.fromEnvironment('ONLY');
    for (final p in AdPlacement.all) {
      final key = '${p.page.key}/${p.format.name}';
      if (only.isNotEmpty && !only.split(',').contains(key)) continue;
      AdService.instance.debugSet(
        [Ad(id: 'x', name: 'x', type: AdType.image, media: dosya[p.format]!.path, format: p.format, pages: [p.page])],
        {dosya[p.format]!.path: dosya[p.format]!},
      );
      final slot = find.byWidgetPredicate((w) => w is AdSlot && w.page == p.page && w.format == p.format);
      final ad = find.descendant(of: slot, matching: find.byType(AdView));
      final old = FlutterError.onError;
      FlutterError.onError = (d) => sorun.add('$key: ${d.exceptionAsString().split('\n').first}');
      Rect? r;
      try {
        await _shot(tester, NeticeApp(store: store, splash: false), size, 'yer/${on}_${key.replaceAll('/', '_')}', () async {
          tester.state<NavigatorState>(find.byType(Navigator).first).push(MaterialPageRoute(builder: (_) => sayfa(p)));
          await _bekle(tester);
          // Alan aşağıdaysa sayfa oraya kaydırılır.
          for (var i = 0; i < 40 && ad.evaluate().isEmpty; i++) {
            final s = find.byType(Scrollable).evaluate().map((e) => (e as StatefulElement).state as ScrollableState).where((s) => s.position.axis == Axis.vertical && s.position.pixels < s.position.maxScrollExtent);
            if (s.isEmpty) break;
            final st = s.reduce((a, b) => a.position.maxScrollExtent > b.position.maxScrollExtent ? a : b);
            st.position.jumpTo((st.position.pixels + 300).clamp(0, st.position.maxScrollExtent));
            await tester.pump(const Duration(milliseconds: 100));
          }
          if (ad.evaluate().isNotEmpty && !p.banner) {
            await Scrollable.ensureVisible(ad.evaluate().last, alignment: 0.45);
            await _bekle(tester);
          }
        });
        if (ad.evaluate().isNotEmpty) r = tester.getRect(ad.last);
      } catch (e) {
        sorun.add('$key: ${'$e'.split('\n').first}');
      } finally {
        FlutterError.onError = old;
      }
      if (r == null) {
        sorun.add('$key: REKLAM BULUNAMADI');
      } else {
        yerler[key] = [r.left / size.width, r.top / size.height, r.width / size.width, r.height / size.height];
      }
    }
    File('${out.path}/$on.json').writeAsStringSync(jsonEncode(yerler));
    AppStore.showDemoNotice = true;
    debugDisableShadows = true;
    // ignore: avoid_print
    print('YER ${yerler.length}/${AdPlacement.all.length} SORUN ${sorun.length}\n${sorun.join('\n')}');
  });
}
