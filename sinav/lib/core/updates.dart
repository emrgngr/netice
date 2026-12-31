import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart' show WidgetsBinding, WidgetsBindingObserver, AppLifecycleState;
import 'package:http/http.dart' as http;
import 'package:in_app_update/in_app_update.dart';
import 'package:url_launcher/url_launcher.dart';

import '../l10n/l10n.dart';
import 'flavor.dart';
import 'pro.dart';
import 'pro_sinir.dart';

/// Güncellemeleri kullanıcıya duyurma (Netice'deki sistemin aynısı):
/// * "Bu sürümde yenilikler" penceresi: yeni sürüm ilk açıldığında [releaseNotes]
///   listesindeki maddeler bir kez gösterilir.
/// * "Yeni sürüm hazır" kartı: mağazada daha yeni sürüm varsa ana sayfada çıkar.
///   Son sürüm `reklamlar` dalındaki surum/sinav.json dosyasından okunur
///   ("Sınav sürümünü duyur" iş akışı yazar); internet yoksa sessizce atlanır.

/// Uygulamanın sürümü: pubspec.yaml'daki `version` ile aynı tutulur.
const appVersion = '1.0.19';

/// Netice Kolluk'un kendi mağaza sürümü (tool/kolluk/surum.txt ile aynı olmalı).
/// Yenilik notları iki uygulamada ortak olduğu için [appVersion] ile izlenir;
/// ekranda ve hata bildiriminde kullanıcının mağazada gördüğü numara yazılır.
const kollukSurumu = '1.0.10';
const gorunenSurum = AppFlavor.kolluk ? kollukSurumu : appVersion;

/// Mağaza ve indirme sayfaları.
const playStoreUrl = 'https://play.google.com/store/apps/details?id=${AppFlavor.storeId}';
const websiteUrl = AppFlavor.websiteUrl;

/// Bir sürümün yenilik maddesi. [platforms] boşsa her yerde gösterilir;
/// doluysa yalnız o platformlarda (android, ios, windows, macos).
class ReleaseItem {
  final String text;
  final Set<String> platforms;
  const ReleaseItem(this.text, [this.platforms = const {}]);
  bool get forThisPlatform => platforms.isEmpty || platforms.contains(currentPlatform);
}

class ReleaseNote {
  final String version;
  final List<ReleaseItem> items;
  const ReleaseNote(this.version, this.items);
}

String get currentPlatform => kIsWeb
    ? 'web'
    : Platform.isAndroid
        ? 'android'
        : Platform.isIOS
            ? 'ios'
            : Platform.isMacOS
                ? 'macos'
                : Platform.isWindows
                    ? 'windows'
                    : 'linux';

