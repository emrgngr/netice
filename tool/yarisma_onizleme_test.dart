// "Yarışma başlat" önizlemesi (öğrenci ve öğretmen yarışması):
//   flutter test tool/yarisma_onizleme_test.dart
// Görüntüler build/screenshots/yarisma/ altına yazılır.
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/bank/bank_models.dart';
import 'package:netice/bank/bank_store.dart';
import 'package:netice/bank/online_items.dart';
import 'package:netice/core/online_exam.dart';
import 'package:netice/core/store.dart';
import 'package:netice/l10n/l10n.dart';
import 'package:netice/main.dart';
import 'package:netice/ui/race_screen.dart';
import 'package:netice/ui/theme.dart';

import 'screenshots_test.dart' show loadFonts, shot;

const raceNoteBody = '''Hücre ve organeller

Hücre, canlıların yapısal ve işlevsel en küçük birimidir. Bütün canlılar bir ya da daha çok hücreden oluşur.

Hücre zarı
Hücre zarı seçici geçirgendir; bazı maddelerin geçişine izin verirken bazılarını engeller. Zarın yapısında fosfolipit ve protein bulunur.

Mitokondri
Mitokondri hücrenin enerji santralidir. Oksijenli solunum mitokondride gerçekleşir ve ATP üretilir. Kendine ait DNA'sı ve ribozomu vardır; bu yüzden kendini eşleyebilir.

Ribozom
Ribozom protein sentezinin yapıldığı organeldir. Zarsızdır ve hem bitki hem hayvan hücresinde bulunur.

Kloroplast
Kloroplast fotosentezin gerçekleştiği organeldir. Yalnız bitki hücrelerinde ve bazı tek hücrelilerde bulunur. Işık enerjisini kimyasal enerjiye çevirir.

Çekirdek
Çekirdek hücrenin yönetim merkezidir. Kalıtım materyali olan DNA çekirdekte bulunur.''';

