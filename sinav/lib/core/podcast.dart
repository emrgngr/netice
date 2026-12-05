import 'dart:math' as math;

import 'mevzuat.dart';
import 'models.dart';

/// Podcast uzunluğu. Türkçe konuşma ortalama dakikada ~130 kelime.
enum PodcastLength {
  short('kisa', 'Kısa', 4),
  medium('orta', 'Orta', 8),
  long('uzun', 'Uzun', 15);

  final String key;
  final String label;
  final int minutes;
  const PodcastLength(this.key, this.label, this.minutes);

  int get words => minutes * wordsPerMinute;
  static const wordsPerMinute = 130;

  static PodcastLength byKey(String? k) => values.where((v) => v.key == k).firstOrNull ?? medium;
}

/// Podcastte okunan bir satır. [second] ikinci sunucu (farklı ses tonu);
/// [pause] okunmadan önce beklenecek saniye (ör. soruda düşünme payı).
class PodLine {
  final String text;
  final bool second;
  final int pause;
  const PodLine(this.text, {this.second = false, this.pause = 0});

  Map<String, dynamic> toJson() => {'t': text, if (second) 's': 1, if (pause > 0) 'p': pause};
  factory PodLine.fromJson(Map<String, dynamic> j) =>
      PodLine('${j['t'] ?? ''}', second: j['s'] == 1, pause: (j['p'] as num?)?.toInt() ?? 0);

  int get words => _words(text);
}

/// Bölüm (dinlerken atlanabilen başlık).
class PodChapter {
  final String title;
  final List<PodLine> lines;
  const PodChapter(this.title, this.lines);

  Map<String, dynamic> toJson() => {'b': title, 'l': [for (final l in lines) l.toJson()]};
  factory PodChapter.fromJson(Map<String, dynamic> j) => PodChapter('${j['b'] ?? ''}', [
        for (final l in (j['l'] as List? ?? const []))
          if (l is Map) PodLine.fromJson(l.cast<String, dynamic>()),
      ]);
}

/// Bir podcast bölümü: nottan ya da konu özetinden derlenmiş, sesli okunacak metin.
class PodcastEpisode {
  final String id;
  final String title;

  /// Nereden derlendi: `not:<id>` ya da `konu:<id>`.
  final String source;
  final PodcastLength length;
  final DateTime created;
  final List<PodChapter> chapters;

  /// Yapay zekâyla özetlendi mi (yoksa internetsiz cümle seçimi).
  final bool ai;

  const PodcastEpisode({
    required this.id,
    required this.title,
    required this.source,
    required this.length,
    required this.created,
    required this.chapters,
    this.ai = false,
  });

  int get words => chapters.fold(0, (a, c) => a + c.lines.fold(0, (b, l) => b + l.words));
  int get lineCount => chapters.fold(0, (a, c) => a + c.lines.length);

  /// Tahmini süre (hız 1x).
  Duration get estimate {
    final pauses = chapters.fold(0, (a, c) => a + c.lines.fold(0, (b, l) => b + l.pause));
    return Duration(seconds: (words * 60 / PodcastLength.wordsPerMinute).round() + pauses);
  }

  /// [chapter] bölümünün [line] satırına kadar geçen tahmini süre.
  Duration elapsed(int chapter, int line) {
    var w = 0, p = 0;
    for (var c = 0; c < chapters.length && c <= chapter; c++) {
      final ls = chapters[c].lines;
      for (var i = 0; i < ls.length && (c < chapter || i < line); i++) {
        w += ls[i].words;
        p += ls[i].pause;
      }
    }
    return Duration(seconds: (w * 60 / PodcastLength.wordsPerMinute).round() + p);
  }

  /// Bölümün düz metni (paylaşmak ya da okumak için).
  String get transcript => [
        title,
        for (final c in chapters) ...['', trUpper(c.title), for (final l in c.lines) l.text],
      ].join('\n');

  Map<String, dynamic> toJson() => {
        'id': id,
        'baslik': title,
        'kaynak': source,
        'uzunluk': length.key,
        'tarih': created.toIso8601String(),
        'bolumler': [for (final c in chapters) c.toJson()],
        if (ai) 'yz': true,
      };

