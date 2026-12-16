import 'progress.dart' show dayKey;

/// Güvenlik ve askerî bölüm verileri: fiziki yeterlilik kayıtları, mülakat
/// provası puanları, nöbet düzeni ve kişisel terfi/kurs/başvuru tarihleri.
/// Hesap gerekmez; [Progress] ile aynı JSON dosyasında cihazda saklanır.
class SecurityData {
  /// Kişisel hedef süreler (saniye): tür → süre. Resmî değer verilmez; kullanıcı
  /// güncel kılavuzdaki şartı kendisi girer.
  final Map<String, int> targets = {};

  /// Kronometre kayıtları (en yeni sonda).
  final List<FitnessLog> logs = [];

  /// Mülakat provası öz değerlendirmeleri (en yeni sonda).
  final List<InterviewRating> ratings = [];

  /// Nöbet düzeni: [ShiftPattern.all] kimliklerinden biri; boşsa girilmemiş.
  String shift = '';

  /// Düzenin başladığı ilk nöbetin başlangıcı (ISO tarih-saat).
  String shiftStart = '';

  /// Özel düzende izinli haftanın günleri (1 = pazartesi … 7 = pazar).
  final Set<int> customOff = {};

  /// Kişisel terfi, kurs, başvuru ve sınav tarihleri.
  final List<PersonalDate> dates = [];

  bool get isEmpty => targets.isEmpty && logs.isEmpty && ratings.isEmpty && shift.isEmpty && dates.isEmpty;

  Map<String, Object> toJson() => {
        'tg': targets,
        'lg': [for (final l in logs) l.toJson()],
        'rt': [for (final r in ratings) r.toJson()],
        'sh': shift,
        'ss': shiftStart,
        'co': customOff.toList()..sort(),
        'dt': [for (final d in dates) d.toJson()],
      };

  void fromJson(Map? m) {
    targets.clear();
    logs.clear();
    ratings.clear();
    customOff.clear();
    dates.clear();
    shift = '';
    shiftStart = '';
    if (m == null) return;
    for (final e in ((m['tg'] as Map?) ?? const {}).entries) {
      final v = e.value;
      if (v is num) targets['${e.key}'] = v.toInt();
    }
    for (final x in (m['lg'] as List?) ?? const []) {
      if (x is Map) logs.add(FitnessLog.fromJson(x));
    }
    for (final x in (m['rt'] as List?) ?? const []) {
      if (x is Map) ratings.add(InterviewRating.fromJson(x));
    }
    shift = '${m['sh'] ?? ''}';
    shiftStart = '${m['ss'] ?? ''}';
    for (final x in (m['co'] as List?) ?? const []) {
      if (x is num && x >= 1 && x <= 7) customOff.add(x.toInt());
    }
    for (final x in (m['dt'] as List?) ?? const []) {
      if (x is Map) dates.add(PersonalDate.fromJson(x));
    }
  }
}

/// Kronometre kaydı: tür (parkur, koşu...), süre ve tur süreleri.
class FitnessLog {
  final DateTime date;
  final String kind;
  final int ms;
  final List<int> laps;
  const FitnessLog({required this.date, required this.kind, required this.ms, this.laps = const []});

  Map<String, Object> toJson() => {'d': date.toIso8601String(), 'k': kind, 'ms': ms, if (laps.isNotEmpty) 'l': laps};

  factory FitnessLog.fromJson(Map m) => FitnessLog(
        date: DateTime.tryParse('${m['d']}') ?? DateTime.now(),
        kind: '${m['k'] ?? 'parkur'}',
        ms: (m['ms'] as num?)?.toInt() ?? 0,
        laps: [for (final v in (m['l'] as List?) ?? const []) if (v is num) v.toInt()],
      );
}

/// Mülakat sorusuna verilen 1–5 öz puan.
class InterviewRating {
  final DateTime date;
  final String questionId;
  final int score;
  final int seconds;
  const InterviewRating({required this.date, required this.questionId, required this.score, this.seconds = 0});

  Map<String, Object> toJson() => {'d': date.toIso8601String(), 'q': questionId, 's': score, 't': seconds};

  factory InterviewRating.fromJson(Map m) => InterviewRating(
        date: DateTime.tryParse('${m['d']}') ?? DateTime.now(),
        questionId: '${m['q']}',
        score: ((m['s'] as num?)?.toInt() ?? 3).clamp(1, 5),
        seconds: (m['t'] as num?)?.toInt() ?? 0,
      );
}

