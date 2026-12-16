/// Netice Kolluk logosu: Netice ızgarasını (4×4 daire, zümrüt onay) kolluğun
/// kalkanıyla birleştirir. Resmî bir kurum amblemini (hilal-yıldız, kurum
/// arması) taklit etmez; Netice Sınav resmî bir kurumla bağlantılı değildir.
///
/// Dört tasarım seçeneği vardır ([KollukLogoStil]); uygulamada kullanılan
/// [kollukLogoStil] sabitidir.
library;

import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../core/flavor.dart';
import 'brand_mark.dart';

enum KollukLogoStil {
  /// A: Lacivert kalkan içinde Netice ızgarası, sağ üstte zümrüt onay.
  kalkanIzgara,

  /// B: Altın çizgili sekiz köşeli rozet, ortada ızgara.
  rozet,

  /// C: Kalkan, ortada büyük yıldız ve altında zümrüt onay şeridi.
  kalkanYildiz,

  /// D: Kalkan içinde adalet terazisi (mevzuat) ve onay.
  terazi,

  /// Üçüncü uygulamanın logosu (kullanıcı kararı 2026-12-16): üç altın rütbe
  /// şeridi, onaysız, zeminsiz. Açık zeminde koyu altın.
  rutbe,

  /// Aynı şeritler lacivert yuvarlak köşeli karede (uygulama simgesi gibi).
  rutbeKare,

  /// Netice logosu + N'nin altında altın varaklı KOLLUK (kullanıcı kararı
  /// 2026-12-16 15:53 TSİ): lacivert karede inci ızgara, zümrüt onay,
  /// altında altın KOLLUK. Küçük boyda (<40) yazı çizilmez.
  neticeKare,

  /// Yatay logodaki zeminsiz Netice ızgarası (zemine göre renk).
  neticeIzgara,
}

/// Uygulamada kullanılan logo.
/// Netice Kolluk logosu her yerde Netice ızgarası + altın varaklı KOLLUK
/// (kullanıcı kararı 2026-12-16; önceki rütbe şeridinin yerine). Yatay
/// logoda zeminsiz ızgara, altında "Netice" ve altın KOLLUK.
const kollukLogoStil = KollukLogoStil.neticeKare;

const _lacivert1 = Color(0xFF1B2F6B);
const _lacivert2 = Color(0xFF0B1433);
const _inci = Color(0xFFF4F0E6);
const _halka = Color(0xFF8DB3D6);
const _zumrut = Color(0xFF17B57E);
const _zumrutKoyu = Color(0xFF0C8A5E);
const _altin = Color(0xFFE2B857);

class KollukLogo extends StatelessWidget {
  final double size;
  final KollukLogoStil stil;
  const KollukLogo({super.key, this.size = 40, this.stil = kollukLogoStil});

  @override
  Widget build(BuildContext context) =>
      CustomPaint(size: Size.square(size), painter: _LogoPainter(stil, acik: Theme.of(context).brightness == Brightness.light));
}

/// Yatay logo: işaret + "Netice" + altında altın sarısı "KOLLUK".
/// KOLLUK, N harfinin altından başlar ve "Netice" genişliğine tam oturur
/// (kullanıcı kararı 2026-12-15, seçenek C · Büyük KOLLUK). Renk sitedeki
/// altın sarısı; açık zeminde okunsun diye koyu altın.
class KollukLockup extends StatelessWidget {
  final double height;
  final KollukLogoStil stil;

  /// Koyu zeminde yazılar beyaz.
  final bool onDark;

  /// Yalnız "Netice / KOLLUK" yazısı (açılışta kalkan ayrıca çizilir).
  final bool sadeceYazi;
  const KollukLockup({super.key, this.height = 40, this.stil = kollukLogoStil, this.onDark = false, this.sadeceYazi = false});

