import 'rank_order.dart';
import 'dart:convert';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:archive/archive.dart';

import '../l10n/l10n.dart';
import 'deneme.dart';
import 'models.dart';
import 'report.dart';
import 'scoring.dart';

part 'bulk_results_xlsx.dart';

/// Biçimli "Sınıf sonuç belgesi" (Excel .xlsx): kurum başlığı, renkli başlık
/// satırı, sınıf ortalamaları, başarı özeti ve imza alanı. Her sınıf ayrı
/// sayfada; istenirse genel özet, tüm öğrencilerin sıralaması ve soru
/// analizi sayfaları da eklenir. Ortalamalar Excel formülüdür; puan elle
/// düzeltilirse ortalamalar kendiliğinden güncellenir.
///
/// Aynı sayfa modeli ([XSheet]) uygulamadaki önizlemede de çizilir.

/// Hücre biçimleri (styles.xml'deki cellXfs sırasıyla).
enum XStyle {
  plain,
  titleBand, // koyu zümrüt zemin, beyaz kalın (kurum adı)
  title, // kalın lacivert, büyük (belge adı)
  sub, // gri, ortalı (sınav bilgisi)
  head, // lacivert zemin, beyaz kalın (sütun başlıkları)
  text,
  textZ,
  num2,
  num2Z,
  int0,
  int0Z,
  sumLabel, // fildişi zemin, kalın
  sumNum,
  high, // yüksek puan: zümrüt zemin, beyaz yazı
  low, // geçme altı: açık mercan zemin, koyu kırmızı yazı
  signRole,
  signLine,
  note,
  absent,
  textC,
  textCZ,
  num1,
  num1Z,
  sumText,
  info, // bilgi etiketi (kalın, sola)
  sumInt, // fildişi zemin, kalın tam sayı
}

class XCell {
  final Object? v; // String, num ya da null
  final XStyle s;

  /// Excel formülü (= olmadan). Önbellek değeri [v].
  final String? f;
  const XCell(this.v, [this.s = XStyle.text, this.f]);
}

class XSheet {
  final String name;
  final List<List<XCell?>> rows;
  final List<double> widths;
  final List<String> merges;

  /// Bu satıra kadar (dahil, 1'den) donmuş ve her basılı sayfada tekrar eden başlık.
  final int headRow;
  final Map<int, double> heights;
  final bool landscape;
  XSheet(this.name, this.rows, this.widths, {this.merges = const [], this.headRow = 0, this.heights = const {}, this.landscape = true});
}

/// Satır listesi.
enum XlsSort { number, rank, firstName, lastName }

class ClassXlsxOptions {
  final XlsSort sort;
  final bool absent; // sınava girmeyenler "Girmedi" satırıyla
  final bool level; // not / düzey sütunu
  final bool passFail; // Geçti / Kaldı
  final bool standard; // T puanı ve yüzdelik
  final bool outcomes; // kazanım yüzdeleri
  final bool answers; // soru soru öğrenci cevapları
  final bool sections; // deneme: ders ders D/Y/Net
  final bool booklet; // kitapçık türü
  final bool colors; // yüksek / geçme altı puanlar renkli
  final bool signatures; // imza alanı
  final bool summary; // "Genel özet" sayfası (birden çok sınıfta)
  final bool ranking; // "Tüm öğrenciler" sıralaması (birden çok sınıfta)
  final bool items; // "Soru analizi" sayfası
  const ClassXlsxOptions({
    this.sort = XlsSort.number,
    this.absent = true,
    this.level = true,
    this.passFail = true,
    this.standard = false,
    this.outcomes = false,
    this.answers = false,
    this.sections = true,
    this.booklet = false,
    this.colors = true,
    this.signatures = true,
    this.summary = true,
    this.ranking = true,
    this.items = false,
  });

  ClassXlsxOptions copyWith({
    XlsSort? sort,
    bool? absent,
    bool? level,
    bool? passFail,
    bool? standard,
    bool? outcomes,
    bool? answers,
    bool? sections,
    bool? booklet,
    bool? colors,
    bool? signatures,
    bool? summary,
    bool? ranking,
    bool? items,
  }) =>
      ClassXlsxOptions(
        sort: sort ?? this.sort,
        absent: absent ?? this.absent,
        level: level ?? this.level,
        passFail: passFail ?? this.passFail,
        standard: standard ?? this.standard,
        outcomes: outcomes ?? this.outcomes,
        answers: answers ?? this.answers,
        sections: sections ?? this.sections,
        booklet: booklet ?? this.booklet,
        colors: colors ?? this.colors,
        signatures: signatures ?? this.signatures,
        summary: summary ?? this.summary,
        ranking: ranking ?? this.ranking,
        items: items ?? this.items,
      );
}

/// Bir sınıfın verisi: o sınıfın sınavı, okunan sonuçlar ve sınıf listesi.
class ClassXlsxInput {
  final Exam exam;
  final List<Result> results;
  final List<Student> classStudents;
  const ClassXlsxInput(this.exam, this.results, this.classStudents);
}

String colName(int i) {
  var n = i + 1;
  var s = '';
  while (n > 0) {
    final m = (n - 1) % 26;
    s = String.fromCharCode(65 + m) + s;
    n = (n - 1) ~/ 26;
  }
  return s;
}

int _or(int c, int tie) => c != 0 ? c : tie;

String _ref(int c, int r) => '${colName(c)}${r + 1}';

double _r2(double v) => (v * 100).roundToDouble() / 100;

/// Excel sayfa adı: en çok 31 harf, []:*?/\ yok, tekrar etmez.
String _sheetName(String s, Set<String> used) {
  var b = s.replaceAll(RegExp(r'[\[\]:*?/\\]'), '-').trim();
  if (b.isEmpty) b = tr('Sayfa');
  if (b.length > 31) b = b.substring(0, 31);
  var n = b;
  for (var i = 2; used.contains(n.toLowerCase()); i++) {
    final suf = ' ($i)';
    n = (b.length + suf.length > 31 ? b.substring(0, 31 - suf.length) : b) + suf;
  }
  used.add(n.toLowerCase());
  return n;
}

