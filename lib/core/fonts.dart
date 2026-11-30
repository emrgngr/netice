import 'package:flutter/services.dart' show rootBundle;

import '../l10n/l10n.dart';

/// Yazı tipi grupları (Ayarlar ve kitapçıkta süzgeç olarak gösterilir).
enum AppFontCategory { sans, serif, hand, display, mono }

extension AppFontCategoryLabel on AppFontCategory {
  String get label => switch (this) {
        AppFontCategory.sans => tr('Sade'),
        AppFontCategory.serif => tr('Tırnaklı'),
        AppFontCategory.hand => tr('El yazısı'),
        AppFontCategory.display => tr('Süslü / başlık'),
        AppFontCategory.mono => tr('Daktilo'),
      };
}

/// Uygulamada ve belgelerde seçilebilen yazı tipleri. Hepsi açık lisanslıdır
/// (SIL Open Font License ya da Apache). Uygulamayla gelenler internetsiz
/// çalışır; kütüphanedeki 1.700'ü aşkın Google Fonts yazı tipi seçilince bir
/// kez indirilir ve cihazda saklanır.
///
/// [scripts]: desteklenen yazı sistemleri, harf harf: L Latin, E Latin
/// genişletilmiş (Türkçe, Azerice), C Kiril, G Yunan, A Arap, D Devanagari
/// (Hintçe), H İbrani, J Japon, K Kore, S Basitleştirilmiş Çince, T Geleneksel
/// Çince, I Tay, V Vietnam.
class AppFont {
  const AppFont(this.key, this.name, this.file, this.wordName, this.category,
      {this.scripts = 'CEL', this.easy = false, this.dir = 'pdf_fonts', this.italic = false, String? family})
      // ignore: prefer_initializing_formals
      : _family = family;

  /// Kayıtta tutulan ad (eski kayıtlarla uyumlu: netice, times, arial);
  /// internetten indirilenlerde "g:Yazı Tipi Adı".
  final String key;

  /// Görünen ad.
  final String name;

  /// assets/[dir] içindeki dosya adı öneki (-Regular / -Bold …); null ise
  /// Netice'nin kendi yazı tipi (assets/fonts) ya da internetten indirilen.
  final String? file;

  /// Word belgelerinde yazılan yazı tipi adı.
  final String wordName;

  final AppFontCategory category;
  final String scripts;

  /// Okuması özellikle kolay (çocuklar, disleksi, az görenler).
  final bool easy;
  final String dir;

  /// Eğik (italik) dosyaları var mı.
  final bool italic;
  final String? _family;

  /// İnternetten indirilen (Google Fonts kütüphanesi) yazı tipi mi.
  bool get online => key.startsWith('g:');

  /// Flutter'daki yazı tipi ailesi (pubspec.yaml ya da indirilip yüklenen).
  String get family => _family ?? (online ? 'GF $name' : name);

  String get label => switch (key) {
        'times' => tr('Times New Roman benzeri (tırnaklı)'),
        'arial' => tr('Arial benzeri (sade)'),
        'noto' => tr('Noto Sans (dengeli)'),
        'opensans' => tr('Open Sans (geniş, rahat)'),
        'lora' => tr('Lora (kitap)'),
        'andika' => tr('Andika (kolay okunur)'),
        'netice' => tr('Netice (modern)'),
        _ => '$name (${category.label.toLowerCase()})',
      };

  /// Kısa ad (seçim kartlarında).
  String get shortName => switch (key) {
        'times' => 'Times',
        'arial' => 'Arial',
        'netice' => 'Netice',
        _ => name,
      };

  /// Bir cümlelik tanıtım.
  String get hint => switch (key) {
        'times' => tr('Resmî yazılara uygun, tırnaklı klasik yazı'),
        'arial' => tr('Sade ve tanıdık, her yerde okunur'),
        'noto' => tr('Her dilde aynı görünen dengeli yazı'),
        'opensans' => tr('Geniş harfli, ekranda rahat okunur'),
        'lora' => tr('Kitap sayfası gibi, uzun metinlere uygun'),
        'andika' => tr('Harfleri birbirine karışmaz; çocuklar ve az görenler için'),
        'netice' => tr('Netice\'nin kendi modern yazısı'),
        _ => easy ? '${category.label} · ${tr('Kolay okunur')}' : category.label,
      };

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

