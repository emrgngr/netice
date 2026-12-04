import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/scheduler.dart';
import 'package:material_ui/material_ui.dart';

import 'scope.dart';
import 'splash_scene.dart';

/// Netice Sınav açılış animasyonu ve sesi. Sahne Profil › Okuma ve ses'ten
/// seçilir: "SINAV" (varsayılan), "Optik tarama" ya da kapalı.
class SplashScreen extends StatefulWidget {
  /// Uygulama açık kaldıkça bir kez oynar.
  static bool played = false;

  static const styles = ['sinav', 'tarama', 'kapali'];

  /// Sonraki sayfa; null ise (önizleme) animasyon bitince geri döner.
  final Widget? next;

  /// null: saate göre (19:00–07:00 gece); önizlemede zorla gece/gündüz.
  final bool? night;

  /// Önizleme için animasyonu belirli bir anda dondurur (0..1).
  final double? freezeAt;

  /// null ise kullanıcının seçimi.
  final String? style;

  const SplashScreen({super.key, this.next, this.night, this.freezeAt, this.style});

  static bool isNightNow([DateTime? now]) {
    final h = (now ?? DateTime.now()).hour;
    return h < 7 || h >= 19;
  }

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 3200));
  late final bool _night = widget.night ?? SplashScreen.isNightNow();

  @override
  void initState() {
    super.initState();
    if (widget.freezeAt != null) {
      _c.value = widget.freezeAt!;
      return;
    }
    _start();
  }

  Future<void> _start() async {
    await SchedulerBinding.instance.endOfFrame;
    if (!mounted) return;
    final p = ProgressScope.read(context);
    if (p.splashSound) _playSound();
    _c.forward().whenComplete(() {
      if (!mounted || _c.value < 1) return;
      if (widget.next == null) {
        Navigator.of(context).pop();
        return;
      }
      SplashScreen.played = true;
      Navigator.of(context).pushReplacement(PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 600),
        pageBuilder: (_, _, _) => widget.next!,
        transitionsBuilder: (_, a, _, child) => FadeTransition(
          opacity: CurvedAnimation(parent: a, curve: Curves.easeOut),
          child: ScaleTransition(scale: Tween(begin: 1.04, end: 1.0).animate(CurvedAnimation(parent: a, curve: Curves.easeOutCubic)), child: child),
        ),
      ));
    });
  }

  /// Açılış sesi; çalınamazsa sessizce geçer.
  Future<void> _playSound() async {
    try {
      final p = AudioPlayer();
      p.onPlayerComplete.first.then((_) => p.dispose()).catchError((_) {});
      await p.setReleaseMode(ReleaseMode.release);
      await p.setVolume(0.8);
      await p.play(AssetSource('sounds/acilis_sinav.mp3'), mode: PlayerMode.lowLatency);
    } catch (_) {}
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final style = widget.style ?? ProgressScope.of(context).splashStyle;
    return Scaffold(
      backgroundColor: _night ? const Color(0xFF0B1026) : const Color(0xFFF4F6FB),
      body: AnimatedBuilder(
        animation: _c,
        builder: (context, _) => style == 'tarama' ? SinavSplashScene(t: _c.value, night: _night) : SinavHeroScene(t: _c.value, night: _night),
      ),
    );
  }
}
