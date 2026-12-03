// Ekrandan sınav (kâğıtsız online sınav), 1. aşama: sınıfta Wi-Fi.
//
// Öğretmenin cihazı (bilgisayar, tablet ya da telefon) yerel ağda küçük bir
// web sunucusu açar (bkz. online_exam_server.dart). Öğrenci hiçbir uygulama
// kurmadan, tarayıcıdan karekodu okutup 6 haneli oda kodu ve okul
// numarasıyla girer; soruları kendi sırasıyla görür, cevaplar anında
// öğretmenin cihazına gelir. Teslim edilen cevaplar sınavın A sırasına
// çevrilip bugünkü kâğıtlar gibi kaydedilir (Sheet.screen dolu): analiz,
// karne ve raporlar kâğıt ve ekran sonuçlarını birlikte gösterir.
//
// Aynı oturum "Arkadaşlarınla yarış" (race) kipinde de çalışır: sınavı bir
// öğrenci kendi notlarından üretilen sorularla açar, arkadaşları sınıf
// listesi olmadan takma adla girer (en çok 300 kişi). Her cevaptan sonra
// doğru cevap, çözüm ve notun ilgili bölümü (kaynak) gösterilir; canlı
// sıralama tablosu doğru sayısına, eşitlikte süreye göredir.
//
// Hiçbir veri internete ya da bir sunucuya çıkmaz. Bu dosya ağ kodu
// içermez; oturumun bütün kuralları burada ve test edilebilir.

import 'dart:math' as math;

import 'package:flutter/foundation.dart';

import 'models.dart';
import 'scoring.dart';

/// Öğrenci teslim edince ne görür.
enum OnlineResultView {
  /// Yalnız "Teslim edildi".
  none,

  /// Doğru, yanlış, boş ve puan.
  score,

  /// Puan + her sorunun doğru cevabı.
  scoreAndKey;

  static OnlineResultView byName(String? n) => values.where((v) => v.name == n).firstOrNull ?? none;
}

/// Doğru cevap ve kaynak ne zaman gösterilir.
enum OnlineFeedback {
  /// Sınav bitince (sonuç ekranında).
  atEnd,

  /// Her sorudan hemen sonra; cevaplanan soru artık değiştirilemez.
  instant;

  static OnlineFeedback byName(String? n) => values.where((v) => v.name == n).firstOrNull ?? atEnd;
}

/// Öğrencinin kimliğini doğrulama yolu.
enum OnlineIdCheck {
  /// Okul numarası yeter (sınıf listesinde olmalı).
  number,

  /// Numara + öğretmen her girişi onaylar (canlı panoda "İzin ver").
  approval,

  /// Numara + adının ilk 3 harfi.
  nameStart;

  static OnlineIdCheck byName(String? n) => values.where((v) => v.name == n).firstOrNull ?? number;
}

/// Öğretmenin sınav başına seçtiği kurallar. Varsayılanlar güvenli taraftadır.
class OnlineExamSettings {
  /// Süre (dakika). 0 = süresiz (öğretmen bitirir).
  final int minutes;

  /// Soru sırası her öğrenciye farklı (yalnız soru metni ekrandaysa).
  final bool shuffleQuestions;

  /// Şık sırası her öğrenciye farklı (yalnız şıklar yazılıysa).
  final bool shuffleChoices;

  /// Kaçıncı uyarıda sınav kilitlenir (0 = kilitlenmez, yalnız kaydedilir).
  final int warningLimit;

  /// Öğrenciden tam ekran istenir; tam ekrandan çıkmak uyarıdır.
  final bool fullscreen;

  /// Öğrenci önceki sorulara dönebilir mi (kapalıyken sorular tek yönlü).
  final bool allowBack;

  /// Sınav başladıktan sonra en geç kaç dakika içinde girilebilir (0 = her zaman).
  final int lateJoinMinutes;

  final OnlineIdCheck idCheck;
  final OnlineResultView result;

  /// Doğru cevap, çözüm ve kaynak ne zaman görünür.
  final OnlineFeedback feedback;

  /// Katılanlar canlı sıralama tablosunu görür.
  final bool leaderboard;

  /// Yarışmaya en çok kaç kişi girebilir.
  final int maxPlayers;

  /// Yarışma için varsayılanlar: süresiz, uyarısız, anında geri bildirim,
  /// sıralama tablosu açık.
  static const race = OnlineExamSettings(
    minutes: 0,
    warningLimit: 0,
    fullscreen: false,
    result: OnlineResultView.scoreAndKey,
    feedback: OnlineFeedback.instant,
    leaderboard: true,
  );

  /// Yarışmaya girebilecek en çok kişi.
  static const playerLimit = 300;

  /// Ücretsiz sürümde yarışmaya katılabilecek en çok kişi (kurucu dahil).
  static const racePlayersFree = 10;

  const OnlineExamSettings({
    this.minutes = 40,
    this.shuffleQuestions = true,
    this.shuffleChoices = true,
    this.warningLimit = 3,
    this.fullscreen = true,
    this.allowBack = true,
    this.lateJoinMinutes = 0,
    this.idCheck = OnlineIdCheck.number,
    this.result = OnlineResultView.score,
    this.feedback = OnlineFeedback.atEnd,
    this.leaderboard = false,
    this.maxPlayers = playerLimit,
  });

  OnlineExamSettings copyWith({
    int? minutes,
    bool? shuffleQuestions,
    bool? shuffleChoices,
    int? warningLimit,
    bool? fullscreen,
    bool? allowBack,
    int? lateJoinMinutes,
    OnlineIdCheck? idCheck,
    OnlineResultView? result,
    OnlineFeedback? feedback,
    bool? leaderboard,
    int? maxPlayers,
  }) => OnlineExamSettings(
    minutes: minutes ?? this.minutes,
    shuffleQuestions: shuffleQuestions ?? this.shuffleQuestions,
    shuffleChoices: shuffleChoices ?? this.shuffleChoices,
    warningLimit: warningLimit ?? this.warningLimit,
    fullscreen: fullscreen ?? this.fullscreen,
    allowBack: allowBack ?? this.allowBack,
    lateJoinMinutes: lateJoinMinutes ?? this.lateJoinMinutes,
    idCheck: idCheck ?? this.idCheck,
    result: result ?? this.result,
    feedback: feedback ?? this.feedback,
    leaderboard: leaderboard ?? this.leaderboard,
    maxPlayers: maxPlayers ?? this.maxPlayers,
  );

