import 'package:material_ui/material_ui.dart';

import '../core/flavor.dart';
import 'swipe_back.dart';

/// Netice Sınav renkleri: "Zümrüt Saray" ailesi (Netice ile aynı aile).
/// Gündüz vurgu koyu altın, gece vurgu açık altın. Dolu yeşil düğmelerde yazı her
/// zaman beyazdır (Netice kuralı: yeşil zemin üzerinde lacivert yazı yok).
@immutable
class SinavColors extends ThemeExtension<SinavColors> {
  final Color bg, bg2, card, line, ink, sub, mute;
  final Color acc, acc2, accSoft, accInk;
  final Color em, btn, emSoft;
  final Color hero1, hero2;
  final Color dot, empty;
  final Color good, bad, warn;
  final bool dark;

  const SinavColors({
    required this.bg,
    required this.bg2,
    required this.card,
    required this.line,
    required this.ink,
    required this.sub,
    required this.mute,
    required this.acc,
    required this.acc2,
    required this.accSoft,
    required this.accInk,
    required this.em,
    required this.btn,
    required this.emSoft,
    required this.hero1,
    required this.hero2,
    required this.dot,
    required this.empty,
    required this.good,
    required this.bad,
    required this.warn,
    required this.dark,
  });

  // Zümrüt Saray (2026-12-14 kullanıcı seçimi): zümrüt kahraman, altın vurgu,
  // sıcak fildişi zemin. Dolu yeşil düğmede yazı beyaz; yeşil kahraman panelde
  // ana düğme altındır (SCard gradyanlı kartlarda otomatik).
  /// Gündüz renkleri: Netice Kolluk derlemesinde lacivert-altın "Rütbe" ailesi.
  static const day = AppFlavor.kolluk ? kollukDay : sinavDay;

  /// Gece renkleri: Netice Kolluk derlemesinde lacivert-altın "Rütbe" ailesi.
  static const night = AppFlavor.kolluk ? kollukNight : sinavNight;

  static const sinavDay = SinavColors(
    bg: Color(0xFFF6F4EE),
    bg2: Color(0xFFFFFFFF),
    card: Color(0xFFFFFFFF),
    line: Color(0xFFE9E3D4),
    ink: Color(0xFF0F1B3D),
    sub: Color(0xFF55606F),
    mute: Color(0xFF8A9290),
    acc: Color(0xFF9A6B17),
    acc2: Color(0xFFE9C46A),
    accSoft: Color(0xFFF7EED8),
    accInk: Color(0xFF8A6414),
    em: Color(0xFF047857),
    btn: Color(0xFF047857),
    emSoft: Color(0xFFE3F3EC),
    hero1: Color(0xFF0F6B52),
    hero2: Color(0xFF062C22),
    dot: Color(0xFF0F1B3D),
    empty: Color(0xFFCFCBC0),
    good: Color(0xFF047857),
    bad: Color(0xFFDC2626),
    warn: Color(0xFFD97706),
    dark: false,
  );

  static const sinavNight = SinavColors(
    bg: Color(0xFF07140F),
    bg2: Color(0xFF0A1B15),
    card: Color(0xFF10231C),
    line: Color(0xFF1E3A30),
    ink: Color(0xFFFFFFFF),
    sub: Color(0xFFB7CABF),
    mute: Color(0xFF7F978A),
    acc: Color(0xFFE9C46A),
    acc2: Color(0xFFF1D58C),
    accSoft: Color(0x26E9C46A),
    accInk: Color(0xFFF1D58C),
    em: Color(0xFF10B981),
    btn: Color(0xFF05875F),
    emSoft: Color(0x2910B981),
    hero1: Color(0xFF0E5A45),
    hero2: Color(0xFF04211A),
    dot: Color(0xFFF6F3EC),
    empty: Color(0x4DFFFFFF),
    good: Color(0xFF34D399),
    bad: Color(0xFFF87171),
    warn: Color(0xFFFBBF24),
    dark: true,
  );

  // Netice Kolluk "Rütbe" (2026-12-16): logodaki lacivert kare ve altın şeritlerle
  // aynı aile. Kahraman paneller gece mavisi, vurgu altın; dolu düğme lacivert,
  // yazısı beyaz. Doğru/yanlış renkleri (yeşil/kırmızı) anlamları için korunur.
  static const kollukDay = SinavColors(
    bg: Color(0xFFF4F3EF),
    bg2: Color(0xFFFFFFFF),
    card: Color(0xFFFFFFFF),
    line: Color(0xFFE3E1DA),
    ink: Color(0xFF0F1B3D),
    sub: Color(0xFF515B70),
    mute: Color(0xFF878D9A),
    acc: Color(0xFF9A6B17),
    acc2: Color(0xFFE2B857),
    accSoft: Color(0xFFF6EEDA),
    accInk: Color(0xFF8A6414),
    em: Color(0xFF1D3A8A),
    btn: Color(0xFF1B2F6E),
    emSoft: Color(0xFFE6EAF4),
    hero1: Color(0xFF213876),
    hero2: Color(0xFF0A1330),
    dot: Color(0xFF0F1B3D),
    empty: Color(0xFFCFCDC6),
    good: Color(0xFF047857),
    bad: Color(0xFFDC2626),
    warn: Color(0xFFD97706),
    dark: false,
  );