  factory PodcastEpisode.fromJson(Map<String, dynamic> j) => PodcastEpisode(
        id: '${j['id']}',
        title: '${j['baslik'] ?? ''}',
        source: '${j['kaynak'] ?? ''}',
        length: PodcastLength.byKey(j['uzunluk'] as String?),
        created: DateTime.tryParse('${j['tarih']}') ?? DateTime.now(),
        chapters: [
          for (final c in (j['bolumler'] as List? ?? const []))
            if (c is Map) PodChapter.fromJson(c.cast<String, dynamic>()),
        ],
        ai: j['yz'] == true,
      );
}

/// Türkçe büyük harf (i → İ).
String trUpper(String s) => s.replaceAll('i', 'İ').replaceAll('ı', 'I').toUpperCase();

int _words(String s) => s.trim().isEmpty ? 0 : s.trim().split(RegExp(r'\s+')).length;

/// Nottan ya da konudan podcast metni derler. İnternet gerekmez: notun en
/// can alıcı cümlelerini (tanımlar, sayılar, "önemli" vurguları, sık geçen
/// kavramlar) seçer, başlıklara göre bölümler, sesle okunacak biçime çevirir.
class PodcastBuilder {
  /// Not metninden.
  static PodcastEpisode fromText({
    required String id,
    required String title,
    required String text,
    String source = '',
    PodcastLength length = PodcastLength.medium,
    List<Question> quiz = const [],
    DateTime? now,
  }) {
    final sections = splitSections(text);
    final all = [for (final s in sections) ...s.$2];
    final freq = _frequencies(all.join(' '));
    final budget = math.max(60, length.words - 90 - quiz.length * 45);

    // Önemli cümleler (Unutma bölümü) önce seçilir; bölümlerde tekrar edilmez.
    final scoredAll = [for (final s in all) (s, _score(s, freq))]..sort((a, b) => b.$2.compareTo(a.$2));
    final keyCount = switch (length) { PodcastLength.short => 3, PodcastLength.medium => 4, PodcastLength.long => 6 };
    final keys = [
      for (final (s, _) in scoredAll)
        if (_isKeyFact(s)) s,
    ].take(keyCount).toList();

    final total = math.max(1, all.fold(0, (a, s) => a + _words(s)));
    final chapters = <PodChapter>[];
    var used = 0;
    for (var k = 0; k < sections.length; k++) {
      final (heading, sentences) = sections[k];
      if (sentences.isEmpty) continue;
      final secWords = sentences.fold(0, (a, s) => a + _words(s));
      final share = math.max(18, (budget * secWords / total).round());
      final ranked = [for (var i = 0; i < sentences.length; i++) (i, _score(sentences[i], freq))]
        ..sort((a, b) => b.$2.compareTo(a.$2));
      final pick = <int>{};
      var w = 0;
      for (final (i, _) in ranked) {
        if (keys.contains(sentences[i]) && sentences.length > 2) continue;
        final n = _words(sentences[i]);
        if (pick.isNotEmpty && w + n > share) continue;
        pick.add(i);
        w += n;
        if (w >= share) break;
      }
      if (pick.isEmpty) continue;
      used += w;
      final ordered = pick.toList()..sort();
      final name = heading.isEmpty ? (sections.length == 1 ? title : '${k + 1}. bölüm') : heading;
      chapters.add(PodChapter(name, [
        PodLine(_transition(chapters.length, name, single: sections.length == 1)),
        for (final i in ordered) PodLine(speakable(sentences[i])),
      ]));
      if (used > budget * 1.15) break;
    }

    if (keys.isNotEmpty) {
      chapters.add(PodChapter('Unutma!', [
        const PodLine('Şimdi sınavdan önce mutlaka aklında kalması gerekenler.', second: true),
        for (var i = 0; i < keys.length; i++) PodLine('${_ordinal(i)} ${speakable(keys[i])}', second: i.isOdd),
      ]));
    }
    if (quiz.isNotEmpty) chapters.add(_quiz(quiz));

    final body = [
      ...chapters,
      PodChapter('Kapanış', [
        PodLine('"${speakable(title)}" bölümünün sonuna geldik.'),
        if (keys.isNotEmpty) PodLine('Kısaca hatırlatalım: ${speakable(keys.first)}', second: true),
        const PodLine('Tekrar dinlemek istediğin yere bölüm listesinden dönebilirsin. Başarılar, bir sonraki bölümde görüşmek üzere!'),
      ]),
    ];
    return PodcastEpisode(
      id: id,
      title: title,
      source: source,
      length: length,
      created: now ?? DateTime.now(),
      chapters: [_intro(title, body), ...body],
    );
  }

