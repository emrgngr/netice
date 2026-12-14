// Canlı yarışma uçtan uca deneme: gerçek yerel sunucu açılır, Playwright ile
// tarayıcıdan oyuncular katılır (tool/yarisma/oyuncu.js).
// flutter test tool/yarisma_sunucu_test.dart  (port ve PIN /tmp/yarisma.json'a yazılır)
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:netice_sinav/core/content.dart';
import 'package:netice_sinav/core/live_race.dart';
import 'package:netice_sinav/core/live_race_server.dart';

void main() {
  test('yarisma sunucusu', timeout: Timeout.none, () async {
    final qs = Content.questionsOf('kpss_lisans').where((q) => q.options.length <= 5).take(3).toList();
    final r = LiveRace(questions: qs, seconds: 25, title: 'KPSS Lisans');
    final srv = LiveRaceServer(r, onChange: () {
      if (r.phase == LivePhase.question && r.allAnswered) r.reveal();
    });
    await srv.start();
    File('/tmp/yarisma.json').writeAsStringSync(jsonEncode({'port': srv.port, 'pin': r.pin}));
    Future<void> wait(bool Function() f, {int s = 60}) async {
      for (var k = 0; k < s * 10 && !f(); k++) {
        await Future<void>.delayed(const Duration(milliseconds: 100));
      }
    }

    await wait(() => r.players.length >= 3);
    await Future<void>.delayed(const Duration(seconds: 3));
    r.start();
    for (var i = 0; i < qs.length; i++) {
      await wait(() => r.phase == LivePhase.reveal || r.leftMs() == 0, s: 30);
      r.reveal();
      await Future<void>.delayed(const Duration(seconds: 3));
      r.board();
      await Future<void>.delayed(const Duration(seconds: 3));
      r.next();
    }
    // ignore: avoid_print
    print('SIRALAMA ${[for (final p in r.ranking()) '${p.nick}:${p.score}']}');
    await Future<void>.delayed(const Duration(seconds: 12));
    await srv.stop();
  });
}
