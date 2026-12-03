// Sunum şablonları: renk, yazı tipi, süsleme ve vurgu biçimi.
// Kural: yeşil zemin üzerinde yazı her zaman beyazdır.

import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';

/// Vurgulanan (**…**) kelimenin biçimi.
enum SlideHighlight {
  /// Fosforlu kalem: yazının arkasında renkli şerit.
  marker,

  /// Kalın ve vurgu renginde.
  color,

  /// Altı kalın çizgili.
  underline,

  /// Renkli hap (zemin dolu, yazı beyaz).
  pill,
}

/// Zemin süslemesi.
enum SlideDeco { none, blobs, sidebar, topbar, grid, dots, notebook, chalk, frame, bauhaus, waves, glow, corner, columns, diagonal, confetti, rings, stripes }

class SlideTheme {
  final String id;
  /// Şablonun adı (dile göre).
  final String Function() nameOf;
  final bool dark;
  final Color bg;
  final Color? bg2;
  final Color surface;
  final Color ink;
  final Color muted;
  final Color accent;
  final Color accent2;

  /// Vurgu kaleminin rengi (marker biçiminde).
  final Color mark;
  final String titleFont;
  final String bodyFont;
  final FontWeight titleWeight;
  final bool titleUpper;
  final double titleSpacing;
  final SlideHighlight highlight;
  final SlideDeco deco;
  final double radius;

  /// Kapakta yazı ortada mı (yoksa solda).
  final bool coverCenter;

  /// Uygun olduğu kullanım (şablon seçicide süzgeç).
  final Set<SlideUse> uses;

  const SlideTheme({
    required this.id,
    required this.nameOf,
    this.dark = false,
    required this.bg,
    this.bg2,
    required this.surface,
    required this.ink,
    required this.muted,
    required this.accent,
    required this.accent2,
    required this.mark,
    required this.titleFont,
    required this.bodyFont,
    this.titleWeight = FontWeight.w800,
    this.titleUpper = false,
    this.titleSpacing = 0,
    this.highlight = SlideHighlight.marker,
    this.deco = SlideDeco.none,
    this.radius = 28,
    this.coverCenter = false,
    this.uses = const {},
  });

  String get name => nameOf();

  /// Vurgu rengi değiştirilmiş kopya.
  SlideTheme withAccent(Color? c) => c == null
      ? this
      : SlideTheme(
          id: id,
          nameOf: nameOf,
          dark: dark,
          bg: bg,
          bg2: bg2,
          surface: surface,
          ink: ink,
          muted: muted,
          accent: c,
          accent2: accent2,
          mark: highlight == SlideHighlight.marker ? c.withValues(alpha: 0.28) : mark,
          titleFont: titleFont,
          bodyFont: bodyFont,
          titleWeight: titleWeight,
          titleUpper: titleUpper,
          titleSpacing: titleSpacing,
          highlight: highlight,
          deco: deco,
          radius: radius,
          coverCenter: coverCenter,
          uses: uses,
        );

  /// Yazı tipi değiştirilmiş kopya (başlık ve gövde aynı yazı tipiyle).
  SlideTheme withFont(String f) => f.isEmpty
      ? this
      : SlideTheme(
          id: id,
          nameOf: nameOf,
          dark: dark,
          bg: bg,
          bg2: bg2,
          surface: surface,
          ink: ink,
          muted: muted,
          accent: accent,
          accent2: accent2,
          mark: mark,
          titleFont: f,
          bodyFont: f,
          titleWeight: titleWeight,
          titleUpper: titleUpper,
          titleSpacing: titleSpacing,
          highlight: highlight,
          deco: deco,
          radius: radius,
          coverCenter: coverCenter,
          uses: uses,
        );

  /// Dolu vurgu renginin üstündeki yazı rengi.
  Color onAccent(Color c) => c.computeLuminance() > 0.55 ? const Color(0xFF111827) : Colors.white;

  static SlideTheme byId(String id) => all.firstWhere((t) => t.id == id, orElse: () => all.first);

