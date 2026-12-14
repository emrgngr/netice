import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'swipe_back.dart';

/// Netice tasarım dili: tek vurgu rengi, anlamlı renkler, sakin yüzeyler.
class NColors {
  static const ink = Color(0xFF0F1B3D); // derin lacivert-mürekkep
  static const emerald = Color(0xFF10B981); // tek vurgu: doğru, onay
  static const ivory = Color(0xFFF6F3EC); // kâğıt beyazı zemin
  static const coral = Color(0xFFE8613C); // yanlış
  static const amber = Color(0xFFF2B33D); // kontrol gerekiyor
  static const gray = Color(0xFF9AA0AE); // boş

  // Gece zemini ve kartı (Zümrüt Saray: yeşil-siyah). Tasarım yönleri kendi
  // gece renklerini NDesign'dan verir; bunlar ortak yedek ve kontrast ölçüsüdür.
  static const darkBg = Color(0xFF07140F);
  static const darkSurface = Color(0xFF10231C);

  /// Altın (Zümrüt Saray): yeşil kahraman panel üstündeki ana düğme ve süsler.
  static const gold = Color(0xFFD4A63C);
  static const goldInk = Color(0xFF2B1F05); // altın zemin üstündeki koyu yazı
  static const goldGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFF6DC8C), Color(0xFFD4A63C)],
  );

  /// Gece modunda dolu düğmelerin zümrüdü: koyu ton, üstünde beyaz yazı.
  static const nightEmerald = Color(0xFF05875F);

  /// Yeşil zeminde yazı ve simge her zaman beyazdır (lacivert kullanılmaz).
  /// Beyaz yazının okunması için dolu düğmelerde biraz koyu zümrüt kullanılır.
  static const onGreen = Colors.white;

  /// Gündüz modunda dolu düğmelerin zümrüdü (üstünde beyaz yazı; kontrast 5.5).
  static const deepEmerald = Color(0xFF047857);

  /// Dolu (zümrüt) düğme zemini ve yazısı: zemin koyu zümrüt, yazı beyaz.
  static Color buttonBg(bool dark) => dark ? nightEmerald : deepEmerald;
  static Color buttonFg(bool dark) => onGreen;

  /// Gece modunda grafiklerde lacivert yerine kullanılan açık lacivert.
  static const nightNavy = Color(0xFF6C7BB5);

  /// Grafik ve çubuklarda "lacivert" veri rengi: gece modunda açık lacivert.
  static Color navy(bool dark) => dark ? nightNavy : ink;

  /// Gece modunda koyu zemin üstündeki yazı için açık "mürekkep".
  static const nightInk = Color(0xFFF1F4FB);

  /// Gece modu kuralı: koyu zemin üstündeki yazı ve simgeler açık renkli olur.
  /// Renk koyu zemine karşı yeterince okunmuyorsa (kontrast < 4.5) tonunu
  /// koruyarak açılır; gündüz modunda renk olduğu gibi kalır.
  static Color readable(Color c, {required bool dark}) {
    if (!dark) return c;
    final opaque = c.withValues(alpha: 1);
    final ground = NDesign.current.surfaceDark;
    if (_contrast(opaque, ground) >= 4.5) return c;
    var out = opaque;
    for (var t = 0.1; t <= 1.0 && _contrast(out, ground) < 4.5; t += 0.1) {
      out = Color.lerp(opaque, nightInk, t)!;
    }
    return out.withValues(alpha: c.a < 0.6 ? 0.85 : c.a);
  }

  /// [readable] için kısa yol: temanın parlaklığına göre.
  static Color on(BuildContext context, Color c) =>
      readable(c, dark: Theme.of(context).brightness == Brightness.dark);

  static double _contrast(Color a, Color b) {
    final la = a.computeLuminance(), lb = b.computeLuminance();
    return (math.max(la, lb) + 0.05) / (math.min(la, lb) + 0.05);
  }
}

/// Rakamlar için eş genişlikli (tabular) yazı.
const tabular = [FontFeature.tabularFigures()];

/// Uygulama simgesindeki derin lacivert gradyan; "kahraman" panellerde kullanılır.
const inkGradient = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [Color(0xFF1E2E60), Color(0xFF0F1B3D), Color(0xFF080F26)],
  stops: [0, 0.55, 1],
);

