/// Puan hesaplama: netlerden TAHMİNİ puan. Gerçek puanlar sınavı yapan kurumun
/// (ÖSYM, MEB) o yılki ortalama ve standart sapmalarıyla hesaplanır; bu yüzden
/// burada gösterilen puan geçmiş yılların dağılımına göre yaklaşık bir değerdir.
library;

import 'dart:math' as math;

/// Bir test bölümü (ör. Türkçe 40 soru).
class ScoreSection {
  final String id;
  final String name;
  final int questions;
  const ScoreSection(this.id, this.name, this.questions);
}

/// Puan türü (ör. ALES Sayısal). [weights] bölüm → ağırlık; [base] 0 netteki
/// puan, [top] tüm sorular doğruyken ulaşılan puan.
class ScoreType {
  final String id;
  final String name;
  final Map<String, double> weights;
  final double base;
  final double top;
  const ScoreType(this.id, this.name, this.weights, {required this.base, required this.top});
}

class ScoreCalc {
  final String id;
  final String name;

  /// Bu hesaplayıcının kullanıldığı sınavlar (Content.exams kimlikleri).
  final List<String> examIds;
  final List<ScoreSection> sections;

  /// Kaç yanlış bir doğruyu götürür (0 = götürmez).
  final int penalty;
  final List<ScoreType> types;

  /// Geçme ya da düzey notu (ör. YDS harf düzeyi, ehliyet 70).
  final String Function(double score)? level;

  /// Diploma notu (OBP) katkısı sorulsun mu (YKS).
  final bool diploma;

  const ScoreCalc({
    required this.id,
    required this.name,
    required this.examIds,
    required this.sections,
    required this.penalty,
    required this.types,
    this.level,
    this.diploma = false,
  });

  int get totalQuestions => sections.fold(0, (a, s) => a + s.questions);

  double net(int correct, int wrong) => penalty == 0 ? correct.toDouble() : correct - wrong / penalty;

  /// Netlerden tahmini puan. [nets] bölüm → net.
  double score(ScoreType t, Map<String, double> nets, {double? diplomaNote}) {
    var got = 0.0, max = 0.0;
    for (final s in sections) {
      final w = t.weights[s.id] ?? 0;
      if (w == 0) continue;
      got += w * math.max(0, math.min(s.questions.toDouble(), nets[s.id] ?? 0));
      max += w * s.questions;
    }
    var v = max == 0 ? t.base : t.base + (t.top - t.base) * got / max;
    // YKS: OBP = diploma notu × 5, yerleştirme puanına katkısı OBP × 0,12.
    if (diploma && diplomaNote != null) v += diplomaNote.clamp(50, 100) * 5 * .12;
    return v;
  }
}

String _ydsLevel(double s) => s >= 90
    ? 'A'
    : s >= 80
        ? 'B'
        : s >= 70
            ? 'C'
            : s >= 60
                ? 'D'
                : s >= 50
                    ? 'E'
                    : '—';

class Scores {
  Scores._();

  static const _kpssSections = [
    ScoreSection('turkce', 'Türkçe', 30),
    ScoreSection('matematik', 'Matematik', 30),
    ScoreSection('tarih', 'Tarih', 27),
    ScoreSection('cografya', 'Coğrafya', 18),
    ScoreSection('vatandaslik', 'Vatandaşlık', 9),
    ScoreSection('guncel', 'Güncel bilgiler', 6),
  ];
  static const _gy = {'turkce': 1.0, 'matematik': 1.0};
  static const _gk = {'tarih': 1.0, 'cografya': 1.0, 'vatandaslik': 1.0, 'guncel': 1.0};
  static const _gygk = {'turkce': 1.0, 'matematik': 1.0, 'tarih': 1.0, 'cografya': 1.0, 'vatandaslik': 1.0, 'guncel': 1.0};

  static const _tyt = [
    ScoreSection('tyt_turkce', 'TYT Türkçe', 40),
    ScoreSection('tyt_sosyal', 'TYT Sosyal Bilimler', 20),
    ScoreSection('tyt_mat', 'TYT Temel Matematik', 40),
    ScoreSection('tyt_fen', 'TYT Fen Bilimleri', 20),
  ];
  static const _tytW = {'tyt_turkce': 1.0, 'tyt_sosyal': 1.0, 'tyt_mat': 1.0, 'tyt_fen': 1.0};