  /// PDF için dosya yolu (uygulamayla gelenler).
  String? asset({bool bold = false}) {
    if (online) return null;
    if (file == null) return bold ? 'assets/fonts/PlusJakartaSans_700Bold.ttf' : 'assets/fonts/PlusJakartaSans_400Regular.ttf';
    return 'assets/$dir/$file-${bold ? 'Bold' : 'Regular'}.ttf';
  }

  static const netice = AppFont('netice', 'Netice', null, 'Calibri', AppFontCategory.sans, scripts: 'ELV', family: 'PlusJakartaSans');

  /// Uygulamayla gelen (internetsiz çalışan) yazı tipleri.
  static const bundled = [
    netice,
    AppFont('noto', 'Noto Sans', 'NotoSans', 'Noto Sans', AppFontCategory.sans, scripts: 'CEGL', family: 'NotoSansUI'),
    AppFont('opensans', 'Open Sans', 'OpenSans', 'Open Sans', AppFontCategory.sans, scripts: 'CEGL', italic: true, family: 'OpenSans'),
    AppFont('arial', 'Arial', 'LiberationSans', 'Arial', AppFontCategory.sans, italic: true, family: 'ReportSans'),
    AppFont('times', 'Times', 'LiberationSerif', 'Times New Roman', AppFontCategory.serif, italic: true, family: 'ReportSerif'),
    AppFont('lora', 'Lora', 'Lora', 'Lora', AppFontCategory.serif, scripts: 'CEGL', italic: true),
    AppFont('andika', 'Andika', 'Andika', 'Andika', AppFontCategory.sans, scripts: 'CEGLV', easy: true),
    AppFont('abrilfatface', 'Abril Fatface', 'AbrilFatface', 'Abril Fatface', AppFontCategory.display, scripts: 'EL', dir: 'fonts_extra'),
    AppFont('alegreya', 'Alegreya', 'Alegreya', 'Alegreya', AppFontCategory.serif, scripts: 'CEL', dir: 'fonts_extra'),
    AppFont('amaticsc', 'Amatic SC', 'AmaticSC', 'Amatic SC', AppFontCategory.hand, scripts: 'CEHL', dir: 'fonts_extra'),
    AppFont('amiri', 'Amiri', 'Amiri', 'Amiri', AppFontCategory.serif, scripts: 'AEL', dir: 'fonts_extra'),
    AppFont('atkinsonhyperlegiblenext', 'Atkinson Hyperlegible Next', 'AtkinsonHyperlegibleNext', 'Atkinson Hyperlegible Next', AppFontCategory.sans, scripts: 'EL', easy: true, dir: 'fonts_extra'),
    AppFont('barlow', 'Barlow', 'Barlow', 'Barlow', AppFontCategory.sans, scripts: 'EL', dir: 'fonts_extra'),
    AppFont('bitter', 'Bitter', 'Bitter', 'Bitter', AppFontCategory.serif, scripts: 'CEL', dir: 'fonts_extra'),
    AppFont('cairo', 'Cairo', 'Cairo', 'Cairo', AppFontCategory.display, scripts: 'AEL', dir: 'fonts_extra'),
    AppFont('caveat', 'Caveat', 'Caveat', 'Caveat', AppFontCategory.hand, scripts: 'CEL', dir: 'fonts_extra'),
    AppFont('cinzel', 'Cinzel', 'Cinzel', 'Cinzel', AppFontCategory.serif, scripts: 'EL', dir: 'fonts_extra'),
    AppFont('comfortaa', 'Comfortaa', 'Comfortaa', 'Comfortaa', AppFontCategory.display, scripts: 'CEL', easy: true, dir: 'fonts_extra'),
    AppFont('courierprime', 'Courier Prime', 'CourierPrime', 'Courier Prime', AppFontCategory.mono, scripts: 'EL', dir: 'fonts_extra'),
    AppFont('crimsonpro', 'Crimson Pro', 'CrimsonPro', 'Crimson Pro', AppFontCategory.serif, scripts: 'EL', dir: 'fonts_extra'),
    AppFont('dmsans', 'DM Sans', 'DMSans', 'DM Sans', AppFontCategory.sans, scripts: 'EL', dir: 'fonts_extra'),
    AppFont('dancingscript', 'Dancing Script', 'DancingScript', 'Dancing Script', AppFontCategory.hand, scripts: 'EL', dir: 'fonts_extra'),
    AppFont('exo2', 'Exo 2', 'Exo2', 'Exo 2', AppFontCategory.sans, scripts: 'CEL', dir: 'fonts_extra'),
    AppFont('figtree', 'Figtree', 'Figtree', 'Figtree', AppFontCategory.sans, scripts: 'EL', dir: 'fonts_extra'),
    AppFont('hind', 'Hind', 'Hind', 'Hind', AppFontCategory.sans, scripts: 'DEL', dir: 'fonts_extra'),
    AppFont('ibmplexmono', 'IBM Plex Mono', 'IBMPlexMono', 'IBM Plex Mono', AppFontCategory.mono, scripts: 'CEL', dir: 'fonts_extra'),
    AppFont('ibmplexsans', 'IBM Plex Sans', 'IBMPlexSans', 'IBM Plex Sans', AppFontCategory.sans, scripts: 'CEL', dir: 'fonts_extra'),
    AppFont('inter', 'Inter', 'Inter', 'Inter', AppFontCategory.sans, scripts: 'CEL', dir: 'fonts_extra'),
    AppFont('itim', 'Itim', 'Itim', 'Itim', AppFontCategory.hand, scripts: 'EL', dir: 'fonts_extra'),
    AppFont('jetbrainsmono', 'JetBrains Mono', 'JetBrainsMono', 'JetBrains Mono', AppFontCategory.mono, scripts: 'CEL', dir: 'fonts_extra'),
    AppFont('josefinsans', 'Josefin Sans', 'JosefinSans', 'Josefin Sans', AppFontCategory.sans, scripts: 'EL', dir: 'fonts_extra'),
    AppFont('kalam', 'Kalam', 'Kalam', 'Kalam', AppFontCategory.hand, scripts: 'DEL', dir: 'fonts_extra'),
    AppFont('kaushanscript', 'Kaushan Script', 'KaushanScript', 'Kaushan Script', AppFontCategory.hand, scripts: 'EL', dir: 'fonts_extra'),
    AppFont('lato', 'Lato', 'Lato', 'Lato', AppFontCategory.sans, scripts: 'CEL', dir: 'fonts_extra'),
    AppFont('lexend', 'Lexend', 'Lexend', 'Lexend', AppFontCategory.sans, scripts: 'EL', easy: true, dir: 'fonts_extra'),
    AppFont('librebaskerville', 'Libre Baskerville', 'LibreBaskerville', 'Libre Baskerville', AppFontCategory.serif, scripts: 'EL', dir: 'fonts_extra'),
    AppFont('literata', 'Literata', 'Literata', 'Literata', AppFontCategory.serif, scripts: 'CEL', dir: 'fonts_extra'),
    AppFont('lobster', 'Lobster', 'Lobster', 'Lobster', AppFontCategory.display, scripts: 'CEL', dir: 'fonts_extra'),
    AppFont('mali', 'Mali', 'Mali', 'Mali', AppFontCategory.hand, scripts: 'EL', easy: true, dir: 'fonts_extra'),
    AppFont('manrope', 'Manrope', 'Manrope', 'Manrope', AppFontCategory.sans, scripts: 'CEL', dir: 'fonts_extra'),
    AppFont('montserrat', 'Montserrat', 'Montserrat', 'Montserrat', AppFontCategory.sans, scripts: 'CEL', dir: 'fonts_extra'),
    AppFont('mukta', 'Mukta', 'Mukta', 'Mukta', AppFontCategory.sans, scripts: 'DEL', dir: 'fonts_extra'),
    AppFont('mulish', 'Mulish', 'Mulish', 'Mulish', AppFontCategory.sans, scripts: 'CEL', dir: 'fonts_extra'),
    AppFont('notokufiarabic', 'Noto Kufi Arabic', 'NotoKufiArabic', 'Noto Kufi Arabic', AppFontCategory.sans, scripts: 'AEL', dir: 'fonts_extra'),
    AppFont('notonaskharabic', 'Noto Naskh Arabic', 'NotoNaskhArabic', 'Noto Naskh Arabic', AppFontCategory.serif, scripts: 'AEL', dir: 'fonts_extra'),
    AppFont('notoserif', 'Noto Serif', 'NotoSerif', 'Noto Serif', AppFontCategory.serif, scripts: 'CEL', dir: 'fonts_extra'),
    AppFont('nunito', 'Nunito', 'Nunito', 'Nunito', AppFontCategory.sans, scripts: 'CEL', easy: true, dir: 'fonts_extra'),
    AppFont('oswald', 'Oswald', 'Oswald', 'Oswald', AppFontCategory.sans, scripts: 'CEL', dir: 'fonts_extra'),
    AppFont('ptsans', 'PT Sans', 'PTSans', 'PT Sans', AppFontCategory.sans, scripts: 'CEL', dir: 'fonts_extra'),
    AppFont('ptserif', 'PT Serif', 'PTSerif', 'PT Serif', AppFontCategory.serif, scripts: 'CEL', dir: 'fonts_extra'),
    AppFont('pacifico', 'Pacifico', 'Pacifico', 'Pacifico', AppFontCategory.hand, scripts: 'CEL', dir: 'fonts_extra'),
    AppFont('patrickhand', 'Patrick Hand', 'PatrickHand', 'Patrick Hand', AppFontCategory.hand, scripts: 'EL', easy: true, dir: 'fonts_extra'),
    AppFont('playfairdisplay', 'Playfair Display', 'PlayfairDisplay', 'Playfair Display', AppFontCategory.serif, scripts: 'CEL', dir: 'fonts_extra'),
    AppFont('poppins', 'Poppins', 'Poppins', 'Poppins', AppFontCategory.sans, scripts: 'DEL', dir: 'fonts_extra'),
    AppFont('quicksand', 'Quicksand', 'Quicksand', 'Quicksand', AppFontCategory.sans, scripts: 'EL', easy: true, dir: 'fonts_extra'),
    AppFont('raleway', 'Raleway', 'Raleway', 'Raleway', AppFontCategory.sans, scripts: 'CEL', dir: 'fonts_extra'),
    AppFont('reemkufi', 'Reem Kufi', 'ReemKufi', 'Reem Kufi', AppFontCategory.sans, scripts: 'AEL', dir: 'fonts_extra'),
    AppFont('righteous', 'Righteous', 'Righteous', 'Righteous', AppFontCategory.display, scripts: 'EL', dir: 'fonts_extra'),
    AppFont('roboto', 'Roboto', 'Roboto', 'Roboto', AppFontCategory.sans, scripts: 'CEL', dir: 'fonts_extra'),
    AppFont('robotomono', 'Roboto Mono', 'RobotoMono', 'Roboto Mono', AppFontCategory.mono, scripts: 'CEL', dir: 'fonts_extra'),
    AppFont('robotoslab', 'Roboto Slab', 'RobotoSlab', 'Roboto Slab', AppFontCategory.serif, scripts: 'CEL', dir: 'fonts_extra'),
    AppFont('sourcecodepro', 'Source Code Pro', 'SourceCodePro', 'Source Code Pro', AppFontCategory.mono, scripts: 'CEL', dir: 'fonts_extra'),
    AppFont('spacemono', 'Space Mono', 'SpaceMono', 'Space Mono', AppFontCategory.mono, scripts: 'EL', dir: 'fonts_extra'),
    AppFont('tajawal', 'Tajawal', 'Tajawal', 'Tajawal', AppFontCategory.sans, scripts: 'AL', dir: 'fonts_extra'),
    AppFont('titilliumweb', 'Titillium Web', 'TitilliumWeb', 'Titillium Web', AppFontCategory.sans, scripts: 'EL', dir: 'fonts_extra'),
    AppFont('varelaround', 'Varela Round', 'VarelaRound', 'Varela Round', AppFontCategory.sans, scripts: 'EHL', easy: true, dir: 'fonts_extra'),
    AppFont('worksans', 'Work Sans', 'WorkSans', 'Work Sans', AppFontCategory.sans, scripts: 'EL', dir: 'fonts_extra'),
    AppFont('zillaslab', 'Zilla Slab', 'ZillaSlab', 'Zilla Slab', AppFontCategory.serif, scripts: 'EL', dir: 'fonts_extra'),
  ];