  static const List<SlideTheme> all = [
    SlideTheme(
      id: 'ferah',
      nameOf: _nFerah,
      bg: Color(0xFFF7FAFC),
      surface: Colors.white,
      ink: Color(0xFF0F1B3D),
      muted: Color(0xFF5B6478),
      accent: Color(0xFF059669),
      accent2: Color(0xFF0EA5E9),
      mark: Color(0x4D34D399),
      titleFont: 'PlusJakartaSans',
      bodyFont: 'PlusJakartaSans',
      deco: SlideDeco.blobs,
      uses: {SlideUse.lesson, SlideUse.school},
    ),
    SlideTheme(
      id: 'gece',
      nameOf: _nGece,
      dark: true,
      bg: Color(0xFF0B1430),
      bg2: Color(0xFF17244D),
      surface: Color(0xFF17244D),
      ink: Color(0xFFF4F6FB),
      muted: Color(0xFFA9B3CF),
      accent: Color(0xFF34D399),
      accent2: Color(0xFF60A5FA),
      mark: Color(0x5534D399),
      titleFont: 'PlusJakartaSans',
      bodyFont: 'PlusJakartaSans',
      highlight: SlideHighlight.color,
      deco: SlideDeco.glow,
      uses: {SlideUse.lesson, SlideUse.projector},
    ),
    SlideTheme(
      id: 'kurumsal',
      nameOf: _nKurumsal,
      bg: Colors.white,
      surface: Color(0xFFF1F4F9),
      ink: Color(0xFF13233F),
      muted: Color(0xFF5E6B82),
      accent: Color(0xFF1D4ED8),
      accent2: Color(0xFFF59E0B),
      mark: Color(0x331D4ED8),
      titleFont: 'Inter',
      bodyFont: 'Inter',
      titleWeight: FontWeight.w700,
      highlight: SlideHighlight.color,
      deco: SlideDeco.sidebar,
      radius: 12,
      uses: {SlideUse.official, SlideUse.academy},
    ),
    SlideTheme(
      id: 'akademik',
      nameOf: _nAkademik,
      bg: Color(0xFFFBF8F1),
      surface: Color(0xFFF3EDE0),
      ink: Color(0xFF2A1E17),
      muted: Color(0xFF6E5F52),
      accent: Color(0xFF8B1E3F),
      accent2: Color(0xFF1F4E79),
      mark: Color(0x338B1E3F),
      titleFont: 'Libre Baskerville',
      bodyFont: 'Crimson Pro',
      titleWeight: FontWeight.w700,
      highlight: SlideHighlight.underline,
      deco: SlideDeco.frame,
      radius: 6,
      coverCenter: true,
      uses: {SlideUse.university, SlideUse.official},
    ),
    SlideTheme(
      id: 'tebesir',
      nameOf: _nTebesir,
      dark: true,
      bg: Color(0xFF1F4D3A),
      bg2: Color(0xFF173B2D),
      surface: Color(0x1FFFFFFF),
      // Yeşil zemin: yazı beyaz.
      ink: Colors.white,
      muted: Color(0xFFDCE9E1),
      accent: Color(0xFFFDE68A),
      accent2: Color(0xFFFCA5A5),
      mark: Color(0x40FDE68A),
      titleFont: 'Patrick Hand',
      bodyFont: 'Patrick Hand',
      titleWeight: FontWeight.w400,
      highlight: SlideHighlight.color,
      deco: SlideDeco.chalk,
      radius: 18,
      uses: {SlideUse.school, SlideUse.kids},
    ),
    SlideTheme(
      id: 'defter',
      nameOf: _nDefter,
      bg: Color(0xFFFFFDF7),
      surface: Color(0xFFFFF7D6),
      ink: Color(0xFF1E2A4A),
      muted: Color(0xFF5A6382),
      accent: Color(0xFF2563EB),
      accent2: Color(0xFFDC2626),
      mark: Color(0x66FDE047),
      titleFont: 'Kalam',
      bodyFont: 'Kalam',
      titleWeight: FontWeight.w700,
      deco: SlideDeco.notebook,
      radius: 10,
      uses: {SlideUse.school, SlideUse.kids},
    ),
    SlideTheme(
      id: 'pastel',
      nameOf: _nPastel,
      bg: Color(0xFFFFF7FB),
      surface: Colors.white,
      ink: Color(0xFF3B2A52),
      muted: Color(0xFF7A6A8E),
      accent: Color(0xFF8B5CF6),
      accent2: Color(0xFFF472B6),
      mark: Color(0x55FBCFE8),
      titleFont: 'Comfortaa',
      bodyFont: 'Nunito',
      highlight: SlideHighlight.pill,
      deco: SlideDeco.confetti,
      radius: 40,
      coverCenter: true,
      uses: {SlideUse.kids, SlideUse.school},
    ),
    SlideTheme(
      id: 'okyanus',
      nameOf: _nOkyanus,
      dark: true,
      bg: Color(0xFF0E4D7A),
      bg2: Color(0xFF0B2E4F),
      surface: Color(0x26FFFFFF),
      ink: Colors.white,
      muted: Color(0xFFCFE6F5),
      accent: Color(0xFF67E8F9),
      accent2: Color(0xFFFDE68A),
      mark: Color(0x4067E8F9),
      titleFont: 'Montserrat',
      bodyFont: 'Lato',
      highlight: SlideHighlight.color,
      deco: SlideDeco.waves,
      uses: {SlideUse.lesson, SlideUse.projector},
    ),
    SlideTheme(
      id: 'gunbatimi',
      nameOf: _nGunbatimi,
      dark: true,
      bg: Color(0xFFF97316),
      bg2: Color(0xFFDB2777),
      surface: Color(0x2EFFFFFF),
      ink: Colors.white,
      muted: Color(0xFFFFE4D6),
      accent: Color(0xFFFEF08A),
      accent2: Color(0xFFFFFFFF),
      mark: Color(0x40FEF08A),
      titleFont: 'Poppins',
      bodyFont: 'Poppins',
      highlight: SlideHighlight.color,
      deco: SlideDeco.rings,
      coverCenter: true,
      uses: {SlideUse.lesson, SlideUse.projector},
    ),
    SlideTheme(
      id: 'orman',
      nameOf: _nOrman,
      dark: true,
      bg: Color(0xFF14532D),
      bg2: Color(0xFF052E16),
      surface: Color(0x22FFFFFF),
      // Yeşil zemin: yazı beyaz.
      ink: Colors.white,
      muted: Color(0xFFD1FAE5),
      accent: Color(0xFFFCD34D),
      accent2: Color(0xFFA7F3D0),
      mark: Color(0x40FCD34D),
      titleFont: 'Lora',
      bodyFont: 'Lora',
      titleWeight: FontWeight.w700,
      highlight: SlideHighlight.color,
      deco: SlideDeco.corner,
      uses: {SlideUse.university, SlideUse.lesson},
    ),
    SlideTheme(
      id: 'sade',
      nameOf: _nSade,
      bg: Colors.white,
      surface: Color(0xFFF5F5F5),
      ink: Color(0xFF111111),
      muted: Color(0xFF6B6B6B),
      accent: Color(0xFF111111),
      accent2: Color(0xFFE11D48),
      mark: Color(0x33E11D48),
      titleFont: 'Inter',
      bodyFont: 'Inter',
      titleWeight: FontWeight.w800,
      titleSpacing: -1.5,
      highlight: SlideHighlight.underline,
      radius: 0,
      uses: {SlideUse.official, SlideUse.university},
    ),
    SlideTheme(
      id: 'bauhaus',
      nameOf: _nBauhaus,
      bg: Color(0xFFF4EFE6),
      surface: Colors.white,
      ink: Color(0xFF1A1A1A),
      muted: Color(0xFF555555),
      accent: Color(0xFFD62828),
      accent2: Color(0xFF1D4ED8),
      mark: Color(0x55FACC15),
      titleFont: 'Josefin Sans',
      bodyFont: 'Work Sans',
      titleWeight: FontWeight.w700,
      titleUpper: true,
      titleSpacing: 2,
      highlight: SlideHighlight.pill,
      deco: SlideDeco.bauhaus,
      radius: 0,
      uses: {SlideUse.lesson, SlideUse.university},
    ),
    SlideTheme(
      id: 'neon',
      nameOf: _nNeon,
      dark: true,
      bg: Color(0xFF07070F),
      bg2: Color(0xFF1A0B2E),
      surface: Color(0xFF151528),
      ink: Color(0xFFF5F3FF),
      muted: Color(0xFFB4B0D0),
      accent: Color(0xFFF0ABFC),
      accent2: Color(0xFF22D3EE),
      mark: Color(0x55F0ABFC),
      titleFont: 'Exo 2',
      bodyFont: 'Exo 2',
      highlight: SlideHighlight.color,
      deco: SlideDeco.grid,
      radius: 20,
      uses: {SlideUse.projector, SlideUse.lesson},
    ),
    SlideTheme(
      id: 'retro',
      nameOf: _nRetro,
      bg: Color(0xFFFFF1DC),
      surface: Color(0xFFFFE4BC),
      ink: Color(0xFF3D2417),
      muted: Color(0xFF7A5A45),
      accent: Color(0xFFE76F51),
      accent2: Color(0xFF2A9D8F),
      mark: Color(0x55F4A261),
      titleFont: 'Righteous',
      bodyFont: 'Mulish',
      titleWeight: FontWeight.w400,
      deco: SlideDeco.stripes,
      radius: 24,
      uses: {SlideUse.school, SlideUse.lesson},
    ),
    SlideTheme(
      id: 'zarif',
      nameOf: _nZarif,
      bg: Color(0xFFFCFAF5),
      surface: Color(0xFFF4EEDF),
      ink: Color(0xFF1F1B16),
      muted: Color(0xFF6F665A),
      accent: Color(0xFFB08D3C),
      accent2: Color(0xFF1F3A5F),
      mark: Color(0x40E9D8A6),
      titleFont: 'Playfair Display',
      bodyFont: 'Lato',
      titleWeight: FontWeight.w700,
      highlight: SlideHighlight.color,
      deco: SlideDeco.frame,
      radius: 4,
      coverCenter: true,
      uses: {SlideUse.official, SlideUse.university},
    ),
    SlideTheme(
      id: 'teknoloji',
      nameOf: _nTeknoloji,
      dark: true,
      bg: Color(0xFF0D1117),
      bg2: Color(0xFF161B22),
      surface: Color(0xFF161B22),
      ink: Color(0xFFE6EDF3),
      muted: Color(0xFF8B949E),
      accent: Color(0xFF58A6FF),
      accent2: Color(0xFF3FB950),
      mark: Color(0x5558A6FF),
      titleFont: 'Manrope',
      bodyFont: 'IBM Plex Sans',
      titleWeight: FontWeight.w700,
      highlight: SlideHighlight.color,
      deco: SlideDeco.dots,
      radius: 14,
      uses: {SlideUse.university, SlideUse.projector},
    ),
    SlideTheme(
      id: 'karsitlik',
      nameOf: _nKarsitlik,
      dark: true,
      bg: Color(0xFF000000),
      surface: Color(0xFF1A1A1A),
      ink: Colors.white,
      muted: Color(0xFFE5E5E5),
      accent: Color(0xFFFFE600),
      accent2: Color(0xFF00E5FF),
      mark: Color(0xFFFFE600),
      titleFont: 'Atkinson Hyperlegible Next',
      bodyFont: 'Atkinson Hyperlegible Next',
      highlight: SlideHighlight.color,
      radius: 12,
      uses: {SlideUse.projector, SlideUse.official, SlideUse.kids},
    ),
    SlideTheme(
      id: 'gazete',
      nameOf: _nGazete,
      bg: Color(0xFFF7F4EC),
      surface: Color(0xFFEDE8DA),
      ink: Color(0xFF151515),
      muted: Color(0xFF555048),
      accent: Color(0xFFB91C1C),
      accent2: Color(0xFF151515),
      mark: Color(0x33B91C1C),
      titleFont: 'Playfair Display',
      bodyFont: 'PT Serif',
      titleWeight: FontWeight.w800,
      highlight: SlideHighlight.underline,
      deco: SlideDeco.columns,
      radius: 0,
      uses: {SlideUse.university, SlideUse.lesson},
    ),
    SlideTheme(
      id: 'enerji',
      nameOf: _nEnerji,
      bg: Color(0xFFFFFFFF),
      surface: Color(0xFFF0F9FF),
      ink: Color(0xFF0B1B34),
      muted: Color(0xFF52627A),
      accent: Color(0xFF2563EB),
      accent2: Color(0xFFF43F5E),
      mark: Color(0x40FACC15),
      titleFont: 'Lexend',
      bodyFont: 'Lexend',
      deco: SlideDeco.diagonal,
      radius: 22,
      uses: {SlideUse.school, SlideUse.lesson},
    ),
    SlideTheme(
      id: 'askeri',
      nameOf: _nAskeri,
      dark: true,
      bg: Color(0xFF1F2A1E),
      bg2: Color(0xFF2E3A28),
      surface: Color(0x1FFFFFFF),
      // Koyu haki-yeşil zemin: yazı beyaz.
      ink: Colors.white,
      muted: Color(0xFFD9DEC9),
      accent: Color(0xFFE9C46A),
      accent2: Color(0xFFBFD1A0),
      mark: Color(0x40E9C46A),
      titleFont: 'Oswald',
      bodyFont: 'Barlow',
      titleWeight: FontWeight.w600,
      titleUpper: true,
      titleSpacing: 1.5,
      highlight: SlideHighlight.color,
      deco: SlideDeco.topbar,
      radius: 6,
      uses: {SlideUse.academy, SlideUse.official},
    ),
  ];
}

