/// Netice Sınav Pro: reklamsız kullanım ve daha çok yapay zekâ hakkı.
///
/// Sorular, özetler, denemeler ve tüm bölümler herkese ücretsizdir. Pro
/// yalnızca reklamları kaldırır ve yapay zekâ (yanlışımı açıkla, fotoğraftan
/// soru, podcast özeti, haftalık plan) hakkını artırır.
///
/// Satış anahtarı: mağaza ürünleri açılana kadar satış kapalıdır. Açmak için
/// ya `--dart-define=SATIS_ACIK=true` ile derlenir ya da `reklamlar`
/// dalındaki surum/sinav.json dosyasına `"pro_satis": {"android": true}`
/// (veya tüm platformlar için `"pro_satis": true`) yazılır; uygulama
/// güncellemesi gerekmez.
library;

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:path_provider/path_provider.dart';

import '../l10n/l10n.dart';
import 'flavor.dart';
import 'ms_store.dart';
import 'pdf_kota.dart';
import 'studio_voice.dart';

/// Pro planı. [server] yapay zekâ sunucusuna gönderilen plan adıdır.
enum ProPlan {
  monthly(AppFlavor.kolluk ? 'netice_kolluk_pro_aylik' : 'netice_sinav_pro_aylik', 'pro', '59 TL / ay'),
  yearly(AppFlavor.kolluk ? 'netice_kolluk_pro_yillik' : 'netice_sinav_pro_yillik', 'pro', '349 TL / yıl'),
  aiYearly(AppFlavor.kolluk ? 'netice_kolluk_pro_yz_yillik' : 'netice_sinav_pro_yz_yillik', 'pro_yz', '599 TL / yıl');

  final String productId;
  final String server;
  final String _fallbackPrice;
  const ProPlan(this.productId, this.server, this._fallbackPrice);

  String get title => switch (this) {
        ProPlan.monthly => tr('Pro · aylık'),
        ProPlan.yearly => tr('Pro · yıllık'),
        ProPlan.aiYearly => tr('Pro + Yapay Zekâ · yıllık'),
      };

  /// Aylık yapay zekâ hakkı (sunucudaki sınırla aynı tutulur).
  int get aiLimit => this == ProPlan.aiYearly ? SinavPro.aiLimitProAi : SinavPro.aiLimitPro;

  String get note => switch (this) {
        ProPlan.monthly => tr('Reklamsız · ayda {0} yapay zekâ hakkı · istediğin zaman iptal', [aiLimit]),
        ProPlan.yearly => tr('Günde 1 TL\'den az (ayda yaklaşık 29 TL) · reklamsız · ayda {0} yapay zekâ hakkı', [aiLimit]),
        ProPlan.aiYearly => tr('Ayda yaklaşık 50 TL · reklamsız · ayda {0} yapay zekâ hakkı', [aiLimit]),
      };

  String get fallbackPrice => tr(_fallbackPrice);

  static ProPlan? byProduct(String id) {
    for (final p in values) {
      if (p.productId == id) return p;
    }
    return null;
  }
}

/// Pro ekranında anlatılan özellikler.
class ProFeature {
  final String title, detail;
  const ProFeature(this.title, this.detail);

