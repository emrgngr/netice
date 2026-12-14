import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:netice_sinav/core/live_race.dart';
import 'package:netice_sinav/core/live_race_server.dart';
import 'package:netice_sinav/core/models.dart';

List<Question> _qs(int n) => [for (var k = 0; k < n; k++) Question('t$k', 'Soru $k', const ['A', 'B', 'C', 'D'], k % 4, 'Çünkü $k')];

void main() {
  test('puan: hızlı doğru çok, yanlış 0, seri bonusu', () {
    expect(livePoints(correct: true, ms: 0, limitMs: 20000, streakBefore: 0), 1000);
    expect(livePoints(correct: true, ms: 20000, limitMs: 20000, streakBefore: 0), 500);
    expect(livePoints(correct: true, ms: 10000, limitMs: 20000, streakBefore: 2), 750 + 200);
    expect(livePoints(correct: true, ms: 0, limitMs: 20000, streakBefore: 9), 1500);
    expect(livePoints(correct: false, ms: 0, limitMs: 20000, streakBefore: 3), 0);
  });

  test('katılım, cevap, sıralama, kürsü', () {
    final r = LiveRace(questions: _qs(3), seconds: 20, title: 'Deneme', random: math.Random(1));
    expect(r.join(pin: '000000', nick: 'Ali').$2, 'pin');
    final (a, _) = r.join(pin: r.pin, nick: 'Ali');
    final (b, _) = r.join(pin: r.pin, nick: 'Ayşe', avatar: '🐼');
    expect(r.join(pin: r.pin, nick: 'ali').$2, 'taken');
    expect(r.join(pin: r.pin, nick: '  ').$2, 'name');
    expect(b!.avatar, '🐼');
    final t0 = DateTime(2026);
    r.start(t0);
    expect(r.answer(a!, 0, t0.add(const Duration(seconds: 2))), greaterThan(900)); // doğru (0)
    expect(r.answer(a, 1, t0.add(const Duration(seconds: 3))), isNull); // ikinci cevap yok
    expect(r.answer(b, 2, t0.add(const Duration(seconds: 1))), 0); // yanlış
    expect(r.allAnswered, isTrue);
    r.reveal();
    expect(r.distribution(), [1, 0, 1, 0]);
    expect(r.stateFor(b)['answer'], 0);
    r.board();
    r.next(t0.add(const Duration(seconds: 30)));
    expect(r.phase, LivePhase.question);
    expect(r.join(pin: r.pin, nick: 'Geç').$2, 'started');
    r.next();
    r.next();
    expect(r.phase, LivePhase.podium);
    expect(r.ranking().first, a);
    final s = r.stateFor(b);
    expect((s['review'] as List).length, 3);
    expect(s['top'], isNotEmpty);
  });

  test('yerel sunucu: sayfa, katıl, durum, cevap', () async {
    final r = LiveRace(questions: _qs(2), seconds: 30, title: 'Ağ testi');
    var changes = 0;
    final srv = LiveRaceServer(r, onChange: () => changes++);
    await srv.start();
    final base = 'http://127.0.0.1:${srv.port}';
    final http = HttpClient();
    Future<Map<String, dynamic>> call(String path, [Map<String, Object?>? body]) async {
      final req = body == null ? await http.getUrl(Uri.parse('$base$path')) : await http.postUrl(Uri.parse('$base$path'));
      if (body != null) {
        req.headers.contentType = ContentType.json;
        req.write(jsonEncode(body));
      }
      final res = await req.close();
      return jsonDecode(await res.transform(utf8.decoder).join()) as Map<String, dynamic>;
    }

    final page = await (await http.getUrl(Uri.parse('$base/?p=${r.pin}'))).close();
    expect(page.statusCode, 200);
    expect(await page.transform(utf8.decoder).join(), contains('Yarışmaya katıl'));
    final j = await call('/api/join', {'pin': r.pin, 'nick': 'Zeynep', 'av': '🦉'});
    expect(j['ok'], isTrue);
    final t = j['t'] as String;
    expect((await call('/api/state?t=$t'))['phase'], 'lobby');
    r.start();
    final st = await call('/api/state?t=$t');
    expect(st['phase'], 'question');
    expect((st['q'] as Map)['opts'], hasLength(4));
    expect(st.containsKey('answer'), isFalse); // doğru cevap soru açıkken gitmez
    expect((await call('/api/answer', {'t': t, 'c': 0}))['ok'], isTrue);
    expect((await call('/api/state?t=$t'))['mine'], isNotNull);
    expect((await call('/api/state?t=yanlis'))['ok'], isFalse);
    expect(changes, 2);
    http.close(force: true);
    await srv.stop();
  });
}