  static final all = <ScoreCalc>[
    ScoreCalc(
      id: 'kpss',
      name: 'KPSS Genel Yetenek - Genel Kültür',
      examIds: const ['kpss_lisans', 'kpss_onlisans', 'kpss_ortaogretim', 'ekpss'],
      sections: _kpssSections,
      penalty: 4,
      types: const [
        ScoreType('p3', 'KPSS P3 (Lisans)', _gygk, base: 40, top: 100),
        ScoreType('p93', 'KPSS P93 (Ön lisans)', _gygk, base: 40, top: 100),
        ScoreType('p94', 'KPSS P94 (Ortaöğretim)', _gygk, base: 40, top: 100),
        ScoreType('p1', 'KPSS P1 (Genel Yetenek ağırlıklı)', {'turkce': 1.4, 'matematik': 1.4, 'tarih': .6, 'cografya': .6, 'vatandaslik': .6, 'guncel': .6}, base: 40, top: 100),
        ScoreType('p2', 'KPSS P2 (Genel Kültür ağırlıklı)', {'turkce': .6, 'matematik': .6, 'tarih': 1.4, 'cografya': 1.4, 'vatandaslik': 1.4, 'guncel': 1.4}, base: 40, top: 100),
        ScoreType('gy', 'Yalnız Genel Yetenek', _gy, base: 40, top: 100),
        ScoreType('gk', 'Yalnız Genel Kültür', _gk, base: 40, top: 100),
      ],
    ),
    ScoreCalc(
      id: 'yds',
      name: 'YDS / YÖKDİL / e-YDS',
      examIds: const ['yds', 'yokdil'],
      sections: const [ScoreSection('dil', 'Yabancı dil', 80)],
      penalty: 0,
      types: const [ScoreType('yds', 'Puan (her soru 1,25)', {'dil': 1.0}, base: 0, top: 100)],
      level: _ydsLevel,
    ),
    ScoreCalc(
      id: 'ales',
      name: 'ALES',
      examIds: const ['ales'],
      sections: const [ScoreSection('say', 'Sayısal', 50), ScoreSection('soz', 'Sözel', 50)],
      penalty: 4,
      types: const [
        ScoreType('say', 'ALES Sayısal', {'say': .75, 'soz': .25}, base: 45, top: 100),
        ScoreType('ea', 'ALES Eşit ağırlık', {'say': .5, 'soz': .5}, base: 45, top: 100),
        ScoreType('soz', 'ALES Sözel', {'say': .25, 'soz': .75}, base: 45, top: 100),
      ],
      level: _alesLevel,
    ),
    ScoreCalc(
      id: 'dgs',
      name: 'DGS',
      examIds: const ['dgs'],
      sections: const [ScoreSection('say', 'Sayısal', 50), ScoreSection('soz', 'Sözel', 50)],
      penalty: 4,
      types: const [
        ScoreType('say', 'DGS Sayısal', {'say': .6, 'soz': .4}, base: 140, top: 400),
        ScoreType('ea', 'DGS Eşit ağırlık', {'say': .5, 'soz': .5}, base: 140, top: 400),
        ScoreType('soz', 'DGS Sözel', {'say': .4, 'soz': .6}, base: 140, top: 400),
      ],
    ),
    ScoreCalc(
      id: 'yks_tyt',
      name: 'YKS Temel Yeterlilik Testi',
      examIds: const ['yks_tyt'],
      sections: _tyt,
      penalty: 4,
      types: const [ScoreType('tyt', 'TYT puanı', _tytW, base: 100, top: 500)],
      diploma: true,
    ),
    ScoreCalc(
      id: 'yks_ayt',
      name: 'YKS Alan Yeterlilik + Temel Yeterlilik',
      examIds: const ['yks_ayt'],
      sections: [
        ..._tyt,
        const ScoreSection('ayt_mat', 'AYT Matematik', 40),
        const ScoreSection('ayt_fen', 'AYT Fen Bilimleri', 40),
        const ScoreSection('ayt_edsos1', 'AYT Edebiyat-Sosyal 1', 40),
        const ScoreSection('ayt_sos2', 'AYT Sosyal Bilimler 2', 40),
      ],
      penalty: 4,
      types: const [
        ScoreType('say', 'Sayısal', {'tyt_turkce': .4, 'tyt_sosyal': .4, 'tyt_mat': .4, 'tyt_fen': .4, 'ayt_mat': 1.0, 'ayt_fen': 1.0}, base: 100, top: 500),
        ScoreType('ea', 'Eşit ağırlık', {'tyt_turkce': .4, 'tyt_sosyal': .4, 'tyt_mat': .4, 'tyt_fen': .4, 'ayt_mat': 1.0, 'ayt_edsos1': 1.0}, base: 100, top: 500),
        ScoreType('soz', 'Sözel', {'tyt_turkce': .4, 'tyt_sosyal': .4, 'tyt_mat': .4, 'tyt_fen': .4, 'ayt_edsos1': 1.0, 'ayt_sos2': 1.0}, base: 100, top: 500),
      ],
      diploma: true,
    ),
    ScoreCalc(
      id: 'yks_ydt',
      name: 'YKS Yabancı Dil Testi',
      examIds: const ['yks_ydt'],
      sections: [..._tyt, const ScoreSection('ydt', 'Yabancı Dil Testi', 80)],
      penalty: 4,
      types: const [
        ScoreType('dil', 'Dil puanı', {'tyt_turkce': .4, 'tyt_sosyal': .4, 'tyt_mat': .4, 'tyt_fen': .4, 'ydt': 1.0}, base: 100, top: 500),
      ],
      diploma: true,
    ),
    ScoreCalc(
      id: 'lgs',
      name: 'LGS',
      examIds: const ['lgs'],
      sections: const [
        ScoreSection('turkce', 'Türkçe', 20),
        ScoreSection('mat', 'Matematik', 20),
        ScoreSection('fen', 'Fen Bilimleri', 20),
        ScoreSection('inkilap', 'İnkılap Tarihi', 10),
        ScoreSection('din', 'Din Kültürü', 10),
        ScoreSection('dil', 'Yabancı Dil', 10),
      ],
      penalty: 3,
      types: const [
        ScoreType('lgs', 'LGS puanı', {'turkce': 4, 'mat': 4, 'fen': 4, 'inkilap': 1, 'din': 1, 'dil': 1}, base: 194.75, top: 500),
      ],
    ),
    ScoreCalc(
      id: 'oabt',
      name: 'KPSS Öğretmenlik Alan Bilgisi',
      examIds: const ['kpss_oabt'],
      sections: const [ScoreSection('alan', 'Alan bilgisi', 56), ScoreSection('egitim', 'Alan eğitimi', 19)],
      penalty: 4,
      types: const [ScoreType('oabt', 'ÖABT puanı', {'alan': 1.0, 'egitim': 1.0}, base: 40, top: 100)],
    ),
    ScoreCalc(
      id: 'kpss_a',
      name: 'KPSS A Grubu (her test)',
      examIds: const ['kpss_a'],
      sections: const [ScoreSection('test', 'Test', 80)],
      penalty: 4,
      types: const [ScoreType('a', 'Test puanı', {'test': 1.0}, base: 40, top: 100)],
    ),
    ScoreCalc(
      id: 'hmgs',
      name: 'Hâkimlik ve savcılık ön sınavı',
      examIds: const ['hmgs'],
      sections: const [ScoreSection('genel', 'Genel kültür ve yetenek', 20), ScoreSection('hukuk', 'Hukuk', 100)],
      penalty: 4,
      types: const [ScoreType('hmgs', 'Puan', {'genel': 1.0, 'hukuk': 1.0}, base: 0, top: 100)],
      level: _pass70,
    ),
    ScoreCalc(
      id: 'tus',
      name: 'TUS',
      examIds: const ['tus', 'dus'],
      sections: const [ScoreSection('temel', 'Temel bilimler', 100), ScoreSection('klinik', 'Klinik bilimler', 100)],
      penalty: 4,
      types: const [
        ScoreType('k', 'Klinik ağırlıklı (K)', {'temel': .3, 'klinik': .7}, base: 40, top: 100),
        ScoreType('t', 'Temel ağırlıklı (T)', {'temel': .7, 'klinik': .3}, base: 40, top: 100),
      ],
    ),
    ScoreCalc(
      id: 'ehliyet',
      name: 'Ehliyet e-sınavı',
      examIds: const ['ehliyet'],
      sections: const [ScoreSection('ehliyet', 'Tüm sorular', 50)],
      penalty: 0,
      types: const [ScoreType('e', 'Puan (her soru 2)', {'ehliyet': 1.0}, base: 0, top: 100)],
      level: _pass70,
    ),
  ];

