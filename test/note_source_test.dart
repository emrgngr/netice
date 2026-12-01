import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:netice/bank/ai_questions.dart';
import 'package:netice/bank/bank_models.dart';
import 'package:netice/bank/bank_store.dart';
import 'package:netice/bank/booklet_builder.dart';
import 'package:netice/bank/note_source.dart';
import 'package:netice/core/models.dart';
import 'package:netice/reports/booklet_docx.dart';
import 'package:netice/reports/booklet_pdf.dart';

final _t = DateTime(2026, 12, 1);

BankNote fizikNotu() => BankNote(
  id: 'n1',
  subject: 'Fizik',
  topic: 'Kuvvet ve hareket',
  title: 'Newton notlarım',
  body: '''1. EYLEMSİZLİK
Bir cisme net kuvvet etki etmiyorsa cisim duruyorsa durmaya, hareket ediyorsa sabit hızla hareketine devam eder. Buna eylemsizlik denir.

2. Newton'un İkinci Yasası
Net kuvvet, kütle ile ivmenin çarpımına eşittir: F = m·a. Kuvvetin birimi Newton'dur.

3. ETKİ-TEPKİ
Her etkiye eşit büyüklükte ve zıt yönde bir tepki vardır.''',
  created: _t,
  updated: _t,
);

BankQuestion soru(String text, List<String> choices, int correct) =>
    BankQuestion(id: 'q', text: text, choices: choices, correct: {correct}, created: _t, updated: _t);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('yapay zekânın verdiği cümle notta bulunur, bölüm başlığı nottan alınır', () {
    final n = fizikNotu();
    final q = soru('F = m·a bağıntısında a neyi gösterir?', ['ivme', 'hız', 'kütle', 'yol'], 0);
    // Boşluk ve büyük/küçük harf farkı önemsenmez.
    final s = locateInNote(n, q, hintQuote: 'net kuvvet,  kütle ile ivmenin çarpımına eşittir', hintSection: 'yanlış başlık');
    expect(s.section, "2. Newton'un İkinci Yasası");
    expect(s.quote, 'net kuvvet, kütle ile ivmenin çarpımına eşittir');
  });

  test('cümle verilmezse soruyla en çok örtüşen cümle seçilir', () {
    final n = fizikNotu();
    final q = soru('Her etkiye karşı oluşan tepki için hangisi doğrudur?', ['eşit büyüklükte ve zıt yönlüdür', 'daha büyüktür', 'aynı yönlüdür', 'yoktur'], 0);
    final s = locateInNote(n, q);
    expect(s.section, '3. ETKİ-TEPKİ');
    expect(s.quote, contains('zıt yönde bir tepki'));

    final q2 = soru('Duran bir cisme net kuvvet etki etmezse ne olur?', ['durmaya devam eder', 'hızlanır', 'yavaşlar', 'döner'], 0);
    expect(locateInNote(n, q2).section, '1. EYLEMSİZLİK');
  });

  test('nottan üretilen soruya not, bölüm, cümle ve görsel yazılır', () async {
    final dir = await Directory.systemTemp.createTemp('kaynak');
    final store = BankStore.forTest();
    final r = parseAiResponse(
      {
        'questions': [
          {
            'text': 'Kuvvetin birimi nedir?',
            'choices': ['Newton', 'Joule', 'Watt', 'Pascal', 'Volt'],
            'correct': 0,
            'difficulty': 'easy',
            'solution': 'F = m·a',
            'source_quote': "Kuvvetin birimi Newton'dur.",
            'source_section': '',
            'source_image': 0,
          },
          {
            'text': 'Eski sunucudan gelen soru: net kuvvet neye eşittir?',
            'choices': ['kütle ile ivmenin çarpımına', 'hıza', 'yola', 'zamana', 'ağırlığa'],
            'correct': 0,
            'difficulty': 'easy',
            'solution': '',
          },
        ],
        'problem': '',
      },
      fizikNotu(),
      store,
    );
    final a = r.questions[0], b = r.questions[1];
    expect(a.noteId, 'n1');
    expect(a.source, 'Newton notlarım');
    expect(a.sourceSection, "2. Newton'un İkinci Yasası");
    expect(a.sourceQuote, "Kuvvetin birimi Newton'dur.");
    // Sunucu kaynak vermese de cihazda bulunur.
    expect(b.sourceSection, "2. Newton'un İkinci Yasası");
    expect(b.sourceQuote, contains('kütle ile ivmenin çarpımına'));

    // Kaydedip okununca kaybolmaz.
    final back = BankQuestion.fromJson(a.toJson());
    expect(back.noteId, 'n1');
    expect(back.sourceQuote, a.sourceQuote);
    expect(back.sourceSection, a.sourceSection);

    // Ayrıntı seviyeleri.
    expect(a.sourceLabel(KeySource.off), '');
    expect(a.sourceLabel(KeySource.note), 'Newton notlarım');
    expect(a.sourceLabel(KeySource.section), "Newton notlarım › 2. Newton'un İkinci Yasası");
    expect(a.sourceLabel(KeySource.quote), "Newton notlarım › 2. Newton'un İkinci Yasası: “Kuvvetin birimi Newton'dur.”");
    await dir.delete(recursive: true);
  });

  test('görselden üretilen soruda görsel sırası yazılır, tahmini cümle yazılmaz', () {
    final n = fizikNotu().copyWith(imageIds: ['g1', 'g2']);
    final q = withNoteSource(soru('Grafikte ivme kaçtır?', ['1', '2', '3', '4'], 1), n, image: 2);
    expect(q.sourceImage, 2);
    expect(q.sourceQuote, '');
    expect(q.sourceLabel(KeySource.section), contains('2. görsel'));
  });

  test('ayar kaydedilir; eski kitapçıklarda kaynak tam gösterilir', () {
    const o = BookletOptions(keySource: KeySource.section);
    expect(BookletOptions.fromJson(o.toJson()).keySource, KeySource.section);
    expect(BookletOptions.fromJson(const {}).keySource, KeySource.quote);
  });

  testWidgets('cevap anahtarı ve Word çıktısı kaynakla üretilir', (tester) async {
    await tester.runAsync(() async {
      final n = fizikNotu();
      final qs = [
        for (var i = 0; i < 6; i++)
          withNoteSource(
            BankQuestion(
              id: 'q$i',
              subject: 'Fizik',
              text: 'Soru $i: net kuvvet neye eşittir?',
              choices: ['kütle ile ivmenin çarpımına', 'hıza', 'yola', 'zamana'],
              correct: {0},
              created: _t,
              updated: _t,
            ),
            n,
          ),
        BankQuestion(id: 'o', type: QuestionType.open, text: 'Eylemsizliği açıklayınız.', answerText: 'Cisim durumunu korur.', created: _t, updated: _t),
      ];
      for (final ks in KeySource.values) {
        final plan = BookletPlan.build(qs, BookletOptions(title: 'Kaynak', bookletCount: 2, keySource: ks));
        final pdf = await buildBookletPdf(plan, school: const SchoolInfo(), image: (_) => null, parts: const BookletPdfParts(answerKey: true, solutions: true));
        expect(pdf.length, greaterThan(5000));
        final docx = buildBookletDocx(plan, school: const SchoolInfo(), image: (_) => null);
        expect(docx.length, greaterThan(1000));
        if (ks == KeySource.quote) {
          Directory('build/bank').createSync(recursive: true);
          File('build/bank/kaynakli_cevap_anahtari.pdf').writeAsBytesSync(pdf);
        }
      }
    });
  });
}