  Map<String, dynamic> toJson() => {
    'minutes': minutes,
    'shuffleQuestions': shuffleQuestions,
    'shuffleChoices': shuffleChoices,
    'warningLimit': warningLimit,
    'fullscreen': fullscreen,
    'allowBack': allowBack,
    'lateJoinMinutes': lateJoinMinutes,
    'idCheck': idCheck.name,
    'result': result.name,
    'feedback': feedback.name,
    'leaderboard': leaderboard,
    'maxPlayers': maxPlayers,
  };

  factory OnlineExamSettings.fromJson(Map<String, dynamic>? j) {
    if (j == null) return const OnlineExamSettings();
    const d = OnlineExamSettings();
    return OnlineExamSettings(
      minutes: (j['minutes'] as num?)?.toInt() ?? d.minutes,
      shuffleQuestions: j['shuffleQuestions'] as bool? ?? d.shuffleQuestions,
      shuffleChoices: j['shuffleChoices'] as bool? ?? d.shuffleChoices,
      warningLimit: (j['warningLimit'] as num?)?.toInt() ?? d.warningLimit,
      fullscreen: j['fullscreen'] as bool? ?? d.fullscreen,
      allowBack: j['allowBack'] as bool? ?? d.allowBack,
      lateJoinMinutes: (j['lateJoinMinutes'] as num?)?.toInt() ?? d.lateJoinMinutes,
      idCheck: OnlineIdCheck.byName(j['idCheck'] as String?),
      result: OnlineResultView.byName(j['result'] as String?),
      feedback: OnlineFeedback.byName(j['feedback'] as String?),
      leaderboard: j['leaderboard'] as bool? ?? d.leaderboard,
      maxPlayers: ((j['maxPlayers'] as num?)?.toInt() ?? d.maxPlayers).clamp(2, playerLimit),
    );
  }
}

/// Ekranda gösterilecek bir soru (A sırasındaki [master]. soru).
class OnlineItem {
  final int master;

  /// Paragraf / ortak metin (varsa).
  final String passage;
  final String? passageImage;

  /// Soru kökü ve maddeler (eşleştirme, öncüller).
  final String text;
  final List<String> items;

  /// Soru görselinin kimliği (soru bankasındaki görsel).
  final String? image;

  /// Şık metinleri (boş = şıklar görselde ya da sayfada, yalnız harf gösterilir).
  final List<String> choices;
  final List<String?> choiceImages;
  final int choiceCount;

  /// Doğru/yanlış sorusu: şıklar "Doğru" ve "Yanlış".
  final bool trueFalse;

  /// Birden çok şık işaretlenebilir.
  final bool multi;

  /// Çok dersli denemede dersin adı.
  final String section;

  /// Sorunun bulunduğu PDF sayfası (0'dan; yoksa null).
  final int? page;

  /// Cevap yazılır (boşluk doldurma, klasik); şık yoktur.
  final bool open;

  /// Yazılan cevap [answerText] ile karşılaştırılıp puanlanır (boşluk
  /// doldurma). Kapalıysa (klasik) cevap puana katılmaz, örnek cevap gösterilir.
  final bool autoCheck;

  /// Doğru / örnek cevap metni (yazılı cevaplı sorular).
  final String answerText;

  /// Çözüm açıklaması ve görseli.
  final String solution;
  final String? solutionImage;

  /// Sorunun ders notundaki kaynağı: not adı › bölüm.
  final String source;

  /// Sorunun dayandığı cümle (nottan aynen).
  final String quote;

  /// Notta alıntının çevresindeki paragraf (ayrıntılı kaynak).
  final String excerpt;

  /// Zorluk: easy, medium, hard (boş = bilinmiyor).
  final String difficulty;

  const OnlineItem({
    required this.master,
    this.passage = '',
    this.passageImage,
    this.text = '',
    this.items = const [],
    this.image,
    this.choices = const [],
    this.choiceImages = const [],
    required this.choiceCount,
    this.trueFalse = false,
    this.multi = false,
    this.section = '',
    this.page,
    this.open = false,
    this.autoCheck = false,
    this.answerText = '',
    this.solution = '',
    this.solutionImage,
    this.source = '',
    this.quote = '',
    this.excerpt = '',
    this.difficulty = '',
  });

  /// Doğru cevabı, çözümü ya da kaynağı var mı?
  bool get hasExplanation =>
      answerText.trim().isNotEmpty || solution.trim().isNotEmpty || solutionImage != null || source.isNotEmpty || quote.isNotEmpty;

  /// Puana katılır mı (klasik sorular katılmaz)?
  bool get graded => !open || autoCheck;

  /// Soru metni ya da görseli ekranda mı (yoksa yalnız cevap düğmeleri)?
  bool get hasContent => text.trim().isNotEmpty || image != null || passage.trim().isNotEmpty || items.isNotEmpty;

  /// Şıklar yazılı mı (karıştırılabilir mi)?
  bool get choicesShown =>
      !open &&
      (trueFalse ||
          (choices.length >= choiceCount && choices.take(choiceCount).every((c) => c.trim().isNotEmpty)) ||
          (choiceImages.length >= choiceCount && choiceImages.take(choiceCount).every((c) => c != null)));
}

/// Sınav tutanağına yazılan bir olay.
class OnlineEvent {
  final DateTime at;