/// Yeni sürüm çıkarken buraya en üste bir giriş eklenir ve [appVersion] ile
/// pubspec.yaml'daki sürüm birlikte artırılır. Metinler Türkçe yazılır, tr() ile çevrilir.
List<ReleaseNote> releaseNotes() => [
      ReleaseNote('1.0.19', [
        ReleaseItem(tr('Mevzuatı değişen konuların dersleri, soruları ve kartları güncellendi.')),
      ]),
      ReleaseNote('1.0.18', [
        ReleaseItem(tr('Küçük düzeltmeler.')),
      ]),
      ReleaseNote('1.0.17', [
        ReleaseItem(tr('Soru, test ve ders ekranları yenilendi; kartlar takılmadan döner.')),
        ReleaseItem(tr('Bilgi yarışması: günün yarışı, kullanıcılarla canlı yarış, süre ve jokerler.')),
        ReleaseItem(tr('Meydan: fikrini paylaş, soru sor, diğer kullanıcılara cevap yaz.')),
        ReleaseItem(tr('Ders yolu: seçtiğin sınavın müfredatına ve görevine göre konular ve sorular.')),
        ReleaseItem(tr('Kolluk tutanaklarında 186 örnek, ayrıntılı delil çizelgesi ve kapanış kalıbı.')),
        ReleaseItem(tr('Mevzuat değişince bilgi kartı ve bildirim çıkar; dokununca değişikliği okursun.')),
      ]),
      ReleaseNote('1.0.16', [
        ReleaseItem(tr('Pro satın alınabilen cihazlarda bütün Pro özellikleri bir süre ücretsiz denenebilir; kart bilgisi istenmez.')),
      ]),
      ReleaseNote('1.0.15', [
        ReleaseItem(tr('Bilgisayarda Pro artık Microsoft Store üzerinden satın alınabilir.')),
      ]),
      ReleaseNote('1.0.14', [
        ReleaseItem(tr('Ekranlar yenilendi: sonuçlar önce, simgeler ve çizimler daha net.')),
      ]),
      ReleaseNote('1.0.13', [
        ReleaseItem(tr('Yazı tipi seçenekleri arttı: 69 hazır yazı tipi ve 1.700\'ü aşkın yazı tipinin bulunduğu kütüphane.')),
      ]),
      ReleaseNote('1.0.12', [
        ReleaseItem(tr('Kolluk kütüphanesi telefonda açılmıyordu, düzeltildi.')),
      ]),
      ReleaseNote('1.0.11', [
        ReleaseItem(tr('Bilgisayarda program penceresi açılışta hemen görünür.')),
        ReleaseItem(tr('Küçük düzeltmeler.')),
      ]),
      ReleaseNote('1.0.10', [
        ReleaseItem(tr('Hap kart çalışması: her gün yeni kartlar, aralıklı tekrar ve ana ekran widget\'ı.')),
        ReleaseItem(tr('Testlerde soru sayısını sen seçersin.')),
        ReleaseItem(tr('Sınavlarımı düzenle: sürükle, kaldır, arayarak ekle; ilk açılışta sınav tercihi (zorunlu değil).')),
        ReleaseItem(tr('Her içerik PDF olarak paylaşılır ve yazdırılır; aramada otomatik tamamlama.')),
        ReleaseItem(tr('Canlı yarışma (Wi-Fi, karekod ya da PIN) ve süre uyarı melodileri.')),
        ReleaseItem(tr('Yarım kalan (…) yazılar ve geri tuşu düzeltildi; küçük düzeltmeler.')),
      ]),
      ReleaseNote('1.0.9', [
        ReleaseItem(tr('Kolluk ve askerî mevzuat: polis, jandarma ve askerî okul sınavları için kanun ve yönetmelik konuları, anlatımları ve soruları.')),
        ReleaseItem(tr('Ulusal ve uluslararası sınavlar: seçtiğin dile göre ülke sınavları listesi.')),
        ReleaseItem(tr('Çözüm yolu: soruları 7 adımda çözme yöntemi, ipucu, hata türü ve çözüm defteri.')),
        ReleaseItem(tr('Deneme çözerken soru şeridi ve Tüm sorular paneli: soruları işaretle, kaydırarak geç.')),
        ReleaseItem(tr('Açık kaynak sorularla 37.400\'den fazla soru; aramada Hızlı cevap kartı.')),
      ]),
      ReleaseNote('1.0.8', [
        ReleaseItem(tr('Yeni Kullanım kılavuzu: 15 bölüm, adım adım anlatım, sık sorulanlar ve arama. Menüde "Ayarlar ve yardım" altında.')),
        ReleaseItem(tr('Video rehber: her bölümün videosu dikey ve yatay; izle, indir, paylaş. Kılavuz PDF olarak da açılır.')),
        ReleaseItem(tr('Rusça ve Arapçada ekrana sığmayan yazılar düzeltildi.')),
      ]),
      ReleaseNote('1.0.7', [
        ReleaseItem(tr('LGS ve YKS konularında "Bu konuyu MEBİ\'de çalış" kısayolu: konu adı kopyalanır, MEB\'in ücretsiz MEBİ platformu açılır.')),
      ]),
      ReleaseNote('1.0.6', [
        ReleaseItem(tr('Açılış animasyonu müzikle eş zamanlı: daireler notalarla dolar, SINAV yazısı vuruşta oturur.')),
        ReleaseItem(tr('Profilde rozetler açılır kapanır menüde, gruplara ayrılmış olarak görünür.')),
        ReleaseItem(tr('Resmî çıkmış sorular: her sınavın bağlantısı doğrudan ÖSYM ve MEB\'in soru kitapçığı sayfasını açar.')),
      ]),
      ReleaseNote('1.0.5', [
        ReleaseItem(tr('Ana sayfadaki öneri kartı yenilendi: ürünler görselli gösterilir ve internetsiz de görünür.')),
        ReleaseItem(tr('Eksik arayüz çevirileri tamamlandı, küçük düzeltmeler.')),
      ]),
      ReleaseNote('1.0.4', [
        ReleaseItem(tr('Öğretmenlik: MEB-AGS (eğitim bilimleri ve MEB mevzuatı) ile 25 ÖABT branşının tamamı; alan bilgisi ve alan eğitimi konuları.')),
        ReleaseItem(tr('YDS: Arnavutça, Boşnakça, Danca, Ermenice, Gürcüce, Lehçe, Macarca, Rumence, Sırpça ve Ukraynaca için dil bilgisi, kelime ve çeviri.')),
        ReleaseItem(tr('Tüm konu anlatımlarına yeni çözümlü örnekler ve her bölümün sonunda sınav ipucu.')),
        ReleaseItem(tr('345 konuda 15.800\'den fazla soru.')),
      ]),
      ReleaseNote('1.0.3', [
        ReleaseItem(tr('Ayrıntılı konu anlatımları: KPSS Genel Yetenek ve Genel Kültür derslerinin tamamı, İnkılap Tarihi, Edebiyat, Fizik ve Din Kültürü.')),
        ReleaseItem(tr('Hamburger menü: uygulamadaki her bölüm tek yerde, gruplu; menünün içinde arama.')),
        ReleaseItem(tr('Hızlı arama: konu, hap bilgi, 10.000+ soru, not ve özellikler tek kutudan; bilgisayarda Ctrl+F.')),
        ReleaseItem(tr('Sınav tarihleri ÖSYM\'nin resmî takviminden her gün güncellenir; geri sayım ve başvuru hatırlatıcısı bu tarihleri kullanır.')),
      ]),
      ReleaseNote('1.0.2', [
        ReleaseItem(tr('Sınav seçimi: tek kalan sınavı kaldırmak isteyince ne yapman gerektiği açıkça söylenir; ana sınavın etiketle gösterilir.')),
        ReleaseItem(tr('Karma deneme gerçek sınav uzunluğunda: her seferinde tüm konulardan dengeli, karışık sorular.')),
        ReleaseItem(tr('Odak modu küçük ekranlara sığar; süre düğmeleri gündüz temasında da görünür.')),
        ReleaseItem(tr('Görünüm düzeltmeleri: gece modunda seçili düğmelerde beyaz yazı, kronometrede Sıfırla düğmesi, Profil\'de doğru sürüm numarası.')),
      ]),
      ReleaseNote('1.0.1', [
        ReleaseItem(tr('Soru sayısı 10.000\'i aştı: KPSS Tarih, Türkçe, Coğrafya ve Vatandaşlık\'ta yaklaşık 1.000\'er soru.')),
        ReleaseItem(tr('LGS için Fen Bilimleri, İnkılap Tarihi ve Din Kültürü dersleri.')),
        ReleaseItem(tr('YKS için Fizik, Kimya, Biyoloji ve Edebiyat; HMGS ve KPSS A için Hukuk; TUS ve DUS için Temel Tıp Bilimleri.')),
        ReleaseItem(tr('YDS Japonca, Portekizce, Farsça, Yunanca, Bulgarca, Çince, Korece ve Hollandaca soruları.')),
        ReleaseItem(tr('Açıklamaların altında dayanak: kanun maddesi mevzuat.gov.tr\'de açılır; Güncel mevzuat ekranı ve hata bildirme.')),
        ReleaseItem(tr('Güvenlik ve Askerî bölümü: polis, jandarma, sahil güvenlik, TSK ve diğer güvenlik kadroları için 17 sınav; Kolluk Meslek Bilgisi, Askerî Genel Bilgiler, Misyon Koruma, Mülakat ve Fiziki Yeterlilik dersleri.')),
        ReleaseItem(tr('Fiziki yeterlilik kronometresi, mülakat provası, nöbet modu ve terfi takvimi.')),
        ReleaseItem(tr('Düello kodları tüm sınavlarda çalışır.')),
        ReleaseItem(tr('Kütüphanede "Özet çıkar": notundan yapay zekâyla bölüm bölüm özet, hap kartları, kavramlar ve sorular.')),
        ReleaseItem(tr('Podcast\'te stüdyo ses: iki sunucu gerçek insan sesiyle konuşur; konu podcastleri Pro\'da sınırsız.')),
        ReleaseItem(tr('Netice Sınav Pro: reklamsız kullanım ve daha çok yapay zekâ hakkı (satışa açıldığında Profil\'den).')),
      ]),
      ReleaseNote('1.0.0', [
        ReleaseItem(tr('KPSS, YDS, YÖKDİL, ALES, DGS, YKS, ehliyet ve diğer sınavlar için konu özeti, hap bilgi ve soru.')),
        ReleaseItem(tr('Süreli denemeler, zayıf konu radarı, yanlış defteri ve günlük 5 dakikalık paket.')),
        ReleaseItem(tr('Konuları podcast olarak dinle, arkadaşınla düello yap, Türkiye geneli denemeye katıl.')),
        ReleaseItem(tr('Mevzuat değişince ana sayfada bilgi kartı çıkar; geçerliliğini yitiren sorular kaldırılır.')),
      ]),
    ];

