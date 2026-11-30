import '../l10n/l10n.dart';

/// Uygulamada ve belgelerde seçilebilen yazı tipleri. Hepsi açık lisanslıdır
/// (SIL Open Font License); Türkçe, Azerice, Almanca, İspanyolca, Fransızca,
/// İtalyanca, Portekizce, Endonezce harflerini taşır. Arapça, Çince, Japonca,
/// Korece ve Hintçe harfler her yazı tipinde Noto yedekleriyle yazılır.
class AppFont {
  const AppFont(this.key, this.family, this.pdfFile, this.wordName, {this.italic = true});

  /// Kayıtta tutulan ad (eski kayıtlarla uyumlu: netice, times, arial).
  final String key;

  /// Flutter'daki yazı tipi ailesi (pubspec.yaml).
  final String family;

  /// assets/pdf_fonts içindeki dosya adı öneki (-Regular / -Bold …);
  /// null ise Netice'nin kendi yazı tipi (assets/fonts).
  final String? pdfFile;

  /// Word belgelerinde yazılan yazı tipi adı.
  final String wordName;

  /// Eğik (italik) biçimi var mı.
  final bool italic;

  String get label => switch (key) {
        'times' => tr('Times New Roman benzeri (tırnaklı)'),
        'arial' => tr('Arial benzeri (sade)'),
        'noto' => tr('Noto Sans (dengeli)'),
        'opensans' => tr('Open Sans (geniş, rahat)'),
        'lora' => tr('Lora (kitap)'),
        'andika' => tr('Andika (kolay okunur)'),
        _ => tr('Netice (modern)'),
      };

  /// Kısa ad (seçim kartlarında).
  String get shortName => switch (key) {
        'times' => 'Times',
        'arial' => 'Arial',
        'noto' => 'Noto Sans',
        'opensans' => 'Open Sans',
        'lora' => 'Lora',
        'andika' => 'Andika',
        _ => 'Netice',
      };

  /// Bir cümlelik tanıtım.
  String get hint => switch (key) {
        'times' => tr('Resmî yazılara uygun, tırnaklı klasik yazı'),
        'arial' => tr('Sade ve tanıdık, her yerde okunur'),
        'noto' => tr('Her dilde aynı görünen dengeli yazı'),
        'opensans' => tr('Geniş harfli, ekranda rahat okunur'),
        'lora' => tr('Kitap sayfası gibi, uzun metinlere uygun'),
        'andika' => tr('Harfleri birbirine karışmaz; çocuklar ve az görenler için'),
        _ => tr('Netice\'nin kendi modern yazısı'),
      };

  static const netice = AppFont('netice', 'PlusJakartaSans', null, 'Calibri');
  static const all = [
    netice,
    AppFont('noto', 'NotoSansUI', 'NotoSans', 'Noto Sans', italic: false),
    AppFont('opensans', 'OpenSans', 'OpenSans', 'Open Sans'),
    AppFont('arial', 'ReportSans', 'LiberationSans', 'Arial'),
    AppFont('times', 'ReportSerif', 'LiberationSerif', 'Times New Roman'),
    AppFont('lora', 'Lora', 'Lora', 'Lora'),
    AppFont('andika', 'Andika', 'Andika', 'Andika', italic: false),
  ];

  static List<String> get keys => [for (final f in all) f.key];

  static AppFont of(String? key) => all.firstWhere((f) => f.key == key, orElse: () => netice);
}

/// Uygulama yazı boyutu seçenekleri (ekran yazılarının büyütme oranı).
class AppTextSize {
  static const values = [0.9, 1.0, 1.1, 1.2, 1.35, 1.5];

  static String label(double v) => switch (v) {
        0.9 => tr('Küçük'),
        1.0 => tr('Normal'),
        1.1 => tr('Biraz büyük'),
        1.2 => tr('Büyük'),
        1.35 => tr('Daha büyük'),
        _ => tr('En büyük'),
      };

  /// Kayıttaki değeri en yakın seçeneğe yuvarlar.
  static double snap(double v) =>
      values.reduce((a, b) => (a - v).abs() <= (b - v).abs() ? a : b);
}
