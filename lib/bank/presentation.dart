// Ders sunumu: kütüphanedeki bir belgeden (ders notu, PDF, Word…) hazırlanan
// slaytlar. Sunum belgenin en can alıcı yerlerinden oluşur: hap bilgiler,
// tanımlar, karşılaştırmalar, önemli sayılar, adımlar, "Unutma!" uyarıları,
// kontrol soruları ve sonda özet.
//
// İki yol vardır:
// * Yapay zekâyla (internet): Netice'nin küçük sunucusu belgeyi okuyup
//   sunumu yazar (hap bilgi, özet, anlatım ya da tekrar biçiminde).
// * Başlıklardan (internetsiz): belgedeki başlıklar, maddeler, tanımlar,
//   sayılar ve uyarılar cihazda ayıklanıp slayta dönüştürülür.
//
// Metinde **çift yıldız** arasındaki kısım slaytta vurgulanır.

import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../l10n/l10n.dart';
import 'ai_questions.dart';
import 'bank_models.dart';
import 'bank_store.dart';
import 'note_split.dart';

enum SlideKind {
  cover,
  section,
  bullets,
  keyFact,
  definition,
  compare,
  stats,
  steps,
  remember,
  quote,
  example,
  question,
  image,
  summary,
  end,

  /// Görsel slaytlar: zaman çizelgesi (stats: tarih | olay), çubuk grafik
  /// (stats: sayı | kategori), kavram haritası (term + points), döngü (points).
  timeline,
  chart,
  conceptMap,
  cycle;

  /// Sunucudaki adı.
  String get wire => switch (this) {
        SlideKind.keyFact => 'key_fact',
        SlideKind.conceptMap => 'concept_map',
        _ => name,
      };

  static SlideKind fromWire(Object? v) => switch (v) {
        'key_fact' => SlideKind.keyFact,
        'concept_map' => SlideKind.conceptMap,
        _ => SlideKind.values.asNameMap()['$v'] ?? SlideKind.bullets,
      };

  /// Görselleştirme slaytı mı (şema / grafik).
  bool get visual => this == SlideKind.timeline || this == SlideKind.chart || this == SlideKind.conceptMap || this == SlideKind.cycle;

  String get label => switch (this) {
        SlideKind.cover => tr('Kapak'),
        SlideKind.section => tr('Bölüm başlığı'),
        SlideKind.bullets => tr('Maddeler'),
        SlideKind.keyFact => tr('Hap bilgi'),
        SlideKind.definition => tr('Tanım'),
        SlideKind.compare => tr('Karşılaştırma'),
        SlideKind.stats => tr('Önemli sayılar'),
        SlideKind.steps => tr('Adım adım'),
        SlideKind.remember => tr('Unutma!'),
        SlideKind.quote => tr('Alıntı'),
        SlideKind.example => tr('Örnek'),
        SlideKind.question => tr('Kontrol sorusu'),
        SlideKind.image => tr('Görsel'),
        SlideKind.summary => tr('Özet'),
        SlideKind.end => tr('Kapanış'),
        SlideKind.timeline => tr('Zaman çizelgesi'),
        SlideKind.chart => tr('Grafik'),
        SlideKind.conceptMap => tr('Kavram haritası'),
        SlideKind.cycle => tr('Döngü şeması'),
      };
}

class SlideColumn {
  final String title;
  final List<String> points;
  const SlideColumn({this.title = '', this.points = const []});
  Map<String, dynamic> toJson() => {'title': title, 'points': points};
  factory SlideColumn.fromJson(Object? j) {
    final m = j is Map ? j : const {};
    return SlideColumn(title: '${m['title'] ?? ''}', points: [for (final p in (m['points'] as List?) ?? const []) '$p']);
  }
}

class SlideStat {
  final String value;
  final String label;
  const SlideStat(this.value, this.label);
}

class DeckSlide {
  final SlideKind kind;
  final String title;
  final String text;
  final String term;
  final List<String> points;
  final SlideColumn left;
  final SlideColumn right;
  final List<SlideStat> stats;
  final List<String> choices;

  /// Kontrol sorusunun doğru şıkkı (0'dan); soru değilse -1.
  final int answer;
  final String explanation;

  /// Sunanın notları (sunum ekranında ve not sayfalı çıktıda görünür).
  final String notes;

  /// Belgedeki yeri (başlık ya da sayfa).
  final String source;
  final String? imageId;

  /// Gizli slayt sunumda ve çıktıda atlanır.
  final bool hidden;

  const DeckSlide({
    required this.kind,
    this.title = '',
    this.text = '',
    this.term = '',
    this.points = const [],
    this.left = const SlideColumn(),
    this.right = const SlideColumn(),
    this.stats = const [],
    this.choices = const [],
    this.answer = -1,
    this.explanation = '',
    this.notes = '',
    this.source = '',
    this.imageId,
    this.hidden = false,
  });

  DeckSlide copyWith({
    SlideKind? kind,
    String? title,
    String? text,
    String? term,
    List<String>? points,
    SlideColumn? left,
    SlideColumn? right,
    List<SlideStat>? stats,
    List<String>? choices,
    int? answer,
    String? explanation,
    String? notes,
    String? source,
    String? imageId,
    bool clearImage = false,
    bool? hidden,
  }) =>
      DeckSlide(
        kind: kind ?? this.kind,
        title: title ?? this.title,
        text: text ?? this.text,
        term: term ?? this.term,
        points: points ?? this.points,
        left: left ?? this.left,
        right: right ?? this.right,
        stats: stats ?? this.stats,
        choices: choices ?? this.choices,
        answer: answer ?? this.answer,
        explanation: explanation ?? this.explanation,
        notes: notes ?? this.notes,
        source: source ?? this.source,
        imageId: clearImage ? null : imageId ?? this.imageId,
        hidden: hidden ?? this.hidden,
      );

  Map<String, dynamic> toJson() => {
        'type': kind.wire,
        if (title.isNotEmpty) 'title': title,
        if (text.isNotEmpty) 'text': text,
        if (term.isNotEmpty) 'term': term,
        if (points.isNotEmpty) 'points': points,
        if (left.points.isNotEmpty || left.title.isNotEmpty) 'left': left.toJson(),
        if (right.points.isNotEmpty || right.title.isNotEmpty) 'right': right.toJson(),
        if (stats.isNotEmpty) 'stats': [for (final s in stats) {'value': s.value, 'label': s.label}],
        if (choices.isNotEmpty) 'choices': choices,
        if (answer >= 0) 'answer': answer,
        if (explanation.isNotEmpty) 'explanation': explanation,
        if (notes.isNotEmpty) 'notes': notes,
        if (source.isNotEmpty) 'source': source,
        'imageId': ?imageId,
        if (hidden) 'hidden': true,
      };