  /// Yapay zekânın yazdığı iki sunuculu metinden: [data] sunucunun cevabı
  /// (`chapters[{title, lines[{host, text}]}]`, `key_points`, `quiz`).
  static PodcastEpisode fromAi({
    required String id,
    required String title,
    required Map<String, dynamic> data,
    String source = '',
    PodcastLength length = PodcastLength.medium,
    DateTime? now,
  }) {
    final chapters = <PodChapter>[];
    for (final c in (data['chapters'] as List? ?? const [])) {
      if (c is! Map) continue;
      final lines = <PodLine>[
        for (final l in (c['lines'] as List? ?? const []))
          if (l is Map && '${l['text'] ?? ''}'.trim().isNotEmpty) PodLine(speakable('${l['text']}'), second: l['host'] == 'B'),
      ];
      if (lines.isNotEmpty) chapters.add(PodChapter('${c['title'] ?? ''}'.trim().isEmpty ? '${chapters.length + 1}. bölüm' : '${c['title']}'.trim(), lines));
    }
    final keys = [for (final k in (data['key_points'] as List? ?? const [])) '$k'.trim()].where((k) => k.isNotEmpty).toList();
    if (keys.isNotEmpty) {
      chapters.add(PodChapter('Unutma!', [
        const PodLine('Şimdi sınavdan önce mutlaka aklında kalması gerekenler.', second: true),
        for (var i = 0; i < keys.length; i++) PodLine('${_ordinal(i)} ${speakable(keys[i])}'),
      ]));
    }
    final quiz = <Question>[
      for (final (i, q) in (data['quiz'] as List? ?? const []).indexed)
        if (q is Map && (q['options'] as List?) != null)
          Question('yz$i', '${q['question']}', [for (final o in q['options'] as List) '$o'], (q['answer'] as num?)?.toInt() ?? 0, '${q['explanation'] ?? ''}'),
    ].where((q) => q.answer >= 0 && q.answer < q.options.length && q.options.length >= 2).toList();
    if (quiz.isNotEmpty) chapters.add(_quiz(quiz));
    final body = [
      ...chapters,
      PodChapter('Kapanış', [
        PodLine('"${speakable(title)}" bölümünün sonuna geldik.'),
        if (keys.isNotEmpty) PodLine('Kısaca hatırlatalım: ${speakable(keys.first)}', second: true),
        const PodLine('Tekrar dinlemek istediğin yere bölüm listesinden dönebilirsin. Başarılar, bir sonraki bölümde görüşmek üzere!'),
      ]),
    ];
    return PodcastEpisode(
      id: id,
      title: title,
      source: source,
      length: length,
      created: now ?? DateTime.now(),
      chapters: [_intro(title, body), ...body],
      ai: true,
    );
  }

  /// Giriş: süre, bölümlerin tahmini süresinden hesaplanır.
  static PodChapter _intro(String title, List<PodChapter> body) {
    final w = body.fold(0, (a, c) => a + c.lines.fold(0, (b, l) => b + l.words)) + 25;
    final p = body.fold(0, (a, c) => a + c.lines.fold(0, (b, l) => b + l.pause));
    final mins = math.max(1, ((w * 60 / PodcastLength.wordsPerMinute + p) / 60).round());
    return PodChapter('Giriş', [
      PodLine('Merhaba, Netice Sınav podcast\'ine hoş geldin. Bugün "${speakable(title)}" konusunu '
          'yaklaşık $mins dakikada dinleyeceksin.'),
      const PodLine('Kulaklığını tak, rahatına bak. Başlıyoruz.', second: true),
    ]);
  }

