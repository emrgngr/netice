// Üçüncü uygulama (Netice Kolluk) derlemesi. Kolluk derlemesiyle çalıştırın:
//   flutter test test/kolluk_uygulama_test.dart --dart-define=NETICE_APP=kolluk
// Seçeneksiz çalışınca Netice Sınav'ın değişmediğini denetler.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:netice_sinav/core/content.dart';
import 'package:netice_sinav/core/flavor.dart';
import 'package:netice_sinav/core/pro.dart';
import 'package:netice_sinav/l10n/l10n.dart';

void main() {
  test('Netice Kolluk derleme betiği kolluk sınavlarının tüm derslerini bulur', () {
    final r = Process.runSync('python3', ['tool/kolluk/kimlik.py', '--denetle']);
    expect(r.exitCode, 0, reason: '${r.stdout}${r.stderr}');
  }, skip: Platform.isWindows);

  if (AppFlavor.kolluk) {
    test('Netice Kolluk: yalnız kolluk sınavları ve onların dersleri', () {
      expect(Content.exams, isNotEmpty);
      expect(Content.exams.every((e) => e.group == AppFlavor.kollukGroup), isTrue);
      expect(Content.exams.any((e) => e.id == AppFlavor.defaultExam), isTrue);
      final ids = {for (final e in Content.exams) ...e.subjectIds};
      expect(Content.subjects.every((s) => ids.contains(s.id)), isTrue);
      expect(Content.subjects.any((s) => s.id.startsWith('kmev_')), isTrue);
      expect(Content.subjects.any((s) => s.id == 'ielts'), isFalse);
      final secs = Content.sectionsFor('de');
      expect(secs.length, 1);
      expect(secs.single.groups.single.exams.length, Content.exams.length);
    });

    test('Netice Kolluk: ad, mağaza kimliği, Pro ürünleri', () {
      expect(AppFlavor.name, 'Netice Kolluk');
      expect(AppFlavor.storeId, 'com.netice.kolluk');
      L10n.debugSet('tr', const {});
      expect(tr('Netice Sınav resmî bir kurumla bağlantılı değildir.'), 'Netice Kolluk resmî bir kurumla bağlantılı değildir.');
      for (final p in ProPlan.values) {
        expect(p.productId, startsWith('netice_kolluk_'));
      }
    });
  } else {
    test('Netice Sınav değişmedi: tüm sınavlar, adı, Pro ürünleri', () {
      expect(Content.exams.length, Content.allExams.length);
      expect(Content.exams.any((e) => e.group != 'Güvenlik'), isTrue);
      expect(AppFlavor.name, 'Netice Sınav');
      L10n.debugSet('tr', const {});
      expect(tr('Netice Sınav'), 'Netice Sınav');
      expect(ProPlan.yearly.productId, 'netice_sinav_pro_yillik');
    });
  }
}