/// Bir sütun: başlık, genişlik, hücre ve alttaki özet (ortalama/en yüksek/en düşük).
class _Col {
  final String head;
  final double width;
  final XCell Function(_Row r, bool zebra) cell;
  final bool stat; // ortalama satırlarına girer
  final double? Function(_Row r)? value; // özet için sayısal değer
  const _Col(this.head, this.width, this.cell, {this.stat = false, this.value});
}

class _Row {
  final int index;
  final Student? student;
  final StudentStanding? st;
  final DenemeRow? deneme;
  const _Row(this.index, this.student, this.st, this.deneme);
  Result? get r => st?.result;
}

XStyle _z(XStyle s, bool z) => !z
    ? s
    : switch (s) {
        XStyle.text => XStyle.textZ,
        XStyle.num2 => XStyle.num2Z,
        XStyle.int0 => XStyle.int0Z,
        XStyle.textC => XStyle.textCZ,
        XStyle.num1 => XStyle.num1Z,
        _ => s,
      };

int _numCmp(Student a, Student b) {
  final c = (int.tryParse(a.number) ?? 1 << 30).compareTo(int.tryParse(b.number) ?? 1 << 30);
  return c != 0 ? c : a.number.compareTo(b.number);
}

/// Bütün sayfaları kurar (önizleme ve dosya aynı modelden).
List<XSheet> buildClassResultSheets(
  List<ClassXlsxInput> classes, {
  required Map<String, Student> students,
  SchoolInfo school = const SchoolInfo(),
  ClassXlsxOptions o = const ClassXlsxOptions(),
  DateTime? now,
}) {
  final used = <String>{};
  final out = <XSheet>[];
  final stamp = now ?? DateTime.now();
  final multi = classes.length > 1;
  final reports = [for (final c in classes) ExamReport.build(c.exam, c.results)];
  if (multi && o.summary) out.add(_summarySheet(classes, reports, school, o, used, stamp));
  for (final (i, c) in classes.indexed) {
    out.add(_classSheet(c, reports[i], students, school, o, used, stamp));
  }
  if (multi && o.ranking) out.add(_rankingSheet(classes, reports, students, school, o, used, stamp));
  if (o.items) out.add(_itemsSheet(classes, reports, school, used, stamp));
  return out;
}

/// Üst bilgi satırları: kurum bandı, belge adı, sınav bilgisi, boş satır.
List<List<XCell?>> _top(SchoolInfo school, String title, String info, int width, List<String> merges) {
  final last = colName(math.max(width - 1, 0));
  merges.addAll(['A1:${last}1', 'A2:${last}2', 'A3:${last}3']);
  final inst = school.name.trim().isEmpty ? tr('Netice') : school.name.trim();
  return [
    [XCell(inst, XStyle.titleBand)],
    [XCell(title, XStyle.title)],
    [XCell(info, XStyle.sub)],
    [],
  ];
}

String _infoLine(Exam e, SchoolInfo school, {String? className}) => [
      '${tr('Sınav')}: ${e.name}',
      if (className != null) '${school.group}: $className',
      '${tr('Tarih')}: ${L10n.date(e.date)}',
      if (school.subject.trim().isNotEmpty) '${tr('Ders')}: ${school.subject.trim()}',
      '${tr('Soru')}: ${e.questionCount}',
      '${tr('Tam puan')}: ${_fmt(e.rule.maxScore)}',
    ].join('   ·   ');

String _fmt(double v) => v == v.roundToDouble() ? v.round().toString() : v.toStringAsFixed(2).replaceAll('.', L10n.decimal);