/// Zümrüt gradyan: üstündeki yazı ve simgeler beyazdır.
const emeraldGradient = LinearGradient(
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
  colors: [Color(0xFF10B981), Color(0xFF047857)],
);

/// Gece modunda grafik çubukları: koyu zeminde seçilebilen açık lacivert.
const nightNavyGradient = LinearGradient(
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
  colors: [Color(0xFF8391CC), Color(0xFF4E5C99)],
);

/// Gece modunda büyük düğmelerin zümrüt gradyanı: üstünde beyaz yazı okunur.
const nightEmeraldGradient = LinearGradient(
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
  colors: [Color(0xFF0E9F6E), Color(0xFF056A4B)],
);

class NTheme {
  /// Seçilen uygulama yazı tipi (Ayarlar > Görünüm > Yazı tipi).
  static String family = 'PlusJakartaSans';
  static String get _font => family;

  static ThemeData light() => _build(
        brightness: Brightness.light,
        bg: NDesign.current.bg,
        surface: NDesign.current.surface,
        onSurface: NColors.ink,
      );

  static ThemeData dark() => _build(
        brightness: Brightness.dark,
        bg: NDesign.current.bgDark,
        surface: NDesign.current.surfaceDark,
        onSurface: NColors.nightInk,
      );

  static ThemeData _build({
    required Brightness brightness,
    required Color bg,
    required Color surface,
    required Color onSurface,
  }) {
    final isDark = brightness == Brightness.dark;
    final scheme = ColorScheme(
      brightness: brightness,
      primary: isDark ? NColors.emerald : NColors.ink,
      onPrimary: Colors.white,
      secondary: NColors.emerald,
      onSecondary: Colors.white,
      tertiary: NColors.amber,
      onTertiary: NColors.ink,
      error: NColors.coral,
      onError: Colors.white,
      surface: surface,
      onSurface: onSurface,
      // İkincil yazılar (açıklamalar) gece modunda da açık gri-mavi.
      onSurfaceVariant: isDark ? NDesign.current.subDark : onSurface,
      surfaceContainerHighest: isDark ? NDesign.current.containerDark : const Color(0xFFEDE9DF),
      outline: isDark ? NDesign.current.outlineStrongDark : const Color(0xFFB9B3A6),
      outlineVariant: isDark ? NDesign.current.outlineDark : NDesign.current.outline,
    );
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: bg,
      fontFamily: _font,
    );
    return base.copyWith(
      appBarTheme: AppBarTheme(
        backgroundColor: bg,
        foregroundColor: onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
            fontFamily: _font, fontSize: 20, fontWeight: FontWeight.w700, color: onSurface),
      ),
      cardTheme: CardThemeData(
        color: surface,
        elevation: isDark || NDesign.current.shadow == 0 ? 0 : 6 * NDesign.current.shadow,
        shadowColor: NDesign.current.shadowTint.withValues(alpha: 0.10),
        surfaceTintColor: Colors.transparent,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(NDesign.current.radius),
          side: BorderSide(color: isDark || NDesign.current.shadow == 0 ? scheme.outlineVariant : Colors.white),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: surface,
        indicatorColor: NColors.buttonBg(isDark),
        iconTheme: WidgetStateProperty.resolveWith(
            (s) => IconThemeData(color: s.contains(WidgetState.selected) ? NColors.onGreen : onSurface)),
        elevation: 8,
        shadowColor: NColors.ink.withValues(alpha: 0.12),
        surfaceTintColor: Colors.transparent,
        labelTextStyle: WidgetStatePropertyAll(
            TextStyle(fontFamily: _font, fontSize: 12, fontWeight: FontWeight.w600, color: onSurface)),
      ),
      tabBarTheme: TabBarThemeData(
        indicatorColor: NColors.emerald,
        labelColor: onSurface,
        unselectedLabelColor: onSurface.withValues(alpha: 0.55),
        labelStyle: TextStyle(fontFamily: _font, fontWeight: FontWeight.w700),
        dividerColor: Colors.transparent,
        indicatorSize: TabBarIndicatorSize.label,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: NColors.buttonBg(isDark),
          foregroundColor: NColors.buttonFg(isDark),
          minimumSize: const Size(0, 52),
          textStyle: TextStyle(fontFamily: _font, fontWeight: FontWeight.w700, fontSize: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(NDesign.current.buttonRadius)),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(0, 48),
          foregroundColor: onSurface,
          side: BorderSide(color: scheme.outlineVariant),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
      // Telefonda (Android ve iPhone) sayfanın her yerinden soldan sağa
      // kaydırınca önceki sayfaya dönülür.
      pageTransitionsTheme: const PageTransitionsTheme(builders: {
        TargetPlatform.android: SwipeBackPageTransitionsBuilder(),
        TargetPlatform.iOS: SwipeBackPageTransitionsBuilder(),
        TargetPlatform.windows: FadeForwardsPageTransitionsBuilder(),
        TargetPlatform.linux: FadeForwardsPageTransitionsBuilder(),
      }),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: isDark ? const Color(0xFFE9ECF5) : NColors.ink,
        contentTextStyle: TextStyle(
            fontFamily: _font, fontWeight: FontWeight.w600, color: isDark ? NColors.ink : Colors.white),
        actionTextColor: NColors.emerald,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        elevation: 6,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        titleTextStyle: TextStyle(fontFamily: _font, fontSize: 20, fontWeight: FontWeight.w800, color: onSurface),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: surface,
        surfaceTintColor: Colors.transparent,
        showDragHandle: true,
        dragHandleColor: scheme.outline,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
      ),
      listTileTheme: ListTileThemeData(
        iconColor: onSurface.withValues(alpha: isDark ? 0.85 : 0.75),
        textColor: onSurface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      dividerTheme: DividerThemeData(color: scheme.outlineVariant, thickness: 1, space: 1),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? Colors.white : null),
        trackColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? NColors.emerald : null),
        trackOutlineColor: WidgetStateProperty.resolveWith(
            (s) => s.contains(WidgetState.selected) ? NColors.emerald : scheme.outline),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? NColors.emerald : null),
        checkColor: const WidgetStatePropertyAll(Colors.white),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.resolveWith(
              (s) => s.contains(WidgetState.selected) ? NColors.buttonBg(isDark) : surface),
          // Yeşil (seçili) zeminde yazı ve simge beyaz.
          foregroundColor: WidgetStateProperty.resolveWith(
              (s) => s.contains(WidgetState.selected) ? NColors.onGreen : onSurface),
          side: WidgetStatePropertyAll(BorderSide(color: scheme.outlineVariant)),
          textStyle: WidgetStatePropertyAll(TextStyle(fontFamily: _font, fontWeight: FontWeight.w600)),
          shape: WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: surface,
        selectedColor: NColors.buttonBg(isDark),
        checkmarkColor: NColors.onGreen,
        side: BorderSide(color: scheme.outlineVariant),
        // Seçili (yeşil) çipte yazı beyaz.
        labelStyle: TextStyle(
            fontFamily: _font,
            fontWeight: FontWeight.w600,
            color: WidgetStateColor.resolveWith((s) => s.contains(WidgetState.selected) ? NColors.onGreen : onSurface)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: NColors.emerald,
        linearTrackColor: scheme.surfaceContainerHighest,
        circularTrackColor: Colors.transparent,
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(color: NColors.ink.withValues(alpha: 0.94), borderRadius: BorderRadius.circular(8)),
        textStyle: TextStyle(fontFamily: _font, color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: isDark ? NColors.emerald : NColors.ink,
          textStyle: TextStyle(fontFamily: _font, fontWeight: FontWeight.w700),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
      textTheme: base.textTheme.apply(bodyColor: onSurface, displayColor: onSurface).copyWith(
        headlineMedium: base.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800, letterSpacing: -0.6),
        titleLarge: base.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700, letterSpacing: -0.3),
      ),
      inputDecorationTheme: InputDecorationTheme(
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: NColors.emerald, width: 1.6),
        ),
        floatingLabelStyle: TextStyle(fontFamily: _font, fontWeight: FontWeight.w600, color: isDark ? NColors.emerald : NColors.ink),
        filled: true,
        fillColor: surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),
      ),
    );
  }
}

