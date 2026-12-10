import 'package:flutter_test/flutter_test.dart';
import 'package:netice_sinav/core/badges.dart';
import 'package:netice_sinav/core/content.dart';
import 'package:netice_sinav/core/duel.dart';
import 'package:netice_sinav/core/progress.dart';
import 'package:netice_sinav/main.dart';

import 'demo.dart';

void main() {
  group('içerik', () {
    test('her sorunun 5 şıkkı ve geçerli cevabı var, kimlikler benzersiz', () {
      final ids = <String>{};
      for (final s in Content.subjects) {
        for (final t in s.topics) {
          expect(t.summary, isNotEmpty);
          expect(t.questions, isNotEmpty, reason: t.id);
          for (final q in t.questions) {
            expect(q.options.length, 5, reason: q.id);
            expect(q.answer, inInclusiveRange(0, 4));
            expect(q.options.toSet().length, 5, reason: '${q.id} şıkları tekrar ediyor');
            expect(ids.add(q.id), isTrue, reason: q.id);
          }
          for (final h in t.haps) {
            expect(ids.add(h.id), isTrue, reason: h.id);
          }
        }
      }
      for (final e in Content.exams) {
        for (final s in e.subjectIds) {
          // Yazımı süren dersler (kolluk, askeri...) içerik gelene kadar atlanır.
          expect(Content.subjects.any((x) => x.id == s) || Content.pendingSubjectIds.contains(s), isTrue, reason: '${e.id}: $s');
        }
        expect(() => Content.subjectsOf(e.id), returnsNormally);
      }
    });

    test('sınav kataloğu: kimlikler benzersiz, gruplar tanımlı', () {
      final ids = Content.exams.map((e) => e.id).toList();
      expect(ids.toSet().length, ids.length);
      for (final e in Content.exams) {
        final known = switch (e.region) {
          'tr' => Content.groups,
          'intl' => Content.intlGroups,
          _ => [Content.regionNames[e.region]],
        };
        expect(known, contains(e.group), reason: e.id);
      }
      final sec = Content.exams.where((e) => e.group == 'Güvenlik').toList();
      expect(sec.length, greaterThanOrEqualTo(15));
      for (final e in sec) {
        expect(e.prep, isTrue);
        expect(e.hasContent, isTrue);
        expect(Content.subjectsOf(e.id), isNotEmpty, reason: e.id);
      }
      // İçeriği henüz gelmemiş ders kimliği çökmez, atlanır.
      for (final e in sec) {
        for (final s in Content.subjectsOf(e.id)) {
          expect(e.subjectIds, contains(s.id));
        }
      }
    });

    test('rozet kimlikleri benzersiz ve 40\'tan fazla', () {
      expect(Badges.all.map((b) => b.id).toSet().length, Badges.all.length);
      expect(Badges.all.length, greaterThan(40));
    });
  });

  group('net', () {
    test('KPSS 4 yanlış 1 doğruyu götürür, YDS götürmez, LGS 3', () {
      expect(netOf('kpss_lisans', 10, 4), 9);
      expect(netOf('yds', 10, 4), 10);
      expect(netOf('lgs', 9, 3), 8);
    });
  });

  group('düello kodu', () {
    test('kod çözülünce aynı düello ve aynı sorular', () {
      final d = Duel.create('yds').withResult(7, 245);
      final back = Duel.parse(d.code)!;
      expect(back.examId, 'yds');
      expect(back.seed, d.seed);
      expect(back.correct, 7);
      expect(back.seconds, 245);
      expect(back.questions().map((q) => q.id), d.questions().map((q) => q.id));
      expect(Duel.parse(d.link)!.seed, d.seed);
      expect(Duel.parse(d.code.toLowerCase().replaceAll('-', ' '))!.seed, d.seed);
    });

    test('bozuk kod reddedilir', () {
      final code = Duel.create('kpss_lisans').code;
      final broken = code.substring(0, 2) + (code[2] == 'A' ? 'B' : 'A') + code.substring(3);
      expect(Duel.parse(broken), isNull);
      expect(Duel.parse('XYZ'), isNull);
    });

    test('eski (v1) kod önceki gibi çözülür ve ilk 32 sınav için aynı üretilir', () {
      // Eski algoritmayla (5 bit sınav) üretilmiş, daha önce paylaşılmış bir kod.
      final old = Duel.parse('55SL-2J9P-2A')!;
      expect(old.examId, Content.exams[3].id);
      expect(old.seed, 123456);
      expect(old.correct, 7);
      expect(old.seconds, 245);
      expect(Duel.parse('https://www.neticeoptik.com/duello?k=55SL-2J9P-2A')!.seed, 123456);
      // İlk 32 sınavda yeni sürüm de bit bit aynı v1 kodunu üretir.
      expect(Duel(examId: Content.exams[3].id, seed: 123456, correct: 7, seconds: 245).code, '55SL-2J9P-2A');
    });

    test('yeni (v2) kod katalogdaki son sınav için gidip gelir', () {
      expect(Content.exams.length, greaterThan(32));
      final last = Content.exams.lastWhere((e) => e.hasContent);
      expect(Content.exams.indexOf(last), greaterThan(32));
      final d = Duel(examId: last.id, seed: 0xABCDE, correct: 9, seconds: 2047);
      final code = d.code;
      expect(code, matches(RegExp(r'^[0-9A-Z]{5}-[0-9A-Z]{5}-[0-9A-Z]{2}$')));
      final back = Duel.parse(code)!;
      expect(back.examId, last.id);
      expect(back.seed, 0xABCDE);
      expect(back.correct, 9);
      expect(back.seconds, 2047);
      expect(Duel.parse(d.link)!.examId, last.id);
      expect(back.questions().map((q) => q.id), d.questions().map((q) => q.id));
      // Her içerikli sınav kendi kimliğine geri döner (32. sınavdan sonrası dahil).
      for (final e in Content.exams.where((e) => e.hasContent)) {
        expect(Duel.parse(Duel.create(e.id).withResult(-1, 0).code)?.examId, e.id, reason: e.id);
      }
      // v2 alanı 4096 sınava kadar yer açar; 255. sıradaki sınav da kodlanabilir.
      expect(d.encodeV2(255), isNot(d.encodeV2(64)));
      // Bozuk v2 kodu reddedilir.
      final broken = code.substring(0, 2) + (code[2] == 'A' ? 'B' : 'A') + code.substring(3);
      expect(Duel.parse(broken), isNull);
    });
  });

  group('ilerleme', () {
    test('yanlış defteri: iki doğru sonra çıkar', () {
      final p = Progress(persist: false);
      final q = Content.questionsOf('kpss_lisans').first;
      p.answer(q, false);
      expect(p.wrongBook.containsKey(q.id), isTrue);
      p.answer(q, true);
      expect(p.wrongBook.containsKey(q.id), isTrue);
      p.answer(q, true);
      expect(p.wrongBook.containsKey(q.id), isFalse);
    });

    test('seri: dün çalıştıysa artar, kaçırılan gün dondurmayla korunur', () {
      final p = Progress(persist: false);
      final now = DateTime.now();
      p.streak = 5;
      p.lastActiveDay = dayKey(now.subtract(const Duration(days: 1)));
      p.addFocus(25);
      expect(p.streak, 6);

      final q = Progress(persist: false)
        ..streak = 5
        ..lastActiveDay = dayKey(now.subtract(const Duration(days: 2)));
      q.addFocus(25);
      expect(q.streak, 6);
      expect(q.freezesUsed.length, 1);

      final r = Progress(persist: false)
        ..streak = 5
        ..lastActiveDay = dayKey(now.subtract(const Duration(days: 6)));
      r.addFocus(25);
      expect(r.streak, 1);
    });

    test('JSON gidiş-dönüş', () {
      final p = demoProgress();
      final q = Progress(persist: false)..fromJson(p.toJson());
      expect(q.toJson().toString(), p.toJson().toString());
      expect(q.badges, isNotEmpty);
    });

    test('rozet: ilk deneme ve konu', () {
      final p = demoProgress();
      expect(p.badges.containsKey('ilk_deneme'), isTrue);
      expect(p.badges.containsKey('konu_1'), isTrue);
      expect(p.badges.containsKey('seri_7'), isTrue);
    });
  });

  testWidgets('uygulama açılır: ilk kurulum ve ana sayfa', (tester) async {
    await tester.pumpWidget(SinavApp(progress: demoProgress(fresh: true)));
    await tester.pumpAndSettle();
    expect(find.text('Başlayalım'), findsOneWidget);

    await tester.pumpWidget(SinavApp(progress: demoProgress()));
    await tester.pumpAndSettle();
    expect(find.text('Devam et'), findsOneWidget);
  });
}
