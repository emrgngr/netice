import '../l10n/l10n.dart';
import 'common_exam.dart';
import 'models.dart';
import 'store.dart';

/// Toplu optik form çıktısı: birden çok dersin (sınavın) isimli formlarını,
/// seçilen sınıfların tüm öğrencileri için tek PDF'te basar.
///
/// Bir "ders" ([BatchExamGroup]) aynı sınavın şubelerdeki kopyalarıdır
/// (ortak sınav, aynı commonId). Her sınıfın formu o sınıfın sınavıyla
/// basılır; böylece makine kodu okutulan kâğıdı doğru şubeye kaydeder.

/// Sayfaların sırası.
enum BatchOrder {
  /// Ders › sınıf › öğrenci: her dersin formları sınıf sınıf (ders öğretmenine dağıtım).
  examClass,

  /// Sınıf › ders › öğrenci: her sınıfın bütün dersleri art arda (sınıf zarfı).
  classExam,

  /// Sınıf › öğrenci › bütün dersleri: her öğrencinin formları yan yana (öğrenci zarfı).
  student,
}

/// Sınıf içindeki öğrenci sırası.
enum BatchStudentSort { number, firstName, lastName }

/// Ayırıcı (kapak) sayfanın nereye konacağı.
enum BatchDivider {
  none,

  /// Her sınıfın başında.
  perClass,

  /// Her dersin başında.
  perExam,

  /// Her ders + sınıf grubunun başında (en sık).
  perGroup,

  /// Öğrenci zarfı sırasında her öğrencinin başında.
  perStudent,
}

class BatchFormOptions {
  final BatchOrder order;
  final BatchStudentSort sort;
  final BatchDivider divider;

  /// Ayırıcı sayfada öğrenci listesi ve imza sütunu (teslim tutanağı).
  final bool dividerList;

  /// Kitapçıklı sınavlarda öğrencilere sırayla A, B, C… dağıt.
  final bool alternateBooklets;

  /// Her ders + sınıf grubunun sonuna eklenecek boş (isimsiz) yedek form.
  final int spares;

  /// Çift yüzlü yazdırma: her formun arkası boş kalsın (arkadaki formla karışmasın).
  final bool duplexBlank;

  /// Yalnız bu derste kâğıdı henüz okutulmamış öğrenciler (telafi, eksikler).
  final bool onlyMissing;

  /// Seçilen sınıfta bu ders yoksa aynı sınav o sınıf için de açılsın
  /// (ortak sınav). Kapalıysa o sınıf o ders için atlanır.
  final bool openMissingClasses;

  const BatchFormOptions({
    this.order = BatchOrder.classExam,
    this.sort = BatchStudentSort.number,
    this.divider = BatchDivider.perGroup,
    this.dividerList = true,
    this.alternateBooklets = true,
    this.spares = 0,
    this.duplexBlank = false,
    this.onlyMissing = false,
    this.openMissingClasses = false,
  });

  BatchFormOptions copyWith({
    BatchOrder? order,
    BatchStudentSort? sort,
    BatchDivider? divider,
    bool? dividerList,
    bool? alternateBooklets,
    int? spares,
    bool? duplexBlank,
    bool? onlyMissing,
    bool? openMissingClasses,
  }) =>
      BatchFormOptions(
        order: order ?? this.order,
        sort: sort ?? this.sort,
        divider: divider ?? this.divider,
        dividerList: dividerList ?? this.dividerList,
        alternateBooklets: alternateBooklets ?? this.alternateBooklets,
        spares: spares ?? this.spares,
        duplexBlank: duplexBlank ?? this.duplexBlank,
        onlyMissing: onlyMissing ?? this.onlyMissing,
        openMissingClasses: openMissingClasses ?? this.openMissingClasses,
      );
}

/// Bir ders: aynı sınavın şubelerdeki kopyaları.
class BatchExamGroup {
  final String key;
  final List<Exam> exams;
  const BatchExamGroup(this.key, this.exams);

