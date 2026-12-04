import '../content/all.g.dart';
import 'models.dart';

/// Sınav kataloğu ve ilk sürümle gelen içerik (KPSS GY-GK + YDS İngilizce).
///
/// Sorular Netice Sınav için özgün yazılmıştır; ÖSYM/MEB soruları kopyalanmaz.
/// Diğer sınavların içeriği sonraki paketlerle gelir; sınav listesinde
/// "İçerik yakında" olarak görünür ama geri sayım, hedef ve odak modu çalışır.
class Content {
  Content._();

  static const exams = <Exam>[
    Exam(id: 'kpss_lisans', name: 'KPSS GY-GK (Lisans)', group: 'Kamu', detail: 'Genel Yetenek + Genel Kültür', questionCount: 120, minutes: 130, usualMonth: 7, subjectIds: _kpss),
    Exam(id: 'kpss_onlisans', name: 'KPSS GY-GK (Ön lisans)', group: 'Kamu', detail: 'Genel Yetenek + Genel Kültür', questionCount: 120, minutes: 130, usualMonth: 10, subjectIds: _kpss),
    Exam(id: 'kpss_ortaogretim', name: 'KPSS GY-GK (Ortaöğretim)', group: 'Kamu', detail: 'Genel Yetenek + Genel Kültür', questionCount: 120, minutes: 130, usualMonth: 10, subjectIds: _kpss),
    Exam(id: 'yds', name: 'YDS İngilizce', group: 'Dil', detail: 'Dil bilgisi, kelime, okuma', questionCount: 80, minutes: 180, usualMonth: 4, subjectIds: _yds),
    Exam(id: 'yokdil', name: 'YÖKDİL İngilizce', group: 'Dil', detail: 'Fen, sağlık, sosyal alanları', questionCount: 80, minutes: 180, usualMonth: 3, subjectIds: _yds),
    Exam(id: 'ales', name: 'ALES', group: 'Lisansüstü', detail: 'Sayısal + Sözel', questionCount: 100, minutes: 150, usualMonth: 5),
    Exam(id: 'dgs', name: 'DGS', group: 'Lisansüstü', detail: 'Sayısal + Sözel', questionCount: 100, minutes: 150, usualMonth: 7),
    Exam(id: 'yks_tyt', name: 'YKS TYT', group: 'Üniversite', detail: 'Temel Yeterlilik Testi', questionCount: 120, minutes: 165, usualMonth: 6),
    Exam(id: 'yks_ayt', name: 'YKS AYT', group: 'Üniversite', detail: 'Alan Yeterlilik Testleri', questionCount: 160, minutes: 180, usualMonth: 6),
    Exam(id: 'yks_ydt', name: 'YKS YDT', group: 'Üniversite', detail: 'Yabancı Dil Testi', questionCount: 80, minutes: 120, usualMonth: 6, subjectIds: _yds),
    Exam(id: 'lgs', name: 'LGS', group: 'Lise', detail: '8. sınıf merkezi sınav', questionCount: 90, minutes: 155, usualMonth: 6),
    Exam(id: 'ehliyet', name: 'Ehliyet (e-sınav)', group: 'Sürücü', detail: 'Trafik, motor, ilk yardım, adap', questionCount: 50, minutes: 45, usualMonth: 0),
    Exam(id: 'tus', name: 'TUS', group: 'Sağlık', detail: 'Temel + Klinik Tıp Bilimleri', questionCount: 200, minutes: 300, usualMonth: 3),
    Exam(id: 'dus', name: 'DUS', group: 'Sağlık', detail: 'Diş hekimliği uzmanlık', questionCount: 120, minutes: 150, usualMonth: 4),
    Exam(id: 'kpss_oabt', name: 'KPSS ÖABT', group: 'Kamu', detail: 'Öğretmenlik alan bilgisi', questionCount: 75, minutes: 150, usualMonth: 7),
    Exam(id: 'kpss_a', name: 'KPSS A Grubu', group: 'Kamu', detail: 'Hukuk, iktisat, işletme...', questionCount: 80, minutes: 120, usualMonth: 7),
    Exam(id: 'hmgs', name: 'HMGS', group: 'Kamu', detail: 'Hâkimlik ve savcılık ön sınavı', questionCount: 120, minutes: 150, usualMonth: 4),
    Exam(id: 'ekpss', name: 'EKPSS', group: 'Kamu', detail: 'Engelli kamu personeli seçme', questionCount: 120, minutes: 130, usualMonth: 4),
  ];

  static const groups = ['Kamu', 'Dil', 'Lisansüstü', 'Üniversite', 'Lise', 'Sürücü', 'Sağlık'];

  static const _kpss = ['tarih', 'cografya', 'vatandaslik', 'turkce', 'matematik'];
  static const _yds = ['grammar', 'vocabulary'];

  static Exam exam(String id) => exams.firstWhere((e) => e.id == id, orElse: () => exams.first);

  static List<Subject> subjectsOf(String examId) =>
      exam(examId).subjectIds.map((s) => subjects.firstWhere((x) => x.id == s)).toList();

  static Subject? subjectOfTopic(String topicId) {
    for (final s in subjects) {
      if (s.topics.any((t) => t.id == topicId)) return s;
    }
    return null;
  }

  static Topic? topic(String id) {
    for (final s in subjects) {
      for (final t in s.topics) {
        if (t.id == id) return t;
      }
    }
    return null;
  }

  static List<Topic> topicsOf(String examId) => [for (final s in subjectsOf(examId)) ...s.topics];

  static List<Question> questionsOf(String examId) => [for (final t in topicsOf(examId)) ...t.questions];

  static List<Hap> hapsOf(String examId) => [for (final t in topicsOf(examId)) ...t.haps];

  static Question? question(String id) {
    for (final s in subjects) {
      for (final t in s.topics) {
        for (final q in t.questions) {
          if (q.id == id) return q;
        }
      }
    }
    return null;
  }

  static Topic? topicOfQuestion(String qid) {
    for (final s in subjects) {
      for (final t in s.topics) {
        if (t.questions.any((q) => q.id == qid)) return t;
      }
    }
    return null;
  }

  // ---------------------------------------------------------------------------
  // İçerik
  // ---------------------------------------------------------------------------

  /// Dersler: content/kaynak/*.json → tool/icerik/uret.py → lib/content/*.g.dart.
  static const subjects = allSubjects;

}
