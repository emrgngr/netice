// Netice'deki reklam sisteminin Netice Sınav'da çalışması için gereken küçük
// yardımcılar (Netice'nin tema, dil ve ortak bileşenlerinin karşılıkları).
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'ads.dart';

class NColors {
  static const ink = Color(0xFF0F1B3D); // derin lacivert-mürekkep
  static const emerald = Color(0xFF10B981); // tek vurgu: doğru, onay
  static const ivory = Color(0xFFF6F3EC); // kâğıt beyazı zemin
  static const coral = Color(0xFFE8613C); // yanlış
  static const amber = Color(0xFFF2B33D); // kontrol gerekiyor
  static const gray = Color(0xFF9AA0AE); // boş

  static const darkBg = Color(0xFF0B1430);
  static const darkSurface = Color(0xFF17244D);

  /// Gece modunda dolu düğmelerin zümrüdü: koyu ton, üstünde beyaz yazı.
  static const nightEmerald = Color(0xFF05875F);

  /// Yeşil zeminde yazı ve simge her zaman beyazdır (lacivert kullanılmaz).
  /// Beyaz yazının okunması için dolu düğmelerde biraz koyu zümrüt kullanılır.
  static const onGreen = Colors.white;

  /// Gündüz modunda dolu düğmelerin zümrüdü (üstünde beyaz yazı).
  static const deepEmerald = Color(0xFF059669);

  /// Dolu (zümrüt) düğme zemini ve yazısı: zemin koyu zümrüt, yazı beyaz.
  static Color buttonBg(bool dark) => dark ? nightEmerald : deepEmerald;
  static Color buttonFg(bool dark) => onGreen;

  /// Gece modunda grafiklerde lacivert yerine kullanılan açık lacivert.
  static const nightNavy = Color(0xFF6C7BB5);

  /// Grafik ve çubuklarda "lacivert" veri rengi: gece modunda açık lacivert.
  static Color navy(bool dark) => dark ? nightNavy : ink;

  /// Gece modunda koyu zemin üstündeki yazı için açık "mürekkep".
  static const nightInk = Color(0xFFF1F4FB);

  /// Gece modu kuralı: koyu zemin üstündeki yazı ve simgeler açık renkli olur.
  /// Renk koyu zemine karşı yeterince okunmuyorsa (kontrast < 4.5) tonunu
  /// koruyarak açılır; gündüz modunda renk olduğu gibi kalır.
  static Color readable(Color c, {required bool dark}) {
    if (!dark) return c;
    final opaque = c.withValues(alpha: 1);
    if (_contrast(opaque, darkSurface) >= 4.5) return c;
    var out = opaque;
    for (var t = 0.1; t <= 1.0 && _contrast(out, darkSurface) < 4.5; t += 0.1) {
      out = Color.lerp(opaque, nightInk, t)!;
    }
    return out.withValues(alpha: c.a < 0.6 ? 0.85 : c.a);
  }

  /// [readable] için kısa yol: temanın parlaklığına göre.
  static Color on(BuildContext context, Color c) => readable(c, dark: Theme.of(context).brightness == Brightness.dark);

  static double _contrast(Color a, Color b) {
    final la = a.computeLuminance(), lb = b.computeLuminance();
    return (math.max(la, lb) + 0.05) / (math.min(la, lb) + 0.05);
  }
}

class SocialIcon extends StatelessWidget {
  final SocialNetwork network;
  final double size;
  final bool onDark;
  const SocialIcon(this.network, {super.key, this.size = 40, this.onDark = false});

  @override
  Widget build(BuildContext context) {
    final dark = onDark || Theme.of(context).brightness == Brightness.dark;
    final insta = network == SocialNetwork.instagram;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: insta ? null : Color(network.color),
        gradient: insta
            ? const LinearGradient(
                begin: Alignment.bottomLeft,
                end: Alignment.topRight,
                colors: [Color(0xFFFEDA75), Color(0xFFFA7E1E), Color(0xFFD62976), Color(0xFF962FBF), Color(0xFF4F5BD5)],
              )
            : null,
        // Gece modunda siyah X zemini kaybolmasın.
        border: dark && network == SocialNetwork.x ? Border.all(color: Colors.white38) : null,
      ),
      child: CustomPaint(painter: _GlyphPainter(network)),
    );
  }
}

class _GlyphPainter extends CustomPainter {
  final SocialNetwork n;
  _GlyphPainter(this.n);

