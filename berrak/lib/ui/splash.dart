import 'dart:async';
import 'dart:math';
import 'dart:ui' as ui;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../core/app_info.dart';
import 'splash_melody.dart';
import 'theme.dart';

/// Açılış: ekrana dağılmış toz taneleri, geçen ışıkla logodaki yerlerine
/// oturur, pırıltı parlar ve ad belirir. Dokununca ya da tuşa basınca geçilir.
class Splash extends StatefulWidget {
  final Widget child;
  final bool enabled;

  /// Animasyon bitince bir kez çağrılır; ağır açılış işleri buraya konur.
  final VoidCallback? onDone;

  /// Animasyonla birlikte çalan melodi; null ise sessiz.
  final SplashMelody? melody;
  const Splash({super.key, required this.child, this.enabled = true, this.onDone, this.melody});

  /// Melodinin yüklenmesi en çok bu kadar beklenir, sonra sessiz başlanır.
  static const wait = Duration(milliseconds: 900);

  static const length = Duration(milliseconds: 2900);
  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> with TickerProviderStateMixin {
  late final _c = AnimationController(vsync: this, duration: Splash.length);
  late final _out = AnimationController(vsync: this, duration: const Duration(milliseconds: 420));
  Timer? _guard;
  bool _started = false, _home = false, _over = false;

  @override
  void initState() {
    super.initState();
    // Bitiş durum dinleyicisiyle yakalanır; animasyon yarıda kesilse de açılış takılmaz.
    _c.addStatusListener((s) {
      if (s == AnimationStatus.completed) _leave();
    });
    _out.addStatusListener((s) {
      if (s == AnimationStatus.completed && mounted) setState(() => _over = true);
    });
    HardwareKeyboard.instance.addHandler(_key);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (!widget.enabled || MediaQuery.disableAnimationsOf(context)) {
      _home = _over = true;
      WidgetsBinding.instance.addPostFrameCallback((_) => widget.onDone?.call());
      return;
    }
    // İlk kare çizilmeden saat işlemesin.
    WidgetsBinding.instance.addPostFrameCallback((_) => _begin());
    _guard = Timer(const Duration(seconds: 6), _leave);
  }

  /// Melodi hazırsa ikisi birlikte başlar; geç kalırsa animasyon sessiz sürer.
  Future<void> _begin() async {
    final m = widget.melody;
    if (m != null) {
      final ready = await m.prepare().timeout(Splash.wait, onTimeout: () => false);
      if (!mounted || _home) return;
      ready ? unawaited(m.play()) : unawaited(m.fadeOut());
    }
    if (mounted && !_home) _c.forward();
  }

  void _skip() {
    if (_home) return;
    unawaited(widget.melody?.fadeOut());
    _leave();
  }

  bool _key(KeyEvent e) {
    if (!_home && e is KeyDownEvent) _skip();
    return false;
  }

  void _leave() {
    if (_home || !mounted) return;
    _guard?.cancel();
    setState(() => _home = true);
    _out.forward();
    widget.onDone?.call();
  }

  @override
  void dispose() {
    HardwareKeyboard.instance.removeHandler(_key);
    _guard?.cancel();
    _c.dispose();
    _out.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Stack(fit: StackFit.expand, children: [
        if (_home) widget.child,
        if (!_over)
          Semantics(
            label: appName,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque, onTap: _skip,
              child: FadeTransition(
                opacity: ReverseAnimation(CurvedAnimation(parent: _out, curve: Curves.easeOut)),
                child: RepaintBoundary(
                    child: CustomPaint(painter: SplashPainter(_c, C.of(context)), size: Size.infinite)),
              ),
            ),
          ),
      ]);
}

class _Grain {
  /// Ekrana göre başlangıç yeri (0–1), boyu, gecikmesi ve salınımı.
  final double x, y, r, phase, bend;

