part of 'class_results_xlsx.dart';

/// Toplu Excel analiz çıktısı: birden çok ders (sınav) ve sınıf için
/// istatistik ve sonuçlar tek dosyada ya da sınıf, öğrenci veya ders başına
/// ayrı dosyalarda (ZIP).
///
/// Sayfalar: genel istatistik (ders × sınıf), genel sıralama (bütün dersler),
/// sınıf çizelgesi (öğrenci × ders), öğrenci karnesi (ders ders ayrıntı) ve
/// istenirse her dersin "Sınıf sonuç belgesi" sayfaları.

/// Dosyalara bölme.
enum BulkSplit { single, perClass, perStudent, perSubject }

/// Çizelgelerdeki değer.
enum BulkValue { pct, score, net }

class BulkXlsxOptions {
  final BulkSplit split;
  final BulkValue value;
  final bool stats; // Genel istatistik sayfası
  final bool ranking; // Genel sıralama (bütün dersler)
  final bool classSheets; // Sınıf çizelgesi (öğrenci × ders)
  final bool studentSheets; // Öğrenci karnesi sayfaları
  final bool subjectSheets; // Her dersin sınıf sonuç belgesi sayfaları
  final ClassXlsxOptions base; // sıra, renk, imza, düzey, geçti/kaldı…
  const BulkXlsxOptions({
    this.split = BulkSplit.single,
    this.value = BulkValue.pct,
    this.stats = true,
    this.ranking = true,
    this.classSheets = true,
    this.studentSheets = false,
    this.subjectSheets = false,
    this.base = const ClassXlsxOptions(summary: false, ranking: false),
  });

  BulkXlsxOptions copyWith({
    BulkSplit? split,
    BulkValue? value,
    bool? stats,
    bool? ranking,
    bool? classSheets,
    bool? studentSheets,
    bool? subjectSheets,
    ClassXlsxOptions? base,
  }) =>
      BulkXlsxOptions(
        split: split ?? this.split,
        value: value ?? this.value,
        stats: stats ?? this.stats,
        ranking: ranking ?? this.ranking,
        classSheets: classSheets ?? this.classSheets,
        studentSheets: studentSheets ?? this.studentSheets,
        subjectSheets: subjectSheets ?? this.subjectSheets,
        base: base ?? this.base,
      );
}

/// Bir ders (ya da ortak sınav): her sınıfın sınavı ve sonuçları.
class BulkSubject {
  final String key;
  final String name;
  final List<ClassXlsxInput> classes;
  const BulkSubject(this.key, this.name, this.classes);
}

/// Toplu çıktıdaki bir dosya: yolu (ZIP içinde klasörlü) ve sayfaları.
class BulkXlsxFile {
  final String path;
  final String title;
  final List<XSheet> Function() build;
  const BulkXlsxFile(this.path, this.title, this.build);
}

/// Öğrencinin bir dersteki sonucu (sınıf ve genel sırasıyla).
class BulkCell {
  final ClassXlsxInput input;
  final StudentStanding st;
  final int classN;
  final double classMean; // puan
  final int genRank, genN;
  const BulkCell(this.input, this.st, this.classN, this.classMean, this.genRank, this.genN);
  Result get r => st.result;
  Exam get e => input.exam;
}

/// Hesaplanmış veri: derslere, sınıflara ve öğrencilere göre.
class BulkData {
  final List<BulkSubject> subjects;
  final Map<String, Student> students;
  final SchoolInfo school;
  final DateTime now;

  /// Sınıf adı → sınıf listesi (seçilen sınıflar, doğal sırada).
  final Map<String, List<Student>> classes;

  /// Ders anahtarı → sınıf adı → rapor.
  final Map<String, Map<String, ExamReport>> _reports = {};

  /// Öğrenci kimliği → ders anahtarı → sonuç.
  final Map<String, Map<String, BulkCell>> _cells = {};

