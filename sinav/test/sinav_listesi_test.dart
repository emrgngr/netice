import 'package:flutter_test/flutter_test.dart';
import 'package:netice_sinav/core/content.dart';

void main() {
  test('her dilde üç bölüm, tüm sınavlar bir kez', () {
    for (final lang in Content.regionsOfLang.keys) {
      final s = Content.sectionsFor(lang);
      expect(s.map((x) => x.key), ['ulusal', 'uluslararasi', 'diger']);
      final ids = [for (final x in s) for (final g in x.groups) for (final e in g.exams) e.id];
      expect(ids.length, Content.exams.length, reason: lang);
      expect(ids.toSet().length, ids.length, reason: lang);
      expect(s.first.groups, isNotEmpty, reason: lang);
    }
  });

  test('seçilen dilin sınavları en başta', () {
    expect(Content.sectionsFor('tr').first.groups.first.exams.first.id, 'kpss_lisans');
    expect(Content.sectionsFor('de').first.groups.first.title, 'Almanya');
    expect(Content.sectionsFor('de')[1].groups.first.title, 'Almanca yeterlik');
    expect(Content.sectionsFor('ja')[1].groups.first.title, 'Japonca yeterlik');
    expect(Content.sectionsFor('hi').first.groups.first.exams.first.id, 'in_jee_main');
    expect(Content.sectionsFor('en')[1].groups.first.exams.first.id, 'ielts_academic');
    // Türkçe dışındaki dillerde Türkiye sınavları "Diğer ülkeler"de.
    expect(Content.sectionsFor('de')[2].groups.any((g) => g.region == 'tr'), isTrue);
  });

  test('uluslararası içerikli sınavların dersleri var', () {
    for (final id in ['ielts_academic', 'toefl_ibt', 'sat', 'gre', 'gmat', 'goethe_b2', 'testdaf']) {
      expect(Content.subjectsOf(id), isNotEmpty, reason: id);
      expect(Content.questionsOf(id).length, greaterThan(100), reason: id);
    }
  });
}