/// Kişisel tarih: terfi, kurs, başvuru, sınav ya da diğer.
class PersonalDate {
  final String id;
  final String title;
  final String kind; // terfi | kurs | basvuru | sinav | diger
  final DateTime date;
  const PersonalDate({required this.id, required this.title, required this.kind, required this.date});

  Map<String, Object> toJson() => {'i': id, 't': title, 'k': kind, 'd': dayKey(date)};

  factory PersonalDate.fromJson(Map m) => PersonalDate(
        id: '${m['i'] ?? m['t']}',
        title: '${m['t'] ?? ''}',
        kind: '${m['k'] ?? 'diger'}',
        date: DateTime.tryParse('${m['d']}') ?? DateTime.now(),
      );
}

// =============================================================================
// Nöbet / vardiya

/// Tekrarlanan nöbet düzeni: sırayla görev ve dinlenme blokları (saat).
class ShiftPattern {
  final String id;
  final String name;

  /// (saat, görevde mi) blokları; düzen bunların tekrarıdır. Özel düzende boş.
  final List<(int, bool)> blocks;
  const ShiftPattern(this.id, this.name, this.blocks);

  int get cycleHours => blocks.fold(0, (a, b) => a + b.$1);

  static const all = [
    ShiftPattern('12/24', '12/24 (12 saat görev, 24 saat dinlenme)', [(12, true), (24, false)]),
    ShiftPattern('12/36', '12/36 (12 saat görev, 36 saat dinlenme)', [(12, true), (36, false)]),
    ShiftPattern('24/48', '24/48 (24 saat nöbet, 48 saat dinlenme)', [(24, true), (48, false)]),
    ShiftPattern('24/72', '24/72 (24 saat nöbet, 72 saat dinlenme)', [(24, true), (72, false)]),
    // 2 gündüz (08–20), 2 gece (20–08), 2 gün izin: 6 günlük döngü.
    ShiftPattern('gunduz_gece', '2 gündüz, 2 gece, 2 izin', [(12, true), (12, false), (12, true), (24, false), (12, true), (12, false), (12, true), (48, false)]),
    ShiftPattern('mesai', 'Gündüz mesaisi (hafta içi 08–17)', []),
    ShiftPattern('ozel', 'Özel: izinli günlerimi seçeceğim', []),
  ];

  static ShiftPattern? byId(String id) {
    for (final s in all) {
      if (s.id == id) return s;
    }
    return null;
  }
}

/// Bir gün için çalışma önerisi.
class StudySlot {
  final DateTime day;

  /// Uyanık saatlerde (09–22) hiç görev yoksa izinli gün.
  final bool offDuty;

  /// Önerilen başlangıç; uygun boşluk yoksa null (yalnız 5 dakikalık mini test).
  final DateTime? start;
  final int minutes;
  const StudySlot({required this.day, required this.offDuty, this.start, this.minutes = 0});
}

class ShiftPlanner {
  ShiftPlanner._();

  static const _wakeFrom = 9, _wakeTo = 22;

  /// [from] gününden başlayarak [days] gün için çalışma önerileri.
  /// Uzun nöbetten (12 saat ve üzeri) sonra dinlenme payı bırakılır: nöbet
  /// süresinin üçte biri (en çok 8 saat).
  static List<StudySlot> plan(SecurityData d, DateTime from, {int days = 7}) {
    final p = ShiftPattern.byId(d.shift);
    final start = DateTime(from.year, from.month, from.day);
    if (p == null) return const [];
    final out = <StudySlot>[];
    for (var i = 0; i < days; i++) {
      final day = DateTime(start.year, start.month, start.day + i);
      if (p.blocks.isEmpty) {
        final off = p.id == 'mesai' ? day.weekday >= 6 : d.customOff.contains(day.weekday);
        out.add(off
            ? StudySlot(day: day, offDuty: true, start: DateTime(day.year, day.month, day.day, 10), minutes: 120)
            : StudySlot(day: day, offDuty: false, start: DateTime(day.year, day.month, day.day, p.id == 'mesai' ? 19 : 20), minutes: 30));
        continue;
      }
      out.add(_slotFor(p, d, day));
    }
    return out;
  }

  static DateTime _anchor(SecurityData d) {
    final a = DateTime.tryParse(d.shiftStart);
    if (a != null) return a;
    final n = DateTime.now();
    return DateTime(n.year, n.month, n.day, 8);
  }