  static const kollukNight = SinavColors(
    bg: Color(0xFF060A17),
    bg2: Color(0xFF09102A),
    card: Color(0xFF0F1833),
    line: Color(0xFF1F2B4F),
    ink: Color(0xFFFFFFFF),
    sub: Color(0xFFB9C1D8),
    mute: Color(0xFF7F8AA8),
    acc: Color(0xFFE9C46A),
    acc2: Color(0xFFF1D58C),
    accSoft: Color(0x26E9C46A),
    accInk: Color(0xFFF1D58C),
    em: Color(0xFF8EA6F2),
    btn: Color(0xFF2C4AA6),
    emSoft: Color(0x298EA6F2),
    hero1: Color(0xFF1B2D66),
    hero2: Color(0xFF050A1E),
    dot: Color(0xFFF6F3EC),
    empty: Color(0x4DFFFFFF),
    good: Color(0xFF34D399),
    bad: Color(0xFFF87171),
    warn: Color(0xFFFBBF24),
    dark: true,
  );

  /// Yeşil kahraman paneldeki ana düğmenin altını ve üstündeki koyu yazı.
  static const gold = Color(0xFFD4A63C);
  static const goldInk = Color(0xFF2B1F05);

  @override
  SinavColors copyWith() => this;

  @override
  SinavColors lerp(ThemeExtension<SinavColors>? other, double t) =>
      (other is SinavColors && t >= .5) ? other : this;
}

extension SinavThemeX on BuildContext {
  SinavColors get c => Theme.of(this).extension<SinavColors>() ?? SinavColors.day;
}

/// [font]: arayüz yazı tipi (Profil › Okuma ve ses; okuma kolaylığı için Atkinson, Lexend, Andika).
ThemeData buildTheme(SinavColors c, {String font = 'PlusJakartaSans'}) {
  final scheme = ColorScheme(
    brightness: c.dark ? Brightness.dark : Brightness.light,
    primary: c.btn,
    onPrimary: Colors.white,
    secondary: c.acc,
    onSecondary: c.dark ? c.bg : Colors.white,
    error: c.bad,
    onError: Colors.white,
    surface: c.card,
    onSurface: c.ink,
  );
  final base = ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    fontFamily: font,
    // Rozet ve seri simgeleri (emoji) her platformda renkli görünsün.
    // NotoDil: yalnız ekran görüntüsü testlerinde yüklenir (Latin dışı diller); cihazda sistem yazı tipi kullanılır.
    fontFamilyFallback: _fallback,
    scaffoldBackgroundColor: c.bg,
    extensions: [c],
  );
  return base.copyWith(
    textTheme: base.textTheme.apply(bodyColor: c.ink, displayColor: c.ink),
    appBarTheme: AppBarTheme(
      backgroundColor: c.bg,
      foregroundColor: c.ink,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(fontFamily: font, fontFamilyFallback: _fallback, fontSize: 19, fontWeight: FontWeight.w800, color: c.ink),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: c.btn,
        foregroundColor: Colors.white,
        minimumSize: const Size(48, 50),
        textStyle: TextStyle(fontFamily: font, fontFamilyFallback: _fallback, fontWeight: FontWeight.w700, fontSize: 15),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: c.ink,
        minimumSize: const Size(48, 50),
        side: BorderSide(color: c.line, width: 1.5),
        textStyle: TextStyle(fontFamily: font, fontFamilyFallback: _fallback, fontWeight: FontWeight.w700, fontSize: 15),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: c.accInk, textStyle: TextStyle(fontFamily: font, fontFamilyFallback: _fallback, fontWeight: FontWeight.w700)),
    ),
    // Seçili parça yeşil zeminde: yazı ve tik daima beyaz (gece de).
    segmentedButtonTheme: SegmentedButtonThemeData(
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? c.btn : Colors.transparent),
        foregroundColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? Colors.white : c.ink),
        iconColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? Colors.white : c.ink),
        side: WidgetStatePropertyAll(BorderSide(color: c.line, width: 1.2)),
      ),
    ),
    dividerTheme: DividerThemeData(color: c.line, space: 1),
    // Telefonda (Android ve iPhone) sayfanın her yerinden soldan sağa
    // kaydırınca önceki sayfaya dönülür (Netice'deki ile aynı).
    pageTransitionsTheme: const PageTransitionsTheme(builders: {
      TargetPlatform.android: SwipeBackPageTransitionsBuilder(),
      TargetPlatform.iOS: SwipeBackPageTransitionsBuilder(),
      TargetPlatform.windows: FadeForwardsPageTransitionsBuilder(),
      TargetPlatform.linux: FadeForwardsPageTransitionsBuilder(),
    }),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: c.dark ? c.card : c.ink,
      contentTextStyle: TextStyle(fontFamily: font, fontFamilyFallback: _fallback, color: Colors.white, fontWeight: FontWeight.w600),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? Colors.white : c.mute),
      trackColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? c.btn : c.line),
    ),
  );
}

/// Yedek yazı tipleri: tema metin stilleri de kullanır (aksi halde düğme/başlıkta Latin dışı harfler kutu çıkabilir).
const _fallback = ['Noto Color Emoji', 'Apple Color Emoji', 'Segoe UI Emoji', 'NotoDil'];
