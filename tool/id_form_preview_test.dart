// Kimlik bilgili optik form önizlemesi: flutter test tool/id_form_preview_test.dart
// Çıktı: build/id_form/*.pdf
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:netice/core/models.dart';
import 'package:netice/reports/pdf_documents.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('kimlik bilgili formlar', (t) async {
    await t.runAsync(() async {
      Directory('build/id_form').createSync(recursive: true);
      const school = SchoolInfo(name: 'Örnek Anadolu Lisesi', subject: 'Matematik', titleSystem: 'tr');
      const st = Student(
          id: 's', firstName: 'Ayşe Nur', lastName: 'Öztürk', number: '1042', className: '9-B', nationalId: '12345678901');
      Exam exam(int q, IdFields ids) => Exam.fromKeyString(id: 'idform', name: '1. Dönem 1. Yazılı', className: '9-B', key: 'ABCDE' * (q ~/ 5))
          .copyWith(numberDigits: 10, idFields: ids);
      const all = IdFields(name: true, group: true, idDigits: 11, letters: IdFields.turkishLetters);
      final cases = {
        '1_yalniz_numara': exam(40, IdFields.none),
        '2_sinif_ve_kimlik': exam(50, const IdFields(group: true, idDigits: 11)),
        '3_tum_bilgiler': exam(40, all),
      };
      for (final e in cases.entries) {
        File('build/id_form/${e.key}.pdf').writeAsBytesSync(await buildFormsPdf(e.value, const [], school: school));
      }
      File('build/id_form/4_tum_bilgiler_isimli.pdf').writeAsBytesSync(await buildFormsPdf(cases['3_tum_bilgiler']!, [st], school: school));
      const compact = IdFields(name: true, group: true, idDigits: 11, letters: IdFields.turkishLetters, compact: true);
      File('build/id_form/6_100_soru_ad_soyadli.pdf').writeAsBytesSync(await buildFormsPdf(exam(100, compact), const [], school: school));
      File('build/id_form/7_100_soru_ad_soyadli_isimli.pdf').writeAsBytesSync(await buildFormsPdf(exam(100, compact), [st], school: school));
      File('build/id_form/5_polis_akademisi.pdf').writeAsBytesSync(await buildFormsPdf(exam(60, all), const [],
          school: const SchoolInfo(name: 'Polis Akademisi', type: InstitutionType.police, titleSystem: 'tr')));
      // Yabancı öğrenciler: T.C./yabancı kimlik no, pasaport (harfli) ve ülke biçimleri.
      const mixed = IdFields(name: true, group: true, idDigits: 11, letters: IdFields.turkishLetters, idKind: IdFields.mixed);
      File('build/id_form/8_tc_yabanci_kimlik.pdf').writeAsBytesSync(await buildFormsPdf(exam(40, mixed), const [], school: school));
      const passport = IdFields(group: true, idDigits: 9, idKind: IdFields.passport);
      File('build/id_form/9_pasaport.pdf').writeAsBytesSync(await buildFormsPdf(exam(60, passport), const [], school: school));
      const foreign = Student(
          id: 'f', firstName: 'Omar', lastName: 'Haddad', number: '1077', className: '9-B', nationalId: 'N8812345');
      File('build/id_form/10_pasaport_isimli.pdf').writeAsBytesSync(await buildFormsPdf(
          exam(100, passport.copyWith(name: true, letters: IdFields.turkishLetters, compact: true)), [foreign], school: school));
      for (final c in ['sy', 'ir', 'mx']) {
        final ids = const IdFields(group: true).withPreset(IdPreset.byCode(c)!);
        File('build/id_form/11_ulke_$c.pdf').writeAsBytesSync(await buildFormsPdf(exam(40, ids), const [], school: school));
      }
    });
  });
}