/// Hocanın biyoloji notu ve nottan üretilmiş, kaynağı belli 10 soru.
List<String> seedRaceBank(BankStore b) {
  final now = DateTime(2026, 12, 2);
  b.addNotes([
    BankNote(
      id: 'race_note',
      subject: 'Biyoloji',
      grade: '9. sınıf',
      topic: 'Hücre',
      title: 'Hücre ve organeller (hocanın notu)',
      body: raceNoteBody,
      created: now,
      updated: now,
    ),
  ]);
  var n = 0;
  BankQuestion q(
    String text,
    Difficulty d, {
    List<String> choices = const [],
    int correct = 0,
    QuestionType type = QuestionType.multiple,
    String answer = '',
    required String section,
    required String quote,
    String solution = '',
  }) =>
      BankQuestion(
        id: 'rq${n++}',
        subject: 'Biyoloji',
        grade: '9. sınıf',
        topic: 'Hücre',
        difficulty: d,
        type: type,
        text: text,
        choices: choices,
        choiceCount: type == QuestionType.trueFalse ? 2 : (choices.isEmpty ? 4 : choices.length),
        correct: type == QuestionType.fill || type == QuestionType.open ? const {} : {correct},
        answerText: answer,
        solution: solution,
        noteId: 'race_note',
        source: 'Hücre ve organeller (hocanın notu)',
        sourceSection: section,
        sourceQuote: quote,
        created: now,
        updated: now,
      );
  final qs = [
    q('Oksijenli solunumun gerçekleştiği ve ATP üretilen organel hangisidir?', Difficulty.medium,
        choices: const ['Ribozom', 'Mitokondri', 'Kloroplast', 'Golgi cisimciği'],
        correct: 1,
        section: 'Mitokondri',
        quote: 'Oksijenli solunum mitokondride gerçekleşir ve ATP üretilir.',
        solution: 'Mitokondri "enerji santrali" olarak bilinir; besinler oksijenle yıkılarak ATP elde edilir.'),
    q('Protein sentezinin yapıldığı organel hangisidir?', Difficulty.easy,
        choices: const ['Lizozom', 'Ribozom', 'Koful', 'Sentrozom'],
        correct: 1,
        section: 'Ribozom',
        quote: 'Ribozom protein sentezinin yapıldığı organeldir.'),
    q('Aşağıdakilerden hangisi yalnız bitki hücresinde bulunur?', Difficulty.medium,
        choices: const ['Mitokondri', 'Ribozom', 'Kloroplast', 'Hücre zarı'],
        correct: 2,
        section: 'Kloroplast',
        quote: 'Yalnız bitki hücrelerinde ve bazı tek hücrelilerde bulunur.',
        solution: 'Mitokondri, ribozom ve hücre zarı hayvan hücresinde de vardır.'),
    q('Kendine ait DNA\'sı olduğu için kendini eşleyebilen organel hangisidir?', Difficulty.hard,
        choices: const ['Ribozom', 'Mitokondri', 'Golgi cisimciği', 'Lizozom'],
        correct: 1,
        section: 'Mitokondri',
        quote: 'Kendine ait DNA\'sı ve ribozomu vardır; bu yüzden kendini eşleyebilir.'),
    q('Hücre zarı seçici geçirgendir.', Difficulty.easy,
        type: QuestionType.trueFalse,
        correct: 0,
        section: 'Hücre zarı',
        quote: 'Hücre zarı seçici geçirgendir; bazı maddelerin geçişine izin verirken bazılarını engeller.'),
    q('Hücrenin yönetim merkezi olan yapı ______\'tir.', Difficulty.medium,
        type: QuestionType.fill,
        answer: 'Çekirdek / nükleus',
        section: 'Çekirdek',
        quote: 'Çekirdek hücrenin yönetim merkezidir.'),
    q('Kloroplastın görevini kısaca açıklayınız.', Difficulty.hard,
        type: QuestionType.open,
        answer: 'Fotosentez yapar: ışık enerjisini kimyasal enerjiye çevirir.',
        section: 'Kloroplast',
        quote: 'Işık enerjisini kimyasal enerjiye çevirir.'),
    q('Hücre zarının yapısında aşağıdakilerden hangileri bulunur?', Difficulty.hard,
        choices: const ['Yalnız fosfolipit', 'Fosfolipit ve protein', 'Yalnız protein', 'Selüloz'],
        correct: 1,
        section: 'Hücre zarı',
        quote: 'Zarın yapısında fosfolipit ve protein bulunur.'),
    q('Canlıların yapısal ve işlevsel en küçük birimi hangisidir?', Difficulty.easy,
        choices: const ['Doku', 'Organ', 'Hücre', 'Sistem'],
        correct: 2,
        section: 'Hücre ve organeller',
        quote: 'Hücre, canlıların yapısal ve işlevsel en küçük birimidir.'),
    q('Işık enerjisini kimyasal enerjiye çeviren organel hangisidir?', Difficulty.medium,
        choices: const ['Kloroplast', 'Mitokondri', 'Ribozom', 'Çekirdek'],
        correct: 0,
        section: 'Kloroplast',
        quote: 'Işık enerjisini kimyasal enerjiye çevirir.'),
  ];
  b.addQuestions(qs);
  return [for (final x in qs) x.id];
}

const raceNames = [
  'Elif', 'Mert', 'Zeynep', 'Can', 'Deniz', 'Ayşe K.', 'Burak', 'Ece', 'Kerem', 'Selin', 'Yusuf', 'Defne', 'Arda', 'Nehir', 'Emir', 'Lara',
];