  /// join, answer, hidden, blur, fullscreen, copy, paste, print, menu,
  /// lock, unlock, submit, reconnect, extra, reset.
  final String type;

  /// İlgili soru (A sırasıyla, 1'den) ya da ek bilgi.
  final String info;

  const OnlineEvent(this.at, this.type, [this.info = '']);

  /// Uyarı sayılan olaylar.
  static const warningTypes = {'hidden', 'blur', 'fullscreen', 'copy', 'paste', 'print', 'menu'};
  bool get isWarning => warningTypes.contains(type);

  String encode() => '${at.toIso8601String()}|$type|$info';
}

/// Bir öğrencinin oturumdaki yeri.
/// Yarışmacı avatarı: hazır simgeler ve renkler (fotoğraf yok: çocuklar için
/// güvenli, internetsiz). Biçim "simge-renk", ör. "3-11".
class RaceAvatar {
  static const emojis = [
    '🦊', '🐼', '🐨', '🦁', '🐯', '🐸', '🐵', '🐧', '🦉', '🐢', '🐙', '🦄', '🐝', '🦋', '🐬', '🐳',
    '🦖', '🐲', '🐱', '🐶', '🐰', '🐻', '🐮', '🐷', '🦒', '🦓', '🐘', '🦔', '🦦', '🦩', '🦜', '🐞',
    '🦈', '🐺', '🦝', '🐿️', '🦥', '🐹', '🐔', '🦚', '🐠', '🦀', '🐌', '🦕', '🐊', '🦘', '🦬', '🐆',
    '🚀', '🛸', '⚽', '🏀', '🎾', '🏐', '🎸', '🎨', '🎧', '📚', '🔭', '🧪', '🧩', '🎯', '🏆', '👑',
    '🌟', '🌈', '🔥', '⚡', '❄️', '🌙', '☀️', '🌊', '🍀', '🌻', '🌵', '🍄', '🍉', '🍓', '🍕', '🧁',
    '🤖', '👾', '🦸', '🧙', '🥷', '🧑‍🚀', '🧑‍🔬', '🧑‍🎨', '😎', '🤓', '🥳', '🤠', '👻', '💎', '🪐', '🌍',
  ];
  static const colors = [
    0xFF10B981, 0xFF0EA5E9, 0xFF6366F1, 0xFF8B5CF6, 0xFFEC4899, 0xFFF43F5E, 0xFFF97316, 0xFFF59E0B,
    0xFF84CC16, 0xFF14B8A6, 0xFF06B6D4, 0xFF3B82F6, 0xFFA855F7, 0xFFD946EF, 0xFF64748B, 0xFF1E293B,
  ];

  /// Gelen değeri doğrular; geçersizse boş döner.
  static String clean(String v) {
    final m = RegExp(r'^(\d{1,3})-(\d{1,2})$').firstMatch(v.trim());
    if (m == null) return '';
    final e = int.parse(m[1]!), c = int.parse(m[2]!);
    return e < emojis.length && c < colors.length ? '$e-$c' : '';
  }

  /// Seçilmemişse addan türetilen sabit avatar.
  static (int, int) of(String avatar, String name) {
    final v = clean(avatar);
    if (v.isNotEmpty) {
      final p = v.split('-');
      return (int.parse(p[0]), int.parse(p[1]));
    }
    var h = 7;
    for (final r in name.runes) {
      h = (h * 31 + r) & 0x7fffffff;
    }
    return (h % 48, (h ~/ 48) % colors.length);
  }
}

class OnlineSeat {
  final Student student;

  /// Tarayıcıya verilen gizli anahtar; her istekte gelir.
  String? token;

  /// Yarışmada seçilen avatar ("simge-renk", [RaceAvatar]); boşsa addan türer.
  String avatar = '';

  /// Avatar sırası ve renk sırası.
  (int, int) get avatarOf => RaceAvatar.of(avatar, student.firstName);

  /// Öğrencinin tarayıcısının kimliği (aynı numara ikinci cihazdan açılamaz).
  String? device;

  /// Öğretmen onayı bekliyor (OnlineIdCheck.approval).
  bool pending = false;

  DateTime? joinedAt;
  DateTime? submittedAt;
  DateTime? lastSeen;

  /// Teslim nasıl oldu: student, time, teacher, locked.
  String? how;

  /// Öğrencinin gördüğü sıra: [order][görünen] = A sırası.
  List<int> order = const [];

  /// Şık eşlemesi: [choiceMaps][A sırası][görünen şık] = A'daki şık.
  Map<int, List<int>> choiceMaps = const {};

  /// Cevaplar (A sırası → A'daki şıklar).
  final Map<int, Set<int>> answers = {};

  /// Yazılı cevaplar (A sırası → metin).
  final Map<int, String> texts = {};

  /// Doğru cevabı gösterilmiş sorular (anında geri bildirimde artık değişmez).
  final Set<int> revealed = {};

  /// Soru başına harcanan süre (A sırası → milisaniye).
  final Map<int, int> timeMs = {};

  int changes = 0;
  int warnings = 0;
  bool locked = false;

  /// Öğretmenin bu öğrenciye verdiği ek süre.
  Duration extra = Duration.zero;

  final List<OnlineEvent> events = [];

  OnlineSeat(this.student);

  bool get joined => joinedAt != null && !pending;
  bool get submitted => submittedAt != null;
  int get answered => {
    for (final e in answers.entries)
      if (e.value.isNotEmpty) e.key,
    for (final e in texts.entries)
      if (e.value.trim().isNotEmpty) e.key,
  }.length;

  bool isAnswered(int m) => (answers[m]?.isNotEmpty ?? false) || (texts[m]?.trim().isNotEmpty ?? false);

  /// Son 25 saniyede tarayıcıdan haber geldi mi?
  bool onlineAt(DateTime now) => lastSeen != null && now.difference(lastSeen!) < const Duration(seconds: 25);
}

