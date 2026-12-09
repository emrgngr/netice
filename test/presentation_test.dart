import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:netice/bank/ai_questions.dart';
import 'package:netice/bank/bank_models.dart';
import 'package:netice/bank/bank_store.dart';
import 'package:netice/bank/presentation.dart';
import 'package:netice/l10n/l10n.dart';
import 'package:netice/reports/presentation_export.dart';

const note = '''HÜCRE ZARI
Hücre zarı hücreyi dış ortamdan ayırır. Hücre zarı seçici geçirgendir ve madde alışverişini düzenler.
Osmoz: Suyun seçici geçirgen zardan az yoğun ortamdan çok yoğun ortama geçmesidir.
• Zar fosfolipit ve proteinlerden oluşur
• Zar hücreler arası iletişimi sağlar
• Zar hücreyi korur

ORGANELLER
Mitokondri hücrenin enerji santralidir ve hücre için gerekli enerjiyi üretir. Ribozom protein sentezini yapar.
Dikkat: ribozom zarsız bir organeldir, sık karıştırılır.
İnsan vücudunda yaklaşık 37 trilyon hücre bulunur. Robert Hooke hücreyi 1665 yılında gözlemledi.
1. DNA'daki bilgi mRNA'ya kopyalanır
2. mRNA sitoplazmaya geçer
3. Ribozom mRNA'yı okur
4. Amino asitler birleşir
''';

