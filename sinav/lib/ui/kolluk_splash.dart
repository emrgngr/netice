import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

import '../core/flavor.dart';
import '../l10n/l10n.dart';
import 'kolluk_logo.dart' show kollukAltin, kollukAltinKoyu;
import 'splash_scene.dart' show SplashBeat;

/// Netice Kolluk açılışı ("Altın mühür"), açılış sesiyle eş zamanlı:
/// 1. Resmî belge gibi ince bir çerçeve kenarlardan çizilir; ortada güvenlik
///    kâğıtlarındaki gibi ince altın gülbezek (guilloche) desen dönerek belirir.
/// 2. Simgenin kare çerçevesi altın kalemle çizilir; üç rütbe şeridi ilk üç
///    notada ince çizgi olarak yazılır.
/// 3. Beşinci notada kare laciverde boyanır, şeritler altın varakla dolar.
/// 4. Güçlü vuruşta simge kabartma gibi parlar: üzerinden ışık geçer, köşesinde
///    yıldız parıltısı; gülbezek bir an aydınlanır.
/// 5. "Netice" alttan, KOLLUK soldan perde açılır gibi belirir; çizgi ve slogan.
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
        final icon = math.min(wide ? 170.0 : 136.0, s.width * .36);
        final cy = s.height * (wide ? .38 : .40);
        final hit = SplashBeat.hit;
        final word = _seg(hit - .01, hit + .10, Curves.easeOutQuart);
        final perde = _seg(hit + .03, hit + .16, Curves.easeInOutCubic);
        final line = _seg(hit + .08, hit + .20);
        final slogan = _seg(hit + .12, hit + .24);
        final ink = night ? Colors.white : const Color(0xFF0F1B3D);
        final gold = night ? kollukAltin : kollukAltinKoyu;
        final textTop = cy + icon / 2 + (wide ? 40 : 32);
        final nSize = wide ? 62.0 : 46.0;
        final kSize = nSize * .44;

        return Stack(children: [
          Positioned.fill(child: CustomPaint(painter: _Sahne(t: t, night: night, merkez: Offset(s.width / 2, cy), ikon: icon))),
          Positioned(
            left: 0,
            right: 0,
            top: textTop,
            child: Column(children: [
              // "Netice" alttan yükselerek, kesik bir pencereden çıkar.
              ClipRect(
                child: Align(
                  heightFactor: 1,
                  child: Transform.translate(
                    offset: Offset(0, nSize * 1.1 * (1 - word)),
                    child: Text('Netice',
                        style: TextStyle(fontFamily: 'PlusJakartaSans', fontSize: nSize, height: 1.05, fontWeight: FontWeight.w800, letterSpacing: -1.2, color: ink)),
                  ),
                ),
              ),
              SizedBox(height: nSize * .12),
              // KOLLUK soldan sağa perde açılır gibi.
              ShaderMask(
                blendMode: BlendMode.dstIn,
                shaderCallback: (r) => LinearGradient(
                  colors: const [Colors.white, Colors.white, Colors.transparent],
                  stops: [0, math.max(0, perde * 1.15 - .15), math.max(.0001, perde * 1.15)],
                ).createShader(r),
                child: Text(AppFlavor.altYazi,
                    style: TextStyle(fontFamily: 'PlusJakartaSans', fontSize: kSize, height: 1, fontWeight: FontWeight.w900, letterSpacing: kSize * .62, color: gold)),
              ),
              SizedBox(height: wide ? 22 : 18),
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                for (final yon in [-1, 1])
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 5),
                    width: (wide ? 70 : 52) * line,
                    height: 1.5,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(colors: yon < 0 ? [gold.withValues(alpha: 0), gold] : [gold, gold.withValues(alpha: 0)]),
                    ),
                  ),
              ]),
              SizedBox(height: wide ? 16 : 12),
              Opacity(
                opacity: slogan,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: Text(tr('Sahada doğru karar, sınavda net başarı.'),
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: wide ? 18 : 14.5, fontWeight: FontWeight.w600, letterSpacing: .3, color: ink.withValues(alpha: .80))),
                ),
              ),
            ]),
          ),
        ]);
      });
}

/// Bütün sahne: zemin, belge çerçevesi, gülbezek, simge (çizim → varak → kabartma).
class _Sahne extends CustomPainter {
  final double t;
  final bool night;
  final Offset merkez;
  final double ikon;
  _Sahne({required this.t, required this.night, required this.merkez, required this.ikon});

  double _seg(double a, double b, [Curve c = Curves.easeOutCubic]) => c.transform(((t - a) / (b - a)).clamp(0.0, 1.0));
  double _n(int i) => SplashBeat.note(i);