  /// Logodaki yeri; null ise ışıkla süpürülüp yok olur.
  final Offset? cell;
  const _Grain(this.x, this.y, this.r, this.phase, this.bend, this.cell);
}

class SplashPainter extends CustomPainter {
  final Animation<double> anim;
  final C c;
  SplashPainter(this.anim, this.c) : super(repaint: anim);

  // Logo ölçüleri: 200×200 kare (tool/icon/ciz.js ile aynı).
  static const _grid = ['1002', '1101', '1011', '1001'];
  static Offset _at(int x, int y) => Offset(46.0 + x * 36, 46.0 + y * 36);
  static const _spark = Offset(154, 46);

  static final _grains = () {
    final r = Random(7);
    return [
      for (var y = 0; y < 4; y++)
        for (var x = 0; x < 4; x++)
          if (_grid[y][x] == '1')
            _Grain(r.nextDouble(), r.nextDouble(), 5 + r.nextDouble() * 4, r.nextDouble(), r.nextDouble() * 2 - 1, _at(x, y)),
      for (var i = 0; i < 130; i++)
        _Grain(r.nextDouble(), r.nextDouble(), 1 + pow(r.nextDouble(), 3) * 7, r.nextDouble(), r.nextDouble() * 2 - 1, null),
    ];
  }();

  static double _p(double t, double a, double b, [Curve k = Curves.easeInOutCubic]) =>
      k.transform(((t - a) / (b - a)).clamp(0, 1).toDouble());

  @override
  void paint(Canvas canvas, Size size) {
    final t = anim.value * Splash.length.inMilliseconds / 1000;
    final all = Offset.zero & size;
    final short = size.shortestSide;
    final tile = min(short * .4, 230.0);
    final mid = Offset(size.width / 2, size.height / 2 - tile * .3);
    final k = tile / 200;

    // Zemin: başta puslu, ışık geçtikçe berrak.
    final clear = _p(t, .35, 1.5);
    canvas.drawRect(all, Paint()
      ..shader = ui.Gradient.radial(mid, size.longestSide * .75, c.dark
          ? [Color.lerp(const Color(0xFF16261F), const Color(0xFF0E4636), clear)!, const Color(0xFF07140F)]
          : [Color.lerp(const Color(0xFFDDD8CB), const Color(0xFFFFFFFF), clear)!,
              Color.lerp(const Color(0xFFD2CCBC), const Color(0xFFEFEADC), clear)!]));

    // Çapraz geçen ışık şeridi.
    final sweep = _p(t, .3, 1.35, Curves.easeInOutSine);
    final reach = size.width + size.height;
    final front = -reach * .2 + sweep * reach * 1.4;
    if (sweep > 0 && sweep < 1) {
      final w = max(140.0, short * .34);
      const n = Offset(.7071, .7071);
      final o = n * (front * .7071);
      canvas.drawRect(all, Paint()
        ..shader = ui.Gradient.linear(o - n * w, o + n * (w * .35), [
          const Color(0x005CF5BC), Color(c.dark ? 0x335CF5BC : 0x5566E8BC),
          Color(c.dark ? 0x66FFFFFF : 0xCCFFFFFF), const Color(0x00FFFFFF),
        ], const [0, .55, .8, 1]));
    }

    // Logo karesi.
    final show = _p(t, .45, 1.0, Curves.easeOutCubic);
    final settle = _p(t, .45, 1.15, Curves.easeOutBack);
    final beat = sin(pi * _p(t, 1.55, 1.95, Curves.easeOut)) * .035;
    Offset place(Offset q) => mid + (q - const Offset(100, 100)) * k;
    Offset mark(Offset q) => place(const Offset(100, 100) + (q - const Offset(103, 98)) * .92);

    canvas.save();
    final scale = .72 + .28 * settle + beat;
    canvas.translate(mid.dx, mid.dy);
    canvas.scale(scale);
    canvas.translate(-mid.dx, -mid.dy);
    if (show > 0) {
      final rr = RRect.fromRectAndRadius(Rect.fromCenter(center: mid, width: tile, height: tile), Radius.circular(45 * k));
      canvas.drawRRect(rr.shift(Offset(0, 14 * k)), Paint()
        ..color = Color.fromRGBO(2, 20, 30, .38 * show)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, 18 * k));
      canvas.drawRRect(rr, Paint()
        ..shader = ui.Gradient.linear(rr.outerRect.topLeft, rr.outerRect.bottomRight,
            [const Color(0xFF0A1E5C).withValues(alpha: show), const Color(0xFF020A2E).withValues(alpha: show)]));
      canvas.drawRRect(rr, Paint()
        ..shader = ui.Gradient.radial(place(const Offset(90, 80)), 110 * k,
            [Color.fromRGBO(14, 143, 114, .55 * show), const Color(0x000E8F72)]));
    }