void main() {
  setUp(() => L10n.use('tr'));

  test('vurgu: **…** parçaları ayrılır, kapanmayan ** düz kalır', () {
    expect(emphasisSpans('a **b** c'), [('a ', false), ('b', true), (' c', false)]);
    expect(emphasisSpans('**x'), [('**x', false)]);
    expect(stripEmphasis('**Mitokondri** enerji'), 'Mitokondri enerji');
  });

  test('internetsiz: başlıklardan bölüm, hap bilgi, tanım, adım, uyarı ve özet çıkar', () {
    final s = slidesFromText(note, o: const DeckOptions(count: 20));
    final kinds = s.map((x) => x.kind).toList();
    expect(kinds, contains(SlideKind.section));
    expect(kinds, contains(SlideKind.keyFact));
    expect(kinds, contains(SlideKind.definition));
    expect(kinds, contains(SlideKind.steps));
    expect(kinds, contains(SlideKind.remember));
    expect(kinds.last, SlideKind.summary);
    expect(s.firstWhere((x) => x.kind == SlideKind.section).title, 'Hücre Zarı');
    expect(s.firstWhere((x) => x.kind == SlideKind.definition).term, 'Osmoz');
    expect(s.firstWhere((x) => x.kind == SlideKind.steps).points, hasLength(4));
    // Bir cümlede en sık geçen kavram vurgulanır.
    expect(s.where((x) => x.kind == SlideKind.keyFact || x.kind == SlideKind.bullets).any((x) => x.plain != '${x.title}\n${x.text}'), isTrue);
    expect(s.any((x) => '${x.text}${x.points.join()}'.contains('**')), isTrue);
    // Az slayt istenince sınır aşılmaz (özet hariç).
    expect(slidesFromText(note, o: const DeckOptions(count: 4)).length, lessThanOrEqualTo(5));
    expect(slidesFromText(''), isEmpty);
  });

  test('sunum JSON gidip gelir ve bankaya kaydedilir', () async {
    final d = newDeck(name: 'Hücre', subtitle: '9. sınıf', content: slidesFromText(note)).copyWith(
      themeId: 'tebesir',
      accent: 0xFF2563EB,
      logo: DeckLogo.none,
      ratio: DeckRatio.standard,
      font: 'Lexend',
      numbers: false,
    );
    final back = Deck.fromJson(jsonDecode(jsonEncode(d.toJson())) as Map<String, dynamic>);
    expect(back.themeId, 'tebesir');
    expect(back.accent, 0xFF2563EB);
    expect(back.logo, DeckLogo.none);
    expect(back.ratio, DeckRatio.standard);
    expect(back.font, 'Lexend');
    expect(back.numbers, isFalse);
    expect(back.slides.length, d.slides.length);
    expect(back.slides.first.kind, SlideKind.cover);
    expect(back.slides.last.kind, SlideKind.end);

    final dir = Directory.systemTemp.createTempSync('deck');
    final b = BankStore.forTest();
    await b.load(dir: dir);
    b.upsertDeck(d);
    await b.save();
    final b2 = BankStore.forTest();
    await b2.load(dir: dir);
    expect(b2.decks.single.name, 'Hücre');
    final removed = b2.removeDecks([d.id]);
    expect(b2.decks, isEmpty);
    b2.restoreDecks(removed);
    expect(b2.deckById(d.id), isNotNull);
    await b2.wipe();
    expect(b2.decks, isEmpty);
    expect(b2.logos, isEmpty);
  });

  test('yapay zekâ isteği ve yanıtı; eski sunucu sunumu tanımazsa açık hata', () async {
    final n = BankNote(id: 'n1', title: 'Hücre', body: note, created: DateTime(2026), updated: DateTime(2026));
    final body = deckRequestBody(n, const DeckOptions(style: DeckStyle.tekrar, count: 15, questions: 3));
    expect(body['mode'], 'slides');
    expect(body['style'], 'tekrar');
    expect(body['questions'], 3);
    final usage = AiUsage.forTest();
    await usage.load(dir: Directory.systemTemp.createTempSync('ai'));
    final ok = MockClient((r) async {
      final j = jsonDecode(r.body) as Map;
      expect(j['count'], 15);
      return http.Response(
          jsonEncode({
            'title': 'Hücre',
            'subtitle': 'Tekrar',
            'slides': [
              {'type': 'key_fact', 'title': 'Hap bilgi', 'text': '**Mitokondri** enerji üretir.', 'notes': 'Sor: enerji nerede?'},
              {'type': 'question', 'text': 'Hangisi?', 'choices': ['a', 'b', 'c', 'd'], 'answer': 2},
              {'type': 'summary', 'points': ['x']},
            ],
            'problem': '',
            'cost': 1,
            'used': 1,
          }),
          200,
          headers: {'content-type': 'application/json; charset=utf-8'});
    });
    final d = await generateAiDeck(n, const DeckOptions(count: 15), usage: usage, tier: AiTier.ai, client: ok, url: 'http://x', store: BankStore.forTest());
    expect(d.slides.map((s) => s.kind), [SlideKind.keyFact, SlideKind.question, SlideKind.summary]);
    expect(d.slides[1].answer, 2);
    expect(d.slides.first.notes, 'Sor: enerji nerede?');
    final old = MockClient((_) async => http.Response(jsonEncode({'error': 'bad_count'}), 400));
    expect(
      () => generateAiDeck(n, const DeckOptions(), usage: usage, tier: AiTier.ai, client: old, url: 'http://x', store: BankStore.forTest()),
      throwsA(isA<AiException>().having((e) => e.message, 'message', contains('Başlıklardan'))),
    );
    // Sunucu hatası: hizmet hatası olarak döner (ekran internetsiz yola geçer), kod iletide görünür.
    final down = MockClient((_) async => http.Response(jsonEncode({'error': 'upstream'}), 502));
    await expectLater(
      () => generateAiDeck(n, const DeckOptions(), usage: usage, tier: AiTier.ai, client: down, url: 'http://x', store: BankStore.forTest()),
      throwsA(isA<AiServiceException>().having((e) => e.message, 'message', contains('upstream'))),
    );
    // Kota hatası hizmet hatası sayılmaz.
    final quota = MockClient((_) async => http.Response(jsonEncode({'error': 'quota', 'used': 600}), 429));
    await expectLater(
      () => generateAiDeck(n, const DeckOptions(), usage: usage, tier: AiTier.ai, client: quota, url: 'http://x', store: BankStore.forTest()),
      throwsA(isA<AiException>().having((e) => e is AiServiceException, 'service', false)),
    );
    await usage.saved;
  });

  test('PowerPoint dosyası: her slayt, görseli ve notu', () {
    final d = newDeck(name: 'Hücre & <Zar>', content: [
      const DeckSlide(kind: SlideKind.keyFact, text: 'Zar **seçici** geçirgendir', notes: 'Örnek ver'),
      const DeckSlide(kind: SlideKind.question, text: 'Hangisi?', choices: ['a', 'b'], answer: 1, explanation: 'çünkü'),
    ]);
    final png = Uint8List.fromList(base64Decode('iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mP8z8BQDwAEhQGAhKmMIQAAAABJRU5ErkJggg=='));
    final bytes = deckPptx(d, List.filled(d.visible.length, png));
    final z = ZipDecoder().decodeBytes(bytes);
    final names = z.files.map((f) => f.name).toSet();
    expect(names, containsAll(['[Content_Types].xml', 'ppt/presentation.xml', 'ppt/slides/slide4.xml', 'ppt/media/image4.png', 'ppt/notesSlides/notesSlide2.xml']));
    String read(String n) => utf8.decode(z.findFile(n)!.content as List<int>);
    expect(read('docProps/core.xml'), contains('Hücre &amp; &lt;Zar&gt;'));
    expect(read('ppt/notesSlides/notesSlide2.xml'), contains('Örnek ver'));
    expect(read('ppt/notesSlides/notesSlide3.xml'), contains('Doğru cevap: B) b'));
    expect(read('ppt/presentation.xml'), contains('cy="6858000"'));
  });

  test('Yapay zekâ metni: iki parçalı karakter ortadan bölünmez', () {
    final s = '${'a' * 9}😀b';
    expect(clipForAi(s, 10), 'a' * 9);
    expect(clipForAi(s, 11), '${'a' * 9}😀');
    expect(clipForAi('kısa', 10), 'kısa');
  });

  test('İnternetsiz sunum: sayfa üst bilgisi atılır, noktasız hap bilgiler ve alt başlıklar slayta girer', () {
    final slides = slidesFromText(_tarih, o: const DeckOptions(count: 20));
    final all = slides.map((d) => stripEmphasis(d.plain)).join('\n');
    expect(all, isNot(contains('Öğrenci ders notları')));
    expect(slides.where((d) => d.kind == SlideKind.section).map((d) => d.title), containsAll(['Uygurlar', 'Kök Türkler (Göktürkler)', 'Türk İslam Devletleri']));
    expect(all, contains('Karahanlılar'));
    expect(slides.where((d) => d.kind == SlideKind.definition).map((d) => d.term), isNot(contains('DİKKAT')));
    expect(slides.last.kind, SlideKind.summary);
    expect(slides.where((d) => d.kind != SlideKind.section && d.kind != SlideKind.summary).length, greaterThanOrEqualTo(8));
  });

  test('Yapay zekâ sunumu: cihaz kimliği yüklenmemişse istekten önce yüklenir (bad_device olmaz)', () async {
    final usage = AiUsage.forTest();
    expect(usage.device, isEmpty);
    String? sent;
    final c = MockClient((r) async {
      sent = r.headers['x-netice-device'];
      return http.Response(jsonEncode({'title': 'T', 'slides': [{'type': 'key_fact', 'text': 'Bilgi'}], 'cost': 1}), 200,
          headers: {'content-type': 'application/json; charset=utf-8'});
    });
    final n = BankNote(id: 'n', title: 'Tarih', body: 'Göktürkler Türk adını resmî devlet adı olarak kullanan ilk Türk devletidir. ' * 3, created: DateTime(2026), updated: DateTime(2026));
    await generateAiDeck(n, const DeckOptions(), usage: usage, tier: AiTier.ai, client: c, url: 'http://x', store: BankStore.forTest());
    expect(sent, matches(RegExp(r'^[a-z0-9]{24}$')));
  });
  test('İnternetsiz sunum: yıllar bölünmez, "I. Murat" kesilmez, aynı bilgi iki kez çıkmaz, uyarı slayta girer', () {
    L10n.use('tr');
    const yazili = "Osmanlı Devleti 1299 yılında Söğüt ve Domaniç çevresinde kuruldu. Kurucusu Osman Bey'dir. "
        "1326'da Bursa fethedildi ve başkent yapıldı. I. Murat döneminde Edirne alındı, 1363'te başkent oldu. "
        "Yıldırım Bayezid 1402 Ankara Savaşı'nda Timur'a yenildi. Unutma: Fetret Devri 11 yıl sürmüştür.";
    final s = slidesFromText(yazili, o: const DeckOptions(count: 12));
    // Dört yıl zaman çizelgesine dönüşür (sıralı).
    final stats = s.firstWhere((d) => d.kind == SlideKind.timeline).stats;
    expect([for (final x in stats) x.value], containsAll(['1299', '1326', '1363', '1402']));
    expect(stats.every((x) => !x.label.startsWith("'")), isTrue);
    final all = [for (final d in s) ...[d.text, ...d.points]].map(stripEmphasis).toList();
    expect(all.any((t) => t.startsWith('I. Murat döneminde')), isTrue);
    expect(all.any((t) => t.startsWith('Murat döneminde')), isFalse);
    expect(s.where((d) => d.kind == SlideKind.remember), hasLength(1));

    const pdf = 'HÜCRE ZARI\nHücre zarı hücreyi dış ortamdan ayıran, seçici geçirgen bir yapıdır.\n'
        'Osmoz: Suyun seçici geçirgen zardan az yoğun ortamdan çok yoğun ortama geçmesidir.\n'
        'MİTOKONDRİ\nMitokondri hücrenin enerji santralidir. Bir kas hücresinde 2000 kadar mitokondri bulunabilir.\n'
        'Dikkat: Mitokondri kendi DNA\'sına sahiptir.\n';
    final p = slidesFromText(pdf, o: const DeckOptions(count: 8));
    // Tanım hem "Hap bilgi" hem "Tanım" slaytında tekrarlanmaz.
    expect(p.where((d) => stripEmphasis(d.text).contains('Suyun seçici geçirgen')), hasLength(1));
    // Yer azken de "Unutma!" uyarısı atlanmaz.
    expect(p.any((d) => d.kind == SlideKind.remember), isTrue);
  });

  test('Grafik sayıları: yüzde, binlik, ondalık', () {
    expect(statNumber('%42'), 42);
    expect(statNumber('1.250 TL'), 1250);
    expect(statNumber('3,5 yıl'), 3.5);
    expect(statNumber('12 000 km'), 12000);
    expect(statNumber('2,750.5'), 2750.5);
    expect(statNumber('çok'), isNull);
  });

  test('İnternetsiz sunum: akademik dil, kavram haritası, grafik', () {
    L10n.use('tr');
    const t = 'NÜFUS\nKentsel nüfus oranı %75 düzeyindedir. Kırsal nüfus oranı %25 olarak ölçülmüştür. '
        'Genç nüfus oranı %30 civarındadır.\n'
        'Demografi: Nüfusun yapısını ve değişimini inceleyen bilim dalıdır.\n'
        'Göç: Bireylerin sürekli ya da geçici olarak yer değiştirmesidir.\n'
        'Doğurganlık: Bir kadının yaşamı boyunca doğurduğu ortalama çocuk sayısıdır.\n'
        'Dikkat: Göç ile seyahat birbirine karıştırılmamalıdır.\n';
    final a = slidesFromText(t, o: const DeckOptions(count: 10));
    expect(a.first.kind, SlideKind.conceptMap);
    expect(a.first.points.length, greaterThanOrEqualTo(3));
    final chart = a.firstWhere((d) => d.kind == SlideKind.chart);
    expect(chart.stats.map((x) => x.value), containsAll(['%75', '%25', '%30']));
    expect(a.any((d) => d.title == 'Dikkat edilmesi gereken husus'), isTrue);
    expect(a.last.title, 'Sonuç ve genel değerlendirme');
    final plain = slidesFromText(t, o: const DeckOptions(count: 10, academic: false));
    expect(plain.any((d) => d.title == 'Unutma!'), isTrue);
    expect(plain.last.title, 'Özet');
  });

  test('Sunum isteği anlatım dilini taşır; görsel slayt türleri sunucudan okunur', () {
    final n = BankNote(id: 'n', title: 'T', body: 'x', created: DateTime(2026), updated: DateTime(2026));
    expect(deckRequestBody(n, const DeckOptions())['tone'], 'academic');
    expect(deckRequestBody(n, const DeckOptions(academic: false))['tone'], 'plain');
    expect(deckRequestBody(n, const DeckOptions(kids: true))['tone'], 'plain');
    expect(SlideKind.fromWire('concept_map'), SlideKind.conceptMap);
    expect(SlideKind.fromWire('timeline'), SlideKind.timeline);
    expect(SlideKind.conceptMap.wire, 'concept_map');
  });
}