  factory DeckSlide.fromJson(Map j) => DeckSlide(
        kind: SlideKind.fromWire(j['type']),
        title: '${j['title'] ?? ''}'.trim(),
        text: '${j['text'] ?? ''}'.trim(),
        term: '${j['term'] ?? ''}'.trim(),
        points: [for (final p in (j['points'] as List?) ?? const []) if ('$p'.trim().isNotEmpty) '$p'.trim()],
        left: SlideColumn.fromJson(j['left']),
        right: SlideColumn.fromJson(j['right']),
        stats: [
          for (final s in (j['stats'] as List?) ?? const [])
            if (s is Map && '${s['value'] ?? ''}'.trim().isNotEmpty) SlideStat('${s['value']}'.trim(), '${s['label'] ?? ''}'.trim()),
        ],
        choices: [for (final c in (j['choices'] as List?) ?? const []) '$c'],
        answer: (j['answer'] as num?)?.toInt() ?? -1,
        explanation: '${j['explanation'] ?? ''}'.trim(),
        notes: '${j['notes'] ?? ''}'.trim(),
        source: '${j['source'] ?? ''}'.trim(),
        imageId: j['imageId'] as String?,
        hidden: j['hidden'] == true,
      );

  /// Slaydın düz metni (arama, ön izleme ve PowerPoint notu için).
  String get plain => [
        title,
        term,
        text,
        ...points,
        left.title,
        ...left.points,
        right.title,
        ...right.points,
        for (final s in stats) '${s.value} ${s.label}',
        ...choices,
      ].where((s) => s.isNotEmpty).map(stripEmphasis).join('\n');
}

/// Sunumdaki logo.
enum DeckLogo {
  /// Küçük Netice logosu (ücretsiz sürümde her zaman).
  netice,

  /// Kurumun logosu (Kütüphane › Logolar).
  institution,

  /// Logo yok (Pro).
  none,
}

/// Slayt oranı.
enum DeckRatio {
  wide(16 / 9, '16:9'),
  standard(4 / 3, '4:3'),
  square(1, '1:1'),
  portrait(9 / 16, '9:16');

  final double value;
  final String label;
  const DeckRatio(this.value, this.label);
}

class Deck {
  final String id;
  final String name;
  final String subtitle;

  /// Kapakta görünen kişi / kurum satırı.
  final String author;
  final String? noteId;
  final String themeId;

  /// Kullanıcının seçtiği yazı tipi (boş: şablonun yazı tipi).
  final String font;

  /// Vurgu rengi (null: şablonun rengi).
  final int? accent;
  final DeckLogo logo;
  final String? logoId;
  final DeckRatio ratio;
  final bool numbers;
  final bool showSource;
  final List<DeckSlide> slides;
  final DateTime created;
  final DateTime updated;

  const Deck({
    required this.id,
    required this.name,
    this.subtitle = '',
    this.author = '',
    this.noteId,
    this.themeId = 'ferah',
    this.font = '',
    this.accent,
    this.logo = DeckLogo.netice,
    this.logoId,
    this.ratio = DeckRatio.wide,
    this.numbers = true,
    this.showSource = false,
    this.slides = const [],
    required this.created,
    required this.updated,
  });

  Deck copyWith({
    String? name,
    String? subtitle,
    String? author,
    String? themeId,
    String? font,
    int? accent,
    bool clearAccent = false,
    DeckLogo? logo,
    String? logoId,
    DeckRatio? ratio,
    bool? numbers,
    bool? showSource,
    List<DeckSlide>? slides,
  }) =>
      Deck(
        id: id,
        name: name ?? this.name,
        subtitle: subtitle ?? this.subtitle,
        author: author ?? this.author,
        noteId: noteId,
        themeId: themeId ?? this.themeId,
        font: font ?? this.font,
        accent: clearAccent ? null : accent ?? this.accent,
        logo: logo ?? this.logo,
        logoId: logoId ?? this.logoId,
        ratio: ratio ?? this.ratio,
        numbers: numbers ?? this.numbers,
        showSource: showSource ?? this.showSource,
        slides: slides ?? this.slides,
        created: created,
        updated: DateTime.now(),
      );

  /// Sunumda gösterilen slaytlar (gizliler hariç).
  List<DeckSlide> get visible => [for (final s in slides) if (!s.hidden) s];

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        if (subtitle.isNotEmpty) 'subtitle': subtitle,
        if (author.isNotEmpty) 'author': author,
        'noteId': ?noteId,
        'theme': themeId,
        if (font.isNotEmpty) 'font': font,
        'accent': ?accent,
        'logo': logo.name,
        'logoId': ?logoId,
        'ratio': ratio.name,
        if (!numbers) 'numbers': false,
        if (showSource) 'showSource': true,
        'slides': [for (final s in slides) s.toJson()],
        'created': created.toIso8601String(),
        'updated': updated.toIso8601String(),
      };

  factory Deck.fromJson(Map<String, dynamic> j) => Deck(
        id: j['id'] as String? ?? BankStore.newId('d'),
        name: j['name'] as String? ?? '',
        subtitle: j['subtitle'] as String? ?? '',
        author: j['author'] as String? ?? '',
        noteId: j['noteId'] as String?,
        themeId: j['theme'] as String? ?? 'ferah',
        font: j['font'] as String? ?? '',
        accent: (j['accent'] as num?)?.toInt(),
        logo: DeckLogo.values.asNameMap()[j['logo']] ?? DeckLogo.netice,
        logoId: j['logoId'] as String?,
        ratio: DeckRatio.values.asNameMap()[j['ratio']] ?? DeckRatio.wide,
        numbers: j['numbers'] != false,
        showSource: j['showSource'] == true,
        slides: [for (final s in (j['slides'] as List?) ?? const []) if (s is Map) DeckSlide.fromJson(s)],
        created: DateTime.tryParse(j['created'] as String? ?? '') ?? DateTime(2026),
        updated: DateTime.tryParse(j['updated'] as String? ?? '') ?? DateTime(2026),
      );
}

// ———————————————————————————— Vurgu (**…**)