  BulkData(this.subjects, this.classes, {required this.students, this.school = const SchoolInfo(), DateTime? now})
      : now = now ?? DateTime.now() {
    for (final sub in subjects) {
      final reps = _reports[sub.key] = {};
      // Bütün sınıflarda sıra: başarı yüzdesine göre (tam puanlar farklı olabilir).
      final all = <(ClassXlsxInput, StudentStanding)>[];
      for (final c in sub.classes) {
        final rep = reps[c.exam.className] = ExamReport.build(c.exam, c.results);
        for (final st in rep.standings) {
          all.add((c, st));
        }
      }
      final pcts = [for (final (_, st) in all) st.pct];
      for (final (c, st) in all) {
        final id = st.result.sheet.studentId;
        if (id == null) continue;
        final rep = reps[c.exam.className]!;
        final rank = 1 + pcts.where((p) => p > st.pct + 1e-9).length;
        (_cells[id] ??= {})[sub.key] = BulkCell(c, st, rep.results.length, rep.stats.mean, rank, all.length);
      }
    }
  }

  BulkCell? cell(String studentId, String subjectKey) => _cells[studentId]?[subjectKey];

  /// Bu sınıfın bu dersteki sınavı (yoksa null: sınıfa o ders verilmemiş).
  ClassXlsxInput? inputOf(BulkSubject sub, String className) =>
      sub.classes.where((c) => c.exam.className == className).firstOrNull;

  /// Öğrencinin girdiği derslerin ortalama başarı yüzdesi.
  double? meanPct(String studentId) {
    final m = _cells[studentId];
    if (m == null || m.isEmpty) return null;
    final v = [for (final sub in subjects) ?m[sub.key]?.st.pct];
    return v.isEmpty ? null : v.reduce((a, b) => a + b) / v.length;
  }

  /// Öğrenciler: sınıf sırasıyla, istenen sıralamada.
  List<Student> studentsOf(String className, XlsSort sort) {
    final list = [...?classes[className]];
    list.sort((a, b) {
      final cmp = switch (sort) {
        XlsSort.rank => _or((meanPct(b.id) ?? -1).compareTo(meanPct(a.id) ?? -1), RankOrder.compare(a, b)),
        XlsSort.number => _numCmp(a, b),
        XlsSort.firstName => a.fullName.toLowerCase().compareTo(b.fullName.toLowerCase()),
        XlsSort.lastName => a.lastName.toLowerCase().compareTo(b.lastName.toLowerCase()),
      };
      return cmp != 0 ? cmp : a.fullName.compareTo(b.fullName);
    });
    return list;
  }

  /// Çizelge değeri.
  double valueOf(BulkCell c, BulkValue v) => switch (v) {
        BulkValue.pct => c.st.pct,
        BulkValue.score => c.r.score,
        BulkValue.net => c.r.net,
      };
}

String _valueHead(BulkValue v) => switch (v) {
      BulkValue.pct => tr('Başarı %'),
      BulkValue.score => tr('Puan'),
      BulkValue.net => tr('Net'),
    };

/// Dosya planı: önizleme ilk dosyayı, kaydetme hepsini kurar.
List<BulkXlsxFile> planBulkXlsx(BulkData d, BulkXlsxOptions o) {
  final classNames = d.classes.keys.toList();
  final title = tr('Toplu sonuç ve analiz');
  switch (o.split) {
    case BulkSplit.single:
      return [BulkXlsxFile('Netice_toplu_sonuc_analiz.xlsx', title, () => _workbook(d, o, classNames))];
    case BulkSplit.perClass:
      return [
        for (final c in classNames)
          BulkXlsxFile('${_safe(c)}.xlsx', '$c · $title', () => _workbook(d, o, [c], perClass: true)),
      ];
    case BulkSplit.perStudent:
      return [
        for (final c in classNames)
          for (final s in d.studentsOf(c, XlsSort.number))
            if (d._cells[s.id]?.isNotEmpty ?? false)
              BulkXlsxFile('${_safe(c)}/${_safe('${s.number}_${s.fullName}')}.xlsx', '${s.fullName} · ${tr('Öğrenci karnesi')}',
                  () => [_studentSheet(d, o, s, <String>{})]),
      ];
    case BulkSplit.perSubject:
      return [
        for (final sub in d.subjects)
          BulkXlsxFile('${_safe(sub.name)}.xlsx', '${sub.name} · ${tr('Sınıf sonuç belgesi')}', () {
            final ins = [for (final c in sub.classes) if (d.classes.containsKey(c.exam.className)) c];
            return buildClassResultSheets(ins,
                students: d.students,
                school: d.school,
                o: o.base.copyWith(summary: true, ranking: true),
                now: d.now);
          }),
      ];
  }
}

