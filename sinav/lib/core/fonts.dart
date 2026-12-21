import 'package:flutter/services.dart' show rootBundle;

import '../l10n/l10n.dart';

/// Yazı tipi grupları (Okuma ve ses ekranında ve kütüphanede süzgeç).
enum FontCat { easy, sans, round, serif, hand, display, mono, world }

extension FontCatLabel on FontCat {
  String get label => switch (this) {
        FontCat.easy => tr('Okuma kolaylığı'),
        FontCat.sans => tr('Modern'),
        FontCat.round => tr('Yuvarlak'),
        FontCat.serif => tr('Klasik (tırnaklı)'),
        FontCat.hand => tr('El yazısı'),
        FontCat.display => tr('Süslü / başlık'),
        FontCat.mono => tr('Eşit aralıklı (daktilo)'),
        FontCat.world => tr('Arapça ve Hintçe harfli'),
      };
}

/// Uygulamada seçilebilen bir yazı tipi. Hepsi açık lisanslıdır (SIL Open Font
/// License ya da Apache). Uygulamayla gelenler internetsiz çalışır; kütüphanedeki
/// 1.750'yi aşkın Google Fonts yazı tipi seçilince bir kez indirilir ve cihazda
/// saklanır (Netice ile aynı yapı).
///
/// [scripts]: desteklenen yazı sistemleri, harf harf: L Latin, E Latin
/// genişletilmiş (Türkçe, Azerice), C Kiril, G Yunan, A Arap, D Devanagari
/// (Hintçe), H İbrani, J Japon, K Kore, S Basitleştirilmiş Çince, T Geleneksel
/// Çince, I Tay, V Vietnam.
class SFont {
  const SFont(this.key, this.name, this.hint, this.cat, {this.scripts = 'CEL'});

  /// Kayıtta tutulan ad: uygulamayla gelenlerde Flutter yazı tipi ailesi
  /// (eski kayıtlarla uyumlu), kütüphaneden indirilenlerde "g:Yazı Tipi Adı".
  final String key;
  final String name;

  /// Bir cümlelik tanıtım (Türkçe; ekranda tr() ile çevrilir).
  final String hint;
  final FontCat cat;
  final String scripts;

  /// İnternetten indirilen (Google Fonts kütüphanesi) yazı tipi mi.
  bool get online => key.startsWith('g:');

  /// Flutter'daki yazı tipi ailesi.
  String get family => online ? 'GF $name' : key;

  bool get easy => cat == FontCat.easy;

  /// Bu yazı tipi [lang] dilinin harflerini taşıyor mu.
  bool supports(String lang) {
    final need = switch (lang) {
      'tr' || 'az' => 'E',
      'ru' => 'C',
      'ar' => 'A',
      'hi' => 'D',
      'zh' => 'S',
      'ja' => 'J',
      'ko' => 'K',
      _ => 'L',
    };
    return scripts.contains(need) || (need == 'S' && scripts.contains('T'));
  }

  factory SFont.google(String name, {FontCat cat = FontCat.sans, String scripts = 'L'}) =>
      SFont('g:$name', name, '', cat, scripts: scripts);
}

class AppFonts {
  static const defaultKey = 'PlusJakartaSans';

