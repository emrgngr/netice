import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../core/flavor.dart';
import '../l10n/l10n.dart';
import 'kolluk_logo.dart' show kollukAltin, kollukAltinKoyu;
import 'splash_scene.dart' show SplashBeat;

/// Netice Kolluk açılışı ("Rütbe töreni"), açılış sesinin vuruşlarıyla eş zamanlı:
/// 1. Lacivert (gece) ya da inci (gündüz) sahnede altın tozları süzülür.
/// 2. İlk üç notada üç altın rütbe şeridi aşağıdan yükselip yerine oturur.
/// 3. Dördüncü notada şeritlerin çevresinde altın bir halka açılır, beşincide
///    lacivert simge karesi belirir; şeritlerin üzerinden metalik bir ışık geçer.
/// 4. Güçlü vuruşta simge "mühür" gibi basılır: şok halkası ve altın kıvılcımlar;
///    "Netice" belirir, KOLLUK harfleri geniş aralıktan toplanır.
/// 5. Altın çizgi uzar, slogan gelir.
/// [t] 0..1 = 0..3,2 sn (SplashScreen sürer).
class KollukSplashScene extends StatelessWidget {
  final double t;
  final bool night;
  const KollukSplashScene({super.key, required this.t, required this.night});

  double _seg(double a, double b, [Curve c = Curves.easeOutCubic]) => c.transform(((t - a) / (b - a)).clamp(0.0, 1.0));

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, box) {
        final s = Size(box.maxWidth, box.maxHeight);
        final wide = s.width >= 700;
        final icon = math.min(wide ? 190.0 : 150.0, s.width * .4);
        final cy = s.height * (wide ? .38 : .40);
        final hit = SplashBeat.hit;
        // Vuruşta mühür: 1,10 → 1,00.
        final stamp = t < hit ? 1.0 : 1 + .10 * (1 - _seg(hit, hit + .08, Curves.easeOut));
        final word = _seg(hit - .02, hit + .10);
        final track = _seg(hit - .02, hit + .16, Curves.easeOutQuart);
        final line = _seg(hit + .08, hit + .20);
        final slogan = _seg(hit + .12, hit + .24);
        final ink = night ? Colors.white : const Color(0xFF0F1B3D);
        final gold = night ? kollukAltin : kollukAltinKoyu;
        final textTop = cy + icon / 2 + (wide ? 36 : 28);
        final nSize = wide ? 64.0 : 48.0;
        final kSize = nSize * .44;

        return Stack(children: [
          Positioned.fill(child: CustomPaint(painter: _ArkaPlan(t: t, night: night, merkez: Offset(s.width / 2, cy), ikon: icon))),
          Positioned(
            left: s.width / 2 - icon,
            top: cy - icon,
            width: icon * 2,
            height: icon * 2,
            child: Transform.scale(scale: stamp, child: CustomPaint(painter: _Simge(t: t, night: night))),
          ),
          Positioned(
            left: 0,
            right: 0,
            top: textTop,
            child: Column(children: [
              Opacity(
                opacity: word,
                child: Transform.translate(
                  offset: Offset(0, 16 * (1 - word)),
                  child: Text('Netice',
                      style: TextStyle(fontFamily: 'PlusJakartaSans', fontSize: nSize, height: 1, fontWeight: FontWeight.w800, letterSpacing: -1.2, color: ink)),
                ),
              ),
              SizedBox(height: nSize * .14),
              Opacity(
                opacity: word,
                child: Text(AppFlavor.altYazi,
                    style: TextStyle(
                        fontFamily: 'PlusJakartaSans',
                        fontSize: kSize,
                        height: 1,
                        fontWeight: FontWeight.w900,
                        // Harfler genişten toplanır, "Netice" genişliğine oturur.
                        letterSpacing: kSize * (.62 + 1.6 * (1 - track)),
                        color: gold)),
              ),
              SizedBox(height: wide ? 22 : 18),
              Container(
                width: (wide ? 150 : 110) * line,
                height: 2,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(1),
                  gradient: LinearGradient(colors: [gold.withValues(alpha: 0), gold, gold.withValues(alpha: 0)]),
                ),
              ),
              SizedBox(height: wide ? 18 : 14),
              Opacity(
                opacity: slogan,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: Text(tr('Sahada doğru karar, sınavda net başarı.'),
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: wide ? 18 : 14.5, fontWeight: FontWeight.w600, letterSpacing: .2, color: ink.withValues(alpha: .80))),
                ),
              ),
            ]),
          ),
        ]);
      });
}

/// Arka plan: degrade, ışık hüzmeleri, süzülen altın tozu, vuruşta şok halkası ve kıvılcımlar.
class _ArkaPlan extends CustomPainter {
  final double t;
  final bool night;
  final Offset merkez;
  final double ikon;
  _ArkaPlan({required this.t, required this.night, required this.merkez, required this.ikon});