/// Metni vurgulu ve düz parçalara ayırır: "a **b** c" → [(a,false),(b,true),(c,false)].
List<(String, bool)> emphasisSpans(String s) {
  final out = <(String, bool)>[];
  final parts = s.split('**');
  for (var i = 0; i < parts.length; i++) {
    if (parts[i].isEmpty) continue;
    // Kapanmamış ** düz yazılır.
    final on = i.isOdd && i < parts.length - 1;
    out.add((on ? parts[i] : (i.isOdd ? '**${parts[i]}' : parts[i]), on));
  }
  return out;
}

String stripEmphasis(String s) => s.replaceAll('**', '');

// ———————————————————————————— Sunum biçimi

enum DeckStyle {
  /// Hap bilgi: kısa, vurucu, ezber kartı gibi.
  hap,

  /// Özet: konunun bütünü kısaca.
  ozet,

  /// Derste anlatım: örnekler ve sunan notları.
  anlatim,

  /// Sınav öncesi tekrar: sık hatalar ve kontrol soruları.
  tekrar;

  String get label => switch (this) {
        DeckStyle.hap => tr('Hap bilgi'),
        DeckStyle.ozet => tr('Özet'),
        DeckStyle.anlatim => tr('Derste anlatım'),
        DeckStyle.tekrar => tr('Sınav öncesi tekrar'),
      };

  String get hint => switch (this) {
        DeckStyle.hap => tr('Kısa, vurucu bilgiler; her slayt 10 saniyede okunur.'),
        DeckStyle.ozet => tr('Konunun bütünü sırayla, her slaytta bir ana fikir.'),
        DeckStyle.anlatim => tr('Derste anlatmak için örnekler, karşılaştırmalar ve sunan notları.'),
        DeckStyle.tekrar => tr('En çok sorulan yerler, sık yapılan hatalar ve kontrol soruları.'),
      };
}

class DeckOptions {
  final DeckStyle style;

  /// Yaklaşık içerik slaytı sayısı (kapak hariç).
  final int count;

  /// Kontrol sorusu slaytı sayısı.
  final int questions;

  /// Sunan notları yazılsın mı.
  final bool notes;
  final bool kids;

  /// Akademik ve profesyonel anlatım dili (resmî, nesnel, terimli).
  final bool academic;
  final String audience;

  const DeckOptions({
    this.style = DeckStyle.hap,
    this.count = 12,
    this.questions = 2,
    this.notes = true,
    this.kids = false,
    this.academic = true,
    this.audience = '',
  });

  static const minCount = 4;
  static const maxCount = 40;
  static const maxQuestions = 10;
}

/// Grafik için değerin sayısı: "%42", "1.250 TL", "3,5 yıl", "12 000" → 42,
/// 1250, 3.5, 12000. Sayı yoksa null.
double? statNumber(String v) {
  final m = RegExp(r'-?\d[\d.,\s\u00a0\u202f]*').firstMatch(v);
  if (m == null) return null;
  var x = m[0]!.trim().replaceAll(RegExp(r'[\s\u00a0\u202f]'), '');
  x = x.replaceAll(RegExp(r'[.,]$'), '');
  final dot = x.lastIndexOf('.'), comma = x.lastIndexOf(',');
  if (dot >= 0 && comma >= 0) {
    // İkisi de varsa sondaki ondalık ayırıcıdır.
    final dec = dot > comma ? '.' : ',';
    final th = dec == '.' ? ',' : '.';
    x = x.replaceAll(th, '').replaceAll(dec, '.');
  } else if (dot >= 0 || comma >= 0) {
    final sep = dot >= 0 ? '.' : ',';
    final parts = x.split(sep);
    // "1.250", "12.500.000" binlik; "3,5", "2.75" ondalık.
    final thousands = parts.length > 2 || (parts.length == 2 && parts[1].length == 3 && parts[0].length <= 3 && parts[0] != '0');
    x = thousands ? parts.join() : parts.join('.');
  }
  return double.tryParse(x);
}

// ———————————————————————————— İnternetsiz: başlıklardan sunum

