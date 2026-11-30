import 'package:flutter_test/flutter_test.dart';
import 'package:netice/bank/bank_models.dart';
import 'package:netice/bank/bank_store.dart';

BankQuestion q(String id, {String subject = 'Fizik', String topic = 'Kuvvet', Difficulty d = Difficulty.medium}) => BankQuestion(
      id: id,
      subject: subject,
      topic: topic,
      difficulty: d,
      text: 'Soru $id',
      choices: const ['A', 'B', 'C', 'D'],
      correct: const {0},
      created: DateTime(2026),
      updated: DateTime(2026),
    );

List<BankQuestion> pool(String subject, int each) => [
      for (final d in Difficulty.values)
        for (var i = 0; i < each; i++) q('$subject-${d.name}-$i', subject: subject, topic: 'T${i % 2}', d: d),
    ];

void main() {
  test('yüzde oranı soru sayısına tam bölünür (toplam hep soru sayısı)', () {
    expect(BankStore.apportion(25, [30, 50, 20]), [8, 12, 5]);
    expect(BankStore.apportion(7, [34, 33, 33]).fold(0, (a, b) => a + b), 7);
    expect(BankStore.apportion(10, [0, 0, 0]).fold(0, (a, b) => a + b), 10);
    expect(BankStore.apportion(100, [40, 40, 40]), [34, 33, 33]);
  });

  test('otomatik seçim girilen yüzdeye uyar: %20 kolay, %30 orta, %50 zor', () {
    final r = BankStore.autoPick(pool('Fizik', 20), const AutoPick(count: 20, easyPct: 20, mediumPct: 30, hardPct: 50));
    expect(r.where((x) => x.difficulty == Difficulty.easy).length, 4);
    expect(r.where((x) => x.difficulty == Difficulty.medium).length, 6);
    expect(r.where((x) => x.difficulty == Difficulty.hard).length, 10);
  });

  test('birden fazla ders: her dersten istenen sayıda, aynı zorluk oranıyla', () {
    final all = [...pool('Fizik', 10), ...pool('Kimya', 10), ...pool('Biyoloji', 10)];
    final r = BankStore.autoPickBySubject(
      all,
      const AutoPick(count: 0, easyPct: 30, mediumPct: 50, hardPct: 20),
      {'Fizik': 10, 'Kimya': 6, 'Biyoloji': 0},
    );
    expect(r.where((x) => x.subject == 'Fizik').length, 10);
    expect(r.where((x) => x.subject == 'Kimya').length, 6);
    expect(r.where((x) => x.subject == 'Biyoloji'), isEmpty);
    final fizik = r.where((x) => x.subject == 'Fizik');
    expect(fizik.where((x) => x.difficulty == Difficulty.easy).length, 3);
    expect(fizik.where((x) => x.difficulty == Difficulty.medium).length, 5);
    expect(fizik.where((x) => x.difficulty == Difficulty.hard).length, 2);
    // Dersler karışmaz: önce Fizik, sonra Kimya.
    expect(r.indexWhere((x) => x.subject == 'Kimya'), 10);
    expect(r.map((x) => x.id).toSet().length, r.length);
  });

  test('birden fazla ders: her derse ayrı zorluk oranı', () {
    final all = [...pool('Fizik', 10), ...pool('Kimya', 10)];
    final r = BankStore.autoPickBySubject(
      all,
      const AutoPick(count: 0, easyPct: 30, mediumPct: 50, hardPct: 20),
      {'Fizik': 10, 'Kimya': 10},
      pcts: {'Kimya': (10, 20, 70)},
    );
    int n(String s, Difficulty d) => r.where((x) => x.subject == s && x.difficulty == d).length;
    // Fizik genel oranla, Kimya kendi oranıyla.
    expect([n('Fizik', Difficulty.easy), n('Fizik', Difficulty.medium), n('Fizik', Difficulty.hard)], [3, 5, 2]);
    expect([n('Kimya', Difficulty.easy), n('Kimya', Difficulty.medium), n('Kimya', Difficulty.hard)], [1, 2, 7]);
  });

  test('ders notunun konusundaki sorular bulunur', () {
    final b = BankStore.forTest();
    b.addQuestions([q('a', topic: 'Kuvvet'), q('b', topic: 'Enerji'), q('c', subject: 'Kimya', topic: 'Kuvvet'), q('d', subject: 'Tarih', topic: 'Osmanlı')]);
    final kuvvet = b.newNote().copyWith(subject: 'Fizik', topic: 'kuvvet ');
    expect(b.questionsForNotes([kuvvet]).map((x) => x.id), ['a']);
    // Konusu boş not, dersin tüm sorularını getirir.
    final tarih = b.newNote().copyWith(subject: 'Tarih');
    expect(b.questionsForNotes([kuvvet, tarih]).map((x) => x.id), ['a', 'd']);
  });

  test('kitapçığa eklenen notlar kaydedilir ve geri okunur', () {
    const o = BookletOptions(noteIds: ['n1', 'n2']);
    final back = BookletOptions.fromJson(o.toJson());
    expect(back.noteIds, ['n1', 'n2']);
    expect(BookletOptions.fromJson(const BookletOptions().toJson()).noteIds, isEmpty);
  });
}