/// Yarışmada bir katılımcının durumu (sıralama tablosundaki satır).
class RaceScore {
  final OnlineSeat seat;
  final int correct;
  final int wrong;
  final int blank;

  /// Puana katılan soru sayısı.
  final int graded;

  /// Başladığından beri (teslim ettiyse teslime kadar) geçen süre.
  final Duration time;

  const RaceScore(this.seat, this.correct, this.wrong, this.blank, this.graded, this.time);

  String get name => seat.student.firstName;

  /// Yüzde başarı (0–100).
  int get percent => graded == 0 ? 0 : (correct * 100 / graded).round();
}

/// Bir isteğin sonucu: hata kodu (null = başarılı).
class OnlineReply {
  final String? error;
  final Map<String, Object?> data;
  const OnlineReply.ok([this.data = const {}]) : error = null;
  const OnlineReply.fail(this.error) : data = const {};
  bool get ok => error == null;
}

/// Sınıfta yürüyen bir ekrandan sınav oturumu.
class OnlineExamSession extends ChangeNotifier {
  final Exam exam;
  final OnlineExamSettings settings;

  /// Sorular, A sırasıyla (exam.questions ile aynı uzunlukta).
  final List<OnlineItem> items;

  /// Sınava girebilecek öğrenciler (sınıf listesi), numaraya göre.
  final Map<String, OnlineSeat> seats;

  /// Sınav sayfasında öğretmen/okul adı.
  final String teacher;
  final String school;

  /// 6 haneli oda kodu.
  final String roomCode;

  /// Soruların sayfa görselleri var mı (PDF kitapçık)?
  final int pageCount;

  /// Arkadaşlarınla yarış: sınıf listesi yok, takma adla girilir.
  final bool race;

  final math.Random _rnd;
  DateTime Function() now;

  DateTime? startedAt;
  DateTime? endedAt;

  /// Ders arası: girişler ve cevaplar geçici olarak durur.
  bool paused = false;

  /// Teslim edilen her öğrenci için çağrılır (kayıt için).
  void Function(OnlineSeat seat)? onSubmitted;

  OnlineExamSession({
    required this.exam,
    required List<Student> students,
    required this.items,
    this.settings = const OnlineExamSettings(),
    this.teacher = '',
    this.school = '',
    this.pageCount = 0,
    this.race = false,
    String? roomCode,
    math.Random? random,
    DateTime Function()? clock,
  }) : _rnd = random ?? math.Random.secure(),
       now = clock ?? DateTime.now,
       roomCode = roomCode ?? _newCode(random ?? math.Random.secure()),
       seats = {for (final s in students) normalizeNumber(s.number): OnlineSeat(s)};

  static String _newCode(math.Random r) => List.generate(6, (_) => r.nextInt(10)).join();

  /// "0042", " 42 " ve "42" aynı numaradır.
  static String normalizeNumber(String n) {
    final t = n.trim().replaceAll(RegExp(r'\s'), '');
    final v = int.tryParse(t);
    return v != null ? '$v' : t.toUpperCase();
  }

  bool get started => startedAt != null;
  bool get ended => endedAt != null;
  bool get running => started && !ended;

  /// Sınavın bitiş anı (süresizse null).
  DateTime? endsAtFor(OnlineSeat s) =>
      startedAt == null || settings.minutes <= 0 ? null : startedAt!.add(Duration(minutes: settings.minutes) + s.extra);

  /// Öğrenciye kalan saniye (süresizse null).
  int? remainingFor(OnlineSeat s) {
    final end = endsAtFor(s);
    if (end == null) return null;
    return math.max(0, end.difference(now()).inSeconds);
  }

  Iterable<OnlineSeat> get joinedSeats => seats.values.where((s) => s.joined);
  int get submittedCount => seats.values.where((s) => s.submitted).length;
  int get pendingCount => seats.values.where((s) => s.pending).length;

  /// Ekran sınavıyla kâğıt arasında yaprak tasarrufu: kitapçık sayfası
  /// (en az 1) + optik form, giren her öğrenci için.
  int get paperSaved {
    final perStudent = (pageCount > 0 ? pageCount : math.max(1, (exam.questionCount / 10).ceil())) + 1;
    return joinedSeats.length * perStudent;
  }

  void start() {
    if (started) return;
    startedAt = now();
    notifyListeners();
  }

  OnlineSeat? seatByToken(String? token) => token == null || token.isEmpty ? null : seats.values.where((s) => s.token == token).firstOrNull;

  String _newToken() => List.generate(24, (_) => '0123456789abcdefghijklmnopqrstuvwxyz'[_rnd.nextInt(36)]).join();

  /// Öğrenci sınava girer. Hata kodları: code, closed, notStarted, number,
  /// name, taken, late, paused. Onay gerekiyorsa `pending: true` döner.
  OnlineReply join({required String code, required String number, required String device, String name = '', String avatar = ''}) {
    if (ended) return const OnlineReply.fail('closed');
    if (code.trim() != roomCode) return const OnlineReply.fail('code');
    if (paused) return const OnlineReply.fail('paused');
    if (race) return _joinRace(name, device, avatar);
    final seat = seats[normalizeNumber(number)];
    if (seat == null) return const OnlineReply.fail('number');
    if (settings.idCheck == OnlineIdCheck.nameStart && !_nameMatches(seat.student, name)) {
      return const OnlineReply.fail('name');
    }
    final t = now();
    if (seat.device != null && seat.device != device) return const OnlineReply.fail('taken');
    if (seat.joinedAt == null &&
        started &&
        settings.lateJoinMinutes > 0 &&
        t.difference(startedAt!) > Duration(minutes: settings.lateJoinMinutes)) {
      return const OnlineReply.fail('late');
    }
    final first = seat.device == null;
    seat.device = device;
    seat.token ??= _newToken();
    seat.lastSeen = t;
    if (first) {
      seat.joinedAt = t;
      seat.pending = settings.idCheck == OnlineIdCheck.approval;
      _deal(seat);
      seat.events.add(OnlineEvent(t, 'join'));
    } else {
      seat.events.add(OnlineEvent(t, 'reconnect'));
    }
    notifyListeners();
    return OnlineReply.ok({'token': seat.token, 'pending': seat.pending});
  }

