// Ana sayfa önizlemesi: 9 sınıfın 6 dersinin sınavları okunmuş hâlde.
//   flutter test tool/ana_sayfa_9x6_test.dart [--dart-define=THEMES=light,dark]
// Çıktılar build/screenshots/ana_sayfa_9x6/. Taşma vb. hatalar "SORUNLAR" satırında.
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/core/models.dart';
import 'package:netice/core/store.dart';
import 'package:netice/l10n/l10n.dart';
import 'package:netice/main.dart';

import 'screenshots_test.dart' show loadFonts, shot;

const _first = [
  'Deniz', 'Elif', 'Mert', 'Zeynep', 'Can', 'Selin', 'Ali', 'Ece', 'Burak', 'Defne', 'Emre', 'İpek', 'Kerem', 'Lara',
  'Ozan', 'Pelin', 'Arda', 'Duru', 'Efe', 'Nehir', 'Umut', 'Yağmur', 'Baran', 'Asya', 'Aras', 'Beren', 'Cem', 'Damla',
  'Eren', 'Feyza', 'Göktuğ', 'Hira', 'Kaan', 'Melis', 'Onur', 'Rana', 'Sarp', 'Tuana', 'Yiğit', 'Zehra',
];
const _last = [
  'Arslan', 'Kaya', 'Yıldız', 'Aydın', 'Demir', 'Koç', 'Şahin', 'Çelik', 'Öztürk', 'Kılıç', 'Aslan', 'Doğan', 'Kurt',
  'Özdemir', 'Erdem', 'Güneş', 'Polat', 'Tekin', 'Yalçın', 'Ateş', 'Bulut', 'Kara', 'Uçar', 'Bozkurt', 'Yılmaz', 'Şen',
];

