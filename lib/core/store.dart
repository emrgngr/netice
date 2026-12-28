import 'rank_order.dart';
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

import 'fonts.dart';

import '../omr/form_code.dart';
import '../omr/form_layout.dart';
import '../omr/omr_reader.dart';
import '../omr/sheet_reader.dart';
import '../omr/template.dart';
import 'device_limit.dart';
import 'doc_badges.dart';
import 'grade_scale.dart';
import 'json_io.dart';
import 'license.dart';
import 'referral.dart';
import 'report.dart';
import 'models.dart';
import 'scoring.dart';
import '../l10n/l10n.dart';

/// Uygulamanın tüm verisi. İlk sürümde cihazda tek bir JSON dosyasında
/// tutulur (internet gerekmez). Sonraki adım: şifreli SQLite + eşitleme.
/// Geri yüklenen yedekteki kayıt sayıları.
class BackupSummary {
  final int students, exams, sheets;
  const BackupSummary(this.students, this.exams, this.sheets);
}

class AppStore extends ChangeNotifier {
  final List<Student> students = [];
  final List<Exam> exams = [];
  final List<Sheet> sheets = [];

  /// Okunamayan cevap kâğıtları (görüntüsüyle), en yenisi sonda.
  final List<UnreadScan> unreadScans = [];

  /// Başka firma formları için şablonlar.
  final List<FormTemplate> templates = [];

  /// Okul ve öğretmen bilgileri (rapor başlıkları için).
  SchoolInfo school = const SchoolInfo();

  /// Seçilen not sistemi; boşsa uygulama dilininki.
  GradeScale? gradeScale;

  /// İlk açılış rehberi gösterildi mi?
  bool onboardingDone = false;

  /// Öğretmenin verdiği yıldız (0: henüz vermedi) ve otomatik sorulup sorulmadığı.
  int rating = 0;

  /// Google hesabı (yalnızca ad ve e-posta; parola veya anahtar saklanmaz).
  String? googleEmail;

  /// Uygulama dili (null = cihazın dili).
  String? language;
  String? googleName;

  /// Google Drive'a son yedek zamanı ve otomatik bulut yedeği açık mı.
  DateTime? lastCloudBackup;
  bool cloudAuto = true;

  /// Cihazlar arası eşitleme (Google Drive üzerinden) açık mı, son eşitleme
  /// zamanı ve son eşitlemede anlaşılan kayıt parmak izleri (bkz.
  /// sync_merge.dart). Bunlar cihaza aittir; yedekten geri yüklenmez.
  bool syncEnabled = false;
  DateTime? lastSync;
  final Map<String, String> syncBase = {};

  /// Veri değiştiğinde eşitlemeyi tetikler (CloudService bağlar).
  void Function()? onSyncDue;
  Timer? _syncTimer;

  /// Google Classroom'a aktarılan sınavlar: sınav → {course, courseWork,
  /// courseName}. Aynı sınav yeniden gönderilince aynı ödev güncellenir.
  final Map<String, Map<String, String>> classroomLinks = {};

  /// Açılış animasyonunda melodi çalsın mı.
  bool splashSound = true;

  /// Kâğıt okununca kısa onay melodisi.
  bool scanSound = true;

  /// Okuma melodisi: 'kristal', 'marimba' veya 'yumusak'.
  String scanMelody = 'kristal';

  /// Okunamayan kâğıt / tespit edilemeyen öğrenci (kırmızı X) uyarı sesi.
  bool errorSound = true;
  /// Masaüstünde öğrenci listelerinin görünümü: yan yana kartlar (yatay) ya da alt alta liste (dikey).
  bool studentGrid = true;
  /// Kütüphane > Sorular görünümü: tam (soru, şıklar, doğru cevap) ya da kısa liste.
  bool bankCompact = false;

  /// Masaüstü sınav listesinin düzeni: 'list' (tarih sırası), 'class' (sınıf sınıf), 'subject' (ders ders).
  String examGrouping = 'list';

  /// Ana sayfadaki "Son sınavlar": 'all' (hepsi tek tek), 'class' (sınıf kartları, içine girince dersler)
  /// ya da 'subject' (ders kartları, içine girince şubeler).
  String homeExamView = 'all';

  /// Ana sayfa "Son sınavlar" tercihleri: sıralama, durum, zaman aralığı, gösterilecek sayı.
  /// Sıralama: newest, oldest, name, class, avgHigh, avgLow, review, progress.
  String homeExamSort = 'newest';
  /// Durum: any, results, empty, review, incomplete, complete.
  String homeExamStatus = 'any';
  /// Zaman: any, today, week, month, quarter, year.
  String homeExamPeriod = 'any';
  /// İlk açılışta gösterilen kart sayısı (0 = hepsi).
  int homeExamLimit = 12;

  /// Uyarı sesi: 'alcalan', 'cift' veya 'tok'.
  String errorMelody = 'alcalan';

  /// Kâğıt okununca (ya da okunamayınca) telefon titresin mi.
  bool scanVibrate = true;

  /// Belgelerin altındaki mağaza rozetleri ve karekod (Ayarlar > Belgeler).
  /// Ücretsiz sürümde rozetler kapatılamaz; Pro'da kapatılabilir.
  DocBadgePrefs docBadges = const DocBadgePrefs();

  /// Raporların kullandığı etkin ayar (Pro değilse rozetler hep açık).
  DocBadgePrefs get docBadgesEffective => adFree ? docBadges : docBadges.forFree();

  /// Pro durumu değişince belgeler hemen doğru ayarı kullansın.
  @override
  void notifyListeners() {
    DocBadgePrefs.current = docBadgesEffective;
    super.notifyListeners();
  }

  void setDocBadges(DocBadgePrefs v) {
    docBadges = v;
    _changed();
  }

  /// Birden çok sınıfa verilen (ortak) sınavda "Okut" tuşu: 'ask' (her
  /// seferinde sor), 'all' (tüm sınıflar toplu) ya da 'single' (yalnız açık sınıf).
  String bulkScanMode = 'ask';

  /// Toplu okumada formdaki sınav kodu sınıfı belirlesin mi (formlar her
  /// sınıf için ayrı yazdırıldıysa). Kapalıyken sınıf öğrenci numarasından bulunur.
  bool bulkTrustCode = false;

  /// Görünüm: 'auto' (saate göre: gündüz açık, gece koyu), 'system' (cihazın
  /// koyu tema ayarına göre), 'light' (hep gündüz) veya 'dark' (hep gece).
  String themeMode = 'auto';

  /// Otomatik görünümde gündüzün ve gecenin başladığı saat (0–23).
  int dayStartHour = 7;
  int nightStartHour = 19;

  /// Veli mesajı şablonu (boşsa hazır mesaj). Yer tutucular: {student},
  /// {exam}, {date}, {score}, {max}, {mean}, {correct}, {wrong}, {blank},
  /// {topics}, {teacher}, {school}, {class}.
  String parentTemplate = '';

  /// Velilere toplu gönderimde varsayılan yol (ParentChannel adı; 'auto').
  String parentChannel = 'auto';

  /// Velilere toplu gönderimde uygulamaya dönünce sıradakini kendiliğinden aç.
  bool parentAutoNext = true;

  /// Uygulama ekranlarının yazı tipi (AppFont anahtarı) ve yazı boyutu oranı.
  String uiFont = 'netice';
  double uiTextScale = 1.0;

  /// Günlük otomatik yedek alındığında çağrılır (bulut yedeği için).
  Future<void> Function()? onDailyBackup;
  bool ratePrompted = false;

  /// Netice Pro: son doğrulanan abonelik ve zamanı. Doğrulama 40 gün
  /// geçerlidir (çevrimdışı kullanım kesilmesin).
  String? proProduct;
  DateTime? proConfirmedAt;
  static const proGrace = Duration(days: 40);

  /// Bilgisayar sürümünde Pro özellikleri şimdilik açık.
  /// Pro yalnız geliştirme ortamında (Linux, testler) kendiliğinden açıktır.
  /// Windows ve Mac'te de telefondaki gibi 30 gün deneme, sonra Pro gerekir
  /// (Mac: App Store aboneliği, Windows: lisans kodu).
  static bool proFreeOnThisPlatform = Platform.isLinux;

  /// Mağaza ekran görüntülerinde "örnek veriler" uyarısını gizlemek için.
  static bool showDemoNotice = true;

  /// Ücretsiz deneme: 30 gün boyunca tüm Pro özellikleri açık (kart gerekmez).
  /// Süre ilk gerçek sınavla başlar; o güne kadar da Pro açıktır. Hiç sınav
  /// eklenmezse kurulumdan [trialWait] sonra kendiliğinden başlar.
  static const trialLength = Duration(days: 30);
  static const trialWait = Duration(days: 30);

  /// Deneme bitmeden kaç gün önce hatırlatma kartı çıkar.
  static const trialNoticeDays = 3;

  /// Bitiş ekranı bu süre içindeki ilk açılışta gösterilir; aylar önce bitmiş
  /// denemeler (eski sürümler) için gösterilmez.
  static const trialEndedNotice = Duration(days: 30);

  /// Programın bu cihazda ilk açıldığı an.
  DateTime? installedAt;

  /// İlk gerçek sınavın eklendiği an (eski sürümlerde kurulum anı).
  DateTime? trialStart;

  /// Süre henüz işlemiyor: ilk gerçek sınav bekleniyor.
  bool get trialWaiting => _trialBegan == null && installedAt != null;

  DateTime? get _trialBegan {
    if (trialStart != null || installedAt == null) return trialStart;
    final latest = installedAt!.add(trialWait);
    return DateTime.now().isBefore(latest) ? null : latest;
  }

  DateTime? get trialEnd => _trialBegan?.add(trialLength);
  bool get inTrial => trialWaiting || (trialEnd != null && DateTime.now().isBefore(trialEnd!));
  int get trialDaysLeft => trialWaiting
      ? trialLength.inDays
      : !inTrial
          ? 0
          : (trialEnd!.difference(DateTime.now()).inHours / 24).ceil();

  /// Gerçek (örnek olmayan) sınavlar ve onlardan okunan kâğıtlar.
  int get realExamCount => exams.where((e) => !_isDemoExam(e.id)).length;
  int get realSheetCount => sheets.where((s) => !_isDemoExam(s.examId)).length;
  int get realStudentCount => students.where((s) => !_isDemoStudent(s.id)).length;

  void _startTrialIfDue() {
    if (trialStart == null && installedAt != null && realExamCount > 0) trialStart = _trialBegan ?? DateTime.now();
  }

  /// Denemede açılan Pro özellikleri ([ProFeature] adları), bitiş özeti için.
  final List<String> trialUsed = [];
  void noteTrialUse(String feature) {
    if (!inTrial || adFree || trialUsed.contains(feature)) return;
    trialUsed.add(feature);
    _changed();
  }

  /// Görülen deneme bildirimi: 0 yok, 1 "bitiyor" kartı, 2 "bitti" ekranı.
  int trialNoticeSeen = 0;

  /// Ana ekranda "deneme bitiyor" kartı gösterilsin mi?
  bool get trialEndingSoon =>
      trialEnd != null && !adFree && !proFreeOnThisPlatform && inTrial && trialDaysLeft <= trialNoticeDays && trialNoticeSeen < 1;

  /// Deneme bitti, Pro alınmadı ve bitiş ekranı henüz gösterilmedi.
  bool get trialEndDue {
    final end = trialEnd;
    if (end == null || adFree || proFreeOnThisPlatform || inTrial || trialNoticeSeen >= 2) return false;
    return DateTime.now().difference(end) < trialEndedNotice;
  }

  void dismissTrialNotice() {
    trialNoticeSeen = 1;
    _changed();
  }

  void markTrialEndSeen() {
    trialNoticeSeen = 2;
    _changed();
  }

  /// Sınav dönemi paketi (3 ay, tek seferlik) bu tarihe kadar geçerli.
  DateTime? termPassUntil;
  bool get hasTermPass => termPassUntil != null && DateTime.now().isBefore(termPassUntil!);

  /// Sınav dönemi paketi alındı: süre bugünden ya da kalan süreden 90 gün uzar.
  void addTermPass(DateTime now, [Duration length = const Duration(days: 90)]) {
    final from = termPassUntil != null && termPassUntil!.isAfter(now) ? termPassUntil! : now;
    termPassUntil = from.add(length);
    _changed();
  }

  /// Arkadaşını davet et: bu cihazın davet kodu (ilk istendiğinde üretilir).
  String? inviteCode;

  /// Arkadaşın davet kodu girildiyse (Pro ekranında %15 indirim gösterilir).
  String? appliedInvite;

  /// İndirimli abonelik alındıktan sonra davet edene gönderilecek teşekkür kodu.
  String? thanksCode;

  /// Kullanılmış teşekkür kodlarının arkadaş kimlikleri (her biri bir kez).
  final List<String> redeemedThanks = [];

  /// Davet ödülüyle kazanılan Pro bu tarihe kadar geçerli.
  DateTime? bonusProUntil;
  bool get hasBonusPro => bonusProUntil != null && DateTime.now().isBefore(bonusProUntil!);

  String get myInviteCode {
    if (inviteCode == null) {
      inviteCode = Referral.newInviteCode();
      // Kod sayfa çizilirken üretilir: dinleyicilere çizim bittikten sonra
      // haber verilir (çizim sırasında haber vermek hata veriyordu).
      scheduleMicrotask(_changed);
    }
    return inviteCode!;
  }

  /// Arkadaşın davet kodunu uygular. Hata varsa açıklamasını döndürür.
  String? applyInvite(String raw) {
    if (!Referral.isValidInvite(raw)) return tr('Davet kodu geçersiz. Kodu kontrol edip yeniden yazın.');
    final code = Referral.format(raw);
    if (code == myInviteCode) return tr('Kendi davet kodunuzu kullanamazsınız.');
    appliedInvite = code;
    _changed();
    return null;
  }

  void clearInvite() {
    appliedInvite = null;
    _changed();
  }

  /// İndirimli yıllık abonelik alındı: davet edene teşekkür kodu üret.
  void onInvitePurchase() {
    final inv = appliedInvite;
    if (inv == null || thanksCode != null) return;
    thanksCode = Referral.thanksCode(invite: inv, friend: myInviteCode);
    _changed();
  }

  /// Arkadaştan gelen teşekkür kodu: 1 ay ek Pro. Hata varsa açıklamasını döndürür.
  String? redeemThanks(String raw, {DateTime? now}) {
    final friend = Referral.verifyThanks(raw, myInvite: myInviteCode);
    if (friend == null) return tr('Teşekkür kodu geçersiz ya da sizin davet kodunuza ait değil.');
    if (redeemedThanks.contains(friend)) return tr('Bu teşekkür kodu daha önce kullanıldı.');
    if (redeemedThanks.length >= Referral.maxRewards) {
      return tr('Davet ödülü sınırına ulaştınız ({0} ay). Teşekkürler!', [Referral.maxRewards]);
    }
    final t = now ?? DateTime.now();
    var from = t;
    for (final d in [bonusProUntil, termPassUntil]) {
      if (d != null && d.isAfter(from)) from = d;
    }
    bonusProUntil = from.add(Referral.rewardLength);
    redeemedThanks.add(friend);
    _changed();
    return null;
  }

  /// Kurum lisansı (okul, dershane, akademi…): tüm Pro özellikleri; yönetici
  /// koduyla ayrıca kurum yönetici paneli.
  InstitutionLicense? license;
  bool get hasLicense => license != null && license!.activeAt(DateTime.now());
  bool get isInstitutionAdmin => hasLicense && license!.admin;

  /// Kurum yönetici paneli: yönetici lisansında; denemede ve bilgisayar
  /// sürümünde tanıtım için açık.
  bool get canUseAdminPanel => isInstitutionAdmin || proFreeOnThisPlatform || (inTrial && !hasLicense);

  void setLicense(InstitutionLicense? l) {
    license = l;
    if (l != null && school.name.trim().isEmpty) {
      school = school.copyWith(name: l.institution);
    }
    _changed();
  }

  bool get isPro =>
      proFreeOnThisPlatform ||
      inTrial ||
      hasTermPass ||
      hasBonusPro ||
      hasLicense ||
      hasSubscription;

  /// Ücretli Pro (abonelik, Windows/kurum lisans kodu, dönem paketi, davet ödülü):
  /// reklam gösterilmez. Deneme süresinde tanıtımlar görünür.
  bool get adFree => hasSubscription || hasLicense || hasTermPass || hasBonusPro;

  /// Abonelik var mı (bilgisayar istisnası hariç)?
  /// Pro aynı lisansla başka bir cihazda açıksa ("Bir öğretmen, bir lisans",
  /// bkz. device_limit.dart) bu cihazda abonelik sayılmaz.
  bool get hasSubscription => _subscriptionValid && !DeviceLimit.instance.blocked;