XSheet _classSheet(ClassXlsxInput c, ExamReport report, Map<String, Student> students, SchoolInfo school,
    ClassXlsxOptions o, Set<String> used, DateTime now) {
  final e = c.exam;
  final pass = e.rule.pass;
  final max = e.rule.maxScore;
  final deneme = e.isMultiSubject && o.sections ? DenemeReport.build(e, c.results) : null;
  final byStudent = <String, StudentStanding>{
    for (final s in report.standings)
      if (s.result.sheet.studentId != null) s.result.sheet.studentId!: s,
  };

  // Satırlar: okunanlar + (istenirse) girmeyenler + eşleşmeyen kâğıtlar.
  final rows = <_Row>[];
  final seen = <String>{};
  for (final st in report.standings) {
    final s = students[st.result.sheet.studentId];
    if (s != null) seen.add(s.id);
    rows.add(_Row(0, s, st, deneme?.rows.where((x) => identical(x.result, st.result)).firstOrNull));
  }
  if (o.absent) {
    for (final s in c.classStudents) {
      if (!seen.contains(s.id) && byStudent[s.id] == null) rows.add(_Row(0, s, null, null));
    }
  }
  rows.sort((a, b) {
    if ((a.st == null) != (b.st == null) && o.sort == XlsSort.rank) return a.st == null ? 1 : -1;
    final x = a.student, y = b.student;
    if ((x == null) != (y == null)) return x == null ? 1 : -1;
    final cmp = switch (o.sort) {
      // Eşit puanda numara, sonra ad (RankOrder).
      XlsSort.rank => _or((a.st!.rank).compareTo(b.st!.rank), RankOrder.compare(x, y, ra: a.r, rb: b.r)),
      XlsSort.number => x == null ? 0 : _numCmp(x, y!),
      XlsSort.firstName => x == null ? 0 : x.fullName.toLowerCase().compareTo(y!.fullName.toLowerCase()),
      XlsSort.lastName => x == null ? 0 : x.lastName.toLowerCase().compareTo(y!.lastName.toLowerCase()),
    };
    if (cmp != 0) return cmp;
    return (x?.fullName ?? '').compareTo(y?.fullName ?? '');
  });
  final data = [for (final (i, r) in rows.indexed) _Row(i + 1, r.student, r.st, r.deneme)];

  XCell n2(double? v, bool z) => v == null ? XCell(null, _z(XStyle.num2, z)) : XCell(_r2(v), _z(XStyle.num2, z));
  XCell n1(double? v, bool z) => v == null ? XCell(null, _z(XStyle.num1, z)) : XCell((v * 10).roundToDouble() / 10, _z(XStyle.num1, z));
  XCell i0(int? v, bool z) => XCell(v, _z(XStyle.int0, z));
  XCell t(String v, bool z, {bool center = false}) => XCell(v, _z(center ? XStyle.textC : XStyle.text, z));
  XCell absentCell() => XCell(tr('Girmedi'), XStyle.absent);

  final cols = <_Col>[
    _Col(tr('S.No'), 6, (r, z) => i0(r.index, z)),
    _Col(tr('Okul no'), 10, (r, z) => t(r.student?.number ?? (r.r?.sheet.readNumber ?? ''), z, center: true)),
    _Col(tr('Adı'), 16, (r, z) => t(r.student?.firstName ?? tr('Eşleşmeyen kâğıt'), z)),
    _Col(tr('Soyadı'), 16, (r, z) => t(r.student?.lastName ?? '', z)),
    if (o.booklet && e.hasBooklets)
      _Col(tr('Kitapçık'), 9, (r, z) => r.r == null ? absentCell() : t(String.fromCharCode(65 + r.r!.sheet.booklet), z, center: true)),
    _Col(tr('Doğru'), 8, (r, z) => r.r == null ? absentCell() : i0(r.r!.correct, z), stat: true, value: (r) => r.r?.correct.toDouble()),
    _Col(tr('Yanlış'), 8, (r, z) => r.r == null ? absentCell() : i0(r.r!.wrong, z), stat: true, value: (r) => r.r?.wrong.toDouble()),
    _Col(tr('Boş'), 7, (r, z) => r.r == null ? absentCell() : i0(r.r!.blank, z), stat: true, value: (r) => r.r?.blank.toDouble()),
    _Col(tr('Net'), 8, (r, z) => r.r == null ? absentCell() : n2(r.r!.net, z), stat: true, value: (r) => r.r?.net),
    if (deneme != null) ...[
      for (final (si, sec) in e.sections.indexed) ...[
        _Col('${sec.name} ${tr('D')}', 7, (r, z) => r.deneme == null ? absentCell() : i0(r.deneme!.sections[si].correct, z),
            stat: true, value: (r) => r.deneme?.sections[si].correct.toDouble()),
        _Col('${sec.name} ${tr('Y')}', 7, (r, z) => r.deneme == null ? absentCell() : i0(r.deneme!.sections[si].wrong, z),
            stat: true, value: (r) => r.deneme?.sections[si].wrong.toDouble()),
        _Col('${sec.name} ${tr('Net')}', 8, (r, z) => r.deneme == null ? absentCell() : n2(r.deneme!.sections[si].net, z),
            stat: true, value: (r) => r.deneme?.sections[si].net),
      ],
      if (e.hasWeightedScore)
        _Col(tr('Deneme puanı'), 10, (r, z) => r.deneme?.weighted == null ? absentCell() : n2(r.deneme!.weighted, z),
            stat: true, value: (r) => r.deneme?.weighted),
    ],
    if (e.hasOpen) ...[
      _Col(tr('Test puanı'), 9, (r, z) => r.r == null ? absentCell() : n2(r.r!.testScore, z), stat: true, value: (r) => r.r?.testScore),
      for (final (qi, q) in e.openQuestions.indexed)
        _Col(q.label, 8, (r, z) {
          final v = r.r == null || qi >= r.r!.sheet.openScores.length ? null : r.r!.sheet.openScores[qi];
          return r.r == null ? absentCell() : n2(v, z);
        }, stat: true, value: (r) => r.r == null || qi >= r.r!.sheet.openScores.length ? null : r.r!.sheet.openScores[qi]),
      _Col(tr('Klasik toplam'), 9, (r, z) => r.r == null ? absentCell() : n2(r.r!.openScore, z), stat: true, value: (r) => r.r?.openScore),
    ],
    _Col(tr('Puan'), 9, (r, z) {
      if (r.r == null) return absentCell();
      final v = r.r!.score;
      if (o.colors && v < pass) return XCell(_r2(v), XStyle.low);
      if (o.colors && v >= max * 0.85) return XCell(_r2(v), XStyle.high);
      return n2(v, z);
    }, stat: true, value: (r) => r.r?.score),
    _Col(tr('Başarı %'), 9, (r, z) => r.st == null ? absentCell() : n1(r.st!.pct, z), stat: true, value: (r) => r.st?.pct),
    _Col(tr('Sınıf sırası'), 8, (r, z) => r.st == null ? absentCell() : i0(r.st!.rank, z)),
    if (o.level) _Col(tr('Not / düzey'), 14, (r, z) => r.st == null ? absentCell() : t(r.st!.level.name, z, center: true)),
    if (o.passFail)
      _Col(tr('Sonuç'), 9, (r, z) => r.r == null ? absentCell() : t(r.r!.score >= pass ? tr('Geçti') : tr('Kaldı'), z, center: true)),
    if (o.standard) ...[
      _Col(tr('T puanı'), 8, (r, z) => r.st == null ? absentCell() : n1(r.st!.t, z), stat: true, value: (r) => r.st?.t),
      _Col(tr('Yüzdelik'), 9, (r, z) => r.st == null ? absentCell() : n1(r.st!.percentile, z)),
    ],
    if (o.outcomes)
      for (final oc in report.outcomes)
        _Col(tr('Kazanım: {0} %', [oc.code]), 12, (r, z) => r.r == null ? absentCell() : n1(oc.rateOf(e, r.r!) * 100, z),
            stat: true, value: (r) => r.r == null ? null : oc.rateOf(e, r.r!) * 100),
    if (o.answers)
      for (final (qi, q) in e.questions.indexed)
        _Col('S${q.no}', 4.5, (r, z) {
          if (r.r == null) return const XCell('', XStyle.absent);
          final a = qi < r.r!.sheet.answers.length ? r.r!.sheet.answers[qi].marked : const <int>{};
          final txt = a.isEmpty ? '' : a.map((c) => String.fromCharCode(65 + c)).join('/');
          final oc = qi < r.r!.outcomes.length ? r.r!.outcomes[qi] : Outcome.blank;
          if (o.colors && oc == Outcome.wrong) return XCell(txt, XStyle.low);
          return t(txt, z, center: true);
        }),
  ];
  final width = cols.length;
  final merges = <String>[];
  final cls = c.exam.className;
  final title = SchoolInfo.upper(tr('Sınıf sonuç belgesi'));
  final sheet = _top(school, title, _infoLine(e, school, className: cls), width, merges);
  final head = sheet.length; // 0 tabanlı başlık satırı
  sheet.add([for (final col in cols) XCell(col.head, XStyle.head)]);
  final first = sheet.length;
  for (final (i, r) in data.indexed) {
    final z = i.isOdd;
    sheet.add([for (final col in cols) col.cell(r, z)]);
  }
  final last = sheet.length - 1;

  // Ortalama / en yüksek / en düşük (formül + önbellek değeri).
  final firstStat = cols.indexWhere((x) => x.stat);
  if (data.isNotEmpty && firstStat > 0) {
    sheet.add([]);
    for (final (label, fn, agg) in [
      (tr('Sınıf ortalaması'), 'AVERAGE', (List<double> v) => v.reduce((a, b) => a + b) / v.length),
      (tr('En yüksek'), 'MAX', (List<double> v) => v.reduce(math.max)),
      (tr('En düşük'), 'MIN', (List<double> v) => v.reduce(math.min)),
    ]) {
      final row = sheet.length;
      merges.add('${_ref(0, row)}:${_ref(firstStat - 1, row)}');
      sheet.add([
        XCell(label, XStyle.sumLabel),
        for (var k = 1; k < firstStat; k++) const XCell(null, XStyle.sumLabel),
        for (var k = firstStat; k < width; k++)
          () {
            final col = cols[k];
            if (!col.stat || col.value == null) return const XCell(null, XStyle.sumNum);
            final vals = [for (final r in data) ?col.value!(r)];
            final range = '${_ref(k, first)}:${_ref(k, last)}';
            return XCell(vals.isEmpty ? null : _r2(agg(vals)), XStyle.sumNum, 'IFERROR($fn($range),"")');
          }(),
      ]);
    }
  }

  // Başarı özeti.
  final took = data.where((r) => r.r != null).length;
  final absentCount = data.where((r) => r.r == null && r.student != null).length;
  final passed = data.where((r) => r.r != null && r.r!.score >= pass).length;
  final scoreCol = cols.indexWhere((x) => x.head == tr('Puan'));
  sheet.add([]);
  final infoStart = sheet.length;
  void info(String k, XCell v) {
    final row = sheet.length;
    merges.add('${_ref(0, row)}:${_ref(2, row)}');
    sheet.add([XCell(k, XStyle.info), null, null, v]);
  }

  final range = '${_ref(scoreCol, first)}:${_ref(scoreCol, math.max(last, first))}';
  info(tr('Sınava giren öğrenci'), XCell(took, XStyle.sumInt, data.isEmpty ? null : 'COUNT($range)'));
  if (o.absent) info(tr('Sınava girmeyen'), XCell(absentCount, XStyle.sumInt));
  info(tr('Geçme puanı'), XCell(_r2(pass), XStyle.sumNum));
  info(tr('Geçen öğrenci'), XCell(passed, XStyle.sumInt, data.isEmpty ? null : 'COUNTIF($range,">="&${_ref(3, infoStart + (o.absent ? 2 : 1))})'));
  final passedRow = sheet.length - 1;
  info(tr('Başarı oranı %'),
      XCell(took == 0 ? null : _r2(passed * 100 / took), XStyle.sumNum, 'IFERROR(${_ref(3, passedRow)}/${_ref(3, infoStart)}*100,"")'));
  info(tr('Standart sapma'), XCell(_r2(report.stats.stdDev), XStyle.sumNum));

  if (o.signatures) _signatures(sheet, merges, school, width, now);
  _footnote(sheet, merges, width, now);
  return XSheet(_sheetName(cls, used), sheet, [for (final col in cols) col.width],
      merges: merges, headRow: head + 1, heights: {0: 26, 1: 22, head: 32});
}

