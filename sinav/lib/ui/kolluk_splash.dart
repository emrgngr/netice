import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

import '../core/flavor.dart';
import '../l10n/l10n.dart';
import 'kolluk_logo.dart' show kollukAltin, kollukAltinKoyu;
import 'splash_scene.dart' show SplashBeat;

/// Netice Kolluk açılışı ("Altın kalem"), orkestral açılış sesiyle eş zamanlı:
/// 1. Resmî belge gibi ince bir çerçeve kenarlardan çizilir; Selçuklu yıldız
///    deseni merkezden dalga gibi yayılır, simgenin çevresinde büyük yıldız.
/// 2. Lacivert kare altın kalemle çizilir; boş halkalar belirir.
/// 3. Altın bir kalem Netice'nin N harfini yazar; geçtiği hücrelere inci
///    daireler altın halka dalgasıyla düşer.
/// 4. Vuruşta kalem N'nin ucuna varır: zümrüt onay patlar, altın ışınlar ve
///    varak tozu saçılır, kabartma ışığı kareden geçer.
/// 5. "Netice" alttan yükselir; altın varaklı KOLLUK N'nin altından başlayıp
///    soldan perde gibi açılır, üzerinden ışık geçer; çizgi ve slogan.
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
        final kSize = nSize * .40;
        final nStyle = TextStyle(fontFamily: 'PlusJakartaSans', fontSize: nSize, height: 1.05, fontWeight: FontWeight.w800, letterSpacing: -1.2, color: ink);
        final olc = TextPainter(text: TextSpan(text: 'Netice', style: nStyle), textDirection: TextDirection.ltr, textScaler: MediaQuery.textScalerOf(context))..layout();
        final nWidth = olc.width - 1.2;
        olc.dispose();
        final isilti = -.2 + 1.4 * _seg(hit + .17, hit + .27, Curves.easeInOutSine);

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
                    child: Text('Netice', style: nStyle),
                  ),
                ),
              ),
              SizedBox(height: nSize * .12),
              // KOLLUK: N'nin altından başlar, "Netice" genişliğine oturur;
              // altın varak, soldan perde açılır gibi belirir, üzerinden ışık geçer.
              ShaderMask(
                blendMode: BlendMode.dstIn,
                shaderCallback: (r) => LinearGradient(
                  colors: const [Colors.white, Colors.white, Colors.transparent],
                  stops: [0, math.max(0, perde * 1.15 - .15), math.max(.0001, perde * 1.15)],
                ).createShader(r),
                child: ShaderMask(
                  blendMode: BlendMode.srcATop,
                  shaderCallback: (r) => LinearGradient(
                    colors: [Colors.white.withValues(alpha: 0), Colors.white.withValues(alpha: night ? .85 : .6), Colors.white.withValues(alpha: 0)],
                    stops: [math.max(0, isilti - .12), isilti, math.min(1, isilti + .12)],
                  ).createShader(r),
                  child: ShaderMask(
                    blendMode: BlendMode.srcIn,
                    shaderCallback: (r) => LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: night
                          ? const [Color(0xFFFFF6D2), Color(0xFFF1CF73), Color(0xFFD9A93C), Color(0xFF9A6B17)]
                          : const [Color(0xFFE9C46A), Color(0xFFB98B2E), Color(0xFF8A6414), Color(0xFF6E4E0C)],
                      stops: const [0, .35, .65, 1],
                    ).createShader(r),
                    child: SizedBox(
                      width: nWidth,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          for (final ch in AppFlavor.altYazi.split(''))
                            Text(ch, style: TextStyle(fontFamily: 'PlusJakartaSans', fontSize: kSize, height: 1, fontWeight: FontWeight.w800, color: gold)),
                        ],
                      ),
                    ),
                  ),
                ),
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

    // 4) Simge: Netice logosu. Lacivert kare altın kalemle çizilir, sonra
    // altın bir kalem N harfini yazar; kalem geçtikçe inci daireler düşer,
    // boş halkalar belirir. Kalem N'nin ucuna (sağ üst) vuruşta varır ve
    // zümrüt onay patlar.
    final kenar = ikon;
    final kare = RRect.fromRectAndRadius(Rect.fromCenter(center: merkez, width: kenar, height: kenar), Radius.circular(kenar * .23));
    final dolgu = _seg(_n(0), _n(1) + .04, Curves.easeOutCubic);
    if (dolgu > 0) {
      canvas.drawRRect(
        kare.shift(Offset(0, kenar * .05)),
        Paint()
          ..color = Colors.black.withValues(alpha: (night ? .5 : .25) * dolgu)
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, kenar * .09),
      );
      canvas.drawRRect(
        kare,
        Paint()
          ..shader = ui.Gradient.linear(kare.outerRect.topCenter, kare.outerRect.bottomCenter, [
            const Color(0xFF0E2048).withValues(alpha: dolgu),
            const Color(0xFF040B22).withValues(alpha: dolgu),
          ]),
      );
      // Izgaranın arkasında zümrüt ışık; vuruşta parlar.
      final zIsik = dolgu * (.55 + .45 * _seg(_n(3), hit) + .6 * parla);
      canvas.save();
      canvas.clipRRect(kare);
      canvas.drawCircle(
        merkez,
        kenar * .7,
        Paint()
          ..shader = ui.Gradient.radial(merkez, kenar * .7, [
            const Color(0xFF1E8C7A).withValues(alpha: (.42 * zIsik).clamp(0.0, 1.0)),
            const Color(0xFF1E8C7A).withValues(alpha: 0),
          ]),
      );
      canvas.restore();
    }
    final cerceve = _seg(_n(0) - .08, _n(1) + .02, Curves.easeInOutCubic);
    canvas.drawPath(
      _kes(Path()..addRRect(kare), cerceve),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = math.max(1.2, kenar * .012)
        ..color = const Color(0xFFE9C46A).withValues(alpha: dolgu > 0 ? .55 : .9),
    );

    // Izgara hücreleri.
    final g = kenar * .64;
    final adim = g / 4;
    final rad = adim * .37;
    Offset hc(int x, int y) => Offset(merkez.dx - g / 2 + adim * (x + .5), merkez.dy - g / 2 + adim * (y + .5));
    // Kalemin yolu: sol sütun aşağıdan yukarı, çapraz aşağı, sağ sütun yukarı.
    final nYol = Path()
      ..moveTo(hc(0, 3).dx, hc(0, 3).dy)
      ..lineTo(hc(0, 0).dx, hc(0, 0).dy)
      ..lineTo(hc(3, 3).dx, hc(3, 3).dy)
      ..lineTo(hc(3, 0).dx, hc(3, 0).dy);
    final nOlcu = nYol.computeMetrics().first;
    final kalem = _seg(_n(1) + .02, hit - .015, Curves.easeInOutSine);
    // Her inci, kalem onun merkezine vardığında düşer.
    double varis(Offset o) {
      var en = 0.0, enYakin = double.infinity;
      for (var k = 0.0; k <= 1.0001; k += 1 / 120) {
        final tg = nOlcu.getTangentForOffset(nOlcu.length * k);
        if (tg == null) continue;
        final d = (tg.position - o).distance;
        if (d < enYakin) {
          enYakin = d;
          en = k;
        }
      }
      return en;
    }

    const satirlar = [
      [1, 0, 0, 2],
      [1, 1, 0, 1],
      [1, 0, 1, 1],
      [1, 0, 0, 1],
    ];
    final halka = _seg(_n(1) + .03, _n(3), Curves.easeInOutCubic);
    for (var y = 0; y < 4; y++) {
      for (var x = 0; x < 4; x++) {
        final o = hc(x, y);
        switch (satirlar[y][x]) {
          case 0:
            // Boş halka: altın kalemle çizilip cam halkaya döner.
            if (halka > 0) {
              canvas.drawArc(
                Rect.fromCircle(center: o, radius: rad * .88),
                -math.pi / 2,
                2 * math.pi * halka,
                false,
                Paint()
                  ..style = PaintingStyle.stroke
                  ..strokeWidth = math.max(1, rad * .16)
                  ..color = Color.lerp(const Color(0xFFE9C46A), const Color(0xFF8DB3D6), halka)!.withValues(alpha: .75),
              );
            }
          case 1:
            final v = varis(o);
            final d = kalem <= 0 ? 0.0 : ((kalem - v + .02) / .09).clamp(0.0, 1.0);
            if (d <= 0) continue;
            final olcek = Curves.easeOutBack.transform(d);
            // İnci: üstten ışıklı, alttan gölgeli.
            canvas.drawCircle(o.translate(0, rad * .12), rad * olcek, Paint()..color = Colors.black.withValues(alpha: .35 * d));
            canvas.drawCircle(
              o,
              rad * olcek,
              Paint()
                ..shader = ui.Gradient.radial(o.translate(-rad * .35, -rad * .4), rad * 1.3, const [Colors.white, Color(0xFFF4F0E6), Color(0xFFCFC6B0)], const [0, .5, 1]),
            );
            // Düşüşte açılan altın halka dalgası.
            if (d < 1) {
              canvas.drawCircle(
                o,
                rad * (1 + 1.4 * d),
                Paint()
                  ..style = PaintingStyle.stroke
                  ..strokeWidth = math.max(.8, rad * .1)
                  ..color = const Color(0xFFF1CF73).withValues(alpha: .8 * (1 - d)),
              );
            }
          default:
            // Zümrüt onay: vuruşta patlar.
            final on = _seg(hit - .005, hit + .06, Curves.easeOutBack);
            if (on <= 0) continue;
            final r = rad * 1.05 * on;
            canvas.drawCircle(
              o,
              r * 2.6,
              Paint()..shader = ui.Gradient.radial(o, r * 2.6, [const Color(0xFF34D399).withValues(alpha: .55 * parla.clamp(0.0, 1.0)), const Color(0x0034D399)]),
            );
            canvas.drawCircle(o, r, Paint()..shader = ui.Gradient.linear(o.translate(0, -r), o.translate(0, r), const [Color(0xFF34D399), Color(0xFF059669)]));
            canvas.drawCircle(
              o,
              r,
              Paint()
                ..style = PaintingStyle.stroke
                ..strokeWidth = r * .12
                ..color = Colors.white.withValues(alpha: .9),
            );
            final ck = _seg(hit + .01, hit + .07, Curves.easeOutCubic);
            final tik = Path()
              ..moveTo(o.dx - r * .45, o.dy + r * .02)
              ..lineTo(o.dx - r * .1, o.dy + r * .38)
              ..lineTo(o.dx + r * .5, o.dy - r * .35);
            canvas.drawPath(
              _kes(tik, ck),
              Paint()
                ..style = PaintingStyle.stroke
                ..strokeWidth = r * .26
                ..strokeCap = StrokeCap.round
                ..strokeJoin = StrokeJoin.round
                ..color = Colors.white,
            );
        }
      }
    }

    // Altın kalem izi (N) ve ucu; vuruştan sonra söner.
    final izSon = 1 - _seg(hit, hit + .10);
    if (kalem > 0 && izSon > 0) {
      final iz = _kes(nYol, kalem);
      canvas.drawPath(
        iz,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = rad * .55
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round
          ..color = const Color(0xFFF1CF73).withValues(alpha: .10 * izSon)
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, rad * .35),
      );
      canvas.drawPath(
        iz,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = math.max(1, rad * .09)
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round
          ..color = const Color(0xFFF1CF73).withValues(alpha: .55 * izSon),
      );
      final uc = nOlcu.getTangentForOffset(nOlcu.length * kalem)?.position;
      if (uc != null && kalem < 1) {
        canvas.drawCircle(
          uc,
          rad * .9,
          Paint()
            ..blendMode = BlendMode.plus
            ..shader = ui.Gradient.radial(uc, rad * .9, [Colors.white.withValues(alpha: .95), const Color(0xFFF1CF73).withValues(alpha: .5), const Color(0x00F1CF73)], const [0, .35, 1]),
        );
      }
    }

    // 5) Vuruş: altın ışınlar ve varak tozu onaydan saçılır, kabartma ışığı
    // kareden geçer, köşede yıldız parıltısı.
    final cOnay = hc(3, 0);
    final sac = _seg(hit, hit + .2, Curves.easeOutCubic);
    if (sac > 0 && sac < 1) {
      final isin = Paint()..blendMode = BlendMode.plus;
      for (var k = 0; k < 12; k++) {
        final a = k * math.pi / 6 + math.pi / 12;
        final u = Offset(math.cos(a), math.sin(a));
        final b0 = cOnay + u * (rad * 1.3 + kenar * .25 * sac);
        final b1 = cOnay + u * (rad * 1.3 + kenar * (.25 + (k.isEven ? .55 : .35)) * sac);
        isin.shader = ui.Gradient.linear(b0, b1, [const Color(0xFFF1CF73).withValues(alpha: .7 * (1 - sac)), const Color(0x00F1CF73)]);
        isin.strokeWidth = math.max(1, rad * .14);
        canvas.drawLine(b0, b1, isin);
      }
      final rnd = math.Random(7);
      for (var k = 0; k < 46; k++) {
        final a = rnd.nextDouble() * 2 * math.pi;
        final hiz = .35 + rnd.nextDouble() * .9;
        final pos = cOnay + Offset(math.cos(a), math.sin(a)) * kenar * hiz * sac + Offset(0, kenar * .35 * sac * sac);
        canvas.drawCircle(
          pos,
          math.max(.7, rad * (.08 + rnd.nextDouble() * .12)) * (1 - sac * .5),
          Paint()..color = Color.lerp(const Color(0xFFFFF6D2), const Color(0xFFD9A93C), rnd.nextDouble())!.withValues(alpha: (1 - sac) * .95),
        );
      }
    }
    final gecis = _seg(hit + .02, hit + .16, Curves.easeInOutSine);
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
            Colors.white.withValues(alpha: .30),
            Colors.white.withValues(alpha: 0),
          ], [0, .5, 1]),
      );
      canvas.restore();
    }
    final yildiz = _seg(hit + .04, hit + .10) * (1 - _seg(hit + .11, hit + .22));
    if (yildiz > 0) {
      final c = Offset(kare.left + kenar * .1, kare.bottom - kenar * .1);
      final L = kenar * .3 * yildiz;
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
