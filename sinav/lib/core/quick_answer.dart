/// Aramada "Hızlı cevap": kullanıcı bir kavram yazdığında (ör. "ifade alma")
/// sonuç listesinin üstünde konunun hap bilgisinden ve özetinden derlenmiş
/// kısa, kaynaklı bir cevap gösterilir. Yapay zekâ kullanılmaz; metinler
/// uygulamadaki onaylı içerikten gelir, internet gerekmez.
library;

import 'content.dart';
import 'mevzuat_kaynak.dart';
import 'models.dart';
import 'search.dart';

/// Tek bir bilgi parçası: hap kartı ya da özet bölümü.
class QuickPart {
  final String heading;
  final String text;
  const QuickPart(this.heading, this.text);
}

/// Hızlı cevap: ana bilgi, aynı konudan en çok iki ek bilgi ve konunun dayanağı.
class QuickAnswer {
  final Topic topic;
  final QuickPart main;
  final List<QuickPart> more;
  const QuickAnswer(this.topic, this.main, this.more);

  /// Konuya bağlı resmî mevzuat (kanun/yönetmelik); yoksa boş.
  List<Kanun> get kanunlar => kanunlarOf(topic.id);
}

List<SearchEntry>? _index;

/// Hap kartları ve özet bölümleri; mevzuata bağlı konular biraz önde.
List<SearchEntry> _parts(Iterable<Topic> topics) {
  final out = <SearchEntry>[];
  for (final t in topics) {
    final boost = kanunlarOf(t.id).isEmpty ? 0.0 : 2.0;
    for (final h in t.haps) {
      out.add(SearchEntry(SearchKind.hap, h.front, keywords: h.back, subtitle: t.title, ref: (t, QuickPart(h.front, h.back)), boost: boost + (h.hot ? 1 : 0)));
    }
    for (final s in t.summary) {
      out.add(SearchEntry(SearchKind.topic, s.heading, keywords: s.body, subtitle: t.title, ref: (t, QuickPart(s.heading, s.body)), boost: boost - .5));
    }
  }
  return out;
}

/// Sorgu için hızlı cevap; uygun bilgi yoksa null. [topics] verilmezse tüm içerik.
QuickAnswer? quickAnswer(String query, {Iterable<Topic>? topics}) {
  final words = searchWords(query);
  // Tek harfli ya da çok kısa sorgularda (ör. "a", "km") cevap kartı gösterilmez.
  if (words.isEmpty || words.join().length < 4) return null;
  final idx = topics == null ? (_index ??= _parts([for (final s in Content.subjects) ...s.topics])) : _parts(topics);
  final scored = <(SearchEntry, double)>[];
  for (final e in idx) {
    final s = e.score(words);
    if (s != null) scored.add((e, s));
  }
  if (scored.isEmpty) return null;
  scored.sort((a, b) => b.$2.compareTo(a.$2));
  final (best, bestScore) = scored.first;
  // Sözcükler yalnız açıklamanın içinde geçiyorsa (başlıkta hiçbiri yoksa) güven düşük.
  if (bestScore < 4 * words.length) return null;
  final (topic, main) = best.ref as (Topic, QuickPart);
  final more = <QuickPart>[];
  for (final (e, _) in scored.skip(1)) {
    final (t, p) = e.ref as (Topic, QuickPart);
    if (t.id != topic.id || p.text == main.text) continue;
    more.add(p);
    if (more.length == 2) break;
  }
  return QuickAnswer(topic, main, more);
}