  static List<ProFeature> get all => [
        ProFeature(tr('Çözüm yolu: her soruda özel öğretmen'),
            tr('Çözemediğin soru adım adım, şık şık anlatılır; anlamazsan daha basit, istersen derin çözüm (yalnız Pro). Anlatım kendiliğinden açılır, {0} anlatım çözüm defterinde saklanır.', [2000])),
        ProFeature(tr('Netice Kolluk Akademi Pro\'da'),
            tr('Teşkilatlar, sahada ve masada sık yapılan hatalar, doğru bilinen yanlışlar ve binlerce kolluk sorusu: Pro\'da reklamsız, çözüm yollu, mevzuatı stüdyo sesiyle dinleyerek. Ayrı kolluk paketi yok; tek Pro her şeyi açar.')),
        ProFeature(tr('Sınırsız PDF'),
            PdfKota.donem == PdfDonem.gun
                ? tr('Konu anlatımı, hap bilgi ve test PDF\'lerini sınırsız al, paylaş, yazdır. Ücretsiz sürümde günde {0}.', [PdfKota.sinir])
                : tr('Konu anlatımı, hap bilgi ve test PDF\'lerini sınırsız al, paylaş, yazdır. Ücretsiz sürümde ayda {0}.', [PdfKota.sinir])),
        ProFeature(tr('Hiç reklam yok'), tr('Ana sayfa, test arası ve hap kartlarında reklam gösterilmez.')),
        ProFeature(tr('Daha çok yapay zekâ'),
            tr('Ücretsiz sürümde ayda {0} hak; Pro\'da {1}, Pro + Yapay Zekâ\'da {2}.', [SinavPro.aiLimitFree, SinavPro.aiLimitPro, SinavPro.aiLimitProAi])),
        ProFeature(tr('Profesyonel stüdyo sesi'),
            tr('Konu podcastlerini Türkçe anadili seslendirme sanatçılarının sesiyle sınırsız dinle. Kendi notlarından ayda {0} podcast (Pro + Yapay Zekâ\'da {1}), 15 dilde 30 stüdyo sesiyle.', [SinavPro.studioLimitPro, SinavPro.studioLimitProAi])),
        ProFeature(tr('Sesini sen seç'),
            tr('{0} profesyonel ses: kadın ya da erkek, anlatanı ve soranı ayrı ayrı seç; tek ya da iki sesli dinle.', [StudioCatalog.all.length])),
        ProFeature(tr('Fotoğraftan soru çöz'), tr('Kitaptaki soruyu çek, çözümü ve konusunu gör.')),
        ProFeature(tr('Podcast özeti'), tr('Notlarından ve konulardan iki sunuculu sesli özet.')),
        ProFeature(tr('Haftalık çalışma planı'), tr('Zayıf konularına ve sınav tarihine göre plan.')),
        ProFeature(tr('Netice\'yi destekle'), tr('Yeni dersler, sorular ve sınavlar senin desteğinle gelir.')),
      ];
}

class SinavPro extends ChangeNotifier {
  SinavPro._();
  static final instance = SinavPro._();

  /// Aylık yapay zekâ hakları (sunucu/soru-uretici ile aynı).
  static const aiLimitFree = 60;
  static const aiLimitPro = 200;
  static const aiLimitProAi = 600;

  /// Mağaza doğrulaması internet yokken bu kadar gün geçerli sayılır.
  static const offlineGrace = Duration(days: 40);

  /// Derlemede satış açık mı (`--dart-define=SATIS_ACIK=true`).
  static const bool salesBuildFlag = bool.fromEnvironment('SATIS_ACIK');

  /// Sürüm dosyasındaki uzaktan satış anahtarı (UpdateService doldurur).
  bool get remoteSales => _remoteSales;
  bool _remoteSales = false;
  set remoteSales(bool v) {
    if (v == _remoteSales) return;
    _remoteSales = v;
    _openTrial();
    notifyListeners();
  }

  /// Windows'ta program Microsoft Store'dan (MSIX) kurulduysa true; satış
  /// Store eklentileriyle yapılır (windows/msstore köprüsü).
  static bool _msStore = false;

  /// Bu platformda uygulama içi satın alma var mı.
  static bool get platformSupported =>
      !kIsWeb && (Platform.isAndroid || Platform.isIOS || Platform.isMacOS || (Platform.isWindows && _msStore));

  /// Satın alma düğmeleri gösterilsin mi?
  bool get salesOpen => (salesBuildFlag || remoteSales || _debugSales == true) && (platformSupported || _debugSales == true);

  ProPlan? _plan;
  DateTime? _verifiedAt;

  /// Pro'nun ilk açıldığı gün ("Kazandıkların" özeti buradan sayar).
  DateTime? since;

  /// Satın alma az önce tamamlandı: hoş geldin ekranı bir kez gösterilir.
  bool welcomePending = false;
  DateTime? _debugNow;
  bool? _debugSales;

  DateTime get _now => _debugNow ?? DateTime.now();

  /// Etkin plan; yoksa ya da doğrulama çok eskiyse null.
  ProPlan? get plan {
    if (_plan == null || _verifiedAt == null) return null;
    if (_now.difference(_verifiedAt!) > offlineGrace) return null;
    return _plan;
  }

  /// Satın alınmış Pro (deneme sayılmaz).
  bool get paid => plan != null;
  bool get isPro => paid || inTrial;

  /// Reklamsızlık yalnız satın alınmış Pro'da: ücretsiz denemede reklam çıkar
  /// (kullanıcı kararı, 2026-12-29; Netice'deki gibi).
  bool get adFree => paid;

  /// Sunucuya gönderilen plan adı: free, deneme, pro, pro_yz. Denemede derin
  /// çözüm ve sesle tutanak açılır; aylık hak ücretsiz sürümdeki gibi kalır.
  String get serverPlan => plan?.server ?? (inTrial ? 'deneme' : 'free');