  bool get _subscriptionValid => proConfirmedAt != null && DateTime.now().difference(proConfirmedAt!) < proGrace;

  /// Abonelik geçerli ama başka bir cihazda açık (ya da bu cihazdan çıkış yapıldı).
  bool get subscriptionOnOtherDevice => _subscriptionValid && DeviceLimit.instance.blocked;

  /// Cihaz sınırı durumu değişti: ekranlar yeniden çizilsin.
  void deviceLimitChanged() => notifyListeners();

  /// Pro + Yapay Zekâ aboneliğinin son doğrulanma zamanı (ayda 300 soru).
  DateTime? aiPlanConfirmedAt;
  bool get hasAiPlan =>
      aiPlanConfirmedAt != null && DateTime.now().difference(aiPlanConfirmedAt!) < proGrace && !DeviceLimit.instance.blocked;

  void confirmPro(String product) {
    // Pro + Yapay Zekâ, sıradan Pro doğrulamasıyla ezilmesin.
    if (product == aiYearlyProductId) {
      aiPlanConfirmedAt = DateTime.now();
      proProduct = product;
    } else if (!hasAiPlan) {
      proProduct = product;
    }
    proConfirmedAt = DateTime.now();
    _changed();
  }

  /// pro.dart'taki kimlikle aynı (döngüsel içe aktarmayı önlemek için burada).
  static const aiYearlyProductId = 'netice_pro_yz_yillik';

  /// Raporlarda kullanılacak okul bilgisi: resmi başlık Pro özelliğidir.
  /// Kurum lisansında kurum adı lisanstan gelir; öğretmenler değiştiremez.
  SchoolInfo get reportSchool {
    var s = isPro ? school : school.copyWith(officialHeader: false);
    if (hasLicense) s = s.copyWith(name: license!.institution);
    return s;
  }

  /// "Bu sürümde yenilikler" penceresinin en son gösterildiği sürüm. Boşsa
  /// (yeni kurulum ya da bu özellikten önceki sürüm) pencere gösterilmez.
  String? lastSeenVersion;

  /// "Yeni sürüm hazır" uyarısı bu sürüm için kapatıldı.
  String? dismissedUpdate;

  /// Okunan ya da kapatılan mevzuat değişiklikleri.
  final Set<String> mevzuatGorulen = {};

  void markVersionSeen(String v) {
    if (lastSeenVersion == v) return;
    lastSeenVersion = v;
    _changed();
  }

  /// Yeni sürüm bilgi penceresi bu sürüm için bir kez gösterildi.
  String? promptedUpdate;

  void markUpdatePrompted(String v) {
    if (promptedUpdate == v) return;
    promptedUpdate = v;
    _changed();
  }

  void mevzuatGoruldu(Iterable<String> ids) {
    final n = mevzuatGorulen.length;
    mevzuatGorulen.addAll(ids);
    if (mevzuatGorulen.length != n) _changed();
  }

  void dismissUpdate(String v) {
    dismissedUpdate = v;
    _changed();
  }

  /// Ana sayfadaki öneri kartı bu tarihe kadar gizli.
  DateTime? promoHiddenUntil;
  bool get showPromo => promoHiddenUntil == null || DateTime.now().isAfter(promoHiddenUntil!);

  void hidePromo([Duration d = const Duration(days: 7)]) {
    promoHiddenUntil = DateTime.now().add(d);
    _changed();
  }

  /// Yeterince kullanıldıysa (30+ kâğıt) bir kez yıldız istenir.
  bool get shouldAskRating => !ratePrompted && rating == 0 && sheets.length >= 30;

  File? _file;
  static final _rnd = math.Random();
  bool loaded = false;

  /// Bu dönem okunan kâğıt sayısı (zaman kazancı sayacı için).
  int get readCount => sheets.length;

  /// Kâğıt başına elle tahmini 1,5 dk (hesaplama ekranda açıklanır).
  Duration get timeSaved => Duration(seconds: (readCount * 90).round());

  Map<String, Student> get studentById => {for (final s in students) s.id: s};

  List<String> get classNames {
    final set = <String>{...students.map((s) => s.className), ...exams.map((e) => e.className)}
      ..removeWhere((c) => c.isEmpty);
    return set.toList()..sort();
  }

  /// Sınıfın öğrencileri. Sınavın sınıf adı listedekinden farklı yazılmışsa
  /// ("9-A" ↔ "9/A", "9 A", "9. Sınıf A Şubesi", sonda boşluk) yazımı
  /// farklı ama aynı sınıf olan öğrenciler verilir.
  List<Student> studentsOf(String className) => _studentsOf(className)
    ..sort((a, b) {
      // Sayıca sırala (2, 10); sayı değilse yazı olarak.
      final x = int.tryParse(a.number), y = int.tryParse(b.number);
      if (x != null && y != null && x != y) return x.compareTo(y);
      return a.number.compareTo(b.number);
    });

  List<Student> _studentsOf(String className) {
    final exact = students.where((s) => s.className == className).toList();
    if (exact.isNotEmpty) return exact;
    final key = groupKey(className);
    if (key.isEmpty) return exact;
    return students.where((s) => groupKey(s.className) == key).toList();
  }

  List<Sheet> sheetsOf(String examId) => sheets.where((s) => s.examId == examId).toList();

  List<Result> resultsOf(Exam exam) => Scorer.scoreAll(exam, sheetsOf(exam.id));

  Exam? examById(String id) => exams.where((e) => e.id == id).firstOrNull;

  bool _migrated = false;

  /// Eski sürümlerde Excel'in birden çok sayfası aynı anda okunduğunda
  /// (Windows'ta saat çözünürlüğü düşük) farklı sınıflardaki öğrenciler aynı
  /// kimliği alabiliyordu. Tekrarlananlara yeni kimlik verilir; kâğıtlar,
  /// sınavının sınıfındaki öğrenciye bağlanır.
  bool _fixDuplicateStudentIds() {
    final byId = <String, List<int>>{};
    for (var i = 0; i < students.length; i++) {
      byId.putIfAbsent(students[i].id, () => []).add(i);
    }
    var changed = false;
    var n = 0;
    for (final e in byId.entries.where((e) => e.value.length > 1)) {
      final classOf = {for (final i in e.value) i: students[i].className};
      // İlki kimliğini korur; diğerleri yeni kimlik alır.
      final newIds = <String, String>{};
      for (final i in e.value.skip(1)) {
        final id = '${e.key}_d${n++}';
        students[i] = students[i].copyWith(id: id);
        newIds.putIfAbsent(classOf[i]!, () => id);
      }
      final firstClass = classOf[e.value.first]!;
      for (var k = 0; k < sheets.length; k++) {
        final sh = sheets[k];
        if (sh.studentId != e.key) continue;
        final cls = examById(sh.examId)?.className;
        if (cls == null || cls == firstClass) continue;
        final id = newIds[cls];
        if (id != null) sheets[k] = sh.copyWith(studentId: id);
      }
      changed = true;
    }
    return changed;
  }

  Future<void> load({Directory? dir}) async {
    // Sıralamalarda eşit puanlıların numara / ad sırası bu mağazanın öğrencilerinden.
    RankOrder.source = () => studentById;
    final base = dir ?? await getApplicationSupportDirectory();
    _file = File('${base.path}${Platform.pathSeparator}netice_data.json');
    if (await _file!.exists()) {
      _apply(await decodeJsonOffMain(await _file!.readAsString()) as Map<String, dynamic>);
      if (numberMissing() > 0 || _migrated) await save();
      _migrated = false;
    } else {
      seedDemo();
      await save();
    }
    if (trialStart == null && installedAt == null) {
      installedAt = DateTime.now();
      await save();
    }
    await _loadLicense();
    _cleanImages();
    loaded = true;
    notifyListeners();
  }

  /// Kayıtlı lisans kodu her açılışta yeniden doğrulanır (dosya elle
  /// değiştirilse bile imzasız kod kabul edilmez).
  String? _pendingLicense;
  Future<void> _loadLicense() async {
    final code = _pendingLicense;
    _pendingLicense = null;
    if (code != null) license = await InstitutionLicense.verify(code);
  }

  /// Kayıtlar sırayla yazılır; üst üste gelen iki kayıt aynı geçici dosyayı
  /// paylaşıp birbirini bozmasın.
  Future<void>? _saving;

  Future<void> save() {
    _startTrialIfDue();
    final prev = _saving;
    final next = prev == null ? _write() : prev.catchError((_) {}).then((_) => _write());
    _saving = next;
    return next;
  }

  Map<String, dynamic> toJsonMap() => {
        'app': 'netice',
        'version': 1,
        'savedAt': DateTime.now().toIso8601String(),
        'students': students.map((s) => s.toJson()).toList(),
        'exams': exams.map((e) => e.toJson()).toList(),
        'sheets': sheets.map((s) => s.toJson()).toList(),
        if (unreadScans.isNotEmpty) 'unreadScans': unreadScans.map((u) => u.toJson()).toList(),
        'templates': templates.map((t) => t.toJson()).toList(),
        'school': school.toJson(),
        if (gradeScale != null) 'gradeScale': gradeScale!.toJson(),
        'onboardingDone': onboardingDone,
        'rating': rating,
        'ratePrompted': ratePrompted,
        'googleEmail': googleEmail,
        if (language != null) 'language': language,
        'googleName': googleName,
        'lastCloudBackup': lastCloudBackup?.toIso8601String(),
        'cloudAuto': cloudAuto,
        if (syncEnabled) 'syncEnabled': true,
        if (lastSync != null) 'lastSync': lastSync!.toIso8601String(),
        if (syncBase.isNotEmpty) 'syncBase': syncBase,
        if (classroomLinks.isNotEmpty) 'classroomLinks': classroomLinks,
        'splashSound': splashSound,
        'scanSound': scanSound,
        'scanMelody': scanMelody,
        'errorSound': errorSound,
        'studentGrid': studentGrid,
        if (bankCompact) 'bankCompact': true,
        if (examGrouping != 'list') 'examGrouping': examGrouping,
        if (homeExamView != 'all') 'homeExamView': homeExamView,
        if (homeExamSort != 'newest') 'homeExamSort': homeExamSort,
        if (homeExamStatus != 'any') 'homeExamStatus': homeExamStatus,
        if (homeExamPeriod != 'any') 'homeExamPeriod': homeExamPeriod,
        if (homeExamLimit != 12) 'homeExamLimit': homeExamLimit,
        'errorMelody': errorMelody,
        'scanVibrate': scanVibrate,
        'docBadges': docBadges.toJson(),
        'bulkScanMode': bulkScanMode,
        if (bulkTrustCode) 'bulkTrustCode': true,
        'themeMode': themeMode,
        'themeV': 2,
        'dayStartHour': dayStartHour,
        'nightStartHour': nightStartHour,
        if (parentTemplate.isNotEmpty) 'parentTemplate': parentTemplate,
        'parentChannel': parentChannel,
        'parentAutoNext': parentAutoNext,
        'uiFont': uiFont,
        'uiTextScale': uiTextScale,
        'promoHiddenUntil': promoHiddenUntil?.toIso8601String(),
        if (lastSeenVersion != null) 'lastSeenVersion': lastSeenVersion,
        if (dismissedUpdate != null) 'dismissedUpdate': dismissedUpdate,
        if (mevzuatGorulen.isNotEmpty) 'mevzuatGorulen': [...mevzuatGorulen],
        if (promptedUpdate != null) 'promptedUpdate': promptedUpdate,
        'proProduct': proProduct,
        'trialStart': trialStart?.toIso8601String(),
        if (installedAt != null) 'installedAt': installedAt!.toIso8601String(),
        if (trialUsed.isNotEmpty) 'trialUsed': trialUsed,
        if (trialNoticeSeen > 0) 'trialNoticeSeen': trialNoticeSeen,
        'proConfirmedAt': proConfirmedAt?.toIso8601String(),
        if (aiPlanConfirmedAt != null) 'aiPlanConfirmedAt': aiPlanConfirmedAt!.toIso8601String(),
        if (termPassUntil != null) 'termPassUntil': termPassUntil!.toIso8601String(),
        if (license != null) 'license': license!.code,
        if (parentSent.isNotEmpty) 'parentSent': {for (final e in parentSent.entries) e.key: e.value.toList()},
        if (inviteCode != null) 'inviteCode': inviteCode,
        if (appliedInvite != null) 'appliedInvite': appliedInvite,
        if (thanksCode != null) 'thanksCode': thanksCode,
        if (redeemedThanks.isNotEmpty) 'redeemedThanks': redeemedThanks,
        if (bonusProUntil != null) 'bonusProUntil': bonusProUntil!.toIso8601String(),
      };

  void _apply(Map<String, dynamic> j) {
    final st = (j['students'] as List).map((e) => Student.fromJson(e as Map<String, dynamic>)).toList();
    final ex = (j['exams'] as List).map((e) => Exam.fromJson(e as Map<String, dynamic>)).toList();
    final sh = (j['sheets'] as List).map((e) => Sheet.fromJson(e as Map<String, dynamic>)).toList();
    // Eski sürümlerde sınavlar 6 haneli numarayla açılıyordu. Henüz hiç
    // form okunmamış sınavları 10 haneye geçir; okunmuş olanlar basılı
    // formlarla uyumlu kalsın diye 6'da kalır (örnek sınavlar hariç).
    final scanned = {for (final s in sh) s.examId};
    final raw = j['exams'] as List;
    for (var i = 0; i < ex.length; i++) {
      final r = raw[i] as Map;
      if (!r.containsKey('numberDigits') && (_isDemoExam(ex[i].id) || !scanned.contains(ex[i].id))) {
        ex[i] = ex[i].copyWith(numberDigits: 10);
        _migrated = true;
      }
    }
    students
      ..clear()
      ..addAll(st);
    exams
      ..clear()
      ..addAll(ex);
    sheets
      ..clear()
      ..addAll(sh);
    if (_fixDuplicateStudentIds()) _migrated = true;
    unreadScans
      ..clear()
      ..addAll([
        for (final u in (j['unreadScans'] as List?) ?? const [])
          if (u is Map) UnreadScan.fromJson(u.cast<String, dynamic>()),
      ]);
    templates
      ..clear()
      ..addAll([for (final t in (j['templates'] as List?) ?? const []) FormTemplate.fromJson((t as Map).cast<String, dynamic>())]);
    school = j['school'] is Map ? SchoolInfo.fromJson((j['school'] as Map).cast<String, dynamic>()) : const SchoolInfo();
    gradeScale = GradeScale.fromJson(j['gradeScale']);
    Level.useScale(gradeScale);
    onboardingDone = j['onboardingDone'] as bool? ?? onboardingDone;
    rating = (j['rating'] as num?)?.toInt() ?? rating;
    proProduct = j['proProduct'] as String? ?? proProduct;
    trialStart = DateTime.tryParse('${j['trialStart'] ?? ''}') ?? trialStart;
    installedAt = DateTime.tryParse('${j['installedAt'] ?? ''}') ?? installedAt;
    trialUsed
      ..clear()
      ..addAll([for (final x in (j['trialUsed'] as List? ?? const [])) '$x']);
    trialNoticeSeen = (j['trialNoticeSeen'] as num?)?.toInt() ?? 0;
    proConfirmedAt = DateTime.tryParse('${j['proConfirmedAt'] ?? ''}') ?? proConfirmedAt;
    aiPlanConfirmedAt = DateTime.tryParse('${j['aiPlanConfirmedAt'] ?? ''}') ?? aiPlanConfirmedAt;
    termPassUntil = DateTime.tryParse('${j['termPassUntil'] ?? ''}') ?? termPassUntil;
    if (j['license'] is String) _pendingLicense = j['license'] as String;
    parentSent
      ..clear()
      ..addAll({
        if (j['parentSent'] is Map)
          for (final e in (j['parentSent'] as Map).entries)
            if (e.value is List) '${e.key}': {for (final v in e.value as List) '$v'},
      });
    inviteCode = j['inviteCode'] as String? ?? inviteCode;
    appliedInvite = j['appliedInvite'] as String? ?? appliedInvite;
    thanksCode = j['thanksCode'] as String? ?? thanksCode;
    if (j['redeemedThanks'] is List) {
      redeemedThanks
        ..clear()
        ..addAll([for (final x in j['redeemedThanks'] as List) '$x']);
    }
    bonusProUntil = DateTime.tryParse('${j['bonusProUntil'] ?? ''}') ?? bonusProUntil;
    promoHiddenUntil = DateTime.tryParse('${j['promoHiddenUntil'] ?? ''}') ?? promoHiddenUntil;
    lastSeenVersion = j['lastSeenVersion'] as String? ?? lastSeenVersion;
    dismissedUpdate = j['dismissedUpdate'] as String? ?? dismissedUpdate;
    mevzuatGorulen.addAll([for (final x in j['mevzuatGorulen'] as List? ?? const []) '$x']);
    promptedUpdate = j['promptedUpdate'] as String? ?? promptedUpdate;
    ratePrompted = j['ratePrompted'] as bool? ?? ratePrompted;
    splashSound = j['splashSound'] as bool? ?? splashSound;
    scanSound = j['scanSound'] as bool? ?? scanSound;
    scanMelody = j['scanMelody'] as String? ?? scanMelody;
    errorSound = j['errorSound'] as bool? ?? errorSound;
    studentGrid = j['studentGrid'] as bool? ?? studentGrid;
    bankCompact = j['bankCompact'] as bool? ?? false;
    examGrouping = j['examGrouping'] as String? ?? examGrouping;
    homeExamView = j['homeExamView'] as String? ?? homeExamView;
    homeExamSort = j['homeExamSort'] as String? ?? homeExamSort;
    homeExamStatus = j['homeExamStatus'] as String? ?? homeExamStatus;
    homeExamPeriod = j['homeExamPeriod'] as String? ?? homeExamPeriod;
    homeExamLimit = (j['homeExamLimit'] as num?)?.toInt() ?? homeExamLimit;
    errorMelody = j['errorMelody'] as String? ?? errorMelody;
    scanVibrate = j['scanVibrate'] as bool? ?? scanVibrate;
    if (j['docBadges'] is Map) docBadges = DocBadgePrefs.fromJson(Map<String, dynamic>.from(j['docBadges'] as Map));
    final bm = j['bulkScanMode'];
    if (bm == 'ask' || bm == 'all' || bm == 'single') bulkScanMode = bm as String;
    bulkTrustCode = j['bulkTrustCode'] == true;
    parentTemplate = j['parentTemplate'] as String? ?? '';
    parentChannel = j['parentChannel'] as String? ?? 'auto';
    parentAutoNext = j['parentAutoNext'] as bool? ?? true;
    final tm = j['themeMode'];
    if (tm == 'auto' || tm == 'system' || tm == 'light' || tm == 'dark') themeMode = tm as String;
    // Eski sürümlerde "Otomatik" cihazın ayarına uyuyordu ('system'); artık
    // Otomatik saate göre çalışır, o seçimi yapmış olanlar Otomatik'e geçer.
    if (j['themeV'] == null && themeMode == 'system') themeMode = 'auto';
    final ds = j['dayStartHour'], ns = j['nightStartHour'];
    if (ds is int && ds >= 0 && ds < 24) dayStartHour = ds;
    if (ns is int && ns >= 0 && ns < 24) nightStartHour = ns;
    final uf = j['uiFont'];
    uiFont = uf is String && AppFont.isValid(uf) ? uf : 'netice';
    final us = j['uiTextScale'];
    uiTextScale = us is num ? AppTextSize.snap(us.toDouble()) : 1.0;
    language = j['language'] as String? ?? language;
    classroomLinks
      ..clear()
      ..addAll(_links(j['classroomLinks']));
    syncEnabled = j['syncEnabled'] as bool? ?? false;
    lastSync = DateTime.tryParse('${j['lastSync'] ?? ''}');
    syncBase
      ..clear()
      ..addAll({if (j['syncBase'] is Map) for (final e in (j['syncBase'] as Map).entries) '${e.key}': '${e.value}'});
    if (j.containsKey('googleEmail')) {
      googleEmail = j['googleEmail'] as String?;
      googleName = j['googleName'] as String?;
      lastCloudBackup = DateTime.tryParse(j['lastCloudBackup'] as String? ?? '');
      cloudAuto = j['cloudAuto'] as bool? ?? true;
    }
  }