  /// Takma adla yarışmaya giriş. Hata kodları: nick (çok kısa), nickTaken
  /// (başka cihazda kullanılıyor), full (yer kalmadı).
  OnlineReply _joinRace(String name, String device, String avatar) {
    final nick = cleanNick(name);
    final key = _fold(nick);
    if (!nickLongEnough(nick) || key.isEmpty) return const OnlineReply.fail('nick');
    final t = now();
    var seat = seats['n:$key'];
    if (seat != null && seat.device != device) return const OnlineReply.fail('nickTaken');
    // Aynı cihaz başka bir adla girmişse o yer kullanılır (bir cihaz, bir yarışmacı).
    seat ??= device.isEmpty ? null : seats.values.where((s) => s.device == device).firstOrNull;
    if (seat != null) {
      seat.lastSeen = t;
      if (RaceAvatar.clean(avatar).isNotEmpty) seat.avatar = RaceAvatar.clean(avatar);
      seat.events.add(OnlineEvent(t, 'reconnect'));
      notifyListeners();
      return OnlineReply.ok({'token': seat.token, 'pending': false, 'nick': seat.student.firstName, 'av': _av(seat)});
    }
    if (seats.length >= settings.maxPlayers.clamp(2, OnlineExamSettings.playerLimit)) return const OnlineReply.fail('full');
    seat = OnlineSeat(Student(id: 'race${seats.length + 1}', firstName: nick, lastName: '', number: '${seats.length + 1}', className: ''));
    seats['n:$key'] = seat;
    seat.device = device;
    seat.avatar = RaceAvatar.clean(avatar);
    seat.token = _newToken();
    seat.lastSeen = t;
    seat.joinedAt = t;
    _deal(seat);
    seat.events.add(OnlineEvent(t, 'join'));
    notifyListeners();
    return OnlineReply.ok({'token': seat.token, 'pending': false, 'nick': nick, 'av': _av(seat)});
  }

  /// Tarayıcıya giden avatar: [simge, renk (#RRGGBB)].
  static List<Object> _av(OnlineSeat s) {
    final (e, c) = s.avatarOf;
    return [RaceAvatar.emojis[e], '#${(RaceAvatar.colors[c] & 0xFFFFFF).toRadixString(16).padLeft(6, '0')}'];
  }

  /// Takma ad: boşluklar sadeleşir, en çok 20 karakter, kontrol karakteri yok.
  /// En az 2 harf; Çince, Japonca ve Korece adlar tek karakter olabilir (ör. 伟).
  static bool nickLongEnough(String nick) {
    final r = nick.runes.toList();
    return r.length >= 2 || (r.length == 1 && r.first >= 0x2E80);
  }

  static String cleanNick(String s) {
    final t = s.replaceAll(RegExp(r'[\u0000-\u001f<>]'), '').replaceAll(RegExp(r'\s+'), ' ').trim();
    final r = t.runes.toList();
    return r.length > 20 ? String.fromCharCodes(r.take(20)).trim() : t;
  }

  static String _fold(String s) {
    const from = 'çğıöşüâîûÇĞİIÖŞÜÂÎÛ';
    const to = 'cgiosuaiuCGIIOSUAIU';
    final b = StringBuffer();
    for (final ch in s.split('')) {
      final i = from.indexOf(ch);
      b.write(i < 0 ? ch : to[i]);
    }
    return b.toString().toLowerCase().replaceAll(RegExp(r'[^a-z0-9\u0080-￿]'), '');
  }

  static bool _nameMatches(Student s, String typed) {
    final want = _fold(s.firstName);
    final got = _fold(typed);
    if (want.isEmpty) return true;
    final n = math.min(3, want.length);
    return got.length >= n && want.startsWith(got.substring(0, n));
  }

  /// Öğrenciye kendi sırasını ve şık sırasını dağıtır.
  void _deal(OnlineSeat seat) {
    final n = items.length;
    final order = List<int>.generate(n, (i) => i);
    final canShuffle = settings.shuffleQuestions && items.every((q) => q.hasContent && q.page == null);
    if (canShuffle) {
      // Aynı paragrafa ya da aynı derse bağlı sorular kendi içinde karışır;
      // bölümlerin sırası korunur (deneme sınavında ders sırası değişmez).
      final groups = <String, List<int>>{};
      for (var i = 0; i < n; i++) {
        groups.putIfAbsent(items[i].section, () => []).add(i);
      }
      order.clear();
      for (final g in groups.values) {
        final copy = [...g]..shuffle(_rnd);
        // Aynı paragrafın soruları yan yana kalır.
        final byPassage = <String, List<int>>{};
        for (final i in copy) {
          byPassage.putIfAbsent(items[i].passage.isEmpty ? '#$i' : items[i].passage, () => []).add(i);
        }
        for (final p in byPassage.values) {
          order.addAll(p..sort());
        }
      }
    }
    seat.order = order;
    final maps = <int, List<int>>{};
    if (settings.shuffleChoices) {
      for (var i = 0; i < n; i++) {
        final q = items[i];
        if (!q.choicesShown || q.trueFalse) continue;
        maps[i] = List<int>.generate(q.choiceCount, (c) => c)..shuffle(_rnd);
      }
    }
    seat.choiceMaps = maps;
  }

  /// Öğretmen bekleyen girişe izin verir.
  void approve(OnlineSeat seat, {bool allow = true}) {
    if (allow) {
      seat.pending = false;
    } else {
      seat.device = null;
      seat.token = null;
      seat.joinedAt = null;
      seat.pending = false;
      seat.order = const [];
    }
    notifyListeners();
  }

