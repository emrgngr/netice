import 'rank_order.dart';
import '../l10n/l10n.dart';
import 'batch_forms.dart';
import 'models.dart';
import 'scoring.dart';
import 'store.dart';

/// Okunan (işaretli) formların toplu çıktısı: sınav SONRASI, seçilen
/// derslerin ve sınıfların okutulmuş kâğıtlarını tek PDF'te (ya da sınıf,
/// ders veya öğrenci başına ayrı PDF'lerle ZIP'te) verir. Kâğıdın
/// fotoğrafının üstüne doğru/yanlış/boş işaretleri çizilebilir.

/// Kâğıtların sırası.
enum MarkedOrder {
  /// Sınıf › ders › öğrenci (sınıf dosyası).
  classExam,

  /// Ders › sınıf › öğrenci (ders öğretmenine).
  examClass,

  /// Sınıf › öğrenci › dersleri (öğrenci dosyası / veli toplantısı).
  student,
}

/// Bir sınıf içinde öğrencilerin sırası.
enum MarkedSort { number, firstName, lastName, scoreDesc, scoreAsc }

/// Ayırıcı (kapak) sayfa.
enum MarkedDivider { none, perGroup, perClass, perExam, perStudent }

/// Bir A4'e kaç form.
enum MarkedLayout {
  /// Dikey A4'e bir form; üstte öğrenci bilgisi, altta açıklama.
  one,

  /// Yatay A4'e yan yana iki form (kâğıt tasarrufu).
  two,
}

/// Çıktı: tek PDF ya da ayrı PDF'lerden oluşan ZIP.
enum MarkedOutput { pdf, zipClass, zipExam, zipStudent }

class MarkedOptions {
  final MarkedOrder order;
  final MarkedSort sort;
  final MarkedDivider divider;
  final MarkedLayout layout;
  final MarkedOutput output;

  /// Doğru/yanlış/boş halkaları kâğıdın üstüne çizilsin (kapalıysa okutulan fotoğraf olduğu gibi).
  final bool marks;

  /// Formun üstünde öğrenci adı, numarası ve puan satırı.
  final bool header;

  /// Altta işaret açıklaması (yeşil = doğru…).
  final bool legend;

  /// Öğrenciyle eşleşmemiş kâğıtlar da (sınıfın sonunda) eklensin.
  final bool unmatched;

  /// Çift yüzlü baskı: her bölüm yeni yaprağın ön yüzünden başlar.
  final bool duplex;

  const MarkedOptions({
    this.order = MarkedOrder.classExam,
    this.sort = MarkedSort.number,
    this.divider = MarkedDivider.perGroup,
    this.layout = MarkedLayout.one,
    this.output = MarkedOutput.pdf,
    this.marks = true,
    this.header = true,
    this.legend = true,
    this.unmatched = false,
    this.duplex = false,
  });

  MarkedOptions copyWith({
    MarkedOrder? order,
    MarkedSort? sort,
    MarkedDivider? divider,
    MarkedLayout? layout,
    MarkedOutput? output,
    bool? marks,
    bool? header,
    bool? legend,
    bool? unmatched,
    bool? duplex,
  }) =>
      MarkedOptions(
        order: order ?? this.order,
        sort: sort ?? this.sort,
        divider: divider ?? this.divider,
        layout: layout ?? this.layout,
        output: output ?? this.output,
        marks: marks ?? this.marks,
        header: header ?? this.header,
        legend: legend ?? this.legend,
        unmatched: unmatched ?? this.unmatched,
        duplex: duplex ?? this.duplex,
      );
}

/// Bir okutulmuş kâğıt.
class MarkedItem {
  final BatchExamGroup group;
  final Exam exam;
  final Result result;
  final Student? student;
  const MarkedItem(this.group, this.exam, this.result, this.student);

  String get className => student?.className ?? exam.className;
  String get studentKey => student?.id ?? 'x:${identityHashCode(result.sheet)}';
  String get studentName =>
      student?.fullName ??
      ((result.sheet.readNumber ?? '').isEmpty ? tr('Eşleşmeyen kâğıt') : '${tr('Eşleşmeyen kâğıt')} (${result.sheet.readNumber})');
}

/// PDF'e girecek bir sayfa.
sealed class MarkedPage {
  const MarkedPage();
}

class MarkedDividerPage extends MarkedPage {
  final String title;
  final String subtitle;
  final String badge;
  const MarkedDividerPage(this.title, this.subtitle, this.badge);
}

/// Bir ya da (yan yana) iki kâğıt.
class MarkedSheetPage extends MarkedPage {
  final List<MarkedItem> items;
  const MarkedSheetPage(this.items);
}

/// Seçimin özeti ve sıralı kâğıtlar.
class MarkedPlan {
  final List<MarkedItem> items;