/// "1.2.10" > "1.2.9" karşılaştırması (sayı sayı).
int compareVersions(String a, String b) {
  List<int> parts(String v) => [for (final p in v.split('+').first.split('.')) int.tryParse(p.trim()) ?? 0];
  final x = parts(a), y = parts(b);
  for (var i = 0; i < 3; i++) {
    final d = (i < x.length ? x[i] : 0) - (i < y.length ? y[i] : 0);
    if (d != 0) return d.sign;
  }
  return 0;
}

/// [from] sürümünden sonra gelen ve [to] dahil sürümlerin bu platforma ait maddeleri.
List<ReleaseItem> notesBetween(String from, String to, [List<ReleaseNote>? notes]) => [
      for (final n in notes ?? releaseNotes())
        if (compareVersions(n.version, from) > 0 && compareVersions(n.version, to) <= 0)
          for (final i in n.items)
            if (i.forThisPlatform) i,
    ];

class UpdateService extends ChangeNotifier with WidgetsBindingObserver {
  UpdateService._();
  static final instance = UpdateService._();

  static const feedUrl = 'https://raw.githubusercontent.com/emrgngr/netice/reklamlar/surum/${AppFlavor.feedName}.json';

  /// Mağazadaki en yeni sürüm (bu platform için); bilinmiyorsa null.
  String? latest;