  /// Uygulamadaki konu özetinden: özet başlıkları, "Sınavda çıkar" maddeleri,
  /// hap bilgiler ve isteğe bağlı "Kendini dene" soruları.
  static PodcastEpisode fromTopic(Topic t, {PodcastLength length = PodcastLength.medium, bool withQuiz = true, DateTime? now}) {
    final text = [for (final p in t.summary) '${p.heading}\n${p.body}'].join('\n\n');
    final quizCount = !withQuiz ? 0 : switch (length) { PodcastLength.short => 1, PodcastLength.medium => 2, PodcastLength.long => 4 };
    final base = fromText(
      id: 'konu:${t.id}:${length.key}',
      title: t.title,
      text: text,
      source: 'konu:${t.id}',
      length: length,
      quiz: validQuestions(t.questions).take(quizCount).toList(),
      now: now,
    );
    final extra = <PodChapter>[
      if (t.mustKnow.isNotEmpty)
        PodChapter('Sınavda çıkar', [
          const PodLine('Bu konudan sınavda en sık sorulanlar şunlar.', second: true),
          for (final m in t.mustKnow) PodLine(speakable(m)),
        ]),
      if (t.haps.isNotEmpty && length != PodcastLength.short)
        PodChapter('Hap bilgiler', [
          const PodLine('Şimdi hızlı bir hap bilgi turu. Ben soruyorum, sen içinden cevapla.', second: true),
          for (final h in t.haps.take(length == PodcastLength.long ? 8 : 4)) ...[
            PodLine(speakable(h.front), second: true),
            PodLine(speakable(h.back), pause: 2),
          ],
        ]),
    ];
    // Ek bölümler "Unutma!"dan önce, girişten sonra özetin ardına girer.
    final cs = [...base.chapters];
    final at = cs.indexWhere((c) => c.title == 'Unutma!' || c.title == 'Kendini dene' || c.title == 'Kapanış');
    cs.insertAll(at < 0 ? cs.length - 1 : at, extra);
    cs[0] = _intro(t.title, cs.sublist(1));
    return PodcastEpisode(id: base.id, title: base.title, source: base.source, length: length, created: base.created, chapters: cs);
  }

  static PodChapter _quiz(List<Question> qs) => PodChapter('Kendini dene', [
        PodLine(qs.length == 1 ? 'Bitirmeden önce bir soru.' : 'Bitirmeden önce ${qs.length} soru.', second: true),
        for (var i = 0; i < qs.length; i++) ...[
          PodLine('${i + 1}. soru. ${speakable(qs[i].text)}', second: true),
          PodLine([
            for (var o = 0; o < qs[i].options.length; o++) '${String.fromCharCode(65 + o)}: ${speakable(qs[i].options[o])}.',
          ].join(' '), second: true),
          PodLine('Doğru cevap ${String.fromCharCode(65 + qs[i].answer)}: ${speakable(qs[i].options[qs[i].answer])}.', pause: 5),
          if (qs[i].explanation.isNotEmpty) PodLine(speakable(qs[i].explanation)),
        ],
      ]);

  static const _transitions = [
    'İlk başlığımız: {}.',
    'Şimdi {} konusuna geçelim.',
    'Sıradaki başlık: {}.',
    'Devam ediyoruz: {}.',
    'Bir sonraki durağımız {}.',
  ];

  static String _transition(int i, String name, {bool single = false}) {
    if (single) return 'Konunun özüyle başlayalım.';
    final t = i == 0 ? _transitions.first : _transitions[1 + (i - 1) % (_transitions.length - 1)];
    return t.replaceFirst('{}', speakable(name));
  }

  static String _ordinal(int i) => const ['Bir:', 'İki:', 'Üç:', 'Dört:', 'Beş:', 'Altı:', 'Yedi:', 'Sekiz:'][i % 8];

  // ---- Metni bölümlere ve cümlelere ayırma ----