  /// Yolun baştan [p] oranı.
  static Path _kes(Path p, double oran) {
    final out = Path();
    if (oran <= 0) return out;
    for (final m in p.computeMetrics()) {
      out.addPath(m.extractPath(0, m.length * oran.clamp(0.0, 1.0)), Offset.zero);
    }
    return out;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final hit = SplashBeat.hit;
    final altinA = night ? const Color(0xFFF8E2A0) : const Color(0xFFD9A93C);
    final altinB = night ? const Color(0xFFC99A34) : const Color(0xFF8A6414);
    final cizgi = night ? kollukAltin : kollukAltinKoyu;

    // 1) Zemin.
    final r = Offset.zero & size;
    canvas.drawRect(
      r,
      Paint()
        ..shader = ui.Gradient.linear(
          r.topCenter,
          r.bottomCenter,
          night ? const [Color(0xFF0C1736), Color(0xFF040817)] : const [Color(0xFFF8F6F0), Color(0xFFEAE4D4)],
        ),
    );
    // Simgenin arkasında yumuşak ışık.
    final isik = .35 + .65 * _seg(_n(3), hit);
    canvas.drawCircle(
      merkez,
      ikon * 2.2,
      Paint()
        ..shader = ui.Gradient.radial(merkez, ikon * 2.2, [
          (night ? const Color(0xFF2A4AA8) : const Color(0xFFFFFFFF)).withValues(alpha: (night ? .30 : .75) * isik),
          (night ? const Color(0xFF2A4AA8) : const Color(0xFFFFFFFF)).withValues(alpha: 0),
        ]),
    );

    // 2) Belge çerçevesi: üst ortadan iki yana çizilir (çift ince çizgi).
    final cer = _seg(0, _n(2), Curves.easeInOutCubic);
    final pay = size.shortestSide * .045;
    for (final (k, a) in [(0.0, .30), (5.0, .16)]) {
      final q = r.deflate(pay + k);
      final rad = 10 - k * .6;
      // Üst ortadan başlayan, saat yönünde kapalı yol.
      final yol = Path()
        ..moveTo(q.center.dx, q.top)
        ..lineTo(q.right - rad, q.top)
        ..arcToPoint(Offset(q.right, q.top + rad), radius: Radius.circular(rad))
        ..lineTo(q.right, q.bottom - rad)
        ..arcToPoint(Offset(q.right - rad, q.bottom), radius: Radius.circular(rad))
        ..lineTo(q.left + rad, q.bottom)
        ..arcToPoint(Offset(q.left, q.bottom - rad), radius: Radius.circular(rad))
        ..lineTo(q.left, q.top + rad)
        ..arcToPoint(Offset(q.left + rad, q.top), radius: Radius.circular(rad))
        ..close();
      final m = yol.computeMetrics().first;
      final yarim = m.length / 2 * cer;
      final pn = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = .9
        ..color = cizgi.withValues(alpha: a);
      if (yarim > 0) {
        canvas.drawPath(m.extractPath(0, yarim), pn);
        canvas.drawPath(m.extractPath(m.length - yarim, m.length), pn);
      }
    }

    // 3) Gülbezek (guilloche): dönerek çizilir, vuruşta aydınlanır.
    final gul = _seg(0.02, _n(3) + .02, Curves.easeInOutSine);
    final parla = t < hit ? 0.0 : (1 - _seg(hit, hit + .22, Curves.easeOut));
    final don = t * .9;
    for (var j = 0; j < 4; j++) {
      final R = ikon * (1.02 + j * .17);
      final k = 18 + j * 6;
      final a = .045 + j * .01;
      final yol = Path();
      const adim = 720;
      for (var i = 0; i <= adim; i++) {
        final th = i / adim * 2 * math.pi;
        final rr = R * (1 + a * math.sin(k * th + don * (j.isEven ? 1 : -1)) + .02 * math.sin(3 * th - don));
        final pt = merkez + Offset(math.cos(th - math.pi / 2), math.sin(th - math.pi / 2)) * rr;
        i == 0 ? yol.moveTo(pt.dx, pt.dy) : yol.lineTo(pt.dx, pt.dy);
      }
      canvas.drawPath(
        _kes(yol, gul),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = .8
          ..color = cizgi.withValues(alpha: ((night ? .26 : .34) - j * .04) * (1 + 1.6 * parla)),
      );
    }

    // 4) Simge.
    final kenar = ikon;
    final kare = RRect.fromRectAndRadius(Rect.fromCenter(center: merkez, width: kenar, height: kenar), Radius.circular(kenar * .23));
    final dolgu = _seg(_n(4) - .01, _n(4) + .07, Curves.easeOutCubic);
    // Kare dolgusu (lacivert) ve gölge.
    if (dolgu > 0) {
      canvas.drawRRect(
        kare.shift(Offset(0, kenar * .05)),
        Paint()
          ..color = Colors.black.withValues(alpha: (night ? .45 : .22) * dolgu)
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, kenar * .08),
      );
      canvas.drawRRect(
        kare,
        Paint()
          ..shader = ui.Gradient.linear(kare.outerRect.topLeft, kare.outerRect.bottomRight, [
            Color.lerp(const Color(0x00213876), const Color(0xFF2A438C), dolgu)!,
            Color.lerp(const Color(0x00081130), const Color(0xFF081130), dolgu)!,
          ]),
      );
    }
    // Kare çerçevesi altın kalemle çizilir.
    final cerceve = _seg(_n(0) - .06, _n(2) + .02, Curves.easeInOutCubic);
    canvas.drawPath(
      _kes(Path()..addRRect(kare), cerceve),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = math.max(1.2, kenar * .012)
        ..color = (dolgu > 0 ? const Color(0xFFE9C46A) : cizgi).withValues(alpha: .9),
    );

