// Belgelerin altındaki resmî mağaza rozetleri (Google Play, App Store,
// Mac App Store, Microsoft Store) ve indirme karekodu için ayarlar.
// Ayarlar > Belgeler > "Mağaza rozetleri" ekranından değiştirilir.
//
// Marka kuralları (kodda uygulanır, ayarla değiştirilemez):
// - Rozetler resmî dosyalardır (assets/badges), yeniden çizilmez, renk ya da
//   saydamlık verilmez, kırpılmaz; belgenin dilindeki rozet kullanılır.
// - Apple: basılı belgede rozet yüksekliği en az 10 mm; çevresinde rozet
//   yüksekliğinin 1/4'ü kadar boşluk; birden çok rozet varsa App Store önce.
// - Google Play rozeti diğer rozetlerden küçük olamaz (aynı boyda çizilir).
import 'legal.dart';

/// Mağaza bağlantısı ve yayında olup olmadığı. Sıra Apple kuralına göre:
/// App Store önce.
class StoreLink {
  final String id; // assets/badges/<id>_<dil>.png
  final String name;
  final String url;
  final bool live;
  const StoreLink(this.id, this.name, this.url, this.live);
}

List<StoreLink> get storeLinks => [
      for (final s in _allStoreLinks)
        if (!applePlatform || s.id == 'app_store' || s.id == 'mac_app_store') s,
    ];

List<StoreLink> get _allStoreLinks => [
      StoreLink('app_store', 'App Store', appStoreLive ? appStoreLink : downloadPageUrl, appStoreLive),
      StoreLink('google_play', 'Google Play', playStoreUrl, playStoreLive),
      StoreLink('microsoft', 'Microsoft Store', msStoreUrl.isNotEmpty ? msStoreUrl : downloadPageUrl, msStoreUrl.isNotEmpty),
      StoreLink('mac_app_store', 'Mac App Store', macAppStoreLive ? appStoreLink : downloadPageUrl, macAppStoreLive),
    ];

/// Rozet boyu (basılı yükseklik, mm). Varsayılan küçük boy (kullanıcı
/// isteği, 2026-11-30); Apple'ın önerdiği alt sınır 10 mm ('normal').
const docBadgeSizes = {'mini': 6.0, 'small': 8.0, 'normal': 10.0, 'large': 12.0, 'xlarge': 14.0};

class DocBadgePrefs {
  /// Belgelerde rozet şeridi gösterilsin mi (ücretsiz sürümde hep açık).
  final bool enabled;

  /// Gösterilecek mağazalar (StoreLink.id).
  final Set<String> stores;

  /// Henüz yayında olmayan mağaza: 'soon' (rozet + "Yakında" yazısı) ya da 'hide'.
  final String upcoming;

  /// İndirme sayfasına giden karekod.
  final bool qr;

  /// "Netice ile hazırlandı" ve kısa tanıtım yazısı.
  final bool slogan;

  /// Rozet boyu: mini (6 mm), small (8 mm), normal (10 mm), large (12 mm), xlarge (14 mm).
  final String size;

  /// Çok sayfalı belgede: 'every' her sayfa, 'first' ilk sayfa, 'last' son sayfa.
  final String pages;

  /// Şerit görünümü: 'line' (ince çizgi), 'box' (açık zeminli kutu),
  /// 'band' (yeşil bant, yazılar beyaz).
  final String style;

  /// Rozet hizası: 'end' (sağda), 'center' (ortada), 'start' (solda).
  final String align;

  /// Optik formlarda (köşe işaretleri arasındaki alt boşlukta).
  final bool forms;

  /// Kitapçıklarda, karnelerde, raporlarda, etiketlerde vb.
  final bool documents;

  /// Word (.docx) belgelerinde alt bilgi olarak.
  final bool word;

  const DocBadgePrefs({
    this.enabled = true,
    this.stores = const {'app_store', 'google_play', 'microsoft', 'mac_app_store'},
    this.upcoming = 'soon',
    this.qr = true,
    this.slogan = true,
    this.size = 'mini',
    this.pages = 'every',
    this.style = 'line',
    this.align = 'end',
    this.forms = true,
    this.documents = true,
    this.word = true,
  });

  /// Raporların o an kullandığı ayar (AppStore günceller; Pro değilse
  /// [enabled], [forms], [documents], [word] hep açık).
  static DocBadgePrefs current = const DocBadgePrefs();

  double get heightMm => docBadgeSizes[size] ?? 6;

  /// Küçük boylarda (10 mm altı) yazı, karekod ve rozetler tek satırda.
  bool get compact => heightMm < 10;

  /// Çizilecek mağazalar (sıra: App Store önce).
  List<StoreLink> get visibleStores => [
        for (final s in storeLinks)
          if (stores.contains(s.id) && (s.live || upcoming != 'hide')) s,
      ];

  /// Çok sayfalı belgede bu sayfada şerit olsun mu.
  bool onPage(int page, int count) => switch (pages) {
        'first' => page == 1,
        'last' => page == count,
        _ => true,
      };

  DocBadgePrefs copyWith({
    bool? enabled,
    Set<String>? stores,
    String? upcoming,
    bool? qr,
    bool? slogan,
    String? size,
    String? pages,
    String? style,
    String? align,
    bool? forms,
    bool? documents,
    bool? word,
  }) =>
      DocBadgePrefs(
        enabled: enabled ?? this.enabled,
        stores: stores ?? this.stores,
        upcoming: upcoming ?? this.upcoming,
        qr: qr ?? this.qr,
        slogan: slogan ?? this.slogan,
        size: size ?? this.size,
        pages: pages ?? this.pages,
        style: style ?? this.style,
        align: align ?? this.align,
        forms: forms ?? this.forms,
        documents: documents ?? this.documents,
        word: word ?? this.word,
      );

  /// Ücretsiz sürüm: rozetler kapatılamaz (görünüm yine seçilebilir).
  DocBadgePrefs forFree() => copyWith(enabled: true, forms: true, documents: true, word: true, stores: stores.isEmpty ? const DocBadgePrefs().stores : stores);

  Map<String, dynamic> toJson() => {
        'enabled': enabled,
        'stores': stores.toList(),
        'upcoming': upcoming,
        'qr': qr,
        'slogan': slogan,
        'size': size,
        'pages': pages,
        'style': style,
        'align': align,
        'forms': forms,
        'documents': documents,
        'word': word,
      };

  factory DocBadgePrefs.fromJson(Map<String, dynamic> j) {
    const d = DocBadgePrefs();
    String pick(String k, Iterable<String> ok, String def) => ok.contains(j[k]) ? j[k] as String : def;
    return DocBadgePrefs(
      enabled: j['enabled'] as bool? ?? d.enabled,
      stores: j['stores'] is List ? {for (final x in j['stores'] as List) '$x'} : d.stores,
      upcoming: pick('upcoming', const ['soon', 'hide'], d.upcoming),
      qr: j['qr'] as bool? ?? d.qr,
      slogan: j['slogan'] as bool? ?? d.slogan,
      size: pick('size', docBadgeSizes.keys, d.size),
      pages: pick('pages', const ['every', 'first', 'last'], d.pages),
      style: pick('style', const ['line', 'box', 'band'], d.style),
      align: pick('align', const ['end', 'center', 'start'], d.align),
      forms: j['forms'] as bool? ?? d.forms,
      documents: j['documents'] as bool? ?? d.documents,
      word: j['word'] as bool? ?? d.word,
    );
  }
}