    // Boş halkalar sırayla çizilir.
    for (var y = 0; y < 4; y++) {
      for (var x = 0; x < 4; x++) {
        if (_grid[y][x] != '0') continue;
        final a = _p(t, .95 + (x + y) * .05, 1.35 + (x + y) * .05);
        if (a == 0) continue;
        canvas.drawArc(Rect.fromCircle(center: mark(_at(x, y)), radius: 11.5 * k * .92), -pi / 2, 2 * pi * a, false,
            Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = 2.6 * k * .92
              ..strokeCap = StrokeCap.round
              ..color = const Color(0xFF9DB9E6));
      }
    }
    canvas.restore();

    _dust(canvas, size, t, front, mark, k, scale, mid);

    canvas.save();
    canvas.translate(mid.dx, mid.dy);
    canvas.scale(scale);
    canvas.translate(-mid.dx, -mid.dy);
    _sparkle(canvas, t, mark, k * .92);
    canvas.restore();

    _name(canvas, size, t, mid + Offset(0, tile * .5 + tile * .2), tile);
  }

  void _dust(Canvas canvas, Size size, double t, double front, Offset Function(Offset) mark, double k, double scale,
      Offset mid) {
    final plain = Paint();
    for (final g in _grains) {
      final drift = Offset(sin(t * 1.1 + g.phase * 6) * 7, cos(t * .9 + g.phase * 9) * 6);
      final from = Offset(g.x * size.width, g.y * size.height) + drift;
      // Işık taneye varınca yola çıkar.
      final hit = .3 + 1.05 * ((from.dx + from.dy + (size.width + size.height) * .2) / ((size.width + size.height) * 1.4));
      final to = g.cell == null ? mark(_spark) : mid + (mark(g.cell!) - mid) * scale;
      final start = g.cell == null ? hit : min(hit, .62 + g.phase * .2);
      final go = _p(t, start, start + (g.cell == null ? .5 : .62), Curves.easeInOutCubic);
      if (g.cell == null && go >= 1) continue;
      final way = to - from;
      final side = Offset(-way.dy, way.dx) * (g.bend * .22 * sin(pi * go));
      final p = Offset.lerp(from, to, go)! + side;
      if (g.cell != null) {
        final land = _p(t, start + .5, start + .85, Curves.easeOutBack);
        _pearl(canvas, p, ui.lerpDouble(g.r, 13 * k * .92 * scale, land.clamp(0, 1.1).toDouble())!);
      } else {
        final a = (1 - go) * .85;
        plain.color = (c.dark ? const Color(0xFFCFE3D9) : const Color(0xFF9C9279)).withValues(alpha: a * (.35 + g.phase * .5));
        canvas.drawCircle(p, g.r * (1 - go * .6), plain);
      }
    }
  }

  void _pearl(Canvas canvas, Offset p, double r) {
    canvas.drawCircle(p + Offset(0, r * .28), r * 1.04, Paint()..color = const Color(0x40000824));
    canvas.drawCircle(p, r, Paint()
      ..shader = ui.Gradient.radial(p + Offset(-r * .3, -r * .44), r * 1.7,
          const [Color(0xFFFFFFFF), Color(0xFFEEE9DD), Color(0xFFB9B1A0)], const [0, .55, 1]));
  }