  Exam get first => exams.first;
  String get name => first.name;
  DateTime get date => exams.map((e) => e.date).reduce((a, b) => a.isAfter(b) ? a : b);
  List<String> get classes => [for (final e in exams) e.className]..sort();
  bool get kid => first.kidForm;

  /// Başka firmanın formuyla okunan sınav (Netice formu basılmaz).
  bool get otherForm => first.templateId != null;
  Exam? inClass(String c) => exams.where((e) => e.className == c).firstOrNull;
}

/// Sınavları derslere (ortak sınav gruplarına) ayırır; en yeni ders başta.
List<BatchExamGroup> batchExamGroups(List<Exam> exams) {
  final map = <String, List<Exam>>{};
  for (final e in exams) {
    map.putIfAbsent(e.commonId ?? e.id, () => []).add(e);
  }
  final out = [for (final m in map.entries) BatchExamGroup(m.key, m.value)];
  out.sort((a, b) {
    final d = b.date.compareTo(a.date);
    return d != 0 ? d : a.name.compareTo(b.name);
  });
  return out;
}

/// PDF'e girecek bir sayfa.
sealed class BatchPage {
  const BatchPage();
}

/// İsimli (ya da yedek, isimsiz) optik form.
class BatchFormPage extends BatchPage {
  final Exam exam;
  final Student? student;
  final int? booklet;
  const BatchFormPage(this.exam, this.student, this.booklet);
}

/// Ayırıcı (kapak) sayfa. Köşe kareleri yoktur; okutulursa form sayılmaz.
class BatchDividerPage extends BatchPage {
  final String title;
  final String subtitle;
  final List<String> lines;

  /// Listedeki öğrenciler (teslim tutanağı için); boşsa liste basılmaz.
  final List<Student> students;

  /// Listede her öğrencinin yanında gösterilecek ders adları (öğrenci zarfı).
  final List<String> exams;
  final int forms;
  const BatchDividerPage({
    required this.title,
    this.subtitle = '',
    this.lines = const [],
    this.students = const [],
    this.exams = const [],
    this.forms = 0,
  });
}

/// Çift yüzlü baskıda formun arkasına konan boş sayfa.
class BatchBlankPage extends BatchPage {
  const BatchBlankPage();
}

/// Toplu çıktının planı: sayfalar ve özet sayılar.
class BatchPlan {
  final List<BatchPage> pages;
  final int forms;
  final int spares;
  final int students;
  final int classes;
  final int exams;

  /// Ortak sınav olarak yeni açılacak (sınıfta henüz olmayan) ders sayısı.
  final int opened;

  /// Seçilen sınıfta karşılığı olmadığı için atlanan ders + sınıf sayısı.
  final int skipped;
  const BatchPlan(this.pages,
      {this.forms = 0, this.spares = 0, this.students = 0, this.classes = 0, this.exams = 0, this.opened = 0, this.skipped = 0});

  bool get isEmpty => forms == 0 && spares == 0;
}

int _compareNumber(Student a, Student b) {
  final x = int.tryParse(a.number), y = int.tryParse(b.number);
  if (x != null && y != null && x != y) return x.compareTo(y);
  return a.number.compareTo(b.number);
}

/// Öğrencileri seçilen düzene göre sıralar.
List<Student> sortStudents(List<Student> list, BatchStudentSort sort) {
  int cmp(String a, String b) => a.toLowerCase().compareTo(b.toLowerCase());
  final out = [...list];
  out.sort(switch (sort) {
    BatchStudentSort.number => _compareNumber,
    BatchStudentSort.firstName => (a, b) {
        final c = cmp(a.firstName, b.firstName);
        return c != 0 ? c : (cmp(a.lastName, b.lastName) != 0 ? cmp(a.lastName, b.lastName) : _compareNumber(a, b));
      },
    BatchStudentSort.lastName => (a, b) {
        final c = cmp(a.lastName, b.lastName);
        return c != 0 ? c : (cmp(a.firstName, b.firstName) != 0 ? cmp(a.firstName, b.firstName) : _compareNumber(a, b));
      },
  });
  return out;
}