const _tarih = '''DİJİTAL KÜTÜPHANE / TÜRK TARİHİ
Öğrenci ders notları • Tarih 1
Hap Bilgiler ve Ders Notları Devletler • Kuruluş ve Yıkılış
İlk Türk Devletleri
• Asya Hun Devleti: Bilinen ilk Türk devletidir, Teoman tarafından kurulmuştur
• Mete Han döneminde onlu sistem kurulmuş, Türk ordusunun temeli atılmıştır
• Çin Seddi Hun akınlarını durdurmak için yapılmıştır
Kök Türkler (Göktürkler)
Türk adını resmi devlet adı olarak kullanan ilk Türk devleti
Orhun Yazıtları Türk tarihinin ilk yazılı belgeleri
Bumin Kağan ve İstemi Yabgu tarafından 552 yılında kuruldu
1
Öğrenci ders notları • Tarih 1
Uygurlar
Yerleşik hayata geçen ilk Türk topluluğu
Mani dinini kabul ettiler, matbaayı kullandılar
Kendilerine ait alfabeleri vardı, kütüphaneler kurdular
DİKKAT: Uygurlar Mani dinini benimseyince savaşçı özelliklerini kaybetti
Türk İslam Devletleri
Karahanlılar İslamiyeti resmi din olarak kabul eden ilk Türk devletidir
Gazneliler Hindistan'a 17 sefer düzenleyen Gazneli Mahmut ile bilinir
Büyük Selçuklu Devleti 1040 Dandanakan Savaşı ile kuruldu
2
Öğrenci ders notları • Tarih 1
Malazgirt Savaşı 1071: Alparslan Bizans'ı yendi, Anadolu'nun kapıları Türklere açıldı
Miryokefalon Savaşı 1176: Anadolu'nun Türk yurdu olduğu kesinleşti
Kösedağ Savaşı 1243: Anadolu Selçukluları Moğollara yenildi
3''';
