import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

import '../core/flavor.dart';
import '../l10n/l10n.dart';
import 'kolluk_logo.dart' show kollukAltin, kollukAltinKoyu;
import 'splash_scene.dart' show SplashBeat;
import 'brand_mark.dart';

/// Netice Kolluk açılışı ("Işık"), sinema filmi logosu tarzında, açılış
/// sesiyle eş zamanlı (kullanıcı isteği 2026-12-16 16:48 TSİ):
/// 1. Karanlıkta yatay ince bir ışık çizgisi açılır; arkada yavaş dönen
///    ışık hüzmeleri ve süzülen altın toz.
/// 2. Dokuz inci ekranın dört yanından altın izler bırakarak sarmal çizip
///    N'nin yerlerine konar; her konuşta cam tınısı (ses dosyasında).
/// 3. Vuruştan önce ızgara gerilir (küçülür, hüzmeler parlar); vuruşta
///    öne fırlar: zümrüt onay, şok dalgası, yatay mercek parlaması, cam kare.
/// 4. "Netice" büyükten oturur; altın varaklı KOLLUK geniş aralıktan
///    toplanarak yerine gelir, üzerinden ışık geçer; çizgi ve slogan.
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
        final word = _seg(hit + .01, hit + .12, Curves.easeOutQuart);
        final toplan = _seg(hit + .04, hit + .19, Curves.easeOutCubic);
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
          Positioned.fill(child: CustomPaint(painter: _Sinema(t: t, night: night, merkez: Offset(s.width / 2, cy), ikon: icon))),
          Positioned(
            left: 0,
            right: 0,
            top: textTop,
            child: Column(children: [
              // "Netice" büyükten küçülerek oturur.
              Opacity(
                opacity: word,
                child: Transform.scale(scale: 1 + .35 * (1 - word), child: BrandText('Netice', style: nStyle)),
              ),
              SizedBox(height: nSize * .12),
              // KOLLUK: N'nin altından başlar, "Netice" genişliğine oturur;
              // altın varak, üzerinden ışık geçer.
              // KOLLUK geniş harf aralığından toplanarak "Netice" genişliğine oturur.
              Opacity(
                opacity: toplan,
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
                      width: nWidth * (1 + 1.3 * (1 - toplan)),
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


/// Sinema sahnesi: zemin, ışık hüzmeleri, uçan inciler, vuruş.
class _Sinema extends CustomPainter {
  final double t;
  final bool night;
  final Offset merkez;
  final double ikon;
  _Sinema({required this.t, required this.night, required this.merkez, required this.ikon});

  double _seg(double a, double b, [Curve c = Curves.easeOutCubic]) => c.transform(((t - a) / (b - a)).clamp(0.0, 1.0));

  static const _altin = Color(0xFFF1CF73);
  static const _altinAcik = Color(0xFFFFF6D2);

  /// N'nin dolu hücreleri, kalemin sırasıyla (sol sütun aşağıdan, çapraz, sağ sütun).
  static const _inciler = [(0, 3), (0, 2), (0, 1), (0, 0), (1, 1), (2, 2), (3, 3), (3, 2), (3, 1)];
  static const _bos = [(1, 0), (2, 0), (2, 1), (1, 2), (1, 3), (2, 3)];

  /// [i]. incinin uçuşu: başlangıç ve iniş (0..1 zamanında).
  static double basla(int i) => .10 + .03 * i;
  static const ucus = .30;

  @override
  void paint(Canvas canvas, Size size) {
    final hit = SplashBeat.hit;
    final r = Offset.zero & size;
    final altinCizgi = night ? _altin : const Color(0xFFB98B2E);

    // 1) Zemin: gece derin lacivert, gündüz fildişi; ortada sıcak ışık.
    canvas.drawRect(
      r,
      Paint()
        ..shader = ui.Gradient.radial(merkez, size.longestSide * .8,
            night ? const [Color(0xFF13234F), Color(0xFF060C22), Color(0xFF02040C)] : const [Color(0xFFFFFFFF), Color(0xFFF4F0E6), Color(0xFFE4DCC8)], const [0, .55, 1]),
    );

    final gerilim = _seg(.60, hit, Curves.easeInCubic); // vuruş öncesi
    final parla = t < hit ? 0.0 : 1 - _seg(hit, hit + .25, Curves.easeOut);
    final sonra = _seg(hit, hit + .3);

    // 2) Işık hüzmeleri: merkezden yavaş dönen, vuruşta parlayan.
    final huzme = _seg(.12, .5, Curves.easeInOutSine);
    if (huzme > 0) {
      final don = t * math.pi * .5;
      final R = size.longestSide;
      for (var k = 0; k < 14; k++) {
        final a = don + k * 2 * math.pi / 14;
        final gen = (k.isEven ? .07 : .045);
        final yol = Path()
          ..moveTo(merkez.dx, merkez.dy)
          ..lineTo(merkez.dx + R * math.cos(a - gen), merkez.dy + R * math.sin(a - gen))
          ..lineTo(merkez.dx + R * math.cos(a + gen), merkez.dy + R * math.sin(a + gen))
          ..close();
        final al = (night ? .032 : .045) * huzme * (1 + 1.4 * gerilim + 2.0 * parla) * (1 - .65 * sonra);
        canvas.drawPath(
          yol,
          Paint()
            ..shader = ui.Gradient.radial(merkez, R * .75, [
              (night ? _altin : const Color(0xFFD9A93C)).withValues(alpha: al.clamp(0.0, 1.0)),
              (night ? _altin : const Color(0xFFD9A93C)).withValues(alpha: 0),
            ]),
        );
      }
    }

    // 3) Süzülen altın toz (sabit tohum, yukarı doğru).
    final rnd = math.Random(11);
    for (var k = 0; k < 70; k++) {
      final x0 = rnd.nextDouble() * size.width;
      final y0 = rnd.nextDouble() * size.height;
      final hiz = .1 + rnd.nextDouble() * .25;
      final y = (y0 - t * size.height * hiz) % size.height;
      final x = x0 + math.sin(t * 6 + k) * 6;
      final boy = .6 + rnd.nextDouble() * 1.6;
      final yan = (.25 + .75 * (.5 + .5 * math.sin(t * 9 + k * 1.7))) * _seg(0, .2);
      canvas.drawCircle(Offset(x, y), boy, Paint()..color = altinCizgi.withValues(alpha: (night ? .45 : .5) * yan * (1 + parla)));
    }

    // 4) Açılış çizgisi: karanlıkta yatay ince ışık (anamorfik).
    final cizgi = _seg(0, .14, Curves.easeOutCubic) * (1 - _seg(.30, .55));
    if (cizgi > 0) {
      final w = size.width * .9 * cizgi;
      canvas.drawRect(
        Rect.fromCenter(center: merkez, width: w, height: 1.6),
        Paint()..shader = ui.Gradient.linear(merkez - Offset(w / 2, 0), merkez + Offset(w / 2, 0), [_altin.withValues(alpha: 0), _altinAcik, _altin.withValues(alpha: 0)], [0, .5, 1]),
      );
      canvas.drawCircle(merkez, 22 * cizgi, Paint()..shader = ui.Gradient.radial(merkez, 22 * cizgi, [_altinAcik.withValues(alpha: .8 * cizgi), _altin.withValues(alpha: 0)]));
    }

    // Izgara ölçüsü; vuruş öncesi gerilir, vuruşta öne fırlar.
    final olcek = (1 - .08 * gerilim) * (t < hit ? 1 : 1 + .10 * math.sin(math.pi * _seg(hit, hit + .12)));
    final g = ikon * .64 * olcek;
    final adim = g / 4;
    final rad = adim * .37;
    Offset hc(int x, int y) => Offset(merkez.dx - g / 2 + adim * (x + .5), merkez.dy - g / 2 + adim * (y + .5));

    // 5) Cam kare.
    // Gece cam kare vuruşta belirir; gündüz açık zeminde inciler görünsün
    // diye kare inciler uçarken erkenden koyulaşır.
    final kareAc = night ? _seg(hit - .02, hit + .10, Curves.easeOutBack) : _seg(.08, .32, Curves.easeInOutCubic);
    final kenar = ikon * olcek;
    final kare = RRect.fromRectAndRadius(Rect.fromCenter(center: merkez, width: kenar, height: kenar), Radius.circular(kenar * .23));
    if (kareAc > 0) {
      final k = kare.outerRect;
      final kk = RRect.fromRectAndRadius(Rect.fromCenter(center: merkez, width: k.width * (.85 + .15 * kareAc), height: k.height * (.85 + .15 * kareAc)), Radius.circular(kenar * .23));
      canvas.drawRRect(
        kk.shift(Offset(0, kenar * .06)),
        Paint()
          ..color = Colors.black.withValues(alpha: (night ? .5 : .25) * kareAc.clamp(0.0, 1.0))
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, kenar * .1),
      );
      canvas.drawRRect(
        kk,
        Paint()
          ..shader = ui.Gradient.linear(k.topCenter, k.bottomCenter, [
            const Color(0xFF12285A).withValues(alpha: kareAc.clamp(0.0, 1.0)),
            const Color(0xFF040B22).withValues(alpha: kareAc.clamp(0.0, 1.0)),
          ]),
      );
      canvas.save();
      canvas.clipRRect(kk);
      canvas.drawCircle(
        merkez.translate(0, -kenar * .1),
        kenar * .7,
        Paint()..shader = ui.Gradient.radial(merkez.translate(0, -kenar * .1), kenar * .7, [const Color(0xFF1E8C7A).withValues(alpha: .4 * kareAc.clamp(0.0, 1.0)), const Color(0x001E8C7A)]),
      );
      canvas.restore();
      canvas.drawRRect(
        kk,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = math.max(1.2, kenar * .012)
          ..shader = ui.Gradient.linear(k.topLeft, k.bottomRight, [_altinAcik.withValues(alpha: .9), const Color(0xFF9A6B17).withValues(alpha: .7)]),
      );
    }

    // 6) Boş halkalar: inciler indikçe belirir.
    final halka = _seg(.40, .62);
    if (halka > 0) {
      for (final (x, y) in _bos) {
        canvas.drawCircle(
          hc(x, y),
          rad * .88,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = math.max(1, rad * .15)
            ..color = (kareAc > .5 || night ? Colors.white.withValues(alpha: .35) : const Color(0xFF0F1B3D).withValues(alpha: .25)).withValues(alpha: .35 * halka),
        );
      }
    }

    // 7) Uçan inciler: sarmal çizerek yerlerine konar, arkalarında altın iz.
    final uzak = size.longestSide * .75;
    for (var i = 0; i < _inciler.length; i++) {
      final (x, y) = _inciler[i];
      final hedef = hc(x, y);
      final aci0 = i * 2.399 + .6;
      final uc = Offset(math.cos(aci0), math.sin(aci0)) * uzak;
      Offset konum(double e) {
        // Kutupsal: yarıçap küçülür, açı dönerek hedefe varır.
        final rel = hedef - merkez;
        final r0 = uc.distance, r1 = rel.distance;
        final a0 = math.atan2(uc.dy, uc.dx), a1 = math.atan2(rel.dy, rel.dx);
        final rr = r0 + (r1 - r0) * e;
        final aa = a1 + (a0 + math.pi * .9 - a1) * (1 - e);
        return merkez + Offset(math.cos(aa), math.sin(aa)) * rr;
      }

      final p = ((t - basla(i)) / ucus).clamp(0.0, 1.0);
      if (p <= 0) continue;
      final e = Curves.easeOutCubic.transform(p);
      if (p < 1) {
        for (var k = 7; k >= 1; k--) {
          final pe = Curves.easeOutCubic.transform((p - k * .035).clamp(0.0, 1.0));
          if (pe <= 0) continue;
          canvas.drawCircle(konum(pe), rad * (1 - k * .09), Paint()..color = _altin.withValues(alpha: .22 * (1 - k / 8)));
        }
      }
      final o = konum(e);
      // Konuşta küçük altın halka dalgası.
      final kon = ((t - basla(i) - ucus) / .06).clamp(0.0, 1.0);
      if (kon > 0 && kon < 1) {
        canvas.drawCircle(
          o,
          rad * (1 + 1.5 * kon),
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = math.max(.8, rad * .1)
            ..color = _altinAcik.withValues(alpha: .8 * (1 - kon)),
        );
      }
      canvas.drawCircle(o.translate(0, rad * .12), rad, Paint()..color = Colors.black.withValues(alpha: night ? .35 : .18));
      canvas.drawCircle(
        o,
        rad,
        Paint()..shader = ui.Gradient.radial(o.translate(-rad * .35, -rad * .4), rad * 1.3, const [Colors.white, Color(0xFFF4F0E6), Color(0xFFCFC6B0)], const [0, .5, 1]),
      );
    }

    // 8) Vuruş: zümrüt onay, şok dalgası, yatay mercek parlaması.
    final cOnay = hc(3, 0);
    final on = _seg(hit - .005, hit + .06, Curves.easeOutBack);
    if (on > 0) {
      final rr = rad * 1.05 * on;
      canvas.drawCircle(cOnay, rr * 2.6, Paint()..shader = ui.Gradient.radial(cOnay, rr * 2.6, [const Color(0xFF34D399).withValues(alpha: .55 * parla), const Color(0x0034D399)]));
      canvas.drawCircle(cOnay, rr, Paint()..shader = ui.Gradient.linear(cOnay.translate(0, -rr), cOnay.translate(0, rr), const [Color(0xFF34D399), Color(0xFF059669)]));
      canvas.drawCircle(
        cOnay,
        rr,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = rr * .12
          ..color = Colors.white.withValues(alpha: .9),
      );
      final ck = _seg(hit + .01, hit + .07, Curves.easeOutCubic);
      final tik = Path()
        ..moveTo(cOnay.dx - rr * .45, cOnay.dy + rr * .02)
        ..lineTo(cOnay.dx - rr * .1, cOnay.dy + rr * .38)
        ..lineTo(cOnay.dx + rr * .5, cOnay.dy - rr * .35);
      final m = tik.computeMetrics().toList();
      final cizTik = Path();
      var kalan = m.fold<double>(0, (a, b) => a + b.length) * ck;
      for (final mm in m) {
        final l = math.min(kalan, mm.length);
        if (l > 0) cizTik.addPath(mm.extractPath(0, l), Offset.zero);
        kalan -= l;
      }
      canvas.drawPath(
        cizTik,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = rr * .26
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round
          ..color = Colors.white,
      );
    }
    final sok = _seg(hit, hit + .22, Curves.easeOutCubic);
    if (sok > 0 && sok < 1) {
      for (final (gec, kal) in [(0.0, 3.0), (.25, 1.6)]) {
        final s2 = ((sok - gec) / (1 - gec)).clamp(0.0, 1.0);
        if (s2 <= 0) continue;
        canvas.drawCircle(
          merkez,
          ikon * (.6 + 2.2 * s2),
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = kal * (1 - s2) + .5
            ..color = altinCizgi.withValues(alpha: .7 * (1 - s2)),
        );
      }
    }
    final flare = _seg(hit, hit + .04) * (1 - _seg(hit + .06, hit + .26));
    if (flare > 0) {
      final w = size.width * 1.1;
      final fp = Paint()
        ..blendMode = night ? BlendMode.plus : BlendMode.srcOver
        ..shader = ui.Gradient.linear(cOnay - Offset(w / 2, 0), cOnay + Offset(w / 2, 0), [
          const Color(0x0080C8FF),
          (night ? const Color(0xFFBFE6FF) : const Color(0xFFD9A93C)).withValues(alpha: .85 * flare),
          const Color(0x0080C8FF),
        ], [0, .5, 1]);
      canvas.drawRect(Rect.fromCenter(center: cOnay, width: w, height: 2.4), fp);
      canvas.drawCircle(cOnay, rad * 3 * flare, Paint()
        ..blendMode = night ? BlendMode.plus : BlendMode.srcOver
        ..shader = ui.Gradient.radial(cOnay, rad * 3, [Colors.white.withValues(alpha: .9 * flare), const Color(0x00FFFFFF)]));
    }

    // 9) Kabartma ışığı kareden geçer.
    final gecis = _seg(hit + .06, hit + .20, Curves.easeInOutSine);
    if (gecis > 0 && gecis < 1 && kareAc > 0) {
      canvas.save();
      canvas.clipRRect(kare);
      final x = kare.left - kenar * .6 + (kenar * 2.2) * gecis;
      canvas.drawRect(
        kare.outerRect,
        Paint()
          ..blendMode = BlendMode.plus
          ..shader = ui.Gradient.linear(Offset(x - kenar * .25, kare.top), Offset(x + kenar * .25, kare.bottom), [
            Colors.white.withValues(alpha: 0),
            Colors.white.withValues(alpha: .28),
            Colors.white.withValues(alpha: 0),
          ], [0, .5, 1]),
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_Sinema o) => o.t != t || o.night != night || o.merkez != merkez || o.ikon != ikon;
}
