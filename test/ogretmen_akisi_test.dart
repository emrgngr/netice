import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:netice/bank/ai_note.dart';
import 'package:netice/bank/ai_questions.dart';
import 'package:netice/bank/bank_models.dart';
import 'package:netice/bank/bank_store.dart';
import 'package:netice/bank/note_outline.dart';
import 'package:netice/bank/question_style.dart';
import 'package:netice/core/models.dart';
import 'package:netice/reports/notes_pdf.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final ref = NoteRef(
    authors: 'Yılmaz, A.',
    title: 'Fotosentez',
    publisher: 'MEB',
    year: '2024',
    url: 'https://ogmmateryal.eba.gov.tr/fotosentez',
    accessed: DateTime(2026, 12, 6),
  );

  test('kaynakça tüm atıf biçimlerinde yazılır', () {
    for (final s in CitationStyle.values) {
      final l = formatRef(ref, s, 1);
      expect(l, contains('Fotosentez'), reason: s.name);
      expect(l, contains('https://ogmmateryal.eba.gov.tr/fotosentez'), reason: s.name);
    }
    expect(formatRef(ref, CitationStyle.apa, 1), startsWith('Yılmaz, A. (2024). Fotosentez.'));
    expect(bibliography([ref], CitationStyle.ieee).single, startsWith('[1] Yılmaz'));
    expect(bibliography([ref], CitationStyle.apa).single, startsWith('[1] Yılmaz'));
    expect(copyrightLine('Ayşe Kaya', DateTime(2026)), '© 2026 Ayşe Kaya');
  });

  test('not yazarı ve kaynakçası kaydedilip okunur', () {
    final n = BankNote(id: 'n1', title: 'T', author: 'Ayşe Kaya', refs: [ref], citeStyle: CitationStyle.mla, created: DateTime(2026), updated: DateTime(2026));
    final j = jsonDecode(jsonEncode(n.toJson())) as Map<String, dynamic>;
    final m = BankNote.fromJson(j);
    expect(m.author, 'Ayşe Kaya');
    expect(m.refs.single.url, ref.url);
    expect(m.citeStyle, CitationStyle.mla);
    expect(m.searchText, contains('ayşe kaya'));
  });

  test('yapay zekâ notu bölümlere, kavramlara ve kaynakçaya çevrilir', () {
    final j = {
      'title': 'Fotosentez',
      'intro': 'Bitkiler ışığı kullanır [1].',
      'sections': [
        {'heading': '1. Fotosentez nedir?', 'body': 'Işık enerjisi kimyasal enerjiye dönüşür [1, 2].\n1. Işık soğurulur\n2. Su ayrışır'},
        {'heading': 'Etkileyen etmenler', 'body': '• Işık şiddeti\n• Sıcaklık'},
      ],
      'key_terms': [
        {'term': 'Klorofil', 'definition': 'Işığı soğuran pigment'},
      ],
      'summary': ['Glikoz üretilir'],
      'sources': [
        {'title': 'Ders kitabım', 'url': '', 'material': true},
        {'title': 'Britannica', 'url': 'https://www.britannica.com/science/photosynthesis', 'page_age': 'March 3, 2025'},
      ],
    };
    final n = parseAiNote(j, const AiNoteOptions(topic: 'Fotosentez', subject: 'Biyoloji', grade: '9'), author: 'Ayşe Kaya', now: DateTime(2026, 12, 6));
    expect(n.author, 'Ayşe Kaya');
    expect(n.refs.length, 2);
    expect(n.refs[0].kind, RefKind.material);
    expect(n.refs[1].year, '2025');
    final heads = [for (final h in noteOutline(n.body)) h.title];
    expect(heads, ['1. Fotosentez nedir', '2. Etkileyen etmenler', '3. Anahtar kavramlar', '4. Özet']);
    expect(n.body, contains('(1) Işık soğurulur'));
  });

  test('not isteği: tür, uzunluk, kaynaklar ve tarz gönderilir', () {
    final b = aiNoteRequestBody(const AiNoteOptions(
      topic: 'Kuvvet',
      kind: AiNoteKind.lessonPlan,
      length: AiNoteLength.veryLong,
      extras: {'glossary', 'check'},
      web: false,
      styleDescription: 'Kısa',
      materials: [AiNoteMaterial('Kitap', 'Kuvvet bir etkidir.')],
    ));
    expect(b['mode'], 'note');
    expect(b['kind'], 'lesson_plan');
    expect(b['length'], 'very_long');
    expect(b['extras'], ['glossary', 'check']);
    expect(b['web'], false);
    expect((b['materials'] as List).single['title'], 'Kitap');
    expect((b['custom_style'] as Map)['description'], 'Kısa');
  });

  test('soru tarzı isteğe eklenir; şekil ve düşünme düzeyi okunur', () async {
    final dir = await Directory.systemTemp.createTemp('akis');
    final store = BankStore.forTest();
    await store.load(dir: dir);
    final note = BankNote(id: 'n', subject: 'Matematik', topic: 'Üçgen', body: 'Üçgenin iç açıları toplamı 180 derecedir. ' * 3, created: DateTime(2026), updated: DateTime(2026));
    final my = MyStyle(id: 's', name: 'Benim', description: 'Kısa kök', examples: '1) Örnek', created: DateTime(2026));
    final style = QuestionStyle(style: 'lgs', myStyle: my, formats: {'premise'}, cognitive: {CognitiveLevel.apply}, focus: 'açılar', sections: ['Üçgen'], figures: true);
    final body = aiRequestBody(note, AiOptions(count: 2, choices: 4, style: style));
    expect(body['style'], 'lgs');
    expect(body['formats'], ['premise']);
    expect(body['cognitive'], ['apply']);
    expect(body['figures'], true);
    expect(body['focus'], 'açılar');
    expect((body['custom_style'] as Map)['name'], 'Benim');

    final r = parseAiResponse({
      'questions': [
        {
          'type': 'multiple',
          'text': 'Şekildeki üçgende x kaçtır?',
          'choices': ['30', '40', '50', '60'],
          'correct': 2,
          'cognitive': 'apply',
          'figure_svg': '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 200 100"><polygon points="10,90 190,90 100,10"/></svg>',
        },
      ],
    }, note, store);
    expect(r.questions.single.cognitive, CognitiveLevel.apply);
    expect(r.figures.length, 1);
  });

  test('Tarzlarım bankada saklanır', () async {
    final dir = await Directory.systemTemp.createTemp('tarz');
    final b = BankStore.forTest();
    await b.load(dir: dir);
    b.upsertStyle(MyStyle(id: 's1', name: 'Deneme tarzım', examples: '1) ...', choices: 4, formats: const ['context'], figures: true, created: DateTime(2026)));
    await b.save();
    final c = BankStore.forTest();
    await c.load(dir: dir);
    expect(c.myStyles.single.name, 'Deneme tarzım');
    expect(c.myStyles.single.choices, 4);
    expect(c.myStyles.single.figures, isTrue);
  });

  test('hazır tarzların hepsinin adı var, öneriler listede', () {
    for (final s in examStyles) {
      expect(s.label.trim(), isNotEmpty, reason: s.key);
    }
    for (final lang in ['tr', 'en', 'de', 'ar', 'zh', 'ko', 'hi', 'pt', 'ru', 'az', 'ja', 'id', 'fr', 'it', 'es']) {
      for (final k in suggestedStyles(lang)) {
        expect(examStyles.any((s) => s.key == k), isTrue, reason: '$lang $k');
      }
    }
  });

  test('yazılan not sunucudan alınır, hak düşer', () async {
    final dir = await Directory.systemTemp.createTemp('ainote');
    final usage = AiUsage.forTest();
    await usage.load(dir: dir);
    final client = MockClient((req) async {
      final b = jsonDecode(req.body) as Map;
      expect(b['mode'], 'note');
      return http.Response(
          jsonEncode({
            'title': 'Kuvvet',
            'intro': '',
            'sections': [
              {'heading': 'Kuvvet nedir', 'body': 'İtme ya da çekme [1].'},
            ],
            'key_terms': [],
            'summary': [],
            'sources': [
              {'title': 'Kaynak', 'url': 'https://example.org/a'},
            ],
            'web': true,
            'cost': 5,
            'used': 5,
          }),
          200,
          headers: {'content-type': 'application/json; charset=utf-8'});
    });
    final r = await writeAiNote(const AiNoteOptions(topic: 'Kuvvet'), author: 'Ali', usage: usage, tier: AiTier.ai, client: client, url: 'https://x');
    expect(r.web, isTrue);
    expect(r.note.refs.single.url, 'https://example.org/a');
    expect(usage.usedThisMonth(), 5);
  });

  test('tek notun belge PDF\'i: hazırlayan ve kaynakça', () async {
    final n = BankNote(
      id: 'n',
      title: 'Fotosentez',
      author: 'Ayşe Kaya',
      body: '1. Giriş\nBitkiler ışık kullanır [1].\n\n2. Etmenler\n• Işık\n• Su',
      refs: [ref],
      created: DateTime(2026),
      updated: DateTime(2026),
    );
    final pdf = await buildNoteDocumentPdf(note: n, school: const SchoolInfo(), image: (_) => null);
    expect(pdf.length, greaterThan(1000));
  });
}