void main() {
  testWidgets('ana sayfa 9 sınıf 6 ders', timeout: const Timeout(Duration(minutes: 30)), (tester) async {
    const themes = String.fromEnvironment('THEMES', defaultValue: 'light,dark');
    debugDisableShadows = false;
    await tester.runAsync(() => loadFonts('tr'));
    L10n.use('tr');
    const out = 'ana_sayfa_9x6';
    Directory('build/screenshots/$out').createSync(recursive: true);
    final store = AppStore();
    await tester.runAsync(() => store.load(dir: Directory.systemTemp.createTempSync('ana9x6')));
    store.onboardingDone = true;
    store.ratePrompted = true;
    store.hidePromo(const Duration(days: 3650));
    AppStore.showDemoNotice = false;

    // Örnek veriyi temizle; 9 sınıf × 6 ders kur.
    store.sheets.clear();
    store.exams.clear();
    store.students.clear();
    final rnd = math.Random(42);
    const classes = ['9-A', '9-B', '9-C', '10-A', '10-B', '10-C', '11-A', '11-B', '12-A'];
    const subjects = [
      ('mat', 'Matematik', 30),
      ('tur', 'Türk Dili ve Edebiyatı', 25),
      ('fiz', 'Fizik', 20),
      ('kim', 'Kimya', 20),
      ('tar', 'Tarih', 20),
      ('ing', 'İngilizce', 25),
    ];
    final classAbility = <String, double>{};
    var no = 100;
    for (final (ci, c) in classes.indexed) {
      classAbility[c] = 0.45 + rnd.nextDouble() * 0.35;
      final n = 24 + rnd.nextInt(9);
      for (var i = 0; i < n; i++) {
        store.students.add(Student(
          id: 's_${ci}_$i',
          firstName: _first[(i * 7 + ci * 3) % _first.length],
          lastName: _last[(i * 5 + ci * 11) % _last.length],
          number: '${no++}',
          className: c,
        ));
      }
    }
    const letters = 'ABCDE';
    final now = DateTime.now();
    for (final (si, (code, name, qn)) in subjects.indexed) {
      final key = String.fromCharCodes(List.generate(qn, (_) => letters.codeUnitAt(rnd.nextInt(5))));
      for (final (ci, c) in classes.indexed) {
        final base = Exam.fromKeyString(
          id: 'ex_${code}_$ci',
          name: name,
          className: c,
          key: key,
          date: now.subtract(Duration(days: si * 3 + ci % 3, hours: ci)),
        );
        final e = base.copyWith(commonId: 'ortak_$code');
        store.exams.add(e);
        final roster = store.students.where((s) => s.className == c).toList();
        // Çoğu sınıf tamamen okunmuş; birkaçında okuma sürüyor, en yeni derste bir sınıf hiç okunmamış.
        var upto = roster.length;
        if (si == 0 && ci == 8) upto = 0;
        if ((si + ci) % 7 == 3) upto = (roster.length * 0.6).round();
        if (si == 1 && ci == 4) upto = roster.length - 3;
        for (var i = 0; i < upto; i++) {
          final ability = (classAbility[c]! + (rnd.nextDouble() - 0.5) * 0.4 - si * 0.02).clamp(0.15, 0.97);
          store.sheets.add(Sheet(
            examId: e.id,
            studentId: roster[i].id,
            answers: [
              for (final q in e.questions)
                () {
                  final k = q.correct.first;
                  final roll = rnd.nextDouble();
                  if (roll < ability) return Answer.choice(k);
                  if (roll > 0.95) return const Answer.blank();
                  return Answer.choice((k + 1 + rnd.nextInt(4)) % 5);
                }()
            ],
          ));
        }
        // Birkaç sınavda öğrencisi bulunamayan (kontrol bekleyen) kâğıt.
        if ((si * 9 + ci) % 11 == 2 && upto > 0) {
          store.sheets.add(Sheet(examId: e.id, studentId: null, answers: store.sheets.last.answers));
        }
      }
    }

    final problems = <String>[];
    Future<void> s(String name, Size size, {Future<void> Function()? then}) async {
      final errors = <String>[];
      final old = FlutterError.onError;
      FlutterError.onError = (d) => errors.add(d.exceptionAsString().split('\n').first);
      try {
        await shot(tester, NeticeApp(store: store, splash: false), size, '$out/$name', then: then);
      } catch (e) {
        errors.add('$e'.split('\n').first);
      } finally {
        FlutterError.onError = old;
      }
      problems.addAll(errors.map((e) => '$name: $e'));
    }

    Future<void> toSection() async {
      final title = find.descendant(of: find.byType(CustomScrollView).first, matching: find.text(tr('Son sınavlar')));
      for (var i = 0; i < 12 && title.evaluate().isEmpty; i++) {
        await tester.drag(find.byType(CustomScrollView).first, const Offset(0, -400));
        await tester.pumpAndSettle();
      }
      await Scrollable.ensureVisible(title.evaluate().first, alignment: 0.02);
      await tester.pumpAndSettle();
    }

    Future<void> tapText(String text) async {
      await Scrollable.ensureVisible(find.text(text).first.evaluate().first, alignment: 0.4);
      await tester.pumpAndSettle();
      await tester.tap(find.text(text).first);
      await tester.pumpAndSettle();
    }

    Future<void> openMenu(String label) async {
      await tester.tap(find.byTooltip(label).first);
      await tester.pumpAndSettle();
    }

    const wide = Size(1440, 1000), phone = Size(390, 844);
    const wideTall = Size(1440, 1800), phoneTall = Size(390, 3000);
    for (final theme in themes.split(',')) {
      store.setThemeMode(theme);
      for (final (dev, size, tall) in [('pc', wide, wideTall), ('tel', phone, phoneTall)]) {
        store.setHomeExamPrefs(sort: 'newest', status: 'any', period: 'any', limit: 12);
        store.setHomeExamView('all');
        await s('${dev}_${theme}_0_acilis', size);
        await s('${dev}_${theme}_0_tum_sayfa', tall);
        await s('${dev}_${theme}_1_tumu', size, then: toSection);
        store.setHomeExamView('class');
        await s('${dev}_${theme}_2_siniflar', size, then: toSection);
        await s('${dev}_${theme}_2_siniflar_uzun', tall, then: toSection);
        await s('${dev}_${theme}_3_sinif_ici', size, then: () async {
          await toSection();
          await tapText(tr('{0} sınıfı', ['9-A']));
          await toSection();
        });
        store.setHomeExamView('subject');
        await s('${dev}_${theme}_4_dersler', size, then: toSection);
        await s('${dev}_${theme}_4_dersler_uzun', tall, then: toSection);
        await s('${dev}_${theme}_5_ders_ici', size, then: () async {
          await toSection();
          await tapText('Matematik');
          await toSection();
        });
        store.setHomeExamView('all');
        if (dev == 'pc') {
          await s('${dev}_${theme}_6_siralama', size, then: () async {
            await toSection();
            await openMenu(tr('Sırala'));
          });
        } else {
          await s('${dev}_${theme}_6_tercihler', size, then: () async {
            await toSection();
            await openMenu(tr('Sırala ve süz'));
          });
        }
        store.setHomeExamPrefs(sort: 'avgHigh', status: 'incomplete');
        await s('${dev}_${theme}_7_eksik_okunanlar', size, then: toSection);
        store.setHomeExamPrefs(sort: 'newest', status: 'any');
      }
    }
    store.setHomeExamView('all');
    AppStore.showDemoNotice = true;
    debugDisableShadows = true;
    // ignore: avoid_print
    print('SORUNLAR ${problems.length}\n${problems.join('\n')}');
  });
}