  /// Okunmuş ama fotoğrafı saklanmamış kâğıt sayısı (çıktıya giremez).
  final int noImage;

  /// Seçilen ders + sınıflardan kâğıdı hiç okunmamış olanlar.
  final int emptyCells;
  const MarkedPlan(this.items, this.noImage, this.emptyCells);

  bool get isEmpty => items.isEmpty;
  int get exams => {for (final i in items) i.group.key}.length;
  int get classes => {for (final i in items) i.className}.length;
  int get students => {for (final i in items) i.studentKey}.length;
}

/// Okunmuş kâğıdı olan dersler (aynı sınavın şubeleri tek ders sayılır).
List<BatchExamGroup> markedExamGroups(AppStore store) =>
    [for (final g in batchExamGroups(store.exams)) if (g.exams.any((e) => store.resultsOf(e).isNotEmpty)) g];

/// Okunmuş kâğıdı olan sınıflar.
List<String> markedClasses(AppStore store, List<BatchExamGroup> groups) {
  final out = <String>{
    for (final g in groups)
      for (final e in g.exams)
        if (store.resultsOf(e).isNotEmpty) e.className,
  }.toList()
    ..sort(_natural);
  return out;
}

/// "9-A" < "10-A": sayıları sayı olarak karşılaştırır.
int _natural(String a, String b) {
  final re = RegExp(r'\d+|\D+');
  final x = re.allMatches(a).map((m) => m[0]!).toList(), y = re.allMatches(b).map((m) => m[0]!).toList();
  for (var i = 0; i < x.length && i < y.length; i++) {
    final n = int.tryParse(x[i]), m = int.tryParse(y[i]);
    final c = n != null && m != null ? n.compareTo(m) : x[i].toLowerCase().compareTo(y[i].toLowerCase());
    if (c != 0) return c;
  }
  return x.length.compareTo(y.length);
}

int _numCmp(Student a, Student b) {
  final c = (int.tryParse(a.number) ?? 1 << 30).compareTo(int.tryParse(b.number) ?? 1 << 30);
  return c != 0 ? c : a.number.compareTo(b.number);
}

/// Seçilen dersler × sınıflar için kâğıtları sıralar.
MarkedPlan planMarkedSheets(
  AppStore store,
  List<BatchExamGroup> groups,
  List<String> classes,
  MarkedOptions o, {
  required bool Function(Result r) hasImage,
}) {
  var noImage = 0, emptyCells = 0;
  // (ders, sınıf) → kâğıtlar
  final cells = <(int, int), List<MarkedItem>>{};
  for (final (gi, g) in groups.indexed) {
    for (final (ci, c) in classes.indexed) {
      final e = g.inClass(c);
      if (e == null) continue;
      final rs = store.resultsOf(e);
      if (rs.isEmpty) {
        emptyCells++;
        continue;
      }
      final list = <MarkedItem>[];
      for (final r in rs) {
        final s = store.studentById[r.sheet.studentId];
        if (s == null && !o.unmatched) continue;
        if (!hasImage(r)) {
          noImage++;
          continue;
        }
        list.add(MarkedItem(g, e, r, s));
      }
      if (list.isNotEmpty) cells[(gi, ci)] = _sortItems(list, o.sort);
    }
  }

  final out = <MarkedItem>[];
  switch (o.order) {
    case MarkedOrder.classExam:
      for (var ci = 0; ci < classes.length; ci++) {
        for (var gi = 0; gi < groups.length; gi++) {
          out.addAll(cells[(gi, ci)] ?? const []);
        }
      }
    case MarkedOrder.examClass:
      for (var gi = 0; gi < groups.length; gi++) {
        for (var ci = 0; ci < classes.length; ci++) {
          out.addAll(cells[(gi, ci)] ?? const []);
        }
      }
    case MarkedOrder.student:
      for (var ci = 0; ci < classes.length; ci++) {
        final all = [
          for (var gi = 0; gi < groups.length; gi++) ...?cells[(gi, ci)],
        ];
        // Öğrenci sırası: o sınıfta seçilen sıralama (puan sıralamasında ortalama puan).
        final byStudent = <String, List<MarkedItem>>{};
        for (final it in all) {
          byStudent.putIfAbsent(it.studentKey, () => []).add(it);
        }
        final keys = byStudent.keys.toList();
        double avg(String k) {
          final l = byStudent[k]!;
          return l.fold<double>(0, (a, b) => a + b.result.score) / l.length;
        }

        keys.sort((a, b) {
          final x = byStudent[a]!.first, y = byStudent[b]!.first;
          if ((x.student == null) != (y.student == null)) return x.student == null ? 1 : -1;
          final c = switch (o.sort) {
            MarkedSort.scoreDesc => avg(b).compareTo(avg(a)),
            MarkedSort.scoreAsc => avg(a).compareTo(avg(b)),
            _ => _cmp(x, y, o.sort),
          };
          return c != 0 ? c : x.studentName.compareTo(y.studentName);
        });
        for (final k in keys) {
          out.addAll(byStudent[k]!);
        }
      }
  }
  return MarkedPlan(out, noImage, emptyCells);
}