  static Map<String, Map<String, String>> _links(Object? v) => {
        if (v is Map)
          for (final e in v.entries)
            if (e.value is Map) '${e.key}': {for (final x in (e.value as Map).entries) '${x.key}': '${x.value}'},
      };

  /// Eşitlenecek veri (liste ve ortak ayarlar); bkz. sync_merge.dart.
  Map<String, dynamic> syncPayload() {
    final j = jsonDecode(jsonEncode(toJsonMap())) as Map<String, dynamic>;
    return {
      for (final k in const ['students', 'exams', 'sheets', 'templates', 'school', 'gradeScale', 'classroomLinks'])
        if (j[k] != null) k: j[k],
    };
  }

  /// Eşitlemede birleşen veriyi uygular. Bu cihazın örnek verileri ve
  /// cihaza ait ayarlar (Pro, hesap, ses…) olduğu gibi kalır. İlk
  /// eşitlemeden önce mevcut hâlin bir kopyası otomatik yedeklere eklenir.
  Future<void> applySync(Map<String, dynamic> merged) async {
    if (syncBase.isEmpty) await _autoBackup(force: true);
    final j = toJsonMap();
    final demoStudents = [for (final s in students) if (_isDemoStudent(s.id)) s.toJson()];
    final demoExams = [for (final e in exams) if (_isDemoExam(e.id)) e.toJson()];
    final demoSheets = [for (final s in sheets) if (_isDemoExam(s.examId)) s.toJson()];
    j['students'] = [...demoStudents, ...(merged['students'] as List? ?? const [])];
    j['exams'] = [...(merged['exams'] as List? ?? const []), ...demoExams];
    j['sheets'] = [...(merged['sheets'] as List? ?? const []), ...demoSheets];
    j['templates'] = merged['templates'] ?? const [];
    j['school'] = merged['school'];
    j['gradeScale'] = merged['gradeScale'];
    j['classroomLinks'] = merged['classroomLinks'];
    final probe = AppStore().._apply(jsonDecode(jsonEncode(j)) as Map<String, dynamic>);
    students
      ..clear()
      ..addAll(probe.students);
    exams
      ..clear()
      ..addAll(probe.exams);
    sheets
      ..clear()
      ..addAll(probe.sheets);
    templates
      ..clear()
      ..addAll(probe.templates);
    school = probe.school;
    gradeScale = probe.gradeScale;
    Level.useScale(gradeScale);
    classroomLinks
      ..clear()
      ..addAll(probe.classroomLinks);
    notifyListeners();
    await save();
  }

  /// Başarılı eşitlemeden sonra anlaşılan hâli kaydeder.
  void markSynced(Map<String, String> base, DateTime? at) {
    syncBase
      ..clear()
      ..addAll(base);
    lastSync = at;
    notifyListeners();
    save();
  }

  void setSyncEnabled(bool v) {
    if (syncEnabled == v) return;
    syncEnabled = v;
    if (!v) {
      syncBase.clear();
      lastSync = null;
    }
    _changed();
  }

  void setClassroomLink(String examId, Map<String, String>? link) {
    if (link == null) {
      classroomLinks.remove(examId);
    } else {
      classroomLinks[examId] = link;
    }
    _changed();
  }

  /// Velilere toplu gönderimde karnesi gönderilenler: sınav → öğrenciler.
  final Map<String, Set<String>> parentSent = {};

  bool parentSentFor(String examId, String studentId) => parentSent[examId]?.contains(studentId) ?? false;

  void markParentSent(String examId, String studentId, {bool sent = true}) {
    final set = parentSent.putIfAbsent(examId, () => <String>{});
    if (sent ? !set.add(studentId) : !set.remove(studentId)) return;
    if (set.isEmpty) parentSent.remove(examId);
    _changed();
  }

  /// Velilere gönderim ayarlarını değiştirir.
  void setParentSendPrefs({String? template, String? channel, bool? autoNext}) {
    if (template != null) parentTemplate = template;
    if (channel != null) parentChannel = channel;
    if (autoNext != null) parentAutoNext = autoNext;
    _changed();
  }

  /// Otomatik görünümde gündüzün/gecenin başladığı saati değiştirir.
  void setDayNightHours({int? dayStart, int? nightStart}) {
    if (dayStart != null) dayStartHour = dayStart.clamp(0, 23);
    if (nightStart != null) nightStartHour = nightStart.clamp(0, 23);
    _changed();
  }

  /// Gece/gündüz görünümünü değiştirir ('auto', 'system', 'light', 'dark').
  void setThemeMode(String mode) {
    if (mode == themeMode) return;
    themeMode = mode;
    _changed();
  }

  /// Uygulamanın yazı tipini değiştirir (bütün ekranlar yeniden çizilir).
  void setUiFont(String key) {
    if (key == uiFont || !AppFont.isValid(key)) return;
    uiFont = key;
    _changed();
  }

  /// Uygulamanın yazı boyutunu değiştirir (1.0 = normal).
  void setUiTextScale(double v) {
    v = AppTextSize.snap(v);
    if (v == uiTextScale) return;
    uiTextScale = v;
    _changed();
  }

  /// Dili değiştirir; arayüz bu dilde yeniden çizilir.
  /// Kayıtlı arayüz dilini açılışta uygular (dosyaya yeniden yazmadan).
  void applySavedLanguage() {
    if (language == null) return;
    final before = L10n.code;
    L10n.use(language);
    if (L10n.code != before) notifyListeners();
  }

  void setLanguage(String? code) {
    language = code;
    L10n.use(code);
    _changed();
  }

  void setGoogleAccount(String? email, String? name) {
    googleEmail = email;
    googleName = name;
    _changed();
  }

  void setSplashSound(bool v) {
    splashSound = v;
    _changed();
  }

  void setScanSound(bool v) {
    scanSound = v;
    _changed();
  }

  void setScanMelody(String v) {
    scanMelody = v;
    _changed();
  }

  void setStudentGrid(bool v) {
    studentGrid = v;
    _changed();
  }

  void setBankCompact(bool v) {
    bankCompact = v;
    _changed();
  }

  void setExamGrouping(String v) {
    examGrouping = v;
    _changed();
  }

  void setHomeExamView(String v) {
    homeExamView = v;
    _changed();
  }

  /// Ana sayfa "Son sınavlar" tercihlerinden birini değiştirir (null olanlar aynen kalır).
  void setHomeExamPrefs({String? sort, String? status, String? period, int? limit}) {
    if (sort != null) homeExamSort = sort;
    if (status != null) homeExamStatus = status;
    if (period != null) homeExamPeriod = period;
    if (limit != null) homeExamLimit = limit;
    _changed();
  }

  void setErrorSound(bool v) {
    errorSound = v;
    _changed();
  }

  void setErrorMelody(String v) {
    errorMelody = v;
    _changed();
  }

  void setScanVibrate(bool v) {
    scanVibrate = v;
    _changed();
  }

  void setBulkScanMode(String v) {
    bulkScanMode = v;
    _changed();
  }

  void setBulkTrustCode(bool v) {
    bulkTrustCode = v;
    _changed();
  }

  void setCloudAuto(bool v) {
    cloudAuto = v;
    _changed();
  }

  void markCloudBackup(DateTime? t) {
    lastCloudBackup = t;
    _changed();
  }

  void setRating(int stars) {
    rating = stars;
    ratePrompted = true;
    _changed();
  }

  void markRatePrompted() {
    ratePrompted = true;
    _changed();
  }

  void finishOnboarding() {
    onboardingDone = true;
    _changed();
  }

  /// Taşınabilir yedek dosyasının içeriği (tüm sınıflar, sınavlar, kâğıtlar ve okul bilgisi).
  String exportBackup() => const JsonEncoder.withIndent(' ').convert(toJsonMap());

  /// Yedeği okur ve mevcut verinin yerine koyar. Dosya Netice yedeği değilse
  /// [FormatException] atar ve hiçbir şeyi değiştirmez.
  Future<BackupSummary> restoreBackup(String text) async {
    final Map<String, dynamic> j;
    try {
      j = jsonDecode(text) as Map<String, dynamic>;
      if (j['students'] is! List || j['exams'] is! List || j['sheets'] is! List) throw const FormatException();
    } catch (_) {
      throw FormatException(tr('Bu dosya bir Netice yedeği değil.'));
    }
    // Önce mevcut hâlin bir yedeğini al; yanlış dosya seçilirse geri dönülebilsin.
    await _autoBackup(force: true);
    final probe = AppStore().._apply(j); // ayrıştırma hatası mevcut veriyi bozmasın
    final (email, name, last, auto) = (googleEmail, googleName, lastCloudBackup, cloudAuto);
    final (pp, pc, ts, aic) = (proProduct, proConfirmedAt, trialStart, aiPlanConfirmedAt);
    final (tp, lic) = (termPassUntil, license);
    final (ia, tu, tn) = (installedAt, [...trialUsed], trialNoticeSeen);
    final (inv, ai, tc, bp) = (inviteCode, appliedInvite, thanksCode, bonusProUntil);
    final rt = [...redeemedThanks];
    final (se, ls, sb) = (syncEnabled, lastSync, Map<String, String>.of(syncBase));
    _apply(probe.toJsonMap());
    // Eşitleme durumu cihaza aittir. Geri yüklenen veri sonraki eşitlemede
    // bu cihazın değişikliği sayılır ve öteki cihazlara gider.
    syncEnabled = se;
    lastSync = ls;
    syncBase
      ..clear()
      ..addAll(sb);
    // Abonelik, paket ve lisans bu cihaza aittir; yedek dosyasından gelmez.
    proProduct = pp;
    proConfirmedAt = pc;
    aiPlanConfirmedAt = aic;
    trialStart = ts;
    installedAt = ia;
    trialUsed
      ..clear()
      ..addAll(tu);
    trialNoticeSeen = tn;
    termPassUntil = tp;
    license = lic;
    _pendingLicense = null;
    // Davet kodu ve ödülleri de bu cihaza aittir.
    inviteCode = inv;
    appliedInvite = ai;
    thanksCode = tc;
    bonusProUntil = bp;
    redeemedThanks
      ..clear()
      ..addAll(rt);
    // Hesap bu cihaza aittir; yedekten gelmez.
    googleEmail = email;
    googleName = name;
    lastCloudBackup = last;
    cloudAuto = auto;
    notifyListeners();
    await save();
    return BackupSummary(students.length, exams.length, sheets.length);
  }

  Directory? get _backupDir =>
      _file == null ? null : Directory('${_file!.parent.path}${Platform.pathSeparator}yedekler');

  /// Otomatik yedekler, en yenisi başta.
  List<File> autoBackups() {
    final d = _backupDir;
    if (d == null || !d.existsSync()) return [];
    return d.listSync().whereType<File>().where((f) => f.path.endsWith('.json')).toList()
      ..sort((a, b) => b.path.compareTo(a.path));
  }

  /// Günde bir otomatik yedek; son 14 yedek saklanır.
  Future<void> _autoBackup({bool force = false}) async {
    final d = _backupDir;
    if (d == null) return;
    final now = DateTime.now();
    String two(int v) => v.toString().padLeft(2, '0');
    final day = '${now.year}${two(now.month)}${two(now.day)}';
    final existing = autoBackups();
    if (!force && existing.any((f) => f.uri.pathSegments.last.startsWith('netice_yedek_$day'))) return;
    await d.create(recursive: true);
    final name = 'netice_yedek_${day}_${two(now.hour)}${two(now.minute)}${two(now.second)}.json';
    await File('${d.path}${Platform.pathSeparator}$name').writeAsString(jsonEncode(toJsonMap()));
    for (final old in autoBackups().skip(14)) {
      try {
        await old.delete();
      } catch (_) {}
    }
    if (!force && onDailyBackup != null) {
      // Bulut yedeği arka planda; hata asıl kaydı etkilemez.
      unawaited(onDailyBackup!().catchError((_) {}));
    }
  }

  Future<void> _write() async {
    final f = _file;
    if (f == null) return;
    final tmp = File('${f.path}.tmp');
    await tmp.writeAsString(jsonEncode(toJsonMap()));
    await tmp.rename(f.path);
    try {
      await _autoBackup();
    } catch (_) {
      // Yedek alınamaması asıl kaydı engellemesin.
    }
  }

  void _changed() {
    notifyListeners();
    save();
    if (syncEnabled && onSyncDue != null) {
      _syncTimer?.cancel();
      _syncTimer = Timer(const Duration(seconds: 20), () => onSyncDue?.call());
    }
  }

  /// Listeler dışarıdan toplu değiştirildikten sonra (ör. ortak sınav
  /// aktarımı) ekranları yeniler ve kaydeder.
  void commit() => _changed();

  static bool _isDemoExam(String id) => id.startsWith('demo_exam');
  static bool _isDemoStudent(String id) => id.startsWith('demo_') || id.startsWith('demoB_');

  /// İlk açılışta eklenen örnek sınıf ve sınavlar duruyor mu?
  bool get hasDemo => exams.any((e) => _isDemoExam(e.id)) || students.any((s) => _isDemoStudent(s.id));

