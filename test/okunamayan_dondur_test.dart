import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:netice/core/models.dart';
import 'package:netice/core/store.dart';
import 'package:netice/omr/form_raster.dart';
import 'package:netice/ui/unread_scans.dart';

/// Okunamayan kâğıdı elle döndürüp yeniden okuma: görüntü kalıcı olarak
/// döner, kâğıt okunursa sınava eklenir ve listeden çıkar.
void main() {
  test('döndür ve oku: görüntü döner, kâğıt öğrenciye eklenir', () async {
    final s = AppStore();
    await s.load(dir: Directory.systemTemp.createTempSync('okunamayan_dondur'));
    s.exams.clear();
    s.students.clear();
    s.sheets.clear();
    s.unreadScans.clear();
    final exam = Exam.fromKeyString(id: 'e', name: 'Fizik', className: '9-A', key: 'ABCDEABCDEABCDEABCDE');
    s.exams.add(exam);
    final st = Student(id: 'a', firstName: 'Ayşe', lastName: 'Kaya', number: '1042', className: '9-A');
    s.students.add(st);

    final form = FormRaster(layoutFor(exam)).render(
      answers: {for (var q = 0; q < 20; q++) q: [q % 5]},
      studentNumber: '1042'.padRight(exam.numberDigits, ' ').replaceAll(' ', ''),
    );
    // Yan taranmış sayfa (90°).
    final side = img.copyRotate(form, angle: 90);
    final jpeg = Uint8List.fromList(img.encodeJpg(side, quality: 80));
    final u = await s.addUnreadScan('e', 'tarama.pdf · s.4', 'Kâğıdın dört köşesindeki siyah kareler bulunamadı.', jpeg: jpeg);
    final before = s.unreadImageFile(u)!.path;

    final (info, error) = await retryUnread(s, u, turns: 3);
    expect(error, isNull);
    expect(info, isNotNull);
    expect(s.unreadScans, isEmpty);
    expect(File(before).existsSync(), isFalse);
    final sheet = s.sheets.single;
    expect(sheet.studentId, 'a');
    for (var q = 0; q < 20; q++) {
      expect(sheet.answers[q].marked, {q % 5}, reason: 'soru ${q + 1}');
    }
  });

  test('okunamayan görüntü döndürülünce yeni dosyaya yazılır', () async {
    final s = AppStore();
    await s.load(dir: Directory.systemTemp.createTempSync('okunamayan_dondur2'));
    s.exams
      ..clear()
      ..add(Exam.fromKeyString(id: 'e', name: 'Fizik', className: '9-A', key: 'ABCDE'));
    s.unreadScans.clear();
    // Okunamayan (boş) sayfa: döndürülür ama okunmaz, listede kalır.
    final blank = img.Image(width: 300, height: 200, numChannels: 3);
    img.fill(blank, color: img.ColorRgb8(250, 250, 250));
    final u = await s.addUnreadScan('e', 'x.pdf · s.1', 'Okunamadı', jpeg: Uint8List.fromList(img.encodeJpg(blank)));
    final (info, error) = await retryUnread(s, u, turns: 1);
    expect(info, isNull);
    expect(error, isNotNull);
    final live = s.unreadScans.single;
    expect(live.imageId, isNot(u.imageId));
    final im = img.decodeJpg(s.unreadImageFile(live)!.readAsBytesSync())!;
    expect((im.width, im.height), (200, 300));
  });
}
