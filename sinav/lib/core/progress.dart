import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

import 'badges.dart';
import 'bilgi_yarisi.dart';
import 'content.dart';
import 'flavor.dart';
import 'font_downloads.dart';
import 'fonts.dart';
import 'official_calendar.dart';
import 'hap_calisma.dart';
import 'home_widget.dart';
import 'models.dart';
import 'security.dart';

String dayKey(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

DateTime _parseDay(String k) => DateTime.parse(k);

/// Bir günün çalışma özeti.
/// Katıldığım ya da kurduğum grup (sınıf, kurs, dershane).
class CommunityGroup {
  final String code, name, exam;

  /// Grubu ben kurduysam öğretmen anahtarı (yalnız bu cihazda durur).
  final String ownerKey;
  const CommunityGroup({required this.code, required this.name, required this.exam, this.ownerKey = ''});
  bool get owner => ownerKey.isNotEmpty;
  Map<String, Object> toJson() => {'c': code, 'n': name, 'e': exam, if (owner) 'o': ownerKey};
  factory CommunityGroup.fromJson(Map m) => CommunityGroup(code: '${m['c']}', name: '${m['n']}', exam: '${m['e']}', ownerKey: '${m['o'] ?? ''}');
}

class DayLog {
  int answered = 0;
  int correct = 0;
  int focusMinutes = 0;
  int topicsRead = 0;
  int hapsSeen = 0;

  DayLog();

  bool get active => answered > 0 || focusMinutes > 0 || topicsRead > 0 || hapsSeen > 0;

  Map<String, Object> toJson() => {'a': answered, 'c': correct, 'f': focusMinutes, 't': topicsRead, 'h': hapsSeen};

  factory DayLog.fromJson(Map m) => DayLog()
    ..answered = (m['a'] as num?)?.toInt() ?? 0
    ..correct = (m['c'] as num?)?.toInt() ?? 0
    ..focusMinutes = (m['f'] as num?)?.toInt() ?? 0
    ..topicsRead = (m['t'] as num?)?.toInt() ?? 0
    ..hapsSeen = (m['h'] as num?)?.toInt() ?? 0;
}

/// Tamamlanan deneme ya da test.
class TestResult {
  final DateTime date;
  final String examId;
  final String title;
  final int total, correct, wrong;
  final int seconds;
  final bool full; // deneme mi (true), kısa test mi
  final Map<String, List<int>> bySubject; // ders → [doğru, yanlış, boş]

  TestResult({
    required this.date,
    required this.examId,
    required this.title,
    required this.total,
    required this.correct,
    required this.wrong,
    required this.seconds,
    required this.full,
    required this.bySubject,
  });

  int get empty => total - correct - wrong;
  double get net => netOf(examId, correct, wrong);
  double get percent => total == 0 ? 0 : (net / total * 100).clamp(0, 100).toDouble();

  Map<String, Object> toJson() => {
        'd': date.toIso8601String(),
        'e': examId,
        'ti': title,
        't': total,
        'c': correct,
        'w': wrong,
        's': seconds,
        'f': full,
        'b': bySubject,
      };

  factory TestResult.fromJson(Map m) => TestResult(
        date: DateTime.tryParse('${m['d']}') ?? DateTime.now(),
        examId: '${m['e']}',
        title: '${m['ti'] ?? ''}',
        total: (m['t'] as num).toInt(),
        correct: (m['c'] as num).toInt(),
        wrong: (m['w'] as num).toInt(),
        seconds: (m['s'] as num?)?.toInt() ?? 0,
        full: m['f'] == true,
        bySubject: {
          for (final e in ((m['b'] as Map?) ?? {}).entries)
            '${e.key}': [for (final v in e.value as List) (v as num).toInt()],
        },
      );
}

/// Yanlış sayısı netten kaç doğruyu götürür (0 = götürmez).
int wrongPenalty(String examId) {
  if (examId.startsWith('lgs')) return 3;
  if (examId.startsWith('yds') || examId.startsWith('yokdil') || examId.startsWith('yks_ydt')) {
    return examId == 'yks_ydt' ? 4 : 0;
  }
  if (examId == 'ehliyet') return 0;
  return 4;
}

double netOf(String examId, int correct, int wrong) {
  final p = wrongPenalty(examId);
  return p == 0 ? correct.toDouble() : correct - wrong / p;
}

/// Kullanıcının tüm ilerlemesi. Hesap gerekmez; veriler cihazda tek bir JSON
/// dosyasında saklanır.
class Progress extends ChangeNotifier {
  Progress({this.persist = true});

  /// Testlerde dosyaya yazılmaz.
  final bool persist;

  static final Progress instance = Progress();

  bool loaded = false;
  bool onboarded = false;
  String nickname = '';
  /// Görünüm: auto (saate göre) | system (cihazın koyu tema ayarı) | light | dark
  String themeMode = 'auto';

  /// Otomatik görünümde gündüzün ve gecenin başladığı saat (0–23).
  int dayStartHour = 7;
  int nightStartHour = 19;
  static const minTextScale = .8, maxTextScale = 2.0;
  double textScale = 1.0;

  /// Arayüz dili (boş: cihazın dili).
  String language = '';

  /// Arayüz yazı tipi (okuma kolaylığı: AtkinsonHyperlegible, Lexend, Andika).
  String font = 'PlusJakartaSans';

  /// Satır aralığı çarpanı (konu özeti ve hap bilgide).
  double lineHeight = 1.55;

  /// Sesli okuma hızı (0,5–2) ve sesi (konu özeti, kelime okunuşu).
  double ttsRate = 1.0;

  /// Kolluk rehberinde seçilen görev (boşsa etkin sınava göre).
  String kollukRol = '';

  /// Netice Kolluk tutanaklarında kendiliğinden yazılan görevli bilgileri
  /// (ad, rutbe, sicil, birim). Yalnız cihazda kalır.
  Map<String, String> kollukKimlik = {};

  List<String> exams = [];
  String activeExam = AppFlavor.defaultExam;
  final Map<String, String> examDates = {}; // sınav → yyyy-mm-dd
  final Map<String, int> targets = {}; // sınav → hedef başarı yüzdesi
  final Map<String, List<String>> applyDates = {}; // sınav → [başvuru başlangıç, bitiş] yyyy-mm-dd
  final Map<String, int> targetScores = {}; // sınav → hedef puan (puan hesaplama)
  int dailyGoal = 40; // günlük soru hedefi

  // Seri
  int streak = 0;
  int bestStreak = 0;
  String? lastActiveDay;
  final List<String> freezesUsed = []; // seriyi koruyan günler

  final Map<String, DayLog> days = {};
  final Set<String> readTopics = {};
  /// Adım adım anlatımda kalınan yer (konu → adım); konu bitince silinir.
  final Map<String, int> lessonPos = {};

  /// Konular ders yolunda mı, listede mi görünsün?
  bool pathView = true;

  /// Bilgi yarışması: günün yarışının sonucu ("gün|alan" → YarisSonuc.yaz()),
  /// alan başına en yüksek puan ve ses.
  final Map<String, String> yarisGunleri = {};
  final Map<String, int> yarisRekor = {};
  bool yarisSes = true;

  /// Günün puanı genel sıralamaya gönderilsin mi (kullanıcı bir kez izin verir).
  bool yarisSirala = false;

  /// Kullanıcılarla yapılan son yarışlar: kod, başlık, gün. Sonuç sonradan da açılır.
  final List<({String kod, String ad, String gun})> yarisOdalari = [];

  /// Kullanıcılarla bitirilen yarışların kodları ve birinci bitenler.
  int yarisKatilim = 0;
  final Set<String> yarisBirincilik = {};

  /// Günün yarışı hatırlatması: gün içindeki dakika, -1 kapalı. [yarisSoruldu]: bir kez önerildi.
  int yarisHatirlat = -1;
  bool yarisSoruldu = false;
  final Set<String> seenHaps = {};
  final Set<String> knownHaps = {};

  /// Hap kart çalışması: aralıklı tekrar kutuları ve ayarları (hap_calisma.dart).
  final HapCalisma hapCalisma = HapCalisma();
  final Map<String, List<int>> topicStats = {}; // konu → [doğru, yanlış]
  final Map<String, int> wrongBook = {}; // soru → yanlış sayısı

  /// Soru bankası: çözülen her sorunun son cevabı (soru → doğru mu).
  final Map<String, bool> lastAnswers = {};

  /// Çözüm yolu: "Neden yanlış yaptım?" (soru → MistakeKind.id).
  final Map<String, String> mistakes = {};

  /// Çözüm yolunda kullanılan ipucu sayısı ve ipucuyla kendi bulduğu sorular.
  int hintsUsed = 0;
  final Set<String> selfSolved = {};

  /// Çözüm yolu açılınca yapay zekâ öğretmen anlatımı kendiliğinden gelsin mi?
  /// null: varsayılan (Pro'da açık, ücretsiz sürümde kapalı: hak korunur).
  bool? solveAuto;
  final List<TestResult> results = [];
  final Map<String, String> badges = {}; // rozet → kazanıldığı gün
  final Map<String, Set<String>> checklist = {}; // sınav → işaretli maddeler
  final Set<String> reported = {};

  /// "Bildirdiklerim": hata bildirilen sorular (en yeni sonda). Yalnız cihazda
  /// tutulur; bildirilen soru gizlenmez.
  final List<QuestionReport> reports = [];
  final Set<String> dailyPacks = {}; // günlük paket tamamlanan günler
  final Map<String, int> studyHours = {}; // saat (0–23) → çalışma olayı sayısı (akıllı hatırlatma saati)
  final Set<String> wordsKnown = {}; // kelime oyunlarında bilinen kelimeler
  int wordBest = 0; // hızlı kelime oyunu en yüksek puan

  /// Açılış animasyonu: sinav | tarama | kapali; açılış sesi.
  String splashStyle = 'sinav';
  bool splashSound = true;

  /// Açılış sesi çeşidi: enerjik (varsayılan), sinematik, piyano, kristal, enerjik, klasik.
  String splashTune = 'enerjik';

  /// Süreli testlerde süre uyarıları (TimeAlerts): açık/kapalı, ses, titreşim,
  /// melodi teması, ses düzeyi, ara uyarılar (kalan sn), yarı süre, son
  /// saniyelerde tık ve süre doldu melodisi.
  bool timeAlertOn = true;
  bool timeAlertSound = true;
  bool timeAlertVibrate = true;
  String timeAlertTheme = 'kristal';
  double timeAlertVolume = .85;
  Set<int> timeAlertMarks = {600, 300, 60};
  bool timeAlertHalf = false;
  bool timeAlertTicks = false;
  int timeAlertTickFrom = 10;
  bool timeAlertEnd = true;

  /// Rastgele cihaz kimliği: yalnız yapay zekâ kotası için (kişisel bilgi değil).
  String deviceId = '';

  /// Katıldığım gruplar (sınıf/kurs): kod, ad, sınav ve kurduysam öğretmen anahtarı.
  final List<CommunityGroup> groups = [];

  /// Kadro/tercih listem: her satır {kurum, il, kod, not}; sıra tercih sırasıdır.
  final List<Map<String, String>> prefs = [];

  /// Türkiye geneli denemeyi çözdüğüm haftalar ("2026-W49:kpss_lisans").
  final Set<String> mockWeeks = {};

  /// Son haftalık yapay zekâ planı (JSON); her açılışta yeniden istenmez.
  String aiPlan = '';
  int duelsPlayed = 0;
  int duelsWon = 0;

  /// "Bu sürümde yenilikler" penceresi için son görülen uygulama sürümü (ilk kurulumda null).
  String? lastSeenVersion;

  /// "Yeni sürüm hazır" kartını kapattığı sürüm (sonraki sürümde kart yine çıkar).
  String? dismissedUpdate;

  /// "Anladım" denen mevzuat güncellemeleri.
  final Set<String> mevzuatSeen = {};

  /// Hazır denemelerde en iyi yüzde: 'sınav|takım|no' → yüzde.
  final Map<String, double> denemeler = {};

  /// Mevzuat değişince telefon bildirimi (telefonun izni ayrıca gerekir).
  bool mevzuatBildirim = true;

  /// Yalnız kendi konularım değil, bütün mevzuat değişiklikleri haber verilsin mi?
  /// Kolluk'ta kütüphanenin tamamı, Sınav'da kullanıcının konuları varsayılandır.
  bool mevzuatHepsi = AppFlavor.kolluk;

  /// Konu testinde soru başına süre ve jokerler: -1 kapalı, 0 yalnız joker, öbürleri saniye.
  int testSure = -1;

  /// Meydan: kurallar kabul edildi mi; engellenen yazarlar (yazar anahtarı → takma ad).
  bool meydanKural = false;
  Map<String, String> engelliler = {};

  /// Yeni kazanılan rozetler (ekranda kutlama için bir kez gösterilir).
  final List<BadgeDef> newBadges = [];

  /// Güvenlik ve askerî bölüm: fiziki yeterlilik, mülakat provası, nöbet düzeni, kişisel tarihler.
  final SecurityData security = SecurityData();

  Exam get exam => Content.exam(activeExam);
  DayLog get today => days.putIfAbsent(dayKey(DateTime.now()), DayLog.new);

  int get totalAnswered => days.values.fold(0, (a, d) => a + d.answered);
  int get totalCorrect => days.values.fold(0, (a, d) => a + d.correct);
  int get totalFocus => days.values.fold(0, (a, d) => a + d.focusMinutes);

  /// Bu ay kullanılabilecek seri dondurma hakkı (ayda 2).
  int get freezesLeft {
    final now = DateTime.now();
    final used = freezesUsed.where((d) {
      final x = _parseDay(d);
      return x.year == now.year && x.month == now.month;
    }).length;
    return math.max(0, 2 - used);
  }

  // ---------------------------------------------------------------------------
  // Sınav tarihi
  // ---------------------------------------------------------------------------

  /// Kullanıcının girdiği tarih; yoksa sınavın genellikle yapıldığı aya göre
  /// tahmini tarih (ayın 15'i). Ehliyet gibi her ay yapılan sınavlarda 30 gün.
  DateTime examDate(String id) {
    final s = examDates[id];
    if (s != null) return DateTime.parse(s);
    final now = DateTime.now();
    final o = OfficialCalendar.instance.of(id);
    if (o != null && !o.date.isBefore(DateTime(now.year, now.month, now.day))) return o.date;
    final e = Content.exam(id);
    if (e.usualMonth == 0) return DateTime(now.year, now.month, now.day + 30);
    var d = DateTime(now.year, e.usualMonth, 15);
    if (!d.isAfter(now)) d = DateTime(now.year + 1, e.usualMonth, 15);
    return d;
  }

  bool examDateEstimated(String id) => !examDates.containsKey(id) && !examDateOfficial(id);

  /// Tarih kullanıcı girmeden resmî takvimden (ÖSYM) mi geliyor?
  bool examDateOfficial(String id) {
    if (examDates.containsKey(id)) return false;
    final o = OfficialCalendar.instance.of(id);
    final now = DateTime.now();
    return o != null && !o.date.isBefore(DateTime(now.year, now.month, now.day));
  }

  /// Kullanıcının girdiği tarihi siler; resmî ya da tahmini tarihe döner.
  void clearExamDate(String id) {
    examDates.remove(id);
    _changed();
  }

  /// Başvuru dönemi: kullanıcınınki, yoksa resmî takvimdeki (yyyy-mm-dd).
  List<String>? applyDatesOf(String id) {
    final a = applyDates[id];
    if (a != null) return a;
    final o = OfficialCalendar.instance.of(id);
    if (o == null || o.applyEnd == null) return null;
    return [o.applyStart == null ? '' : dayKey(o.applyStart!), dayKey(o.late ?? o.applyEnd!)];
  }

  int daysLeft(String id) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return math.max(0, examDate(id).difference(today).inDays);
  }

  // ---------------------------------------------------------------------------
  // Kayıt olayları
  // ---------------------------------------------------------------------------

  void finishOnboarding({required List<String> selected, required String active, String? date, int? target, int? goal, String? name}) {
    exams = [...selected];
    activeExam = active;
    if (date != null) examDates[active] = date;
    if (target != null) targets[active] = target;
    if (goal != null) dailyGoal = goal;
    if (name != null) nickname = name.trim();
    onboarded = true;
    _changed();
  }

  void setActiveExam(String id) {
    if (!exams.contains(id)) exams.add(id);
    activeExam = id;
    _changed();
  }

  /// Sınavı ekler ya da çıkarır. Son kalan sınav çıkarılamaz (false döner);
  /// arayüz kullanıcıya önce başka sınav seçmesini söyler.
  bool toggleExam(String id) {
    if (exams.contains(id)) {
      if (exams.length == 1) return false;
      exams.remove(id);
      if (activeExam == id) activeExam = exams.first;
    } else {
      exams.add(id);
    }
    _changed();
    return true;
  }

  /// Sınavı Sınavlarım'a ekler; [at] verilirse o sıraya (geri almada eski yerine).
  void addExam(String id, {int? at}) {
    if (exams.contains(id)) return;
    if (at == null || at < 0 || at > exams.length) {
      exams.add(id);
    } else {
      exams.insert(at, id);
    }
    _changed();
  }

  /// Sınavı kaldırır. Son kalan sınav kaldırılamaz (false döner).
  bool removeExam(String id) {
    if (!exams.contains(id)) return true;
    if (exams.length == 1) return false;
    exams.remove(id);
    if (activeExam == id) activeExam = exams.first;
    _changed();
    return true;
  }

  /// Sürükleyerek sıralama: [from] sırasındaki sınavı [to] sırasına taşır
  /// ([to], sınav listeden çıkarıldıktan sonraki sıradır: onReorderItem kuralı).
  void moveExam(int from, int to) {
    if (from < 0 || from >= exams.length) return;
    to = to.clamp(0, exams.length - 1);
    if (to == from) return;
    final id = exams.removeAt(from);
    exams.insert(to, id);
    _changed();
  }

  void setExamDate(String id, DateTime d) {
    examDates[id] = dayKey(d);
    _changed();
  }

  void setTarget(String id, int v) {
    targets[id] = v.clamp(10, 100);
    _changed();
  }

  void setDailyGoal(int v) {
    dailyGoal = v.clamp(5, 300);
    _changed();
  }

  void setTheme(String m) {
    themeMode = m;
    _changed();
  }

  /// Otomatik görünümde gündüzün/gecenin başladığı saati değiştirir.
  void setDayNightHours({int? dayStart, int? nightStart}) {
    if (dayStart != null) dayStartHour = dayStart.clamp(0, 23);
    if (nightStart != null) nightStartHour = nightStart.clamp(0, 23);
    _changed();
  }

  void setLanguage(String code) {
    language = code;
    _changed();
  }

  void setTextScale(double v) {
    textScale = v.clamp(minTextScale, maxTextScale);
    _changed();
  }

  void setFont(String v) {
    font = v;
    _changed();
  }

  /// Seçili yazı tipinin Flutter ailesi (kütüphaneden indirilenler "GF Ad").
  String get fontFamily => AppFonts.family(font);

  void setLineHeight(double v) {
    lineHeight = v.clamp(1.2, 2.0);
    _changed();
  }

  void setKollukRol(String v) {
    kollukRol = v;
    _changed();
  }

  void setKollukKimlik(Map<String, String> v) {
    kollukKimlik = {for (final e in v.entries) if (e.value.trim().isNotEmpty) e.key: e.value.trim()};
    _changed();
  }

  void setTtsRate(double v) {
    ttsRate = v.clamp(.5, 2.0);
    _changed();
  }

  void setApplyDates(String id, DateTime? start, DateTime? end) {
    if (start == null && end == null) {
      applyDates.remove(id);
    } else {
      applyDates[id] = [start == null ? '' : dayKey(start), end == null ? '' : dayKey(end)];
    }
    _changed();
  }

  void setTargetScore(String id, int? v) {
    if (v == null) {
      targetScores.remove(id);
    } else {
      targetScores[id] = v;
    }
    _changed();
  }

  void wordResult(String word, bool known) {
    if (known) {
      wordsKnown.add(word);
    } else {
      wordsKnown.remove(word);
    }
    _activity();
  }

  void wordScore(int v) {
    if (v > wordBest) wordBest = v;
    _changed();
  }

  /// Yapay zekâ kotası için rastgele cihaz kimliği (ilk istekte üretilir).
  String ensureDeviceId() {
    if (deviceId.isEmpty) {
      final r = math.Random.secure();
      deviceId = 'ns-${List.generate(24, (_) => '0123456789abcdef'[r.nextInt(16)]).join()}';
      _changed();
    }
    return deviceId;
  }

  /// Bu haftanın (pazartesiden bugüne) lig puanı: doğru 10, yanlış 2, odak dakikası 2,
  /// okunan konu 15, görülen hap bilgi 1.
  int get weekXp {
    final now = DateTime.now();
    final monday = DateTime(now.year, now.month, now.day - (now.weekday - 1));
    var xp = 0;
    for (var d = monday; !d.isAfter(now); d = DateTime(d.year, d.month, d.day + 1)) {
      final l = days[dayKey(d)];
      if (l == null) continue;
      xp += l.correct * 10 + (l.answered - l.correct) * 2 + l.focusMinutes * 2 + l.topicsRead * 15 + l.hapsSeen;
    }
    return xp;
  }

  /// Bu haftanın günlük çözülen soru sayıları (pazartesiden pazara).
  List<int> get weekDays {
    final now = DateTime.now();
    final monday = DateTime(now.year, now.month, now.day - (now.weekday - 1));
    return [for (var i = 0; i < 7; i++) days[dayKey(DateTime(monday.year, monday.month, monday.day + i))]?.answered ?? 0];
  }

  void addGroup(CommunityGroup g) {
    groups.removeWhere((x) => x.code == g.code);
    groups.add(g);
    _changed();
  }

  void removeGroup(String code) {
    groups.removeWhere((x) => x.code == code);
    _changed();
  }

  /// Tercih listesine ekler/çıkarır/sıralar; [list] yeni sıra.
  void setPrefs(List<Map<String, String>> list) {
    prefs
      ..clear()
      ..addAll(list);
    _changed();
  }

  void markMock(String key) {
    mockWeeks.add(key);
    _changed();
  }

  void setTimeAlerts({
    bool? on,
    bool? sound,
    bool? vibrate,
    String? theme,
    double? volume,
    Set<int>? marks,
    bool? half,
    bool? ticks,
    int? tickFrom,
    bool? end,
  }) {
    if (on != null) timeAlertOn = on;
    if (sound != null) timeAlertSound = sound;
    if (vibrate != null) timeAlertVibrate = vibrate;
    if (theme != null) timeAlertTheme = theme;
    if (volume != null) timeAlertVolume = volume;
    if (marks != null) timeAlertMarks = {...marks};
    if (half != null) timeAlertHalf = half;
    if (ticks != null) timeAlertTicks = ticks;
    if (tickFrom != null) timeAlertTickFrom = tickFrom;
    if (end != null) timeAlertEnd = end;
    _changed();
  }

  void setSplash({String? style, bool? sound, String? tune}) {
    if (style != null) splashStyle = style;
    if (sound != null) splashSound = sound;
    if (tune != null) splashTune = tune;
    _changed();
  }

  void setAiPlan(String v) {
    aiPlan = v;
    _changed();
  }

  /// En çok çalışılan saat (en az 5 çalışma olayından sonra); yoksa null.
  int? get bestHour {
    if (studyHours.values.fold(0, (a, b) => a + b) < 5) return null;
    final e = studyHours.entries.reduce((a, b) => a.value >= b.value ? a : b);
    return int.tryParse(e.key);
  }

  /// Başvuru dönemi: bitişe 14 günden az kaldıysa ya da dönem açıksa kalan gün.
  int? applyDaysLeft(String id) {
    final a = applyDatesOf(id);
    if (a == null || a.length < 2 || a[1].isEmpty) return null;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final end = DateTime.tryParse(a[1]);
    if (end == null || end.isBefore(today)) return null;
    final start = a[0].isEmpty ? null : DateTime.tryParse(a[0]);
    final left = end.difference(today).inDays;
    if (start != null && start.isAfter(today) && start.difference(today).inDays > 14) return null;
    return left;
  }

  void setNickname(String v) {
    nickname = v.trim();
    _changed();
  }

  void markTopicRead(String topicId) {
    if (readTopics.add(topicId)) today.topicsRead++;
    _activity();
  }

  void setPathView(bool v) {
    if (pathView == v) return;
    pathView = v;
    _changed();
  }

  YarisSonuc? gununYarisi(String alan, [DateTime? gun]) {
    final s = yarisGunleri['${dayKey(gun ?? DateTime.now())}|$alan'];
    return s == null ? null : YarisSonuc.oku(s);
  }

  /// Üst üste kaç gün günün yarışına katıldı (bugün henüz katılmadıysa dünden sayar).
  int yarisSerisi(String alan, [DateTime? simdi]) {
    final n = simdi ?? DateTime.now();
    var d = DateTime(n.year, n.month, n.day);
    if (gununYarisi(alan, d) == null) d = DateTime(d.year, d.month, d.day - 1);
    var seri = 0;
    while (gununYarisi(alan, d) != null) {
      seri++;
      d = DateTime(d.year, d.month, d.day - 1);
    }
    return seri;
  }

  /// Yarış bitti. [gun] verilirse o günün yarışıdır; ilk sonuç geçerlidir.
  /// Rekor kırıldıysa true döner.
  bool yarisBitti(String alan, YarisSonuc s, {String? gun}) {
    if (gun != null) {
      yarisGunleri.putIfAbsent('$gun|$alan', s.yaz);
      if (yarisGunleri.length > 400) {
        final eski = yarisGunleri.keys.toList()..sort();
        eski.take(yarisGunleri.length - 400).forEach(yarisGunleri.remove);
      }
    }
    final rekor = s.puan > (yarisRekor[alan] ?? 0);
    if (rekor) yarisRekor[alan] = s.puan;
    _changed();
    return rekor;
  }

  YarisSonuc? yarisSonucu(String gun, String alan) => switch (yarisGunleri['$gun|$alan']) { final s? => YarisSonuc.oku(s), _ => null };

  int get gunlukYarisSayisi => yarisGunleri.keys.where((k) => !k.contains('h|')).length;
  int get haftaSonuYarisSayisi => yarisGunleri.keys.where((k) => k.contains('h|')).length;
  bool get kusursuzYaris => yarisGunleri.values.any((v) => (YarisSonuc.oku(v)?.oran ?? 0) >= 1);

  void yarisSiralaAc() {
    yarisSirala = true;
    _changed();
  }

  void yarisOdasi(String kod, String ad) {
    yarisOdalari.removeWhere((o) => o.kod == kod);
    yarisOdalari.insert(0, (kod: kod, ad: ad, gun: dayKey(DateTime.now())));
    if (yarisOdalari.length > 20) yarisOdalari.removeRange(20, yarisOdalari.length);
    _changed();
  }

  void yarisOdaBitti() {
    yarisKatilim++;
    _changed();
  }

  /// En az iki kişinin bitirdiği yarışta birinci oldu.
  void yarisBirinci(String kod) {
    if (yarisBirincilik.add(kod)) _changed();
  }

  void setYarisHatirlat(int dakika) {
    yarisHatirlat = dakika;
    yarisSoruldu = true;
    _changed();
  }

  void yarisSorulduYap() {
    yarisSoruldu = true;
    _changed();
  }

  void setYarisSes(bool v) {
    yarisSes = v;
    _changed();
  }

  /// Adım adım anlatımda [step]. adıma gelindi (0: baştan / bitti).
  void setLessonPos(String topicId, int step) {
    if ((lessonPos[topicId] ?? 0) == step) return;
    if (step <= 0) {
      lessonPos.remove(topicId);
    } else {
      lessonPos[topicId] = step;
    }
    _changed();
  }

  void seeHap(String id, {bool known = false}) {
    if (seenHaps.add(id)) today.hapsSeen++;
    if (known) {
      knownHaps.add(id);
    } else {
      knownHaps.remove(id);
    }
    _activity();
  }

  /// Hap kart çalışmasında bir kart çalışıldı (aralıklı tekrar + günlük sayaç).
  void kartCalis(CalismaKarti k, Sonuc s, {bool tekrarlandi = false}) {
    hapCalisma.isle(k.id, s, tekrarlandi: tekrarlandi);
    if (k.tur == KartTur.hap || k.tur == KartTur.terim) {
      if (seenHaps.add(k.id)) today.hapsSeen++;
      if (s == Sonuc.tekrar) {
        knownHaps.remove(k.id);
      } else {
        knownHaps.add(k.id);
      }
    } else {
      today.hapsSeen++;
    }
    _activity();
  }

  /// Hap kart çalışması ayarı değişti.
  void hapAyarDegisti() => _changed();

  /// Bir soru cevaplandı (boş bırakılanlar için çağrılmaz).
  void answer(Question q, bool correct) {
    final t = Content.topicOfQuestion(q.id);
    if (t != null) {
      final s = topicStats.putIfAbsent(t.id, () => [0, 0]);
      s[correct ? 0 : 1]++;
    }
    today.answered++;
    lastAnswers[q.id] = correct;
    if (correct) {
      today.correct++;
      // Yanlış defterindeki soru doğru çözülürse bir adım iyileşir; iki kez
      // doğru çözülünce defterden çıkar.
      if (wrongBook.containsKey(q.id)) {
        final v = wrongBook[q.id]! - 1;
        if (v <= -1) {
          wrongBook.remove(q.id);
        } else {
          wrongBook[q.id] = v;
        }
      }
    } else {
      wrongBook[q.id] = math.max(1, (wrongBook[q.id] ?? 0) + 1);
    }
    _activity();
  }

  void setMistake(String qid, String? kind) {
    if (kind == null) {
      mistakes.remove(qid);
    } else {
      mistakes[qid] = kind;
    }
    _changed();
  }

  void useHint() {
    hintsUsed++;
    _changed();
  }

  void markSelfSolved(String qid) {
    if (selfSolved.add(qid)) _changed();
  }

  void setSolveAuto(bool? v) {
    solveAuto = v;
    _changed();
  }

  void removeFromWrongBook(String qid) {
    wrongBook.remove(qid);
    _changed();
  }

  void addResult(TestResult r) {
    results.add(r);
    _activity();
  }

  void addFocus(int minutes) {
    if (minutes <= 0) return;
    today.focusMinutes += minutes;
    _activity();
  }

  void finishDailyPack() {
    dailyPacks.add(dayKey(DateTime.now()));
    _activity();
  }

  void toggleCheck(String examId, String item) {
    final s = checklist.putIfAbsent(examId, () => {});
    if (!s.remove(item)) s.add(item);
    _changed();
  }

  void report(String qid, {String reason = '', String note = '', DateTime? at}) {
    reported.add(qid);
    if (reason.isNotEmpty || note.isNotEmpty) {
      reports.add(QuestionReport(qid: qid, reason: reason, note: note, date: at ?? DateTime.now()));
    }
    _changed();
  }

  void removeReport(QuestionReport r) {
    reports.remove(r);
    _changed();
  }

  void markVersionSeen(String v) {
    lastSeenVersion = v;
    _changed();
  }

  void dismissUpdate(String v) {
    dismissedUpdate = v;
    _changed();
  }

  /// Güvenlik bölümü verisini değiştirir ve kaydeder.
  void updateSecurity(void Function(SecurityData s) change) {
    change(security);
    _changed();
  }

  void denemeBitti(String anahtar, double yuzde) {
    final eski = denemeler[anahtar];
    if (eski != null && eski >= yuzde) return;
    denemeler[anahtar] = yuzde;
    _changed();
  }

  void setTestSure(int v) {
    testSure = v;
    _changed();
  }

  void meydanKuralOnay() {
    if (meydanKural) return;
    meydanKural = true;
    _changed();
  }

  void engelle(String kim, String ad) {
    engelliler[kim] = ad;
    _changed();
  }

  void engelKaldir(String kim) {
    engelliler.remove(kim);
    _changed();
  }

  void setMevzuatBildirim(bool v) {
    if (mevzuatBildirim == v) return;
    mevzuatBildirim = v;
    _changed();
  }

  void setMevzuatHepsi(bool v) {
    if (mevzuatHepsi == v) return;
    mevzuatHepsi = v;
    _changed();
  }

  void markMevzuatSeenAll(Iterable<String> ids) {
    final n = mevzuatSeen.length;
    mevzuatSeen.addAll(ids);
    if (mevzuatSeen.length != n) _changed();
  }

  void markMevzuatSeen(String id) {
    if (mevzuatSeen.add(id)) _changed();
  }

  void duelFinished({required bool won}) {
    duelsPlayed++;
    if (won) duelsWon++;
    _changed();
  }

  /// Seriyi bugünkü çalışmayla günceller. Kaçırılan günler için bu ay hakkı
  /// varsa dondurma kullanılır (ayda 2).
  void _activity() {
    final now = DateTime.now();
    studyHours.update('${now.hour}', (v) => v + 1, ifAbsent: () => 1);
    final todayKey = dayKey(now);
    if (lastActiveDay != todayKey) {
      if (lastActiveDay == null) {
        streak = 1;
      } else {
        final last = _parseDay(lastActiveDay!);
        final gap = DateTime(now.year, now.month, now.day).difference(last).inDays;
        if (gap == 1) {
          streak++;
        } else if (gap > 1) {
          final missed = gap - 1;
          if (missed <= freezesLeft) {
            for (var i = 1; i <= missed; i++) {
              freezesUsed.add(dayKey(last.add(Duration(days: i))));
            }
            streak++;
          } else {
            streak = 1;
          }
        }
      }
      lastActiveDay = todayKey;
      bestStreak = math.max(bestStreak, streak);
    }
    _changed();
  }

  /// Bugün çalışılmadıysa ve dün çalışıldıysa seri tehlikede.
  bool get streakAtRisk {
    if (lastActiveDay == null) return false;
    return lastActiveDay != dayKey(DateTime.now()) && streak > 0;
  }

  /// Seri bugün hâlâ geçerli mi (dün ya da bugün çalışılmış / dondurma hakkı var).
  int get liveStreak {
    if (lastActiveDay == null) return 0;
    final now = DateTime.now();
    final gap = DateTime(now.year, now.month, now.day).difference(_parseDay(lastActiveDay!)).inDays;
    if (gap <= 1) return streak;
    return gap - 1 <= freezesLeft ? streak : 0;
  }

  // ---------------------------------------------------------------------------
  // Analiz
  // ---------------------------------------------------------------------------

  /// Konu başarısı (0–1); hiç soru çözülmediyse null.
  double? topicRate(String topicId) {
    final s = topicStats[topicId];
    if (s == null || s[0] + s[1] == 0) return null;
    return s[0] / (s[0] + s[1]);
  }

  /// En zayıf 3 konu (en az 2 soru çözülmüş olanlar arasından).
  List<Topic> weakTopics(String examId) {
    final list = Content.topicsOf(examId).where((t) {
      final s = topicStats[t.id];
      return s != null && s[0] + s[1] >= 2;
    }).toList()
      ..sort((a, b) => topicRate(a.id)!.compareTo(topicRate(b.id)!));
    return list.where((t) => topicRate(t.id)! < .8).take(3).toList();
  }

  /// Sınav içeriğinin ne kadarının tamamlandığı (okunan konu + çözülen soru).
  double examProgress(String examId) {
    final topics = Content.topicsOf(examId);
    if (topics.isEmpty) return 0;
    var done = 0.0;
    for (final t in topics) {
      if (readTopics.contains(t.id)) done += .5;
      final s = topicStats[t.id];
      if (s != null && t.questions.isNotEmpty) done += .5 * math.min(1, (s[0] + s[1]) / t.questions.length);
    }
    return done / topics.length;
  }

  /// Son denemelerin ortalama başarısı (hedefle karşılaştırma için).
  double? recentPercent(String examId) {
    final r = results.where((x) => x.examId == examId).toList();
    if (r.isEmpty) return null;
    final last = r.reversed.take(5);
    return last.fold<double>(0, (a, x) => a + x.percent) / last.length;
  }

  /// Son 7 gün (bugün dahil) etkinlik.
  List<DayLog> lastWeek() {
    final now = DateTime.now();
    return [
      for (var i = 6; i >= 0; i--) days[dayKey(now.subtract(Duration(days: i)))] ?? DayLog(),
    ];
  }

  // ---------------------------------------------------------------------------
  // Rozetler ve kayıt
  // ---------------------------------------------------------------------------

  void _checkBadges() {
    for (final b in Badges.all) {
      if (badges.containsKey(b.id)) continue;
      if (b.earned(this)) {
        badges[b.id] = dayKey(DateTime.now());
        newBadges.add(b);
      }
    }
  }

  BadgeDef? takeNewBadge() => newBadges.isEmpty ? null : newBadges.removeAt(0);

  /// Dış veri (ör. ÖSYM takvimi) değişince ekranları yeniler; kayıt gerekmez.
  void externalChanged() => notifyListeners();

  void _changed() {
    _checkBadges();
    notifyListeners();
    _scheduleSave();
  }

  Timer? _saveTimer;
  void _scheduleSave() {
    if (!persist || !loaded) return;
    _saveTimer?.cancel();
    _saveTimer = Timer(const Duration(milliseconds: 400), save);
  }

  Future<File> _file() async {
    final dir = await getApplicationSupportDirectory();
    return File('${dir.path}${Platform.pathSeparator}netice_sinav.json');
  }

  Future<void> load() async {
    if (persist) {
      try {
        final f = await _file();
        if (await f.exists()) fromJson(jsonDecode(await f.readAsString()) as Map);
      } catch (e) {
        debugPrint('Netice Sınav verisi okunamadı: $e');
      }
      // Kütüphaneden indirilmiş yazı tipi seçiliyse açılışta yüklenir; dosyası
      // silinmişse varsayılana dönülür.
      if (font.startsWith('g:')) {
        try {
          if (!await FontDownloads.register(AppFonts.of(font))) font = AppFonts.defaultKey;
        } catch (_) {
          font = AppFonts.defaultKey;
        }
      }
    }
    loaded = true;
    notifyListeners();
  }

  Future<void> save() async {
    if (!persist) return;
    try {
      final f = await _file();
      final tmp = File('${f.path}.tmp');
      await tmp.writeAsString(jsonEncode(toJson()), flush: true);
      await tmp.rename(f.path);
      await HomeWidget.push(this);
    } catch (e) {
      debugPrint('Netice Sınav verisi kaydedilemedi: $e');
    }
  }

  Map<String, Object?> toJson() => {
        'v': 1,
        'onboarded': onboarded,
        'nickname': nickname,
        'theme': themeMode,
        'themeV': 2,
        'dayStart': dayStartHour,
        'nightStart': nightStartHour,
        'textScale': textScale,
        'lang': language,
        'font': font,
        'lineHeight': lineHeight,
        'ttsRate': ttsRate,
        'kollukRol': kollukRol,
        'kollukKimlik': kollukKimlik,
        'applyDates': applyDates,
        'targetScores': targetScores,
        'hours': studyHours,
        'wordsKnown': wordsKnown.toList(),
        'wordBest': wordBest,
        'deviceId': deviceId,
        'splash': splashStyle,
        'groups': [for (final g in groups) g.toJson()],
        'mockWeeks': mockWeeks.toList(),
        'prefs': prefs,
        'splashSound': splashSound,
        'splashTune3': splashTune,
        'timeAlert': {
          'on': timeAlertOn,
          'sound': timeAlertSound,
          'vib': timeAlertVibrate,
          'theme': timeAlertTheme,
          'vol': timeAlertVolume,
          'marks': timeAlertMarks.toList()..sort(),
          'half': timeAlertHalf,
          'ticks': timeAlertTicks,
          'tickFrom': timeAlertTickFrom,
          'end': timeAlertEnd,
        },
        'aiPlan': aiPlan,
        'exams': exams,
        'active': activeExam,
        'examDates': examDates,
        'targets': targets,
        'dailyGoal': dailyGoal,
        'streak': streak,
        'bestStreak': bestStreak,
        'lastActive': lastActiveDay,
        'freezes': freezesUsed,
        'days': {for (final e in days.entries) e.key: e.value.toJson()},
        'read': readTopics.toList(),
        'lessonPos': lessonPos,
        'pathView': pathView,
        'yarisGun': yarisGunleri,
        'yarisRekor': yarisRekor,
        'yarisSes': yarisSes,
        'yarisSirala': yarisSirala,
        'yarisOdalari': [for (final o in yarisOdalari) [o.kod, o.ad, o.gun]],
        'yarisKatilim': yarisKatilim,
        'yarisBirincilik': yarisBirincilik.toList(),
        'yarisHatirlat': yarisHatirlat,
        'yarisSoruldu': yarisSoruldu,
        'seen': seenHaps.toList(),
        'known': knownHaps.toList(),
        'hapCalisma': hapCalisma.toJson(),
        'topicStats': topicStats,
        'wrong': wrongBook,
        'last': {for (final e in lastAnswers.entries) e.key: e.value ? 1 : 0},
        'mistakes': mistakes,
        'hints': hintsUsed,
        'selfSolved': selfSolved.toList(),
        if (solveAuto != null) 'solveAuto': solveAuto,
        'results': [for (final r in results) r.toJson()],
        'badges': badges,
        'checklist': {for (final e in checklist.entries) e.key: e.value.toList()},
        'reported': reported.toList(),
        'reports': [for (final r in reports) r.toJson()],
        'packs': dailyPacks.toList(),
        'duels': duelsPlayed,
        'duelsWon': duelsWon,
        'seenVersion': lastSeenVersion,
        'dismissedUpdate': dismissedUpdate,
        'mevzuatSeen': mevzuatSeen.toList(),
        'mevzuatBildirim': mevzuatBildirim,
        'mevzuatHepsi': mevzuatHepsi,
        'testSure': testSure,
        'meydanKural': meydanKural,
        'engelliler': engelliler,
        'denemeler': denemeler,
        if (!security.isEmpty) 'security': security.toJson(),
      };

  void fromJson(Map m) {
    List<String> strs(Object? v) => [for (final x in (v as List?) ?? const []) '$x'];
    onboarded = m['onboarded'] == true;
    nickname = '${m['nickname'] ?? ''}';
    themeMode = '${m['theme'] ?? 'auto'}';
    if (!const {'auto', 'system', 'light', 'dark'}.contains(themeMode)) themeMode = 'auto';
    // Eski sürümlerde varsayılan cihaza uymaktı; artık varsayılan saate göre Otomatik.
    if (m['themeV'] == null && themeMode == 'system') themeMode = 'auto';
    final ds = m['dayStart'], ns = m['nightStart'];
    if (ds is int && ds >= 0 && ds < 24) dayStartHour = ds;
    if (ns is int && ns >= 0 && ns < 24) nightStartHour = ns;
    textScale = (m['textScale'] as num?)?.toDouble() ?? 1.0;
    language = '${m['lang'] ?? ''}';
    font = '${m['font'] ?? 'PlusJakartaSans'}';
    lineHeight = (m['lineHeight'] as num?)?.toDouble() ?? 1.55;
    ttsRate = (m['ttsRate'] as num?)?.toDouble() ?? 1.0;
    kollukRol = '${m['kollukRol'] ?? ''}';
    kollukKimlik = {for (final e in ((m['kollukKimlik'] as Map?) ?? const {}).entries) '${e.key}': '${e.value}'};
    applyDates
      ..clear()
      ..addAll({for (final e in ((m['applyDates'] as Map?) ?? {}).entries) '${e.key}': strs(e.value)});
    targetScores
      ..clear()
      ..addAll({for (final e in ((m['targetScores'] as Map?) ?? {}).entries) '${e.key}': (e.value as num).toInt()});
    studyHours
      ..clear()
      ..addAll({for (final e in ((m['hours'] as Map?) ?? {}).entries) '${e.key}': (e.value as num).toInt()});
    wordsKnown
      ..clear()
      ..addAll(strs(m['wordsKnown']));
    wordBest = (m['wordBest'] as num?)?.toInt() ?? 0;
    deviceId = '${m['deviceId'] ?? ''}';
    splashStyle = '${m['splash'] ?? 'sinav'}';
    groups
      ..clear()
      ..addAll([for (final g in (m['groups'] as List?) ?? const []) CommunityGroup.fromJson(g as Map)]);
    mockWeeks
      ..clear()
      ..addAll(strs(m['mockWeeks']));
    prefs
      ..clear()
      ..addAll([
        for (final x in (m['prefs'] as List?) ?? const []) {for (final e in (x as Map).entries) '${e.key}': '${e.value}'}
      ]);
    splashSound = m['splashSound'] != false;
    // Eski sürümlerin kaydettiği varsayılan okunmaz (anahtar değişti): herkes Enerjik ile başlar.
    splashTune = splashTunes.contains(m['splashTune3']) ? m['splashTune3'] as String : ('enerjik');
    final ta = m['timeAlert'] is Map ? m['timeAlert'] as Map : const {};
    timeAlertOn = ta['on'] != false;
    timeAlertSound = ta['sound'] != false;
    timeAlertVibrate = ta['vib'] != false;
    timeAlertTheme = '${ta['theme'] ?? 'kristal'}';
    timeAlertVolume = ((ta['vol'] as num?)?.toDouble() ?? .85).clamp(.1, 1).toDouble();
    timeAlertMarks = ta['marks'] is List ? {for (final v in ta['marks'] as List) (v as num).toInt()} : {600, 300, 60};
    timeAlertHalf = ta['half'] == true;
    timeAlertTicks = ta['ticks'] == true;
    timeAlertTickFrom = ((ta['tickFrom'] as num?)?.toInt() ?? 10).clamp(3, 30).toInt();
    timeAlertEnd = ta['end'] != false;
    aiPlan = '${m['aiPlan'] ?? ''}';
    exams = strs(m['exams']);
    activeExam = '${m['active'] ?? AppFlavor.defaultExam}';
    if (exams.isEmpty) exams = [activeExam];
    examDates
      ..clear()
      ..addAll({for (final e in ((m['examDates'] as Map?) ?? {}).entries) '${e.key}': '${e.value}'});
    targets
      ..clear()
      ..addAll({for (final e in ((m['targets'] as Map?) ?? {}).entries) '${e.key}': (e.value as num).toInt()});
    dailyGoal = (m['dailyGoal'] as num?)?.toInt() ?? 40;
    streak = (m['streak'] as num?)?.toInt() ?? 0;
    bestStreak = (m['bestStreak'] as num?)?.toInt() ?? 0;
    lastActiveDay = m['lastActive'] as String?;
    freezesUsed
      ..clear()
      ..addAll(strs(m['freezes']));
    days
      ..clear()
      ..addAll({for (final e in ((m['days'] as Map?) ?? {}).entries) '${e.key}': DayLog.fromJson(e.value as Map)});
    readTopics
      ..clear()
      ..addAll(strs(m['read']));
    pathView = m['pathView'] != false;
    yarisGunleri
      ..clear()
      ..addAll({for (final e in ((m['yarisGun'] as Map?) ?? {}).entries) '${e.key}': '${e.value}'});
    yarisRekor
      ..clear()
      ..addAll({for (final e in ((m['yarisRekor'] as Map?) ?? {}).entries) '${e.key}': (e.value as num).toInt()});
    yarisSes = m['yarisSes'] != false;
    yarisSirala = m['yarisSirala'] == true;
    yarisOdalari
      ..clear()
      ..addAll([for (final o in (m['yarisOdalari'] as List?) ?? const []) if (o is List && o.length == 3) (kod: '${o[0]}', ad: '${o[1]}', gun: '${o[2]}')]);
    yarisKatilim = (m['yarisKatilim'] as num?)?.toInt() ?? 0;
    yarisBirincilik
      ..clear()
      ..addAll([for (final k in (m['yarisBirincilik'] as List?) ?? const []) '$k']);
    yarisHatirlat = (m['yarisHatirlat'] as num?)?.toInt() ?? -1;
    yarisSoruldu = m['yarisSoruldu'] == true;
    lessonPos
      ..clear()
      ..addAll({for (final e in ((m['lessonPos'] as Map?) ?? {}).entries) '${e.key}': (e.value as num).toInt()});
    seenHaps
      ..clear()
      ..addAll(strs(m['seen']));
    knownHaps
      ..clear()
      ..addAll(strs(m['known']));
    hapCalisma.fromJson(m['hapCalisma'] as Map?);
    topicStats
      ..clear()
      ..addAll({
        for (final e in ((m['topicStats'] as Map?) ?? {}).entries)
          '${e.key}': [for (final v in e.value as List) (v as num).toInt()],
      });
    wrongBook
      ..clear()
      ..addAll({for (final e in ((m['wrong'] as Map?) ?? {}).entries) '${e.key}': (e.value as num).toInt()});
    lastAnswers
      ..clear()
      ..addAll({for (final e in ((m['last'] as Map?) ?? {}).entries) '${e.key}': e.value == 1 || e.value == true});
    mistakes
      ..clear()
      ..addAll({for (final e in ((m['mistakes'] as Map?) ?? {}).entries) '${e.key}': '${e.value}'});
    hintsUsed = (m['hints'] as num?)?.toInt() ?? 0;
    selfSolved
      ..clear()
      ..addAll(strs(m['selfSolved']));
    solveAuto = m['solveAuto'] as bool?;
    results
      ..clear()
      ..addAll([for (final r in (m['results'] as List?) ?? const []) TestResult.fromJson(r as Map)]);
    badges
      ..clear()
      ..addAll({for (final e in ((m['badges'] as Map?) ?? {}).entries) '${e.key}': '${e.value}'});
    checklist
      ..clear()
      ..addAll({for (final e in ((m['checklist'] as Map?) ?? {}).entries) '${e.key}': strs(e.value).toSet()});
    reported
      ..clear()
      ..addAll(strs(m['reported']));
    reports
      ..clear()
      ..addAll([
        for (final r in (m['reports'] as List?) ?? const [])
          if (r is Map) QuestionReport.fromJson(r),
      ]);
    dailyPacks
      ..clear()
      ..addAll(strs(m['packs']));
    duelsPlayed = (m['duels'] as num?)?.toInt() ?? 0;
    duelsWon = (m['duelsWon'] as num?)?.toInt() ?? 0;
    lastSeenVersion = m['seenVersion'] as String?;
    dismissedUpdate = m['dismissedUpdate'] as String?;
    denemeler
      ..clear()
      ..addAll({
        if (m['denemeler'] case final Map d)
          for (final e in d.entries)
            if (e.value is num) '${e.key}': (e.value as num).toDouble(),
      });
    mevzuatBildirim = m['mevzuatBildirim'] != false;
    mevzuatHepsi = m['mevzuatHepsi'] as bool? ?? AppFlavor.kolluk;
    testSure = (m['testSure'] as num?)?.toInt() ?? -1;
    meydanKural = m['meydanKural'] == true;
    engelliler = {for (final e in ((m['engelliler'] as Map?) ?? const {}).entries) '${e.key}': '${e.value}'};
    mevzuatSeen
      ..clear()
      ..addAll(strs(m['mevzuatSeen']));
    security.fromJson(m['security'] as Map?);
  }
}