/// Belge metninden, internet kullanmadan sunum çıkarır. Başlıklar bölüm
/// olur; maddeler, tanımlar ("X: …", "… denir"), sayılar, uyarılar ve en
/// önemli cümleler (belgede sık geçen kavramları taşıyanlar) slayta dönüşür.
List<DeckSlide> slidesFromText(String text, {DeckOptions o = const DeckOptions()}) {
  final clean = _dropNoise(_joinWrapped(text.replaceAll('\r\n', '\n').replaceAll(RegExp(r'[ \t]+'), ' ').trim()));
  if (clean.isEmpty) return const [];
  final sections = _sections(clean);
  final freq = _wordFreq(clean);
  final target = o.count.clamp(DeckOptions.minCount, DeckOptions.maxCount);
  final perSection = math.max(1, ((target - 1) / math.max(1, sections.length)).floor());
  final out = <DeckSlide>[];
  final summary = <String>[];
  final usedSentences = <String>{};
  // Bölümlerde kullanılmayan bilgiler: sunum hedef sayıya ulaşmazsa ek madde slaytı olur.
  final spare = <(String, List<String>)>[];
  // Kavram haritası için belgedeki tanımlar (kavram, kısa tanım).
  final allDefs = <(String, String)>[];

  for (final (title, body) in sections) {
    final lines = body.split('\n').map((l) => l.trim()).where((l) => l.isNotEmpty).toList();
    final slides = <DeckSlide>[];

    // Maddeler ve numaralı adımlar.
    final bullets = <String>[];
    final steps = <String>[];
    for (final l in lines) {
      final m = RegExp(r'^(?:[•\-–*▪●○■□►✓]|\d{1,2}[.)])\s+(.+)$').firstMatch(l);
      if (m == null) continue;
      (RegExp(r'^\d').hasMatch(l) ? steps : bullets).add(m[1]!.trim());
    }
    // Her satır ayrı birimdir (PDF'te ortadan bölünen satırlar önceden birleştirildi); noktasız
    // "hap bilgi" satırları da cümle sayılır.
    final sentences = [
      for (final l in lines)
        if (!RegExp(r'^(?:[•\-–*▪●○■□►✓]|\d{1,2}[.)])\s').hasMatch(l)) ..._sentences(l),
    ];

    // Tanımlar.
    final defs = <(String, String, String)>[];
    for (final l in lines) {
      final m = RegExp(r'^([^:：]{2,40})[:：]\s*(.{12,260})$').firstMatch(l);
      if (m != null && !RegExp(r'\d{1,2}[:.]\d{2}').hasMatch(l) && !_isWarn(m[1]!)) defs.add((m[1]!.replaceAll(RegExp(r'^(?:[•\-–*▪●○■□►✓]|\d{1,2}[.)])\s*'), '').trim(), m[2]!.trim(), l));
    }
    for (final s in sentences) {
      if (defs.length >= 3) break;
      final m = RegExp(r'^(.{2,60}?)(?:,| ise| ;)?\s+(.{8,220})\s+(denir|adı verilir|olarak tanımlanır|olarak adlandırılır)[.!]?$', caseSensitive: false)
              .firstMatch(s) ??
          RegExp(r'^([A-Z][\w\s-]{1,40}?) (?:is|are|refers to|means) (.{10,220})$').firstMatch(s);
      if (m != null) defs.add((m[1]!.trim(), s, s));
    }

    // Uyarılar.
    final warn = sentences.where(_isWarn);

    // Sayılar (yıl, yüzde, ölçü).
    final stats = <SlideStat>[];
    for (final s in sentences) {
      if (stats.length >= 8) break;
      final m = _statNum.firstMatch(s);
      if (m == null || m[1]!.trim().length < 2) continue;
      if (s.length > 180 || _isWarn(s)) continue;
      // Sayıya bitişik ek ("1326'da") de etiketten atılır.
      final label = s.replaceFirst(RegExp('${RegExp.escape(m[1]!)}(?:[\'’]\\p{L}+)?', unicode: true), '').replaceAll(RegExp(r'\s{2,}'), ' ').trim();
      stats.add(SlideStat(m[1]!.trim(), _short(label, 90)));
    }

    // En önemli cümleler.
    final ranked = [...sentences]..sort((a, b) => _score(b, freq).compareTo(_score(a, freq)));
    final top = ranked.where((s) => s.length >= 15 && s.length <= 240).toList();

    if (sections.length > 1 && title.isNotEmpty) {
      slides.add(DeckSlide(kind: SlideKind.section, title: title, source: title));
    }
    final defLines = {for (final d in defs) ...[d.$2, d.$3]};
    // Hap bilgi: tanım ve uyarı olmayan, tek başına anlaşılan ("Bu", "It" gibi zamirle başlamayan) cümle.
    final factPool = top.where((s) => !defLines.any((d) => d.contains(s) || s.contains(d)) && !_isWarn(s) && !_pronounLead.hasMatch(s)).toList();
    String? fact;
    if (top.isNotEmpty && o.style != DeckStyle.ozet && (factPool.isNotEmpty || defs.isEmpty)) {
      fact = factPool.isNotEmpty ? factPool.first : top.firstWhere((s) => !_isWarn(s), orElse: () => top.first);
      usedSentences.add(fact);
      slides.add(DeckSlide(kind: SlideKind.keyFact, title: o.academic ? tr('Temel bilgi') : tr('Hap bilgi'), text: _highlight(_short(fact, 200), freq), source: title));
    }
    // Özet slaytı: bölümün ana fikri (hap bilgi, yoksa en önemli cümle, yoksa ilk madde).
    final gist = fact ?? factPool.firstOrNull ?? top.firstOrNull;
    for (final (term, def, line) in defs.take(o.style == DeckStyle.hap ? 2 : 1)) {
      usedSentences..add(def)..add(line);
      slides.add(DeckSlide(kind: SlideKind.definition, term: term, text: _short(def, 260), source: title));
    }
    if (steps.length >= 3) {
      slides.add(DeckSlide(kind: SlideKind.steps, title: title.isEmpty ? (o.academic ? tr('Süreç basamakları') : tr('Adım adım')) : title, points: [for (final s in steps.take(7)) _short(s, 110)], source: title));
    }
    final pts = <String>[
      ...bullets.take(6),
      if (bullets.length < 3)
        ...top
            .where((s) => !usedSentences.contains(s) && !defLines.contains(s) && (o.style == DeckStyle.ozet || !_isWarn(s)))
            .take(5 - bullets.length),
    ];
    // Tek maddelik slayt zayıf kalır: bölümde başka içerik slaytı varsa madde ek slayta bırakılır.
    final lonely = pts.length == 1 && bullets.isEmpty && slides.any((d) => d.kind != SlideKind.section);
    if (pts.isNotEmpty && !lonely) {
      slides.add(DeckSlide(
        kind: SlideKind.bullets,
        title: title.isEmpty ? (o.style == DeckStyle.ozet ? (o.academic ? tr('Genel değerlendirme') : tr('Özet')) : (o.academic ? tr('Temel kavram ve ilkeler') : tr('Ana fikirler'))) : title,
        points: [for (final p in pts.take(6)) _highlight(_short(p, 120), freq)],
        source: title,
      ));
    }
    final sum = gist ?? (pts.isEmpty ? null : stripEmphasis(pts.first));
    if (sum != null) summary.add(_short(sum.replaceFirst(_warnLead, ''), 110));
    for (final d in defs) {
      if (allDefs.length < 6 && !allDefs.any((x) => x.$1 == d.$1)) allDefs.add((d.$1, d.$2));
    }
    // Görselleştirme: yıllar zaman çizelgesi, aynı birimli sayılar grafik olur.
    final years = [
      for (final x in stats)
        if (RegExp(r'^(1[0-9]{3}|20[0-9]{2})$').hasMatch(x.value)) x,
    ]..sort((a, b) => a.value.compareTo(b.value));
    final unit = _chartUnit(stats);
    if (years.length >= 3) {
      slides.add(DeckSlide(kind: SlideKind.timeline, title: title.isEmpty ? (o.academic ? tr('Kronolojik gelişim') : tr('Zaman çizelgesi')) : title, stats: years.take(8).toList(), source: title));
    } else if (unit != null) {
      final rows = [for (final x in stats) if (_unitOf(x.value) == unit && statNumber(x.value) != null) x];
      slides.add(DeckSlide(kind: SlideKind.chart, title: title.isEmpty ? (o.academic ? tr('Sayısal karşılaştırma') : tr('Grafik')) : title, stats: rows.take(8).toList(), source: title));
    } else if (stats.length >= 2 && o.style != DeckStyle.ozet) {
      slides.add(DeckSlide(kind: SlideKind.stats, title: title.isEmpty ? (o.academic ? tr('Sayısal veriler') : tr('Önemli sayılar')) : title, stats: stats.take(4).toList(), source: title));
    }
    final w = warn.where((s) => !usedSentences.contains(s)).firstOrNull;
    if (w != null && o.style != DeckStyle.ozet) {
      slides.add(DeckSlide(kind: SlideKind.remember, title: o.academic ? tr('Dikkat edilmesi gereken husus') : tr('Unutma!'), text: _highlight(_short(w, 220), freq), source: title));
    }
    // Bölüm başına düşen slayt sayısına göre en değerlileri kalır.
    final keepSection = slides.isNotEmpty && slides.first.kind == SlideKind.section;
    final body0 = keepSection ? slides.sublist(1) : slides;
    final room = math.max(1, perSection - (keepSection ? 1 : 0));
    // Yer azsa önce hap bilgi, uyarı ve tanım kalır; slaytlar belgedeki sırasını korur.
    const prio = [SlideKind.keyFact, SlideKind.timeline, SlideKind.chart, SlideKind.remember, SlideKind.definition, SlideKind.bullets, SlideKind.steps, SlideKind.stats];
    final keep = ([...body0]..sort((x, y) => prio.indexOf(x.kind).compareTo(prio.indexOf(y.kind)))).take(room).toSet();
    out.addAll([if (keepSection) slides.first, for (final x in body0) if (keep.contains(x)) x]);
    final shown = {for (final d in out) ...[d.text, ...d.points].map(stripEmphasis)};
    final left = <String>[
      for (final f in [...bullets, ...steps, ...sentences])
        if (f.length >= 15 && !usedSentences.any((u) => u.contains(f) || f.contains(u)) && (o.style == DeckStyle.ozet || !_isWarn(f)) && !shown.any((x) => x.startsWith(_head(f, 60))))
          _short(f, 120),
    ];
    if (left.isNotEmpty) spare.add((title, left));
  }

  // Hedef slayt sayısına ulaşılmadıysa kalan bilgilerden madde slaytları eklenir (belge sırasıyla).
  var room = o.count.clamp(DeckOptions.minCount, DeckOptions.maxCount) - out.length;
  if (room > 0 && spare.isNotEmpty) {
    final extra = <(String, DeckSlide)>[];
    var round = 0;
    while (room > 0) {
      var added = false;
      for (final (title, facts) in spare) {
        if (room <= 0) break;
        final chunk = facts.skip(round * 5).take(5).toList();
        // Tek maddelik ek slayt zayıf kalır (o bilgi zaten özette ya da yakın slaytlarda).
        if (chunk.length < 2) continue;
        extra.add((
          title,
          DeckSlide(
            kind: SlideKind.bullets,
            title: title.isEmpty ? (o.academic ? tr('Temel kavram ve ilkeler') : tr('Ana fikirler')) : title,
            points: [for (final f in chunk) _highlight(f, freq)],
            source: title,
          ),
        ));
        room--;
        added = true;
      }
      if (!added) break;
      round++;
    }
    // Ek slaytlar kendi bölümünün son slaytından sonra yer alır.
    for (final (title, d) in extra) {
      final at = out.lastIndexWhere((x) => x.source == title);
      if (at < 0) {
        out.add(d);
      } else {
        out.insert(at + 1, d);
      }
    }
  }

  // Belgede en az üç tanım varsa başa temel kavramların haritası gelir.
  if (allDefs.length >= 3 && o.style != DeckStyle.tekrar) {
    out.insert(
      0,
      DeckSlide(
        kind: SlideKind.conceptMap,
        title: o.academic ? tr('Temel kavramlar ve ilişkileri') : tr('Temel kavramlar'),
        term: tr('Temel kavramlar'),
        points: [for (final (term, def) in allDefs) '$term: ${_short(stripEmphasis(def), 60)}'],
      ),
    );
  }

  // Bölüm başlıkları bazen içeriği olmadan kalır; arka arkaya gelenler atılır.
  final pruned = <DeckSlide>[];
  for (var i = 0; i < out.length; i++) {
    final next = i + 1 < out.length ? out[i + 1] : null;
    if (out[i].kind == SlideKind.section && (next == null || next.kind == SlideKind.section)) continue;
    pruned.add(out[i]);
  }
  final limited = pruned.take(target).toList();
  // Sondaki içeriksiz bölüm başlığı atılır.
  while (limited.isNotEmpty && limited.last.kind == SlideKind.section) {
    limited.removeLast();
  }
  if (summary.isNotEmpty) {
    limited.add(DeckSlide(kind: SlideKind.summary, title: o.academic ? tr('Sonuç ve genel değerlendirme') : tr('Özet'), points: summary.take(7).toList()));
  }
  return limited;
}