  /// Stüdyo sesi için plan: denemede de ücretsiz sürümün hakkı geçerlidir
  /// (seslendirme bütçesi satın alanlara kalsın).
  String get studioPlan => plan?.server ?? 'free';

  /// Ücretsiz Pro denemesi (kart gerekmez, bir kez): 14 gün. Bu cihazda
  /// satış açılınca verilir: Pro alınamayan yerde deneme boşa gitmesin. Süre ilk
  /// çalışmayla (soru, konu, hap kartı) başlar; o güne kadar da Pro açıktır. Hiç
  /// çalışılmazsa [trialWait] sonra kendiliğinden başlar.
  static const trialLength = Duration(days: 14);
  static const trialWait = Duration(days: 7);

  /// Bitişten kaç gün önce hatırlatma kartı çıkar.
  static const trialNoticeDays = 2;

  /// Denemenin bu cihaza verildiği an (denemeli sürüm açık ve satış açık).
  DateTime? _installedAt;
  DateTime? _trialStart;
  int _trialNoticeSeen = 0;

  /// Denemenin başladığı an; henüz başlamadıysa null.
  DateTime? get trialBegan {
    if (_trialStart != null || _installedAt == null) return _trialStart;
    final latest = _installedAt!.add(trialWait);
    return _now.isBefore(latest) ? null : latest;
  }

  DateTime? get trialEnd => trialBegan?.add(trialLength);

  /// Süre henüz işlemiyor: ilk çalışma bekleniyor.
  bool get trialWaiting => _plan == null && _installedAt != null && trialBegan == null;

  /// Pro'yu bir kez satın alanda deneme yeniden açılmaz.
  bool get inTrial => _plan == null && (trialWaiting || (trialEnd != null && _now.isBefore(trialEnd!)));

  int get trialDaysLeft => trialWaiting
      ? trialLength.inDays
      : !inTrial
          ? 0
          : (trialEnd!.difference(_now).inHours / 24).ceil();

  /// İlk çalışma yapıldı: deneme süresi başlar.
  void beginTrial() {
    if (_trialStart != null || _installedAt == null || _plan != null) return;
    _trialStart = trialBegan ?? _now;
    _save();
    notifyListeners();
  }

  bool _loaded = false;

  /// Satış açıksa ve daha önce Pro alınmadıysa denemeyi verir (cihazda bir kez).
  void _openTrial() {
    if (!_loaded || _installedAt != null || _plan != null || since != null || !salesOpen) return;
    _installedAt = _now;
    _save();
    if (_worked) beginTrial();
  }

  /// Deneme bitti, Pro alınmadı, satış açık ve bitiş ekranı henüz gösterilmedi.
  bool get trialEndDue => _plan == null && trialEnd != null && !inTrial && salesOpen && _trialNoticeSeen < 3;

  void markTrialEndSeen() {
    _trialNoticeSeen = 3;
    _save();
    notifyListeners();
  }

  /// Gösterilecek deneme kartı: 1 açık, 2 bitiyor, 0 yok (bitince tam ekran özet açılır).
  int get trialNotice {
    if (!inTrial) return 0;
    final n = trialDaysLeft <= trialNoticeDays ? 2 : 1;
    return n > _trialNoticeSeen ? n : 0;
  }

  void dismissTrialNotice() {
    _trialNoticeSeen = trialNotice;
    _save();
    notifyListeners();
  }

  int get aiLimit => plan?.aiLimit ?? aiLimitFree;

  /// Stüdyo sesli not podcasti hakları (sunucudaki SES_*_LIMIT ile aynı); ücretsizde bir kerelik deneme.
  static const studioLimitPro = 10;
  static const studioLimitProAi = 30;
  static const studioTrialFree = 1;

  /// Aylık stüdyo sesli not podcasti hakkı (sunucudaki SES_*_LIMIT ile aynı).
  /// Uygulamadaki konuların podcastleri Pro'da sınırsızdır.
  int get studioLimit => switch (plan) { ProPlan.aiYearly => studioLimitProAi, ProPlan.monthly || ProPlan.yearly => studioLimitPro, null => studioTrialFree };

  /// Mağazadan okunan fiyatlar (ürün kimliği → ürün).
  final products = <String, ProductDetails>{};

  /// Microsoft Store eklentileri (ürün kimliği → eklenti).
  final msProducts = <String, MsProduct>{};