void _signatures(List<List<XCell?>> sheet, List<String> merges, SchoolInfo school, int width, DateTime now) {
  sheet.add([]);
  final row = sheet.length;
  merges.add('${_ref(0, row)}:${_ref(math.max(width - 1, 0), row)}');
  sheet.add([XCell('${tr('Tarih')}: ${L10n.date(now)}', XStyle.note)]);
  sheet.add([]);
  // Sol: ders öğretmeni; sağ: kurum amiri. Geniş tablolarda sağa yaslı.
  final w = math.max(width, 6);
  final left = (0, 2);
  final right = (w - 3, w - 1);
  final blocks = [
    (left, school.instructorRole, school.teacher.trim()),
    (right, school.headRole, school.principal.trim()),
  ];
  for (final (k, style) in [(0, XStyle.signRole), (1, XStyle.plain), (2, XStyle.plain), (3, XStyle.signLine)]) {
    final r = sheet.length;
    final cells = List<XCell?>.filled(w, null);
    for (final ((a, b), role, name) in blocks) {
      merges.add('${_ref(a, r)}:${_ref(b, r)}');
      cells[a] = switch (k) {
        0 => XCell(role, style),
        1 => XCell(name, XStyle.signRole),
        2 => const XCell(null, XStyle.plain),
        _ => XCell(tr('İmza'), style),
      };
    }
    sheet.add(cells);
  }
}

void _footnote(List<List<XCell?>> sheet, List<String> merges, int width, DateTime now) {
  sheet.add([]);
  final row = sheet.length;
  merges.add('${_ref(0, row)}:${_ref(math.max(width - 1, 0), row)}');
  String two(int v) => v.toString().padLeft(2, '0');
  sheet.add([XCell(tr('Netice ile hazırlandı · {0}', ['${L10n.date(now)} ${two(now.hour)}:${two(now.minute)}']), XStyle.note)]);
}