String _safe(String s) {
  final b = s.replaceAll(RegExp(r'[\\/:*?"<>|\x00-\x1F]'), '-').replaceAll(RegExp(r'\s+'), '_').trim();
  return b.isEmpty ? '_' : (b.length > 80 ? b.substring(0, 80) : b);
}

/// Tek dosya ya da bir sınıfın dosyası.
List<XSheet> _workbook(BulkData d, BulkXlsxOptions o, List<String> classNames, {bool perClass = false}) {
  final used = <String>{};
  final out = <XSheet>[];
  if (o.stats) out.add(_statsSheet(d, o, classNames, used));
  if (o.ranking) out.add(_bulkRankingSheet(d, o, classNames, used));
  if (o.classSheets) {
    for (final c in classNames) {
      out.add(_matrixSheet(d, o, c, used));
    }
  }
  if (o.subjectSheets) {
    for (final sub in d.subjects) {
      final ins = [for (final c in sub.classes) if (classNames.contains(c.exam.className)) c];
      if (ins.isEmpty) continue;
      final sheets = buildClassResultSheets(ins,
          students: d.students, school: d.school, o: o.base.copyWith(summary: ins.length > 1, ranking: ins.length > 1), now: d.now);
      final short = sub.name.length > 14 ? sub.name.substring(0, 14).trim() : sub.name;
      for (final sh in sheets) {
        out.add(XSheet(_sheetName('$short · ${sh.name}', used), sh.rows, sh.widths,
            merges: sh.merges, headRow: sh.headRow, heights: sh.heights, landscape: sh.landscape));
      }
    }
  }
  if (o.studentSheets) {
    for (final c in classNames) {
      for (final s in d.studentsOf(c, o.base.sort)) {
        if (d._cells[s.id]?.isNotEmpty ?? false) out.add(_studentSheet(d, o, s, used));
      }
    }
  }
  if (out.isEmpty) out.add(_statsSheet(d, o, classNames, used));
  return out;
}

String _bulkInfo(BulkData d, List<String> classNames) => [
      '${tr('Ders')}: ${d.subjects.length}',
      '${d.school.group}: ${classNames.length == 1 ? classNames.first : classNames.length}',
      '${tr('Tarih')}: ${L10n.date(d.now)}',
    ].join('   ·   ');