void main() {
  testWidgets('öğrenci yarışması önizleme', timeout: const Timeout(Duration(minutes: 10)), (tester) async {
    debugDisableShadows = false;
    await tester.runAsync(loadFonts);
    L10n.use('tr');
    Directory('build/screenshots/yarisma').createSync(recursive: true);
    final store = AppStore();
    final dir = Directory.systemTemp.createTempSync('yarisma');
    await tester.runAsync(() => store.load(dir: dir));
    store.onboardingDone = true;
    store.ratePrompted = true;
    final b = BankStore.instance;
    late List<String> ids;
    await tester.runAsync(() async {
      await b.load(dir: dir);
      ids = seedRaceBank(b);
    });
    final qs = [for (final id in ids) b.questionById(id)!];
    const phone = Size(390, 844), desk = Size(1440, 900);

    var now = DateTime(2026, 12, 2, 20, 0);
    OnlineExamSession race({bool started = true, bool ended = false, bool host = false}) {
      final (exam, items) = buildStudyRace(qs, b, name: 'Biyoloji · Hücre ve organeller', date: now);
      final s = OnlineExamSession(
        exam: exam,
        students: const [],
        items: items,
        race: true,
        settings: OnlineExamSettings.race.copyWith(shuffleQuestions: false, shuffleChoices: false),
        roomCode: '615204',
        random: math.Random(4),
        clock: () => now,
      );
      final rnd = math.Random(9);
      for (var i = 0; i < raceNames.length; i++) {
        s.join(code: '615204', number: '', device: 'd$i', name: raceNames[i]);
      }
      if (host) s.join(code: '615204', number: '', device: 'host', name: 'Ela');
      if (started) {
        s.start();
        now = now.add(const Duration(minutes: 6, seconds: 12));
        for (final seat in s.seats.values.where((x) => x.device != 'host')) {
          final skill = 0.35 + rnd.nextDouble() * 0.6;
          final n = rnd.nextInt(4) == 0 ? items.length : 3 + rnd.nextInt(items.length - 3);
          for (var v = 0; v < n; v++) {
            final m = seat.order[v];
            final it = items[m];
            final good = rnd.nextDouble() < skill;
            if (it.open) {
              s.answer(seat.token, v, const [], text: good ? (it.autoCheck ? 'Çekirdek' : 'Fotosentez') : 'Ribozom');
            } else {
              final right = exam.questions[m].correct.first;
              s.answer(seat.token, v, [good ? right : (right + 1) % it.choiceCount]);
            }
          }
          seat.lastSeen = now;
          if (n == items.length) {
            seat.submittedAt = now.subtract(Duration(seconds: rnd.nextInt(90)));
            seat.how = 'student';
          }
        }
      }
      if (ended) s.endAll();
      return s;
    }

    Widget app(Widget home, bool dark) => StoreScope(
          store: store,
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: NTheme.light(),
            darkTheme: NTheme.dark(),
            themeMode: dark ? ThemeMode.dark : ThemeMode.light,
            home: home,
          ),
        );

    for (final dark in [false, true]) {
      final n = dark ? '_gece' : '';
      debugDefaultTargetPlatformOverride = null;
      await shot(tester, app(RaceScreen(questionIds: ids, title: 'Biyoloji · Hücre ve organeller'), dark), phone, 'yarisma/1_telefon_kurulum$n');

      // Kurucu da yarışıyor: 1. soruyu yanlış, 2. soruyu doğru cevapladı; 1. soruya dönüp kaynağı okuyor.
      now = DateTime(2026, 12, 2, 20, 0);
      var s = race(host: true);
      var tok = s.seats.values.firstWhere((x) => x.device == 'host').token!;
      s.answer(tok, 0, [0]);
      await shot(tester, app(RacePlayScreen(session: s, token: tok), dark), phone, 'yarisma/2_telefon_yanlis_cevap_kaynak$n', then: () async {
        await tester.tap(find.text('Notta devamını oku'));
        await tester.pumpAndSettle();
        await tester.drag(find.byType(SingleChildScrollView).first, const Offset(0, -420));
      });
      s.answer(tok, 1, [1]);
      await shot(tester, app(RacePlayScreen(session: s, token: tok), dark), phone, 'yarisma/3_telefon_dogru_cevap$n', then: () async {
        await tester.tap(find.text('Sonraki'));
        await tester.pumpAndSettle();
      });

      debugDefaultTargetPlatformOverride = TargetPlatform.windows;
      await shot(tester, app(RaceScreen(questionIds: ids, title: 'Biyoloji · Hücre ve organeller'), dark), desk, 'yarisma/4_masaustu_kurulum$n');
      // Ücretsiz sürüm: 10 kişi sınırı, büyük sayılarda PRO etiketi.
      AppStore.proFreeOnThisPlatform = false;
      final trial = store.trialStart;
      store.trialStart = DateTime.now().subtract(const Duration(days: 60));
      await shot(tester, app(RaceScreen(questionIds: ids, title: 'Biyoloji · Hücre ve organeller'), dark), desk, 'yarisma/4b_masaustu_kurulum_ucretsiz$n');
      AppStore.proFreeOnThisPlatform = true;
      store.trialStart = trial;
      // Karışık kaynak: nottan üretilen + yüklenen soru bankası belgesi + soru klasörü.
      final bank = BankStore.instance;
      final qf = bank.addFolder('Biyoloji soru bankası', FolderKind.questions);
      final kNow = DateTime(2026, 12, 3);
      BankQuestion extra(String id, String text, {String? folderId, String source = ''}) => BankQuestion(
            id: id, subject: 'Biyoloji', grade: '9. sınıf', topic: 'Hücre', text: text,
            choices: const ['A', 'B', 'C', 'D'], choiceCount: 4, correct: const {0},
            folderId: folderId, source: source, created: kNow, updated: kNow);
      if (bank.questionById('kx0') == null) {
        bank.addQuestions([
          for (var i = 0; i < 6; i++) extra('kx$i', 'Belgedeki soru ${i + 1}', source: 'Hücre yaprak testi · soru ${i + 1}'),
          for (var i = 0; i < 8; i++) extra('kf$i', 'Klasördeki soru ${i + 1}', folderId: qf.id),
        ]);
      }
      final mixed = [...ids, for (var i = 0; i < 6; i++) 'kx$i', for (var i = 0; i < 8; i++) 'kf$i'];
      await shot(tester, app(RaceScreen(questionIds: mixed, title: 'Biyoloji tekrar'), dark), desk, 'yarisma/4c_masaustu_kaynaklar$n');
      now = DateTime(2026, 12, 2, 20, 0);
      await shot(tester, app(RaceScreen(questionIds: ids, debugSession: race(started: false), debugUrl: 'http://192.168.43.1:47830'), dark), desk,
          'yarisma/5_masaustu_bekleme$n');
      now = DateTime(2026, 12, 2, 20, 0);
      await shot(tester, app(RaceScreen(questionIds: ids, debugSession: race(host: true), debugUrl: 'http://192.168.43.1:47830'), dark), desk,
          'yarisma/6_masaustu_canli_siralama$n');
      now = DateTime(2026, 12, 2, 20, 0);
      s = race(host: true);
      tok = s.seats.values.firstWhere((x) => x.device == 'host').token!;
      s.answer(tok, 0, [1]);
      s.answer(tok, 1, [1]);
      await shot(tester, app(RacePlayScreen(session: s, token: tok), dark), desk, 'yarisma/7_masaustu_soru_ve_siralama$n', then: () async {
        await tester.tap(find.text('Sonraki'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Sonraki'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Sonraki'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Sonraki'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Sonraki'));
        await tester.pumpAndSettle();
        await tester.enterText(find.byType(TextField), 'çekirdek');
        await tester.tap(find.text('Cevabı gönder'));
      });
      // Sonuç: kurucu her soruyu cevaplayıp bitirdi.
      debugDefaultTargetPlatformOverride = null;
      for (var v = 2; v < s.items.length; v++) {
        final m = s.seats.values.firstWhere((x) => x.device == 'host').order[v];
        final it = s.items[m];
        if (it.open) {
          s.answer(tok, v, const [], text: 'Fotosentez yapar, ışık enerjisini kimyasal enerjiye çevirir.');
        } else if (!s.seats.values.firstWhere((x) => x.device == 'host').revealed.contains(m)) {
          s.answer(tok, v, [s.exam.questions[m].correct.first]);
        }
      }
      now = now.add(const Duration(minutes: 1));
      s.submit(tok);
      await shot(tester, app(RacePlayScreen(session: s, token: tok), dark), phone, 'yarisma/8_telefon_sonuc$n');
      now = DateTime(2026, 12, 2, 20, 0);
      debugDefaultTargetPlatformOverride = TargetPlatform.windows;
      await shot(tester, app(RaceScreen(questionIds: ids, debugSession: race(host: true, ended: true), debugUrl: 'http://192.168.43.1:47830'), dark), desk,
          'yarisma/9_masaustu_bitti$n');
      debugDefaultTargetPlatformOverride = null;
    }
  });
}
