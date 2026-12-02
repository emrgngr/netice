/// Sorunun ders notundaki kaynağını bulur: notun hangi bölümünde (başlık)
/// ve hangi cümlesine dayandığı. Cevap anahtarında "Kaynak" olarak basılır.
///
/// Yapay zekâ sorunun dayandığı cümleyi verirse o cümle notta aranır (boşluk,
/// büyük/küçük harf ve tırnak farkları önemsenmez). Vermezse ya da cümle
/// notta bulunamazsa, soru kökü, cevap ve çözümle en çok kelimesi ortak
/// cümle seçilir. Hepsi cihazda çalışır, internet gerekmez.
library;

import 'dart:math' as math;

import 'bank_models.dart';
import 'note_split.dart';

class NoteSource {
  /// Bölüm başlığı (bulunamazsa boş).
  final String section;

  /// Nottan aynen alınmış cümle(ler).
  final String quote;
  const NoteSource(this.section, this.quote);

  bool get isEmpty => section.isEmpty && quote.isEmpty;
}

/// Alıntı en fazla bu kadar karakter olur (cevap anahtarında yer kaplamasın).
const noteQuoteMax = 320;

class _Sentence {
  final int start;
  final String text;
  const _Sentence(this.start, this.text);
}

final _word = RegExp(r'[\p{L}\p{N}]+', unicode: true);

String _fold(String s) =>
    s.toLowerCase().replaceAll('ı', 'i').replaceAll('İ'.toLowerCase(), 'i').replaceAll(RegExp(r'[“”„"«»‘’`´]'), "'").replaceAll(RegExp(r'\s+'), ' ').trim();

Set<String> _words(String s) => {
  for (final m in _word.allMatches(_fold(s)))
    if (m.group(0)!.length >= 3) m.group(0)!,
};

/// Notu cümlelere böler (madde satırları da ayrı cümle sayılır).
List<_Sentence> _sentences(String body) {
  final out = <_Sentence>[];
  final re = RegExp(r'[^\n.!?…]+(?:[.!?…]+|\n|$)');
  for (final m in re.allMatches(body)) {
    final t = m.group(0)!.trim();
    if (t.isEmpty || !_word.hasMatch(t)) continue;
    out.add(_Sentence(m.start + m.group(0)!.indexOf(t), t));
  }
  return out;
}

/// [offset] konumundan önceki en yakın başlık satırı.
String sectionAt(String body, int offset) {
  final before = body.substring(0, offset.clamp(0, body.length));
  final lines = before.split('\n');
  // Konumun bulunduğu satırın kendisi başlık sayılmaz (cümlenin başı olabilir).
  for (var i = lines.length - 2; i >= 0; i--) {
    final l = lines[i].trim().replaceFirst(RegExp(r'^[#•\-*]+\s*'), '');
    if (l.isNotEmpty && looksLikeHeading(l)) return l;
  }
  return '';
}

String _trimQuote(String q) {
  final s = q.replaceAll(RegExp(r'\s+'), ' ').trim();
  if (s.length <= noteQuoteMax) return s;
  final cut = s.lastIndexOf(' ', noteQuoteMax - 1);
  return '${s.substring(0, cut > noteQuoteMax ~/ 2 ? cut : noteQuoteMax - 1)}…';
}

/// Katlanmış not metni ve her harfin asıl konumu (aynı not için bir kez).
(String, List<int>)? _foldCache;
String? _foldCacheBody;

(String, List<int>) _foldWithMap(String body) {
  if (_foldCacheBody == body && _foldCache != null) return _foldCache!;
  final map = <int>[];
  final sb = StringBuffer();
  var lastSpace = true;
  final space = RegExp(r'\s');
  for (var i = 0; i < body.length; i++) {
    final ch = body[i];
    if (space.hasMatch(ch)) {
      if (lastSpace) continue;
      lastSpace = true;
      map.add(i);
      sb.write(' ');
      continue;
    }
    lastSpace = false;
    final f = _fold(ch);
    final out = f.isEmpty ? ' ' : f;
    for (var k = 0; k < out.length; k++) {
      map.add(i);
    }
    sb.write(out);
  }
  _foldCacheBody = body;
  return _foldCache = (sb.toString(), map);
}

/// [quote] notta geçiyorsa başladığı yer (boşluk/harf farkları önemsiz).
int? findQuote(String body, String quote) {
  final q = _fold(quote).replaceAll(RegExp(r'[.!?…]+$'), '');
  if (q.length < 8) return null;
  final (folded, map) = _foldWithMap(body);
  final idx = folded.indexOf(q);
  if (idx < 0 || idx >= map.length) return null;
  return map[idx];
}