  static final _toz = () {
    final r = math.Random(7);
    return [for (var i = 0; i < 54; i++) (r.nextDouble(), r.nextDouble(), .6 + r.nextDouble() * 1.8, r.nextDouble() * math.pi * 2, .3 + r.nextDouble() * .7)];
  }();

  static final _kivilcim = () {
    final r = math.Random(11);
    return [for (var i = 0; i < 28; i++) (i / 28 * math.pi * 2 + r.nextDouble() * .2, .7 + r.nextDouble() * .6, 1.2 + r.nextDouble() * 2.2)];
  }();

  @override
  void paint(Canvas c, Size s) {
    final full = Offset.zero & s;
    final ust = night ? const Color(0xFF15265A) : const Color(0xFFFBF8F1);
    final alt = night ? const Color(0xFF050A1C) : const Color(0xFFEDE4D0);
    c.drawRect(
        full,
        Paint()
          ..shader = RadialGradient(center: Alignment((merkez.dx / s.width) * 2 - 1, (merkez.dy / s.height) * 2 - 1), radius: 1.1, colors: [ust, alt])
              .createShader(full));

    final gold = night ? const Color(0xFFF3D27A) : const Color(0xFFC99A34);
    // Işık hüzmeleri: yukarıdan, simgeye doğru, yavaşça açılır.
    final h = ((t - .02) / .5).clamp(0.0, 1.0);
    if (h > 0) {
      for (final (dx, w) in const [(-.22, .10), (0.0, .16), (.24, .09)]) {
        final x = merkez.dx + dx * s.width;
        final p = Path()
          ..moveTo(x - s.width * w * .25, 0)
          ..lineTo(x + s.width * w * .25, 0)
          ..lineTo(merkez.dx + s.width * w, merkez.dy + ikon * .2)
          ..lineTo(merkez.dx - s.width * w, merkez.dy + ikon * .2)
          ..close();
        c.drawPath(
            p,
            Paint()
              ..shader = LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [gold.withValues(alpha: (night ? .10 : .12) * h), gold.withValues(alpha: 0)],
              ).createShader(Rect.fromLTWH(0, 0, s.width, merkez.dy + ikon * .2)));
      }
    }

    // Süzülen altın tozu.
    final toz = ((t - .0) / .2).clamp(0.0, 1.0);
    for (final (x, y, r, faz, hiz) in _toz) {
      final yy = ((y - t * .18 * hiz) % 1.0) * s.height;
      final parla = .35 + .65 * (.5 + .5 * math.sin(faz + t * 14 * hiz));
      c.drawCircle(Offset(x * s.width, yy), r, Paint()..color = gold.withValues(alpha: (night ? .55 : .45) * parla * toz));
    }

    // Altın halka (4. nota) ve vuruşta şok halkası.
    final n3 = SplashBeat.note(3);
    final halka = ((t - n3) / .12).clamp(0.0, 1.0);
    if (halka > 0) {
      final r = ikon * (.62 + .10 * Curves.easeOutCubic.transform(halka));
      c.drawCircle(merkez, r, Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6
        ..color = gold.withValues(alpha: .55 * halka * (t > SplashBeat.hit ? 1 - ((t - SplashBeat.hit) / .1).clamp(0.0, 1.0) : 1)));
    }
    final hit = SplashBeat.hit;
    final sok = ((t - hit) / .16).clamp(0.0, 1.0);
    if (sok > 0 && sok < 1) {
      final e = Curves.easeOutCubic.transform(sok);
      for (final (k, a) in const [(1.0, .7), (1.35, .35)]) {
        c.drawCircle(merkez, ikon * (.55 + 1.3 * e * k), Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3 * (1 - e) + .5
          ..color = gold.withValues(alpha: a * (1 - e)));
      }
      // Kıvılcımlar.
      for (final (aci, uz, r) in _kivilcim) {
        final d = ikon * (.5 + 1.1 * e * uz);
        final o = merkez + Offset(math.cos(aci), math.sin(aci)) * d;
        c.drawCircle(o, r * (1 - e * .6), Paint()..color = (night ? const Color(0xFFFFF1C4) : const Color(0xFFD9A93C)).withValues(alpha: 1 - e));
      }
    }
    // Vuruşta yumuşak parlama.
    final parlama = t < hit ? 0.0 : (1 - ((t - hit) / .12).clamp(0.0, 1.0));
    if (parlama > 0) {
      c.drawCircle(merkez, ikon * 1.4, Paint()
        ..shader = RadialGradient(colors: [gold.withValues(alpha: .35 * parlama), gold.withValues(alpha: 0)]).createShader(Rect.fromCircle(center: merkez, radius: ikon * 1.4)));
    }
  }

  @override
  bool shouldRepaint(_ArkaPlan o) => o.t != t || o.night != night || o.merkez != merkez || o.ikon != ikon;
}

