// ignore_for_file: invalid_use_of_visible_for_testing_member
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice_sinav/core/content.dart';
import 'package:netice_sinav/core/pro.dart';
import 'package:netice_sinav/core/pro_sinir.dart';
import 'package:netice_sinav/ui/quiz_screen.dart';

import '../tool/ekranlar_test.dart' show app;
import 'demo.dart';

void main() {
  final s = ProSinir.instance;
  final pro = SinavPro.instance;
  final gun = DateTime(2027, 1, 6, 10); // çarşamba

  tearDown(() {
    pro.debugSet();
    s.debugSet();
  });

  test('uzaktan açılmadan ve satış kapalıyken sınır yok', () {
    pro.debugSet(sales: true);
    s.debugSet(now: gun, kullanilan: {Kota.soru: 500});
    expect(s.izinVar(Kota.soru), isTrue);
    pro.debugSet(sales: false);
    s.debugSet(acik: true, now: gun, kullanilan: {Kota.soru: 500});
    expect(s.izinVar(Kota.soru), isTrue);
  });

  test('gün, hafta ve ay sonunda yenilenir; Pro ve denemede sınırsız', () {
    pro.debugSet(sales: true);
    s.debugSet(acik: true, now: gun);
    s.kullan(Kota.soru, 49);
    expect(s.kalan(Kota.soru), 1);
    s.kullan(Kota.soru);
    s.kullan(Kota.deneme);
    s.kullan(Kota.tutanak, 3);
    for (final k in Kota.values) {
      expect(s.izinVar(k), isFalse, reason: k.name);
    }
    pro.debugSet(sales: true, plan: ProPlan.yearly);
    expect(s.izinVar(Kota.soru), isTrue);
    pro.debugSet(sales: true, trialStart: DateTime.now());
    expect(s.izinVar(Kota.soru), isTrue);
    pro.debugSet(sales: true);
    s.debugSet(acik: true, basladi: gun, now: DateTime(2027, 1, 11), kullanilan: const {});
    expect(s.izinVar(Kota.deneme), isTrue);
  });

  test('hafta pazartesi başlar', () {
    pro.debugSet(sales: true);
    // Pazar kullanılan hak pazartesi yenilenir, cumartesi kullanılan pazar geçerlidir.
    s.debugSet(acik: true, now: DateTime(2027, 1, 9), kullanilan: {Kota.deneme: 1});
    expect(s.izinVar(Kota.deneme), isFalse);
    s.debugSaat(DateTime(2027, 1, 10, 23));
    expect(s.izinVar(Kota.deneme), isFalse);
    s.debugSaat(DateTime(2027, 1, 11));
    expect(s.izinVar(Kota.deneme), isTrue);
  });

  test('eski kullanıcıya 30 gün geçiş, sayılar uzaktan değişir', () {
    pro.debugSet(sales: true);
    s.debugSet(acik: true, eski: true, basladi: gun, now: gun.add(const Duration(days: 29)));
    expect(s.etkin, isFalse);
    expect(s.gecisKarti, isTrue);
    s.debugSaat(gun.add(const Duration(days: 31)));
    expect(s.etkin, isTrue);
    s.uzaktan({'android': true, 'soru': 80, 'deneme': 0}, 'android');
    expect(s.sinir(Kota.soru), 80);
    expect(s.sinir(Kota.deneme), 1);
    s.uzaktan({'windows': true}, 'android');
    expect(s.etkin, isFalse);
  });

  testWidgets('hak dolunca konu testinde kilit açılır, tekrar testinde açılmaz', (tester) async {
    tester.view.physicalSize = const Size(800, 1800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    pro.debugSet(sales: true);
    final qs = Content.questionsOf('kpss_lisans').take(3).toList();
    for (final say in [true, false]) {
      s.debugSet(acik: true, kullanilan: {Kota.soru: 49});
      await tester.pumpWidget(const SizedBox());
      await tester.pumpWidget(app(demoProgress(), false, QuizScreen(title: 't', examId: 'kpss_lisans', questions: qs, mode: QuizMode.practice, haktanSay: say)));
      await tester.pump();
      for (final q in qs.take(2)) {
        await tester.tap(find.text(q.options[0]).first);
        await tester.pump(const Duration(milliseconds: 500));
        if (q == qs.first) {
          await tester.tap(find.text('Sonraki'));
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 600));
        }
      }
      expect(find.byKey(const ValueKey('pro-kilit-soru')), say ? findsOneWidget : findsNothing);
    }
    await tester.pumpWidget(const SizedBox());
  });
}