  /// Örnek verileri siler; öğretmenin kendi kayıtlarına dokunmaz.
  /// Bu cihazdaki tüm öğrenci, sınav, kâğıt ve okul bilgilerini siler.
  /// [backups] true ise otomatik yedekler de silinir; değilse silmeden önce
  /// son hâlin bir kopyası otomatik yedeklere eklenir (geri dönüş için).
  Future<void> wipeAll({bool backups = false}) async {
    if (!backups) {
      try {
        await _autoBackup(force: true);
      } catch (_) {}
    }
    students.clear();
    exams.clear();
    sheets.clear();
    school = const SchoolInfo();
    _cleanImages();
    if (backups) {
      for (final f in autoBackups()) {
        try {
          await f.delete();
        } catch (_) {}
      }
    }
    notifyListeners();
    await save();
    if (backups) {
      // Kayıt sırasında alınan günlük yedeği de temizle.
      for (final f in autoBackups()) {
        try {
          await f.delete();
        } catch (_) {}
      }
    }
  }

  void clearDemo() {
    sheets.removeWhere((s) => _isDemoExam(s.examId));
    _cleanImages();
    exams.removeWhere((e) => _isDemoExam(e.id));
    students.removeWhere((s) => _isDemoStudent(s.id));
    _changed();
  }

  void setGradeScale(GradeScale? s) {
    gradeScale = s;
    Level.useScale(s);
    _changed();
  }

  void setSchool(SchoolInfo info) {
    school = info;
    _changed();
  }

  /// Öğrencileri ekler (aynı sınıfta aynı numara ya da numarasızsa aynı ad
  /// varsa atlar). Numarası olmayanlara sıra numarası verilir; kaç kişiye
  /// verildiğini döndürür.
  int addStudents(List<Student> list) {
    final existing = {for (final s in students) '${s.className}|${s.number}'};
    final names = {for (final s in students) '${s.className}|${s.fullName.toLowerCase()}'};
    // Listede kayıtlı öğrencinin veli telefonu geldiyse güncelle.
    for (final s in list.where((s) => s.parentPhone.isNotEmpty && s.number.isNotEmpty)) {
      final i = students.indexWhere((x) => x.className == s.className && x.number == s.number);
      if (i >= 0 && students[i].parentPhone != s.parentPhone) students[i] = students[i].copyWith(parentPhone: s.parentPhone);
    }
    for (final s in list.where((s) => (s.parentPhone2.isNotEmpty || s.parentEmail.isNotEmpty) && s.number.isNotEmpty)) {
      final i = students.indexWhere((x) => x.className == s.className && x.number == s.number);
      if (i >= 0) {
        students[i] = students[i].copyWith(
            parentPhone2: s.parentPhone2.isEmpty ? null : s.parentPhone2, parentEmail: s.parentEmail.isEmpty ? null : s.parentEmail);
      }
    }
    for (final s in list.where((s) => s.nationalId.isNotEmpty && s.number.isNotEmpty)) {
      final i = students.indexWhere((x) => x.className == s.className && x.number == s.number);
      if (i >= 0) students[i] = students[i].copyWith(nationalId: s.nationalId);
    }
    for (final s in list.where((s) => s.parentLanguage.isNotEmpty && s.number.isNotEmpty)) {
      final i = students.indexWhere((x) => x.className == s.className && x.number == s.number);
      if (i >= 0) students[i] = students[i].copyWith(parentLanguage: s.parentLanguage);
    }
    students.addAll(list.where((s) => s.number.isEmpty
        ? !names.contains('${s.className}|${s.fullName.toLowerCase()}')
        : !existing.contains('${s.className}|${s.number}')));
    final n = numberMissing();
    _changed();
    return n;
  }

  void updateStudent(Student st) {
    final i = students.indexWhere((s) => s.id == st.id);
    if (i >= 0) students[i] = st;
    numberMissing();
    _changed();
  }

  /// Numarası olmayan öğrencilere (dershane, kurs… numara kullanmayan
  /// kurumlar) sınıfında kullanılmayan en küçük sayıdan başlayarak sıra
  /// numarası verir; böylece isimli formlar ve işaretlenen numara öğrenciyle
  /// eşleşir. Kaç öğrenciye numara verildiğini döndürür.
  int numberMissing() {
    final used = <String, Set<int>>{};
    for (final s in students) {
      final n = int.tryParse(s.number);
      if (n != null) used.putIfAbsent(s.className, () => {}).add(n);
    }
    // Numarasızlar sınıf içinde ad soyad alfabetik sırasıyla numaralanır.
    final missing = [
      for (var i = 0; i < students.length; i++)
        if (students[i].number.trim().isEmpty) i
    ]..sort((a, b) {
        final x = students[a], y = students[b];
        final c = x.className.compareTo(y.className);
        if (c != 0) return c;
        final n = alphaKey(x.firstName).compareTo(alphaKey(y.firstName));
        return n != 0 ? n : alphaKey(x.lastName).compareTo(alphaKey(y.lastName));
      });
    var count = 0;
    for (final i in missing) {
      final s = students[i];
      final set = used.putIfAbsent(s.className, () => {});
      var n = 1;
      while (set.contains(n)) {
        n++;
      }
      set.add(n);
      students[i] = s.copyWith(number: '$n');
      count++;
    }
    return count;
  }

  /// Öğrenciyi siler; okunmuş kâğıtları "eşleşmeyen" olarak kalır.
  void deleteStudent(String id) {
    students.removeWhere((s) => s.id == id);
    _changed();
  }

  /// Seçilen öğrencileri kaldırır; okunmuş kâğıtları "eşleşmeyen" olarak
  /// kalır. Dönen liste [restoreStudents] ile eski yerlerine konur.
  List<(int, Student)> removeStudents(Iterable<String> ids) {
    final set = ids.toSet();
    final removed = [for (var i = 0; i < students.length; i++) if (set.contains(students[i].id)) (i, students[i])];
    students.removeWhere((s) => set.contains(s.id));
    _changed();
    return removed;
  }

  void restoreStudents(List<(int, Student)> removed) {
    for (final (i, s) in removed) {
      if (students.any((x) => x.id == s.id)) continue;
      students.insert(i.clamp(0, students.length), s);
    }
    _changed();
  }

  void upsertExam(Exam exam) {
    final i = exams.indexWhere((e) => e.id == exam.id);
    if (i >= 0) {
      exams[i] = exam;
    } else {
      exams.insert(0, exam);
    }
    _changed();
  }

  /// Ortak sınavın (aynı soru ve şık sayısındaki) diğer şubelerine bu
  /// sınavın cevap anahtarını, puanlamasını ve kitapçıklarını yazar: bir
  /// şubede düzeltilen anahtar (ör. B kitapçığının anahtarı) öbür şubelerde
  /// eski haliyle kalıp kâğıtları yanlış puanlamasın. Dönen: güncellenen
  /// şube sayısı.
  int syncCommonKey(Exam exam) {
    if (exam.commonId == null) return 0;
    var n = 0;
    for (var i = 0; i < exams.length; i++) {
      final e = exams[i];
      if (e.id == exam.id || e.commonId != exam.commonId) continue;
      if (e.questionCount != exam.questionCount || e.choiceCount != exam.choiceCount) continue;
      final updated = e.copyWith(
        questions: exam.questions,
        rule: exam.rule,
        bookletOrders: exam.bookletOrders,
        bookletKeys: exam.bookletKeys,
        bookletChoiceOrders: exam.bookletChoiceOrders,
        openQuestions: exam.openQuestions,
      );
      if (jsonEncode(updated.toJson()) == jsonEncode(e.toJson())) continue;
      exams[i] = updated;
      n++;
    }
    if (n > 0) _changed();
    return n;
  }

  /// Formda kodlanacak bilgileri sınava ve (ortak sınavsa) diğer şubelerin
  /// sınavlarına kaydeder: aynı form her şubede aynı düzende basılır.
  void setIdFields(Exam exam, IdFields ids) {
    for (var i = 0; i < exams.length; i++) {
      final e = exams[i];
      if (e.id == exam.id || (exam.commonId != null && e.commonId == exam.commonId)) exams[i] = e.copyWith(idFields: ids);
    }
    _changed();
  }

  void deleteExam(String id) {
    exams.removeWhere((e) => e.id == id);
    sheets.removeWhere((s) => s.examId == id);
    unreadScans.removeWhere((u) => u.examId == id);
    _cleanImages();
    _changed();
  }

  /// Seçilen sınavları ve okunan kâğıtlarını kaldırır; öğrenciler ve diğer
  /// sınavlar kalır. Görüntüler hemen silinmez, böylece [restoreExams] ile
  /// geri alınabilir; [forgetRemoved] geri alma süresi bitince çağrılır.
  RemovedExams removeExams(Iterable<String> ids) {
    final set = ids.toSet();
    final removed = RemovedExams(
      [for (var i = 0; i < exams.length; i++) if (set.contains(exams[i].id)) (i, exams[i])],
      sheets.where((s) => set.contains(s.examId)).toList(),
    );
    exams.removeWhere((e) => set.contains(e.id));
    sheets.removeWhere((s) => set.contains(s.examId));
    unreadScans.removeWhere((u) => set.contains(u.examId));
    _changed();
    return removed;
  }

  /// [removeExams] ile kaldırılanları eski yerlerine geri koyar.
  void restoreExams(RemovedExams r) {
    final back = <String>{};
    for (final (i, e) in r.exams) {
      if (exams.any((x) => x.id == e.id)) continue;
      exams.insert(i.clamp(0, exams.length), e);
      back.add(e.id);
    }
    sheets.addAll(r.sheets.where((s) => back.contains(s.examId)));
    _changed();
  }

  /// Tek bir okunan kâğıdı kaldırır (öğrenci ve sınav kalır). Kâğıdın
  /// listedeki yerini döndürür; bulunamazsa -1. Görüntü [forgetRemoved]
  /// çağrılana kadar silinmez, böylece [restoreSheet] ile geri alınabilir.
  int removeSheet(Sheet sheet) {
    final i = sheets.indexWhere((s) => identical(s, sheet));
    if (i < 0) return -1;
    sheets.removeAt(i);
    _changed();
    return i;
  }

  /// [removeSheet] ile kaldırılan kâğıdı eski yerine koyar.
  void restoreSheet(int index, Sheet sheet) {
    if (index < 0 || sheets.any((s) => identical(s, sheet))) return;
    if (examById(sheet.examId) == null) return;
    sheets.insert(index.clamp(0, sheets.length), sheet);
    _changed();
  }

  /// Birden çok okunan kâğıdı kaldırır (öğrenci ve sınav kalır). Görüntüler
  /// [forgetRemoved] çağrılana kadar silinmez; [restoreSheets] geri koyar.
  List<(int, Sheet)> removeSheets(Iterable<Sheet> list) {
    final set = list.toSet();
    final removed = [for (var i = 0; i < sheets.length; i++) if (set.any((x) => identical(x, sheets[i]))) (i, sheets[i])];
    sheets.removeWhere((s) => set.any((x) => identical(x, s)));
    _changed();
    return removed;
  }

  void restoreSheets(List<(int, Sheet)> removed) {
    for (final (i, s) in removed) {
      if (sheets.any((x) => identical(x, s)) || examById(s.examId) == null) continue;
      sheets.insert(i.clamp(0, sheets.length), s);
    }
    _changed();
  }

  /// Geri alınmayan silmeden kalan görüntüleri temizler.
  void forgetRemoved() => _cleanImages();

  /// Okunan kâğıdı kaydeder. Aynı öğrencinin önceki kâğıdı varsa yenisiyle değiştirir.
  /// Makine kodundaki sınav koduna karşılık gelen sınav.
  /// Önce tam eşleşen, yoksa kitapçık bitleriyle eşleşen sınav aranır.
  ///
  /// Kitapçık bitleriyle eşleşme yalnız o kitapçık sınavda varsa geçerlidir
  /// (C ve sonrası): A/B'li bir sınav için bu yol yalnız rastlantıdır ve başka
  /// bilgisayarda basılmış (bu cihazda olmayan) bir sınavın formunu ilgisiz
  /// bir derse yöneltebilirdi.
  Exam? examByCode(FormCode code) =>
      exams.where((e) => FormCode.examCodeOf(e.id) == code.examCode).firstOrNull ??
      exams.where((e) {
        final r = code.resolve(FormCode.examCodeOf(e.id));
        return r != null && r.booklet >= 2 && r.booklet < e.bookletCount;
      }).firstOrNull;