  /// [t] anında görevde ya da nöbet sonrası dinlenmede mi.
  static bool _busy(ShiftPattern p, DateTime anchor, DateTime t) {
    final cycle = p.cycleHours * 60;
    var m = t.difference(anchor).inMinutes % cycle;
    if (m < 0) m += cycle;
    // Döngüyü iki tur gezerek bir önceki görevin dinlenme payını da hesaba kat.
    var pos = 0;
    var lastDutyEnd = -1 << 30, lastDutyLen = 0;
    for (var round = 0; round < 2; round++) {
      for (final (h, on) in p.blocks) {
        final from = pos, to = pos + h * 60;
        final target = m + cycle;
        if (round == 1 && target >= from && target < to) {
          if (on) return true;
          final rest = lastDutyLen >= 12 * 60 ? (lastDutyLen ~/ 3).clamp(0, 8 * 60) : 0;
          return target < lastDutyEnd + rest;
        }
        if (on) {
          lastDutyEnd = to;
          lastDutyLen = h * 60;
        }
        pos = to;
      }
    }
    return false;
  }

  static StudySlot _slotFor(ShiftPattern p, SecurityData d, DateTime day) {
    final anchor = _anchor(d);
    // Uyanık saatlerdeki 15 dakikalık dilimlerde en uzun boş blok.
    var bestStart = -1, bestLen = 0, curStart = -1, curLen = 0, busyAny = false;
    for (var q = _wakeFrom * 4; q < _wakeTo * 4; q++) {
      final t = DateTime(day.year, day.month, day.day, 0, q * 15);
      if (_busy(p, anchor, t)) {
        busyAny = true;
        curStart = -1;
        curLen = 0;
        continue;
      }
      if (curStart < 0) curStart = q;
      curLen++;
      if (curLen > bestLen) {
        bestLen = curLen;
        bestStart = curStart;
      }
    }
    final freeMin = bestLen * 15;
    if (freeMin < 45) return StudySlot(day: day, offDuty: false);
    final minutes = !busyAny ? 120 : (freeMin >= 180 ? 90 : (freeMin >= 90 ? 45 : 30));
    // Boş bloğun başına değil, 30 dk sonrasına öner (hazırlık payı).
    final offset = freeMin >= minutes + 30 ? 30 : 0;
    final s = DateTime(day.year, day.month, day.day, 0, bestStart * 15 + offset);
    return StudySlot(day: day, offDuty: !busyAny, start: s, minutes: minutes);
  }
}

// =============================================================================
// Fiziki yeterlilik: haftalık şablon (resmî değer içermez)

class TrainingDay {
  final String focus; // dayanıklılık, kuvvet, sürat, esneklik, dinlenme
  final String title;
  final String detail;
  const TrainingDay(this.focus, this.title, this.detail);
}

const weeklyTraining = [
  TrainingDay('dayaniklilik', 'Pazartesi · Dayanıklılık', '10 dk ısınma, 25–40 dk rahat tempolu koşu, 5 dk soğuma ve esneme.'),
  TrainingDay('kuvvet', 'Salı · Kuvvet', 'Şınav, mekik, barfiks (ya da destekli), squat, plank: 3–4 set, setler arası 60–90 sn.'),
  TrainingDay('surat', 'Çarşamba · Sürat ve çeviklik', 'Isınmadan sonra 6–8 × kısa sprint, mekik koşusu ve yön değiştirme drilleri; tam dinlenerek.'),
  TrainingDay('esneklik', 'Perşembe · Esneklik ve toparlanma', '20–30 dk mobilite, esneme, hafif yürüyüş; ağrıyan bölgeyi zorlama.'),
  TrainingDay('surat', 'Cuma · Parkur tekniği', 'Parkur istasyonlarını tek tek çalış, sonra 2–3 tam deneme; süreni kronometreyle kaydet.'),
  TrainingDay('dayaniklilik', 'Cumartesi · Uzun koşu', 'Konuşabileceğin tempoda 40–60 dk koşu ya da tempolu yürüyüş.'),
  TrainingDay('dinlenme', 'Pazar · Dinlenme', 'Tam dinlenme; uyku, su ve beslenmeye dikkat.'),
];

// =============================================================================
// Mülakat soru bankası (özgün; resmî mülakat soruları değildir)

class InterviewQuestion {
  final String id;
  final String group;
  final String text;
  const InterviewQuestion(this.id, this.group, this.text);
}

const interviewGroups = [
  'kendini',
  'motivasyon',
  'etik',
  'ekip',
  'stres',
  'kurum',
  'olay',
];

