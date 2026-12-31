import 'package:material_ui/material_ui.dart';

/// Netice ailesinin "Zümrüt Saray" renkleri. Kural: yeşil zeminde yazı beyazdır.
@immutable
class C extends ThemeExtension<C> {
  final Color bg, card, line, ink, sub, em, btn, emSoft, hero1, hero2, gold, goldSoft, goldInk, bad, badSoft;
  final bool dark;
  const C({
    required this.bg, required this.card, required this.line, required this.ink, required this.sub,
    required this.em, required this.btn, required this.emSoft, required this.hero1, required this.hero2,
    required this.gold, required this.goldSoft, required this.goldInk, required this.bad,
    required this.badSoft, required this.dark,
  });

  static const day = C(
    bg: Color(0xFFF6F4EE), card: Color(0xFFFFFFFF), line: Color(0xFFE9E3D4), ink: Color(0xFF0F1B3D),
    sub: Color(0xFF55606F), em: Color(0xFF047857), btn: Color(0xFF047857), emSoft: Color(0xFFE3F3EC),
    hero1: Color(0xFF0F6B52), hero2: Color(0xFF062C22), gold: Color(0xFFE9C46A),
    goldSoft: Color(0xFFF7EED8), goldInk: Color(0xFF805C10), bad: Color(0xFFC62828),
    badSoft: Color(0xFFFBE9E7), dark: false,
  );
  static const night = C(
    bg: Color(0xFF07140F), card: Color(0xFF10231C), line: Color(0xFF1E3A30), ink: Color(0xFFFFFFFF),
    sub: Color(0xFFB7CABF), em: Color(0xFF34D399), btn: Color(0xFF05875F), emSoft: Color(0xFF12362A),
    hero1: Color(0xFF0E5A45), hero2: Color(0xFF04211A), gold: Color(0xFFE9C46A),
    goldSoft: Color(0xFF2E2A17), goldInk: Color(0xFFF1D58C), bad: Color(0xFFF87171),
    badSoft: Color(0xFF35201E), dark: true,
  );

  static C of(BuildContext c) => Theme.of(c).extension<C>()!;

  @override
  C copyWith() => this;
  @override
  C lerp(C? o, double t) => o == null || t < .5 ? this : o;
}

ThemeData theme(C c) {
  final scheme = ColorScheme.fromSeed(
    seedColor: c.btn, brightness: c.dark ? Brightness.dark : Brightness.light,
    primary: c.btn, onPrimary: Colors.white, surface: c.card, onSurface: c.ink, error: c.bad,
  );
  final pill = RoundedRectangleBorder(borderRadius: BorderRadius.circular(30));
  const label = TextStyle(fontFamily: 'PlusJakartaSans', fontWeight: FontWeight.w700, fontSize: 15);
  return ThemeData(
    colorScheme: scheme, scaffoldBackgroundColor: c.bg, fontFamily: 'PlusJakartaSans', extensions: [c],
    dividerColor: c.line,
    filledButtonTheme: FilledButtonThemeData(style: FilledButton.styleFrom(
        shape: pill, padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 17), textStyle: label)),
    outlinedButtonTheme: OutlinedButtonThemeData(style: OutlinedButton.styleFrom(
        shape: pill, padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15), textStyle: label,
        foregroundColor: c.ink, side: BorderSide(color: c.line, width: 1.5))),
    textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: c.em, textStyle: label.copyWith(fontSize: 14))),
    checkboxTheme: CheckboxThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        side: BorderSide(color: c.sub, width: 1.6)),
    dialogTheme: DialogThemeData(
        backgroundColor: c.card, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26))),
    inputDecorationTheme: InputDecorationTheme(
        filled: true, fillColor: c.bg,
        labelStyle: TextStyle(color: c.sub),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: c.line)),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: c.em, width: 2))),
  );
}