  /// Okunan kâğıdı kaydeder. Formdaki makine kodu başka bir sınavı gösteriyorsa
  /// kâğıt o sınava kaydedilir (dönen kâğıdın examId'si farklı olur).
  /// Öğrenci, işaretlenen numaradan; o yoksa makine kodundan bulunur.
  ///
  /// [bulk] verilirse (tüm sınıfların toplu okunması) kâğıdın sınıfı da
  /// bulunur: önce formdaki sınıf/şube alanı, sonra öğrenci numarası, kimlik
  /// numarası ve ad bütün sınıf listelerinde aranır. Bulunamazsa kâğıt
  /// başlanan sınıfta [Sheet.unplaced] olarak bekler.
  Sheet addScan(Exam exam, OmrResult r, {BulkScan? bulk}) {
    final code = r.code;
    final other = code == null ? null : examByCode(code);
    // Yalnızca aynı yapıdaki (soru/şık sayısı) sınava yönlendirilir; okuma o yapıya göre yapıldı.
    bool sameShape(Exam e) =>
        e.questionCount == exam.questionCount && e.choiceCount == exam.choiceCount && e.bookletCount == exam.bookletCount;
    final group0 = bulk?.exams ?? const <Exam>[];
    final inGroup = group0.length > 1;
    // Toplu okumada sınav kodu yalnız seçilirse (formlar sınıf sınıf basıldıysa)
    // sınıfı belirler; fotokopiyle çoğaltılmış formlarda hep aynı sınıfı gösterir.
    final codeTrusted = !inGroup || bulk!.trustCode || code?.studentNumber != null;
    var target = other != null && sameShape(other) && (codeTrusted || !group0.any((e) => e.id == other.id)) ? other : exam;
    // Kod başka bir derse gösteriyor ama cevaplar o dersin anahtarına bu
    // dersinkinden açıkça az uyuyorsa kod rastlantıdır (form başka
    // bilgisayardaki bir sınav için basılmış): kâğıt okutulan derste kalır.
    if (target.id != exam.id && target.commonId != exam.commonId && target.questions.length >= 5) {
      final b = r.booklet ?? 0;
      int fit(Exam e) => b < e.bookletCount ? keyFit(e, e.toMasterOrder(b, r.answers), b) : 0;
      if (fit(exam) - fit(target) >= math.max(4, (exam.questions.length * 0.25).ceil())) target = exam;
    }
    // İsimsiz formda öğrencinin kodladığı sınıf/şube aynı ortak sınavın başka
    // bir şubesini gösteriyorsa kâğıt o şubenin sınavına kaydedilir.
    final group = r.group;
    var classKnown = codeTrusted && inGroup && other != null && target.id == other.id;
    if (group != null && !group.contains('?') && code?.studentNumber == null && target.commonId != null) {
      final g = groupKey(group);
      if (g.isNotEmpty && groupKey(target.className) != g) {
        final sib = exams
            .where((e) => e.commonId == target.commonId && e.id != target.id && sameShape(e) && groupKey(e.className) == g)
            .firstOrNull;
        if (sib != null) {
          target = sib;
          classKnown = true;
        }
      } else if (g.isNotEmpty) {
        classKnown = true;
      }
    }
    Student? st;
    String? auto;
    var unplaced = false;
    if (inGroup && !classKnown && group0.any((e) => e.id == target.id)) {
      final placed = placeInGroup(group0, r);
      if (placed != null) {
        target = placed.$1;
        st = placed.$2;
        auto = placed.$3;
      } else {
        unplaced = true;
      }
    }
    final numbers = [
      if (r.studentNumber != null) int.tryParse(r.studentNumber!),
      for (final o in r.otherNumbers) int.tryParse(o),
    ].whereType<int>();
    for (final n in numbers) {
      if (st != null || unplaced) break;
      st = studentsOf(target.className).where((s) => int.tryParse(s.number) == n).firstOrNull;
    }
    // Numara bu sınıfta yok ama aynı ortak sınavın başka bir şubesinde tam
    // olarak var: kâğıt o şubenin sınavına kaydedilir (başka sınıfın kâğıdı
    // bu sınıfın sınavı açıkken okutulmuş). Yalnız okul genelinde tek olan
    // uzun numaralarda (en az 6 hane); sınıf içi kısa numaralar (1–40) her
    // şubede tekrarlandığı için kâğıt yerinde bekler.
    if (st == null && !unplaced) {
      for (final n in numbers) {
        if (n < 100000) continue;
        final hits = [
          for (final e in classGroupOf(target))
            if (e.id != target.id)
              for (final s in studentsOf(e.className))
                if (int.tryParse(s.number) == n) (e, s)
        ];
        if (hits.length == 1) {
          target = hits.first.$1;
          st = hits.first.$2;
          break;
        }
      }
    }
    // Öğrenciye özel basılmış formun makine kodundaki numara.
    if (st == null && !unplaced && code?.studentNumber != null) {
      st = studentsOf(target.className).where((s) => FormCode.matches(s.number, code!.studentNumber!)).firstOrNull;
    }
    // Numara yoksa ya da listede yoksa: kimlik numarası (T.C. kimlik no vb.).
    if (st == null && !unplaced && r.nationalId != null) {
      final (found, exact) = studentByNationalId(target.className, r.nationalId!);
      st = found;
      if (found != null && !exact) auto = 'id';
    }
    // Sonra formun ad soyad alanından okunan ad.
    if (st == null && !unplaced && r.name != null) st = studentByReadName(target.className, r.name!);
    // Numara eksik kodlanmışsa: okunan rakamlara (ve ada) uyan, kâğıdı henüz
    // gelmemiş tek öğrenci sınıf listesinden bulunur.
    if (st == null && !unplaced) {
      final (found, how) = inferStudent(target, r.numberPattern ?? r.studentNumber, r.name);
      st = found;
      auto = how;
    }
    final codeBooklet = code?.resolve(FormCode.examCodeOf(target.id))?.booklet;
    final readBooklet = r.booklet ?? codeBooklet;
    var booklet = target.hasBooklets ? (readBooklet ?? 0) : 0;
    String? bookletIssue;
    if (readBooklet != null && readBooklet >= target.bookletCount) {
      // Kâğıtta (dairede ya da makine kodunda) sınavda tanımlı olmayan bir
      // kitapçık var (ör. B formu basıldıktan sonra kitapçıklar kapatılmış):
      // sessizce A anahtarıyla puanlanmaz, kâğıt kontrole düşer.
      bookletIssue = 'unknown:$readBooklet';
      booklet = bestBooklet(target, r.answers);
    } else if (target.hasBooklets && r.booklet == null && codeBooklet == null) {
      // Kitapçık türü boş ya da çift işaretli: sessizce A sayılmaz. Cevaplara
      // en çok uyan kitapçık seçilir ve kâğıt kontrole düşer.
      bookletIssue = r.bookletIssue ?? 'none';
      booklet = bestBooklet(target, r.answers);
    } else if (target.hasBooklets && target.questions.length >= 5) {
      // Kitapçık kâğıtta okundu ama cevaplar başka bir kitapçığın anahtarına
      // açıkça daha çok uyuyor (form A kitapçığı işaretli basılmış, öğrenciye
      // B soru kitapçığı verilmiş ya da yanlış daireyi doldurmuş): uyan
      // kitapçıkla puanlanır, kâğıt kontrole düşer.
      final fit = bookletFit(target, r.answers);
      final best = bestBooklet(target, r.answers);
      final n = target.questions.length;
      if (best != booklet && fit[best] - fit[booklet] >= math.max(4, (n * 0.25).ceil()) && fit[best] * 2 >= n) {
        bookletIssue = 'fit:$booklet';
        booklet = best;
      }
    }
    final answers = [
      // Çok doğrulu sorularda birden çok işaret beklenir; öğretmene sorulmaz.
      for (final (i, a) in target.toMasterOrder(booklet, r.answers).indexed)
        a.state == MarkState.multiple && i < target.questions.length && target.questions[i].multiSelect
            ? Answer(a.state, a.marked, confirmed: true)
            : a,
    ];
    lastScanStatus = ScanStatus.added;
    var studentId = st?.id;
    var openScores = const <double?>[];
    if (st != null) {
      final old = sheets.where((s) => s.examId == target.id && s.studentId == st!.id).firstOrNull;
      if (old != null) {
        final diff = differingAnswers(old.answers, answers);
        // Kitapçık türü bu okumada kâğıttan (daire ya da makine kodu) kesin
        // okunduysa ve eski kayıttakinden farklıysa eski kayıt korunmaz:
        // kitapçıklar aynı soru sırasıyla basıldığında (her kitapçığın kendi
        // anahtarı) cevaplar birebir aynı görünür ama puan farklıdır.
        final bookletFixed = (bookletIssue == null || bookletIssue.startsWith('fit:')) && target.hasBooklets && old.booklet != booklet;
        if (diff == 0 && !bookletFixed) {
          // Aynı kâğıt yeniden okutuldu: öncekini (ve verilen kararları) koru.
          lastScanStatus = ScanStatus.duplicate;
          return old;
        }
        if (diff <= math.max(2, answers.length ~/ 10)) {
          // Aynı kâğıdın yeniden okunuşu (birkaç işaret düzeltilmiş): yerine geçer.
          lastScanStatus = ScanStatus.replaced;
          openScores = old.openScores;
          _deleteImage(old);
          sheets.remove(old);
        } else {
          // Aynı numarayla bambaşka cevaplar: büyük olasılıkla numarası yanlış
          // işaretlenmiş başka bir öğrenci ya da öğrencinin başka bir derste
          // doldurduğu (yanlış dersin formuna işaretlenmiş) kâğıt. Hangisinin
          // bu sınavın kâğıdı olduğuna cevap anahtarına uyum karar verir:
          // yeni kâğıt anahtara açıkça daha çok uyuyorsa öğrenciye o yazılır,
          // eskisi kontrole düşer. Yoksa eskiye dokunulmaz, yeni kontrole alınır.
          final n = target.questions.length;
          final newFit = keyFit(target, answers, booklet), oldFit = keyFit(target, old.answers, old.booklet);
          if (newFit - oldFit >= math.max(4, (n * 0.25).ceil())) {
            final i = sheets.indexOf(old);
            sheets[i] = Sheet.fromJson({
              ...old.toJson(),
              'studentId': null,
              'readNumber': st.number,
            });
            lastScanStatus = ScanStatus.added;
          } else {
            lastScanStatus = ScanStatus.conflict;
            studentId = null;
          }
        }
      }
    }
    final sheet = Sheet(
      examId: target.id,
      studentId: studentId,
      answers: answers,
      booklet: booklet,
      openScores: openScores,
      readNumber: studentId == null || auto != null ? (r.numberPattern ?? r.studentNumber) : null,
      readName: studentId == null || auto != null ? r.name : null,
      fields: r.fields,
      mini: r.mini,
      classicForm: target.idFields.any && !r.mini && !r.idForm && target.templateId == null && !target.kidForm,
      autoMatch: studentId == null ? null : auto,
      unplaced: unplaced,
      bookletIssue: bookletIssue,
    );
    sheets.add(sheet);
    _changed();
    return sheet;
  }

  /// A sırasıyla saklanan cevapların [booklet] kitapçığının anahtarına göre
  /// doğru sayısı (iptal edilen sorular sayılmaz).
  static int keyFit(Exam exam, List<Answer> answers, int booklet) {
    var c = 0;
    for (var i = 0; i < exam.questions.length && i < answers.length; i++) {
      final q = exam.questionAt(booklet, i);
      final m = answers[i].marked;
      if (!q.cancelled && m.isNotEmpty && m.length == q.correct.length && m.containsAll(q.correct)) c++;
    }
    return c;
  }

  /// Öğrencisi bulunamayan kâğıdın cevapları kendi sınavının anahtarına
  /// uymuyor da aynı yapıdaki başka bir sınavın anahtarına açıkça daha çok
  /// uyuyorsa o sınav (öğrenci kâğıdı başka bir dersin formuna doldurmuş ya
  /// da kâğıt başka dersin destesine karışmış). Dönen: (sınav, o sınavdaki
  /// doğru, kendi sınavındaki doğru); yoksa null.
  (Exam, int, int)? betterFittingExam(Sheet sheet) {
    final exam = examById(sheet.examId);
    if (exam == null || exam.questions.length < 5) return null;
    final own = [for (var b = 0; b < exam.bookletCount; b++) keyFit(exam, exam.toMasterOrder(b, exam.toPrintedOrder(sheet.booklet, sheet.answers)), b)].reduce(math.max);
    final printed = exam.toPrintedOrder(sheet.booklet, sheet.answers);
    (Exam, int)? best;
    final seen = <String>{};
    for (final e in exams) {
      if (e.id == exam.id || e.questionCount != exam.questionCount || e.choiceCount != exam.choiceCount) continue;
      // Ortak sınavın şubeleri aynı anahtarlıdır; her anahtar bir kez denenir.
      final sig = '${e.name}|${e.commonId ?? e.id}';
      if (!seen.add(sig) || (exam.commonId != null && e.commonId == exam.commonId)) continue;
      for (var b = 0; b < e.bookletCount; b++) {
        final f = keyFit(e, e.toMasterOrder(b, printed), b);
        if (best == null || f > best.$2) best = (e, f);
      }
    }
    if (best == null) return null;
    final n = exam.questions.length;
    if (best.$2 - own < math.max(4, (n * 0.25).ceil()) || own > n * 0.4) return null;
    return (best.$1, best.$2, own);
  }

  /// Basılı sırayla okunan cevaplar her kitapçığa göre kaç doğru eder?
  /// (Kitapçık türü işaretlenmemiş kâğıtta hangi kitapçık olduğunu tahmin
  /// etmek için.)
  static List<int> bookletFit(Exam exam, List<Answer> printed) => [
        for (var b = 0; b < exam.bookletCount; b++)
          () {
            final master = exam.toMasterOrder(b, printed);
            var n = 0;
            for (var i = 0; i < master.length && i < exam.questions.length; i++) {
              final q = exam.questionAt(b, i);
              final m = master[i].marked;
              if (!q.cancelled && m.isNotEmpty && q.correct.isNotEmpty && m.length == q.correct.length && m.containsAll(q.correct)) n++;
            }
            return n;
          }(),
      ];

  /// Cevaplara en çok uyan kitapçık (eşitlikte A).
  static int bestBooklet(Exam exam, List<Answer> printed) {
    final fit = bookletFit(exam, printed);
    var best = 0;
    for (var b = 1; b < fit.length; b++) {
      if (fit[b] > fit[best]) best = b;
    }
    return best;
  }

  /// Kâğıdın kitapçığını değiştirir (öğretmen kontrolde seçti): cevaplar
  /// yeni kitapçığın sırasına göre yeniden dizilir, uyarı kalkar.
  Sheet setSheetBooklet(Sheet sheet, int booklet) {
    final exam = examById(sheet.examId);
    if (exam == null) return sheet;
    final printed = exam.toPrintedOrder(sheet.booklet, sheet.answers);
    final updated = sheet.copyWith(
      booklet: booklet,
      answers: booklet == sheet.booklet ? sheet.answers : exam.toMasterOrder(booklet, printed),
      clearBookletIssue: true,
    );
    replaceSheet(sheet, updated);
    return updated;
  }

  /// İşaretli kâğıt görüntüleri: düzleştirilmiş fotoğraf, yalnızca bu cihazda.
  Directory? get _imageDir =>
      _file == null ? null : Directory('${_file!.parent.path}${Platform.pathSeparator}kagitlar');

  File? sheetImageFile(Sheet s) {
    final d = _imageDir;
    if (d == null || s.imageId == null) return null;
    final f = File('${d.path}${Platform.pathSeparator}${s.imageId}.jpg');
    return f.existsSync() ? f : null;
  }

  /// Okunan kâğıdın görüntüsünü kaydeder ve kâğıda bağlar.
  Future<Sheet?> attachSheetImage(Sheet sheet, Uint8List jpeg) async {
    final d = _imageDir;
    if (d == null) return null;
    // Kâğıt bu arada başka bir hâle geçmiş olabilir (ör. sınıf listesinden
    // öğrencisi bulundu): aynı cevap listesini taşıyan kâğıt aranır.
    int find() {
      final i = sheets.indexOf(sheet);
      return i >= 0 ? i : sheets.indexWhere((s) => identical(s.answers, sheet.answers));
    }
    if (find() < 0) return null;
    await d.create(recursive: true);
    final id = '${DateTime.now().microsecondsSinceEpoch.toRadixString(36)}${_rnd.nextInt(1 << 20).toRadixString(36)}';
    await File('${d.path}${Platform.pathSeparator}$id.jpg').writeAsBytes(jpeg, flush: true);
    final j = find();
    if (j < 0) return null;
    _deleteImage(sheets[j]);
    final updated = sheets[j].copyWith(imageId: id);
    sheets[j] = updated;
    _changed();
    return updated;
  }

  void _deleteImage(Sheet s) {
    final f = sheetImageFile(s);
    if (f == null) return;
    try {
      f.deleteSync();
    } catch (_) {}
  }

  // ———————————————————————————— Okunamayan kâğıtlar

  File? unreadImageFile(UnreadScan u) {
    final d = _imageDir;
    if (d == null || u.imageId == null) return null;
    final f = File('${d.path}${Platform.pathSeparator}${u.imageId}.jpg');
    return f.existsSync() ? f : null;
  }

  /// Okunamayan kâğıdı görüntüsüyle saklar (aynı görüntü iki kez eklenmez).
  Future<UnreadScan> addUnreadScan(String examId, String source, String reason,
      {String? region, String? cause, Uint8List? jpeg}) async {
    String? imageId;
    final d = _imageDir;
    if (jpeg != null && d != null) {
      await d.create(recursive: true);
      imageId = 'u${DateTime.now().microsecondsSinceEpoch.toRadixString(36)}${_rnd.nextInt(1 << 20).toRadixString(36)}';
      await File('${d.path}${Platform.pathSeparator}$imageId.jpg').writeAsBytes(jpeg, flush: true);
    }
    final u = UnreadScan(
      id: 'u${DateTime.now().microsecondsSinceEpoch.toRadixString(36)}${_rnd.nextInt(1 << 16).toRadixString(36)}',
      examId: examId,
      source: source,
      reason: reason,
      region: region,
      cause: cause,
      time: DateTime.now(),
      imageId: imageId,
    );
    unreadScans.add(u);
    _changed();
    return u;
  }

  /// Okunamayan kâğıdın görüntüsünü yenisiyle değiştirir (ör. elle
  /// döndürülmüş hâli). Yeni dosya adı verilir: ekrandaki eski görüntü
  /// önbellekte kalmasın.
  Future<UnreadScan?> replaceUnreadImage(UnreadScan u, Uint8List jpeg) async {
    final d = _imageDir;
    final i = unreadScans.indexWhere((x) => x.id == u.id);
    if (d == null || i < 0) return null;
    await d.create(recursive: true);
    final id = 'u${DateTime.now().microsecondsSinceEpoch.toRadixString(36)}${_rnd.nextInt(1 << 20).toRadixString(36)}';
    await File('${d.path}${Platform.pathSeparator}$id.jpg').writeAsBytes(jpeg, flush: true);
    final old = unreadImageFile(unreadScans[i]);
    try {
      old?.deleteSync();
    } catch (_) {}
    final updated = unreadScans[i].copyWith(imageId: id);
    unreadScans[i] = updated;
    _changed();
    return updated;
  }

  /// Bu sınavın (ve toplu okumada aynı ortak sınavın) okunamayan kâğıtları.
  List<UnreadScan> unreadOf(Exam exam) => unreadScans.where((u) => u.examId == exam.id).toList();

  void removeUnreadScan(UnreadScan u, {bool keepImage = false}) {
    unreadScans.removeWhere((x) => x.id == u.id);
    if (!keepImage) {
      final f = unreadImageFile(u);
      try {
        f?.deleteSync();
      } catch (_) {}
    }
    _changed();
  }

  /// Ekrandan (kâğıtsız) sınavda teslim edilen kâğıt: öğrencinin bu sınavdaki
  /// önceki kâğıdının (varsa) yerine geçer. Cevaplar zaten A sırasındadır.
  Sheet addScreenSheet(Sheet sheet) {
    for (final old in sheets.where((s) => s.examId == sheet.examId && s.studentId == sheet.studentId)) {
      _deleteImage(old);
    }
    sheets.removeWhere((s) => s.examId == sheet.examId && s.studentId == sheet.studentId);
    sheets.add(sheet);
    _changed();
    return sheet;
  }