const interviewQuestions = [
  // Kendini tanıtma
  InterviewQuestion('k1', 'kendini', 'Kendinizi kısaca tanıtır mısınız?'),
  InterviewQuestion('k2', 'kendini', 'Sizi en iyi anlatan üç özellik nedir? Birer örnek verin.'),
  InterviewQuestion('k3', 'kendini', 'Geliştirmeniz gereken bir yönünüz nedir, bunun için ne yapıyorsunuz?'),
  InterviewQuestion('k4', 'kendini', 'Boş zamanlarınızı nasıl değerlendiriyorsunuz?'),
  InterviewQuestion('k5', 'kendini', 'Eğitim hayatınızda sizi en çok zorlayan durum neydi, nasıl aştınız?'),
  InterviewQuestion('k6', 'kendini', 'Ailenizin ya da çevrenizin bu mesleği seçmenize bakışı nasıl?'),
  InterviewQuestion('k7', 'kendini', 'Son bir yılda kendinize kattığınız yeni bir beceri nedir?'),
  InterviewQuestion('k8', 'kendini', 'Beş yıl sonra kendinizi nerede görüyorsunuz?'),
  // Meslek motivasyonu
  InterviewQuestion('m1', 'motivasyon', 'Neden bu mesleği seçtiniz?'),
  InterviewQuestion('m2', 'motivasyon', 'Bu kurumun görevleri hakkında neler biliyorsunuz?'),
  InterviewQuestion('m3', 'motivasyon', 'Mesleğin zorlukları nelerdir ve bunlara nasıl hazırlanıyorsunuz?'),
  InterviewQuestion('m4', 'motivasyon', 'Ülkenin herhangi bir yerinde görev yapmaya hazır mısınız? Neden?'),
  InterviewQuestion('m5', 'motivasyon', 'Üniformanın size yüklediği sorumluluk sizce nedir?'),
  InterviewQuestion('m6', 'motivasyon', 'Bu meslekte örnek aldığınız biri var mı? Neden?'),
  InterviewQuestion('m7', 'motivasyon', 'Göreve başladığınızda ilk yılda neleri başarmak istersiniz?'),
  InterviewQuestion('m8', 'motivasyon', 'Kazanamazsanız bir sonraki adımınız ne olur?'),
  // Etik ve durum
  InterviewQuestion('e1', 'etik', 'Bir arkadaşınızın kurallara aykırı davrandığını görseniz ne yaparsınız?'),
  InterviewQuestion('e2', 'etik', 'Size görevle ilgili bir hediye teklif edilse nasıl davranırsınız?'),
  InterviewQuestion('e3', 'etik', 'Amirinizden hukuka aykırı olduğunu düşündüğünüz bir emir alsanız ne yaparsınız?'),
  InterviewQuestion('e4', 'etik', 'Görevde bir yakınınızla ilgili bir olaya müdahale etmeniz gerekirse nasıl davranırsınız?'),
  InterviewQuestion('e5', 'etik', 'Kalabalık bir ortamda gerginlik çıktığında ilk olarak ne yaparsınız?'),
  InterviewQuestion('e6', 'etik', 'Sosyal medyada görevinizle ilgili paylaşım yaparken nelere dikkat edersiniz?'),
  InterviewQuestion('e7', 'etik', 'Kayıp bir çocuk ihbarı aldığınızda hangi adımları izlersiniz?'),
  InterviewQuestion('e8', 'etik', 'Hatalı bir işlem yaptığınızı fark etseniz ne yaparsınız?'),
  // Ekip çalışması
  InterviewQuestion('t1', 'ekip', 'Bir ekipte çalıştığınız ve sonucu başarılı olan bir deneyiminizi anlatın.'),
  InterviewQuestion('t2', 'ekip', 'Ekip arkadaşınızla anlaşmazlığa düştüğünüzde nasıl çözersiniz?'),
  InterviewQuestion('t3', 'ekip', 'Ekipte üzerine düşeni yapmayan biri olursa ne yaparsınız?'),
  InterviewQuestion('t4', 'ekip', 'Liderlik ettiğiniz bir durumu anlatır mısınız?'),
  InterviewQuestion('t5', 'ekip', 'Emir komuta zinciri içinde çalışmak sizin için ne ifade ediyor?'),
  InterviewQuestion('t6', 'ekip', 'Farklı kültürlerden insanlarla birlikte çalıştığınız bir deneyim var mı?'),
  InterviewQuestion('t7', 'ekip', 'Ekipte yeni olan birine nasıl destek olursunuz?'),
  InterviewQuestion('t8', 'ekip', 'Başarıyı ekiple nasıl paylaşırsınız?'),
  // Stres yönetimi
  InterviewQuestion('s1', 'stres', 'Baskı altında karar vermeniz gereken bir anı anlatın.'),
  InterviewQuestion('s2', 'stres', 'Uzun ve yorucu bir nöbetten sonra dikkatinizi nasıl toplarsınız?'),
  InterviewQuestion('s3', 'stres', 'Eleştirildiğinizde nasıl tepki verirsiniz?'),
  InterviewQuestion('s4', 'stres', 'Stresle başa çıkmak için kullandığınız yöntemler nelerdir?'),
  InterviewQuestion('s5', 'stres', 'Aynı anda birden çok acil iş çıkarsa önceliği nasıl belirlersiniz?'),
  InterviewQuestion('s6', 'stres', 'Ailenizden uzakta, zor koşullarda görev yapmaya nasıl hazırlanırsınız?'),
  InterviewQuestion('s7', 'stres', 'Başarısız olduğunuz bir durumdan ne öğrendiniz?'),
  InterviewQuestion('s8', 'stres', 'Şu an bu mülakatta heyecanınızı nasıl yönetiyorsunuz?'),
  // Kurum ve mevzuat bilgisi (kolluk)
  InterviewQuestion('u1', 'kurum', 'Başvurduğunuz kurumun görev ve yetki alanını kısaca anlatır mısınız?'),
  InterviewQuestion('u2', 'kurum', 'Polis ile jandarmanın görev bölgesi nasıl ayrılır?'),
  InterviewQuestion('u3', 'kurum', 'Önleme araması ile adli arama arasındaki farkı nasıl açıklarsınız?'),
  InterviewQuestion('u4', 'kurum', 'Yakalanan bir kişiye hangi hakları hatırlatılmalıdır?'),
  InterviewQuestion('u5', 'kurum', 'Zor kullanma yetkisinin sınırlarını belirleyen ilkeler nelerdir?'),
  InterviewQuestion('u6', 'kurum', 'Kolluk personeli için hangi davranışlar disiplin suçu oluşturabilir? Örnek verin.'),
  InterviewQuestion('u7', 'kurum', 'Kolluk görevlisinin sosyal medya kullanırken nelere dikkat etmesi gerekir?'),
  InterviewQuestion('u8', 'kurum', 'Kişisel verilerin korunması kolluk işlerinde neden önemlidir?'),
  InterviewQuestion('u9', 'kurum', 'Kurumunuzun son yıllarda öne çıkan bir çalışmasını anlatır mısınız?'),
  InterviewQuestion('u10', 'kurum', 'Hiyerarşi ve emir-komuta zinciri sizin için ne anlam ifade ediyor?'),
  // Olay ve durum soruları (kolluk)
  InterviewQuestion('o1', 'olay', 'Devriyede yakın bir akrabanızı trafik kuralını ihlal ederken görseniz ne yaparsınız?'),
  InterviewQuestion('o2', 'olay', 'Amirinizin hukuka açıkça aykırı bir emir verdiğini düşünürseniz nasıl davranırsınız?'),
  InterviewQuestion('o3', 'olay', 'Bir vatandaş size hediye ya da para teklif ederse ne yaparsınız?'),
  InterviewQuestion('o4', 'olay', 'Bir ekip arkadaşınızın görevi kötüye kullandığını fark etseniz ne yaparsınız?'),
  InterviewQuestion('o5', 'olay', 'Kalabalık bir kavgaya tek başınıza ilk ulaşan siz olsanız ilk adımlarınız neler olur?'),
  InterviewQuestion('o6', 'olay', 'Aile içi şiddet ihbarına gittiğinizde mağdur şikâyetçi olmadığını söylerse ne yaparsınız?'),
  InterviewQuestion('o7', 'olay', 'Kayıp bir çocuk ihbarı aldığınızda ilk dakikalarda neler yaparsınız?'),
  InterviewQuestion('o8', 'olay', 'Size hakaret eden ve kameraya kayıt alan bir kişiye nasıl yaklaşırsınız?'),
  InterviewQuestion('o9', 'olay', 'Trafik kazasında yaralı varsa olay yerinde öncelik sıranız nedir?'),
  InterviewQuestion('o10', 'olay', 'Dil bilmeyen yabancı bir kişi yardım istediğinde nasıl iletişim kurarsınız?'),
];

InterviewQuestion? interviewQuestion(String id) {
  for (final q in interviewQuestions) {
    if (q.id == id) return q;
  }
  return null;
}
