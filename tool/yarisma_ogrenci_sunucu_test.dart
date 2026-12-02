// Öğrenci yarışmasının tarayıcı sayfasını denemek için örnek sunucu:
//   flutter test tool/yarisma_ogrenci_sunucu_test.dart
// build/race_demo/port dosyasına kapıyı yazar; build/race_demo/start
// oluşunca yarışma başlar, build/race_demo/stop oluşunca kapanır.
// Oda kodu 615204; 12 hayalî arkadaş katılmış ve cevaplamaya başlamıştır.
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:netice/bank/bank_store.dart';
import 'package:netice/bank/online_items.dart';
import 'package:netice/core/online_exam.dart';
import 'package:netice/core/online_exam_server.dart';

import 'yarisma_onizleme_test.dart' show raceNames, seedRaceBank;

void main() {
  test('örnek yarışma sunucusu', timeout: const Timeout(Duration(minutes: 30)), () async {
    final b = BankStore.instance;
    await b.load(dir: Directory.systemTemp.createTempSync('race_demo'));
    final ids = seedRaceBank(b);
    final (exam, items) = buildStudyRace([for (final id in ids) b.questionById(id)!], b, name: 'Biyoloji · Hücre ve organeller');
    final s = OnlineExamSession(
      exam: exam,
      students: const [],
      items: items,
      race: true,
      settings: OnlineExamSettings.race.copyWith(shuffleQuestions: false, shuffleChoices: false),
      roomCode: '615204',
    );
    for (var i = 0; i < 12; i++) {
      s.join(code: '615204', number: '', device: 'bot$i', name: raceNames[i]);
    }
    final server = OnlineExamServer(s, image: b.imageBytes);
    await server.start();
    final dir = Directory('build/race_demo')..createSync(recursive: true);
    for (final n in ['stop', 'start']) {
      final f = File('${dir.path}/$n');
      if (f.existsSync()) f.deleteSync();
    }
    File('${dir.path}/port').writeAsStringSync('${server.port}');
    final rnd = math.Random(3);
    while (!File('${dir.path}/stop').existsSync()) {
      if (!s.started && File('${dir.path}/start').existsSync()) {
        s.start();
        // Hayalî arkadaşlar birkaç soruyu cevaplamış olsun.
        for (final seat in s.seats.values.where((x) => x.device!.startsWith('bot'))) {
          final n = 2 + rnd.nextInt(6);
          for (var v = 0; v < n; v++) {
            final m = seat.order[v];
            if (items[m].open) continue;
            final right = exam.questions[m].correct.first;
            s.answer(seat.token, v, [rnd.nextInt(3) > 0 ? right : (right + 1) % items[m].choiceCount]);
          }
          seat.lastSeen = DateTime.now();
        }
      }
      s.tick();
      await Future<void>.delayed(const Duration(milliseconds: 300));
    }
    await server.stop();
  });
}