  /// Okunamayan kâğıdın cevaplarını öğretmen elle girdi: öğrenciye kâğıt
  /// eklenir (varsa eskisinin yerine), görüntü kâğıda taşınır ve kâğıt
  /// okunamayanlar listesinden çıkar. [printed] kâğıtta yazılı sırayla
  /// (kitapçığın kendi sırası) cevaplardır.
  Sheet addManualSheet(Exam exam, String studentId, List<Answer> printed, {int booklet = 0, UnreadScan? from}) {
    var target = exam;
    final st = students.where((s) => s.id == studentId).firstOrNull;
    if (st != null && st.className != exam.className) {
      target = classGroupOf(exam).where((e) => e.className == st.className).firstOrNull ?? exam;
    }
    final answers = [
      for (final a in target.toMasterOrder(booklet, printed)) Answer(a.state, a.marked, confirmed: true),
    ];
    for (final old in sheets.where((s) => s.examId == target.id && s.studentId == studentId)) {
      _deleteImage(old);
    }
    sheets.removeWhere((s) => s.examId == target.id && s.studentId == studentId);
    final sheet = Sheet(
      examId: target.id,
      studentId: studentId,
      answers: answers,
      booklet: booklet,
      imageId: from?.imageId,
      autoMatch: 'manual',
    );
    sheets.add(sheet);
    if (from != null) unreadScans.removeWhere((x) => x.id == from.id);
    _changed();
    return sheet;
  }

  /// Hiçbir kâğıda bağlı olmayan görüntüleri siler.
  void _cleanImages() {
    final d = _imageDir;
    if (d == null || !d.existsSync()) return;
    final used = {
      for (final s in sheets) if (s.imageId != null) '${s.imageId}.jpg',
      for (final u in unreadScans) if (u.imageId != null) '${u.imageId}.jpg',
    };
    for (final f in d.listSync().whereType<File>()) {
      if (!used.contains(f.uri.pathSegments.last)) {
        try {
          f.deleteSync();
        } catch (_) {}
      }
    }
  }

  FormTemplate? templateById(String? id) => id == null ? null : templates.where((t) => t.id == id).firstOrNull;

  /// Şablonu ekler ya da günceller.
  void saveTemplate(FormTemplate t) {
    final i = templates.indexWhere((x) => x.id == t.id);
    if (i >= 0) {
      templates[i] = t;
    } else {
      templates.add(t);
    }
    _changed();
  }

  /// Şablonu siler; onu kullanan sınavlar Netice formuna döner.
  void deleteTemplate(String id) {
    templates.removeWhere((t) => t.id == id);
    for (var i = 0; i < exams.length; i++) {
      if (exams[i].templateId == id) exams[i] = exams[i].copyWith(clearTemplate: true);
    }
    _changed();
  }

  /// Seçilen şablonları kaldırır; onları kullanan sınavlar Netice formuna
  /// döner. [restoreTemplates] şablonları ve sınav bağlantılarını geri koyar.
  RemovedTemplates removeTemplates(Iterable<String> ids) {
    final set = ids.toSet();
    final removed = RemovedTemplates(
      [for (var i = 0; i < templates.length; i++) if (set.contains(templates[i].id)) (i, templates[i])],
      {for (final e in exams) if (set.contains(e.templateId)) e.id: e.templateId!},
    );
    templates.removeWhere((t) => set.contains(t.id));
    for (var i = 0; i < exams.length; i++) {
      if (set.contains(exams[i].templateId)) exams[i] = exams[i].copyWith(clearTemplate: true);
    }
    _changed();
    return removed;
  }

  void restoreTemplates(RemovedTemplates r) {
    for (final (i, t) in r.templates) {
      if (templates.any((x) => x.id == t.id)) continue;
      templates.insert(i.clamp(0, templates.length), t);
    }
    for (var i = 0; i < exams.length; i++) {
      final id = r.examLinks[exams[i].id];
      if (id != null && exams[i].templateId == null) exams[i] = exams[i].copyWith(templateId: id);
    }
    _changed();
  }

  /// Son [addScan] çağrısının sonucu (arayüz uyarıları için).
  ScanStatus lastScanStatus = ScanStatus.added;

  /// İki cevap listesinde işaretleri farklı olan soru sayısı.
  static int differingAnswers(List<Answer> a, List<Answer> b) {
    var d = (a.length - b.length).abs();
    for (var i = 0; i < math.min(a.length, b.length); i++) {
      final x = a[i].marked, y = b[i].marked;
      if (x.length != y.length || !x.containsAll(y)) d++;
    }
    return d;
  }

  /// Kontroldeki kâğıdı öğrenciye verir; öğrencinin bu sınavda başka kâğıdı
  /// varsa o silinir (yeni kâğıt onun yerine geçer). Öğrenci aynı ortak
  /// sınavın başka bir sınıfındansa kâğıt o sınıfın sınavına taşınır.
  void assignSheet(Sheet sheet, String studentId) {
    final i = sheets.indexOf(sheet);
    if (i < 0) return;
    var examId = sheet.examId;
    final st = students.where((s) => s.id == studentId).firstOrNull;
    final exam = examById(sheet.examId);
    if (st != null && exam != null && st.className != exam.className) {
      final sib = classGroupOf(exam).where((e) => e.className == st.className).firstOrNull;
      if (sib != null) examId = sib.id;
    }
    for (final old in sheets.where((s) => s.examId == examId && s.studentId == studentId && !identical(s, sheet))) {
      _deleteImage(old);
    }
    sheets.removeWhere((s) => s.examId == examId && s.studentId == studentId && !identical(s, sheet));
    sheets[sheets.indexOf(sheet)] =
        sheet.copyWith(examId: examId, studentId: studentId, clearAutoMatch: true, unplaced: false);
    _changed();
  }

  /// Aynı ortak sınavın aynı yapıdaki (soru, şık, kitapçık) bütün sınıfları,
  /// sınıf adına göre sıralı (9-A, 9-B … 10-A). Ortak değilse yalnız kendisi.
  List<Exam> classGroupOf(Exam exam) {
    if (exam.commonId == null) return [exam];
    return exams
        .where((e) =>
            e.commonId == exam.commonId &&
            e.questionCount == exam.questionCount &&
            e.choiceCount == exam.choiceCount &&
            e.bookletCount == exam.bookletCount)
        .toList()
      ..sort((a, b) => compareClassNames(a.className, b.className));
  }

  /// Sınıf adlarını doğal sırayla karşılaştırır: "9-B" < "10-A", "9-A" < "9-B".
  static int compareClassNames(String a, String b) {
    final re = RegExp(r'\d+|\D+');
    final x = re.allMatches(a.toUpperCase()).map((m) => m[0]!).toList();
    final y = re.allMatches(b.toUpperCase()).map((m) => m[0]!).toList();
    for (var i = 0; i < math.min(x.length, y.length); i++) {
      final nx = int.tryParse(x[i]), ny = int.tryParse(y[i]);
      final c = nx != null && ny != null ? nx.compareTo(ny) : x[i].compareTo(y[i]);
      if (c != 0) return c;
    }
    return x.length.compareTo(y.length);
  }

  /// Toplu okumada okunan kâğıdın sınıfını ve öğrencisini bulur. Önce kesin
  /// bilgiler (tam numara, tam kimlik no, tam ad) bütün sınıf listelerinde
  /// aranır; birden çok sınıfta aynı numara varsa ad ya da kimlik no ayırır.
  /// Kesin bulunamazsa eksik okunan rakam/ada uyan, kâğıdı gelmemiş tek
  /// öğrenci aranır. Tek sonuç yoksa null (sınıfı öğretmen seçer).
  (Exam, Student, String?)? placeInGroup(List<Exam> group, OmrResult r) {
    final numbers = {
      if (r.studentNumber != null && !r.studentNumber!.contains('?')) int.tryParse(r.studentNumber!),
      for (final o in r.otherNumbers) int.tryParse(o),
    }.whereType<int>();
    final coded = r.code?.studentNumber;
    final readName = r.name;
    final nid = r.nationalId;
    bool nameFits(Student s) =>
        readName != null && !readName.contains('?') && (nameDistance(readName, s.fullName) ?? 99) <= 2;
    bool idFits(Student s) =>
        nid != null && !nid.contains('?') && s.nationalId.isNotEmpty && IdFields.normalizeId(s.nationalId) == nid;

    // 1) Tam numara (formda işaretlenen; yoksa öğrenciye özel formun kodu).
    for (final (n, fromCode) in [for (final n in numbers) (n, false), if (coded != null) (coded, true)]) {
      final hits = [
        for (final e in group)
          for (final s in studentsOf(e.className))
            if (fromCode ? FormCode.matches(s.number, n) : int.tryParse(s.number) == n) (e, s)
      ];
      if (hits.length == 1) return (hits.first.$1, hits.first.$2, null);
      if (hits.length > 1) {
        // Aynı numara birden çok sınıfta: ad ya da kimlik no ayırır.
        final narrowed = hits.where((h) => idFits(h.$2) || nameFits(h.$2)).toList();
        if (narrowed.length == 1) return (narrowed.first.$1, narrowed.first.$2, null);
        return null;
      }
    }
    // 2) Kimlik numarası.
    if (nid != null) {
      final hits = <(Exam, Student, bool)>[];
      for (final e in group) {
        final (found, exact) = studentByNationalId(e.className, nid);
        if (found != null) hits.add((e, found, exact));
      }
      if (hits.length == 1) return (hits.first.$1, hits.first.$2, hits.first.$3 ? null : 'id');
      if (hits.length > 1) return null;
    }
    // 3) Formdaki ad soyad.
    if (readName != null) {
      final hits = [
        for (final e in group)
          if (studentByReadName(e.className, readName) case final s?) (e, s)
      ];
      if (hits.length == 1) return (hits.first.$1, hits.first.$2, null);
      if (hits.length > 1) return null;
    }
    // 4) Eksik okunan numara/ad: kâğıdı gelmemiş öğrenciler arasında tek uyan.
    final pattern = r.numberPattern ?? r.studentNumber;
    final guesses = <(Exam, Student, String?)>[];
    for (final e in group) {
      final (found, how) = inferStudent(e, pattern, readName);
      if (found != null) guesses.add((e, found, how));
    }
    if (guesses.length == 1) return guesses.first;
    final exact = guesses.where((g) => g.$3 == 'number').toList();
    return exact.length == 1 ? exact.first : null;
  }

  /// Sınıfı bulunamayan kâğıdın okunan numarasının hangi sınıflarda geçtiği
  /// (aynı numara birden çok sınıfta varsa öğretmene gösterilir).
  List<String> classesWithNumber(List<Exam> group, String? read) {
    final n = read == null || read.contains('?') ? null : int.tryParse(read);
    if (n == null) return const [];
    return [
      for (final e in group)
        if (studentsOf(e.className).any((s) => int.tryParse(s.number) == n)) e.className
    ];
  }

  /// Toplu okumada sınıfı bulunamayan kâğıtlar (bu sınıf grubunda).
  List<Sheet> unplacedIn(List<Exam> group) {
    final ids = {for (final e in group) e.id};
    return sheets.where((s) => s.unplaced && s.studentId == null && ids.contains(s.examId)).toList();
  }

  /// Toplu okuma bittikten sonra sınıfı bulunamayan kâğıtları tamamlar:
  /// okunan (eksik) rakam/ada uyan, kâğıdı gelmemiş tek öğrenci bütün
  /// sınıflarda aranır; kalan tek kâğıt ve bütün sınıflarda kâğıdı gelmeyen
  /// tek öğrenci varsa ona verilir. Dönen: eski kâğıt → yeni hâli.
  Map<Sheet, Sheet> resolveUnplaced(List<Exam> group) {
    final done = <Sheet, Sheet>{};
    void give(Sheet sheet, Exam e, Student st, String how) {
      final i = sheets.indexOf(sheet);
      if (i < 0) return;
      final updated = sheet.copyWith(examId: e.id, studentId: st.id, autoMatch: how, unplaced: false);
      sheets[i] = updated;
      done[sheet] = updated;
    }

    var changed = true;
    while (changed) {
      changed = false;
      for (final u in unplacedIn(group)) {
        final hits = <(Exam, Student, String)>[];
        for (final e in group) {
          final (st, how) = inferStudent(e, u.readNumber, u.readName);
          if (st != null) hits.add((e, st, how!));
        }
        // Tam uyan (yalnız okunamayan haneleri farklı) tek öğrenci, başka
        // sınıflardaki tek hane yakın adaylardan önce gelir.
        final exact = hits.where((h) => h.$3 == 'number').toList();
        final pick = hits.length == 1 ? hits.first : exact.length == 1 ? exact.first : null;
        if (pick != null) {
          give(u, pick.$1, pick.$2, pick.$3);
          changed = true;
        }
      }
      if (changed) continue;
      final missing = [
        for (final e in group)
          for (final st in missingStudents(e)) (e, st)
      ];
      if (mutualNear(unplacedIn(group), missing) case (final sh, final e, final st)) {
        give(sh, e, st, 'near');
        changed = true;
      }
    }
    final left = unplacedIn(group);
    if (left.length == 1) {
      final missing = [
        for (final e in group)
          for (final st in missingStudents(e)) (e, st)
      ];
      if (missing.length == 1) give(left.first, missing.first.$1, missing.first.$2, 'list');
    }
    if (done.isNotEmpty) _changed();
    return done;
  }

  /// Kayıtlı bütün sınavlarda öğrencisi bulunamayan kâğıtlar için eşleştirme
  /// kurallarını yeniden çalıştırır (program güncellenince eski kâğıtlar da
  /// yeni kurallarla eşleşsin). Dönen: öğrencisine verilen kâğıt sayısı.
  int rematchAll() {
    var n = 0;
    // Başka şubenin öğrencisine ait numara: o şubenin (aynı ortak sınavdaki)
    // sınavında kâğıdı yoksa oraya taşınır.
    for (final sh in sheets.where((s) => s.studentId == null).toList()) {
      final owner = ownerElsewhere(sh);
      final exam = examById(sh.examId);
      if (owner == null || exam == null || (int.tryParse(owner.number) ?? 0) < 100000) continue;
      final sib = classGroupOf(exam).where((e) => e.id != exam.id && studentsOf(e.className).any((x) => x.id == owner.id)).firstOrNull;
      if (sib == null || sheetsOf(sib.id).any((x) => x.studentId == owner.id)) continue;
      assignSheet(sh, owner.id);
      n++;
    }
    // Bir rakamı yanlış okunmuş numara: yalnız karşılıklı tek yakın eşleşme
    // (okuma sırasındaki tahmin kuralları zaten çalıştı; burada zincirleme
    // tahmin yapılmaz).
    final seen = <String>{};
    for (final e in [...exams]) {
      final g = classGroupOf(e);
      final key = g.map((x) => x.id).join('|');
      if (!seen.add(key)) continue;
      while (true) {
        final open = [
          for (final x in g)
            for (final sh in sheetsOf(x.id))
              if (sh.studentId == null && conflictOwner(sh) == null) sh,
        ];
        if (open.isEmpty) break;
        final missing = [
          for (final x in g)
            if (sheetsOf(x.id).any((sh) => sh.studentId != null))
              for (final st in missingStudents(x)) (x, st)
        ];
        final hit = mutualNear(open, missing);
        if (hit == null) break;
        final (sh, x, st) = hit;
        final i = sheets.indexOf(sh);
        sheets[i] = sh.copyWith(examId: x.id, studentId: st.id, autoMatch: 'near', unplaced: false);
        n++;
      }
    }
    if (n > 0) _changed();
    return n;
  }

  /// Numarası eksik/okunamayan kâğıdın sahibini sınıf listesinden bulur.
  /// Yalnız bu sınavda kâğıdı olmayan öğrencilere bakılır:
  /// - okunan rakamlara ('?' her rakama uyar, en az 2 rakam okunmuş) uyan tek öğrenci → 'number';
  /// - uyan yoksa, en az 6 rakam okunmuşsa tek hane farkla uyan tek öğrenci → 'near';
  /// - birden çok uyan varsa ya da numara hiç yoksa okunan ada en yakın tek öğrenci → 'name'.
  (Student?, String?) inferStudent(Exam exam, String? pattern, String? name) {
    final taken = sheetsOf(exam.id).map((s) => s.studentId).whereType<String>().toSet();
    final free = studentsOf(exam.className).where((s) => !taken.contains(s.id)).toList();
    if (free.isEmpty) return (null, null);
    var cands = free;
    final known = pattern == null ? 0 : pattern.split('').where((c) => c != '?').length;
    if (pattern != null && known >= 2) {
      cands = free.where((s) => numberDistance(pattern, s.number) == 0).toList();
      if (cands.length == 1) return (cands.first, 'number');
      if (cands.isEmpty) {
        // Öğrenci bir haneyi yanlış kodlamış olabilir (0 yerine 9): en az 6
        // rakamı okunan numaraya tek hane farkla uyan tek öğrenci.
        if (known >= 6) {
          // Numara sola yaslanarak kodlanmış (10 haneli alanda baştaki
          // sıfırlar yazılmadan, kalan kutular rastgele dolmuş): okunan
          // rakamlar kâğıdı gelmeyen tek öğrencinin numarasıyla başlıyor.
          final digits = pattern.replaceFirst(RegExp(r'^0+'), '');
          if (pattern.length >= 8 && !pattern.startsWith('0')) {
            final left = free.where((s) {
              final no = s.number.replaceFirst(RegExp(r'^0+'), '');
              return no.length >= 6 && digits.length > no.length && digits.startsWith(no);
            }).toList();
            if (left.length == 1) return (left.first, 'left');
          }
          final near = free.where((s) => numberDistance(pattern, s.number) == 1).toList();
          if (near.length == 1) return (near.first, 'near');
          // Birden çok öğrenci tek hane farkla uyuyor: okunan ad ayırır.
          if (near.length > 1 && name != null) {
            final byName = _closestByName(near, name);
            if (byName != null) return (byName, 'name');
          }
        }
        return (null, null);
      }
    }
    if (name == null) return (null, null);
    final byName = _closestByName(cands, name);
    return byName == null ? (null, null) : (byName, 'name');
  }