XSheet _summarySheet(List<ClassXlsxInput> classes, List<ExamReport> reports, SchoolInfo school, ClassXlsxOptions o,
    Set<String> used, DateTime now) {
  final e = classes.first.exam;
  final pass = e.rule.pass;
  final heads = [
    school.group,
    tr('Öğrenci'),
    tr('Giren'),
    tr('Girmeyen'),
    tr('Ort. doğru'),
    tr('Ort. yanlış'),
    tr('Ort. net'),
    tr('Ort. puan'),
    tr('En yüksek'),
    tr('En düşük'),
    tr('Std. sapma'),
    tr('Başarı oranı %'),
    tr('Sıra'),
  ];
  final merges = <String>[];
  final sheet = _top(school, SchoolInfo.upper(tr('Genel özet')), _infoLine(e, school), heads.length, merges);
  final head = sheet.length;
  sheet.add([for (final h in heads) XCell(h, XStyle.head)]);
  final means = [for (final r in reports) r.results.isEmpty ? -1.0 : r.stats.mean];
  int rankOf(int i) => means[i] < 0 ? 0 : 1 + means.where((m) => m > means[i]).length;
  final first = sheet.length;
  for (final (i, c) in classes.indexed) {
    final r = reports[i];
    final z = i.isOdd;
    final took = c.results.length;
    final passed = c.results.where((x) => x.score >= pass).length;
    final has = took > 0;
    sheet.add([
      XCell(c.exam.className, _z(XStyle.text, z)),
      XCell(c.classStudents.length, _z(XStyle.int0, z)),
      XCell(took, _z(XStyle.int0, z)),
      XCell(math.max(0, c.classStudents.length - took), _z(XStyle.int0, z)),
      XCell(has ? _r2(r.meanCorrect) : null, _z(XStyle.num2, z)),
      XCell(has ? _r2(r.meanWrong) : null, _z(XStyle.num2, z)),
      XCell(has ? _r2(r.meanNet) : null, _z(XStyle.num2, z)),
      XCell(has ? _r2(r.stats.mean) : null, o.colors && has && r.stats.mean < pass ? XStyle.low : _z(XStyle.num2, z)),
      XCell(has ? _r2(r.stats.max) : null, _z(XStyle.num2, z)),
      XCell(has ? _r2(r.stats.min) : null, _z(XStyle.num2, z)),
      XCell(has ? _r2(r.stats.stdDev) : null, _z(XStyle.num2, z)),
      XCell(has ? _r2(passed * 100 / took) : null, _z(XStyle.num1, z)),
      XCell(has ? rankOf(i) : null, _z(XStyle.int0, z)),
    ]);
  }
  final last = sheet.length - 1;
  // Genel satırı: bütün öğrenciler üzerinden.
  final all = [for (final c in classes) ...c.results];
  final allReport = all.isEmpty ? null : ExamReport.build(e, all);
  final passedAll = all.where((x) => x.score >= pass).length;
  String sum(int k) => 'SUM(${_ref(k, first)}:${_ref(k, last)})';
  sheet.add([
    XCell(tr('Genel'), XStyle.sumLabel),
    XCell(classes.fold<int>(0, (a, c) => a + c.classStudents.length), XStyle.sumInt, sum(1)),
    XCell(all.length, XStyle.sumInt, sum(2)),
    XCell(classes.fold<int>(0, (a, c) => a + math.max(0, c.classStudents.length - c.results.length)), XStyle.sumInt, sum(3)),
    XCell(allReport == null ? null : _r2(allReport.meanCorrect), XStyle.sumNum),
    XCell(allReport == null ? null : _r2(allReport.meanWrong), XStyle.sumNum),
    XCell(allReport == null ? null : _r2(allReport.meanNet), XStyle.sumNum),
    XCell(allReport == null ? null : _r2(allReport.stats.mean), XStyle.sumNum),
    XCell(allReport == null ? null : _r2(allReport.stats.max), XStyle.sumNum),
    XCell(allReport == null ? null : _r2(allReport.stats.min), XStyle.sumNum),
    XCell(allReport == null ? null : _r2(allReport.stats.stdDev), XStyle.sumNum),
    XCell(all.isEmpty ? null : _r2(passedAll * 100 / all.length), XStyle.sumNum),
    const XCell(null, XStyle.sumNum),
  ]);
  if (o.signatures) _signatures(sheet, merges, school, heads.length, now);
  _footnote(sheet, merges, heads.length, now);
  return XSheet(_sheetName(tr('Genel özet'), used), sheet, [14, 9, 8, 9, 10, 10, 10, 10, 10, 10, 10, 12, 7],
      merges: merges, headRow: head + 1, heights: {0: 26, 1: 22, head: 32});
}

