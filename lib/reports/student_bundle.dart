import '../core/rank_order.dart';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:pdf/widgets.dart' as pw;

import '../bank/bank_models.dart';
import '../bank/personal_review.dart';
import '../core/models.dart';
import '../core/progress.dart';
import '../core/report.dart';
import '../core/scoring.dart';
import '../core/term.dart';
import '../l10n/l10n.dart';
import 'kid_reports_pdf.dart' show buildKidCertificatesPdf, kidStars;
import 'pdf_documents.dart';
import 'review_pdf.dart';

/// Okuma sonrası her öğrenci için çıkarılabilen belgeler. Sıra, toplu
/// çıktıda bir öğrencinin belgelerinin arka arkaya geliş sırasıdır.
enum StudentDoc { card, history, sheet, answers, review, reflection, term, certificate }

String studentDocTitle(StudentDoc d) => switch (d) {
      StudentDoc.card => tr('Öğrenci karnesi'),
      StudentDoc.history => tr('Öğrenci geçmişi ve gelişimi'),
      StudentDoc.sheet => tr('İşaretli kâğıt'),
      StudentDoc.answers => tr('Soru soru cevap çizelgesi'),
      StudentDoc.review => tr('Kişiye özel tekrar testi'),
      StudentDoc.reflection => tr('Öğrenci değerlendirme kâğıdı'),
      StudentDoc.term => tr('Dönem kazanım karnesi'),
      StudentDoc.certificate => tr('Tebrik belgesi'),
    };

/// Öğrencilerin sırası.
enum BundleSort { number, name, surname, scoreDesc, scoreAsc, classNumber }

String bundleSortTitle(BundleSort s) => switch (s) {
      BundleSort.number => tr('Okul numarası'),
      BundleSort.name => tr('Ada göre (A–Z)'),
      BundleSort.surname => tr('Soyada göre (A–Z)'),
      BundleSort.scoreDesc => tr('Puan (yüksekten düşüğe)'),
      BundleSort.scoreAsc => tr('Puan (düşükten yükseğe)'),
      BundleSort.classNumber => tr('Sınıf, sonra numara'),
    };

/// Toplu çıktı için gereken bütün veriler (ekrandan hazırlanıp verilir).
class StudentBundleData {
  final Exam exam;
  final List<Result> results;
  final Map<String, Student> students;
  final SchoolInfo school;

  /// Öğrenci → tüm sınavları (geçmiş ve gelişim).
  final Map<String, List<HistoryEntry>> histories;

  /// Öğrenci → gelişim notu satırları.
  final Map<String, List<String>> notes;

  /// Karne: çalışması gereken konular ve çocuk karnesi gelişim grafiği.
  final Map<String, List<(String, double, List<String>)>> studyTopics;
  final Map<String, List<HistoryEntry>> kidHistory;

  /// İşaretli kâğıt görüntüsü (sonuçları çizilmiş); yoksa null.
  final Future<Uint8List?> Function(Result r)? sheetImage;
  final bool Function(Result r) hasSheetImage;

  /// Bu sınavın dönemi (dönem kazanım karnesi için); yoksa null.
  final TermReport? term;

  /// Kişiye özel tekrar testleri (soru bankasından).
  final List<StudentReview> reviews;
  final Uint8List? Function(String? id)? reviewImage;
  final List<BankNote> Function(String topic)? tipsFor;

  StudentBundleData({
    required this.exam,
    required this.results,
    required this.students,
    this.school = const SchoolInfo(),
    this.histories = const {},
    this.notes = const {},
    this.studyTopics = const {},
    this.kidHistory = const {},
    this.sheetImage,
    this.hasSheetImage = _never,
    this.term,
    this.reviews = const [],
    this.reviewImage,
    this.tipsFor,
  });

  static bool _never(Result r) => false;

  late final ExamReport report = ExamReport.build(exam, results);
  late final Map<String, StudentStanding> standingOf = {
    for (final s in report.standings)
      if (s.result.sheet.studentId != null) s.result.sheet.studentId!: s,
  };

  /// Belgesi çıkabilecek öğrenciler (okunan ve eşleşen kâğıdı olanlar).
  List<Student> get candidates => [
        for (final id in standingOf.keys)
          if (students[id] != null) students[id]!,
      ];