  /// Okunan ada açık farkla en yakın tek öğrenci (en çok 2 harf farkı).
  Student? _closestByName(List<Student> cands, String name) {
    final letters = normalizeName(name.replaceAll('?', '')).length;
    if (letters < 4) return null;
    final scored = [
      for (final s in cands)
        if (nameDistance(name, s.fullName) case final d?) (s, d)
    ]..sort((a, b) => a.$2.compareTo(b.$2));
    if (scored.isEmpty || scored.first.$2 > 2) return null;
    // En yakın ad açık farkla öne çıkmalı.
    if (scored.length > 1 && scored[1].$2 <= scored.first.$2 + 1) return null;
    return scored.first.$1;
  }

  /// Numarası bir rakamı yanlış okunmuş/kodlanmış kâğıtlar için karşılıklı
  /// tek eşleşme: kâğıdın (en az 6 rakamı okunmuş) numarası kâğıdı gelmeyen
  /// öğrencilerden yalnız birine tek hane farkla uyuyor ve o öğrenciye de
  /// eşleşmeyen kâğıtlardan yalnız bu kâğıt bu kadar yakınsa ikisi eşleşir.
  /// [missing]: (sınav, öğrenci) çiftleri; [open]: eşleşmeyen kâğıtlar.
  static (Sheet, Exam, Student)? mutualNear(List<Sheet> open, List<(Exam, Student)> missing) {
    bool near(Sheet sh, Student st) {
      final read = sh.readNumber;
      if (read == null || read.split('').where((c) => c != '?').length < 6) return false;
      final d = numberDistance(read, st.number);
      return d != null && d <= 1;
    }

    for (final sh in open) {
      final c = missing.where((m) => near(sh, m.$2)).toList();
      if (c.length != 1) continue;
      if (open.where((o) => near(o, c.first.$2)).length != 1) continue;
      return (sh, c.first.$1, c.first.$2);
    }
    return null;
  }

  /// Okuma bittikten sonra eşleşmeyen kâğıtları sınıf listesinden tamamlar.
  /// Önce okunan rakam/ada uyan tek öğrenci aranır; sonra eleme yapılır:
  /// eşleşmeyen kâğıt sayısı kâğıdı gelmeyen öğrenci sayısına eşitse (ör. 41
  /// kişilik sınıfta 40 kâğıt eşleşti, 1 kâğıt eşleşmedi ve 1 öğrenci kaldı)
  /// kâğıt o öğrenciye verilir. Çakışan (başkasının numarasını taşıyan)
  /// kâğıtlara dokunulmaz. Dönen: eski kâğıt → öğrenciye verilen yeni hâli.
  Map<Sheet, Sheet> resolveUnmatched(Exam exam) {
    final done = <Sheet, Sheet>{};
    void give(Sheet sheet, Student st, String how) {
      final i = sheets.indexOf(sheet);
      if (i < 0) return;
      final updated = sheet.copyWith(studentId: st.id, autoMatch: how);
      sheets[i] = updated;
      done[sheet] = updated;
    }

    List<Sheet> open() =>
        sheetsOf(exam.id).where((s) => s.studentId == null && !s.unplaced && conflictOwner(s) == null).toList();
    var changed = true;
    while (changed) {
      changed = false;
      for (final u in open()) {
        final (st, how) = inferStudent(exam, u.readNumber, u.readName);
        if (st != null) {
          give(u, st, how!);
          changed = true;
        }
      }
      if (changed) continue;
      final u = open();
      final m = missingStudents(exam);
      if (mutualNear(u, [for (final st in m) (exam, st)]) case (final sh, _, final st)) {
        give(sh, st, 'near');
        changed = true;
        continue;
      }
      if (u.isEmpty || u.length != m.length) break;
      // Her kâğıdın uyabileceği öğrenciler: okunan rakamlardan en çok biri
      // farklı (tek kâğıt kaldıysa rakam şartı yok), ad belirgin şekilde farklı değil.
      bool fits(Sheet sh, Student st) {
        final read = sh.readNumber;
        final d = read == null ? null : numberDistance(read, st.number);
        if (u.length > 1 && d != null && d > 1) return false;
        final nm = sh.readName;
        if (nm != null && normalizeName(nm.replaceAll('?', '')).length >= 6) {
          final nd = nameDistance(nm, st.fullName);
          if (nd != null && nd > 4) return false;
        }
        return true;
      }

      for (final sh in u) {
        final c = m.where((st) => fits(sh, st)).toList();
        if (c.length == 1 && u.where((o) => fits(o, c.first)).length == 1) {
          give(sh, c.first, 'list');
          changed = true;
          break;
        }
      }
    }
    if (done.isNotEmpty) _changed();
    return done;
  }

  /// Okunan numarası birebir tutan ve bu sınavda zaten kâğıdı olan öğrenci
  /// (çakışan kâğıt için "öncekinin yerine geçsin" seçeneği).
  Student? conflictOwner(Sheet sheet) {
    final read = sheet.readNumber;
    final exam = examById(sheet.examId);
    if (read == null || read.contains('?') || exam == null) return null;
    final have = sheetsOf(exam.id).map((s) => s.studentId).toSet();
    return studentsOf(exam.className)
        .where((s) => have.contains(s.id) && numberDistance(read, s.number) == 0)
        .firstOrNull;
  }

  /// Öğrencisi bulunamayan kâğıdın okunan numarası tam olarak başka bir
  /// sınıftaki tek öğrenciye aitse o öğrenci (kâğıt başka sınıfın sınavına
  /// okutulmuş). Numaralar karşılaştırılırken baştaki sıfırlar yok sayılır.
  Student? ownerElsewhere(Sheet sheet) {
    final hits = ownersElsewhere(sheet);
    return hits.length == 1 ? hits.first : null;
  }

  /// Okunan numarası tam olarak tutan, başka sınıflardaki bütün öğrenciler.
  /// Birden çoksa aynı numara öğrenci listesinde iki (ya da daha çok) sınıfta
  /// kayıtlıdır (çoğu zaman aynı öğrenci iki kez eklenmiştir).
  List<Student> ownersElsewhere(Sheet sheet) {
    final read = sheet.readNumber;
    final exam = examById(sheet.examId);
    if (read == null || read.contains('?') || exam == null) return const [];
    final n = int.tryParse(read);
    if (n == null) return const [];
    final mine = groupKey(exam.className);
    return students.where((x) => int.tryParse(x.number) == n && groupKey(x.className) != mine).toList()
      ..sort((a, b) => compareClassNames(a.className, b.className));
  }

  /// Aynı numarayla birden çok sınıfta kayıtlı öğrenciler (numara → kayıtlar).
  Map<int, List<Student>> duplicateNumbers() {
    final by = <int, List<Student>>{};
    for (final s in students) {
      final n = int.tryParse(s.number);
      if (n == null || n == 0) continue;
      by.putIfAbsent(n, () => []).add(s);
    }
    by.removeWhere((_, v) => v.map((x) => groupKey(x.className)).toSet().length < 2);
    return by;
  }

  /// Bu sınavda kâğıdı okutulmamış öğrenciler.
  /// Numarası okunan numaraya çok yakın (tek hane farklı ya da iki komşu
  /// hanesi yer değiştirmiş: 32 yerine 23) ve kâğıdı henüz gelmemiş
  /// öğrenciler. Aynı numaralı iki kâğıt çıktığında asıl sahibi önerilir.
  List<Student> nearMissing(Sheet sheet) {
    final exam = examById(sheet.examId);
    final read = sheet.readNumber;
    if (exam == null || read == null || read.split('').where((c) => c != '?').length < 6) return const [];
    bool swapped(String number) {
      final digits = number.replaceAll(RegExp(r'\D'), '').replaceFirst(RegExp(r'^0+(?=\d)'), '');
      if (digits.isEmpty || digits.length > read.length) return false;
      final n = digits.padLeft(read.length, '0');
      final diff = [for (var i = 0; i < read.length; i++) if (read[i] != n[i]) i];
      return diff.length == 2 && diff[1] == diff[0] + 1 && read[diff[0]] == n[diff[1]] && read[diff[1]] == n[diff[0]];
    }

    return [
      for (final st in missingStudents(exam))
        if (numberDistance(read, st.number) == 1 || swapped(st.number)) st
    ];
  }

  List<Student> missingStudents(Exam exam) {
    final have = sheetsOf(exam.id).map((s) => s.studentId).toSet();
    return studentsOf(exam.className).where((s) => !have.contains(s.id)).toList();
  }

  /// Okunan kimlik numarasına uyan öğrenci. Tam okunduysa birebir eşleşen
  /// (exact = true); bir-iki hanesi okunamadıysa ('?') kalan hanelere uyan
  /// tek öğrenci (exact = false). Kimlik numarası girilmemiş öğrenciler atlanır.
  (Student?, bool) studentByNationalId(String className, String read) {
    final list = studentsOf(className).where((s) => s.nationalId.isNotEmpty).toList();
    if (list.isEmpty) return (null, false);
    String id(Student s) => IdFields.normalizeId(s.nationalId);
    if (!read.contains('?')) {
      final hit = list.where((s) => id(s) == read).toList();
      return (hit.length == 1 ? hit.first : null, true);
    }
    final known = read.split('').where((c) => c != '?').length;
    if (known < read.length - 2 || known < 4) return (null, false);
    bool fits(String id) {
      if (id.length != read.length) return false;
      for (var i = 0; i < read.length; i++) {
        if (read[i] != '?' && read[i] != id[i]) return false;
      }
      return true;
    }

    final hit = list.where((s) => fits(id(s))).toList();
    return (hit.length == 1 ? hit.first : null, false);
  }

  /// Sınıf/şube karşılaştırması için: "9-A", "9/A", "9. Sınıf A Şubesi" → "9A";
  /// "09" → "9"; "9-İ" → "9I".
  static String groupKey(String s) {
    var u = s.toUpperCase().replaceAll(RegExp(r'SINIF[Iİ]?|ŞUBES[Iİ]|ŞUBE|CLASS|GRADE|GRU[PB]'), '');
    u = u.replaceAll(RegExp(r'[^\p{L}\p{N}]', unicode: true), '');
    // Türkçe "İ" şubesi formdaki "I" harfiyle aynı sayılır.
    u = u.replaceAll('İ', 'I');
    return u.replaceFirst(RegExp(r'^0+(?=\d)'), '');
  }

  /// Ad karşılaştırması için: büyük harf, yalnız harfler. I/İ/ı/i aynı sayılır:
  /// öğrenci listesi başka dilde yazılmış olabilir (Emine ↔ EMİNE).
  static String normalizeName(String s) => s
      .replaceAll(RegExp('[iıİ]'), 'I')
      .toUpperCase()
      .replaceAll(RegExp(r'[^\p{L}]', unicode: true), '');

  /// Formdan okunan ada tam uyan tek öğrenci. Formdaki kutular bittiği için
  /// ad kısalmış olabilir: okunan ad (en az 6 harf) öğrencinin adının başıysa da uyar.
  Student? studentByReadName(String className, String read) {
    if (read.contains('?')) return null;
    final r = normalizeName(read);
    if (r.length < 4) return null;
    final list = studentsOf(className);
    final exact = list.where((s) => normalizeName(s.fullName) == r || normalizeName('${s.lastName}${s.firstName}') == r).toList();
    if (exact.length == 1) return exact.first;
    if (exact.length > 1 || r.length < 6) return null;
    final prefix = list.where((s) => normalizeName(s.fullName).startsWith(r)).toList();
    return prefix.length == 1 ? prefix.first : null;
  }

  /// Okunan ada benzerlik (düzeltme sayısı); karşılaştırılamıyorsa null.
  static int? nameDistance(String read, String full) {
    final a = normalizeName(read.replaceAll('?', '')), b = normalizeName(full);
    if (a.length < 3 || b.isEmpty) return null;
    final prev = List<int>.generate(b.length + 1, (i) => i);
    for (var i = 1; i <= a.length; i++) {
      var diag = prev[0];
      prev[0] = i;
      for (var j = 1; j <= b.length; j++) {
        final tmp = prev[j];
        prev[j] = math.min(math.min(prev[j] + 1, prev[j - 1] + 1), diag + (a[i - 1] == b[j - 1] ? 0 : 1));
        diag = tmp;
      }
    }
    return prev[b.length];
  }

  /// Eşleşmeyen kâğıt için olası öğrenciler: okunan numaraya en yakın olanlar
  /// (bu sınavda kâğıdı olmayanlar). Okunamayan rakamlar ('?') her rakama uyar;
  /// en fazla iki rakam farkı olanlar, en yakından uzağa sıralanır.
  List<Student> suggestStudents(Sheet sheet, {int limit = 3}) {
    final read = sheet.readNumber;
    final name = sheet.readName;
    final exam = examById(sheet.examId);
    if ((read == null && name == null) || exam == null) return const [];
    final taken = sheetsOf(exam.id).map((s) => s.studentId).toSet();
    final scored = <(Student, int)>[];
    for (final s in studentsOf(exam.className)) {
      if (taken.contains(s.id)) continue;
      final d = read == null ? null : numberDistance(read, s.number);
      if (d != null && d <= 2) {
        scored.add((s, d));
        continue;
      }
      // Okunan ada yakın adlar (en çok 3 harf farkı).
      final n = name == null ? null : nameDistance(name, s.fullName);
      if (n != null && n <= 3) scored.add((s, n + 1));
    }
    scored.sort((a, b) => a.$2.compareTo(b.$2));
    return [for (final e in scored.take(limit)) e.$1];
  }

  /// Okunan numara ile öğrenci numarası arasındaki rakam farkı; numara
  /// karşılaştırılamıyorsa null.
  static int? numberDistance(String read, String number) {
    // Listede numara başında sıfırlarla yazılmış olabilir (0023330001).
    final digits = number.replaceAll(RegExp(r'\D'), '').replaceFirst(RegExp(r'^0+(?=\d)'), '');
    if (digits.isEmpty || digits.length > read.length) return null;
    final n = digits.padLeft(read.length, '0');
    var d = 0;
    for (var i = 0; i < read.length; i++) {
      if (read[i] != '?' && read[i] != n[i]) d++;
    }
    // Hepsi okunamadıysa öneri anlamsız.
    if (!read.split('').any((c) => c != '?')) return null;
    return d;
  }

  void replaceSheet(Sheet old, Sheet updated) {
    final i = sheets.indexOf(old);
    if (i >= 0) sheets[i] = updated;
    _changed();
  }