/// Sayının birimi ("%", "km", "TL"…); birimsiz sayı için boş.
String _unitOf(String v) => v.replaceAll(RegExp(r'[\d.,\s\-]'), '').toLowerCase();

/// En az üç sayı aynı birimdeyse (ör. hepsi yüzde) grafik birimi; yıllar sayılmaz.
String? _chartUnit(List<SlideStat> stats) {
  final count = <String, int>{};
  for (final x in stats) {
    if (RegExp(r'^(1[0-9]{3}|20[0-9]{2})$').hasMatch(x.value)) continue;
    final u = _unitOf(x.value);
    if (u.isEmpty || u.contains('yıl') || u.contains('yüzyıl')) continue;
    count[u] = (count[u] ?? 0) + 1;
  }
  final best = count.entries.where((e) => e.value >= 3).fold<MapEntry<String, int>?>(null, (a, e) => a == null || e.value > a.value ? e : a);
  return best?.key;
}

/// "Dikkat:", "Unutma!" gibi baştaki uyarı sözcüğü (özet satırında gereksiz).
final _warnLead = RegExp(r'^(?:dikkat|unutma|unutmayın|önemli|not|note|remember|important|warning)\s*[:!]\s*', caseSensitive: false);

final _pronounLead = RegExp(r'^(?:bu|bunlar|o|onlar|şu|böylece|ayrıca|it|this|these|they|those|he|she|es|sie|il|elle|ils|ello|esto|это|он|она)\b', caseSensitive: false, unicode: true);

/// Cümledeki sayı (yıl, yüzde, ölçü): "1299", "37 trilyon", "%70", "2.500 km".
final _statNum = RegExp(
    r'(?<![\p{L}\p{N}])(%\s?\d+(?:[.,]\d+)?|\d+(?:[.,]\d{3})*(?:[.,]\d+)?(?:\s?(?:%|‰|°C|°|km²|km|kg|cm|mm|ml|m|g|L|yüzyıl|yıl|bin|milyon|milyar|trilyon|thousand|million|billion|trillion))?)(?![\p{L}\p{N}])',
    unicode: true);