  /// Öğrencinin cihaz kilidini kaldırır (telefonu bozuldu, başka cihazdan girecek).
  void resetDevice(OnlineSeat seat) {
    seat.device = null;
    seat.token = null;
    seat.events.add(OnlineEvent(now(), 'reset'));
    notifyListeners();
  }

  void unlock(OnlineSeat seat) {
    seat.locked = false;
    seat.warnings = 0;
    seat.events.add(OnlineEvent(now(), 'unlock'));
    notifyListeners();
  }

  void addTime(OnlineSeat seat, Duration d) {
    seat.extra += d;
    seat.events.add(OnlineEvent(now(), 'extra', '${d.inMinutes}'));
    notifyListeners();
  }

  void addTimeAll(Duration d) {
    for (final s in seats.values) {
      if (!s.submitted) addTime(s, d);
    }
  }

  void setPaused(bool v) {
    paused = v;
    notifyListeners();
  }

  /// Öğrencinin kâğıdı: kendi sırasıyla sorular, kendi cevapları, kalan süre.
  OnlineReply paper(String? token) {
    final seat = seatByToken(token);
    if (seat == null) return const OnlineReply.fail('token');
    seat.lastSeen = now();
    _expire(seat);
    if (seat.pending) return const OnlineReply.ok({'pending': true});
    // Sınav başlamadan sorular gönderilmez.
    if (!started) {
      return OnlineReply.ok({'exam': exam.name, 'student': _shortName(seat.student), if (race) 'av': _av(seat), 'started': false, 'questions': const []});
    }
    final list = <Map<String, Object?>>[];
    for (var v = 0; v < seat.order.length; v++) {
      final m = seat.order[v];
      final q = items[m];
      final map = seat.choiceMaps[m];
      List<T> shown<T>(List<T> src) => map == null
          ? src
          : [
              for (final c in map)
                if (c < src.length) src[c],
            ];
      final ans = seat.answers[m] ?? const <int>{};
      final show = settings.feedback == OnlineFeedback.instant && seat.revealed.contains(m);
      list.add({
        'n': v + 1,
        if (q.section.isNotEmpty) 'section': q.section,
        if (q.passage.isNotEmpty) 'passage': q.passage,
        if (q.passageImage != null) 'passageImage': q.passageImage,
        if (q.text.isNotEmpty) 'text': q.text,
        if (q.items.isNotEmpty) 'items': q.items,
        if (q.image != null) 'image': q.image,
        if (q.choices.isNotEmpty) 'choices': shown(q.choices),
        if (q.choiceImages.any((c) => c != null)) 'choiceImages': shown(q.choiceImages),
        'count': q.choiceCount,
        if (q.trueFalse) 'tf': true,
        if (q.multi) 'multi': true,
        if (q.page != null) 'page': q.page,
        if (q.open) 'open': true,
        if (q.open) 'typed': seat.texts[m] ?? '',
        if (q.difficulty.isNotEmpty) 'level': q.difficulty,
        'marked': [
          for (var c = 0; c < q.choiceCount; c++)
            if (ans.contains(map == null ? c : map[c])) c,
        ],
        if (show) 'fb': reveal(seat, m),
      });
    }
    return OnlineReply.ok({
      'exam': exam.name,
      'className': exam.className,
      'teacher': teacher,
      'school': school,
      'student': _shortName(seat.student),
      if (race) 'av': _av(seat),
      'started': started,
      'remaining': remainingFor(seat),
      'locked': seat.locked,
      'warnings': seat.warnings,
      'warningLimit': settings.warningLimit,
      'submitted': seat.submitted,
      'fullscreen': settings.fullscreen,
      'allowBack': settings.allowBack,
      'pages': pageCount,
      'race': race,
      'feedback': settings.feedback.name,
      'questions': list,
      if (settings.leaderboard) 'board': board(seat),
      if (seat.submitted) 'result': _resultFor(seat),
    });
  }

  /// Öğrencinin tarayıcısına yalnız adı ve soyadının baş harfi gider.
  String _shortName(Student s) =>
      race ? s.firstName : '${s.firstName} ${s.lastName.isEmpty ? '' : '${String.fromCharCode(s.lastName.runes.first)}.'}'.trim();

  /// Süresi dolan öğrencinin sınavını kendiliğinden teslim eder.
  void _expire(OnlineSeat seat) {
    if (seat.submitted || !seat.joined) return;
    final r = remainingFor(seat);
    if (r != null && r <= 0) _finish(seat, 'time');
  }

  /// Süresi dolanları teslim eder (öğretmen ekranı saniyede bir çağırır).
  void tick() {
    var any = false;
    for (final s in seats.values) {
      if (!s.submitted && s.joined) {
        final r = remainingFor(s);
        if (r != null && r <= 0) {
          _finish(s, 'time');
          any = true;
        }
      }
    }
    if (any) notifyListeners();
  }