/// Genel istatistik: ders ders özet, ders × sınıf ortalamaları, sınıf özeti.
XSheet _statsSheet(BulkData d, BulkXlsxOptions o, List<String> classNames, Set<String> used) {
  final heads = [
    tr('Ders'),
    tr('Tarih'),
    tr('Soru'),
    d.school.group,
    tr('Giren'),
    tr('Girmeyen'),
    tr('Ort. puan'),
    tr('Ort. başarı %'),
    tr('Ortanca'),
    tr('Std. sapma'),
    tr('En yüksek'),
    tr('En düşük'),
    tr('Geçen'),
    tr('Başarı oranı %'),
    tr('Güvenirlik (KR-20)'),
  ];
  final width = math.max(heads.length, classNames.length + 2);
  final merges = <String>[];
  final sheet = _top(d.school, SchoolInfo.upper(tr('Genel istatistik')), _bulkInfo(d, classNames), width, merges);
  void band(String text) {
    final row = sheet.length;
    merges.add('${_ref(0, row)}:${_ref(width - 1, row)}');
    sheet.add([XCell(text, XStyle.info)]);
  }

  // 1) Ders ders özet.
  band(tr('Derslere göre özet'));
  final head = sheet.length;
  sheet.add([for (final h in heads) XCell(h, XStyle.head)]);
  var zi = 0;
  for (final sub in d.subjects) {
    final ins = [for (final c in sub.classes) if (classNames.contains(c.exam.className)) c];
    if (ins.isEmpty) continue;
    final e = ins.first.exam;
    final all = [for (final c in ins) ...c.results];
    final rep = all.isEmpty ? null : ExamReport.build(e, all);
    final enrolled = ins.fold<int>(0, (a, c) => a + c.classStudents.length);
    final passed = all.where((r) => r.score >= _passOf(ins, r)).length;
    final meanPct = all.isEmpty ? null : all.map((r) => _pctOf(ins, r)).reduce((a, b) => a + b) / all.length;
    final z = (zi++).isOdd;
    final has = rep != null;
    sheet.add([
      XCell(sub.name, _z(XStyle.text, z)),
      XCell(L10n.date(e.date), _z(XStyle.textC, z)),
      XCell(e.questionCount, _z(XStyle.int0, z)),
      XCell(ins.length, _z(XStyle.int0, z)),
      XCell(all.length, _z(XStyle.int0, z)),
      XCell(math.max(0, enrolled - all.length), _z(XStyle.int0, z)),
      XCell(has ? _r2(rep.stats.mean) : null, _z(XStyle.num2, z)),
      XCell(meanPct == null ? null : _r2(meanPct), _pctStyle(o, meanPct, ins.first.exam, z)),
      XCell(has ? _r2(rep.stats.median) : null, _z(XStyle.num2, z)),
      XCell(has ? _r2(rep.stats.stdDev) : null, _z(XStyle.num2, z)),
      XCell(has ? _r2(rep.stats.max) : null, _z(XStyle.num2, z)),
      XCell(has ? _r2(rep.stats.min) : null, _z(XStyle.num2, z)),
      XCell(passed, _z(XStyle.int0, z)),
      XCell(all.isEmpty ? null : _r2(passed * 100 / all.length), _z(XStyle.num1, z)),
      XCell(rep?.stats.kr20 == null ? null : _r2(rep!.stats.kr20!), _z(XStyle.num2, z)),
    ]);
  }

  // 2) Ders × sınıf başarı yüzdesi.
  if (classNames.length > 1 || d.subjects.length > 1) {
    sheet.add([]);
    band(tr('Ders × sınıf ortalama başarı %'));
    final h2 = [tr('Ders'), ...classNames, tr('Ortalama')];
    sheet.add([for (final h in h2) XCell(h, XStyle.head)]);
    final first = sheet.length;
    for (final (i, sub) in d.subjects.indexed) {
      final z = i.isOdd;
      final vals = <double>[];
      final cells = <XCell>[];
      for (final c in classNames) {
        final rep = d._reports[sub.key]?[c];
        if (rep == null) {
          cells.add(const XCell('—', XStyle.absent));
        } else if (rep.results.isEmpty) {
          cells.add(XCell(tr('Girmedi'), XStyle.absent));
        } else {
          final p = rep.standings.map((s) => s.pct).reduce((a, b) => a + b) / rep.standings.length;
          vals.add(p);
          cells.add(XCell(_r2(p), _pctStyle(o, p, rep.exam, z)));
        }
      }
      final row = sheet.length;
      sheet.add([
        XCell(sub.name, _z(XStyle.text, z)),
        ...cells,
        XCell(vals.isEmpty ? null : _r2(vals.reduce((a, b) => a + b) / vals.length), XStyle.sumNum,
            'IFERROR(AVERAGE(${_ref(1, row)}:${_ref(classNames.length, row)}),"")'),
      ]);
    }
    final last = sheet.length - 1;
    if (last >= first) {
      sheet.add([
        XCell(tr('Sınıf ortalaması'), XStyle.sumLabel),
        for (var k = 1; k <= classNames.length + 1; k++)
          XCell(_aggCache(sheet, first, last, k, 'AVERAGE'), XStyle.sumNum, 'IFERROR(AVERAGE(${_ref(k, first)}:${_ref(k, last)}),"")'),
      ]);
    }
  }

  // 3) Sınıf özeti.
  sheet.add([]);
  band(tr('Sınıflara göre özet'));
  final h3 = [d.school.group, tr('Öğrenci'), tr('Ders'), tr('Ort. başarı %'), tr('En başarılı ders'), tr('Gelişmesi gereken ders'), tr('Sıra')];
  sheet.add([for (final h in h3) XCell(h, XStyle.head)]);
  final rows = <(String, int, int, double?, String, String)>[];
  for (final c in classNames) {
    final per = <(String, double)>[];
    for (final sub in d.subjects) {
      final rep = d._reports[sub.key]?[c];
      if (rep == null || rep.standings.isEmpty) continue;
      per.add((sub.name, rep.standings.map((s) => s.pct).reduce((a, b) => a + b) / rep.standings.length));
    }
    per.sort((a, b) => b.$2.compareTo(a.$2));
    final mean = per.isEmpty ? null : per.map((x) => x.$2).reduce((a, b) => a + b) / per.length;
    rows.add((c, d.classes[c]?.length ?? 0, per.length, mean, per.isEmpty ? '' : per.first.$1, per.length < 2 ? '' : per.last.$1));
  }
  for (final (i, r) in rows.indexed) {
    final z = i.isOdd;
    final rank = r.$4 == null ? null : 1 + rows.where((x) => (x.$4 ?? -1) > r.$4! + 1e-9).length;
    sheet.add([
      XCell(r.$1, _z(XStyle.text, z)),
      XCell(r.$2, _z(XStyle.int0, z)),
      XCell(r.$3, _z(XStyle.int0, z)),
      XCell(r.$4 == null ? null : _r2(r.$4!), _z(XStyle.num1, z)),
      XCell(r.$5, _z(XStyle.text, z)),
      XCell(r.$6, _z(XStyle.text, z)),
      XCell(rank, _z(XStyle.int0, z)),
    ]);
  }
  if (o.base.signatures) _signatures(sheet, merges, d.school, width, d.now);
  _footnote(sheet, merges, width, d.now);
  final widths = <double>[22, 11, 7, 9, 18, 18, 10, 11, 9, 9, 10, 10, 8, 11, 11];
  while (widths.length < width) {
    widths.add(10);
  }
  for (var k = 1; k <= classNames.length && k < widths.length; k++) {
    widths[k] = math.max(widths[k], 10);
  }
  return XSheet(_sheetName(tr('Genel istatistik'), used), sheet, widths,
      merges: merges, headRow: head + 1, heights: {0: 26, 1: 22, head: 32});
}

