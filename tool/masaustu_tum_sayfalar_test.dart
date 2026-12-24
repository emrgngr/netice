// Masaüstü: TÜM iç sayfaların geniş pencere görüntüleri (ince uzun kutu denetimi).
//   flutter test tool/masaustu_tum_sayfalar_test.dart [--dart-define=THEMES=light,dark] [--dart-define=ONLY=a,b]
//   Telefon boyutunda: --dart-define=PHONE=true (çıktılar build/screenshots/tel/)
// Çıktılar build/screenshots/tum/<tema>_<sayfa>[_kaydırma].png
import 'dart:io';

import 'kesik.dart';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/bank/bank_store.dart';
import 'package:netice/core/store.dart';
import 'package:netice/l10n/l10n.dart';
import 'package:netice/main.dart';
import 'package:netice/ui/race_screen.dart';
import 'package:netice/ui/bank/topic_to_exam_screen.dart';
import 'package:netice/ui/unread_scans.dart';
import 'package:netice/ui/results_inbox_screen.dart';
import 'package:netice/ui/music_screen.dart';
import 'package:netice/ui/video_library_screen.dart';
import 'package:netice/ui/deneme_screen.dart';
import 'package:netice/ui/bank/ai_note_screen.dart';
import 'package:netice/ui/students_screen.dart';
import 'package:netice/ui/online_exam_screen.dart';
import 'package:netice/ui/official_exam_screen.dart';
import 'package:netice/ui/results_publish_screen.dart';
import 'package:netice/ui/bulk_results_xlsx_screen.dart';
import 'package:netice/ui/class_results_xlsx_screen.dart';
import 'package:netice/ui/bank/note_flow.dart';
import 'package:netice/ui/phone_link_screen.dart';
import 'package:netice/ui/font_library_screen.dart';
import 'package:netice/ui/ad_admin_screen.dart';
import 'package:netice/ui/ad_stats_screen.dart';
import 'package:netice/ui/admin_panel_screen.dart';
import 'package:netice/ui/bank/booklet_wizard_screen.dart';
import 'package:netice/ui/bank/library_screen.dart';
import 'package:netice/ui/bank/note_screens.dart';
import 'package:netice/ui/bank/outcome_lists_screen.dart';
import 'package:netice/ui/bank/passage_screen.dart';
import 'package:netice/ui/bank/question_editor_screen.dart';
import 'package:netice/ui/bank/extract_screen.dart';
import 'package:netice/ui/compare_screen.dart';
import 'package:netice/ui/download_links.dart';
import 'package:netice/ui/exam_screen.dart';
import 'package:netice/ui/exam_settings_screen.dart';
import 'package:netice/ui/general_stats_screen.dart';
import 'package:netice/ui/grade_export_screen.dart';
import 'package:netice/ui/grade_scale_screen.dart';
import 'package:netice/ui/help_screen.dart';
import 'package:netice/ui/home_screen.dart';
import 'package:netice/ui/invite_screen.dart';
import 'package:netice/ui/lan_sync_screen.dart';
import 'package:netice/ui/license_screen.dart';
import 'package:netice/ui/mastery_screen.dart';
import 'package:netice/ui/new_exam_screen.dart';
import 'package:netice/ui/onboarding_screen.dart';
import 'package:netice/ui/open_scores_screen.dart';
import 'package:netice/ui/parent_send_screen.dart';
import 'package:netice/ui/pro_screen.dart';
import 'package:netice/ui/profile_screen.dart';
import 'package:netice/ui/sample_reports_screen.dart';
import 'package:netice/ui/scan_screen.dart';
import 'package:netice/ui/school_offer_screen.dart';
import 'package:netice/ui/school_screen.dart';
import 'package:netice/ui/search_ui.dart';
import 'package:netice/ui/sections_screen.dart';
import 'package:netice/ui/settings_screen.dart';
import 'package:netice/ui/student_detail_screen.dart';
import 'package:netice/ui/teaching_screen.dart';
import 'package:netice/ui/template_screen.dart';
import 'package:netice/ui/term_screen.dart';
import 'package:netice/ui/video_guide_screen.dart';
import 'package:netice/ui/why_screen.dart';

import 'bank_preview_test.dart' show seedBank;

import 'screenshots_test.dart' show loadFonts, shot;