/// Tasarım yönü: zemin, kart, köşe, gölge, kahraman panel ve yan menü
/// renkleri tek yerden gelir. Varsayılan "klasik" bugünkü görünümdür.
class NDesign {
  final String name;
  final Color bg, bgDark, surface, surfaceDark;
  final Color outline, outlineDark;
  final double radius; // kart köşesi
  final double shadow; // kart gölgesi (0 = gölgesiz, kenar çizgili)
  final List<Color> hero, heroDark; // kahraman panel gradyanı
  final bool heroDots; // kahraman paneldeki silik daire deseni
  final bool sideLight; // gündüz modunda açık renk yan menü
  final List<Color> side, sideDark; // yan menü gradyanı
  final Color glowA, glowB; // arka plandaki yumuşak ışıma renkleri
  final double glow;
  final double buttonRadius;
  final String lists; // rows: ayrı satır kartları, tiles: kare kart ızgarası, grouped: tek panelde toplu
  final bool tint; // özet kartları kendi renginde hafif boyalı
  final bool floatingSide; // yan menü kenardan ayrık, yuvarlak yüzen panel
  final Color shadowTint; // kart ve panel gölgelerinin rengi
  final Color subDark, containerDark, outlineStrongDark; // gece ikincil yazı, dolgu, belirgin çizgi
  final Color sideText, sideMuted; // koyu yan menüde yazı ve soluk yazı
  /// Kahraman panel yeşil mi: öyleyse panel içindeki ana düğme altın olur
  /// (yeşil zeminde yeşil düğme kaybolmasın; yeşil üstünde yazı yine beyaz).
  final bool heroGreen;