  /// Android: Google Play "güncelleme var" dedi (sürüm adı bilinmese de).
  /// Değer Play'deki sürüm kodudur.
  int? playVersionCode;

  /// Sürüm dosyasında verilen mağaza bağlantıları ("linkler": {"ios": "https://…"}).
  Map<String, String> links = const {};

  Object? _rawNotes;
  Map<String, List<ReleaseItem>>? _debugNotes;

  /// Sürüm dosyasındaki yenilik maddeleri: sürüm → maddeler (etkin dilde).
  Map<String, List<ReleaseItem>> get remoteNotes => _debugNotes ?? parseRemoteNotes(_rawNotes, L10n.code);

  /// Testler ve önizleme için.
  void debugSetLatest(String? v, {int? playCode, Map<String, List<ReleaseItem>>? notes}) {
    latest = v;
    playVersionCode = playCode;
    _debugNotes = notes;
    notifyListeners();
  }

  bool get _newerKnown => latest != null && compareVersions(latest!, appVersion) > 0;

  bool get updateAvailable => _newerKnown || playVersionCode != null;

  /// Kartta gösterilen sürüm adı; Android'de Play adı vermezse null.
  String? get latestLabel => _newerKnown ? latest : null;

  /// Kullanıcı kartı kapatınca saklanan anahtar: bir sonraki sürümde kart yine çıkar.
  String? get dismissKey => latestLabel ?? (playVersionCode != null ? 'play:$playVersionCode' : null);

  /// Bu cihazdaki sürümden sonra gelen yenilikler (en yeni önce, bu platform için).
  List<ReleaseItem> get pendingNotes {
    final out = <ReleaseItem>[];
    final versions = remoteNotes.keys.toList()..sort((a, b) => compareVersions(b, a));
    for (final v in versions) {
      if (compareVersions(v, appVersion) <= 0) continue;
      if (latestLabel != null && compareVersions(v, latestLabel!) > 0) continue;
      out.addAll(remoteNotes[v]!.where((i) => i.forThisPlatform));
    }
    return out;
  }