  /// Öğrenci bir soruyu cevapladı. [shown] görünen sıradaki soru (0'dan),
  /// [marked] görünen şıklar. [ms] o soruda geçen süre.
  OnlineReply answer(String? token, int shown, List<int> marked, {int ms = 0, String? text, bool check = false}) {
    final seat = seatByToken(token);
    if (seat == null) return const OnlineReply.fail('token');
    seat.lastSeen = now();
    _expire(seat);
    if (seat.pending) return const OnlineReply.fail('pending');
    if (!started) return const OnlineReply.fail('notStarted');
    if (seat.submitted) return const OnlineReply.fail('submitted');
    if (seat.locked) return const OnlineReply.fail('locked');
    if (paused) return const OnlineReply.fail('paused');
    if (shown < 0 || shown >= seat.order.length) return const OnlineReply.fail('bad');
    final m = seat.order[shown];
    final q = items[m];
    final instant = settings.feedback == OnlineFeedback.instant;
    if (instant && seat.revealed.contains(m)) return const OnlineReply.fail('answered');
    if (q.open) {
      final typed = (text ?? '').trim();
      if (typed.length > 4000) return const OnlineReply.fail('bad');
      final old = seat.texts[m] ?? '';
      if (old.isNotEmpty && old != typed) seat.changes++;
      seat.texts[m] = typed;
    } else {
      final map = seat.choiceMaps[m];
      final set = <int>{
        for (final c in marked)
          if (c >= 0 && c < q.choiceCount) map == null ? c : map[c],
      };
      if (!q.multi && set.length > 1) return const OnlineReply.fail('bad');
      final old = seat.answers[m] ?? const <int>{};
      if (old.isNotEmpty && !setEquals(old, set)) seat.changes++;
      seat.answers[m] = set;
    }
    if (ms > 0) seat.timeMs[m] = (seat.timeMs[m] ?? 0) + math.min(ms, 3 * 3600 * 1000);
    seat.events.add(OnlineEvent(now(), 'answer', '${m + 1}'));
    Map<String, Object?>? fb;
    // Anında geri bildirim: cevap kesinleşir, doğrusu ve kaynağı gösterilir.
    // Çoklu seçimde öğrenci "Cevabı kontrol et" deyince (check) açılır.
    if (instant && seat.isAnswered(m) && (!q.multi || check)) {
      seat.revealed.add(m);
      fb = reveal(seat, m);
    }
    notifyListeners();
    return OnlineReply.ok({'fb': ?fb, if (settings.leaderboard) 'board': board(seat)});
  }

  /// Sorunun cevabı doğru mu? Puana katılmayan (klasik) soruda null.
  bool? isCorrect(OnlineSeat seat, int m) {
    final q = items[m];
    if (q.open) {
      if (!q.autoCheck) return null;
      return typedMatches(seat.texts[m] ?? '', q.answerText);
    }
    final a = seat.answers[m] ?? const <int>{};
    if (a.isEmpty) return false;
    final want = m < exam.questions.length ? exam.questions[m].correct : const <int>{};
    return want.isNotEmpty && setEquals(a, want);
  }

  /// Yazılan cevap doğru cevaplardan biri mi? Doğru cevapta "/", ";" ya da
  /// "|" ile ayrılmış seçenekler olabilir; büyük/küçük harf, boşluk,
  /// noktalama ve Türkçe harf farkları önemsenmez.
  static bool typedMatches(String typed, String answer) {
    final t = _fold(typed);
    if (t.isEmpty) return false;
    return answer.split(RegExp(r'[/;|]')).map(_fold).where((x) => x.isNotEmpty).any((x) => x == t);
  }

  /// Bir sorunun doğrusu, çözümü ve kaynağı (öğrencinin gördüğü şık sırasıyla).
  Map<String, Object?> reveal(OnlineSeat seat, int m) {
    final q = items[m];
    final map = seat.choiceMaps[m];
    final want = m < exam.questions.length ? exam.questions[m].correct : const <int>{};
    return {
      'ok': isCorrect(seat, m),
      if (!q.open)
        'right': [
          for (var c = 0; c < q.choiceCount; c++)
            if (want.contains(map == null ? c : map[c])) c,
        ],
      if (q.answerText.trim().isNotEmpty) 'answer': q.answerText.trim(),
      if (q.solution.trim().isNotEmpty) 'solution': q.solution.trim(),
      if (q.solutionImage != null) 'solutionImage': q.solutionImage,
      if (q.source.isNotEmpty) 'source': q.source,
      if (q.quote.isNotEmpty) 'quote': q.quote,
      if (q.excerpt.isNotEmpty) 'excerpt': q.excerpt,
    };
  }

  /// Bir katılımcının yarışma puanı.
  RaceScore scoreOf(OnlineSeat seat) {
    var c = 0, w = 0, b = 0, g = 0;
    for (var m = 0; m < items.length; m++) {
      final ok = isCorrect(seat, m);
      if (ok == null) continue;
      g++;
      if (!seat.isAnswered(m)) {
        b++;
      } else if (ok) {
        c++;
      } else {
        w++;
      }
    }
    final from = [seat.joinedAt, startedAt].whereType<DateTime>().fold<DateTime?>(null, (a, x) => a == null || x.isAfter(a) ? x : a);
    final to = seat.submittedAt ?? now();
    final time = from == null || to.isBefore(from) ? Duration.zero : to.difference(from);
    return RaceScore(seat, c, w, b, g, time);
  }

  /// Sıralama: çok doğru önce; eşitlikte çok cevaplayan, sonra kısa süre.
  List<RaceScore> leaderboard() {
    final list = [for (final s in seats.values.where((s) => s.joined)) scoreOf(s)];
    list.sort((a, b) {
      var r = b.correct.compareTo(a.correct);
      if (r != 0) return r;
      r = (b.correct + b.wrong).compareTo(a.correct + a.wrong);
      if (r != 0) return r;
      r = a.time.compareTo(b.time);
      return r != 0 ? r : a.name.compareTo(b.name);
    });
    return list;
  }

  /// Öğrencinin gördüğü sıralama tablosu: ilk 10 ve kendi sırası.
  Map<String, Object?> board(OnlineSeat seat) {
    final list = leaderboard();
    final me = list.indexWhere((r) => identical(r.seat, seat));
    Map<String, Object?> row(int i) => {
      'rank': i + 1,
      'name': list[i].name,
      'av': _av(list[i].seat),
      'correct': list[i].correct,
      'answered': list[i].correct + list[i].wrong,
      'done': list[i].seat.submitted,
      if (i == me) 'me': true,
    };
    return {
      'top': [for (var i = 0; i < math.min(10, list.length); i++) row(i)],
      if (me >= 10) 'mine': row(me),
      'rank': me + 1,
      'total': list.length,
      'graded': items.where((q) => q.graded).length,
    };
  }