double _passOf(List<ClassXlsxInput> ins, Result r) =>
    (ins.where((c) => c.exam.id == r.sheet.examId).firstOrNull ?? ins.first).exam.rule.pass;

double _pctOf(List<ClassXlsxInput> ins, Result r) {
  final e = (ins.where((c) => c.exam.id == r.sheet.examId).firstOrNull ?? ins.first).exam;
  return e.rule.maxScore == 0 ? 0 : r.score / e.rule.maxScore * 100;
}

/// Başarı yüzdesi hücresi: geçme altı kırmızı, yüksek yeşil.
XStyle _pctStyle(BulkXlsxOptions o, double? pct, Exam e, bool z) {
  if (pct == null || !o.base.colors) return _z(XStyle.num1, z);
  final passPct = e.rule.maxScore == 0 ? 0 : e.rule.pass / e.rule.maxScore * 100;
  if (pct < passPct) return XStyle.low;
  if (pct >= 85) return XStyle.high;
  return _z(XStyle.num1, z);
}

XStyle _valueStyle(BulkXlsxOptions o, BulkCell c, bool z) {
  if (!o.base.colors) return _z(XStyle.num2, z);
  final e = c.e;
  if (c.r.score < e.rule.pass) return XStyle.low;
  if (c.r.score >= e.rule.maxScore * 0.85) return XStyle.high;
  return _z(XStyle.num2, z);
}