  static String _pass70(double s) => s >= 70 ? 'Geçti' : 'Kaldı';
  static String _alesLevel(double s) => s >= 70 ? '70+' : s >= 55 ? '55+' : '—';

  /// Sınava uygun hesaplayıcı; yoksa ilki.
  static ScoreCalc forExam(String examId) => all.firstWhere((c) => c.examIds.contains(examId), orElse: () => all.first);
}

/// Cevap kontrolü: cevap anahtarı ve kendi cevapların (harf dizisi, boş için
/// boşluk ya da '-'). Bölümlere sırayla bölünür.
class AnswerCheck {
  final List<int> correct, wrong, empty;
  AnswerCheck(this.correct, this.wrong, this.empty);

  static String clean(String s) => s.toUpperCase().replaceAll(RegExp(r'[^A-E\-\*_ .]'), '').replaceAll(RegExp(r'[\*_ .]'), '-');

  static AnswerCheck run(ScoreCalc calc, String key, String mine) {
    final k = clean(key), m = clean(mine);
    final c = <int>[], w = <int>[], e = <int>[];
    var pos = 0;
    for (final s in calc.sections) {
      var cc = 0, ww = 0, ee = 0;
      for (var i = 0; i < s.questions; i++, pos++) {
        final a = pos < m.length ? m[pos] : '-';
        final r = pos < k.length ? k[pos] : null;
        if (a == '-' || r == null) {
          ee++;
        } else if (r == '-') {
          // İptal edilen soru: herkes doğru sayılır.
          cc++;
        } else if (a == r) {
          cc++;
        } else {
          ww++;
        }
      }
      c.add(cc);
      w.add(ww);
      e.add(ee);
    }
    return AnswerCheck(c, w, e);
  }
}