  const NDesign({
    required this.name,
    required this.bg,
    required this.bgDark,
    this.surface = Colors.white,
    required this.surfaceDark,
    required this.outline,
    required this.outlineDark,
    required this.radius,
    required this.shadow,
    required this.hero,
    required this.heroDark,
    this.heroDots = true,
    this.sideLight = false,
    required this.side,
    required this.sideDark,
    this.glowA = NColors.emerald,
    this.glowB = NColors.ink,
    this.glow = 1,
    this.buttonRadius = 14,
    this.lists = 'rows',
    this.tint = false,
    this.floatingSide = false,
    this.shadowTint = NColors.ink,
    this.subDark = const Color(0xFFBCC6E3),
    this.containerDark = const Color(0xFF22315F),
    this.outlineStrongDark = const Color(0xFF6B79A6),
    this.sideText = const Color(0xFFD3DAF0),
    this.sideMuted = const Color(0xFF8C97BD),
    this.heroGreen = false,
  });

  static const klasik = NDesign(
    name: 'klasik',
    bg: NColors.ivory,
    bgDark: Color(0xFF0B1430),
    surfaceDark: Color(0xFF17244D),
    outline: Color(0xFFE2DDD1),
    outlineDark: Color(0xFF2F3F70),
    radius: 20,
    shadow: 1,
    hero: [Color(0xFF1E2E60), Color(0xFF0F1B3D), Color(0xFF080F26)],
    heroDark: [Color(0xFF1E2E60), Color(0xFF0F1B3D), Color(0xFF080F26)],
    side: [Color(0xFF14224A), Color(0xFF0B1430)],
    sideDark: [Color(0xFF0F1A3C), Color(0xFF070D22)],
  );

  /// 1) Ferah: açık, havadar zemin, büyük yuvarlak beyaz kartlar, yumuşak
  /// renkli gölgeler, açık renk yan menü, mor-lacivert kahraman panel.
  static const ferah = NDesign(
    name: 'ferah',
    bg: Color(0xFFF3F5FC),
    bgDark: Color(0xFF0D1226),
    surfaceDark: Color(0xFF181F3D),
    outline: Color(0xFFE6E9F5),
    outlineDark: Color(0xFF283157),
    radius: 28,
    shadow: 1.4,
    hero: [Color(0xFF3B4BC8), Color(0xFF2A2F8F), Color(0xFF1B1D5E)],
    heroDark: [Color(0xFF3341A8), Color(0xFF232878), Color(0xFF15174A)],
    sideLight: true,
    side: [Color(0xFFFFFFFF), Color(0xFFF7F8FE)],
    sideDark: [Color(0xFF141A36), Color(0xFF0B1024)],
    glowA: Color(0xFF8B9CFF),
    glowB: Color(0xFF34D399),
    glow: 2.2,
    buttonRadius: 99,
    lists: 'tiles',
    floatingSide: true,
    shadowTint: Color(0xFF3B4BC8),
  );