  /// Örnek (kurgusal) veriyle ilk açılış: öğretmen sistemi hemen deneyebilir.
  /// Örnek veride gelişim, erken uyarı ve şube karşılaştırması görünsün
  /// diye: 9-A için daha eski bir quiz, 9-B şubesi için aynı quiz.
  void _seedExtra(int nA) {
    final rnd = math.Random(11);
    final topics = [tr('Hareket'), tr('Kuvvet'), tr('Enerji'), tr('Isı ve sıcaklık')];
    Exam tagged(Exam e) =>
        e.copyWith(questions: [for (final q in e.questions) q.copyWith(outcomeCode: topics[(q.no - 1) ~/ 5])]);
    List<Answer> answers(Exam e, double ability) => [
          for (var q = 0; q < e.questionCount; q++)
            () {
              final key = e.questions[q].correct.first;
              final roll = rnd.nextDouble();
              if (roll < ability) return Answer.choice(key);
              if (roll > 0.96) return const Answer.blank();
              return Answer.choice((key + 1 + rnd.nextInt(4)) % 5);
            }()
        ];

    // 9-A, Fizik Quiz 1: bazı öğrenciler bu sınavda daha iyiydi (düşüş örneği).
    final q1 = tagged(Exam.fromKeyString(
      id: 'demo_exam_q1',
      name: tr('Fizik Quiz 1 (örnek)'),
      className: '9-A',
      key: 'CABDEBCADEACBDECABED',
      date: DateTime.now().subtract(const Duration(days: 16)),
    ));
    exams.add(q1);
    for (var i = 0; i < nA; i++) {
      var ability = 0.35 + 0.6 * (nA - i) / nA;
      if (i % 6 == 5) ability = (ability + 0.3).clamp(0, 0.97);
      sheets.add(Sheet(examId: q1.id, studentId: 'demo_$i', answers: answers(q1, ability)));
    }

    // 9-B şubesi ve aynı Quiz 2.
    final namesB = _demoNames(18, 3) ?? [
      ['Aras', 'Yılmaz'], ['Beren', 'Şen'], ['Cem', 'Avcı'], ['Damla', 'Işık'], ['Eren', 'Toprak'],
      ['Feyza', 'Keskin'], ['Göktuğ', 'Sarı'], ['Hira', 'Ekinci'], ['Kaan', 'Uysal'], ['Melis', 'Aksoy'],
      ['Onur', 'Çakır'], ['Rana', 'Gök'], ['Sarp', 'Duman'], ['Tuana', 'Bayram'], ['Yiğit', 'Coşkun'],
      ['Zehra', 'Önal'], ['Alp', 'Karaca'], ['Bade', 'Tunç'],
    ];
    for (var i = 0; i < namesB.length; i++) {
      students.add(Student(
          id: 'demoB_$i', firstName: namesB[i][0], lastName: namesB[i][1], number: '${2040 + i}', className: '9-B'));
    }
    final q2b = tagged(Exam.fromKeyString(
      id: 'demo_exam_b',
      name: tr('Fizik Quiz 2 (örnek)'),
      className: '9-B',
      key: 'BDACEABDCEBADCEADBCE',
      date: DateTime.now().subtract(const Duration(days: 1)),
    ));
    exams.add(q2b);
    for (var i = 0; i < namesB.length; i++) {
      final ability = 0.45 + 0.5 * (namesB.length - i) / namesB.length;
      sheets.add(Sheet(examId: q2b.id, studentId: 'demoB_$i', answers: answers(q2b, ability)));
    }
  }

  /// Türkçe dışındaki dillerde örnek öğrenciler o dile uygun adlarla gelir.
  static List<List<String>>? _demoNames(int count, int shift) {
    final pool = _demoNamePool[L10n.code];
    if (pool == null) return null;
    final (first, last) = pool;
    // Rusçada kadın adlarıyla soyadı da dişil olur (Иванов → Иванова).
    String fit(String f, String l) => L10n.code == 'ru' && RegExp(r'[ая]$').hasMatch(f) && RegExp(r'(ов|ев|ин)$').hasMatch(l) ? '$lа' : l;
    return [
      for (var i = 0; i < count; i++)
        // Çince, Japonca ve Korecede soyadı önce yazılır.
        if (L10n.code == 'zh' || L10n.code == 'ja' || L10n.code == 'ko')
          [last[(i * 5 + i ~/ last.length + shift * 3) % last.length], first[(i + shift) % first.length]]
        else
          [
            first[(i + shift) % first.length],
            fit(first[(i + shift) % first.length], last[(i * 5 + i ~/ last.length + shift * 3) % last.length])
          ]
    ];
  }

  static const _demoNamePool = {
    'en': (
      ['Olivia', 'Liam', 'Emma', 'Noah', 'Ava', 'Jack', 'Mia', 'Leo', 'Grace', 'Oscar', 'Ella', 'Harry'],
      ['Smith', 'Jones', 'Taylor', 'Brown', 'Wilson', 'Evans', 'Walker', 'Clarke', 'Hughes', 'Wood', 'Hall', 'Green']
    ),
    'de': (
      ['Emma', 'Paul', 'Mia', 'Leon', 'Hannah', 'Felix', 'Lea', 'Jonas', 'Lina', 'Max', 'Sophie', 'Lukas'],
      ['Müller', 'Schmidt', 'Weber', 'Wagner', 'Becker', 'Hoffmann', 'Koch', 'Richter', 'Wolf', 'Klein', 'Braun', 'Krüger']
    ),
    'az': (
      ['Aysel', 'Elvin', 'Nigar', 'Orxan', 'Leyla', 'Tural', 'Günay', 'Rəşad', 'Səbinə', 'Kənan', 'Aytən', 'Murad'],
      ['Məmmədov', 'Əliyev', 'Həsənov', 'Hüseynov', 'Quliyev', 'İsmayılov', 'Rzayev', 'Kərimov', 'Abbasov', 'Nəsirov', 'Babayev', 'Cəfərov']
    ),
    'ar': (
      ['محمد', 'فاطمة', 'أحمد', 'مريم', 'علي', 'سارة', 'يوسف', 'نور', 'عمر', 'ليلى', 'خالد', 'هدى'],
      ['العلي', 'الحسن', 'السالم', 'الأحمد', 'الخطيب', 'المصري', 'النجار', 'الحداد', 'العمر', 'الزين', 'الشامي', 'الرفاعي']
    ),
    'es': (
      ['Lucía', 'Hugo', 'Martina', 'Mateo', 'Sofía', 'Pablo', 'Julia', 'Daniel', 'Paula', 'Álvaro', 'Elena', 'Diego'],
      ['García', 'López', 'Martínez', 'Sánchez', 'Pérez', 'Gómez', 'Ruiz', 'Díaz', 'Moreno', 'Muñoz', 'Romero', 'Navarro']
    ),
    'ru': (
      ['Анна', 'Иван', 'Мария', 'Артём', 'Софья', 'Максим', 'Алиса', 'Дмитрий', 'Ева', 'Михаил', 'Полина', 'Кирилл'],
      ['Иванов', 'Смирнов', 'Кузнецов', 'Попов', 'Соколов', 'Лебедев', 'Козлов', 'Новиков', 'Морозов', 'Волков', 'Зайцев', 'Павлов']
    ),
    'it': (
      ['Giulia', 'Leonardo', 'Sofia', 'Francesco', 'Aurora', 'Lorenzo', 'Alice', 'Mattia', 'Ginevra', 'Tommaso', 'Emma', 'Riccardo'],
      ['Rossi', 'Russo', 'Ferrari', 'Esposito', 'Bianchi', 'Romano', 'Colombo', 'Ricci', 'Marino', 'Greco', 'Bruno', 'Gallo']
    ),
    'fr': (
      ['Louise', 'Gabriel', 'Jade', 'Raphaël', 'Emma', 'Louis', 'Alice', 'Arthur', 'Chloé', 'Jules', 'Léa', 'Hugo'],
      ['Martin', 'Bernard', 'Dubois', 'Thomas', 'Robert', 'Petit', 'Durand', 'Leroy', 'Moreau', 'Simon', 'Laurent', 'Lefebvre']
    ),
    'zh': (
      ['伟', '芳', '娜', '敏', '静', '磊', '洋', '婷', '杰', '欣', '浩', '雪'],
      ['王', '李', '张', '刘', '陈', '杨', '黄', '赵', '吴', '周', '徐', '孙']
    ),
    'ja': (
      ['陽翔', '結衣', '蓮', '葵', '湊', '陽菜', '大翔', '凛', '悠真', '芽依', '颯太', '美咲'],
      ['佐藤', '鈴木', '高橋', '田中', '伊藤', '渡辺', '山本', '中村', '小林', '加藤', '吉田', '山田']
    ),
    'pt': (
      ['Miguel', 'Helena', 'Arthur', 'Alice', 'Gael', 'Laura', 'Heitor', 'Valentina', 'Davi', 'Sophia', 'Bernardo', 'Manuela'],
      ['Silva', 'Santos', 'Oliveira', 'Souza', 'Rodrigues', 'Ferreira', 'Alves', 'Pereira', 'Lima', 'Gomes', 'Costa', 'Ribeiro']
    ),
    'hi': (
      ['आरव', 'अनन्या', 'विहान', 'दिया', 'अर्जुन', 'सान्वी', 'रोहन', 'इशिता', 'कबीर', 'मीरा', 'आदित्य', 'प्रिया'],
      ['शर्मा', 'वर्मा', 'गुप्ता', 'सिंह', 'कुमार', 'पटेल', 'यादव', 'जोशी', 'मिश्रा', 'अग्रवाल', 'चौहान', 'त्रिपाठी']
    ),
    'id': (
      ['Budi', 'Siti', 'Rizky', 'Putri', 'Fajar', 'Ayu', 'Dimas', 'Nadia', 'Bayu', 'Intan', 'Andi', 'Dewi'],
      ['Santoso', 'Wijaya', 'Saputra', 'Lestari', 'Pratama', 'Kusuma', 'Hidayat', 'Nugroho', 'Setiawan', 'Rahayu', 'Siregar', 'Hutapea']
    ),
    'ko': (
      ['민준', '서연', '도윤', '서윤', '시우', '지우', '하준', '하은', '주원', '민서', '지호', '수아'],
      ['김', '이', '박', '최', '정', '강', '조', '윤', '장', '임', '한', '오']
    ),
  };

  void seedDemo() {
    final names = _demoNames(24, 0) ?? [
      ['Deniz', 'Arslan'], ['Elif', 'Kaya'], ['Mert', 'Yıldız'], ['Zeynep', 'Aydın'],
      ['Can', 'Demir'], ['Selin', 'Koç'], ['Ali', 'Şahin'], ['Ece', 'Çelik'],
      ['Burak', 'Öztürk'], ['Defne', 'Kılıç'], ['Emre', 'Aslan'], ['İpek', 'Doğan'],
      ['Kerem', 'Kurt'], ['Lara', 'Özdemir'], ['Ozan', 'Erdem'], ['Pelin', 'Güneş'],
      ['Arda', 'Polat'], ['Duru', 'Tekin'], ['Efe', 'Yalçın'], ['Nehir', 'Ateş'],
      ['Umut', 'Bulut'], ['Yağmur', 'Kara'], ['Baran', 'Uçar'], ['Asya', 'Bozkurt'],
    ];
    for (var i = 0; i < names.length; i++) {
      students.add(Student(
        id: 'demo_$i',
        firstName: names[i][0],
        lastName: names[i][1],
        number: '${1040 + i}',
        className: '9-A',
      ));
    }
    final exam = Exam.fromKeyString(
      id: 'demo_exam',
      name: tr('Fizik Quiz 2 (örnek)'),
      className: '9-A',
      key: 'BDACEABDCEBADCEADBCE',
      date: DateTime.now().subtract(const Duration(days: 2)),
    );
    // Örnek kazanımlar: her 5 soru bir konu.
    final topics = [tr('Hareket'), tr('Kuvvet'), tr('Enerji'), tr('Isı ve sıcaklık')];
    exams.add(exam.copyWith(questions: [
      for (final q in exam.questions) q.copyWith(outcomeCode: topics[(q.no - 1) ~/ 5]),
    ]));
    _seedExtra(names.length);
    final rnd = math.Random(7);
    for (var i = 0; i < names.length; i++) {
      final ability = 0.35 + 0.6 * (names.length - i) / names.length;
      sheets.add(Sheet(
        examId: exam.id,
        studentId: 'demo_$i',
        answers: [
          for (var q = 0; q < exam.questionCount; q++)
            () {
              final roll = rnd.nextDouble();
              final key = exam.questions[q].correct.first;
              // 12. soruda çoğu iyi öğrenci D'yi seçer: anahtar uyarısı örneği.
              if (q == 11 && ability > 0.6) return Answer.choice(3);
              if (roll < ability) return Answer.choice(key);
              if (roll > 0.96) return const Answer.blank();
              return Answer.choice((key + 1 + rnd.nextInt(4)) % 5);
            }()
        ],
      ));
    }
  }
}

/// Sınavın kâğıtlarını okuma bilgisi (Netice formu ya da şablon).
ReadSpec specFor(AppStore store, Exam exam) => ReadSpec(
      questions: exam.questionCount,
      choices: exam.choiceCount,
      booklets: exam.bookletCount,
      digits: exam.numberDigits,
      template: exam.kidForm ? null : store.templateById(exam.templateId),
      kids: exam.kidForm,
      ids: exam.idFields,
    );

/// Dosya/PDF okuması için: başlatılan sınavın yerleşimi ve yerleşimi farklı
/// öteki Netice formlu sınavlar. Kâğıdın makine kodu bunlardan birini
/// gösterirse kâğıt o sınavın yerleşimiyle yeniden okunur (6 dersin formları
/// soru sayıları farklı olsa da tek PDF'te karışık okunabilir).
MixedSpec mixedSpecFor(AppStore store, Exam exam) {
  final primary = specFor(store, exam);
  final alts = <AltSpec>[];
  if (!primary.kids && primary.template == null) {
    for (final e in store.exams) {
      if (e.id == exam.id || e.kidForm || e.templateId != null) continue;
      final s = specFor(store, e);
      if (!s.sameAs(primary)) alts.add(AltSpec(FormCode.examCodeOf(e.id), e.id, s));
    }
  }
  return MixedSpec(FormCode.examCodeOf(exam.id), primary, alts);
}

/// Sınavın formuna basılacak kimlik alanları: seçilenler forma sığmıyorsa
/// (soru sayısı sonradan artırıldıysa) klasik form basılır.
IdFields formIdsOf(Exam exam) => exam.kidForm || exam.templateId != null
    ? IdFields.none
    : FormLayout.fittingIds(exam.idFields, questions: exam.questionCount, digits: exam.numberDigits, booklets: exam.bookletCount);

/// Sınavın A4 formu ya da (kâğıt kısa quiz formuysa) çeyrek A4 formu yerleşimi.
FormLayout layoutFor(Exam exam, {bool mini = false, bool classic = false}) => mini && exam.questionCount <= MiniFormLayout.maxQuestionsFor(exam.numberDigits)
    ? MiniFormLayout(questionCount: exam.questionCount, choiceCount: exam.choiceCount, digits: exam.numberDigits)
    : FormLayout(
        questionCount: exam.questionCount,
        choiceCount: exam.choiceCount,
        booklets: exam.bookletCount,
        digits: exam.numberDigits,
        ids: classic ? IdFields.none : formIdsOf(exam));

/// Sınav çeyrek A4 kısa quiz formuyla basılabilir mi?
bool miniFormAllowed(Exam exam) =>
    !exam.kidForm && exam.templateId == null && !exam.hasBooklets && exam.questionCount <= MiniFormLayout.maxQuestionsFor(exam.numberDigits);

/// Seçili sınav için okuma motoru oluşturur.
OmrReader readerFor(Exam exam) => OmrReader(
    FormLayout(
        questionCount: exam.questionCount, choiceCount: exam.choiceCount, booklets: exam.bookletCount, digits: exam.numberDigits));

/// Okutulan kâğıdın kaydedilme biçimi.
enum ScanStatus {
  /// Yeni kâğıt.
  added,

  /// Aynı öğrencinin önceki kâğıdının yerine geçti (yeniden okuma).
  replaced,

  /// Aynı kâğıt zaten okunmuştu; değişiklik yapılmadı.
  duplicate,

  /// Bu numarayla farklı cevaplı bir kâğıt zaten var; yenisi kontrole alındı.
  conflict,
}

/// Türkçe alfabeye göre sıralama anahtarı (Ç Ğ I İ Ö Ş Ü doğru yerinde).
String alphaKey(String s) {
  const order = 'aâbcçdefgğhıiîjklmnoöprsştuûüvyzqwx';
  final b = StringBuffer();
  for (final ch in s.replaceAll('I', 'ı').replaceAll('İ', 'i').toLowerCase().split('')) {
    final k = order.indexOf(ch);
    b.writeCharCode(k >= 0 ? 0x100 + k : (ch == ' ' ? 0x20 : 0x200 + ch.codeUnitAt(0)));
  }
  return b.toString();
}

/// Geri alınabilsin diye kaldırılan sınavlar (eski sıralarıyla) ve kâğıtları.
class RemovedTemplates {
  final List<(int, FormTemplate)> templates;

  /// Şablonu kullanan sınavlar: sınav kimliği → şablon kimliği.
  final Map<String, String> examLinks;
  const RemovedTemplates(this.templates, this.examLinks);
}

class RemovedExams {
  final List<(int, Exam)> exams;
  final List<Sheet> sheets;
  const RemovedExams(this.exams, this.sheets);
}

/// Tüm sınıfların toplu okunması: okunacak sınıfların sınavları ve formdaki
/// sınav kodunun sınıfı belirleyip belirlemeyeceği.
class BulkScan {
  final List<Exam> exams;
  final bool trustCode;
  const BulkScan(this.exams, {this.trustCode = false});
}
