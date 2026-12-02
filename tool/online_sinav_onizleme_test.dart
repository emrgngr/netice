// Ekrandan sınav (kâğıtsız) öğretmen ekranları önizlemesi:
//   flutter test tool/online_sinav_onizleme_test.dart
// Görüntüler build/screenshots/online_sinav/ altına yazılır.
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/core/ads.dart';
import 'package:netice/core/online_exam.dart';
import 'package:netice/core/store.dart';
import 'package:netice/l10n/l10n.dart';
import 'package:netice/main.dart';
import 'package:netice/ui/ad_slot.dart';
import 'package:netice/ui/exam_screen.dart';
import 'package:netice/ui/online_exam_screen.dart';

import 'screenshots_test.dart' show loadFonts, shot;

void main() {
  testWidgets('ekrandan sınav önizleme', timeout: const Timeout(Duration(minutes: 10)), (tester) async {
    debugDisableShadows = false;
    AdSlot.debugNoVideo = true;
    await tester.runAsync(loadFonts);
    L10n.use(const String.fromEnvironment('LANG_SHOT', defaultValue: 'tr'));
    Directory('build/screenshots/online_sinav').createSync(recursive: true);
    final store = AppStore();
    await tester.runAsync(() => store.load(dir: Directory.systemTemp.createTempSync('online')));
    store.onboardingDone = true;
    store.ratePrompted = true;
    store.hidePromo(const Duration(days: 3650));
    AppStore.showDemoNotice = false;
    AdService.instance.debugSet(const [], const {}, settings: const AdSettings(promoCard: false));
    final exam = store.exams.first;
    final students = store.studentsOf(exam.className);
    const phone = Size(390, 844), desk = Size(1440, 900);

    // Canlı panodaki örnek sınıf: kimi girdi, kimi uyarı aldı, kimi teslim etti.
    var now = DateTime(2026, 12, 2, 10, 0);
    OnlineExamSession live({bool started = true, bool ended = false}) {
      final s = OnlineExamSession(
        exam: exam,
        students: students,
        items: [for (var i = 0; i < exam.questions.length; i++) OnlineItem(master: i, choiceCount: exam.choiceCount)],
        settings: const OnlineExamSettings(minutes: 40, idCheck: OnlineIdCheck.approval),
        roomCode: '482913',
        random: math.Random(3),
        clock: () => now,
      );
      final rnd = math.Random(5);
      for (var i = 0; i < students.length; i++) {
        if (i % 7 == 6) continue; // girmeyenler
        s.join(code: '482913', number: students[i].number, device: 'd$i');
        if (i % 9 != 4) s.approve(s.seats[OnlineExamSession.normalizeNumber(students[i].number)]!);
      }
      if (started) {
        s.start();
        now = now.add(const Duration(minutes: 23, seconds: 41));
        for (final seat in s.seats.values.where((x) => x.joined)) {
          final k = seat.token!;
          final done = seat.student.number.hashCode % 4 == 0;
          final n = done ? exam.questions.length : rnd.nextInt(exam.questions.length + 1);
          for (var q = 0; q < n; q++) {
            s.answer(k, q, [rnd.nextInt(exam.choiceCount)]);
          }
          seat.lastSeen = now;
          if (rnd.nextInt(5) == 0) s.event(k, 'hidden');
          if (rnd.nextInt(12) == 0) {
            s.event(k, 'hidden');
            s.event(k, 'copy');
            s.event(k, 'fullscreen');
          }
          if (done && !seat.locked) s.submit(k);
        }
        final off = s.seats.values.where((x) => x.joined && !x.submitted).skip(2).firstOrNull;
        off?.lastSeen = now.subtract(const Duration(minutes: 1));
      }
      if (ended) s.endAll();
      return s;
    }

    Future<void> push(Widget page) async {
      tester.state<NavigatorState>(find.byType(Navigator).first).push(MaterialPageRoute(builder: (_) => page));
      await tester.pumpAndSettle();
    }

    for (final dark in [false, true]) {
      store.setThemeMode(dark ? 'dark' : 'light');
      final n = dark ? '_gece' : '';
      final app = NeticeApp(store: store, splash: false);
      debugDefaultTargetPlatformOverride = null;
      await shot(tester, app, phone, 'online_sinav/1_telefon_ayarlar$n', then: () => push(OnlineExamScreen(examId: exam.id)));
      await shot(tester, app, phone, 'online_sinav/2_telefon_canli_pano$n',
          then: () => push(OnlineExamScreen(examId: exam.id, debugSession: live(), debugUrl: 'http://192.168.1.24:47830')));

      debugDefaultTargetPlatformOverride = TargetPlatform.windows;
      await shot(tester, app, desk, 'online_sinav/3_masaustu_ayarlar$n', then: () => push(OnlineExamScreen(examId: exam.id)));
      await shot(tester, app, desk, 'online_sinav/4_masaustu_bekleme$n',
          then: () => push(OnlineExamScreen(examId: exam.id, debugSession: live(started: false), debugUrl: 'http://192.168.1.24:47830')));
      now = DateTime(2026, 12, 2, 10, 0);
      await shot(tester, app, desk, 'online_sinav/5_masaustu_canli_pano$n',
          then: () => push(OnlineExamScreen(examId: exam.id, debugSession: live(), debugUrl: 'http://192.168.1.24:47830')));
      now = DateTime(2026, 12, 2, 10, 0);
      await shot(tester, app, desk, 'online_sinav/6_akilli_tahta$n',
          then: () => push(OnlineExamScreen(examId: exam.id, debugSession: live(started: false), debugUrl: 'http://192.168.1.24:47830', debugBoard: true)));
      now = DateTime(2026, 12, 2, 10, 0);
      await shot(tester, app, desk, 'online_sinav/7_masaustu_ogrenci_tutanagi$n', then: () async {
        final s = live();
        await push(OnlineExamScreen(examId: exam.id, debugSession: s, debugUrl: 'http://192.168.1.24:47830'));
        final seat = s.seats.values.where((x) => x.warnings > 1).firstOrNull ?? s.seats.values.firstWhere((x) => x.joined);
        await tester.tap(find.text('${seat.student.firstName} ${seat.student.lastName}').first);
        await tester.pumpAndSettle();
      });
      // Sınav ekranında "Ekran" rozetli kâğıtlar.
      now = DateTime(2026, 12, 2, 10, 0);
      final s = live(ended: true);
      for (final seat in s.seats.values.where((x) => x.submitted).take(12)) {
        store.addScreenSheet(s.toSheet(seat));
      }
      await shot(tester, app, desk, 'online_sinav/8_masaustu_sinav_ekran_rozeti$n', then: () => push(ExamScreen(examId: exam.id)));
      debugDefaultTargetPlatformOverride = null;
    }
  });
}
