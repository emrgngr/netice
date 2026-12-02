// Ekrandan sınavın öğrenci sayfasını tarayıcıda denemek için örnek sunucu:
//   flutter test tool/online_sinav_ogrenci_sunucu_test.dart
// build/online_demo/port dosyasına kapıyı yazar; build/online_demo/stop
// dosyası oluşunca kapanır. Oda kodu 482913, numaralar 12 ve 34.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:netice/core/models.dart';
import 'package:netice/core/online_exam.dart';
import 'package:netice/core/online_exam_server.dart';

void main() {
  test('örnek sunucu', timeout: const Timeout(Duration(minutes: 30)), () async {
    const qs = [
      ('Bir cisim 4 saniyede 20 metre yol alıyor. Cismin ortalama sürati kaç m/s\'dir?', ['2', '4', '5', '10'], 2),
      ('Aşağıdakilerden hangisi skaler bir büyüklüktür?', ['Hız', 'Kuvvet', 'Kütle', 'İvme'], 2),
      ('Sürtünmesiz yatay düzlemde duran 2 kg kütleli cisme 10 N kuvvet uygulanıyor. Cismin ivmesi kaç m/s²\'dir?', ['2', '5', '10', '20'], 1),
      ('Suyun kaldırma kuvveti hangisine bağlı değildir?', ['Batan hacim', 'Sıvının yoğunluğu', 'Yer çekimi ivmesi', 'Cismin kütlesi'], 3),
      ('Işık havadan suya geçerken aşağıdakilerden hangisi değişmez?', ['Hızı', 'Dalga boyu', 'Frekansı', 'Doğrultusu'], 2),
    ];
    final exam = Exam(
      id: 'demo',
      name: 'Fizik 1. Yazılı',
      className: '9-A',
      date: DateTime(2026, 12, 2),
      choiceCount: 4,
      questions: [for (var i = 0; i < qs.length; i++) Question(no: i + 1, correct: {qs[i].$3})],
    );
    final s = OnlineExamSession(
      exam: exam,
      students: const [
        Student(id: 'a', firstName: 'Ayşe', lastName: 'Kaya', number: '12', className: '9-A'),
        Student(id: 'b', firstName: 'Mehmet', lastName: 'Demir', number: '34', className: '9-A'),
      ],
      items: [
        for (var i = 0; i < qs.length; i++) OnlineItem(master: i, text: qs[i].$1, choices: qs[i].$2, choiceCount: 4, section: 'Fizik'),
      ],
      settings: OnlineExamSettings(
        minutes: 40,
        result: OnlineResultView.byName(Platform.environment['RESULT'] ?? 'scoreAndKey'),
        shuffleQuestions: false,
      ),
      teacher: 'Emine Öğretmen',
      roomCode: '482913',
    );
    final server = OnlineExamServer(s, image: (_) => null);
    await server.start();
    final dir = Directory('build/online_demo')..createSync(recursive: true);
    for (final n in ['stop', 'start']) {
      final f = File('${dir.path}/$n');
      if (f.existsSync()) f.deleteSync();
    }
    File('${dir.path}/port').writeAsStringSync('${server.port}');
    // "start" dosyası oluşunca sınav başlar, "stop" oluşunca sunucu kapanır.
    while (!File('${dir.path}/stop').existsSync()) {
      if (!s.started && File('${dir.path}/start').existsSync()) s.start();
      s.tick();
      await Future<void>.delayed(const Duration(milliseconds: 300));
    }
    await server.stop();
  });
}