  /// Zümrüt Saray (2026-12-14 kullanıcı seçimi): logodaki zümrüt merkezde,
  /// altın ayrıntılar; sıcak fildişi zemin, koyu zümrüt yan menü, gece
  /// yeşil-siyah yüzeyler. Ferah'ın yuvarlak kart dilini korur.
  static const zumrut = NDesign(
    name: 'zumrut',
    bg: Color(0xFFF6F4EE),
    bgDark: Color(0xFF07140F),
    surfaceDark: Color(0xFF10231C),
    outline: Color(0xFFE9E3D4),
    outlineDark: Color(0xFF1E3A30),
    radius: 28,
    shadow: 1.4,
    hero: [Color(0xFF0F6B52), Color(0xFF0A4A39), Color(0xFF062C22)],
    heroDark: [Color(0xFF0E5A45), Color(0xFF093B2E), Color(0xFF04211A)],
    side: [Color(0xFF0B3A2E), Color(0xFF062C22)],
    sideDark: [Color(0xFF0A1F18), Color(0xFF040D0A)],
    glowA: Color(0xFFE9C46A),
    glowB: Color(0xFF34D399),
    glow: 2.2,
    buttonRadius: 99,
    lists: 'tiles',
    floatingSide: true,
    shadowTint: Color(0xFF0A4A39),
    subDark: Color(0xFFB7CABF),
    containerDark: Color(0xFF1A3329),
    outlineStrongDark: Color(0xFF5E7D70),
    sideText: Color(0xFFDCEBE4),
    sideMuted: Color(0xFF9FBFB1),
    heroGreen: true,
  );

  /// 2) Sade kurumsal: soğuk gri zemin, gölgesiz ince çizgili kartlar,
  /// küçük köşeler, düz lacivert panel, beyaz yan menü. Sakin ve derli toplu.
  static const sade = NDesign(
    name: 'sade',
    bg: Color(0xFFF4F6F9),
    bgDark: Color(0xFF0E1422),
    surfaceDark: Color(0xFF172033),
    outline: Color(0xFFE1E6EE),
    outlineDark: Color(0xFF2A3550),
    radius: 14,
    shadow: 0,
    hero: [Color(0xFF13214A), Color(0xFF13214A)],
    heroDark: [Color(0xFF1C2A55), Color(0xFF1C2A55)],
    heroDots: false,
    sideLight: true,
    side: [Color(0xFFFFFFFF), Color(0xFFFFFFFF)],
    sideDark: [Color(0xFF111A2C), Color(0xFF111A2C)],
    glow: 0,
    buttonRadius: 10,
    lists: 'grouped',
  );

  /// 3) Sıcak: krem zemin, çok yuvarlak "balon" kartlar, mürdüm-lacivert
  /// panel ve yan menü. Samimi, öğretmen odası sıcaklığında.
  static const sicak = NDesign(
    name: 'sicak',
    bg: Color(0xFFFBF6EE),
    bgDark: Color(0xFF15101F),
    surfaceDark: Color(0xFF241B33),
    outline: Color(0xFFEFE5D6),
    outlineDark: Color(0xFF3A2E4F),
    radius: 32,
    shadow: 1.1,
    hero: [Color(0xFF4A2E7A), Color(0xFF2E1F5C), Color(0xFF1C1440)],
    heroDark: [Color(0xFF4A2E7A), Color(0xFF2E1F5C), Color(0xFF1C1440)],
    side: [Color(0xFF34225E), Color(0xFF1C1440)],
    sideDark: [Color(0xFF221940), Color(0xFF110C22)],
    glowA: Color(0xFFF59E0B),
    glowB: Color(0xFF8B5CF6),
    glow: 1.6,
    buttonRadius: 99,
    lists: 'tiles',
    tint: true,
  );

  static const all = [klasik, ferah, sade, sicak, zumrut];
  static NDesign current = zumrut;
  static void use(String name) => current = all.firstWhere((d) => d.name == name, orElse: () => klasik);

  static LinearGradient heroGradient(bool dark) {
    final c = dark ? current.heroDark : current.hero;
    return LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: c);
  }

  static LinearGradient heroOf(BuildContext context) => heroGradient(Theme.of(context).brightness == Brightness.dark);

  /// Yan menü bu temada açık renkli mi (yazılar koyu olur).
  static bool sideIsLight(bool dark) => current.sideLight && !dark;
}