  static Path _star(Offset o, double r, double turn) {
    final p = Path();
    for (var i = 0; i < 4; i++) {
      final a = turn - pi / 2 + i * pi / 2;
      final tip = o + Offset(cos(a), sin(a)) * r, next = o + Offset(cos(a + pi / 2), sin(a + pi / 2)) * r;
      final waist = o + Offset(cos(a + pi / 4), sin(a + pi / 4)) * (r * .184);
      if (i == 0) p.moveTo(tip.dx, tip.dy);
      p.quadraticBezierTo(waist.dx, waist.dy, next.dx, next.dy);
    }
    return p..close();
  }

  void _sparkle(Canvas canvas, double t, Offset Function(Offset) mark, double k) {
    final grow = _p(t, 1.35, 1.85, Curves.elasticOut);
    if (t < 1.35) return;
    final o = mark(_spark);
    final flash = 1 - _p(t, 1.4, 2.0, Curves.easeOut);
    final pulse = .85 + .15 * sin((t - 1.35) * 4);
    final halo = (44 + 90 * flash) * k;
    canvas.drawCircle(o, halo, Paint()
      ..shader = ui.Gradient.radial(o, halo,
          [Color.fromRGBO(59, 240, 174, .75 * pulse * min(1, grow)), const Color(0x0019C58A)]));
    // Dışa açılan ince halka ve altın kıvılcımlar.
    if (flash > 0) {
      final open = 1 - flash;
      canvas.drawCircle(o, (20 + 150 * open) * k, Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3 * k * flash
        ..color = Color.fromRGBO(140, 255, 210, .7 * flash));
      for (var i = 0; i < 10; i++) {
        final a = i * pi / 5 + .3, d = (28 + (i.isEven ? 105 : 72) * open) * k;
        canvas.drawPath(_star(o + Offset(cos(a), sin(a)) * d, (i.isEven ? 9 : 6) * k * flash, a),
            Paint()..color = Color.fromRGBO(233, 196, 106, flash));
      }
    }
    final turn = (1 - _p(t, 1.35, 1.9, Curves.easeOutCubic)) * -pi / 2;
    canvas.drawPath(_star(o, 33 * k * grow, turn), Paint()..color = const Color(0xFF5CF5BC));
    canvas.drawPath(_star(o, 18 * k * grow, turn), Paint()..color = Colors.white);
    final small = _p(t, 1.65, 2.05, Curves.easeOutBack) * (.85 + .15 * sin(t * 7));
    if (small > 0) canvas.drawPath(_star(mark(const Offset(181, 77)), 9 * k * small, 0), Paint()..color = const Color(0xFF5CF5BC));
  }

  void _name(Canvas canvas, Size size, double t, Offset top, double tile) {
    void word(String s, double px, Color color, double space, double a, double dy, {Shader? shine}) {
      if (a <= 0) return;
      final p = TextPainter(
        textDirection: TextDirection.ltr,
        text: TextSpan(
            text: s,
            style: TextStyle(fontFamily: 'PlusJakartaSans', fontWeight: FontWeight.w800, fontSize: px, height: 1.1,
                letterSpacing: space, color: color.withValues(alpha: a.clamp(0, 1).toDouble()))),
      )..layout();
      p.paint(canvas, Offset(top.dx - p.width / 2, top.dy + dy + (1 - a) * tile * .12));
      p.dispose();
    }

    final open = _p(t, 1.7, 2.3, Curves.easeOutCubic);
    word('Netice', tile * .27, c.ink, 0, _p(t, 1.5, 1.95, Curves.easeOutCubic), 0);
    word(appWord, tile * .115, c.em, tile * (.02 + .045 * open), open, tile * .32);
  }

  @override
  bool shouldRepaint(SplashPainter old) => old.c != c;
}
