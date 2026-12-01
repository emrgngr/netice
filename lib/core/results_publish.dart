import 'dart:isolate';

import 'deneme.dart';
import 'models.dart';
import 'report.dart';
import 'results_link.dart';
import 'scoring.dart';

/// Sonuçlarım'da adın nasıl görüneceği. Karekodun içine yalnız bu yazılır;
/// karttaki tam ad yalnız kâğıtta kalır.
enum ResultNameStyle { firstInitial, firstOnly, full, none }

/// Eğitmenin "Sonuçlarım'da ne görünsün?" seçimleri.
class ResultShareOptions {
  final ResultNameStyle name;
  final bool institution;
  final bool className;
  final bool score;
  final bool counts; // doğru / yanlış / boş
  final bool net;
  final bool level; // başarı düzeyi / not
  final bool rank;
  final bool classAverage;
  final bool sections; // ders ders sonuçlar (çok dersli deneme)
  final bool outcomes; // kazanım / konu başarısı
  final bool answers; // soru soru doğru/yanlış
  final String message; // herkese aynı kısa not

  const ResultShareOptions({
    this.name = ResultNameStyle.firstInitial,
    this.institution = true,
    this.className = true,
    this.score = true,
    this.counts = true,
    this.net = true,
    this.level = true,
    this.rank = false,
    this.classAverage = true,
    this.sections = true,
    this.outcomes = true,
    this.answers = true,
    this.message = '',
  });

  ResultShareOptions copyWith({
    ResultNameStyle? name,
    bool? institution,
    bool? className,
    bool? score,
    bool? counts,
    bool? net,
    bool? level,
    bool? rank,
    bool? classAverage,
    bool? sections,
    bool? outcomes,
    bool? answers,
    String? message,
  }) =>
      ResultShareOptions(
        name: name ?? this.name,
        institution: institution ?? this.institution,
        className: className ?? this.className,
        score: score ?? this.score,
        counts: counts ?? this.counts,
        net: net ?? this.net,
        level: level ?? this.level,
        rank: rank ?? this.rank,
        classAverage: classAverage ?? this.classAverage,
        sections: sections ?? this.sections,
        outcomes: outcomes ?? this.outcomes,
        answers: answers ?? this.answers,
        message: message ?? this.message,
      );
}

/// Karekodun içindeki kısa adlar (site ve uygulama aynılarını okur):
/// n ad, i kurum, c sınıf, s sınav, d tarih (YYYY-AA-GG), p puan, m tam puan,
/// lv düzey, dyb [doğru, yanlış, boş], nt net, r sıra, rn sınıf mevcudu,
/// av sınıf ortalaması, ds [[ders, d, y, b, net]], k [[kazanım, yüzde]],
/// q soru soru ('+' doğru, '-' yanlış, '0' boş, 'x' iptal), msg not, l dil.
String resultDisplayName(Student s, ResultNameStyle style) {
  final first = s.firstName.trim();
  final last = s.lastName.trim();
  switch (style) {
    case ResultNameStyle.full:
      return s.fullName.trim();
    case ResultNameStyle.firstOnly:
      return first;
    case ResultNameStyle.none:
      return '';
    case ResultNameStyle.firstInitial:
      if (last.isEmpty) return first;
      return '$first ${String.fromCharCode(last.runes.first)}.';
  }
}