final _warnWord = RegExp(
    r'\b(dikkat|unutma|unutmayın|önemli|sık yapılan|karıştırılmamalı|asla|mutlaka|note|remember|important|never|always|warning|achtung|wichtig|attention|importante|важно|注意|중요|महत्वपूर्ण)',
    caseSensitive: false,
    unicode: true);

bool _isWarn(String s) => _warnWord.hasMatch(s.replaceAll('İ', 'i').replaceAll('I', 'ı'));

const _small = {'ve', 'ile', 'veya', 'ya', 'da', 'de', 'ki', 'of', 'and', 'the', 'in', 'on', 'for', 'to', 'a', 'an', 'und', 'der', 'die', 'das', 'et', 'la', 'le', 'les', 'del', 'y', 'e', 'il', 'di'};

/// Küçük harfli kısa başlık: "Kök Türkler (Göktürkler)", "Uygurlar". Kelimeleri büyük
/// harfle başlar, noktalama ile bitmez ve ardından daha uzun bir satır gelir.
bool _titleLine(List<String> lines, int i) {
  final s = lines[i].trim();
  if (s.length < 3 || s.length > 50 || RegExp(r'[.,;:!?]$').hasMatch(s) || s.contains(':')) return false;
  if (RegExp(r'^(?:[•\-–*▪●○■□►✓]|\d{1,2}[.)])\s').hasMatch(s)) return false;
  final words = s.split(' ').where((w) => RegExp(r'\p{L}', unicode: true).hasMatch(w)).toList();
  if (words.isEmpty || words.length > 6) return false;
  for (final w in words) {
    final c = w.replaceAll(RegExp(r'^[^\p{L}]+', unicode: true), '');
    if (c.isEmpty || _small.contains(c.toLowerCase())) continue;
    if (c[0] == c[0].toLowerCase()) return false;
  }
  final next = lines.skip(i + 1).map((l) => l.trim()).firstWhere((l) => l.isNotEmpty, orElse: () => '');
  return next.isNotEmpty && (next.length > s.length + 10 || RegExp(r'^(?:[•\-–*▪●○■□►✓]|\d{1,2}[.)])\s').hasMatch(next));
}

/// PDF'ten gelen metinde satır sonunda bölünmüş cümleleri birleştirir:
/// önceki satır noktalamayla bitmiyorsa ve sonraki küçük harfle başlıyorsa.
String _joinWrapped(String text) {
  final out = <String>[];
  for (final raw in text.split('\n')) {
    final l = raw.trim();
    if (out.isNotEmpty && l.isNotEmpty && out.last.isNotEmpty) {
      final prev = out.last;
      final cont = RegExp(r'^[\p{Ll}(,;]', unicode: true).hasMatch(l) && !RegExp(r'[.!?:;。！？]$').hasMatch(prev);
      if (cont && !RegExp(r'^(?:[•\-–*▪●○■□►✓]|\d{1,2}[.)])\s').hasMatch(l)) {
        out[out.length - 1] = prev.endsWith('-') ? '${prev.substring(0, prev.length - 1)}$l' : '$prev $l';
        continue;
      }
    }
    out.add(l);
  }
  return out.join('\n');
}

/// Sayfa üst/alt bilgileri ve sayfa numaraları: belgede tekrar eden kısa
/// satırlar ve tek başına sayılar sunuma girmez.
String _dropNoise(String text) {
  final lines = text.split('\n');
  String key(String l) => l.trim().toLowerCase().replaceAll(RegExp(r'\d+'), '#');
  final seen = <String, int>{};
  for (final l in lines) {
    final t = l.trim();
    if (t.isEmpty || t.length > 90) continue;
    seen[key(t)] = (seen[key(t)] ?? 0) + 1;
  }
  final pageNo = RegExp(r'^(?:(?:sayfa|page|seite|página|pagina|стр\.?|s\.)\s*)?[-–]?\s*\d{1,4}\s*(?:[/|]\s*\d{1,4}|[-–])?$', caseSensitive: false);
  final out = <String>[];
  for (final l in lines) {
    final t = l.trim();
    if (pageNo.hasMatch(t)) continue;
    if (t.isNotEmpty && t.length <= 90 && (seen[key(t)] ?? 0) >= 2 && !RegExp(r'^(?:[•\-–*▪●○■□►✓]|\d{1,2}[.)])\s').hasMatch(t)) continue;
    out.add(l);
  }
  return out.join('\n').trim();
}

List<(String, String)> _sections(String text) {
  final lines = text.split('\n');
  final out = <(String, String)>[];
  var title = '';
  final buf = StringBuffer();
  void flush() {
    final b = buf.toString().trim();
    if (b.isNotEmpty) out.add((title, b));
    buf.clear();
  }

  // Art arda numaralı satırlar başlık değil, sıralı adımdır.
  final numbered = RegExp(r'^\d{1,2}[.)]\s');
  bool isItem(int i) =>
      numbered.hasMatch(lines[i].trim()) &&
      ((i > 0 && numbered.hasMatch(lines[i - 1].trim())) || (i + 1 < lines.length && numbered.hasMatch(lines[i + 1].trim())));
  for (final (i, raw) in lines.indexed) {
    final l = raw.trim();
    final md = RegExp(r'^#{1,4}\s+(.+)$').firstMatch(l);
    if (md != null || (!isItem(i) && (looksLikeHeading(l) || _titleLine(lines, i)) && !RegExp(r'^(?:[•\-–*]|\d{1,2}[.)])\s+\S+.{40,}').hasMatch(l))) {
      flush();
      title = (md?[1] ?? l).replaceAll(RegExp(r'^(\d+[.)]|[IVX]+[.)]|\d+\.\d+)\s*'), '').trim();
      title = title.length > 3 && title == title.toUpperCase() ? _titleCase(title) : title;
      continue;
    }
    buf.writeln(l);
  }
  flush();
  // Başlıksız uzun metin: paragraf gruplarına bölünür.
  if (out.length == 1 && out.first.$1.isEmpty && text.length > 1500) {
    return [for (final p in splitNoteText(text, target: 1200, max: 1600)) (p.title, p.body)];
  }
  return out;
}