XSheet _rankingSheet(List<ClassXlsxInput> classes, List<ExamReport> reports, Map<String, Student> students, SchoolInfo school,
    ClassXlsxOptions o, Set<String> used, DateTime now) {
  final e = classes.first.exam;
  final pass = e.rule.pass;
  final entries = <(ClassXlsxInput, StudentStanding)>[
    for (final (i, c) in classes.indexed)
      for (final st in reports[i].standings) (c, st),
  ]..sort(RankOrder.byScore(((ClassXlsxInput, StudentStanding) e) => e.$2.result.score, (e) => e.$2.result, students));
  final heads = [
    tr('Genel sıra'),
    school.group,
    tr('Sınıf sırası'),
    tr('Okul no'),
    tr('Adı'),
    tr('Soyadı'),
    tr('Doğru'),
    tr('Yanlış'),
    tr('Boş'),
    tr('Net'),
    tr('Puan'),
    if (o.level) tr('Not / düzey'),
  ];
  final merges = <String>[];
  final sheet = _top(school, SchoolInfo.upper(tr('Tüm öğrenciler sıralaması')), _infoLine(e, school), heads.length, merges);
  final head = sheet.length;
  sheet.add([for (final h in heads) XCell(h, XStyle.head)]);
  var rank = 0;
  double? prev;
  for (final (i, (c, st)) in entries.indexed) {
    final r = st.result;
    if (prev == null || (r.score - prev).abs() > 1e-9) rank = i + 1;
    prev = r.score;
    final s = students[r.sheet.studentId];
    final z = i.isOdd;
    sheet.add([
      XCell(rank, _z(XStyle.int0, z)),
      XCell(c.exam.className, _z(XStyle.textC, z)),
      XCell(st.rank, _z(XStyle.int0, z)),
      XCell(s?.number ?? (r.sheet.readNumber ?? ''), _z(XStyle.textC, z)),
      XCell(s?.firstName ?? tr('Eşleşmeyen kâğıt'), _z(XStyle.text, z)),
      XCell(s?.lastName ?? '', _z(XStyle.text, z)),
      XCell(r.correct, _z(XStyle.int0, z)),
      XCell(r.wrong, _z(XStyle.int0, z)),
      XCell(r.blank, _z(XStyle.int0, z)),
      XCell(_r2(r.net), _z(XStyle.num2, z)),
      XCell(_r2(r.score),
          o.colors && r.score < pass ? XStyle.low : (o.colors && r.score >= e.rule.maxScore * 0.85 ? XStyle.high : _z(XStyle.num2, z))),
      if (o.level) XCell(st.level.name, _z(XStyle.textC, z)),
    ]);
  }
  _footnote(sheet, merges, heads.length, now);
  return XSheet(_sheetName(tr('Tüm öğrenciler'), used), sheet, [8, 10, 8, 10, 16, 16, 8, 8, 7, 8, 9, if (o.level) 14],
      merges: merges, headRow: head + 1, heights: {0: 26, 1: 22, head: 32});
}

XSheet _itemsSheet(List<ClassXlsxInput> classes, List<ExamReport> reports, SchoolInfo school, Set<String> used, DateTime now) {
  final e = classes.first.exam;
  final all = [for (final c in classes) ...c.results];
  final allReport = ExamReport.build(e, all);
  final multi = classes.length > 1;
  final heads = [
    tr('Soru'),
    tr('Doğru cevap'),
    tr('Kazanım'),
    if (multi) for (final c in classes) '${c.exam.className} %',
    multi ? tr('Genel %') : tr('Doğru oranı %'),
    tr('Ayırt edicilik'),
    tr('Boş bırakan'),
  ];
  final merges = <String>[];
  final sheet = _top(school, SchoolInfo.upper(tr('Soru analizi')), _infoLine(e, school), heads.length, merges);
  final head = sheet.length;
  sheet.add([for (final h in heads) XCell(h, XStyle.head)]);
  for (final (i, q) in e.questions.indexed) {
    final z = i.isOdd;
    double? p(ExamReport r) => r.results.isEmpty || i >= r.items.length ? null : r.items[i].p * 100;
    XCell pc(double? v) => XCell(v == null ? null : (v * 10).roundToDouble() / 10,
        v != null && v < 30 ? XStyle.low : _z(XStyle.num1, z));
    final it = i < allReport.items.length ? allReport.items[i] : null;
    sheet.add([
      XCell(q.no, _z(XStyle.int0, z)),
      XCell(q.cancelled ? tr('İptal') : q.correct.map((c) => String.fromCharCode(65 + c)).join('/'), _z(XStyle.textC, z)),
      XCell(q.outcomeCode ?? '', _z(XStyle.text, z)),
      if (multi) for (final r in reports) pc(p(r)),
      pc(p(allReport)),
      XCell(it == null || all.isEmpty ? null : _r2(it.d), _z(XStyle.num2, z)),
      XCell(it == null || all.isEmpty ? null : it.blankCount, _z(XStyle.int0, z)),
    ]);
  }
  _footnote(sheet, merges, heads.length, now);
  return XSheet(_sheetName(tr('Soru analizi'), used), sheet,
      [7, 10, 22, if (multi) for (final _ in classes) 9, 10, 11, 10],
      merges: merges, headRow: head + 1, heights: {0: 26, 1: 22, head: 32}, landscape: false);
}

// ---------------------------------------------------------------------------
// .xlsx yazıcı