  /// Başlık + cümleler. Kısa, nokta ile bitmeyen satırlar ve "#" başlıklar
  /// başlık sayılır; başlık yoksa tek bölüm.
  static List<(String, List<String>)> splitSections(String text) {
    final lines = text
        .replaceAll('\r\n', '\n')
        .replaceAll(RegExp(r'-\n(?=\p{Ll})', unicode: true), '')
        .split('\n')
        .map((l) => l.replaceAll(RegExp(r'[ \t]+'), ' ').trim())
        .toList();
    final out = <(String, List<String>)>[];
    var heading = '';
    final buf = StringBuffer();
    void flush() {
      final s = sentences(buf.toString());
      if (s.isNotEmpty) out.add((heading, s));
      buf.clear();
    }

    for (var i = 0; i < lines.length; i++) {
      final l = lines[i];
      if (l.isEmpty) {
        buf.write('\n');
        continue;
      }
      if (_isHeading(l, i + 1 < lines.length ? lines[i + 1] : '')) {
        flush();
        heading = l.replaceAll(RegExp(r'^#+\s*'), '').replaceAll(RegExp(r'[:：]\s*$'), '').trim();
        continue;
      }
      buf.write(buf.isEmpty || buf.toString().endsWith('\n') ? l : ' $l');
      if (RegExp(r'[.!?…:]$').hasMatch(l) || l.startsWith(RegExp(r'[-•*▪●]\s'))) buf.write('\n');
    }
    flush();
    return out;
  }

  static bool _isHeading(String l, String next) {
    if (l.startsWith('#')) return true;
    if (l.length > 70 || l.length < 3) return false;
    if (RegExp(r'[.!?,;…]$').hasMatch(l)) return false;
    if (l.startsWith(RegExp(r'[-•*▪●]\s'))) return false;
    if (_words(l) > 9) return false;
    if (!RegExp(r'^[\p{Lu}0-9]', unicode: true).hasMatch(l)) return false;
    return next.isEmpty || _words(next) > _words(l);
  }

  static const _abbr = [
    'vb', 'vs', 'örn', 'bkz', 'yy', 'Dr', 'Prof', 'Doç', 'Av', 'St', 'No', 'Md', 'mad', 'mah', 'cad', 'sok', 'M.Ö', 'M.S', 'T.C', 'A.Ş', 'yak', 'Ltd',
  ];

  /// Cümlelere böler: kısaltmalarda ve sayılarda (1. Dünya Savaşı) bölmez.
  static List<String> sentences(String text) {
    final out = <String>[];
    for (final para in text.split('\n')) {
      var p = para.replaceAll(RegExp(r'^[-•*▪●]\s*'), '').trim();
      if (p.isEmpty) continue;
      final cur = StringBuffer();
      final parts = p.split(RegExp(r'(?<=[.!?…])\s+'));
      for (final part in parts) {
        cur.write(cur.isEmpty ? part : ' $part');
        final s = cur.toString();
        final lastWord = s.split(RegExp(r'\s')).last.replaceAll(RegExp(r'[.!?…]+$'), '');
        final isAbbr = _abbr.any((a) => lastWord.toLowerCase() == a.toLowerCase()) || RegExp(r'^(\d{1,3}|[IVX]{1,4})$').hasMatch(lastWord);
        if (isAbbr && part != parts.last) continue;
        final t = s.trim();
        if (_words(t) >= 3) out.add(t);
        cur.clear();
      }
      if (cur.isNotEmpty && _words(cur.toString()) >= 3) out.add(cur.toString().trim());
    }
    return out;
  }

  // ---- Puanlama ----

  static const _stop = {
    've', 'ile', 'bir', 'bu', 'şu', 'o', 'da', 'de', 'ki', 'mi', 'için', 'gibi', 'daha', 'çok', 'en', 'olan', 'olarak', 'ise', 'ya', 'veya',
    'ama', 'fakat', 'kadar', 'sonra', 'önce', 'her', 'tüm', 'bütün', 'oldu', 'olur', 'olmuş', 'olduğu', 'ayrıca', 'göre', 'karşı',
    'the', 'and', 'of', 'to', 'in', 'is', 'are', 'a', 'an', 'for', 'on', 'with', 'as', 'by', 'it', 'that', 'this',
  };