  String priceOf(ProPlan p) {
    final ms = msProducts[p.productId]?.price ?? '';
    if (ms.isNotEmpty) return ms;
    return products[p.productId]?.price ?? p.fallbackPrice;
  }

  /// Son satın alma hatası/bilgisi (ekranda kısa not olarak).
  String? message;
  bool busy = false;

  StreamSubscription<List<PurchaseDetails>>? _sub;
  bool _started = false;

  /// Testler için.
  @visibleForTesting
  void debugSet({ProPlan? plan, DateTime? verifiedAt, DateTime? now, bool? sales, DateTime? since, DateTime? installedAt, DateTime? trialStart}) {
    _installedAt = installedAt ?? trialStart;
    _trialStart = trialStart;
    _trialNoticeSeen = 0;
    _plan = plan;
    this.since = since;
    _verifiedAt = verifiedAt ?? (plan != null ? DateTime.now() : null);
    _debugNow = now;
    _debugSales = sales;
    notifyListeners();
  }

  /// Testler için: kayıt okunmuş gibi denemeyi vermeyi dener.
  @visibleForTesting
  void debugOpenTrial() {
    _loaded = true;
    _openTrial();
    _loaded = false;
  }

  Future<File> _file() async {
    final dir = await getApplicationSupportDirectory();
    return File('${dir.path}${Platform.pathSeparator}netice_sinav_pro.json');
  }

  Future<void> _load() async {
    try {
      final f = await _file();
      if (!await f.exists()) return;
      final j = jsonDecode(await f.readAsString());
      if (j is! Map) return;
      _plan = ProPlan.byProduct('${j['urun'] ?? ''}');
      _verifiedAt = DateTime.tryParse('${j['dogrulama'] ?? ''}');
      since = DateTime.tryParse('${j['baslangic'] ?? ''}');
      _installedAt = DateTime.tryParse('${j['kurulum'] ?? ''}');
      _trialStart = DateTime.tryParse('${j['deneme'] ?? ''}');
      _trialNoticeSeen = (j['denemeOzeti'] as num?)?.toInt() ?? 0;
    } catch (_) {}
  }

  Future<void> _save() async {
    try {
      final f = await _file();
      await f.writeAsString(jsonEncode({
        'urun': _plan?.productId,
        'dogrulama': _verifiedAt?.toIso8601String(),
        'baslangic': since?.toIso8601String(),
        'kurulum': _installedAt?.toIso8601String(),
        'deneme': _trialStart?.toIso8601String(),
        'denemeOzeti': _trialNoticeSeen,
      }));
    } catch (_) {}
  }

  /// Kayıt okunmadan önce çalışma bildirildiyse deneme okunduktan sonra başlatılır.
  bool _worked = false;

  /// Kullanıcı çalıştı (soru çözdü, konu okudu, hap kartı gördü).
  void noteWork() {
    if (_worked && (_trialStart != null || _installedAt == null)) return;
    _worked = true;
    beginTrial();
  }

  /// Açılışta: kayıtlı durumu okur, mağazayı dinler ve satın alımları geri yükler.
  Future<void> start() async {
    if (_started) return;
    _started = true;
    await _load();
    _loaded = true;
    _openTrial();
    if (_worked) beginTrial();
    notifyListeners();
    if (!kIsWeb && Platform.isWindows) {
      _msStore = await MsStore.packaged();
      if (_msStore) {
        await _msRefresh(loadProducts: true);
        // Mağaza sürümü olduğu ve eski abonelik ancak şimdi belli oldu.
        _openTrial();
        notifyListeners();
      }
      return;
    }
    if (!platformSupported) return;
    try {
      final iap = InAppPurchase.instance;
      if (!await iap.isAvailable()) return;
      _sub = iap.purchaseStream.listen(_onPurchases, onError: (_) {});
      final r = await iap.queryProductDetails({for (final p in ProPlan.values) p.productId});
      for (final d in r.productDetails) {
        products[d.id] = d;
      }
      await iap.restorePurchases();
      notifyListeners();
    } catch (_) {
      // Mağaza yok ya da ürünler henüz açılmadı: kayıtlı durum kullanılır.
    }
  }