double _r1(double v) => (v * 10).roundToDouble() / 10;
double _r2(double v) => (v * 100).roundToDouble() / 100;
String _ymd(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

/// Bir öğrencinin sonucundan karekoda girecek küçük veriyi hazırlar.
Map<String, Object?> buildResultPayload({
  required Exam exam,
  required Result result,
  required Student student,
  required ExamReport report,
  DenemeReport? deneme,
  required SchoolInfo school,
  required ResultShareOptions options,
  required String language,
}) {
  final o = options;
  final p = <String, Object?>{'l': language, 's': exam.name, 'd': _ymd(exam.date)};
  final name = resultDisplayName(student, o.name);
  if (name.isNotEmpty) p['n'] = name;
  if (o.institution && school.name.trim().isNotEmpty) p['i'] = school.name.trim();
  if (o.className && exam.className.trim().isNotEmpty) p['c'] = exam.className.trim();
  final max = exam.rule.maxScore;
  final standing = report.standings.where((s) => identical(s.result, result)).firstOrNull;
  if (o.score) {
    p['p'] = _r2(result.score);
    p['m'] = _r2(max);
  }
  if (o.level && standing != null) p['lv'] = standing.level.name;
  if (o.counts) p['dyb'] = [result.correct, result.wrong, result.blank];
  if (o.net) p['nt'] = _r2(result.net);
  if (o.rank && standing != null) {
    p['r'] = standing.rank;
    p['rn'] = report.results.length;
  }
  if (o.classAverage && report.results.isNotEmpty) p['av'] = _r1(report.stats.mean);
  if (o.sections && deneme != null) {
    final row = deneme.rows.where((r) => identical(r.result, result)).firstOrNull;
    if (row != null) {
      p['ds'] = [
        for (final s in row.sections) [s.section.name, s.correct, s.wrong, s.blank, _r2(s.net)],
      ];
      if (row.weighted != null) p['wp'] = _r2(row.weighted!);
    }
  }
  if (o.outcomes) {
    final byCode = <String, List<int>>{};
    for (var i = 0; i < exam.questions.length && i < result.outcomes.length; i++) {
      final q = exam.questions[i];
      final code = q.outcomeCode?.trim();
      if (code == null || code.isEmpty || q.cancelled) continue;
      final e = byCode.putIfAbsent(code, () => [0, 0]);
      e[1]++;
      if (result.outcomes[i] == Outcome.correct) e[0]++;
    }
    if (byCode.isNotEmpty) {
      p['k'] = [
        for (final e in byCode.entries) [e.key, (e.value[0] * 100 / e.value[1]).round()],
      ];
    }
  }
  if (o.answers && result.outcomes.isNotEmpty) {
    p['q'] = result.outcomes
        .map((x) => switch (x) {
              Outcome.correct => '+',
              Outcome.wrong => '-',
              Outcome.blank => '0',
              Outcome.cancelled => 'x',
            })
        .join();
  }
  final msg = o.message.trim();
  if (msg.isNotEmpty) p['msg'] = msg;
  return p;
}

/// Bir öğrencinin karekodu için gereken anahtar (null: bu anahtar türünde
/// öğrencinin bilgisi eksik).
String? resultSecretFor(Student s, ResultKeyType type, {String? pin, String shared = ''}) {
  String digits(String v) => v.replaceAll(RegExp(r'\D'), '');
  switch (type) {
    case ResultKeyType.pin:
      return pin;
    case ResultKeyType.number:
      final n = ResultLink.normalizeSecret(s.number);
      return n.isEmpty ? null : n;
    case ResultKeyType.phone:
      final d = digits(s.parentPhone);
      return d.length < 4 ? null : d.substring(d.length - 4);
    case ResultKeyType.nationalId:
      final d = digits(s.nationalId);
      return d.length < 4 ? null : d.substring(d.length - 4);
    case ResultKeyType.shared:
      final v = ResultLink.normalizeSecret(shared);
      return v.isEmpty ? null : v;
  }
}

/// Karekodu hazırlanan bir öğrenci.
class PublishedResult {
  final Student student;
  final String link;

  /// Yalnız kişisel şifrede: karta basılan 6 hane.
  final String? pin;
  const PublishedResult(this.student, this.link, this.pin);
}

class _Job {
  final Map<String, Object?> payload;
  final ResultKeyType type;
  final String secret;
  final DateTime? expires;
  const _Job(this.payload, this.type, this.secret, this.expires);
}

/// Bağlantıları ayrı iş parçacıklarında üretir (her biri ~0,5 sn sürer:
/// anahtar türetme bilerek yavaştır). [onProgress] (biten, toplam).
/// Ayrı fonksiyon: Isolate.run'a verilen kapanış yalnız [j]'yi taşısın.
/// encodeResultLinks içinde yazılınca kapanış ilerleme geri çağrısını (ve
/// onunla ekranın durumunu) da yakalıyor, "object is unsendable" hatası veriyordu.
Future<String> _encodeInIsolate(_Job j) =>
    Isolate.run(() => ResultLink.encode(j.payload, keyType: j.type, secret: j.secret, expires: j.expires));

Future<List<String>> encodeResultLinks(
  List<(Map<String, Object?>, ResultKeyType, String, DateTime?)> jobs, {
  void Function(int done, int total)? onProgress,
  int parallel = 4,
}) async {
  final out = List<String>.filled(jobs.length, '');
  var next = 0, done = 0;
  Future<void> worker() async {
    while (next < jobs.length) {
      final i = next++;
      final j = _Job(jobs[i].$1, jobs[i].$2, jobs[i].$3, jobs[i].$4);
      out[i] = await _encodeInIsolate(j);
      done++;
      onProgress?.call(done, jobs.length);
    }
  }

  await Future.wait([for (var k = 0; k < parallel; k++) worker()]);
  return out;
}