/// Sorunun notta dayandığı yeri bulur. [hintQuote] / [hintSection] yapay
/// zekânın verdiği alıntı ve bölümdür (boş olabilir).
NoteSource locateInNote(BankNote note, BankQuestion q, {String hintQuote = '', String hintSection = ''}) {
  final body = note.body.replaceAll('\r\n', '\n');
  final hq = hintQuote.trim();
  final hs = hintSection.trim();
  if (body.trim().isEmpty) return NoteSource(hs, _trimQuote(hq));

  // 1) Yapay zekânın verdiği cümle notta aynen geçiyorsa onu kullan.
  if (hq.isNotEmpty) {
    final at = findQuote(body, hq);
    if (at != null) {
      final sec = sectionAt(body, at);
      return NoteSource(sec.isNotEmpty ? sec : hs, _trimQuote(hq));
    }
  }

  // 2) En çok ortak kelimesi olan cümle (ve gerekirse yanındaki).
  final sents = _sentences(body);
  if (sents.isEmpty) return NoteSource(hs, _trimQuote(hq));
  final df = <String, int>{};
  final sw = [for (final s in sents) _words(s.text)];
  for (final w in sw) {
    for (final x in w) {
      df[x] = (df[x] ?? 0) + 1;
    }
  }
  final parts = q.parent ?? q;
  final query = <String>{
    ..._words(hq),
    ..._words(parts.text),
    ..._words(parts.answerLabel.length > 3 ? parts.answerLabel : ''),
    for (final c in parts.correct)
      if (c >= 0 && c < parts.choices.length) ..._words(parts.choices[c]),
    for (final it in parts.items) ..._words(it),
    if (parts.answerText.isNotEmpty) ..._words(parts.answerText),
    ..._words(parts.solution),
  };
  // Doğru cevabın kelimeleri daha ağır basar.
  final answerWords = <String>{
    for (final c in parts.correct)
      if (c >= 0 && c < parts.choices.length) ..._words(parts.choices[c]),
    ..._words(parts.answerText),
    ..._words(hq),
  };
  if (query.isEmpty) return NoteSource(hs, _trimQuote(hq));
  final n = sents.length;
  var best = -1;
  var bestScore = 0.0;
  for (var i = 0; i < n; i++) {
    var sc = 0.0;
    for (final w in sw[i]) {
      if (!query.contains(w)) continue;
      final idf = math.log(1 + n / (df[w] ?? 1));
      sc += answerWords.contains(w) ? idf * 1.6 : idf;
    }
    // Çok uzun cümleler kelime sayısıyla şişmesin.
    sc /= math.sqrt(math.max(4, sw[i].length) / 4);
    if (sc > bestScore) {
      bestScore = sc;
      best = i;
    }
  }
  if (best < 0 || bestScore < 1.0) return NoteSource(hs, _trimQuote(hq));
  var text = sents[best].text;
  // Çok kısa cümle (ör. madde başlığı) ise ardındaki cümleyle birlikte.
  if (text.length < 60 && best + 1 < n) text = '$text ${sents[best + 1].text}';
  final sec = sectionAt(body, sents[best].start);
  return NoteSource(sec.isNotEmpty ? sec : hs, _trimQuote(text));
}

/// Soruya notun kaynak bilgisini yazar (not adı, bölüm, cümle).
BankQuestion withNoteSource(BankQuestion q, BankNote note, {String hintQuote = '', String hintSection = '', int image = 0}) {
  final s = locateInNote(note, q, hintQuote: hintQuote, hintSection: hintSection);
  final fromImage = image > 0 && image <= note.imageIds.length;
  return q.copyWith(
    noteId: note.id,
    source: note.displayTitle,
    sourceSection: s.section == note.displayTitle ? '' : s.section,
    // Görselden üretilen soruda metinden tahmin edilen cümle yanıltıcı olur.
    sourceQuote: fromImage && hintQuote.trim().isEmpty ? '' : s.quote,
    sourceImage: fromImage ? image : 0,
  );
}

/// Alıntının nottaki paragrafı: öğrenci cevabı gördüğünde notun ilgili
/// bölümünü okuyabilsin diye. Alıntı bulunamazsa boş döner. En çok
/// [max] karakter; alıntı ortada kalacak şekilde kırpılır.
String noteExcerpt(BankNote note, String quote, {int max = 700}) {
  final body = note.body.replaceAll('\r\n', '\n');
  if (body.trim().isEmpty || quote.trim().isEmpty) return '';
  final at = findQuote(body, quote);
  if (at == null) return '';
  var start = body.lastIndexOf('\n\n', at);
  start = start < 0 ? 0 : start + 2;
  var end = body.indexOf('\n\n', at);
  if (end < 0) end = body.length;
  if (end - start > max) {
    final half = max ~/ 2;
    final s = math.max(start, at - half);
    final e = math.min(end, s + max);
    final cut = body.substring(s, e).trim();
    return '${s > start ? '… ' : ''}$cut${e < end ? ' …' : ''}';
  }
  return body.substring(start, end).trim();
}
