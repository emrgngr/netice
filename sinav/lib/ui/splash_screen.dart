import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/scheduler.dart';
import 'package:material_ui/material_ui.dart';

import '../core/progress.dart' show splashTuneAsset;
import 'scope.dart';
import 'splash_scene.dart';

/// Netice Sınav açılış animasyonu ve sesi. Sahne Profil › Okuma ve ses'ten
/// seçilir: "SINAV" (varsayılan), "Optik tarama" ya da kapalı.
class SplashScreen extends StatefulWidget {
  /// Uygulama açık kaldıkça bir kez oynar.
  static bool played = false;

  static const styles = ['sinav', 'tarama', 'kapali'];

  /// Açılıştan sonra gösterilen sayfa (uygulamanın ana sayfası). Açılış bu
  /// sayfanın yerinde oynar, bitince yumuşakça ona geçer; böylece ana sayfa
  /// sonradan değişirse (ör. ilk kurulum bitince) yine doğru sayfa görünür.
  /// null ise (önizleme) animasyon bitince geri döner.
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
  bool _done = false;

  @override
  void initState() {
    super.initState();
    if (widget.next != null && widget.freezeAt == null && (SplashScreen.played || ProgressScope.read(context).splashStyle == 'kapali')) {
      _done = true;
      return;
    }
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
    if (p.splashSound) _playSound(p.splashTune);
    _c.forward().whenComplete(() {
      if (!mounted || _c.value < 1) return;
      if (widget.next == null) {
        Navigator.of(context).pop();
        return;
      }
      SplashScreen.played = true;
      setState(() => _done = true);
    });
  }

  /// Açılış sesi; çalınamazsa sessizce geçer.
  Future<void> _playSound(String tune) => playSplashTune(tune);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 600),
      switchInCurve: Curves.easeOutCubic,
      transitionBuilder: (child, a) => FadeTransition(
        opacity: a,
        child: ScaleTransition(scale: Tween(begin: 1.04, end: 1.0).animate(a), child: child),
      ),
      child: _done ? KeyedSubtree(key: const ValueKey('next'), child: widget.next!) : KeyedSubtree(key: const ValueKey('splash'), child: _splash(context)),
    );
  }

  Widget _splash(BuildContext context) {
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

/// Açılış sesini çalar (ayarlarda "Dinle" de bunu kullanır); çalınamazsa sessizce geçer.
Future<void> playSplashTune(String tune) async {
  try {
    final p = AudioPlayer();
    p.onPlayerComplete.first.then((_) => p.dispose()).catchError((_) {});
    await p.setReleaseMode(ReleaseMode.release);
    await p.setVolume(0.9);
    await p.play(AssetSource(splashTuneAsset(tune)));
  } catch (_) {}
}