  /// Geriye uyum: önceki sürümdeki adlar.
  static List<AppFont> get all => bundled;
  static List<String> get keys => [for (final f in bundled) f.key];

  static final _byKey = {for (final f in bundled) f.key: f};

  /// Geçerli bir yazı tipi anahtarı mı (uygulamayla gelen ya da kütüphaneden).
  static bool isValid(String? key) => key != null && (_byKey.containsKey(key) || (key.startsWith('g:') && key.length > 2));

  static AppFont of(String? key) {
    if (key == null) return netice;
    final b = _byKey[key];
    if (b != null) return b;
    if (key.startsWith('g:') && key.length > 2) return FontCatalog.byKey(key) ?? AppFont.google(key.substring(2));
    return netice;
  }

  /// Kütüphaneden (Google Fonts) bir yazı tipi.
  factory AppFont.google(String name, {AppFontCategory category = AppFontCategory.sans, String scripts = 'L'}) =>
      AppFont('g:$name', name, null, name, category, scripts: scripts);
}

/// Google Fonts kütüphanesinin listesi (assets/fonts_extra/google_fonts.txt:
/// "Ad|grup|yazı sistemleri"). İlk açılışta bir kez okunur.
class FontCatalog {
  static List<AppFont>? _fonts;
  static Map<String, AppFont> _map = {};