const _styles = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
    '<styleSheet xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main">'
    '<numFmts count="1"><numFmt numFmtId="164" formatCode="0.0"/></numFmts>'
    '<fonts count="8">'
    '<font><sz val="10.5"/><color rgb="FF1F2937"/><name val="Calibri"/></font>' // 0
    '<font><b/><sz val="10.5"/><color rgb="FFFFFFFF"/><name val="Calibri"/></font>' // 1 beyaz kalın
    '<font><b/><sz val="15"/><color rgb="FF0F1B3D"/><name val="Calibri"/></font>' // 2 başlık
    '<font><sz val="10"/><color rgb="FF6B7280"/><name val="Calibri"/></font>' // 3 gri
    '<font><b/><sz val="10.5"/><color rgb="FF0F1B3D"/><name val="Calibri"/></font>' // 4 lacivert kalın
    '<font><b/><sz val="13"/><color rgb="FFFFFFFF"/><name val="Calibri"/></font>' // 5 bant
    '<font><b/><sz val="10.5"/><color rgb="FF9A3412"/><name val="Calibri"/></font>' // 6 koyu kırmızı
    '<font><i/><sz val="9"/><color rgb="FF6B7280"/><name val="Calibri"/></font>' // 7 not
    '</fonts>'
    '<fills count="9">'
    '<fill><patternFill patternType="none"/></fill>'
    '<fill><patternFill patternType="gray125"/></fill>'
    '<fill><patternFill patternType="solid"><fgColor rgb="FF0F1B3D"/></patternFill></fill>' // 2 lacivert
    '<fill><patternFill patternType="solid"><fgColor rgb="FF047857"/></patternFill></fill>' // 3 koyu zümrüt
    '<fill><patternFill patternType="solid"><fgColor rgb="FFF3F4F6"/></patternFill></fill>' // 4 zebra
    '<fill><patternFill patternType="solid"><fgColor rgb="FFF6F3EC"/></patternFill></fill>' // 5 fildişi
    '<fill><patternFill patternType="solid"><fgColor rgb="FFFBE0D6"/></patternFill></fill>' // 6 mercan
    '<fill><patternFill patternType="solid"><fgColor rgb="FF059669"/></patternFill></fill>' // 7 zümrüt
    '<fill><patternFill patternType="solid"><fgColor rgb="FFFEF3C7"/></patternFill></fill>' // 8 açık sarı
    '</fills>'
    '<borders count="3">'
    '<border/>'
    '<border><left style="thin"><color rgb="FFD1D5DB"/></left><right style="thin"><color rgb="FFD1D5DB"/></right>'
    '<top style="thin"><color rgb="FFD1D5DB"/></top><bottom style="thin"><color rgb="FFD1D5DB"/></bottom></border>'
    '<border><top style="thin"><color rgb="FF0F1B3D"/></top></border>'
    '</borders>'
    '<cellStyleXfs count="1"><xf/></cellStyleXfs>'
    '<cellXfs count="26">'
    '<xf/>' // plain
    '<xf fontId="5" fillId="3" applyFont="1" applyFill="1" applyAlignment="1"><alignment horizontal="center" vertical="center"/></xf>' // titleBand
    '<xf fontId="2" applyFont="1" applyAlignment="1"><alignment horizontal="center" vertical="center"/></xf>' // title
    '<xf fontId="3" applyFont="1" applyAlignment="1"><alignment horizontal="center" vertical="center" wrapText="1"/></xf>' // sub
    '<xf fontId="1" fillId="2" borderId="1" applyFont="1" applyFill="1" applyBorder="1" applyAlignment="1"><alignment horizontal="center" vertical="center" wrapText="1"/></xf>' // head
    '<xf borderId="1" applyBorder="1" applyAlignment="1"><alignment vertical="center"/></xf>' // text
    '<xf fillId="4" borderId="1" applyFill="1" applyBorder="1" applyAlignment="1"><alignment vertical="center"/></xf>' // textZ
    '<xf numFmtId="2" borderId="1" applyNumberFormat="1" applyBorder="1" applyAlignment="1"><alignment horizontal="center"/></xf>' // num2
    '<xf numFmtId="2" fillId="4" borderId="1" applyNumberFormat="1" applyFill="1" applyBorder="1" applyAlignment="1"><alignment horizontal="center"/></xf>' // num2Z
    '<xf numFmtId="1" borderId="1" applyNumberFormat="1" applyBorder="1" applyAlignment="1"><alignment horizontal="center"/></xf>' // int0
    '<xf numFmtId="1" fillId="4" borderId="1" applyNumberFormat="1" applyFill="1" applyBorder="1" applyAlignment="1"><alignment horizontal="center"/></xf>' // int0Z
    '<xf fontId="4" fillId="5" borderId="1" applyFont="1" applyFill="1" applyBorder="1" applyAlignment="1"><alignment vertical="center"/></xf>' // sumLabel
    '<xf numFmtId="2" fontId="4" fillId="5" borderId="1" applyNumberFormat="1" applyFont="1" applyFill="1" applyBorder="1" applyAlignment="1"><alignment horizontal="center"/></xf>' // sumNum
    '<xf numFmtId="2" fontId="1" fillId="7" borderId="1" applyNumberFormat="1" applyFont="1" applyFill="1" applyBorder="1" applyAlignment="1"><alignment horizontal="center"/></xf>' // high
    '<xf numFmtId="2" fontId="6" fillId="6" borderId="1" applyNumberFormat="1" applyFont="1" applyFill="1" applyBorder="1" applyAlignment="1"><alignment horizontal="center"/></xf>' // low
    '<xf fontId="4" applyFont="1" applyAlignment="1"><alignment horizontal="center"/></xf>' // signRole
    '<xf fontId="3" borderId="2" applyFont="1" applyBorder="1" applyAlignment="1"><alignment horizontal="center"/></xf>' // signLine
    '<xf fontId="7" applyFont="1"/>' // note
    '<xf fontId="3" fillId="8" borderId="1" applyFont="1" applyFill="1" applyBorder="1" applyAlignment="1"><alignment horizontal="center"/></xf>' // absent
    '<xf borderId="1" applyBorder="1" applyAlignment="1"><alignment horizontal="center"/></xf>' // textC
    '<xf fillId="4" borderId="1" applyFill="1" applyBorder="1" applyAlignment="1"><alignment horizontal="center"/></xf>' // textCZ
    '<xf numFmtId="164" borderId="1" applyNumberFormat="1" applyBorder="1" applyAlignment="1"><alignment horizontal="center"/></xf>' // num1
    '<xf numFmtId="164" fillId="4" borderId="1" applyNumberFormat="1" applyFill="1" applyBorder="1" applyAlignment="1"><alignment horizontal="center"/></xf>' // num1Z
    '<xf fontId="4" fillId="5" borderId="1" applyFont="1" applyFill="1" applyBorder="1" applyAlignment="1"><alignment horizontal="center"/></xf>' // sumText
    '<xf fontId="4" applyFont="1"/>' // info
    '<xf numFmtId="1" fontId="4" fillId="5" borderId="1" applyNumberFormat="1" applyFont="1" applyFill="1" applyBorder="1" applyAlignment="1"><alignment horizontal="center"/></xf>' // sumInt
    '</cellXfs>'
    '</styleSheet>';

String _esc(String s) => const HtmlEscape(HtmlEscapeMode.element)
    .convert(s.replaceAll(RegExp(r'[\x00-\x08\x0B\x0C\x0E-\x1F]'), ''));

String _attr(String s) => const HtmlEscape(HtmlEscapeMode.attribute).convert(s);