  @override
  Widget build(BuildContext context) {
    final dark = onDark || Theme.of(context).brightness == Brightness.dark;
    final ink = dark ? Colors.white : const Color(0xFF0F1B3D);
    final base = DefaultTextStyle.of(context).style;
    final ust = base.merge(TextStyle(fontSize: height * .5, height: 1, fontWeight: FontWeight.w800, color: ink, letterSpacing: -.5));
    final alt = base.merge(TextStyle(fontSize: height * .31, height: 1, fontWeight: FontWeight.w900, color: dark ? kollukAltin : kollukAltinKoyu));
    final scale = MediaQuery.textScalerOf(context);
    final tp = TextPainter(text: TextSpan(text: 'Netice', style: ust), textDirection: TextDirection.ltr, textScaler: scale)..layout();
    final kp = TextPainter(text: TextSpan(text: _altYazi, style: alt), textDirection: TextDirection.ltr, textScaler: scale)..layout();
    final w = math.max(tp.width, kp.width);
    tp.dispose();
    kp.dispose();
    return Row(mainAxisSize: MainAxisSize.min, children: [
      if (!sadeceYazi) ...[
        Theme(data: Theme.of(context).copyWith(brightness: dark ? Brightness.dark : Brightness.light), child: KollukLogo(size: height, stil: switch (stil) {
          KollukLogoStil.rutbeKare => KollukLogoStil.rutbe,
          KollukLogoStil.neticeKare => KollukLogoStil.neticeIzgara,
          _ => stil,
        })),
        SizedBox(width: height * .26),
      ],
      Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
        BrandText('Netice', style: ust, maxLines: 1, softWrap: false),
        SizedBox(height: height * .08),
        // Altın varak KOLLUK (üstten açık, alttan koyu).
        ShaderMask(
          blendMode: BlendMode.srcIn,
          shaderCallback: (r) => LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: dark
                ? const [Color(0xFFFFF6D2), Color(0xFFF1CF73), Color(0xFFD9A93C), Color(0xFFB4842A)]
                : const [Color(0xFFD9A93C), Color(0xFFB98B2E), Color(0xFF8A6414), Color(0xFF6E4E0C)],
            stops: const [0, .35, .65, 1],
          ).createShader(r),
          child: SizedBox(
            width: w,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [for (final c in _altYazi.split('')) Text(c, style: alt, maxLines: 1, softWrap: false)],
            ),
          ),
        ),
      ]),
    ]);
  }
}

/// Yatay logodaki alt yazı: Netice Sınav'da KOLLUK, ayrı uygulamada uygulamanın adı.
const _altYazi = AppFlavor.kolluk ? AppFlavor.altYazi : 'KOLLUK';

/// Sitedeki altın sarısı (koyu zeminde KOLLUK yazısı).
const kollukAltin = Color(0xFFF3D27A);

/// Açık zeminde okunan koyu altın.
const kollukAltinKoyu = Color(0xFF8A6414);

Path _kalkan(Rect r) {
  final w = r.width, h = r.height, x = r.left, y = r.top;
  return Path()
    ..moveTo(x + w * .5, y)
    ..cubicTo(x + w * .68, y + h * .09, x + w * .84, y + h * .11, x + w, y + h * .11)
    ..lineTo(x + w, y + h * .5)
    ..cubicTo(x + w, y + h * .78, x + w * .74, y + h * .92, x + w * .5, y + h)
    ..cubicTo(x + w * .26, y + h * .92, x, y + h * .78, x, y + h * .5)
    ..lineTo(x, y + h * .11)
    ..cubicTo(x + w * .16, y + h * .11, x + w * .32, y + h * .09, x + w * .5, y)
    ..close();
}

Path _yildiz(Offset o, double r, {int n = 5, double ic = .45, double don = -math.pi / 2}) {
  final p = Path();
  for (var i = 0; i < n * 2; i++) {
    final rr = i.isEven ? r : r * ic;
    final a = don + i * math.pi / n;
    final q = Offset(o.dx + rr * math.cos(a), o.dy + rr * math.sin(a));
    i == 0 ? p.moveTo(q.dx, q.dy) : p.lineTo(q.dx, q.dy);
  }
  return p..close();
}

void _onay(Canvas c, Offset o, double r, {Color zemin = _zumrut}) {
  c.drawCircle(o, r, Paint()..color = zemin);
  c.drawCircle(o, r, Paint()
    ..style = PaintingStyle.stroke
    ..strokeWidth = r * .14
    ..color = Colors.white.withValues(alpha: .9));
  final p = Path()
    ..moveTo(o.dx - r * .45, o.dy + r * .02)
    ..lineTo(o.dx - r * .1, o.dy + r * .38)
    ..lineTo(o.dx + r * .5, o.dy - r * .35);
  c.drawPath(p, Paint()
    ..style = PaintingStyle.stroke
    ..strokeWidth = r * .26
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round
    ..color = Colors.white);
}

/// Netice ızgarası (onay hücresi hariç), verilen kare içinde.
void _izgara(Canvas c, Rect r, {bool onayDahil = false}) {
  const rows = [
    [1, 0, 0, 2],
    [1, 1, 0, 1],
    [1, 0, 1, 1],
    [1, 0, 0, 1],
  ];
  final step = r.width / 4;
  final rad = step * .36;
  for (var y = 0; y < 4; y++) {
    for (var x = 0; x < 4; x++) {
      final o = Offset(r.left + step * (x + .5), r.top + step * (y + .5));
      switch (rows[y][x]) {
        case 1:
          c.drawCircle(o, rad, Paint()
            ..shader = RadialGradient(colors: const [Colors.white, _inci, Color(0xFFD9D2C0)], stops: const [0, .55, 1], center: const Alignment(-.35, -.4))
                .createShader(Rect.fromCircle(center: o, radius: rad)));
        case 0:
          c.drawCircle(o, rad * .88, Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = math.max(1, rad * .2)
            ..color = _halka.withValues(alpha: .75));
        default:
          if (onayDahil) _onay(c, o, rad * 1.05);
      }
    }
  }
}