  /// Tarayıcının bildirdiği olay (ekrandan ayrılma, kopyalama…).
  OnlineReply event(String? token, String type, {int ms = 0, int? shown}) {
    final seat = seatByToken(token);
    if (seat == null) return const OnlineReply.fail('token');
    seat.lastSeen = now();
    if (type == 'ping') {
      _expire(seat);
      return OnlineReply.ok(_status(seat));
    }
    if (type == 'time' && shown != null && shown >= 0 && shown < seat.order.length && ms > 0) {
      final m = seat.order[shown];
      seat.timeMs[m] = (seat.timeMs[m] ?? 0) + math.min(ms, 3 * 3600 * 1000);
      return OnlineReply.ok(_status(seat));
    }
    if (!OnlineEvent.warningTypes.contains(type)) return const OnlineReply.fail('bad');
    if (seat.submitted || !started) return OnlineReply.ok(_status(seat));
    seat.warnings++;
    seat.events.add(OnlineEvent(now(), type, shown == null || shown >= seat.order.length ? '' : '${seat.order[shown] + 1}'));
    if (settings.warningLimit > 0 && seat.warnings >= settings.warningLimit && !seat.locked) {
      seat.locked = true;
      seat.events.add(OnlineEvent(now(), 'lock'));
    }
    notifyListeners();
    return OnlineReply.ok(_status(seat));
  }

  Map<String, Object?> _status(OnlineSeat s) => {
    'started': started,
    'ended': ended,
    'paused': paused,
    'pending': s.pending,
    'locked': s.locked,
    'warnings': s.warnings,
    'remaining': remainingFor(s),
    'submitted': s.submitted,
    if (settings.leaderboard && started) 'board': board(s),
  };

  /// Öğrenci teslim etti.
  OnlineReply submit(String? token) {
    final seat = seatByToken(token);
    if (seat == null) return const OnlineReply.fail('token');
    seat.lastSeen = now();
    if (!seat.submitted) _finish(seat, 'student');
    notifyListeners();
    return OnlineReply.ok({'result': _resultFor(seat)});
  }

  /// Öğretmen sınavı bitirir: girenlerin hepsi teslim edilmiş sayılır.
  void endAll() {
    for (final s in seats.values) {
      if (s.joined && !s.submitted) _finish(s, 'teacher');
    }
    endedAt = now();
    notifyListeners();
  }

  /// Öğretmen tek bir öğrencinin sınavını bitirir.
  void endOne(OnlineSeat s) {
    if (s.joined && !s.submitted) _finish(s, s.locked ? 'locked' : 'teacher');
    notifyListeners();
  }

  void _finish(OnlineSeat seat, String how) {
    seat.submittedAt = now();
    seat.how = how;
    seat.events.add(OnlineEvent(seat.submittedAt!, 'submit', how));
    onSubmitted?.call(seat);
  }

  Map<String, Object?>? _resultFor(OnlineSeat seat) {
    if (race) return _raceResult(seat);
    if (settings.result == OnlineResultView.none) return null;
    final r = Scorer.score(exam, toSheet(seat));
    String fmt(double v) => v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toStringAsFixed(2);
    return {
      'correct': r.correct,
      'wrong': r.wrong,
      'blank': r.blank,
      'net': fmt(r.net),
      'score': fmt(r.score),
      'max': fmt(exam.rule.maxScore),
      if (settings.result == OnlineResultView.scoreAndKey)
        'key': [
          for (var v = 0; v < seat.order.length; v++)
            () {
              final m = seat.order[v];
              final map = seat.choiceMaps[m];
              final q = exam.questions[m];
              final it = items[m];
              return {
                'n': v + 1,
                if (it.source.isNotEmpty) 'source': it.source,
                if (it.quote.isNotEmpty) 'quote': it.quote,
                if (it.solution.trim().isNotEmpty) 'solution': it.solution.trim(),
                'outcome': r.outcomes[m].name,
                'correct': [
                  for (var c = 0; c < items[m].choiceCount; c++)
                    if (q.correct.contains(map == null ? c : map[c])) c,
                ],
              };
            }(),
        ],
    };
  }

  /// Yarışmada teslim edenin sonucu: doğru/yanlış/boş, sırası ve her
  /// sorunun doğrusu, çözümü ve kaynağı.
  Map<String, Object?> _raceResult(OnlineSeat seat) {
    final sc = scoreOf(seat);
    final list = leaderboard();
    return {
      'race': true,
      'correct': sc.correct,
      'wrong': sc.wrong,
      'blank': sc.blank,
      'graded': sc.graded,
      'percent': sc.percent,
      'seconds': sc.time.inSeconds,
      'rank': list.indexWhere((r) => identical(r.seat, seat)) + 1,
      'total': list.length,
      if (settings.result == OnlineResultView.scoreAndKey)
        'review': [
          for (var v = 0; v < seat.order.length; v++) {'n': v + 1, ...reveal(seat, seat.order[v])},
        ],
    };
  }

  /// Öğrencinin cevaplarını, bugünkü kâğıtlar gibi A sırasında bir kâğıda çevirir.
  Sheet toSheet(OnlineSeat seat) {
    final answers = [
      for (var i = 0; i < exam.questions.length; i++)
        () {
          final a = seat.answers[i] ?? const <int>{};
          if (a.isEmpty) return const Answer(MarkState.blank, {}, confirmed: true);
          return Answer(a.length > 1 ? MarkState.multiple : MarkState.filled, {...a}, confirmed: true);
        }(),
    ];
    final at = seat.submittedAt ?? now();
    return Sheet(
      examId: exam.id,
      studentId: seat.student.id,
      answers: answers,
      screen: ScreenInfo(
        started: seat.joinedAt ?? at,
        submitted: at,
        warnings: seat.events.where((e) => e.isWarning).length,
        changes: seat.changes,
        seconds: [for (var i = 0; i < exam.questions.length; i++) ((seat.timeMs[i] ?? 0) / 1000).round()],
        how: seat.how ?? 'student',
        log: [for (final e in seat.events.where((e) => e.type != 'answer')) e.encode()],
      ),
    );
  }
}