/// "HÜCRE ZARI" → "Hücre Zarı" (Türkçe ve Azericede I/ı, İ/i doğru).
String _titleCase(String s) {
  final turkic = L10n.code == 'tr' || L10n.code == 'az';
  final lower = turkic ? s.replaceAll('I', 'ı').replaceAll('İ', 'i').toLowerCase() : s.toLowerCase();
  return lower
      .split(' ')
      .map((w) => w.isEmpty ? w : (turkic && w[0] == 'i' ? 'İ' : w[0].toUpperCase()) + w.substring(1))
      .join(' ');
}

List<String> _sentences(String s) {
  final raw = [
    for (final m in RegExp(r'[^.!?。！？]+[.!?。！？]+|[^.!?。！？]+$').allMatches(s))
      if (m[0]!.trim().isNotEmpty) m[0]!.trim(),
  ];
  // Kısaltma ya da sıra sayısıyla biten parça ("I.", "II.", "vb.", "Dr.", "1.") sonrakine eklenir.
  final abbr = RegExp(r'(?:^|\s)(?:[IVXLC]{1,4}|\p{Lu}|\d{1,3}|vb|vs|bkz|örn|yy|Dr|Prof|Doç|Av|Sn|St|Mr|Mrs|Ms|Dr|etc|e\.g|i\.e|ca|no|Nr|S)\.$', unicode: true);
  final out = <String>[];
  for (final p in raw) {
    if (out.isNotEmpty && abbr.hasMatch(out.last)) {
      out[out.length - 1] = '${out.last} $p';
    } else {
      out.add(p);
    }
  }
  return [for (final x in out) if (x.length > 3) x];
}

final _stop = {
  've', 'ile', 'bir', 'bu', 'şu', 'da', 'de', 'için', 'gibi', 'olan', 'olarak', 'daha', 'çok', 'en', 'her', 'ise', 'ya', 'veya', 'ama', 'fakat',
  'the', 'and', 'for', 'with', 'that', 'this', 'from', 'are', 'was', 'were', 'which', 'their', 'have', 'has', 'into', 'also', 'than',
  'der', 'die', 'das', 'und', 'les', 'des', 'une', 'pour', 'que', 'los', 'las', 'del', 'por', 'una', 'para', 'con', 'che', 'per', 'della',
};

Map<String, int> _wordFreq(String s) {
  final m = <String, int>{};
  for (final w in RegExp(r'[\p{L}\p{N}]{4,}', unicode: true).allMatches(s.toLowerCase())) {
    if (_stop.contains(w[0])) continue;
    m[w[0]!] = (m[w[0]!] ?? 0) + 1;
  }
  return m;
}

double _score(String s, Map<String, int> f) {
  final words = RegExp(r'[\p{L}\p{N}]{4,}', unicode: true).allMatches(s.toLowerCase()).map((m) => m[0]!).toList();
  if (words.isEmpty) return 0;
  var sc = 0.0;
  for (final w in words) {
    sc += math.log(1 + (f[w] ?? 0));
  }
  sc /= math.sqrt(words.length);
  if (RegExp(r'\d').hasMatch(s)) sc += 0.3;
  if (RegExp(r'(önemli|temel|en |ana |denir|important|key|main|always)', caseSensitive: false).hasMatch(s)) sc += 0.5;
  return sc;
}

/// Cümlenin en önemli kavramını **…** ile işaretler.
String _highlight(String s, Map<String, int> f) {
  if (s.contains('**')) return s;
  String? best;
  var bestN = 1;
  for (final m in RegExp(r'[\p{L}\p{N}]{4,}', unicode: true).allMatches(s)) {
    final n = f[m[0]!.toLowerCase()] ?? 0;
    if (n > bestN && !_stop.contains(m[0]!.toLowerCase())) {
      bestN = n;
      best = m[0];
    }
  }
  if (best == null) return s;
  final i = s.indexOf(best);
  return '${s.substring(0, i)}**$best**${s.substring(i + best.length)}';
}

/// Uzun cümleyi kısaltır; yazı yarım ("…") kalmasın diye önce cümle/yan cümle
/// sınırında keser. Slayt, sığmayan yazıyı zaten küçülterek tamamını gösterir;
/// bu yüzden sınırın 2 katına kadar yazı olduğu gibi kalır.
String _short(String s, int max) {
  final t = s.trim();
  final lim = max * 2;
  if (t.length <= lim) return t;
  final end = RegExp(r'[.!?;:](?=\s)').allMatches(t).map((m) => m.end).where((e) => e >= max ~/ 2 && e <= lim).lastOrNull;
  if (end != null) return t.substring(0, end).trim();
  var cut = t.lastIndexOf(' ', lim - 1);
  if (cut < max) cut = lim - 1;
  return '${t.substring(0, cut).replaceAll(RegExp(r'[,;:\s]+$'), '')}…';
}

/// Tekrar denetimi için cümlenin başı (kısaltma işareti olmadan).
String _head(String s, int n) {
  final t = s.trim();
  return t.length <= n ? t : t.substring(0, n);
}

// ———————————————————————————— Yapay zekâyla sunum

Map<String, dynamic> deckRequestBody(BankNote note, DeckOptions o, {List<String> images = const []}) => {
      'mode': 'slides',
      'count': o.count,
      'style': o.style.name,
      'questions': o.questions,
      'notes': o.notes,
      if (o.kids) 'audience': 'kids',
      'tone': o.kids ? 'plain' : (o.academic ? 'academic' : 'plain'),
      if (o.audience.isNotEmpty) 'audience_level': o.audience,
      'lang': L10n.code,
      'note': {
        'title': note.displayTitle,
        'subject': note.subject,
        'grade': note.grade,
        'topic': note.topic,
        'outcome': note.outcome,
        'text': clipForAi(note.body),
        'images': [for (final d in images) {'type': 'image/jpeg', 'data': d}],
      },
    };

/// Sunucu ya da bağlantı kaynaklı hata: belgede yazı varsa sunum internetsiz
/// "Başlıklardan" yoluyla yine hazırlanabilir.
class AiServiceException extends AiException {
  const AiServiceException(super.message);
}

/// Metni sunucu sınırına (60.000 karakter) kısaltır; iki parçalı bir karakteri
/// (emoji vb.) ortadan bölmez, yoksa istek geçersiz olur.
String clipForAi(String s, [int max = 60000]) {
  if (s.length <= max) return s;
  var cut = max;
  final u = s.codeUnitAt(cut - 1);
  if (u >= 0xD800 && u <= 0xDBFF) cut--;
  return s.substring(0, cut);
}

