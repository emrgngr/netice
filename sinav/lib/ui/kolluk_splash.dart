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

/// Bütün sahne: zemin, belge çerçevesi, Selçuklu yıldız deseni, simge (çizim → varak → kabartma).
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

  /// Sekiz (ya da [uc]) köşeli Selçuklu yıldızı: dış yarıçap [R], iç oran [ic].
  static Path _yildiz(Offset c, double R, double ic, double don, {int uc = 8, bool kare = false}) {
    final p = Path();
    if (kare) {
      for (var i = 0; i < uc; i++) {
        final aci = -math.pi / 2 + don + i * 2 * math.pi / uc;
        final pt = c + Offset(math.cos(aci), math.sin(aci)) * R;
        i == 0 ? p.moveTo(pt.dx, pt.dy) : p.lineTo(pt.dx, pt.dy);
      }
      return p..close();
    }
    for (var i = 0; i < uc * 2; i++) {
      final r = i.isEven ? R : R * ic;
      final aci = -math.pi / 2 + don + i * math.pi / uc;
      final pt = c + Offset(math.cos(aci), math.sin(aci)) * r;
      i == 0 ? p.moveTo(pt.dx, pt.dy) : p.lineTo(pt.dx, pt.dy);
    }
    return p..close();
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

    // 3) Selçuklu motifi (milli tasarım; resmî amblem kullanılmaz).
    // 3a) Zemin deseni: sekiz köşeli Selçuklu yıldızları ve aralarındaki
    // geçmeler, merkezden dışa doğru dalga gibi belirir.
    final yayil = _seg(0.0, _n(3) + .05, Curves.easeOutCubic);
    final parla = t < hit ? 0.0 : (1 - _seg(hit, hit + .22, Curves.easeOut));
    final hucre = size.shortestSide / (size.width > size.height ? 6.5 : 4.2);
    final enUzak = (size.width + size.height) * .62;
    final desen = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = .8;
    final sutun = (size.width / hucre).ceil() + 1, satir = (size.height / hucre).ceil() + 1;
    final ox = merkez.dx - (merkez.dx / hucre).ceil() * hucre, oy = merkez.dy - (merkez.dy / hucre).ceil() * hucre;
    for (var a = 0; a <= sutun; a++) {
      for (var b = 0; b <= satir; b++) {
        final c0 = Offset(ox + a * hucre, oy + b * hucre);
        final d = (c0 - merkez).distance;
        // Dalga: önde parlak bir halka, arkasında kalıcı soluk desen.
        final on = yayil * enUzak;
        final k = ((on - d) / (hucre * 1.4)).clamp(0.0, 1.0);
        if (k <= 0) continue;
        final dalga = math.exp(-math.pow((on - d) / (hucre * .9), 2).toDouble()) * (1 - yayil * .6);
        final al = ((night ? .15 : .17) * k + (night ? .22 : .2) * dalga) * (1 + 1.4 * parla) * (d < ikon * 1.5 ? .3 : 1);
        desen.color = cizgi.withValues(alpha: al.clamp(0.0, 1.0));
        canvas.drawPath(_yildiz(c0, hucre * .34, .62, 0), desen);
        // Geçmeler: yıldız uçlarını komşu yıldızlara bağlar (haç ve çapraz bağ).
        final R = hucre * .34;
        for (final aci in [0.0, math.pi / 2, math.pi / 4, 3 * math.pi / 4]) {
          final dik = aci == 0.0 || aci == math.pi / 2;
          final uzak = dik ? hucre : hucre * math.sqrt2;
          final u = Offset(math.cos(aci), math.sin(aci));
          canvas.drawLine(c0 + u * R, c0 + u * (uzak - R), desen);
        }
      }
    }

    // 3b) Simgenin çevresinde büyük Selçuklu yıldızı: iç içe iki sekiz köşeli
    // yıldız ve on altı köşeli dış yıldız, altın kalemle çizilir.
    final gul = _seg(0.02, _n(3) + .02, Curves.easeInOutSine);
    final don = (1 - _seg(0, hit, Curves.easeOutCubic)) * math.pi / 8;
    final rozet = [
      // İç içe geçmiş iki kare (Selçuklu sekiz köşeli yıldızı) ve çevresi.
      (_yildiz(merkez, ikon * 1.04, 0, don, uc: 4, kare: true), .9),
      (_yildiz(merkez, ikon * 1.04, 0, don + math.pi / 4, uc: 4, kare: true), .9),
      (_yildiz(merkez, ikon * 1.12, .765, don), .45),
      (_yildiz(merkez, ikon * 1.32, .80, -don + math.pi / 8, uc: 16), .55),
      (Path()..addOval(Rect.fromCircle(center: merkez, radius: ikon * 1.38)), .3),
      (Path()..addOval(Rect.fromCircle(center: merkez, radius: ikon * 1.43)), .2),
    ];
    for (final (yol, a) in rozet) {
      canvas.drawPath(
        _kes(yol, gul),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.1
          ..color = cizgi.withValues(alpha: ((night ? .38 : .46) * a * (1 + 1.5 * parla)).clamp(0.0, 1.0)),
      );
    }
    // Köşelerde küçük Selçuklu yıldızları (belge çerçevesiyle birlikte).
    final kose = _seg(_n(1), _n(2) + .05);
    if (kose > 0) {
      final pay = size.shortestSide * .045 + size.shortestSide * .045;
      for (final c0 in [Offset(pay, pay), Offset(size.width - pay, pay), Offset(pay, size.height - pay), Offset(size.width - pay, size.height - pay)]) {
        canvas.drawPath(
          _kes(_yildiz(c0, size.shortestSide * .028, .62, 0), kose),
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1
            ..color = cizgi.withValues(alpha: night ? .55 : .6),
        );
      }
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