    // Şeritler: önce ince çizgi (yazılır), sonra varakla kalınlaşır.
    final birim = kenar / 200;
    final sol = merkez.dx - kenar / 2, ust = merkez.dy - kenar / 2;
    Offset p(double x, double y) => Offset(sol + x * birim, ust + y * birim);
    final kalin = _seg(_n(4), _n(4) + .08, Curves.easeOutBack);
    for (var i = 0; i < 3; i++) {
      final b = [146.0, 116.0, 86.0][i];
      final yol = Path()
        ..moveTo(p(46, b).dx, p(46, b).dy)
        ..lineTo(p(100, b - 34).dx, p(100, b - 34).dy)
        ..lineTo(p(154, b).dx, p(154, b).dy);
      final yaz = _seg(_n(i) - .02, _n(i) + .07, Curves.easeInOutCubic);
      if (yaz <= 0) continue;
      final w = (2.2 + (18 - 2.2) * kalin) * birim;
      final varakA = dolgu > .5 ? const Color(0xFFF8E2A0) : altinA;
      final varakB = dolgu > .5 ? const Color(0xFFC99A34) : altinB;
      canvas.drawPath(
        _kes(yol, yaz),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round
          ..strokeWidth = w
          ..shader = ui.Gradient.linear(p(100, b - 34), p(100, b), [varakA, varakB]),
      );
      // Kalemin ucu: yazarken küçük parlak nokta.
      if (yaz < 1) {
        final m = yol.computeMetrics().fold<double>(0, (a, m) => a + m.length);
        final ucYol = _kes(yol, yaz).computeMetrics().toList();
        if (ucYol.isNotEmpty) {
          final son = ucYol.last;
          final tan = son.getTangentForOffset(son.length);
          if (tan != null && m > 0) {
            canvas.drawCircle(
              tan.position,
              kenar * .035,
              Paint()
                ..shader = ui.Gradient.radial(tan.position, kenar * .035, [Colors.white.withValues(alpha: .95), altinA.withValues(alpha: 0)]),
            );
          }
        }
      }
    }

    // 5) Vuruş: kabartma ışığı kareden geçer, köşede yıldız parıltısı.
    final gecis = _seg(hit - .01, hit + .12, Curves.easeInOutSine);
    if (gecis > 0 && gecis < 1) {
      canvas.save();
      canvas.clipRRect(kare);
      final x = kare.left - kenar * .6 + (kenar * 2.2) * gecis;
      canvas.drawRect(
        kare.outerRect,
        Paint()
          ..blendMode = BlendMode.plus
          ..shader = ui.Gradient.linear(Offset(x - kenar * .25, kare.top), Offset(x + kenar * .25, kare.bottom), [
            Colors.white.withValues(alpha: 0),
            Colors.white.withValues(alpha: .38),
            Colors.white.withValues(alpha: 0),
          ], [0, .5, 1]),
      );
      canvas.restore();
    }
    final yildiz = _seg(hit + .03, hit + .09) * (1 - _seg(hit + .10, hit + .20));
    if (yildiz > 0) {
      final c = Offset(kare.right - kenar * .12, kare.top + kenar * .12);
      final L = kenar * .32 * yildiz;
      final yp = Paint()
        ..shader = ui.Gradient.radial(c, L, [Colors.white, const Color(0x00FFFFFF)])
        ..blendMode = BlendMode.plus;
      canvas.drawPath(
        Path()
          ..moveTo(c.dx, c.dy - L)
          ..quadraticBezierTo(c.dx, c.dy, c.dx + L, c.dy)
          ..quadraticBezierTo(c.dx, c.dy, c.dx, c.dy + L)
          ..quadraticBezierTo(c.dx, c.dy, c.dx - L, c.dy)
          ..quadraticBezierTo(c.dx, c.dy, c.dx, c.dy - L)
          ..close(),
        yp,
      );
    }
  }

  @override
  bool shouldRepaint(_Sahne o) => o.t != t || o.night != night || o.merkez != merkez || o.ikon != ikon;
}