  @override
  void paint(Canvas canvas, Size s) {
    final w = s.width;
    final white = Paint()..color = Colors.white;
    final stroke = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * .075
      ..strokeCap = StrokeCap.round;
    final c = Offset(w / 2, w / 2);
    switch (n) {
      case SocialNetwork.instagram:
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(center: c, width: w * .52, height: w * .52),
            Radius.circular(w * .15),
          ),
          stroke,
        );
        canvas.drawCircle(c, w * .12, stroke);
        canvas.drawCircle(Offset(w * .645, w * .355), w * .035, white);
      case SocialNetwork.facebook:
        // "f": dikey gövde, üstte kıvrım, ortada çizgi.
        final p = Paint()
          ..color = Colors.white
          ..style = PaintingStyle.stroke
          ..strokeWidth = w * .1;
        final path = Path()
          ..moveTo(w * .47, w * .8)
          ..lineTo(w * .47, w * .4)
          ..quadraticBezierTo(w * .47, w * .25, w * .62, w * .25)
          ..lineTo(w * .66, w * .25);
        canvas.drawPath(path, p);
        canvas.drawLine(Offset(w * .35, w * .47), Offset(w * .63, w * .47), p);
      case SocialNetwork.youtube:
        canvas.drawRRect(
          RRect.fromRectAndRadius(Rect.fromCenter(center: c, width: w * .56, height: w * .4), Radius.circular(w * .1)),
          white,
        );
        final tri = Path()
          ..moveTo(w * .45, w * .39)
          ..lineTo(w * .62, w * .5)
          ..lineTo(w * .45, w * .61)
          ..close();
        canvas.drawPath(tri, Paint()..color = Color(n.color));
      case SocialNetwork.x:
        final thin = Paint()
          ..color = Colors.white
          ..strokeWidth = w * .05
          ..strokeCap = StrokeCap.round;
        final thick = Paint()
          ..color = Colors.white
          ..strokeWidth = w * .1
          ..strokeCap = StrokeCap.butt;
        canvas.drawLine(Offset(w * .32, w * .3), Offset(w * .68, w * .7), thick);
        canvas.drawLine(Offset(w * .67, w * .3), Offset(w * .33, w * .7), thin);
    }
  }

  @override
  bool shouldRepaint(_GlyphPainter old) => old.n != n;
}

/// Netice Sınav şimdilik Türkçe; çeviri altyapısı gelince buraya bağlanır.
class L10n {
  static String code = 'tr';
}

String tr(String source, [List<Object?> args = const []]) {
  var s = source;
  for (var i = 0; i < args.length; i++) {
    s = s.replaceAll('{$i}', '${args[i]}');
  }
  return s;
}

class AppLanguage {
  final String code;
  final String name;
  final String flag;
  const AppLanguage(this.code, this.name, this.flag);

  static const all = [
    AppLanguage('tr', 'Türkçe', '🇹🇷'),
    AppLanguage('en', 'English', '🇬🇧'),
    AppLanguage('az', 'Azərbaycan', '🇦🇿'),
    AppLanguage('de', 'Deutsch', '🇩🇪'),
    AppLanguage('ar', 'العربية', '🇸🇦'),
    AppLanguage('es', 'Español', '🇪🇸'),
    AppLanguage('ru', 'Русский', '🇷🇺'),
    AppLanguage('it', 'Italiano', '🇮🇹'),
    AppLanguage('fr', 'Français', '🇫🇷'),
    AppLanguage('zh', '中文', '🇨🇳'),
    AppLanguage('ja', '日本語', '🇯🇵'),
    AppLanguage('pt', 'Português (Brasil)', '🇧🇷'),
    AppLanguage('hi', 'हिन्दी', '🇮🇳'),
    AppLanguage('id', 'Bahasa Indonesia', '🇮🇩'),
    AppLanguage('ko', '한국어', '🇰🇷'),
  ];
}

void toast(BuildContext context, String msg) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(msg), behavior: SnackBarBehavior.floating));
}

String _two(int v) => v.toString().padLeft(2, '0');
String dmy(DateTime d) => '${_two(d.day)}.${_two(d.month)}.${d.year}';
String hm(DateTime d) => '${_two(d.hour)}:${_two(d.minute)}';

class SectionTitle extends StatelessWidget {
  final String text;
  final Widget? trailing;
  final bool full;
  const SectionTitle(this.text, {super.key, this.trailing, this.full = false});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(4, 20, 4, 10),
    child: Row(
      children: [
        Expanded(
          child: Text(text, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
        ),
        if (trailing != null)
          Flexible(
            child: FittedBox(fit: BoxFit.scaleDown, alignment: AlignmentDirectional.centerEnd, child: trailing),
          ),
      ],
    ),
  );
}

class RoundedPanel extends StatelessWidget {
  final Widget child;
  const RoundedPanel({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    final r = BorderRadius.circular(20);
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: r,
        boxShadow: [
          if (!dark) BoxShadow(color: NColors.ink.withValues(alpha: 0.07), blurRadius: 18, offset: const Offset(0, 8)),
        ],
      ),
      child: Material(
        color: t.colorScheme.surface,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: r,
          side: BorderSide(color: t.colorScheme.outlineVariant),
        ),
        child: Theme(
          data: t.copyWith(cardTheme: t.cardTheme.copyWith(elevation: 0, shape: const RoundedRectangleBorder())),
          child: child,
        ),
      ),
    );
  }
}