  /// Uygulamayla gelen (internetsiz çalışan) yazı tipleri; grup sırasıyla.
  static const bundled = [
    // Okuma kolaylığı
    SFont('PlusJakartaSans', 'Plus Jakarta Sans', 'Varsayılan', FontCat.easy, scripts: 'ELV'),
    SFont('AtkinsonHyperlegible', 'Atkinson Hyperlegible', 'Az gören okurlar için, harfler kolay ayırt edilir', FontCat.easy, scripts: 'EL'),
    SFont('Lexend', 'Lexend', 'Akıcı okuma için geniş aralıklı', FontCat.easy, scripts: 'EL'),
    SFont('Andika', 'Andika', 'Disleksi dostu, sade harf biçimleri', FontCat.easy, scripts: 'CEGLV'),
    SFont('Mali', 'Mali', 'Çocuk dostu, yuvarlak ve açık', FontCat.easy, scripts: 'EL'),
    // Modern
    SFont('Inter', 'Inter', 'Ekranda net, çok kullanılan', FontCat.sans),
    SFont('Roboto', 'Roboto', 'Android\'in tanıdık yazısı', FontCat.sans),
    SFont('NotoSansUI', 'Noto Sans', 'Her dilde aynı görünen dengeli yazı', FontCat.sans, scripts: 'CEGL'),
    SFont('OpenSans', 'Open Sans', 'Geniş harfli, ekranda rahat okunur', FontCat.sans, scripts: 'CEGL'),
    SFont('ArialBenzeri', 'Arial', 'Sade ve tanıdık, her yerde okunur', FontCat.sans),
    SFont('Lato', 'Lato', 'Sıcak ve dengeli', FontCat.sans),
    SFont('Nunito', 'Nunito', 'Yumuşak köşeli', FontCat.sans),
    SFont('Montserrat', 'Montserrat', 'Geniş ve güçlü', FontCat.sans),
    SFont('Poppins', 'Poppins', 'Geometrik, ferah', FontCat.sans, scripts: 'DEL'),
    SFont('Manrope', 'Manrope', 'Sade ve modern', FontCat.sans),
    SFont('Mulish', 'Mulish', 'İnce ve okunaklı', FontCat.sans),
    SFont('WorkSans', 'Work Sans', 'Uzun metinde rahat', FontCat.sans, scripts: 'EL'),
    SFont('PTSans', 'PT Sans', 'Resmî belgelerde rahat okunur', FontCat.sans),
    SFont('IBMPlexSans', 'IBM Plex Sans', 'Teknik ve düzenli', FontCat.sans),
    SFont('DMSans', 'DM Sans', 'Kompakt ve temiz', FontCat.sans, scripts: 'EL'),
    SFont('Figtree', 'Figtree', 'Dostça ve açık', FontCat.sans, scripts: 'EL'),
    SFont('Raleway', 'Raleway', 'Zarif başlıklar', FontCat.sans),
    SFont('TitilliumWeb', 'Titillium Web', 'Dar, çok metin sığar', FontCat.sans, scripts: 'EL'),
    SFont('Barlow', 'Barlow', 'Hafif yuvarlak, dar', FontCat.sans, scripts: 'EL'),
    SFont('Hind', 'Hind', 'Sade ve düz', FontCat.sans, scripts: 'DEL'),
    SFont('Exo2', 'Exo 2', 'Teknolojik, köşeli', FontCat.sans),
    SFont('JosefinSans', 'Josefin Sans', 'İnce, zarif ve geometrik', FontCat.sans, scripts: 'EL'),
    SFont('Oswald', 'Oswald', 'Uzun boylu, dar ve güçlü', FontCat.sans),
    // Yuvarlak
    SFont('Quicksand', 'Quicksand', 'Yuvarlak uçlu', FontCat.round, scripts: 'EL'),
    SFont('VarelaRound', 'Varela Round', 'Yumuşak ve sakin', FontCat.round, scripts: 'EHL'),
    SFont('Comfortaa', 'Comfortaa', 'Yuvarlak, geniş', FontCat.round),
    // Klasik (tırnaklı)
    SFont('NotoSerif', 'Noto Serif', 'Kitap gibi, her harfi var', FontCat.serif),
    SFont('TimesBenzeri', 'Times', 'Resmî yazılara uygun, tırnaklı klasik yazı', FontCat.serif),
    SFont('Lora', 'Lora', 'Kitap sayfası gibi, uzun metinlere uygun', FontCat.serif, scripts: 'CEGL'),
    SFont('Literata', 'Literata', 'E-kitap okuma yazısı', FontCat.serif),
    SFont('PTSerif', 'PT Serif', 'Mevzuat ve resmî metin havası', FontCat.serif),
    SFont('LibreBaskerville', 'Libre Baskerville', 'Klasik kitap yazısı', FontCat.serif, scripts: 'EL'),
    SFont('Bitter', 'Bitter', 'Ekran için tırnaklı', FontCat.serif),
    SFont('RobotoSlab', 'Roboto Slab', 'Kalın tırnaklı, net', FontCat.serif),
    SFont('ZillaSlab', 'Zilla Slab', 'Gazete havası', FontCat.serif, scripts: 'EL'),
    SFont('CrimsonPro', 'Crimson Pro', 'Zarif, ince', FontCat.serif, scripts: 'EL'),
    SFont('Alegreya', 'Alegreya', 'Edebî metinler için', FontCat.serif),
    SFont('PlayfairDisplay', 'Playfair Display', 'Dergi başlığı zarafeti', FontCat.serif),
    SFont('Cinzel', 'Cinzel', 'Anıt yazısı gibi, büyük harfli', FontCat.serif, scripts: 'EL'),
    // El yazısı
    SFont('PatrickHand', 'Patrick Hand', 'El yazısı, not havası', FontCat.hand, scripts: 'EL'),
    SFont('Caveat', 'Caveat', 'Hızlı alınmış not gibi', FontCat.hand),
    SFont('Kalam', 'Kalam', 'Kalemle yazılmış, sıcak', FontCat.hand, scripts: 'DEL'),
    SFont('Itim', 'Itim', 'Yuvarlak el yazısı', FontCat.hand, scripts: 'EL'),
    SFont('AmaticSC', 'Amatic SC', 'İnce, uzun el yazısı', FontCat.hand, scripts: 'CEHL'),
    SFont('DancingScript', 'Dancing Script', 'Bitişik, zarif el yazısı', FontCat.hand, scripts: 'EL'),
    SFont('KaushanScript', 'Kaushan Script', 'Fırça darbeli bitişik yazı', FontCat.hand, scripts: 'EL'),
    SFont('Pacifico', 'Pacifico', 'Neşeli, kalın bitişik yazı', FontCat.hand),
    // Süslü / başlık
    SFont('AbrilFatface', 'Abril Fatface', 'Kalın, gösterişli başlık', FontCat.display, scripts: 'EL'),
    SFont('Lobster', 'Lobster', 'Eğlenceli, bitişik başlık', FontCat.display),
    SFont('Righteous', 'Righteous', 'Retro, iddialı başlık', FontCat.display, scripts: 'EL'),
    SFont('Anton', 'Anton', 'Afiş yazısı, çok kalın ve dar', FontCat.display, scripts: 'EL'),
    // Eşit aralıklı (daktilo)
    SFont('RobotoMono', 'Roboto Mono', 'Eşit aralıklı', FontCat.mono),
    SFont('JetBrainsMono', 'JetBrains Mono', 'Eşit aralıklı, net', FontCat.mono),
    SFont('CourierPrime', 'Courier Prime', 'Daktilo yazısı', FontCat.mono, scripts: 'EL'),
    SFont('IBMPlexMono', 'IBM Plex Mono', 'Teknik belge havası', FontCat.mono),
    SFont('SourceCodePro', 'Source Code Pro', 'Sade eşit aralıklı', FontCat.mono),
    SFont('SpaceMono', 'Space Mono', 'Geometrik daktilo', FontCat.mono, scripts: 'EL'),
    // Arapça ve Hintçe harfli
    SFont('Amiri', 'Amiri', 'Klasik Arap nesih yazısı', FontCat.world, scripts: 'AEL'),
    SFont('NotoNaskhArabic', 'Noto Naskh Arabic', 'Arapça kitap yazısı', FontCat.world, scripts: 'AEL'),
    SFont('NotoKufiArabic', 'Noto Kufi Arabic', 'Arapça kûfî, modern', FontCat.world, scripts: 'AEL'),
    SFont('Cairo', 'Cairo', 'Arapça ve Latin, çağdaş', FontCat.world, scripts: 'AEL'),
    SFont('Tajawal', 'Tajawal', 'Arapça, ince ve sade', FontCat.world, scripts: 'AL'),
    SFont('ReemKufi', 'Reem Kufi', 'Arapça kûfî başlık', FontCat.world, scripts: 'AEL'),
    SFont('Mukta', 'Mukta', 'Hintçe (Devanagari) ve Latin', FontCat.world, scripts: 'DEL'),
  ];

