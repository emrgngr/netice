import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart' show KeyDownEvent;
import 'package:material_ui/material_ui.dart';

import '../core/progress.dart' show splashTuneAsset;
import 'scope.dart';
import 'splash_scene.dart';
import 'kolluk_splash.dart';
import '../core/flavor.dart';

/// Netice Sınav açılış animasyonu ve sesi. Sahne Profil › Okuma ve ses'ten
/// seçilir: "SINAV" (varsayılan), "Optik tarama" ya da kapalı.
///
/// Ses açıksa animasyon müziğin saatine bağlıdır: ses dosyası önceden
/// yüklenir, animasyon ses gerçekten çalmaya başladığı anda başlar ve çalma
/// konumu geldikçe kayma düzeltilir. Böylece dolan daireler notalara, harflerin
/// oturduğu an güçlü vuruşa denk gelir (bkz. [SplashBeat]).
class SplashScreen extends StatefulWidget {
  /// Uygulama açık kaldıkça bir kez oynar.
  static bool played = false;

  static final Completer<void> _finished = Completer<void>();

  /// Açılış bitince (ya da hiç oynamayınca) tamamlanır. İnternetten gelen
  /// güncellemeler (takvim, mevzuat, reklam, yeni sürüm) bunu bekler; böylece
  /// açılış sırasında ana sayfa yeniden kurulmaz, animasyon takılmaz.
  static Future<void> get finished => _finished.future;

  static void _markFinished() {
    if (!_finished.isCompleted) _finished.complete();
  }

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

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  /// [SplashBeat.seconds] ile aynı (3,2 sn).
  static const _total = Duration(milliseconds: 3200);
  late final AnimationController _c = AnimationController(vsync: this, duration: _total);

  /// Sesin başlamasını en çok bu kadar bekler; bekleme de kare ürettiği için
  /// ekran donmuş görünmez, ses gelmezse animasyon kendiliğinden başlar.
  late final AnimationController _wait = AnimationController(vsync: this, duration: const Duration(milliseconds: 800));
  late final bool _night = widget.night ?? SplashScreen.isNightNow();
  bool _done = false;
  bool _running = false;
  StreamSubscription<Duration>? _posSub;
  StreamSubscription<PlayerState>? _stateSub;

  @override
  void initState() {
    super.initState();
    if (widget.next != null && widget.freezeAt == null && (SplashScreen.played || ProgressScope.read(context).splashStyle == 'kapali')) {
      _done = true;
      SplashScreen._markFinished();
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
    _c.addStatusListener((s) {
      if (s != AnimationStatus.completed || !mounted) return;
      _detach();
      if (widget.next == null) {
        Navigator.of(context).pop();
        return;
      }
      SplashScreen.played = true;
      SplashScreen._markFinished();
      setState(() => _done = true);
    });
    // Netice Kolluk açılışında tek ses: orkestral vuruş (kullanıcı kararı
    // 2026-12-16); vuruş logonun belirdiği ana denk gelir.
    if (!p.splashSound) {
      _run(0);
      return;
    }
    _wait.forward().whenComplete(() {
      if (mounted && !_running) _run(0);
    });
    final player = await _prepare(AppFlavor.kolluk ? 'kolluk' : p.splashTune);
    if (!mounted) {
      player?.dispose();
      return;
    }
    if (player == null) {
      _run(0);
      return;
    }
    _syncTo(player);
  }

  /// Animasyonu [from] konumundan (0..1) sona doğru oynatır.
  void _run(double from) {
    if (!mounted || _c.isCompleted) return;
    _running = true;
    _wait.stop();
    _c.forward(from: from.clamp(0.0, 1.0));
  }

  /// Ses dosyasını çalmadan önce yükler (ilk çalmadaki gecikme animasyonu
  /// sesin önüne geçirmesin). Yüklenemezse ya da çok uzun sürerse null.
  static Future<AudioPlayer?> _prepare(String tune) async {
    final player = AudioPlayer();
    final load = () async {
      await player.setReleaseMode(ReleaseMode.release);
      await player.setVolume(0.9);
      await player.setSource(AssetSource(splashTuneAsset(tune)));
    }();
    try {
      await load.timeout(const Duration(milliseconds: 900));
      return player;
    } catch (_) {
      // Yükleme sürerken oynatıcı bırakılmaz: iPhone/iPad'de yarım kalan
      // yüklemeyi bırakmak yerel oynatıcıda çökmeye yol açabiliyor. Yükleme
      // bitince (ya da hata verince) oynatıcı sessizce bırakılır.
      load.then((_) => player.dispose(), onError: (_) => player.dispose());
      return null;
    }
  }

  /// Sesi başlatır ve animasyonu sesin çalma konumuna bağlar.
  void _syncTo(AudioPlayer player) {
    // Müzik ana sayfaya geçince de sonuna kadar çalar; bitince oynatıcı bırakılır.
    player.onPlayerComplete.first.then((_) => player.dispose()).catchError((_) {});
    _stateSub = player.onPlayerStateChanged.listen((st) async {
      if (st != PlayerState.playing || _running) return;
      // Ses başladı: animasyon sesin o anki konumundan başlar.
      final pos = await player.getCurrentPosition().catchError((_) => null);
      if (!_running) _run((pos?.inMicroseconds ?? 0) / _total.inMicroseconds);
    }, onError: (_) {});
    _posSub = player.onPositionChanged.listen((pos) {
      final v = pos.inMicroseconds / _total.inMicroseconds;
      if (!_running) {
        if (pos > Duration.zero) _run(v);
        return;
      }
      // Kayma 70 ms'yi geçerse animasyon sesin konumuna çekilir.
      if (v < 1 && _c.isAnimating && (v - _c.value).abs() * _total.inMilliseconds > 70) _c.forward(from: v);
    }, onError: (_) {});
    if (_running) {
      // Ses geç hazırlandı, animasyon sessiz başlamıştı: ses animasyonun o
      // anki yerinden çalar (animasyon geri sıçramaz, notalar yine oturur).
      final at = Duration(microseconds: (_c.value * _total.inMicroseconds).round());
      () async {
        try {
          if (at > const Duration(milliseconds: 50)) await player.seek(at);
          await player.resume();
        } catch (_) {}
      }();
      return;
    }
    player.resume().catchError((_) {
      if (!_running) _run(0);
    });
  }

  /// Bilgisayarda tıklayınca ya da bir tuşa basınca açılış geçilir (Netice'deki gibi).
  void _skip() {
    if (widget.freezeAt != null || widget.next == null || !_running || _c.isCompleted) return;
    _c.value = 1;
  }

  void _detach() {
    _posSub?.cancel();
    _stateSub?.cancel();
    _posSub = null;
    _stateSub = null;
  }

  @override
  void dispose() {
    _detach();
    _wait.dispose();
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
    return Focus(
      autofocus: true,
      onKeyEvent: (_, e) {
        if (e is! KeyDownEvent) return KeyEventResult.ignored;
        _skip();
        return KeyEventResult.handled;
      },
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _skip,
        child: Scaffold(
      backgroundColor: _night ? const Color(0xFF0B1026) : const Color(0xFFF4F6FB),
      body: AnimatedBuilder(
        animation: _c,
        builder: (context, _) => AppFlavor.kolluk
            ? KollukSplashScene(t: _c.value, night: _night)
            : style == 'tarama' ? SinavSplashScene(t: _c.value, night: _night) : SinavHeroScene(t: _c.value, night: _night),
      ),
    ),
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
