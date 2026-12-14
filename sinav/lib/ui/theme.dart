import 'package:material_ui/material_ui.dart';

import 'swipe_back.dart';

/// Netice Sınav renkleri: "Zümrüt Gece" ailesi (Netice ile aynı aile).
/// Gündüz vurgu pembe, gece vurgu turkuaz. Dolu yeşil düğmelerde yazı her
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

  static const day = SinavColors(
    bg: Color(0xFFF4F6FB),
    bg2: Color(0xFFFFFFFF),
    card: Color(0xFFFFFFFF),
    line: Color(0xFFE6E9F2),
    ink: Color(0xFF0F1B3D),
    sub: Color(0xFF5A6383),
    mute: Color(0xFF8A92AD),
    acc: Color(0xFFE8467C),
    acc2: Color(0xFFF472A0),
    accSoft: Color(0xFFFDE8EF),
    accInk: Color(0xFFC2255C),
    em: Color(0xFF059669),
    btn: Color(0xFF059669),
    emSoft: Color(0xFFE3F8EF),
    hero1: Color(0xFF16255A),
    hero2: Color(0xFF0F1B3D),
    dot: Color(0xFF0F1B3D),
    empty: Color(0xFFC9CCD6),
    good: Color(0xFF059669),
    bad: Color(0xFFDC2626),
    warn: Color(0xFFD97706),
    dark: false,
  );

  static const night = SinavColors(
    bg: Color(0xFF08102A),
    bg2: Color(0xFF0D1838),
    card: Color(0xFF111D42),
    line: Color(0xFF22305C),
    ink: Color(0xFFFFFFFF),
    sub: Color(0xFFB7C0DD),
    mute: Color(0xFF8792B5),
    acc: Color(0xFF2DD4BF),
    acc2: Color(0xFF5EEAD4),
    accSoft: Color(0x242DD4BF),
    accInk: Color(0xFF5EEAD4),
    em: Color(0xFF10B981),
    btn: Color(0xFF05875F),
    emSoft: Color(0x2910B981),
    hero1: Color(0xFF123A55),
    hero2: Color(0xFF0E1F45),
    dot: Color(0xFFF6F3EC),
    empty: Color(0x4DFFFFFF),
    good: Color(0xFF34D399),
    bad: Color(0xFFF87171),
    warn: Color(0xFFFBBF24),
    dark: true,
  );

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
    onSecondary: c.dark ? const Color(0xFF08102A) : Colors.white,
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
