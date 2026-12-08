import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Telefonun alt sistem şeridini (Android 3 tuş / hareket çubuğu, iPhone ana
/// ekran çizgisi) uygulamanın tamamı için ayırır.
///
/// Android 15'ten beri uygulamalar kenardan kenara (edge-to-edge) çizilir:
/// sayfa içeriği alt şeridin altına kadar uzanır. Kendi `padding`'i verilmiş
/// listeler, sabit alt düğmeler, alt sayfalar (bottom sheet) bu boşluğu
/// kendiliğinden bırakmadığı için son satırlar şeridin altında kalıyordu.
/// Bu sarmalayıcı sayfaların hepsini şeridin üstünde bitirir, şeridin arkasını
/// tema zemin rengiyle boyar ve alt ekranlara alt boşluğu sıfır bildirir
/// (iki kez boşluk bırakılmaz). Klavye açıkken klavye yüksekliğinden şerit
/// payı düşülür; tam ekran (immersive) sayfalarda şerit yoksa hiçbir şey yapmaz.
class SystemBarGuard extends StatelessWidget {
  const SystemBarGuard({super.key, required this.child});

  final Widget child;

  /// Alt şeridin rengi ve tuş simgeleri: zemin tema rengi, gece modunda
  /// açık simgeler. Android 3 tuşlu şeritte kendiliğinden yarı saydam açık
  /// gri bir perde koyar (gece modunda koyu sayfanın altında açık gri şerit
  /// görünüyordu); bu perde kapatılır.
  static SystemUiOverlayStyle navStyle(ThemeData t) {
    final bg = t.scaffoldBackgroundColor;
    final dark = t.brightness == Brightness.dark;
    return SystemUiOverlayStyle(
      // Üst çubuk da temaya uyar (üst çubuğu olmayan sayfalarda; AppBar'lı
      // sayfalarda AppBar'ın kendi ayarı geçerlidir).
      statusBarColor: const Color(0x00000000),
      statusBarIconBrightness: dark ? Brightness.light : Brightness.dark,
      statusBarBrightness: dark ? Brightness.dark : Brightness.light,
      systemNavigationBarColor: bg,
      systemNavigationBarDividerColor: bg,
      systemNavigationBarIconBrightness: dark ? Brightness.light : Brightness.dark,
      systemNavigationBarContrastEnforced: false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final theme = Theme.of(context);
    final bottom = mq.viewPadding.bottom;
    final style = navStyle(theme);
    if (bottom <= 0) return AnnotatedRegion<SystemUiOverlayStyle>(value: style, child: child);
    final keyboard = math.max(0.0, mq.viewInsets.bottom - bottom);
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: style,
      child: _guarded(theme, mq, bottom, keyboard),
    );
  }

  Widget _guarded(ThemeData theme, MediaQueryData mq, double bottom, double keyboard) {
    return ColoredBox(
      color: theme.scaffoldBackgroundColor,
      child: Padding(
        padding: EdgeInsets.only(bottom: bottom),
        child: MediaQuery(
          data: mq.copyWith(
            padding: mq.padding.copyWith(bottom: 0),
            viewPadding: mq.viewPadding.copyWith(bottom: 0),
            viewInsets: mq.viewInsets.copyWith(bottom: keyboard),
            systemGestureInsets: mq.systemGestureInsets.copyWith(bottom: math.max(0.0, mq.systemGestureInsets.bottom - bottom)),
          ),
          child: child,
        ),
      ),
    );
  }
}