  static List<AppFont> get loaded => _fonts ?? const [];

  static AppFont? byKey(String key) => _map[key];

  static Future<List<AppFont>> load() async {
    if (_fonts != null) return _fonts!;
    String text;
    try {
      text = await rootBundle.loadString('assets/fonts_extra/google_fonts.txt');
    } catch (_) {
      text = '';
    }
    return parse(text);
  }

  static List<AppFont> parse(String text) {
    final out = <AppFont>[];
    for (final line in text.split('\n')) {
      final p = line.split('|');
      if (p.length < 3 || p[0].trim().isEmpty) continue;
      final cat = switch (p[1]) {
        's' => AppFontCategory.sans,
        'h' => AppFontCategory.hand,
        'm' => AppFontCategory.mono,
        'd' => AppFontCategory.display,
        _ => AppFontCategory.serif,
      };
      out.add(AppFont.google(p[0].trim(), category: cat, scripts: p[2].trim()));
    }
    _fonts = out;
    _map = {for (final f in out) f.key: f};
    return out;
  }
}

/// Uygulama yazı boyutu seçenekleri (ekran yazılarının büyütme oranı).
class AppTextSize {
  static const values = [0.85, 0.9, 1.0, 1.1, 1.2, 1.35, 1.5, 1.7, 2.0];

  static String label(double v) => switch (v) {
        0.85 => tr('En küçük'),
        0.9 => tr('Küçük'),
        1.0 => tr('Normal'),
        1.1 => tr('Biraz büyük'),
        1.2 => tr('Büyük'),
        1.35 => tr('Daha büyük'),
        1.5 => tr('Çok büyük'),
        1.7 => tr('Kocaman'),
        _ => tr('En büyük'),
      };

  /// Kayıttaki değeri en yakın seçeneğe yuvarlar.
  static double snap(double v) => values.reduce((a, b) => (a - v).abs() <= (b - v).abs() ? a : b);
}

/// Yazı tipi kartlarında gösterilen, dile göre birkaç harf.
String fontSample([String? lang]) => switch (lang ?? L10n.code) {
      'tr' => 'Aa Şğ',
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