/// Açılış sesi çeşitleri (assets/sounds/acilis_ADI.mp3; klasik → acilis_sinav.mp3).
/// Netice Kolluk açılışında tek ses vardır: orkestral vuruş (acilis_kolluk.mp3,
/// kullanıcı kararı 2026-12-16; kaynak tool/kolluk/melodi.py orkestral()).
const splashTunes = ['enerjik', 'sinematik', 'piyano', 'kristal', 'klasik'];

String splashTuneAsset(String tune) => 'sounds/acilis_${tune == 'klasik' ? 'sinav' : tune}.mp3';

/// Kullanıcının hata bildirdiği bir soru (cihazda saklanır).
class QuestionReport {
  final String qid;
  final String reason;
  final String note;
  final DateTime date;
  const QuestionReport({required this.qid, required this.reason, this.note = '', required this.date});

  Map<String, Object> toJson() => {'q': qid, 'r': reason, 'n': note, 'd': date.toIso8601String()};

  factory QuestionReport.fromJson(Map m) => QuestionReport(
        qid: '${m['q'] ?? ''}',
        reason: '${m['r'] ?? ''}',
        note: '${m['n'] ?? ''}',
        date: DateTime.tryParse('${m['d']}') ?? DateTime.fromMillisecondsSinceEpoch(0),
      );
}