/// Simge: lacivert kare (5. nota) + üç altın rütbe şeridi (ilk üç nota) + metalik ışık.
/// Çizim alanı simgenin iki katı; simge ortadaki yarıda.
class _Simge extends CustomPainter {
  final double t;
  final bool night;
  _Simge({required this.t, required this.night});

  double _seg(double a, double b, [Curve c = Curves.easeOutCubic]) => c.transform(((t - a) / (b - a)).clamp(0.0, 1.0));

  @override
  void paint(Canvas c, Size s) {
    final w = s.width / 2; // simge boyu
    final kare = Rect.fromCenter(center: s.center(Offset.zero), width: w, height: w);

    // Lacivert kare: 5. notada büyüyerek belirir.
    final n4 = SplashBeat.note(4);
    final k = _seg(n4 - .02, n4 + .10, Curves.easeOutBack);
    if (k > 0) {
      final r = Rect.fromCenter(center: kare.center, width: w * (.78 + .22 * k), height: w * (.78 + .22 * k));
      final rr = RRect.fromRectAndRadius(r, Radius.circular(r.width * .225));
      c.drawShadow(Path()..addRRect(rr), Colors.black.withValues(alpha: .6 * k.clamp(0.0, 1.0)), w * .06, false);
      c.drawRRect(rr, Paint()
        ..shader = LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [
          const Color(0xFF22397F).withValues(alpha: k.clamp(0.0, 1.0)),
          const Color(0xFF0A1230).withValues(alpha: k.clamp(0.0, 1.0)),
        ]).createShader(r));
      c.drawRRect(rr, Paint()
        ..shader = RadialGradient(center: const Alignment(-.4, -.6), radius: .8, colors: [Colors.white.withValues(alpha: .18 * k.clamp(0.0, 1.0)), Colors.white.withValues(alpha: 0)])
            .createShader(r));
      // İnce altın kenar.
      c.drawRRect(rr.deflate(w * .012), Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * .012
        ..color = const Color(0xFFE2B857).withValues(alpha: .35 * k.clamp(0.0, 1.0)));
    }

    // Şeritler: kare yokken biraz daha büyük, kare gelince simgedeki boyuta iner.
    final olcek = 1.0 - .2 * k.clamp(0.0, 1.0);
    final kk = w / 200 * olcek;
    final ox = kare.center.dx - 100 * kk, oy = kare.center.dy - 100 * kk;
    final katman = Offset.zero & s;
    c.saveLayer(katman, Paint());
    for (var i = 0; i < 3; i++) {
      final ni = SplashBeat.note(i);
      final g = _seg(ni - .05, ni + .07, Curves.easeOutBack);
      if (g <= 0) continue;
      final b = 146.0 - i * 30;
      final dy = (1 - g) * 60;
      final p = Path()
        ..moveTo(ox + 46 * kk, oy + (b + dy) * kk)
        ..lineTo(ox + 100 * kk, oy + (b - 34 + dy) * kk)
        ..lineTo(ox + 154 * kk, oy + (b + dy) * kk);
      final kutu = Rect.fromLTRB(ox + 37 * kk, oy + (b - 43 + dy) * kk, ox + 163 * kk, oy + (b + 9 + dy) * kk);
      final a = g.clamp(0.0, 1.0);
      // Oturma anında altın parıltı.
      final flas = (1 - ((t - ni) / .08).abs().clamp(0.0, 1.0));
      if (flas > 0) {
        c.drawPath(p, Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 30 * kk
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round
          ..color = const Color(0xFFF8E2A0).withValues(alpha: .45 * flas)
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, 10 * kk));
      }
      // Kare yokken açık zeminde koyu altın, kare gelince parlak altın.
      final koyu = !night && k < .5;
      final renk = koyu ? const [Color(0xFFD9A93C), Color(0xFF8A6414)] : const [Color(0xFFF8E2A0), Color(0xFFC99A34)];
      c.drawPath(p, Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 18 * kk
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..shader = LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [renk[0].withValues(alpha: a), renk[1].withValues(alpha: a)]).createShader(kutu));
    }
    // Metalik ışık: şeritlerin üzerinden çapraz geçer (yalnız şeritlerin üstüne düşer).
    final isik = _seg(SplashBeat.note(4) + .06, SplashBeat.hit - .02, Curves.easeInOut);
    if (isik > 0 && isik < 1) {
      final x = kare.left - w * .4 + (w * 1.8) * isik;
      c.drawRect(
          katman,
          Paint()
            ..blendMode = BlendMode.srcATop
            ..shader = LinearGradient(
              begin: const Alignment(-1, -.4),
              end: const Alignment(1, .4),
              colors: [Colors.white.withValues(alpha: 0), Colors.white.withValues(alpha: .85), Colors.white.withValues(alpha: 0)],
              stops: const [0, .5, 1],
            ).createShader(Rect.fromLTWH(x - w * .18, kare.top, w * .36, w)));
    }
    c.restore();
  }

  @override
  bool shouldRepaint(_Simge o) => o.t != t || o.night != night;
}
