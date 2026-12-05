import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/progress.dart';
import 'package:netice_sinav/core/security.dart';
import 'package:netice_sinav/ui/scope.dart';
import 'package:netice_sinav/ui/security_screen.dart';
import 'package:netice_sinav/ui/theme.dart';

import 'demo.dart';

Widget _app(Progress p, Widget home, {bool dark = false}) => ProgressScope(
      progress: p,
      child: MaterialApp(theme: buildTheme(dark ? SinavColors.night : SinavColors.day), home: home),
    );

void main() {
  setUp(() {
    final binding = TestWidgetsFlutterBinding.ensureInitialized();
    binding.platformDispatcher.views.first.physicalSize = const Size(1200, 2600);
    binding.platformDispatcher.views.first.devicePixelRatio = 1;
  });

  testWidgets('güvenlik merkezi açılır, bölümler ve gizlilik notu görünür', (tester) async {
    final p = demoProgress()..setActiveExam('guv_polis_akademisi');
    await tester.pumpWidget(_app(p, const SecurityScreen()));
    await tester.pumpAndSettle();
    expect(find.text('Güvenlik ve Askerî'), findsOneWidget);
    expect(find.text('Fiziki yeterlilik'), findsOneWidget);
    expect(find.text('Mülakat provası'), findsOneWidget);
    expect(find.text('Nöbet modu'), findsOneWidget);
    expect(find.text('Terfi ve sınav takvimi'), findsOneWidget);
    expect(find.text('Hesap gerekmez, verileriniz cihazınızda kalır.'), findsOneWidget);
    expect(find.textContaining('POMEM'), findsNothing);

    // Karanlık temada da açılır.
    await tester.pumpWidget(_app(p, const SecurityScreen(), dark: true));
    await tester.pumpAndSettle();
    expect(find.text('Kurum paketi'), findsOneWidget);
  });

  testWidgets('kronometre başlar, durur ve süre kaydedilir', (tester) async {
    final p = demoProgress();
    await tester.pumpWidget(_app(p, const FitnessScreen()));
    await tester.pumpAndSettle();
    expect(find.text('00:00,00'), findsOneWidget);
    expect(find.text('Güncel kılavuzdaki parkur şartını girin'), findsOneWidget);

    await tester.tap(find.text('Başlat'));
    await tester.pump();
    expect(find.text('Durdur'), findsOneWidget);
    // Gerçek saatle ölçülür: zamanı ilerletmek için kısa bir bekleme.
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 1100)));
    await tester.pump(const Duration(milliseconds: 200));
    await tester.tap(find.text('Durdur'));
    await tester.pump();
    expect(find.text('Başlat'), findsOneWidget);
    expect(find.text('00:00,00'), findsNothing);

    await tester.tap(find.text('Süreyi kaydet'));
    await tester.pump();
    expect(p.security.logs, hasLength(1));
    expect(p.security.logs.single.kind, 'parkur');
    await tester.pumpAndSettle();
  });

  testWidgets('mülakat provası: soru görünür, puan kaydedilir', (tester) async {
    final p = demoProgress();
    await tester.pumpWidget(_app(p, const InterviewScreen(seed: 1)));
    await tester.pumpAndSettle();
    final q = tester.widget<Text>(find.byKey(const ValueKey('mulakat-soru'))).data!;
    expect(interviewQuestions.any((x) => x.text == q), isTrue);
    expect(find.text('STAR yöntemi'), findsOneWidget);

    await tester.tap(find.text('Provaya başla'));
    await tester.pump(const Duration(seconds: 1));
    expect(find.textContaining('Düşünme süresi'), findsOneWidget);
    await tester.tap(find.text('Cevaplamaya geç'));
    await tester.pump(const Duration(seconds: 2));
    await tester.tap(find.text('Cevabı bitir'));
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('puan-4')));
    await tester.pumpAndSettle();
    expect(p.security.ratings.single.score, 4);
  });

  test('mülakat soru bankası: en az 40 özgün soru, benzersiz kimlik', () {
    expect(interviewQuestions.length, greaterThanOrEqualTo(40));
    expect(interviewQuestions.map((q) => q.id).toSet().length, interviewQuestions.length);
    for (final g in interviewGroups) {
      expect(interviewQuestions.where((q) => q.group == g), isNotEmpty);
    }
  });

  test('nöbet planı: 24/48 düzeninde her 3 günün 2\'si izinli', () {
    final s = SecurityData()
      ..shift = '24/48'
      ..shiftStart = DateTime(2026, 1, 5, 8).toIso8601String();
    final plan = ShiftPlanner.plan(s, DateTime(2026, 1, 5), days: 9);
    expect(plan, hasLength(9));
    expect(plan.where((x) => x.offDuty).length, 3); // nöbet ertesi günler dinlenme payıyla kısmi
    expect(plan[0].offDuty, isFalse); // nöbet günü
    expect(plan[2].offDuty, isTrue); // ikinci izin günü
    expect(plan[3].offDuty, isFalse);

    final o = SecurityData()
      ..shift = 'ozel'
      ..customOff.addAll([6, 7]);
    final w = ShiftPlanner.plan(o, DateTime(2026, 1, 5), days: 7); // pazartesi
    expect(w.where((x) => x.offDuty).length, 2);
  });

  test('güvenlik verisi JSON gidiş-dönüş', () {
    final p = Progress(persist: false);
    p.updateSecurity((s) {
      s.targets['parkur'] = 80;
      s.logs.add(FitnessLog(date: DateTime(2026, 3, 1), kind: 'parkur', ms: 81234, laps: const [40000, 41234]));
      s.ratings.add(InterviewRating(date: DateTime(2026, 3, 2), questionId: 'k1', score: 5, seconds: 90));
      s.shift = '12/24';
      s.dates.add(PersonalDate(id: '1', title: 'Kıdem terfisi', kind: 'terfi', date: DateTime(2026, 6, 1)));
    });
    final q = Progress(persist: false)..fromJson(p.toJson());
    expect(q.security.toJson().toString(), p.security.toJson().toString());
    expect(q.security.logs.single.laps, [40000, 41234]);
  });
}