/// Sınıf çizelgesi: öğrenciler satırda, dersler sütunda.
XSheet _matrixSheet(BulkData d, BulkXlsxOptions o, String className, Set<String> used) {
  final subs = [for (final s in d.subjects) if (d.inputOf(s, className) != null) s];
  final heads = [
    tr('S.No'),
    tr('Okul no'),
    tr('Adı'),
    tr('Soyadı'),
    for (final s in subs) s.name,
    tr('Girdiği ders'),
    tr('Ortalama'),
    tr('Sınıf sırası'),
    if (o.base.level) tr('Not / düzey'),
  ];
  final merges = <String>[];
  final title = SchoolInfo.upper(tr('Sınıf sonuç çizelgesi'));
  final info = [
    '${d.school.group}: $className',
    '${tr('Ders')}: ${subs.length}',
    '${tr('Değer')}: ${_valueHead(o.value)}',
    '${tr('Tarih')}: ${L10n.date(d.now)}',
  ].join('   ·   ');
  final sheet = _top(d.school, title, info, heads.length, merges);
  final head = sheet.length;
  sheet.add([for (final h in heads) XCell(h, XStyle.head)]);
  final students = [
    for (final s in d.studentsOf(className, o.base.sort))
      if (o.base.absent || (d._cells[s.id]?.isNotEmpty ?? false)) s,
  ];
  final means = {for (final s in students) s.id: _meanValue(d, o, s.id, subs)};
  final first = sheet.length;
  final avgCol = 4 + subs.length + 1;
  for (final (i, s) in students.indexed) {
    final z = i.isOdd;
    final row = sheet.length;
    final m = means[s.id];
    final rank = m == null ? null : 1 + means.values.where((x) => x != null && x > m + 1e-9).length;
    final taken = [for (final sub in subs) ?d.cell(s.id, sub.key)].length;
    sheet.add([
      XCell(i + 1, _z(XStyle.int0, z)),
      XCell(s.number, _z(XStyle.textC, z)),
      XCell(s.firstName, _z(XStyle.text, z)),
      XCell(s.lastName, _z(XStyle.text, z)),
      for (final sub in subs)
        () {
          final c = d.cell(s.id, sub.key);
          if (c == null) return XCell(tr('Girmedi'), XStyle.absent);
          final v = d.valueOf(c, o.value);
          return XCell(_r2(v), o.value == BulkValue.net ? _z(XStyle.num2, z) : _valueStyle(o, c, z));
        }(),
      XCell(taken, _z(XStyle.int0, z)),
      XCell(m == null ? null : _r2(m), XStyle.sumNum,
          subs.isEmpty ? null : 'IFERROR(AVERAGE(${_ref(4, row)}:${_ref(3 + subs.length, row)}),"")'),
      XCell(rank, _z(XStyle.int0, z)),
      if (o.base.level)
        XCell(m == null ? '' : Level.of(_meanPct(d, s.id, subs) ?? 0).name, _z(XStyle.textC, z)),
    ]);
  }
  final last = sheet.length - 1;
  if (students.isNotEmpty) {
    sheet.add([]);
    for (final (label, fn) in [(tr('Sınıf ortalaması'), 'AVERAGE'), (tr('En yüksek'), 'MAX'), (tr('En düşük'), 'MIN')]) {
      final row = sheet.length;
      merges.add('${_ref(0, row)}:${_ref(3, row)}');
      sheet.add([
        XCell(label, XStyle.sumLabel),
        null,
        null,
        null,
        for (var k = 4; k <= avgCol; k++)
          if (k == avgCol - 1)
            const XCell(null, XStyle.sumNum)
          else
            XCell(_aggCache(sheet, first, last, k, fn), XStyle.sumNum, 'IFERROR($fn(${_ref(k, first)}:${_ref(k, last)}),"")'),
      ]);
    }
  }
  if (o.base.signatures) _signatures(sheet, merges, d.school, heads.length, d.now);
  _footnote(sheet, merges, heads.length, d.now);
  return XSheet(_sheetName(className, used), sheet, [6, 10, 16, 16, for (final _ in subs) 11, 9, 10, 8, if (o.base.level) 13],
      merges: merges, headRow: head + 1, heights: {0: 26, 1: 22, head: 40});
}

/// Önizleme ve dosya önbelleği için formülün değeri.
double? _aggCache(List<List<XCell?>> sheet, int first, int last, int col, String fn) {
  final v = <double>[
    for (var r = first; r <= last; r++)
      if (col < sheet[r].length && sheet[r][col]?.v is num) (sheet[r][col]!.v as num).toDouble(),
  ];
  if (v.isEmpty) return null;
  return _r2(switch (fn) {
    'MAX' => v.reduce(math.max),
    'MIN' => v.reduce(math.min),
    _ => v.reduce((a, b) => a + b) / v.length,
  });
}

double? _meanValue(BulkData d, BulkXlsxOptions o, String id, List<BulkSubject> subs) {
  final v = [for (final s in subs) if (d.cell(id, s.key) case final c?) d.valueOf(c, o.value)];
  return v.isEmpty ? null : v.reduce((a, b) => a + b) / v.length;
}

double? _meanPct(BulkData d, String id, List<BulkSubject> subs) {
  final v = [for (final s in subs) ?d.cell(id, s.key)?.st.pct];
  return v.isEmpty ? null : v.reduce((a, b) => a + b) / v.length;
}