  /// Güncellemenin yapılacağı yer: mağaza sayfası; bilinmiyorsa uygulamanın sayfası.
  String get updateUrl {
    final own = links[currentPlatform];
    if (own != null && own.startsWith('https://')) return own;
    return currentPlatform == 'android' ? playStoreUrl : websiteUrl;
  }

  /// "Güncelle" düğmesi. Android'de Google Play güncellemeyi uygulamanın
  /// içinde yapar (mağazaya gitmeden); olmazsa mağaza sayfası açılır.
  Future<void> startUpdate() async {
    if (!kIsWeb && Platform.isAndroid && playVersionCode != null) {
      try {
        final r = await InAppUpdate.performImmediateUpdate();
        if (r != AppUpdateResult.inAppUpdateFailed) return;
      } catch (_) {}
    }
    try {
      await launchUrl(Uri.parse(updateUrl), mode: LaunchMode.externalApplication);
    } catch (_) {}
  }

  DateTime? _lastCheck;
  Timer? _timer;
  bool _observing = false;

  /// Açılışta, uygulamaya her dönüşte ve açık kaldıkça 6 saatte bir denetler.
  Future<void> check() async {
    if (!_observing) {
      _observing = true;
      WidgetsBinding.instance.addObserver(this);
      _timer = Timer.periodic(const Duration(hours: 6), (_) => check());
    }
    if (_lastCheck != null && DateTime.now().difference(_lastCheck!) < const Duration(hours: 1)) return;
    _lastCheck = DateTime.now();
    await Future.wait([_checkFeed(), if (!kIsWeb && Platform.isAndroid) _checkPlay()]);
    notifyListeners();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) check();
  }

  @override
  void dispose() {
    _timer?.cancel();
    if (_observing) WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  Future<void> _checkFeed() async {
    try {
      final r = await http
          .get(Uri.parse('$feedUrl?t=${DateTime.now().millisecondsSinceEpoch ~/ 3600000}'))
          .timeout(const Duration(seconds: 8));
      if (r.statusCode != 200) return;
      final j = jsonDecode(utf8.decode(r.bodyBytes));
      if (j is! Map) return;
      final v = j[currentPlatform] ?? j['hepsi'];
      latest = v is String && v.isNotEmpty ? v : null;
      final l = j['linkler'];
      links = {if (l is Map) for (final e in l.entries) if (e.value is String) '${e.key}': e.value as String};
      _rawNotes = j['notlar'];
      final ps = j['pro_satis'];
      SinavPro.instance.remoteSales = ps == true || (ps is Map && ps[currentPlatform] == true);
      ProSinir.instance.uzaktan(j['pro_sinir'], currentPlatform);
    } catch (_) {
      // İnternet yok: kart gösterilmez.
    }
  }

  /// Google Play'in kendi denetimi: mağaza sürümü onaylayıp yayımladığı an
  /// "güncelleme var" der. Play'den kurulmamış uygulamada hata verir, atlanır.
  Future<void> _checkPlay() async {
    try {
      final info = await InAppUpdate.checkForUpdate().timeout(const Duration(seconds: 10));
      playVersionCode = info.updateAvailability == UpdateAvailability.updateAvailable && info.immediateUpdateAllowed
          ? info.availableVersionCode ?? 0
          : null;
    } catch (_) {
      playVersionCode = null;
    }
  }
}

/// sinav.json içindeki "notlar": {"1.0.1": [{"p": ["ios"], "tr": "…", "en": "…"}]}
/// Bu dilde çeviri yoksa İngilizce, o da yoksa Türkçe metin alınır.
Map<String, List<ReleaseItem>> parseRemoteNotes(Object? raw, String lang) {
  if (raw is! Map) return const {};
  final out = <String, List<ReleaseItem>>{};
  raw.forEach((version, list) {
    if (version is! String || list is! List) return;
    final items = <ReleaseItem>[];
    for (final e in list) {
      if (e is! Map) continue;
      final text = e[lang] ?? e['en'] ?? e['tr'];
      if (text is! String || text.isEmpty) continue;
      final p = e['p'];
      items.add(ReleaseItem(text, {if (p is List) ...p.whereType<String>()}));
    }
    if (items.isNotEmpty) out[version] = items;
  });
  return out;
}