/// Toplu çıktının sayfalarını hazırlar.
///
/// [groups] seçilen dersler (ekrandaki sırayla), [classes] seçilen sınıflar.
/// [create] true ise eksik sınıflar için sınav gerçekten açılır
/// ([examForClass]); false ise yalnız sayılır (önizleme özeti için).
BatchPlan planBatchForms(AppStore store, List<BatchExamGroup> groups, List<String> classes, BatchFormOptions o,
    {bool create = false}) {
  // Önce ders × sınıf hücreleri: (sınav, öğrenciler).
  final cells = <(int, int), (Exam, List<Student>)>{};
  var opened = 0, skipped = 0;
  final studentsByClass = {for (final c in classes) c: sortStudents(store.studentsOf(c), o.sort)};
  for (final (gi, g) in groups.indexed) {
    for (final (ci, c) in classes.indexed) {
      final all = studentsByClass[c]!;
      if (all.isEmpty) continue;
      var exam = g.inClass(c);
      if (exam == null) {
        if (!o.openMissingClasses) {
          skipped++;
          continue;
        }
        opened++;
        // Önizleme özetinde sınav açılmaz; ilk sınavın bir kopyası gibi sayılır.
        exam = create ? examForClass(store, g.first, c) : g.first.copyWith(className: c);
      }
      var list = all;
      if (o.onlyMissing) {
        final have = store.sheetsOf(exam.id).map((s) => s.studentId).whereType<String>().toSet();
        list = [for (final s in all) if (!have.contains(s.id)) s];
      }
      if (list.isEmpty && o.spares == 0) continue;
      cells[(gi, ci)] = (exam, list);
    }
  }

  final pages = <BatchPage>[];
  var forms = 0, spares = 0;
  final seenStudents = <String>{};
  final usedClasses = <int>{}, usedExams = <int>{};

  void form(Exam e, Student? s, int? booklet) {
    pages.add(BatchFormPage(e, s, booklet));
    if (o.duplexBlank) pages.add(const BatchBlankPage());
    if (s == null) {
      spares++;
    } else {
      forms++;
      seenStudents.add(s.id);
    }
  }

  int? bookletFor(Exam e, int i) => e.hasBooklets && o.alternateBooklets ? i % e.bookletCount : null;

  BatchDividerPage groupDivider(String examName, String cls, List<Student> list, Exam e) => BatchDividerPage(
        title: cls,
        subtitle: examName,
        lines: [
          tr('{0} öğrenci', [list.length]),
          tr('{0} soru · {1} şık', [e.questionCount, e.choiceCount]),
          if (e.hasBooklets && o.alternateBooklets)
            tr('Kitapçıklar sırayla: {0}', [[for (var b = 0; b < e.bookletCount; b++) Exam.bookletLetter(b)].join(', ')]),
          if (o.spares > 0) tr('{0} yedek boş form', [o.spares]),
        ],
        students: o.dividerList ? list : const [],
        forms: list.length + o.spares,
      );

  void cell(int gi, int ci, {required bool divider}) {
    final c = cells[(gi, ci)];
    if (c == null) return;
    final (exam, list) = c;
    usedClasses.add(ci);
    usedExams.add(gi);
    if (divider) pages.add(groupDivider(groups[gi].name, classes[ci], list, exam));
    for (final (i, s) in list.indexed) {
      form(exam, s, bookletFor(exam, i));
    }
    for (var k = 0; k < o.spares; k++) {
      form(exam, null, null);
    }
  }

  bool hasClass(int ci) => cells.keys.any((k) => k.$2 == ci);
  bool hasExam(int gi) => cells.keys.any((k) => k.$1 == gi);

  BatchDividerPage classDivider(int ci) {
    final names = [for (var gi = 0; gi < groups.length; gi++) if (cells.containsKey((gi, ci))) groups[gi].name];
    final st = studentsByClass[classes[ci]]!;
    final n = [for (var gi = 0; gi < groups.length; gi++) (cells[(gi, ci)]?.$2.length ?? 0) + (cells.containsKey((gi, ci)) ? o.spares : 0)]
        .fold(0, (a, b) => a + b);
    return BatchDividerPage(
      title: classes[ci],
      subtitle: tr('{0} ders', [names.length]),
      lines: [tr('{0} öğrenci', [st.length]), ...names],
      students: o.dividerList ? st : const [],
      exams: names,
      forms: n,
    );
  }

  BatchDividerPage examDivider(int gi) {
    final cls = [for (var ci = 0; ci < classes.length; ci++) if (cells.containsKey((gi, ci))) classes[ci]];
    final n = [for (final c in cls) (cells[(gi, classes.indexOf(c))]!.$2.length + o.spares)].fold(0, (a, b) => a + b);
    return BatchDividerPage(
      title: groups[gi].name,
      subtitle: tr('{0} sınıf', [cls.length]),
      lines: cls,
      forms: n,
    );
  }

  switch (o.order) {
    case BatchOrder.examClass:
      for (var gi = 0; gi < groups.length; gi++) {
        if (!hasExam(gi)) continue;
        if (o.divider == BatchDivider.perExam) pages.add(examDivider(gi));
        for (var ci = 0; ci < classes.length; ci++) {
          if (o.divider == BatchDivider.perClass && cells.containsKey((gi, ci))) pages.add(classDivider(ci));
          cell(gi, ci, divider: o.divider == BatchDivider.perGroup || o.divider == BatchDivider.perStudent);
        }
      }
    case BatchOrder.classExam:
      for (var ci = 0; ci < classes.length; ci++) {
        if (!hasClass(ci)) continue;
        if (o.divider == BatchDivider.perClass) pages.add(classDivider(ci));
        for (var gi = 0; gi < groups.length; gi++) {
          if (o.divider == BatchDivider.perExam && cells.containsKey((gi, ci))) pages.add(examDivider(gi));
          cell(gi, ci, divider: o.divider == BatchDivider.perGroup || o.divider == BatchDivider.perStudent);
        }
      }
    case BatchOrder.student:
      for (var ci = 0; ci < classes.length; ci++) {
        if (!hasClass(ci)) continue;
        if (o.divider == BatchDivider.perClass || o.divider == BatchDivider.perGroup) pages.add(classDivider(ci));
        final row = [for (var gi = 0; gi < groups.length; gi++) if (cells.containsKey((gi, ci))) gi];
        for (final gi in row) {
          usedExams.add(gi);
        }
        usedClasses.add(ci);
        // Öğrenci, sınıftaki sırasını korur; kitapçığı her derste aynı sıradan gelir.
        for (final (i, s) in studentsByClass[classes[ci]]!.indexed) {
          final mine = [
            for (final gi in row)
              if (cells[(gi, ci)]!.$2.any((x) => x.id == s.id)) gi
          ];
          if (mine.isEmpty) continue;
          if (o.divider == BatchDivider.perStudent) {
            pages.add(BatchDividerPage(
              title: '${s.firstName} ${s.lastName}'.trim(),
              subtitle: '${classes[ci]} · ${s.number}',
              lines: [for (final gi in mine) groups[gi].name],
              forms: mine.length,
            ));
          }
          for (final gi in mine) {
            final e = cells[(gi, ci)]!.$1;
            form(e, s, bookletFor(e, i));
          }
        }
        for (final gi in row) {
          for (var k = 0; k < o.spares; k++) {
            form(cells[(gi, ci)]!.$1, null, null);
          }
        }
      }
  }
  return BatchPlan(pages,
      forms: forms,
      spares: spares,
      students: seenStudents.length,
      classes: usedClasses.length,
      exams: usedExams.length,
      opened: opened,
      skipped: skipped);
}