  static Iterable<String> _tokens(String s) =>
      s.toLowerCase().split(RegExp(r'[^\p{L}\p{N}]+', unicode: true)).where((w) => w.length >= 4 && !_stop.contains(w));

  static Map<String, int> _frequencies(String text) {
    final m = <String, int>{};
    for (final w in _tokens(text)) {
      // Türkçe ekleri kabaca at: ilk 6 harf kök sayılır.
      final k = w.length > 6 ? w.substring(0, 6) : w;
      m[k] = (m[k] ?? 0) + 1;
    }
    return m;
  }

  static final _definition = RegExp(
    r'(denir|adı verilir|olarak bilinir|demektir|anlamına gelir|ifade eder|tanımlanır|is called|is known as|means|refers to)',
    caseSensitive: false,
  );
  static final _emphasis = RegExp(r'\b(önemli|dikkat|unutma|mutlaka|ilk|son|temel|en büyük|en küçük|sınavda|important|key)\b', caseSensitive: false);
  static final _number = RegExp(r'\d');

  static bool _isKeyFact(String s) {
    final n = _words(s);
    return n >= 4 && n <= 40 && (_definition.hasMatch(s) || _number.hasMatch(s) || _emphasis.hasMatch(s));
  }

  static double _score(String s, Map<String, int> freq) {
    final toks = _tokens(s).toList();
    if (toks.isEmpty) return 0;
    var sum = 0.0;
    for (final w in toks) {
      sum += freq[w.length > 6 ? w.substring(0, 6) : w] ?? 0;
    }
    var score = sum / math.sqrt(toks.length);
    if (_definition.hasMatch(s)) score *= 1.6;
    if (_number.hasMatch(s)) score *= 1.3;
    if (_emphasis.hasMatch(s)) score *= 1.25;
    final n = _words(s);
    if (n < 5) score *= .5;
    if (n > 45) score *= .6;
    return score;
  }

  // ---- Sesle okunacak biçim ----

  static final _replacements = <RegExp, String>{
    RegExp(r'\bvb\.', caseSensitive: false): 've benzeri',
    RegExp(r'\bvs\.', caseSensitive: false): 've saire',
    RegExp(r'\börn\.', caseSensitive: false): 'örneğin',
    RegExp(r'\bbkz\.', caseSensitive: false): 'bakınız',
    RegExp(r'\byy\.'): 'yüzyıl',
    RegExp(r'\bM\.Ö\.?'): 'milattan önce',
    RegExp(r'\bM\.S\.?'): 'milattan sonra',
    RegExp(r'\bT\.C\.?'): 'Türkiye Cumhuriyeti',
    RegExp(r'%\s?(\d)'): r'yüzde $1',
    RegExp(r'\s*\|\s*'): ', ',
    RegExp(r'\s*(=>|→|->)\s*'): ': ',
    RegExp(r'[*_#`~]+'): '',
    RegExp(r'\s{2,}'): ' ',
  };

  static const _roman = {'I': 'Birinci', 'II': 'İkinci', 'III': 'Üçüncü', 'IV': 'Dördüncü', 'V': 'Beşinci', 'VI': 'Altıncı', 'VII': 'Yedinci', 'VIII': 'Sekizinci'};

  /// Okunuşu kolaylaştırır: kısaltmalar açılır, işaretler temizlenir,
  /// "I. Murat" → "Birinci Murat".
  static String speakable(String s) {
    var t = s.trim().replaceAllMapped(
          RegExp(r'\b(VIII|VII|VI|IV|V|III|II|I)\.\s(?=\p{Lu})', unicode: true),
          (m) => '${_roman[m[1]]} ',
        );
    for (final e in _replacements.entries) {
      t = t.replaceAllMapped(e.key, (m) {
        var r = e.value;
        for (var g = 1; g <= m.groupCount; g++) {
          r = r.replaceAll('\$$g', m.group(g) ?? '');
        }
        return r;
      });
    }
    return t.trim();
  }
}
