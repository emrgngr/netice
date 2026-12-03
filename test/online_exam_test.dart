import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:netice/core/models.dart';
import 'package:netice/core/online_exam.dart';
import 'package:netice/core/online_exam_server.dart';
import 'package:netice/core/scoring.dart';

Exam _exam() => Exam(
      id: 'e1',
      name: 'Fizik 1. yazılı',
      className: '9-A',
      date: DateTime(2026, 12, 2),
      choiceCount: 4,
      questions: [
        for (var i = 0; i < 5; i++) Question(no: i + 1, correct: {i % 4}),
      ],
    );

List<Student> _students() => [
      const Student(id: 's1', firstName: 'Ayşe', lastName: 'Kaya', number: '12', className: '9-A'),
      const Student(id: 's2', firstName: 'Mehmet', lastName: 'Demir', number: '0034', className: '9-A'),
    ];

List<OnlineItem> _items({bool text = true}) => [
      for (var i = 0; i < 5; i++)
        OnlineItem(
          master: i,
          text: text ? 'Soru ${i + 1}' : '',
          choices: text ? const ['a', 'b', 'c', 'd'] : const [],
          choiceCount: 4,
        ),
    ];

void main() {
  test('oda kodu, numara ve cihaz kilidi', () {
    final s = OnlineExamSession(exam: _exam(), students: _students(), items: _items(), roomCode: '123456', random: math.Random(1));
    expect(s.join(code: '000000', number: '12', device: 'a').error, 'code');
    expect(s.join(code: '123456', number: '99', device: 'a').error, 'number');
    final ok = s.join(code: '123456', number: ' 012 ', device: 'a');
    expect(ok.ok, isTrue);
    // Aynı numara başka cihazdan açılamaz; aynı cihaz yeniden bağlanabilir.
    expect(s.join(code: '123456', number: '12', device: 'b').error, 'taken');
    expect(s.join(code: '123456', number: '12', device: 'a').data['token'], ok.data['token']);
    // Öğretmen cihaz kilidini kaldırınca başka cihazdan girilir.
    s.resetDevice(s.seats['12']!);
    expect(s.join(code: '123456', number: '12', device: 'b').ok, isTrue);
  });

  test('sorular sınav başlamadan gönderilmez; ad baş harfi', () {
    final s = OnlineExamSession(exam: _exam(), students: _students(), items: _items(), roomCode: '123456');
    final t = s.join(code: '123456', number: '34', device: 'x').data['token'] as String;
    final before = s.paper(t);
    expect(before.data['questions'], isEmpty);
    expect(before.data['student'], 'Mehmet D.');
    s.start();
    expect((s.paper(t).data['questions'] as List).length, 5);
  });

  test('karışık sıra ve şıklar A sırasına doğru çevrilir', () {
    final exam = _exam();
    final s = OnlineExamSession(exam: exam, students: _students(), items: _items(), roomCode: '111111', random: math.Random(7));
    final t = s.join(code: '111111', number: '12', device: 'a').data['token'] as String;
    s.start();
    final seat = s.seats['12']!;
    final paper = s.paper(t).data['questions'] as List;
    // Her görünen soruda, A'daki doğru şıkkın görünen karşılığını işaretle.
    for (var v = 0; v < paper.length; v++) {
      final m = seat.order[v];
      final want = exam.questions[m].correct.first;
      final map = seat.choiceMaps[m];
      final shown = map == null ? want : map.indexOf(want);
      expect(s.answer(t, v, [shown]).ok, isTrue);
    }
    final r = Scorer.score(exam, s.toSheet(seat));
    expect(r.correct, 5);
    expect(r.wrong, 0);
    // Soru sırası gerçekten karıştı mı (5 soruda en az biri yer değiştirir)?
    expect(seat.order, isNot(equals([0, 1, 2, 3, 4])));
    // Öğrencinin kâğıdında işaretli şıklar görünen sıradadır.
    final again = s.paper(t).data['questions'] as List;
    for (var v = 0; v < again.length; v++) {
      expect((again[v] as Map)['marked'], hasLength(1));
    }
  });

  test('metin yoksa sıra karışmaz, uyarı sınırında kilit, teslim', () {
    final exam = _exam();
    final s = OnlineExamSession(
      exam: exam,
      students: _students(),
      items: _items(text: false),
      settings: const OnlineExamSettings(warningLimit: 2),
      roomCode: '222222',
    );
    final t = s.join(code: '222222', number: '12', device: 'a').data['token'] as String;
    s.start();
    final seat = s.seats['12']!;
    expect(seat.order, [0, 1, 2, 3, 4]);
    expect(seat.choiceMaps, isEmpty);
    s.answer(t, 0, [0]);
    s.answer(t, 0, [1]);
    expect(seat.changes, 1);
    s.event(t, 'hidden');
    expect(seat.locked, isFalse);
    s.event(t, 'copy');
    expect(seat.locked, isTrue);
    expect(s.answer(t, 1, [1]).error, 'locked');
    s.unlock(seat);
    expect(s.answer(t, 1, [1]).ok, isTrue);
    Sheet? saved;
    s.onSubmitted = (x) => saved = s.toSheet(x);
    final res = s.submit(t);
    expect(res.ok, isTrue);
    expect(saved, isNotNull);
    expect(saved!.fromScreen, isTrue);
    expect(saved!.screen!.warnings, 2);
    expect(saved!.answers[0].marked, {1});
    expect((res.data['result'] as Map)['correct'], 1); // 2. soru (B) doğru
    // Teslimden sonra cevap değişmez.
    expect(s.answer(t, 2, [2]).error, 'submitted');
    // Kâğıt JSON'a yazılıp okununca ekran bilgisi korunur.
    final back = Sheet.fromJson(jsonDecode(jsonEncode(saved!.toJson())) as Map<String, dynamic>);
    expect(back.screen!.how, 'student');
    expect(back.screen!.warnings, 2);
  });

  test('süre bitince kendiliğinden teslim; ek süre', () {
    var now = DateTime(2026, 12, 2, 10);
    final s = OnlineExamSession(
      exam: _exam(),
      students: _students(),
      items: _items(),
      settings: const OnlineExamSettings(minutes: 10),
      roomCode: '333333',
      clock: () => now,
    );
    s.join(code: '333333', number: '12', device: 'a');
    s.join(code: '333333', number: '34', device: 'b');
    s.start();
    s.addTime(s.seats['34']!, const Duration(minutes: 5));
    now = now.add(const Duration(minutes: 11));
    s.tick();
    expect(s.seats['12']!.submitted, isTrue);
    expect(s.seats['12']!.how, 'time');
    expect(s.seats['34']!.submitted, isFalse);
    now = now.add(const Duration(minutes: 5));
    s.tick();
    expect(s.seats['34']!.submitted, isTrue);
  });

  test('öğretmen onayı ve ad kontrolü', () {
    final s = OnlineExamSession(
      exam: _exam(),
      students: _students(),
      items: _items(),
      settings: const OnlineExamSettings(idCheck: OnlineIdCheck.approval),
      roomCode: '444444',
    );
    final r = s.join(code: '444444', number: '12', device: 'a');
    expect(r.data['pending'], isTrue);
    s.start();
    expect(s.paper(r.data['token'] as String).data['pending'], isTrue);
    s.approve(s.seats['12']!);
    expect((s.paper(r.data['token'] as String).data['questions'] as List).length, 5);

    final n = OnlineExamSession(
      exam: _exam(),
      students: _students(),
      items: _items(),
      settings: const OnlineExamSettings(idCheck: OnlineIdCheck.nameStart),
      roomCode: '555555',
    );
    expect(n.join(code: '555555', number: '12', device: 'a', name: 'meh').error, 'name');
    expect(n.join(code: '555555', number: '12', device: 'a', name: 'AYS').ok, isTrue);
  });

  test('yerel sunucu: sayfa, giriş, cevap, teslim', () async {
    final exam = _exam();
    final s = OnlineExamSession(exam: exam, students: _students(), items: _items(), roomCode: '654321');
    final server = OnlineExamServer(s, image: (_) => null);
    await server.start();
    final c = HttpClient();
    Future<Map<String, dynamic>> post(String path, Map<String, Object?> body) async {
      final req = await c.post('127.0.0.1', server.port, path);
      req.headers.contentType = ContentType.json;
      req.write(jsonEncode(body));
      final res = await req.close();
      return jsonDecode(await utf8.decodeStream(res)) as Map<String, dynamic>;
    }

    try {
      final page = await (await c.get('127.0.0.1', server.port, '/')).close();
      expect(page.statusCode, 200);
      expect(await utf8.decodeStream(page), contains('NET'));
      final j = await post('/api/join', {'code': '654321', 'number': '12', 'device': 'd1'});
      expect(j['ok'], isTrue);
      final t = j['token'];
      s.start();
      final p = await post('/api/paper', {'token': t});
      expect((p['questions'] as List).length, 5);
      expect((await post('/api/answer', {'token': t, 'q': 0, 'marked': [0]}))['ok'], isTrue);
      expect((await post('/api/event', {'token': t, 'type': 'hidden'}))['warnings'], 1);
      final done = await post('/api/submit', {'token': t});
      expect(done['ok'], isTrue);
      expect(s.seats['12']!.submitted, isTrue);
      // Yanlış kodla 8 denemeden sonra 2 dk beklenir.
      for (var i = 0; i < 8; i++) {
        await post('/api/join', {'code': '000000', 'number': '12', 'device': 'zz'});
      }
      expect((await post('/api/join', {'code': '654321', 'number': '34', 'device': 'zz'}))['error'], 'wait');
    } finally {
      c.close(force: true);
      await server.stop();
    }
  });

  group('arkadaşlarınla yarış', () {
    OnlineExamSession race({int max = 300, OnlineExamSettings? settings}) {
      final exam = _exam();
      final items = [
        for (var i = 0; i < 4; i++)
          OnlineItem(
            master: i,
            text: 'Soru ${i + 1}',
            choices: const ['a', 'b', 'c', 'd'],
            choiceCount: 4,
            solution: 'Çözüm ${i + 1}',
            source: 'Hücre notu › Organeller',
            quote: 'Mitokondri hücrenin enerji santralidir.',
          ),
        const OnlineItem(master: 4, text: 'Enerji santrali?', choiceCount: 0, open: true, autoCheck: true, answerText: 'Mitokondri / mitokondriyon'),
      ];
      return OnlineExamSession(
        exam: exam,
        students: const [],
        items: items,
        race: true,
        settings: (settings ?? OnlineExamSettings.race).copyWith(maxPlayers: max, shuffleChoices: false, shuffleQuestions: false),
        roomCode: '777777',
        random: math.Random(2),
      );
    }

    test('ücretsiz sürüm sınırı: 10 kişi dolunca 11. katılamaz', () {
      expect(OnlineExamSettings.racePlayersFree, 10);
      final s = race(max: OnlineExamSettings.racePlayersFree);
      for (var i = 0; i < 10; i++) {
        expect(s.join(code: '777777', number: '', device: 'd$i', name: 'Oyuncu $i').error, isNull);
      }
      expect(s.join(code: '777777', number: '', device: 'd10', name: 'Oyuncu 10').error, 'full');
    });

    test('takma adla giriş, aynı ad başka cihazda olmaz, sınır', () {
      final s = race(max: 2);
      expect(s.join(code: '777777', number: '', device: 'a', name: ' x ').error, 'nick');
      // Avatar: seçilen simge-renk saklanır, geçersizi yok sayılır, sıralamada görünür.
      expect(RaceAvatar.clean('3-11'), '3-11');
      expect(RaceAvatar.clean('999-1'), '');
      expect(RaceAvatar.clean('<x>'), '');
      expect(RaceAvatar.of('', 'Ali'), RaceAvatar.of('', 'Ali'), reason: 'seçilmezse addan sabit avatar');
      // Çince/Korece tek karakterli adlar geçerli.
      expect(OnlineExamSession.nickLongEnough('伟'), isTrue);
      expect(OnlineExamSession.nickLongEnough('민'), isTrue);
      expect(OnlineExamSession.nickLongEnough('A'), isFalse);
      final a = s.join(code: '777777', number: '', device: 'a', name: 'Elif  K');
      expect(a.ok, isTrue);
      expect(a.data['nick'], 'Elif K');
      expect(s.join(code: '777777', number: '', device: 'b', name: 'elif k').error, 'nickTaken');
      // Aynı cihaz yeniden girerse aynı yer.
      expect(s.join(code: '777777', number: '', device: 'a', name: 'Başka').data['token'], a.data['token']);
      expect(s.join(code: '777777', number: '', device: 'b', name: 'Can').ok, isTrue);
      expect(s.join(code: '777777', number: '', device: 'c', name: 'Deniz').error, 'full');
      expect(s.paper(a.data['token'] as String).data['student'], 'Elif K');
    });

    test('avatar katılımda saklanır, sıralamada ve kâğıtta görünür', () {
      final s = race();
      final a = s.join(code: '777777', number: '', device: 'a', name: 'Elif', avatar: '3-11');
      expect(a.data['av'], [RaceAvatar.emojis[3], '#3b82f6']);
      expect(s.paper(a.data['token'] as String).data['av'], [RaceAvatar.emojis[3], '#3b82f6']);
      // Aynı cihaz avatarını değiştirebilir.
      s.join(code: '777777', number: '', device: 'a', name: 'Elif', avatar: '5-0');
      final b = s.join(code: '777777', number: '', device: 'b', name: 'Can', avatar: 'bozuk');
      expect((b.data['av'] as List).length, 2, reason: 'geçersizde addan avatar');
      final rows = s.board(s.seatByToken(b.data['token'] as String)!)['top'] as List;
      expect(rows.map((r) => (r as Map)['av']).toList(), anyElement(equals([RaceAvatar.emojis[5], '#10b981'])));
    });

    test('anında geri bildirim: doğru şık, çözüm, kaynak; cevap kilitlenir', () {
      final s = race();
      final t = s.join(code: '777777', number: '', device: 'a', name: 'Elif').data['token'] as String;
      s.start();
      final r = s.answer(t, 0, [1]); // doğrusu A (0)
      final fb = r.data['fb'] as Map;
      expect(fb['ok'], isFalse);
      expect(fb['right'], [0]);
      expect(fb['solution'], 'Çözüm 1');
      expect(fb['source'], 'Hücre notu › Organeller');
      expect(fb['quote'], contains('Mitokondri'));
      expect(s.answer(t, 0, [0]).error, 'answered');
      // Yazılı cevap: büyük/küçük harf ve noktalama önemsiz, seçenekler "/" ile.
      final w = s.answer(t, 4, const [], text: 'MİTOKONDRİ.');
      expect((w.data['fb'] as Map)['ok'], isTrue);
      expect((w.data['fb'] as Map)['answer'], contains('Mitokondri'));
      // Sayfa yenilenince gösterilen cevaplar yine gelir.
      final q = s.paper(t).data['questions'] as List;
      expect((q[0] as Map)['fb'], isNotNull);
      expect((q[1] as Map)['fb'], isNull);
      expect((q[4] as Map)['typed'], 'MİTOKONDRİ.');
    });

    test('sıralama: çok doğru önce, eşitlikte kısa süre; sonuçta sıra', () {
      var now = DateTime(2026, 12, 2, 20);
      final s = OnlineExamSession(
        exam: _exam(),
        students: const [],
        items: _items(),
        race: true,
        settings: OnlineExamSettings.race.copyWith(shuffleChoices: false, shuffleQuestions: false),
        roomCode: '888888',
        clock: () => now,
      );
      String j(String n, String d) => s.join(code: '888888', number: '', device: d, name: n).data['token'] as String;
      final a = j('Ali', 'a'), b = j('Banu', 'b'), c = j('Cem', 'c');
      s.start();
      // Doğrular: 0,1,2,3,0 (i % 4).
      s.answer(a, 0, [0]);
      s.answer(b, 0, [0]);
      s.answer(b, 1, [1]);
      s.answer(c, 0, [0]);
      s.answer(c, 1, [1]);
      now = now.add(const Duration(minutes: 2));
      s.submit(c);
      now = now.add(const Duration(minutes: 3));
      s.submit(b);
      final board = s.leaderboard();
      expect([for (final r in board) r.name], ['Cem', 'Banu', 'Ali']);
      expect(board.first.time, const Duration(minutes: 2));
      final res = s.submit(a).data['result'] as Map;
      expect(res['rank'], 3);
      expect(res['total'], 3);
      expect((res['review'] as List).length, 5);
      final top = (s.paper(b).data['board'] as Map)['top'] as List;
      expect((top[1] as Map)['me'], isTrue);
    });

    test('çoklu seçimde geri bildirim "kontrol et" ile açılır', () {
      final exam = Exam(
        id: 'm',
        name: 'm',
        className: '',
        date: DateTime(2026),
        choiceCount: 4,
        questions: [Question(no: 1, correct: {0, 2}, multiSelect: true)],
      );
      final s = OnlineExamSession(
        exam: exam,
        students: const [],
        items: const [OnlineItem(master: 0, text: 'x', choices: ['a', 'b', 'c', 'd'], choiceCount: 4, multi: true)],
        race: true,
        settings: OnlineExamSettings.race.copyWith(shuffleChoices: false),
        roomCode: '999999',
      );
      final t = s.join(code: '999999', number: '', device: 'a', name: 'Ece').data['token'] as String;
      s.start();
      expect(s.answer(t, 0, [0]).data['fb'], isNull);
      final fb = s.answer(t, 0, [0, 2], check: true).data['fb'] as Map;
      expect(fb['ok'], isTrue);
    });

    test('yazılı cevap eşleştirme', () {
      expect(OnlineExamSession.typedMatches('  çekirdek ', 'Çekirdek'), isTrue);
      expect(OnlineExamSession.typedMatches('ribozom', 'Çekirdek; nükleus'), isFalse);
      expect(OnlineExamSession.typedMatches('Nükleus', 'Çekirdek; nükleus'), isTrue);
      expect(OnlineExamSession.typedMatches('', 'a'), isFalse);
    });
  });
}
