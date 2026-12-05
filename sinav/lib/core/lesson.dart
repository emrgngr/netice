import 'package:flutter/services.dart' show rootBundle;

/// Ayrıntılı konu anlatımı: `assets/anlatim/<konu kimliği>.md`.
///
/// Biçim (Markdown'ın küçük bir alt kümesi, yazarlar için kolay):
///   `## Bölüm`  `### Alt başlık`  paragraf  `- madde`  `1. madde`
///   `| tablo | satırı |` (ilk satır başlık, `|---|` ayırıcı)
///   `:::ornek Başlık` … `---` (çözüm başlar) … `:::`
///   `:::dikkat`, `:::bilgi`, `:::akilda`, `:::dayanak` kutuları
///   satır içinde `**kalın**` ve `*eğik*`.
sealed class LessonBlock {
  const LessonBlock();
}

class LHeading extends LessonBlock {
  final String text;
  final int level; // 2 bölüm, 3 alt başlık
  const LHeading(this.text, this.level);
}

class LPara extends LessonBlock {
  final String text;
  const LPara(this.text);
}

class LList extends LessonBlock {
  final List<String> items;
  final bool numbered;
  const LList(this.items, this.numbered);
}

class LTable extends LessonBlock {
  final List<String> header;
  final List<List<String>> rows;
  const LTable(this.header, this.rows);
}

/// Çoktan seçmeli örnekte A) … E) şıkları.
class LOptions extends LessonBlock {
  final List<(String, String)> items; // (harf, metin)
  const LOptions(this.items);
}

enum BoxKind { ornek, dikkat, bilgi, akilda, dayanak }

class LBox extends LessonBlock {
  final BoxKind kind;
  final String title;
  final List<LessonBlock> body;
  final List<LessonBlock> solution; // yalnız örneklerde
  const LBox(this.kind, this.title, this.body, this.solution);
}

class Lesson {
  final List<LessonBlock> blocks;
  final int words;
  const Lesson(this.blocks, this.words);

  /// Okuma süresi (dakika), dakikada ~170 kelime.
  int get minutes => (words / 170).ceil().clamp(1, 600);

  List<LHeading> get sections => [for (final b in blocks) if (b is LHeading && b.level == 2) b];

  static final Map<String, Lesson?> _cache = {};
  static final _opt = RegExp(r'^([A-E])\) (.*)$');
  static final _premise = RegExp(r'^(I{1,3}|IV|V|VI{0,3})[.)] ');

  /// Konunun anlatımı; yoksa null.
  static Future<Lesson?> load(String topicId) async {
    if (_cache.containsKey(topicId)) return _cache[topicId];
    Lesson? l;
    try {
      l = parse(await rootBundle.loadString('assets/anlatim/$topicId.md'));
    } catch (_) {
      l = null;
    }
    return _cache[topicId] = l;
  }

  static Lesson parse(String src) {
    final lines = src.replaceAll('\r\n', '\n').split('\n');
    var i = 0;
    final words = RegExp(r'\S+').allMatches(src).length;

    List<LessonBlock> parseUntil(bool Function(String) stop) {
      final out = <LessonBlock>[];
      final para = <String>[];
      void flush() {
        if (para.isNotEmpty) {
          out.add(LPara(para.join(' ')));
          para.clear();
        }
      }

      while (i < lines.length) {
        final raw = lines[i];
        final t = raw.trim();
        if (stop(t)) {
          flush();
          return out;
        }
        if (t.isEmpty) {
          flush();
          i++;
        } else if (t.startsWith(':::') && t.length > 3) {
          flush();
          final head = t.substring(3).trim();
          final sp = head.indexOf(' ');
          final kindName = sp < 0 ? head : head.substring(0, sp);
          final title = sp < 0 ? '' : head.substring(sp + 1).trim();
          final kind = BoxKind.values.firstWhere((k) => k.name == kindName, orElse: () => BoxKind.bilgi);
          i++;
          final body = parseUntil((s) => s == ':::' || (kind == BoxKind.ornek && s == '---'));
          var sol = <LessonBlock>[];
          if (i < lines.length && lines[i].trim() == '---') {
            i++;
            sol = parseUntil((s) => s == ':::');
          }
          if (i < lines.length) i++; // kapanış :::
          out.add(LBox(kind, title, body, sol));
        } else if (t.startsWith('### ')) {
          flush();
          out.add(LHeading(t.substring(4).trim(), 3));
          i++;
        } else if (t.startsWith('## ')) {
          flush();
          out.add(LHeading(t.substring(3).trim(), 2));
          i++;
        } else if (t.startsWith('# ')) {
          flush();
          out.add(LHeading(t.substring(2).trim(), 2));
          i++;
        } else if (_opt.hasMatch(t)) {
          flush();
          final items = <(String, String)>[];
          while (i < lines.length) {
            final m = _opt.firstMatch(lines[i].trim());
            if (m == null) break;
            items.add((m.group(1)!, m.group(2)!.trim()));
            i++;
          }
          out.add(LOptions(items));
        } else if (t.startsWith('|')) {
          flush();
          final rows = <List<String>>[];
          while (i < lines.length && lines[i].trim().startsWith('|')) {
            final r = lines[i].trim();
            final cells = r.substring(1, r.endsWith('|') ? r.length - 1 : r.length).split('|').map((x) => x.trim()).toList();
            if (!cells.every((x) => RegExp(r'^:?-{2,}:?$').hasMatch(x))) rows.add(cells);
            i++;
          }
          if (rows.isNotEmpty) out.add(LTable(rows.first, rows.skip(1).toList()));
        } else if (RegExp(r'^[-*•] ').hasMatch(t) || RegExp(r'^\d+[.)] ').hasMatch(t)) {
          flush();
          final numbered = RegExp(r'^\d+[.)] ').hasMatch(t);
          final items = <String>[];
          while (i < lines.length) {
            final s = lines[i].trim();
            final m = numbered ? RegExp(r'^\d+[.)] (.*)$').firstMatch(s) : RegExp(r'^[-*•] (.*)$').firstMatch(s);
            if (m != null) {
              items.add(m.group(1)!.trim());
            } else if (s.isNotEmpty && items.isNotEmpty && lines[i].startsWith('  ')) {
              items[items.length - 1] = '${items.last} $s'; // devam satırı
            } else {
              break;
            }
            i++;
          }
          out.add(LList(items, numbered));
        } else if (_premise.hasMatch(t)) {
          // Öncüllü sorularda I., II., III. satırları alt alta kalsın.
          flush();
          para.add(t);
          flush();
          i++;
        } else {
          para.add(t);
          i++;
        }
      }
      flush();
      return out;
    }

    return Lesson(parseUntil((_) => false), words);
  }
}