class AiDeck {
  final String title;
  final String subtitle;
  final List<DeckSlide> slides;
  final String problem;
  final int cost;
  const AiDeck(this.title, this.subtitle, this.slides, this.problem, this.cost);
}

AiDeck parseDeckResponse(Map<String, dynamic> j) {
  final slides = [for (final s in (j['slides'] as List?) ?? const []) if (s is Map) DeckSlide.fromJson(s)];
  return AiDeck('${j['title'] ?? ''}'.trim(), '${j['subtitle'] ?? ''}'.trim(), slides, '${j['problem'] ?? ''}'.trim(),
      (j['cost'] as num?)?.toInt() ?? math.max(1, (slides.length / 5).ceil()));
}

/// Sunucudan sunumu ister. Hak: 5 slayt = 1 soru hakkı.
Future<AiDeck> generateAiDeck(
  BankNote note,
  DeckOptions o, {
  required AiUsage usage,
  required AiTier tier,
  List<Uint8List> pageImages = const [],
  BankStore? store,
  http.Client? client,
  String? url,
}) async {
  final base = (url ?? aiServiceUrl).trim();
  if (base.isEmpty) throw AiException(tr('Soru üretme hizmeti henüz açılmadı. Yakında kullanılabilecek.'));
  // Cihaz kimliği ve hak sayacı yüklenmeden istek giderse sunucu 'bad_device' döner.
  if (!usage.loaded || usage.device.isEmpty) await usage.load();
  final need = math.max(1, (o.count / 5).ceil());
  if (usage.remaining(tier) < need) throw AiException(quotaMessage(tier), quota: true);
  final st = store ?? BankStore.instance;
  final raws = [
    ...[for (final id in note.imageIds) st.imageBytes(id)].whereType<Uint8List>(),
    ...pageImages,
  ].take(6).toList();
  final images = raws.isEmpty ? const <String>[] : await shrinkAllForAi(raws);
  if (note.body.trim().length < 80 && images.isEmpty) {
    throw AiException(tr('Belge çok kısa. Sunum için biraz daha metin ya da sayfa gerekli.'));
  }
  final c = client ?? http.Client();
  http.Response r;
  try {
    r = await c
        .post(
          Uri.parse('${base.replaceAll(RegExp(r'/+$'), '')}/uret'),
          headers: {'content-type': 'application/json', 'x-netice-app': 'netice-app-1', 'x-netice-device': usage.device},
          body: jsonEncode(deckRequestBody(note, o, images: images)),
        )
        .timeout(const Duration(seconds: 300));
  } on SocketException {
    throw AiServiceException(tr('İnternet bağlantısı yok. Yapay zekâyla sunum için internete bağlanın ya da "Başlıklardan" yolunu seçin.'));
  } on http.ClientException {
    throw AiServiceException(tr('İnternet bağlantısı yok. Yapay zekâyla sunum için internete bağlanın ya da "Başlıklardan" yolunu seçin.'));
  } catch (_) {
    throw AiServiceException(tr('Sunucu zamanında yanıt vermedi. Daha az slaytla yeniden deneyin.'));
  } finally {
    if (client == null) c.close();
  }
  Map<String, dynamic> j;
  try {
    j = jsonDecode(utf8.decode(r.bodyBytes)) as Map<String, dynamic>;
  } catch (_) {
    throw AiServiceException('${tr('Sunucudan beklenmeyen yanıt geldi. Biraz sonra yeniden deneyin.')} (HTTP ${r.statusCode})');
  }
  if (r.statusCode != 200) {
    final code = j['error'];
    if (code == 'quota') usage.syncServer((j['used'] as num?)?.toInt() ?? AiUsage.aiMonthlyLimit);
    final msg = switch (code) {
        'quota' => tr('Bu ayki soru üretme hakkınız doldu. Gelecek ay yenilenir.'),
        'busy' => tr('Hizmet şu an çok yoğun. Biraz sonra yeniden deneyin.'),
        'too_short' => tr('Belge çok kısa. Sunum için biraz daha metin ya da sayfa gerekli.'),
        'refused' => tr('Bu belgeden sunum hazırlanamadı. Belgenin ders içeriği olduğundan emin olun.'),
        'incomplete' => tr('Yanıt yarım kaldı. Daha az slaytla yeniden deneyin.'),
        'not_configured' => tr('Soru üretme hizmeti henüz açılmadı. Yakında kullanılabilecek.'),
        // Sunucu henüz güncellenmediyse sunum modunu tanımaz.
        'bad_count' => tr('Sunum hizmeti henüz açılmadı. Şimdilik "Başlıklardan" yolunu kullanın.'),
        'too_long' => tr('Belge yapay zekâ için çok uzun. Belgeyi bölümlere ayırıp her bölümden ayrı sunum hazırlayın.'),
        'bad_image' || 'too_many_images' => tr('Belgenin sayfa görselleri gönderilemedi. Biraz sonra yeniden deneyin.'),
        _ => '${tr('Sunum hazırlanamadı. Biraz sonra yeniden deneyin.')} (${code ?? 'HTTP ${r.statusCode}'})',
      };
    // Kota ve içerik dışındaki hatalarda sunum internetsiz yoldan yine hazırlanabilir.
    const userSide = {'quota', 'too_short', 'refused', 'too_long'};
    if (userSide.contains(code)) throw AiException(msg, quota: code == 'quota');
    throw AiServiceException(msg);
  }
  final d = parseDeckResponse(j);
  usage.record(d.cost, tier);
  final used = (j['used'] as num?)?.toInt();
  if (used != null) usage.syncServer(used);
  return d;
}

/// Yeni sunum: kapak + içerik + kapanış.
Deck newDeck({
  required String name,
  String subtitle = '',
  String author = '',
  String? noteId,
  required List<DeckSlide> content,
  String themeId = 'ferah',
  DeckLogo logo = DeckLogo.netice,
  String? logoId,
}) {
  final now = DateTime.now();
  return Deck(
    id: BankStore.newId('d'),
    name: name,
    subtitle: subtitle,
    author: author,
    noteId: noteId,
    themeId: themeId,
    logo: logo,
    logoId: logoId,
    slides: [
      DeckSlide(kind: SlideKind.cover, title: name, text: subtitle),
      ...content,
      DeckSlide(kind: SlideKind.end, title: tr('Teşekkürler'), text: tr('Sorularınız?')),
    ],
    created: now,
    updated: now,
  );
}