  static final _byKey = {for (final f in bundled) f.key: f};

  /// Bir anahtarın yazı tipi (bilinmeyen anahtarda varsayılan).
  static SFont of(String? key) {
    if (key == null) return bundled.first;
    final b = _byKey[key];
    if (b != null) return b;
    if (key.startsWith('g:') && key.length > 2) return FontCatalog.byKey(key) ?? SFont.google(key.substring(2));
    return bundled.first;
  }

  /// Kayıttaki anahtardan Flutter yazı tipi ailesi.
  static String family(String? key) => of(key).family;

  /// Bilinen bir anahtar mı (uygulamayla gelen ya da kütüphaneden).
  static bool isValid(String? key) => key != null && (_byKey.containsKey(key) || (key.startsWith('g:') && key.length > 2));
}

/// Google Fonts kütüphanesinin listesi (assets/fonts/google_fonts.txt:
/// "Ad|grup|yazı sistemleri"; Netice ile aynı dosya). Bir kez okunur.
class FontCatalog {
  static List<SFont>? _fonts;
  static Map<String, SFont> _map = {};

  static List<SFont> get loaded => _fonts ?? const [];

  static SFont? byKey(String key) => _map[key];

  static Future<List<SFont>> load() async {
    if (_fonts != null) return _fonts!;
    String text;
    try {
      text = await rootBundle.loadString('assets/fonts/google_fonts.txt');
    } catch (_) {
      text = '';
    }
    return parse(text);
  }

  static List<SFont> parse(String text) {
    final have = {for (final f in AppFonts.bundled) f.name.toLowerCase()};
    final out = <SFont>[];
    for (final line in text.split('\n')) {
      final p = line.split('|');
      if (p.length < 3 || p[0].trim().isEmpty) continue;
      final name = p[0].trim();
      // Uygulamayla gelen bir yazı tipi kütüphanede ikinci kez görünmesin.
      if (have.contains(name.toLowerCase())) continue;
      final scripts = p[2].trim();
      final cat = switch (p[1]) {
        's' => FontCat.sans,
        'h' => FontCat.hand,
        'm' => FontCat.mono,
        'd' => FontCat.display,
        _ => FontCat.serif,
      };
      out.add(SFont.google(name, cat: cat, scripts: scripts));
    }
    _fonts = out;
    _map = {for (final f in out) f.key: f};
    return out;
  }
}

/// Yazı tipi kartlarında gösterilen, dile göre birkaç harf.
String fontSample([String? lang]) => switch (lang ?? L10n.code) {
      'tr' => 'Aa Şğ İı',
      'az' => 'Aa Əş',
      'ru' => 'Аа Жж',
      'ar' => 'أب جد',
      'hi' => 'अआ कख',
      'zh' => 'Aa 汉字',
      'ja' => 'Aa あ字',
      'ko' => 'Aa 가나',
      'de' => 'Aa Äß',
      'fr' => 'Aa Éç',
      'es' => 'Aa Ññ',
      'pt' => 'Aa Ãç',
      'it' => 'Aa Èò',
      _ => 'Aa Bb',
    };
