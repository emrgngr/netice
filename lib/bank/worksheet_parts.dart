// Çalışma föyü için uzun notların bölümleri: kullanıcı föye girecek
// bölümleri seçebilsin (ör. kanun metninin yalnız bazı maddeleri).
library;

import 'bank_models.dart';
import 'note_outline.dart';

/// Notun bir bölümü: gövdede [start]–[end] arası.
class WorksheetPart {
  final String title;
  final int start;
  final int end;

  /// Alt başlık mı (girintili gösterilir)?
  final bool sub;
  const WorksheetPart(this.title, this.start, this.end, {this.sub = false});

  int get length => end - start;
}

/// Kanun, yönetmelik gibi metinlerdeki madde başları ("Madde 12 –", "MADDE 12-").
final _article = RegExp(r'^\s*(?:madde|MADDE|Madde|article|Article|ARTICLE|Art\.)\s+(\d+)\b', multiLine: true);

/// Föyde bir bölümün ortalama uzunluğu (karakter; yaklaşık 8–10 sayfa).
const _chunk = 30000;

/// Notun föyde seçilebilecek bölümleri. Kısa notlarda boş döner (bölüm
/// seçmeye gerek yok). Sırasıyla denenir:
///  1) metindeki başlıklar (Ünite, BÖLÜM, numaralı başlıklar…),
///  2) kanun maddeleri ("Madde 1–20", "Madde 21–40"…),
///  3) eşit uzunlukta parçalar ("Bölüm 1", "Bölüm 2"…; ilk satırıyla).
List<WorksheetPart> worksheetPartsOf(BankNote n, {int minLength = 12000}) {
  final body = n.body;
  if (body.length < minLength) return const [];

  // 1) Başlıklar. Başlık sayısı çok fazlaysa (her madde başlığı vb.)
  // liste kullanışsız olur; o zaman madde ya da uzunluk yolu seçilir.
  final heads = noteOutline(body);
  if (heads.length >= 2 && heads.length <= 120) {
    final out = <WorksheetPart>[];
    final intro = body.substring(0, heads.first.offset).trim().length > 200;
    if (intro) out.add(WorksheetPart(_firstLine(body, 0), 0, heads.first.offset));
    for (var i = 0; i < heads.length; i++) {
      final end = i + 1 < heads.length ? heads[i + 1].offset : body.length;
      // Kısa giriş (kanun adı, tarih…) ilk bölüme katılır, kaybolmaz.
      final start = i == 0 && !intro ? 0 : heads[i].offset;
      out.add(WorksheetPart(heads[i].title, start, end, sub: heads[i].sub));
    }
    // Başlıklar metnin küçük bir kısmını bölüyorsa (ör. tek büyük bölüm) yetmez.
    final biggest = out.fold<int>(0, (m, p) => p.length > m ? p.length : m);
    if (biggest <= _chunk * 4) return _merged(out);
  }

  // 2) Kanun maddeleri: ~20 madde ya da ~30.000 karakterlik gruplar.
  final arts = _article.allMatches(body).toList();
  if (arts.length >= 8) {
    final out = <WorksheetPart>[];
    final intro = body.substring(0, arts.first.start).trim().length > 200;
    if (intro) out.add(WorksheetPart(_firstLine(body, 0), 0, arts.first.start));
    var i = 0;
    while (i < arts.length) {
      final from = arts[i];
      var j = i;
      while (j + 1 < arts.length && j - i < 19 && arts[j + 1].start - from.start < _chunk) {
        j++;
      }
      final end = j + 1 < arts.length ? arts[j + 1].start : body.length;
      final a = from.group(1)!, b = arts[j].group(1)!;
      final word = from.group(0)!.trim().split(RegExp(r'\s+')).first;
      final label = word.toUpperCase() == word ? '${word[0]}${word.substring(1).toLowerCase()}' : word;
      // Kısa giriş (kanun adı, tarih…) ilk gruba katılır, kaybolmaz.
      out.add(WorksheetPart(a == b ? '$label $a' : '$label $a–$b', out.isEmpty ? 0 : from.start, end));
      i = j + 1;
    }
    return out;
  }

  // 3) Eşit parçalar: paragraf ya da satır sonundan bölünür.
  final out = <WorksheetPart>[];
  var start = 0;
  while (start < body.length) {
    var end = start + _chunk;
    if (end >= body.length) {
      end = body.length;
    } else {
      final para = body.lastIndexOf('\n\n', end);
      final line = body.lastIndexOf('\n', end);
      if (para > start + _chunk ~/ 2) {
        end = para;
      } else if (line > start + _chunk ~/ 2) {
        end = line;
      }
    }
    out.add(WorksheetPart(_firstLine(body, start), start, end));
    start = end;
  }
  return out;
}

/// Çok kısa (200 karakterden az) başlık bölümlerini bir sonrakiyle birleştirmez;
/// yalnız boş bölümleri atar.
List<WorksheetPart> _merged(List<WorksheetPart> parts) => [for (final p in parts) if (p.length > 0) p];

String _firstLine(String body, int from) {
  final rest = body.substring(from, from + 400 > body.length ? body.length : from + 400).trimLeft();
  final nl = rest.indexOf('\n');
  var s = (nl < 0 ? rest : rest.substring(0, nl)).trim();
  if (s.length > 60) s = '${s.substring(0, 57)}…';
  return s;
}

/// Seçili bölümlerden oluşan not (gövde yalnız seçilenler). Hepsi seçiliyse
/// not olduğu gibi döner.
BankNote noteWithParts(BankNote n, List<WorksheetPart> parts, Set<int> selected) {
  if (parts.isEmpty || selected.length == parts.length) return n;
  final b = StringBuffer();
  for (var i = 0; i < parts.length; i++) {
    if (!selected.contains(i)) continue;
    if (b.isNotEmpty) b.write('\n\n');
    b.write(n.body.substring(parts[i].start, parts[i].end).trim());
  }
  return n.copyWith(body: b.toString());
}

/// Föyün yaklaşık sayfa sayısı (A4; yazı boyutu çarpanı [scale]).
int estimateWorksheetPages(Iterable<BankNote> notes, {double scale = 1, bool images = true, int noteLines = 0}) {
  var chars = 0, lines = 0, imgs = 0;
  for (final n in notes) {
    chars += n.body.length;
    lines += '\n'.allMatches(n.body).length;
    if (images) imgs += n.imageIds.length;
  }
  final count = notes.length;
  final pages = chars * scale * scale / 5000 + lines * scale / 150 + imgs * 0.45 + count * (0.08 + noteLines * 0.03);
  return pages.ceil().clamp(1, 1 << 30);
}