  /// Bu öğrenci için bu belge çıkabilir mi?
  bool available(StudentDoc d, String id) {
    final st = standingOf[id];
    if (st == null) return false;
    return switch (d) {
      StudentDoc.card || StudentDoc.history || StudentDoc.answers || StudentDoc.reflection => true,
      StudentDoc.sheet => hasSheetImage(st.result),
      StudentDoc.review => reviews.any((r) => r.student.id == id),
      StudentDoc.term => term?.rows.any((r) => r.student.id == id && r.average != null) ?? false,
      StudentDoc.certificate => exam.kidStyle && kidStars(st.pct) >= 1,
    };
  }

  /// Seçilen sıralamaya göre öğrenci kimlikleri.
  List<String> sorted(Iterable<String> ids, BundleSort sort) {
    int numCmp(Student a, Student b) {
      final c = (int.tryParse(a.number) ?? 1 << 30).compareTo(int.tryParse(b.number) ?? 1 << 30);
      return c != 0 ? c : a.number.compareTo(b.number);
    }

    final list = [for (final id in ids) if (students[id] != null) students[id]!];
    double score(Student s) => standingOf[s.id]?.result.score ?? 0;
    list.sort((a, b) {
      final c = switch (sort) {
        BundleSort.number => numCmp(a, b),
        BundleSort.name => a.fullName.toLowerCase().compareTo(b.fullName.toLowerCase()),
        BundleSort.surname => a.lastName.toLowerCase().compareTo(b.lastName.toLowerCase()),
        BundleSort.scoreDesc => score(b).compareTo(score(a)) != 0 ? score(b).compareTo(score(a)) : RankOrder.compare(a, b),
        BundleSort.scoreAsc => score(a).compareTo(score(b)) != 0 ? score(a).compareTo(score(b)) : RankOrder.compare(a, b),
        BundleSort.classNumber => a.className.compareTo(b.className) != 0 ? a.className.compareTo(b.className) : numCmp(a, b),
      };
      return c != 0 ? c : a.fullName.compareTo(b.fullName);
    });
    return [for (final s in list) s.id];
  }
}

/// Toplu çıktının biçim seçenekleri.
class BundleOptions {
  /// true: öğrenci öğrenci (her öğrencinin belgeleri arka arkaya);
  /// false: belge belge (önce tüm karneler, sonra tüm gelişim belgeleri…).
  final bool byStudent;

  /// Her öğrencinin (ya da belge grubunun) başında ad yazılı ayraç sayfası.
  final bool dividers;

  /// Çift taraflı baskı: her bölüm yeni yaprağın ön yüzünden başlar.
  final bool duplex;

  /// Kişiye özel tekrar testinin sonuna öğretmen için cevap anahtarı.
  final bool reviewKey;

  const BundleOptions({this.byStudent = true, this.dividers = false, this.duplex = false, this.reviewKey = false});
}

/// Seçilen öğrencilerin seçilen belgelerini sırayla tek PDF'te toplar.
/// Bir öğrenci için çıkmayan belge (ör. görüntüsü olmayan kâğıt) atlanır.
Future<Uint8List> buildStudentBundlePdf(
  StudentBundleData d, {
  required List<String> order,
  required List<StudentDoc> docs,
  BundleOptions options = const BundleOptions(),
  void Function(int done, int total)? onProgress,
}) async {
  final doc = pw.Document(
    theme: await studentPagesTheme(d.school),
    title: tr('{0} · öğrenci belgeleri', [d.exam.name]),
    author: tr('Netice'),
  );
  final added = await addStudentBundle(doc, d, order: order, docs: docs, options: options, onProgress: onProgress);
  if (added == 0) addBlankPage(doc);
  return doc.save();
}

/// Her öğrenci için ayrı PDF; hepsi tek ZIP dosyasında.
Future<Uint8List> buildStudentBundleZip(
  StudentBundleData d, {
  required List<String> order,
  required List<StudentDoc> docs,
  BundleOptions options = const BundleOptions(),
  void Function(int done, int total)? onProgress,
}) async {
  final archive = Archive();
  final total = order.length * docs.length;
  var done = 0;
  for (final id in order) {
    final s = d.students[id];
    if (s == null) continue;
    final doc = pw.Document(theme: await studentPagesTheme(d.school), title: s.fullName, author: tr('Netice'));
    final n = await addStudentBundle(doc, d,
        order: [id],
        docs: docs,
        options: BundleOptions(byStudent: true, dividers: options.dividers, reviewKey: options.reviewKey),
        onProgress: (a, _) => onProgress?.call(done + a, total));
    done += docs.length;
    if (n == 0) continue;
    final bytes = await doc.save();
    final no = s.number.trim().isEmpty ? '' : '${s.number.trim()}_';
    archive.addFile(ArchiveFile('${safeFileName('$no${s.fullName}')}.pdf', bytes.length, bytes));
  }
  return Uint8List.fromList(ZipEncoder().encode(archive));
}