/// Genel sıralama: seçilen sınıfların bütün öğrencileri, derslerin ortalamasına göre.
XSheet _bulkRankingSheet(BulkData d, BulkXlsxOptions o, List<String> classNames, Set<String> used) {
  final subs = d.subjects;
  final entries = <(String, Student, double)>[
    for (final c in classNames)
      for (final s in d.classes[c] ?? const <Student>[])
        if (_meanPct(d, s.id, subs) case final m?) (c, s, m),
  ]..sort((a, b) => _or(b.$3.compareTo(a.$3), RankOrder.compare(a.$2, b.$2)));
  final heads = [
    tr('Genel sıra'),
    d.school.group,
    tr('Okul no'),
    tr('Adı'),
    tr('Soyadı'),
    for (final s in subs) s.name,
    tr('Girdiği ders'),
    tr('Ortalama başarı %'),
    if (o.base.level) tr('Not / düzey'),
  ];
  final merges = <String>[];
  final sheet = _top(d.school, SchoolInfo.upper(tr('Genel sıralama')),
      '${_bulkInfo(d, classNames)}   ·   ${tr('Değer')}: ${_valueHead(o.value)}', heads.length, merges);
  final head = sheet.length;
  sheet.add([for (final h in heads) XCell(h, XStyle.head)]);
  var rank = 0;
  double? prev;
  for (final (i, (c, s, m)) in entries.indexed) {
    if (prev == null || (m - prev).abs() > 1e-9) rank = i + 1;
    prev = m;
    final z = i.isOdd;
    sheet.add([
      XCell(rank, _z(XStyle.int0, z)),
      XCell(c, _z(XStyle.textC, z)),
      XCell(s.number, _z(XStyle.textC, z)),
      XCell(s.firstName, _z(XStyle.text, z)),
      XCell(s.lastName, _z(XStyle.text, z)),
      for (final sub in subs)
        if (d.cell(s.id, sub.key) case final cell?)
          XCell(_r2(d.valueOf(cell, o.value)), o.value == BulkValue.net ? _z(XStyle.num2, z) : _valueStyle(o, cell, z))
        else
          XCell(d.inputOf(sub, c) == null ? '—' : tr('Girmedi'), XStyle.absent),
      XCell([for (final sub in subs) ?d.cell(s.id, sub.key)].length, _z(XStyle.int0, z)),
      XCell(_r2(m), XStyle.sumNum),
      if (o.base.level) XCell(Level.of(m).name, _z(XStyle.textC, z)),
    ]);
  }
  _footnote(sheet, merges, heads.length, d.now);
  return XSheet(_sheetName(tr('Genel sıralama'), used), sheet,
      [8, 10, 10, 16, 16, for (final _ in subs) 11, 9, 11, if (o.base.level) 13],
      merges: merges, headRow: head + 1, heights: {0: 26, 1: 22, head: 40});
}

