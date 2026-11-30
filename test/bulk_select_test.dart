import 'package:flutter_test/flutter_test.dart';
import 'package:netice/bank/bank_models.dart';
import 'package:netice/bank/bank_store.dart';
import 'package:netice/core/models.dart';
import 'package:netice/core/store.dart';
import 'package:netice/omr/omr_reader.dart';
import 'package:netice/omr/template.dart';
import 'package:netice/ui/select_delete.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  Exam exam(String id) => Exam.fromKeyString(id: id, name: 'Sınav $id', className: '9-A', key: 'ABCDEABCDE');
  AppStore store() => AppStore()
    ..exams.addAll([exam('e1'), exam('e2')])
    ..students.addAll(const [
      Student(id: 's1', firstName: 'Ada', lastName: 'Er', number: '101', className: '9-A'),
      Student(id: 's2', firstName: 'Can', lastName: 'Su', number: '102', className: '9-A'),
      Student(id: 's3', firstName: 'Ece', lastName: 'Ay', number: '103', className: '9-A'),
    ]);

  OmrResult read(String number) => OmrResult(
        questions: [for (final c in 'ABCDEABCDE'.split('')) OmrQuestion(Answer(MarkState.filled, {c.codeUnitAt(0) - 65}), const [])],
        studentNumber: number,
        numberPattern: number,
        markers: const [],
      );

  group('MultiSelect', () {
    test('uzun basma seçim modunu açar, son öğe bırakılınca kapanır', () {
      final sel = MultiSelect<String>();
      sel.longPress('a');
      expect(sel.active, isTrue);
      expect(sel.picked, {'a'});
      sel.toggle('a');
      expect(sel.isEmpty, isTrue);
      sel.end();
      expect(sel.active, isFalse);
    });

    test('Shift aralığı çapadan itibaren seçer', () {
      final sel = MultiSelect<String>();
      const order = ['a', 'b', 'c', 'd', 'e'];
      sel.toggle('b');
      sel.range(order, 'd');
      expect(sel.picked, {'b', 'c', 'd'});
      sel.range(order, 'a');
      expect(sel.picked, {'a', 'b', 'c', 'd'});
    });

    test('Tümünü seç / Seçimi kaldır ve silinenlerin ayıklanması', () {
      final sel = MultiSelect<String>()..start();
      sel.toggleAll(['a', 'b']);
      expect(sel.allOf(['a', 'b']), isTrue);
      sel.toggleAll(['a', 'b']);
      expect(sel.isEmpty, isTrue);
      sel.selectAll(['a', 'b', 'c']);
      sel.prune(['a', 'c']);
      expect(sel.picked, {'a', 'c'});
    });

    test('seçim modunda dokunma seçer, değilken açar', () {
      final sel = MultiSelect<String>();
      var opened = 0;
      sel.tap('a', const ['a', 'b'], () => opened++);
      expect(opened, 1);
      sel.start();
      sel.tap('b', const ['a', 'b'], () => opened++);
      expect(opened, 1);
      expect(sel.picked, {'b'});
    });
  });

  test('öğrenciler toplu silinir; kâğıtlar eşleşmeyen kalır, geri alınca yerine döner', () {
    final s = store();
    s.addScan(s.exams.first, read('000101'));
    final removed = s.removeStudents(['s1', 's3']);
    expect(s.students.map((x) => x.id), ['s2']);
    expect(s.sheetsOf('e1').length, 1);
    expect(s.studentById[s.sheetsOf('e1').first.studentId], isNull);
    s.restoreStudents(removed);
    expect(s.students.map((x) => x.id), ['s1', 's2', 's3']);
    expect(s.studentById[s.sheetsOf('e1').first.studentId]?.id, 's1');
  });

  test('okunan kâğıtlar toplu silinir ve geri alınır', () {
    final s = store();
    final e1 = s.exams.first;
    final a = s.addScan(e1, read('000101'));
    final b = s.addScan(e1, read('000102'));
    s.addScan(e1, read('000103'));
    final removed = s.removeSheets([a, b]);
    expect(s.sheetsOf('e1').map((x) => x.studentId), ['s3']);
    expect(s.students.length, 3);
    s.restoreSheets(removed);
    expect(s.sheetsOf('e1').map((x) => x.studentId), ['s1', 's2', 's3']);
    s.restoreSheets(removed); // iki kez eklenmez
    expect(s.sheetsOf('e1').length, 3);
  });

  test('şablonlar toplu silinir; sınavlar Netice formuna döner, geri alınca bağlanır', () {
    final s = store();
    const t = FormTemplate(id: 't1', name: 'Yayınevi');
    s.saveTemplate(t);
    s.upsertExam(s.exams.first.copyWith(templateId: 't1'));
    final removed = s.removeTemplates(['t1']);
    expect(s.templates, isEmpty);
    expect(s.examById('e1')!.templateId, isNull);
    s.restoreTemplates(removed);
    expect(s.templates.map((x) => x.id), ['t1']);
    expect(s.examById('e1')!.templateId, 't1');
  });

  test('kazanım listeleri toplu silinir ve geri alınır', () {
    final bank = BankStore.forTest();
    for (final id in ['o1', 'o2', 'o3']) {
      bank.upsertOutcomeList(OutcomeList(id: id, name: id, items: const [], created: DateTime(2026)));
    }
    final removed = bank.removeOutcomeLists(['o1', 'o3']);
    expect(bank.outcomeLists.map((l) => l.id), ['o2']);
    bank.restoreOutcomeLists(removed);
    expect(bank.outcomeLists.map((l) => l.id), ['o1', 'o2', 'o3']);
  });
}