class _LogoPainter extends CustomPainter {
  final KollukLogoStil stil;

  /// Açık zemin: rütbe şeritleri koyu altın.
  final bool acik;
  _LogoPainter(this.stil, {this.acik = false});

  void _seritler(Canvas c, double w, {required bool koyuAltin, double olcek = 1}) {
    final k = w / 200 * olcek;
    final ox = w / 2 - 100 * k, oy = w / 2 - 100 * k;
    final renk = koyuAltin ? const [Color(0xFFD9A93C), Color(0xFF8A6414)] : const [Color(0xFFF8E2A0), Color(0xFFC99A34)];
    for (var i = 0; i < 3; i++) {
      final b = 146.0 - i * 30;
      final p = Path()
        ..moveTo(ox + 46 * k, oy + b * k)
        ..lineTo(ox + 100 * k, oy + (b - 34) * k)
        ..lineTo(ox + 154 * k, oy + b * k);
      final kutu = Rect.fromLTRB(ox + 37 * k, oy + (b - 43) * k, ox + 163 * k, oy + (b + 9) * k);
      c.drawPath(p, Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 18 * k
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..shader = LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: renk).createShader(kutu));
    }
  }

  /// Altın varak boya (üstten açık, alttan koyu).
  static Paint varak(Rect r, {bool koyu = false}) => Paint()
    ..shader = LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: koyu
          ? const [Color(0xFFE9C46A), Color(0xFFB98B2E), Color(0xFF8A6414)]
          : const [Color(0xFFFFF6D2), Color(0xFFF1CF73), Color(0xFFD9A93C), Color(0xFF9A6B17)],
      stops: koyu ? const [0, .5, 1] : const [0, .35, .65, 1],
    ).createShader(r);

  void _neticeIzgara(Canvas c, Rect r) {
    const rows = [
      [1, 0, 0, 2],
      [1, 1, 0, 1],
      [1, 0, 1, 1],
      [1, 0, 0, 1],
    ];
    final step = r.width / 4, rad = step * .38;
    for (var y = 0; y < 4; y++) {
      for (var x = 0; x < 4; x++) {
        final o = Offset(r.left + step * (x + .5), r.top + step * (y + .5));
        switch (rows[y][x]) {
          case 1:
            c.drawCircle(o, rad, Paint()..color = acik ? const Color(0xFF0F1B3D) : _inci);
          case 0:
            c.drawCircle(o, rad * .9, Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = math.max(1, rad * .14)
              ..color = acik ? const Color(0xFFC9CFDB) : Colors.white.withValues(alpha: .32));
          default:
            _onay(c, o, rad, zemin: const Color(0xFF10B981));
        }
      }
    }
  }

  @override
  void paint(Canvas c, Size s) {
    final w = s.width;
    final full = Offset.zero & s;
    final lac = Paint()
      ..shader = const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [_lacivert1, _lacivert2]).createShader(full);
    switch (stil) {
      case KollukLogoStil.neticeIzgara:
        _neticeIzgara(c, full);
      case KollukLogoStil.neticeKare:
        final kare = RRect.fromRectAndRadius(full, Radius.circular(w * .225));
        c.drawRRect(kare, Paint()
          ..shader = const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF0E2048), Color(0xFF040B22)]).createShader(full));
        // Izgaranın arkasında zümrüt-lacivert ışık.
        c.drawRRect(kare, Paint()
          ..shader = RadialGradient(center: const Alignment(0, -.45), radius: .75, colors: [const Color(0xFF1E8C7A).withValues(alpha: .38), const Color(0xFF1E8C7A).withValues(alpha: 0)])
              .createShader(full));
        final yazi = w >= 40;
        final g = w * (yazi ? .50 : .62);
        _izgara(c, Rect.fromLTWH((w - g) / 2, yazi ? w * .13 : (w - g) / 2, g, g), onayDahil: true);
        if (yazi) {
          final tp = TextPainter(
            text: TextSpan(
              text: 'KOLLUK',
              style: TextStyle(fontFamily: 'PlusJakartaSans', fontSize: w * .105, height: 1, fontWeight: FontWeight.w800, letterSpacing: w * .03, foreground: varak(Rect.fromLTWH(0, w * .69, w, w * .11))),
            ),
            textDirection: TextDirection.ltr,
          )..layout();
          // Harf aralığı sondaki harften sonra da eklenir: ortalarken düş.
          tp.paint(c, Offset((w - tp.width + w * .03) / 2, w * .69));
          tp.dispose();
        }
        c.drawRRect(kare, Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = math.max(.6, w * .008)
          ..color = const Color(0xFFE9C46A).withValues(alpha: .35));
      case KollukLogoStil.rutbe:
        _seritler(c, w, koyuAltin: acik);
      case KollukLogoStil.rutbeKare:
        final kare = RRect.fromRectAndRadius(full, Radius.circular(w * .225));
        c.drawRRect(kare, Paint()
          ..shader = const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF22397F), Color(0xFF0A1230)]).createShader(full));
        c.drawRRect(kare, Paint()
          ..shader = RadialGradient(center: const Alignment(-.4, -.6), radius: .8, colors: [Colors.white.withValues(alpha: .18), Colors.white.withValues(alpha: 0)])
              .createShader(full));
        _seritler(c, w, koyuAltin: false, olcek: .8);
      case KollukLogoStil.kalkanIzgara:
        final r = Rect.fromLTWH(w * .06, w * .02, w * .88, w * .96);
        final k = _kalkan(r);
        c.drawShadow(k, Colors.black, w * .03, false);
        c.drawPath(k, lac);
        c.drawPath(_kalkan(r.deflate(w * .045)), Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = w * .022
          ..color = _zumrut.withValues(alpha: .85));
        _izgara(c, Rect.fromLTWH(w * .25, w * .22, w * .5, w * .5), onayDahil: true);
      case KollukLogoStil.rozet:
        final o = Offset(w / 2, w / 2);
        c.drawPath(_yildiz(o, w * .5, n: 8, ic: .82, don: -math.pi / 2), Paint()..color = _altin);
        c.drawPath(_yildiz(o, w * .44, n: 8, ic: .84, don: -math.pi / 2), Paint()..color = const Color(0xFFB98B2E));
        c.drawCircle(o, w * .36, lac);
        c.drawCircle(o, w * .36, Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = w * .02
          ..color = _altin);
        _izgara(c, Rect.fromCenter(center: o, width: w * .42, height: w * .42), onayDahil: true);
      case KollukLogoStil.kalkanYildiz:
        final r = Rect.fromLTWH(w * .08, w * .02, w * .84, w * .96);
        final k = _kalkan(r);
        c.drawShadow(k, Colors.black, w * .03, false);
        c.drawPath(k, lac);
        // Alt yarı zümrüt şerit.
        c.save();
        c.clipPath(k);
        c.drawRect(Rect.fromLTWH(0, w * .62, w, w), Paint()..color = _zumrutKoyu);
        c.restore();
        c.drawPath(_yildiz(Offset(w / 2, w * .38), w * .2), Paint()..color = _inci);
        final p = Path()
          ..moveTo(w * .36, w * .76)
          ..lineTo(w * .46, w * .85)
          ..lineTo(w * .65, w * .68);
        c.drawPath(p, Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = w * .06
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round
          ..color = Colors.white);
      case KollukLogoStil.terazi:
        final r = Rect.fromLTWH(w * .06, w * .02, w * .88, w * .96);
        final k = _kalkan(r);
        c.drawShadow(k, Colors.black, w * .03, false);
        c.drawPath(k, lac);
        final ip = Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = w * .035
          ..strokeCap = StrokeCap.round
          ..color = _inci;
        // Direk, kol ve kefeler.
        c.drawLine(Offset(w * .5, w * .24), Offset(w * .5, w * .72), ip);
        c.drawLine(Offset(w * .26, w * .34), Offset(w * .74, w * .34), ip);
        c.drawLine(Offset(w * .38, w * .74), Offset(w * .62, w * .74), ip);
        for (final x in [w * .29, w * .71]) {
          final thin = Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = w * .015
            ..color = _halka;
          c.drawLine(Offset(x, w * .35), Offset(x - w * .09, w * .52), thin);
          c.drawLine(Offset(x, w * .35), Offset(x + w * .09, w * .52), thin);
          c.drawArc(Rect.fromCenter(center: Offset(x, w * .52), width: w * .2, height: w * .12), 0, math.pi, true, Paint()..color = _inci);
        }
        c.drawCircle(Offset(w * .5, w * .22), w * .035, Paint()..color = _inci);
        _onay(c, Offset(w * .74, w * .74), w * .11);
    }
  }

  @override
  bool shouldRepaint(_LogoPainter o) => o.stil != stil || o.acik != acik;
}