int _cmp(MarkedItem x, MarkedItem y, MarkedSort sort) {
  final a = x.student, b = y.student;
  if (a == null || b == null) {
    if (a == null && b == null) return 0;
    return a == null ? 1 : -1;
  }
  return switch (sort) {
    MarkedSort.number => _numCmp(a, b),
    MarkedSort.firstName => a.fullName.toLowerCase().compareTo(b.fullName.toLowerCase()),
    MarkedSort.lastName => a.lastName.toLowerCase().compareTo(b.lastName.toLowerCase()),
    MarkedSort.scoreDesc => _or(y.result.score.compareTo(x.result.score), RankOrder.compare(a, b)),
    MarkedSort.scoreAsc => _or(x.result.score.compareTo(y.result.score), RankOrder.compare(a, b)),
  };
}

List<MarkedItem> _sortItems(List<MarkedItem> l, MarkedSort sort) {
  l.sort((x, y) {
    final c = _cmp(x, y, sort);
    return c != 0 ? c : x.studentName.compareTo(y.studentName);
  });
  return l;
}

/// Kâğıtları sayfalara dizer: ayırıcılar bölüm değişince araya girer;
/// iki form seçiliyse aynı bölümdeki kâğıtlar ikişer ikişer.
List<MarkedPage> layoutMarkedPages(List<MarkedItem> items, MarkedOptions o) {
  String? sectionKey(MarkedItem i) => switch (o.divider) {
        MarkedDivider.none => null,
        MarkedDivider.perGroup => '${i.className}|${i.group.key}',
        MarkedDivider.perClass => i.className,
        MarkedDivider.perExam => o.order == MarkedOrder.examClass ? i.group.key : '${i.className}|${i.group.key}',
        MarkedDivider.perStudent => '${i.className}|${i.studentKey}',
      };
  // Bölümleri ayır.
  final sections = <List<MarkedItem>>[];
  String? last;
  for (final it in items) {
    final k = sectionKey(it) ?? '';
    if (sections.isEmpty || k != last) sections.add([]);
    sections.last.add(it);
    last = k;
  }
  final pages = <MarkedPage>[];
  for (final (si, sec) in sections.indexed) {
    if (o.divider != MarkedDivider.none) {
      final f = sec.first;
      final exams = {for (final i in sec) i.group.key}.length;
      final students = {for (final i in sec) i.studentKey}.length;
      final (title, subtitle) = switch (o.divider) {
        MarkedDivider.perClass => (f.className, tr('{0} ders · {1} öğrenci · {2} kâğıt', [exams, students, sec.length])),
        MarkedDivider.perExam when o.order == MarkedOrder.examClass => (
            f.group.name,
            tr('{0} sınıf · {1} kâğıt', [{for (final i in sec) i.className}.length, sec.length])
          ),
        MarkedDivider.perStudent => (f.studentName, '${f.student?.number ?? '–'} · ${f.className} · ${tr('{0} ders', [exams])}'),
        _ => ('${f.className} · ${f.group.name}', tr('{0} öğrenci · {1} kâğıt', [students, sec.length])),
      };
      pages.add(MarkedDividerPage(title, subtitle, '${si + 1}'));
    }
    if (o.layout == MarkedLayout.two) {
      for (var i = 0; i < sec.length; i += 2) {
        pages.add(MarkedSheetPage(sec.sublist(i, i + 2 > sec.length ? sec.length : i + 2)));
      }
    } else {
      pages.addAll([for (final it in sec) MarkedSheetPage([it])]);
    }
  }
  return pages;
}

/// ZIP çıktısında kâğıtları dosyalara böler: (dosya adı, kâğıtlar).
List<(String, List<MarkedItem>)> splitMarkedItems(List<MarkedItem> items, MarkedOutput output) {
  if (output == MarkedOutput.pdf) return [('', items)];
  final map = <String, (String, List<MarkedItem>)>{};
  for (final it in items) {
    final (key, name) = switch (output) {
      MarkedOutput.zipClass => (it.className, it.className),
      MarkedOutput.zipExam => (it.group.key, it.group.name),
      _ => (
          '${it.className}|${it.studentKey}',
          it.student == null
              ? '${it.className}_${it.studentName}_${identityHashCode(it.result.sheet) % 10000}'
              : '${it.className}_${it.student!.number.trim()}_${it.student!.fullName}'
        ),
    };
    map.putIfAbsent(key, () => (name, [])).$2.add(it);
  }
  return [...map.values];
}

/// Eşitlikte ikinci ölçüt.
int _or(int c, int tie) => c != 0 ? c : tie;