/// Öğrenci karnesi: dersler satırda; puan, sınıf ortalaması, sıralar.
XSheet _studentSheet(BulkData d, BulkXlsxOptions o, Student s, Set<String> used) {
  final subs = [for (final sub in d.subjects) if (d.inputOf(sub, s.className) != null) sub];
  final heads = [
    tr('Ders'),
    tr('Tarih'),
    tr('Doğru'),
    tr('Yanlış'),
    tr('Boş'),
    tr('Net'),
    tr('Puan'),
    tr('Tam puan'),
    tr('Başarı %'),
    tr('Sınıf ort.'),
    tr('Fark'),
    tr('Sınıf sırası'),
    tr('Genel sıra'),
    tr('Yüzdelik'),
    if (o.base.standard) tr('T puanı'),
    if (o.base.level) tr('Not / düzey'),
    if (o.base.passFail) tr('Sonuç'),
  ];
  final merges = <String>[];
  final info = [
    '${tr('Öğrenci')}: ${s.fullName}',
    '${tr('Okul no')}: ${s.number}',
    '${d.school.group}: ${s.className}',
    '${tr('Tarih')}: ${L10n.date(d.now)}',
  ].join('   ·   ');
  final sheet = _top(d.school, SchoolInfo.upper(tr('Öğrenci karnesi')), info, heads.length, merges);
  final head = sheet.length;
  sheet.add([for (final h in heads) XCell(h, XStyle.head)]);
  final first = sheet.length;
  final taken = <(String, double)>[];
  for (final (i, sub) in subs.indexed) {
    final z = i.isOdd;
    final c = d.cell(s.id, sub.key);
    final e = d.inputOf(sub, s.className)!.exam;
    if (c == null) {
      sheet.add([
        XCell(sub.name, _z(XStyle.text, z)),
        XCell(L10n.date(e.date), _z(XStyle.textC, z)),
        for (var k = 2; k < heads.length; k++) XCell(k == 2 ? tr('Girmedi') : null, XStyle.absent),
      ]);
      continue;
    }
    final r = c.r;
    final row = sheet.length;
    taken.add((sub.name, c.st.pct));
    sheet.add([
      XCell(sub.name, _z(XStyle.text, z)),
      XCell(L10n.date(e.date), _z(XStyle.textC, z)),
      XCell(r.correct, _z(XStyle.int0, z)),
      XCell(r.wrong, _z(XStyle.int0, z)),
      XCell(r.blank, _z(XStyle.int0, z)),
      XCell(_r2(r.net), _z(XStyle.num2, z)),
      XCell(_r2(r.score), _valueStyle(o, c, z)),
      XCell(_r2(e.rule.maxScore), _z(XStyle.num2, z)),
      XCell(_r2(c.st.pct), _pctStyle(o, c.st.pct, e, z)),
      XCell(_r2(c.classMean), _z(XStyle.num2, z)),
      XCell(_r2(r.score - c.classMean), _z(XStyle.num2, z), '${_ref(6, row)}-${_ref(9, row)}'),
      XCell('${c.st.rank} / ${c.classN}', _z(XStyle.textC, z)),
      XCell('${c.genRank} / ${c.genN}', _z(XStyle.textC, z)),
      XCell((c.st.percentile * 10).roundToDouble() / 10, _z(XStyle.num1, z)),
      if (o.base.standard) XCell((c.st.t * 10).roundToDouble() / 10, _z(XStyle.num1, z)),
      if (o.base.level) XCell(c.st.level.name, _z(XStyle.textC, z)),
      if (o.base.passFail) XCell(r.score >= e.rule.pass ? tr('Geçti') : tr('Kaldı'), _z(XStyle.textC, z)),
    ]);
  }
  final last = sheet.length - 1;
  if (taken.isNotEmpty) {
    final row = sheet.length;
    merges.add('${_ref(0, row)}:${_ref(1, row)}');
    sheet.add([
      XCell(tr('Ortalama'), XStyle.sumLabel),
      const XCell(null, XStyle.sumLabel),
      for (var k = 2; k < heads.length; k++)
        if (k <= 10 && k != 7)
          XCell(_aggCache(sheet, first, last, k, 'AVERAGE'), XStyle.sumNum, 'IFERROR(AVERAGE(${_ref(k, first)}:${_ref(k, last)}),"")')
        else
          const XCell(null, XStyle.sumNum),
    ]);
  }
  sheet.add([]);
  void line(String k, XCell v) {
    final row = sheet.length;
    merges.addAll(['${_ref(0, row)}:${_ref(2, row)}', '${_ref(3, row)}:${_ref(6, row)}']);
    sheet.add([XCell(k, XStyle.info), null, null, v, for (var i = 0; i < 3; i++) XCell(null, v.s)]);
  }

  taken.sort((a, b) => b.$2.compareTo(a.$2));
  line(tr('Girdiği ders'), XCell(taken.length, XStyle.sumInt));
  line(tr('Girmediği ders'), XCell(subs.length - taken.length, XStyle.sumInt));
  if (taken.isNotEmpty) {
    final m = taken.map((x) => x.$2).reduce((a, b) => a + b) / taken.length;
    line(tr('Ortalama başarı %'), XCell(_r2(m), XStyle.sumNum));
    line(tr('En başarılı ders'), XCell(taken.first.$1, XStyle.sumText));
    if (taken.length > 1) line(tr('Gelişmesi gereken ders'), XCell(taken.last.$1, XStyle.sumText));
  }
  if (o.base.signatures) _signatures(sheet, merges, d.school, heads.length, d.now);
  _footnote(sheet, merges, heads.length, d.now);
  return XSheet(_sheetName('${s.number} ${s.fullName}', used), sheet,
      [22, 11, 7, 7, 6, 7, 8, 8, 9, 9, 8, 10, 10, 9, if (o.base.standard) 8, if (o.base.level) 13, if (o.base.passFail) 9],
      merges: merges, headRow: head + 1, heights: {0: 26, 1: 22, head: 32}, landscape: true);
}