/// Şablon seçicide süzgeç.
enum SlideUse {
  lesson,
  school,
  kids,
  university,
  academy,
  official,
  projector;

  String get label => switch (this) {
        SlideUse.lesson => tr('Ders'),
        SlideUse.school => tr('Okul'),
        SlideUse.kids => tr('Çocuklar'),
        SlideUse.university => tr('Üniversite'),
        SlideUse.academy => tr('Akademi ve kurum'),
        SlideUse.official => tr('Resmî'),
        SlideUse.projector => tr('Projeksiyon ve akıllı tahta'),
      };
}

String _nFerah() => tr('Ferah');
String _nGece() => tr('Gece');
String _nKurumsal() => tr('Kurumsal');
String _nAkademik() => tr('Akademik');
String _nTebesir() => tr('Kara tahta');
String _nDefter() => tr('Defter');
String _nPastel() => tr('Pastel');
String _nOkyanus() => tr('Okyanus');
String _nGunbatimi() => tr('Gün batımı');
String _nOrman() => tr('Orman');
String _nSade() => tr('Sade');
String _nBauhaus() => tr('Geometrik');
String _nNeon() => tr('Neon');
String _nRetro() => tr('Retro');
String _nZarif() => tr('Zarif');
String _nTeknoloji() => tr('Teknoloji');
String _nKarsitlik() => tr('Yüksek karşıtlık');
String _nGazete() => tr('Gazete');
String _nEnerji() => tr('Enerji');
String _nAskeri() => tr('Haki');

/// Vurgu rengi seçenekleri (şablonun rengi yerine).
const slideAccents = <int>[
  0xFF059669, 0xFF10B981, 0xFF0EA5E9, 0xFF2563EB, 0xFF1D4ED8, 0xFF4F46E5, 0xFF7C3AED, 0xFFA855F7,
  0xFFDB2777, 0xFFE11D48, 0xFFDC2626, 0xFFEA580C, 0xFFF59E0B, 0xFFCA8A04, 0xFF65A30D, 0xFF0D9488,
  0xFF0891B2, 0xFF64748B, 0xFF8B1E3F, 0xFFB08D3C, 0xFF111111, 0xFFFDE68A, 0xFF67E8F9, 0xFFF0ABFC,
];
