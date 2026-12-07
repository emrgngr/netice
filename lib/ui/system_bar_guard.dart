import 'dart:math' as math;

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

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final bottom = mq.viewPadding.bottom;
    if (bottom <= 0) return child;
    final keyboard = math.max(0.0, mq.viewInsets.bottom - bottom);
    return ColoredBox(
      color: Theme.of(context).scaffoldBackgroundColor,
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