Uint8List writeStyledXlsx(List<XSheet> sheets, {String title = '', bool rtl = false}) {
  final a = Archive();
  void add(String name, String content) {
    final b = utf8.encode(content);
    a.addFile(ArchiveFile(name, b.length, b));
  }

  final n = sheets.length;
  add('[Content_Types].xml', '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
      '<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">'
      '<Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>'
      '<Default Extension="xml" ContentType="application/xml"/>'
      '<Override PartName="/xl/workbook.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.sheet.main+xml"/>'
      '<Override PartName="/xl/styles.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.styles+xml"/>'
      '<Override PartName="/docProps/core.xml" ContentType="application/vnd.openxmlformats-package.core-properties+xml"/>'
      '${[for (var i = 1; i <= n; i++) '<Override PartName="/xl/worksheets/sheet$i.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml"/>'].join()}'
      '</Types>');
  add('_rels/.rels', '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
      '<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">'
      '<Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument" Target="xl/workbook.xml"/>'
      '<Relationship Id="rId2" Type="http://schemas.openxmlformats.org/package/2006/relationships/metadata/core-properties" Target="docProps/core.xml"/>'
      '</Relationships>');
  add('docProps/core.xml', '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
      '<cp:coreProperties xmlns:cp="http://schemas.openxmlformats.org/package/2006/metadata/core-properties" '
      'xmlns:dc="http://purl.org/dc/elements/1.1/"><dc:title>${_esc(title)}</dc:title><dc:creator>Netice</dc:creator></cp:coreProperties>');
  final defined = [
    for (var i = 0; i < n; i++)
      if (sheets[i].headRow > 0)
        '<definedName name="_xlnm.Print_Titles" localSheetId="$i">\'${sheets[i].name.replaceAll("'", "''")}\'!\$${sheets[i].headRow}:\$${sheets[i].headRow}</definedName>',
  ];
  add('xl/workbook.xml', '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
      '<workbook xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main" xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships"><sheets>'
      '${[for (var i = 0; i < n; i++) '<sheet name="${_attr(sheets[i].name)}" sheetId="${i + 1}" r:id="rId${i + 1}"/>'].join()}'
      '</sheets>${defined.isEmpty ? '' : '<definedNames>${defined.map(_escDefined).join()}</definedNames>'}'
      '<calcPr calcId="191029" fullCalcOnLoad="1"/></workbook>');
  add('xl/_rels/workbook.xml.rels', '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
      '<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">'
      '${[for (var i = 0; i < n; i++) '<Relationship Id="rId${i + 1}" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/worksheet" Target="worksheets/sheet${i + 1}.xml"/>'].join()}'
      '<Relationship Id="rId${n + 1}" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/styles" Target="styles.xml"/>'
      '</Relationships>');
  add('xl/styles.xml', _styles);
  for (var s = 0; s < n; s++) {
    add('xl/worksheets/sheet${s + 1}.xml', _sheetXml(sheets[s], rtl));
  }
  return Uint8List.fromList(ZipEncoder().encode(a));
}

String _escDefined(String xml) {
  // Sayfa adındaki & < > işaretleri tanım metninde kaçışlanmalı.
  final start = xml.indexOf('>') + 1, end = xml.lastIndexOf('<');
  return xml.substring(0, start) + _esc(xml.substring(start, end)) + xml.substring(end);
}

String _sheetXml(XSheet sh, bool rtl) {
  final b = StringBuffer('<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
      '<worksheet xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main" '
      'xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships">'
      '<sheetPr><pageSetUpPr fitToPage="1"/></sheetPr>'
      '<sheetViews><sheetView workbookViewId="0" showGridLines="0"${rtl ? ' rightToLeft="1"' : ''}>');
  if (sh.headRow > 0) {
    b.write('<pane ySplit="${sh.headRow}" topLeftCell="A${sh.headRow + 1}" activePane="bottomLeft" state="frozen"/>');
  }
  b.write('</sheetView></sheetViews><sheetFormatPr defaultRowHeight="16"/><cols>');
  for (final (i, w) in sh.widths.indexed) {
    b.write('<col min="${i + 1}" max="${i + 1}" width="${w + 0.7}" customWidth="1"/>');
  }
  b.write('</cols><sheetData>');
  for (final (r, row) in sh.rows.indexed) {
    final h = sh.heights[r];
    b.write('<row r="${r + 1}"${h == null ? '' : ' ht="$h" customHeight="1"'}>');
    for (final (c, cell) in row.indexed) {
      if (cell == null) continue;
      final ref = _ref(c, r);
      final s = cell.s.index;
      final v = cell.v;
      if (cell.f != null) {
        final val = v is num ? '<v>$v</v>' : '';
        final str = v is String ? ' t="str"' : '';
        b.write('<c r="$ref" s="$s"$str><f>${_esc(cell.f!)}</f>${v is String ? '<v>${_esc(v)}</v>' : val}</c>');
      } else if (v is num) {
        b.write('<c r="$ref" s="$s"><v>$v</v></c>');
      } else if (v is String && v.isNotEmpty) {
        b.write('<c r="$ref" s="$s" t="inlineStr"><is><t xml:space="preserve">${_esc(v)}</t></is></c>');
      } else {
        b.write('<c r="$ref" s="$s"/>');
      }
    }
    b.write('</row>');
  }
  b.write('</sheetData>');
  if (sh.merges.isNotEmpty) {
    b.write('<mergeCells count="${sh.merges.length}">${[for (final m in sh.merges) '<mergeCell ref="$m"/>'].join()}</mergeCells>');
  }
  b.write('<printOptions horizontalCentered="1"/>'
      '<pageMargins left="0.4" right="0.4" top="0.5" bottom="0.6" header="0.25" footer="0.3"/>'
      '<pageSetup paperSize="9" orientation="${sh.landscape ? 'landscape' : 'portrait'}" fitToWidth="1" fitToHeight="0"/>'
      '<headerFooter><oddFooter>${_esc('&L&8${sh.name.replaceAll('&', '&&')}&R&8${tr('Sayfa {0} / {1}', ['&P', '&N'])}')}</oddFooter></headerFooter>'
      '</worksheet>');
  return b.toString();
}