String safeFileName(String s) => s.replaceAll(RegExp(r'[\\/:*?"<>|\r\n]+'), '').replaceAll(RegExp(r'\s+'), '_');

/// Belgeleri [doc]'a ekler; eklenen sayfa sayısını döner.
Future<int> addStudentBundle(
  pw.Document doc,
  StudentBundleData d, {
  required List<String> order,
  required List<StudentDoc> docs,
  BundleOptions options = const BundleOptions(),
  void Function(int done, int total)? onProgress,
}) async {
  int pages() => doc.document.pdfPageList.pages.length;
  final start = pages();
  final total = order.length * docs.length;
  var done = 0;
  final exam = d.exam;

  void frontSide() {
    if (options.duplex && (pages() - start).isOdd) addBlankPage(doc);
  }

  Future<void> one(StudentDoc kind, String id) async {
    final st = d.standingOf[id];
    final s = d.students[id];
    if (st == null || s == null || !d.available(kind, id)) return;
    switch (kind) {
      case StudentDoc.card:
        await buildStudentCardsPdf(
            exam: exam,
            results: d.results,
            students: d.students,
            onlyStudentId: id,
            school: d.school,
            notes: d.notes,
            history: d.kidHistory,
            studyTopics: d.studyTopics,
            into: doc);
      case StudentDoc.history:
        await addStudentHistoryPages(doc,
            exam: exam, student: s, history: d.histories[id] ?? const [], note: d.notes[id] ?? const [], school: d.school);
      case StudentDoc.sheet:
        final img = await d.sheetImage?.call(st.result);
        if (img != null) {
          await addMarkedSheetPage(doc, exam: exam, result: st.result, image: img, student: s, school: d.school);
        }
      case StudentDoc.answers:
        await addAnswerSheetPages(doc, exam: exam, standing: st, classSize: d.results.length, student: s, school: d.school);
      case StudentDoc.review:
        await buildPersonalReviewPdf([for (final r in d.reviews) if (r.student.id == id) r],
            exam: exam,
            school: d.school,
            image: d.reviewImage ?? (_) => null,
            tipsFor: d.tipsFor,
            answerKey: options.reviewKey,
            into: doc);
      case StudentDoc.reflection:
        await buildReflectionPdf(exam: exam, results: d.results, students: d.students, school: d.school, onlyStudentId: id, into: doc);
      case StudentDoc.term:
        await buildTermCardsPdf(d.term!, school: d.school, onlyStudentId: id, into: doc);
      case StudentDoc.certificate:
        await buildKidCertificatesPdf(exam: exam, results: d.results, students: d.students, school: d.school, onlyStudentId: id, into: doc);
    }
  }

  Future<void> tick() async {
    done++;
    onProgress?.call(done, total);
    // Ekran ilerleme çubuğunu çizebilsin.
    await Future<void>.delayed(Duration.zero);
  }

  if (options.byStudent) {
    for (final (i, id) in order.indexed) {
      final s = d.students[id];
      if (s == null) continue;
      final mine = [for (final k in docs) if (d.available(k, id)) k];
      if (mine.isEmpty) {
        for (final _ in docs) {
          await tick();
        }
        continue;
      }
      frontSide();
      if (options.dividers) {
        await addDividerPage(doc,
            badge: '${i + 1}',
            title: s.fullName,
            subtitle: '${tr('No')} ${s.number} · ${s.className} · ${exam.name}',
            contents: [for (final k in mine) studentDocTitle(k)],
            school: d.school);
      }
      for (final k in docs) {
        await one(k, id);
        await tick();
      }
    }
  } else {
    for (final (i, k) in docs.indexed) {
      final who = [for (final id in order) if (d.available(k, id)) id];
      if (who.isEmpty) {
        for (final _ in order) {
          await tick();
        }
        continue;
      }
      if (options.dividers) {
        frontSide();
        await addDividerPage(doc,
            badge: '${i + 1}',
            title: studentDocTitle(k),
            subtitle: tr('{0} · {1} öğrenci', [exam.name, who.length]),
            school: d.school);
      }
      for (final id in order) {
        if (who.contains(id)) {
          frontSide();
          await one(k, id);
        }
        await tick();
      }
    }
  }
  return pages() - start;
}