  Future<void> _onPurchases(List<PurchaseDetails> list) async {
    for (final d in list) {
      final p = ProPlan.byProduct(d.productID);
      if (p == null) continue;
      switch (d.status) {
        case PurchaseStatus.purchased:
        case PurchaseStatus.restored:
          // Birden çok plan varsa en yüksek olanı tutulur.
          if (_plan == null || plan == null || p.index >= _plan!.index || _plan == p) _plan = p;
          _verifiedAt = DateTime.now();
          since ??= _verifiedAt;
          if (d.status == PurchaseStatus.purchased) welcomePending = true;
          message = d.status == PurchaseStatus.purchased ? tr('Pro açıldı. Teşekkürler!') : null;
          await _save();
        case PurchaseStatus.error:
          message = tr('Satın alma tamamlanamadı. Biraz sonra tekrar dene.');
        case PurchaseStatus.canceled:
          message = null;
        case PurchaseStatus.pending:
          message = tr('Ödeme onay bekliyor.');
      }
      if (d.pendingCompletePurchase) {
        try {
          await InAppPurchase.instance.completePurchase(d);
        } catch (_) {}
      }
    }
    busy = false;
    notifyListeners();
  }

  /// Microsoft Store: eklentileri ve bu kullanıcının lisanslarını okur.
  Future<void> _msRefresh({bool loadProducts = false}) async {
    try {
      if (loadProducts) {
        for (final p in await MsStore.products().timeout(const Duration(seconds: 12))) {
          if (ProPlan.byProduct(p.token) != null) msProducts[p.token] = p;
        }
      }
      final list = await MsStore.licenses().timeout(const Duration(seconds: 12));
      ProPlan? best;
      for (final l in list) {
        final p = ProPlan.byProduct(l.token);
        if (p == null || !l.active) continue;
        if (l.expires != null && l.expires!.isBefore(DateTime.now())) continue;
        if (best == null || p.index > best.index) best = p;
      }
      if (best != null) {
        _plan = best;
        _verifiedAt = DateTime.now();
        since ??= _verifiedAt;
        await _save();
      }
    } catch (_) {
      // Store'a ulaşılamadı: kayıtlı durum kullanılır.
    }
    notifyListeners();
  }

  Future<void> _msBuy(ProPlan p) async {
    final d = msProducts[p.productId];
    if (d == null || d.storeId.isEmpty) {
      message = tr('Mağaza şu an ulaşılamıyor. İnternet bağlantını kontrol edip tekrar dene.');
      notifyListeners();
      return;
    }
    busy = true;
    message = null;
    notifyListeners();
    String r;
    try {
      r = await MsStore.purchase(d.storeId);
    } catch (_) {
      r = 'Error';
    }
    if (r == 'Succeeded' || r == 'AlreadyPurchased') {
      final before = plan;
      await _msRefresh();
      if (plan != null) {
        if (r == 'Succeeded' || before == null) welcomePending = true;
        message = tr('Pro açıldı. Teşekkürler!');
      }
    } else if (r == 'NotPurchased') {
      message = null;
    } else {
      message = tr('Satın alma tamamlanamadı. Biraz sonra tekrar dene.');
    }
    busy = false;
    notifyListeners();
  }

  Future<void> buy(ProPlan p) async {
    if (!salesOpen) return;
    if (_msStore) return _msBuy(p);
    final d = products[p.productId];
    if (d == null) {
      message = tr('Mağaza şu an ulaşılamıyor. İnternet bağlantını kontrol edip tekrar dene.');
      notifyListeners();
      return;
    }
    busy = true;
    message = null;
    notifyListeners();
    try {
      await InAppPurchase.instance.buyNonConsumable(purchaseParam: PurchaseParam(productDetails: d));
    } catch (_) {
      busy = false;
      message = tr('Satın alma başlatılamadı.');
      notifyListeners();
    }
  }

  Future<void> restore() async {
    if (!platformSupported) return;
    message = tr('Satın alımların aranıyor…');
    notifyListeners();
    if (_msStore) {
      await _msRefresh(loadProducts: msProducts.isEmpty);
      message = null;
      notifyListeners();
      return;
    }
    try {
      await InAppPurchase.instance.restorePurchases();
    } catch (_) {
      message = tr('Mağaza şu an ulaşılamıyor. İnternet bağlantını kontrol edip tekrar dene.');
      notifyListeners();
    }
  }

  /// Aboneliği yönetme sayfası (iptal, plan değiştirme).
  String get manageUrl => kIsWeb
      ? 'https://apps.apple.com/account/subscriptions'
      : Platform.isAndroid
          ? 'https://play.google.com/store/account/subscriptions?package=${AppFlavor.storeId}'
          : Platform.isWindows
              ? 'https://account.microsoft.com/services'
              : 'https://apps.apple.com/account/subscriptions';

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }
}
