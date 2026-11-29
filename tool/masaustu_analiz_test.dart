// Masaüstü: okuma neticesi ve analiz sayfalarının geniş pencere görüntüleri.
//   flutter test tool/masaustu_analiz_test.dart [--dart-define=THEMES=light,dark]
// Çıktılar build/screenshots/analiz/<tema>_<sayfa>[_kaydırma].png
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/core/store.dart';
import 'package:netice/l10n/l10n.dart';
import 'package:netice/main.dart';
import 'package:netice/ui/compare_screen.dart';
import 'package:netice/ui/exam_screen.dart';
import 'package:netice/ui/general_stats_screen.dart';
import 'package:netice/ui/open_scores_screen.dart';
import 'package:netice/ui/parent_send_screen.dart';
import 'package:netice/ui/sections_screen.dart';
import 'package:netice/ui/student_detail_screen.dart';
import 'package:netice/ui/teaching_screen.dart';

import 'screenshots_test.dart' show loadFonts, shot;

void main() {
  testWidgets('masaüstü analiz sayfaları', timeout: const Timeout(Duration(minutes: 10)), (tester) async {
    const themes = String.fromEnvironment('THEMES', defaultValue: 'light');
    const only = String.fromEnvironment('ONLY');
    debugDisableShadows = false;
    await tester.runAsync(loadFonts);
    L10n.use('tr');
    Directory('build/screenshots/analiz').createSync(recursive: true);
    final store = AppStore();
    final dir = Directory.systemTemp.createTempSync('analiz');
    await tester.runAsync(() => store.load(dir: dir));
    store.onboardingDone = true;
    store.ratePrompted = true;
    store.hidePromo(const Duration(days: 3650));
    AppStore.showDemoNotice = false;
    final exam = store.exams.first;
    final student = store.students.first;
    final open = store.exams.where((e) => e.hasOpen).firstOrNull ?? exam;
    // ad -> (sayfa, açılacak sekme)
    final pages = <String, (Widget Function(), int)>{
      'sonuclar': (() => ExamScreen(examId: exam.id), 0),
      'analiz': (() => ExamScreen(examId: exam.id), 1),
      'kontrol': (() => ExamScreen(examId: exam.id), 2),
      'ogretim': (() => TeachingScreen(examId: exam.id), 0),
      'genel_analiz': (() => const GeneralStatsScreen(), 0),
      'sube_karsilastirma': (() => const CompareScreen(), 0),
      'ogrenci': (() => StudentDetailScreen(studentId: student.id), 0),
      'klasik_puan': (() => OpenScoresScreen(examId: open.id), 0),
      'bolumler': (() => SectionsScreen(examId: exam.id), 0),
      'veli': (() => ParentSendScreen(examId: exam.id), 0),
    };

    final problems = <String>[];
    for (final theme in themes.split(',')) {
      store.setThemeMode(theme);
      for (final MapEntry(key: key, value: page) in pages.entries) {
        final (builder, tab) = page;
        if (only.isNotEmpty && !only.split(',').contains(key)) continue;
        for (final scroll in [0.0, 800.0, 1600.0]) {
          final name = 'analiz/${theme}_$key${scroll == 0 ? '' : '_${scroll.toInt()}'}';
          final old = FlutterError.onError;
          FlutterError.onError = (d) => problems.add('$name: ${d.exceptionAsString().split('\n').first}');
          var canScroll = true;
          try {
            await shot(tester, NeticeApp(store: store, splash: false), const Size(1440, 900), name, then: () async {
              tester.state<NavigatorState>(find.byType(Navigator).first).push(MaterialPageRoute(builder: (_) => builder()));
              await tester.pumpAndSettle();
              if (tab > 0) {
                final tabs = find.byType(Tab);
                await tester.tap(tabs.at(tab));
                await tester.pumpAndSettle();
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