void main() {
  testWidgets('masaüstü tüm sayfalar', timeout: const Timeout(Duration(minutes: 40)), (tester) async {
    const themes = String.fromEnvironment('THEMES', defaultValue: 'light');
    const only = String.fromEnvironment('ONLY');
    const phone = bool.fromEnvironment('PHONE');
    // Bilgisayar: Türkçe build/screenshots/tum/, diğer diller tum_<dil>/ (site Ekranlar galerisi).
    const out = phone
        ? 'tel_${String.fromEnvironment('LANG_SHOT', defaultValue: 'tr')}'
        : String.fromEnvironment('LANG_SHOT', defaultValue: 'tr') == 'tr'
            ? 'tum'
            : 'tum_${String.fromEnvironment('LANG_SHOT')}';
    const size = phone ? Size(412, 892) : Size(1440, 900);
    debugDisableShadows = false;
    const lang = String.fromEnvironment('LANG_SHOT', defaultValue: 'tr');
    await tester.runAsync(() => loadFonts(lang));
    L10n.use(lang);
    Directory('build/screenshots/$out').createSync(recursive: true);
    final store = AppStore();
    final dir = Directory.systemTemp.createTempSync('tum');
    await tester.runAsync(() => store.load(dir: dir));
    store.onboardingDone = true;
    store.ratePrompted = true;
    store.hidePromo(const Duration(days: 3650));
    AppStore.showDemoNotice = false;
    final exam = store.exams.first;
    final student = store.students.first;
    final open = store.exams.where((e) => e.hasOpen).firstOrNull ?? exam;
    final b = BankStore.instance;
    await tester.runAsync(() async {
      await b.load(dir: dir);
      await seedBank(b);
    });
    // ad -> (sayfa, açılacak sekme)
    final pages = <String, (Widget Function(), int)>{
      if (!phone) 'pano': (() => const HomeScreen(), 0),
      if (phone) ...{
        'ana_sayfa': (() => const HomeScreen(previewTab: 0), 0),
        'siniflar': (() => const HomeScreen(previewTab: 1), 0),
        'kutuphane': (() => const HomeScreen(previewTab: 2), 0),
        'profil_sekme': (() => const HomeScreen(previewTab: 3), 0),
        'ayarlar_sekme': (() => const HomeScreen(previewTab: 4), 0),
      },
      'sonuclar': (() {
        store.studentGrid = true;
        return ExamScreen(examId: exam.id);
      }, 0),
      'analiz': (() => ExamScreen(examId: exam.id), 1),
      'analiz_belgeler': (() => ExamScreen(examId: exam.id), 1),
      'kontrol': (() => ExamScreen(examId: exam.id), 2),
      'sinav_ayarlari': (() => ExamSettingsScreen(examId: exam.id), 0),
      'yeni_sinav': (() => const NewExamScreen(), 0),
      'okut': (() => ScanScreen(examId: exam.id), 0),
      'ogretim_1': (() => TeachingScreen(examId: exam.id), 0),
      'ogretim_2': (() => TeachingScreen(examId: exam.id, initialTab: 1), 0),
      'ogretim_3': (() => TeachingScreen(examId: exam.id, initialTab: 2), 0),
      'genel_analiz': (() => const GeneralStatsScreen(), 0),
      'sube_karsilastirma': (() => const CompareScreen(), 0),
      'ogrenci': (() => StudentDetailScreen(studentId: student.id), 0),
      'klasik_puan': (() => OpenScoresScreen(examId: open.id), 0),
      'bolumler': (() => SectionsScreen(examId: exam.id), 0),
      'veli': (() => ParentSendScreen(examId: exam.id), 0),
      'classroom': (() => ClassroomExportScreen(examId: exam.id), 0),
      'wifi': (() => LanSyncScreen(examId: exam.id), 0),
      'kazanim': (() => MasteryScreen(className: exam.className), 0),
      'donem': (() => const TermScreen(), 0),
      'not_sistemi': (() => const GradeScaleScreen(), 0),
      'formlar': (() => const TemplatesScreen(), 0),
      'form_editoru': (() => const TemplateEditorScreen(), 0),
      'kurum': (() => const SchoolScreen(), 0),
      'okul_teklif': (() => const SchoolOfferScreen(), 0),
      'lisans': (() => const LicenseScreen(), 0),
      'davet': (() => const InviteScreen(), 0),
      'pro': (() => const ProScreen(), 0),
      'profil': (() => const ProfileScreen(), 0),
      'ayarlar': (() => const SettingsScreen(), 0),
      'yardim_1': (() => const HelpScreen(), 0),
      'yardim_2': (() => const HelpScreen(initialTab: 1), 0),
      'videolar': (() => const VideoGuideScreen(), 0),
      'ornek_raporlar': (() => const SampleReportsScreen(), 0),
      'indir': (() => const DownloadScreen(), 0),
      'neden': (() => const WhyNeticeScreen(), 0),
      'tanitim': (() => const OnboardingScreen(), 0),
      'arama': (() => const SearchScreen(), 0),
      'yonetici': (() => const AdminPanelScreen(), 0),
      'reklam': (() => const AdAdminScreen(), 0),
      'reklam_istatistik': (() => const AdStatsScreen(), 0),
      'kutuphane_1': (() {
        store.bankCompact = false;
        return const LibraryScreen();
      }, 0),
      'kutuphane_1_kisa': (() {
        store.bankCompact = true;
        return const LibraryScreen();
      }, 0),
      'kutuphane_2': (() => const LibraryScreen(initialTab: 1), 0),
      'kutuphane_3': (() => const LibraryScreen(initialTab: 2), 0),
      'kutuphane_4': (() => const LibraryScreen(initialTab: 3), 0),
      'soru_duzenle': (() => QuestionEditorScreen(question: b.questionById('bq1')), 0),
      'parca': (() => const PassageEditorScreen(), 0),
      'not': (() => const NoteViewScreen(noteId: 'n3'), 0),
      'kitapcik': (() => BookletWizardScreen(booklet: b.bookletById('k1')), 0),
      'kazanim_listeleri': (() => const OutcomeListsScreen(), 0),
      'soru_ayikla': (() => const ExtractQuestionsScreen(), 0),
      'yarisma': (() => const RaceScreen(title: '1. dönem 1. quiz'), 0),
      'konudan_sinava': (() => const TopicToExamScreen(), 0),
      'okunamayan': (() => const UnreadScansScreen(), 0),
      'sonuc_kutusu': (() => const ResultsInboxScreen(), 0),
      'muzik': (() => const MusicScreen(), 0),
      'video_kutuphane': (() => const VideoLibraryScreen(), 0),
      'deneme': (() => DenemeScreen(examId: exam.id), 0),
      'yz_not': (() => const AiNoteScreen(), 0),
      'ogrenciler': (() => const StudentsScreen(), 0),
      'ekrandan_sinav': (() => OnlineExamScreen(examId: exam.id), 0),
      'resmi_sinav': (() => const OfficialExamScreen(), 0),
      'sonuc_yayinla': (() => ResultsPublishScreen(examId: exam.id), 0),
      'toplu_excel': (() => const BulkResultsXlsxScreen(), 0),
      'sinif_excel': (() => ClassResultsXlsxScreen(examId: exam.id), 0),
      'not_sorulari': (() => const NoteQuestionsScreen(noteId: 'n3'), 0),
      'telefon_bagla': (() => const PhoneLinkScreen(), 0),
      'yazi_tipleri': (() => const FontLibraryScreen(selected: 'PlusJakartaSans'), 0),
      // Öğrenci listesi "Dikey" görünümde (seçim sonraki sayfalara da uyar; en sonda).
      'sonuclar_dikey': (() {
        store.studentGrid = false;
        return ExamScreen(examId: exam.id);
      }, 0),
    };


    final problems = <String>[];
    for (final theme in themes.split(',')) {
      store.setThemeMode(theme);
      for (final MapEntry(key: key, value: page) in pages.entries) {
        final (builder, tab) = page;
        if (only.isNotEmpty && !only.split(',').contains(key)) continue;
        for (final scroll in const bool.fromEnvironment('NOSCROLL') ? [0.0] : phone ? [0.0, 700.0, 1400.0, 2100.0] : [0.0, 800.0]) {
          final name = '$out/${theme}_$key${scroll == 0 ? '' : '_${scroll.toInt()}'}';
          final old = FlutterError.onError;
          FlutterError.onError = (d) {
            problems.add('$name: ${d.exceptionAsString().split('\n').first}');
            // ignore: avoid_print
            if (const bool.fromEnvironment('DETAIL')) print('AYRINTI $name\n$d\n${d.stack}');
          };
          var canScroll = true;
          try {
            await shot(tester, NeticeApp(store: store, splash: false), size, name, then: () async {
              tester.state<NavigatorState>(find.byType(Navigator).first).push(MaterialPageRoute(builder: (_) => builder()));
              await tester.pumpAndSettle();
              if (tab > 0) {
                final tabs = find.byType(Tab);
                await tester.tap(tabs.at(tab));
                await tester.pumpAndSettle();
                if (key == 'analiz_belgeler') {
                  await tester.tap(find.byIcon(Icons.apps_rounded).last);
                  await tester.pumpAndSettle();
                }
              }
              if (scroll > 0) {
                ScrollableState? best;
                for (final e in find.byType(Scrollable).evaluate()) {
                  final st = (e as StatefulElement).state as ScrollableState;
                  if (st.position.axis != Axis.vertical) continue;
                  if (best == null || st.position.maxScrollExtent > best.position.maxScrollExtent) best = st;
                }
                if (best == null || best.position.maxScrollExtent < 300) {
                  canScroll = false;
                  return;
                }
                best.position.jumpTo(scroll.clamp(0, best.position.maxScrollExtent));
              }
            });
            if (const bool.fromEnvironment('KESIK')) kesikTopla(name, problems);
          } catch (e) {
            problems.add('$name: ${'$e'.split('\n').first}');
          } finally {
            FlutterError.onError = old;
          }
          if (!canScroll) {
            File('build/screenshots/$name.png').deleteSync();
            break;
          }
        }
      }
    }
    AppStore.showDemoNotice = true;
    debugDisableShadows = true;
    // ignore: avoid_print
    print('SORUNLAR ${problems.length}\n${problems.join('\n')}');
  });
}
