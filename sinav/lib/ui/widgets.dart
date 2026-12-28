import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'kolluk_logo.dart';
import 'theme.dart';
import '../core/flavor.dart';
import '../l10n/l10n.dart';
import 'brand_mark.dart';

/// Netice ızgarası (4×4 daire, sağ üstte onay) + altında SINAV.
class BrandMark extends StatelessWidget {
  final double size;
  final bool showWord;
  const BrandMark({super.key, this.size = 40, this.showWord = false});

  @override
  Widget build(BuildContext context) =>
      AppFlavor.kolluk ? KollukLogo(size: size) : CustomPaint(size: Size.square(size), painter: _GridPainter(context.c));
}

class _GridPainter extends CustomPainter {
  final SinavColors c;
  _GridPainter(this.c);

  // 1 dolu, 0 boş, 2 onay
  static const _rows = [
    [1, 0, 0, 2],
    [1, 1, 0, 1],
    [1, 0, 1, 1],
    [1, 0, 0, 1],
  ];

  @override
  void paint(Canvas canvas, Size s) {
    final step = s.width / 4;
    final r = step * .38;
    for (var y = 0; y < 4; y++) {
      for (var x = 0; x < 4; x++) {
        final o = Offset(step * (x + .5), step * (y + .5));
        final v = _rows[y][x];
        if (v == 1) {
          canvas.drawCircle(o, r, Paint()..color = c.dot);
        } else if (v == 0) {
          canvas.drawCircle(o, r * .9, Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = math.max(1, r * .18)
            ..color = c.empty);
        } else {
          canvas.drawCircle(o, r, Paint()..color = c.em);
          final p = Path()
            ..moveTo(o.dx - r * .45, o.dy + r * .02)
            ..lineTo(o.dx - r * .1, o.dy + r * .38)
            ..lineTo(o.dx + r * .5, o.dy - r * .35);
          canvas.drawPath(p, Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = r * .26
            ..strokeCap = StrokeCap.round
            ..strokeJoin = StrokeJoin.round
            ..color = Colors.white);
        }
      }
    }
  }

  @override
  bool shouldRepaint(_GridPainter o) => o.c != c;
}

/// Yatay logo: ızgara + "Netice" + altında aralıklı "SINAV" (zümrüt).
class BrandLockup extends StatelessWidget {
  final double height;
  const BrandLockup({super.key, this.height = 40});

  @override
  Widget build(BuildContext context) {
    // Netice Kolluk: Netice ızgarası + "Netice" + altın varaklı KOLLUK.
    if (AppFlavor.kolluk) return KollukLockup(height: height);
    final c = context.c;
    return Row(mainAxisSize: MainAxisSize.min, children: [
      BrandMark(size: height),
      SizedBox(width: height * .28),
      Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
        BrandText('Netice', style: TextStyle(fontSize: height * .56, height: 1, fontWeight: FontWeight.w800, color: c.ink, letterSpacing: -.5)),
        SizedBox(height: height * .06),
        Text('SINAV', style: TextStyle(fontSize: height * .26, height: 1, fontWeight: FontWeight.w800, color: c.em, letterSpacing: height * .14)),
      ]),
    ]);
  }
}

/// Yuvarlak köşeli kart.
class SCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final Color? color;
  final Gradient? gradient;
  final double radius;

  /// Kahraman kartta sağda duran Canva çizimi (`assets/cizim/<art>.webp`). Dar ekranda
  /// yalnız [HeroArtRow] ile sarılan başlığın yanında, tam net görünür.
  final String? art;
  const SCard({super.key, required this.child, this.padding = const EdgeInsets.all(16), this.onTap, this.color, this.gradient, this.radius = 20, this.art});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final box = BoxDecoration(
      color: gradient == null ? (color ?? c.card) : null,
      gradient: gradient,
      borderRadius: BorderRadius.circular(radius),
      border: gradient == null ? Border.all(color: c.line) : null,
      boxShadow: c.dark ? null : [BoxShadow(color: c.hero2.withValues(alpha: .07), blurRadius: 18, offset: const Offset(0, 6))],
    );
    return Container(
      decoration: box,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          borderRadius: BorderRadius.circular(radius),
          onTap: onTap,
          child: Padding(padding: padding, child: _withArt(gradient == null ? child : _goldButtons(context, child))),
        ),
      ),
    );
  }

  Widget _withArt(Widget inner) {
    final a = art;
    if (a == null) return inner;
    return LayoutBuilder(builder: (context, cons) {
      final wide = cons.maxWidth >= 520;
      final scoped = HeroArtScope(art: a, wide: wide, child: inner);
      if (!wide) return scoped;
      return Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
        Expanded(child: scoped),
        const SizedBox(width: 14),
        ExcludeSemantics(child: CizimImage(a, size: 108)),
      ]);
    });
  }

  /// Yeşil kahraman kartta dolu düğme altın olur (yeşil üstünde yeşil kaybolmasın).
  static Widget _goldButtons(BuildContext context, Widget child) {
    final t = Theme.of(context);
    return Theme(
      data: t.copyWith(
        filledButtonTheme: FilledButtonThemeData(
          // Altın renk öne alınır; köşe, boyut ve yazı biçimi temadan gelir.
          style: FilledButton.styleFrom(
            backgroundColor: SinavColors.gold,
            foregroundColor: SinavColors.goldInk,
          ).merge(t.filledButtonTheme.style),
        ),
      ),
      child: child,
    );
  }
}

/// Kahraman kartın çizimini içindeki [HeroArtRow]'a bildirir.
class HeroArtScope extends InheritedWidget {
  final String art;
  final bool wide;
  const HeroArtScope({super.key, required this.art, required this.wide, required super.child});

  @override
  bool updateShouldNotify(HeroArtScope old) => art != old.art || wide != old.wide;
}

/// Kahraman kartın başlık bölümü: telefonda kartın 3B çizimi bu yazının yanında
/// net durur. Geniş ekranda çizimi kart kendisi koyduğu için yalnız [child].
class HeroArtRow extends StatelessWidget {
  final Widget child;
  final double size;
  const HeroArtRow({super.key, required this.child, this.size = 88});

  @override
  Widget build(BuildContext context) {
    final s = context.dependOnInheritedWidgetOfExactType<HeroArtScope>();
    if (s == null || s.wide) return child;
    return Row(children: [
      Expanded(child: child),
      const SizedBox(width: 10),
      IgnorePointer(child: ExcludeSemantics(child: CizimImage(s.art, size: size))),
    ]);
  }
}

/// Netice ailesinin ortak simge dili: yuvarlatılmış kare, uygulamanın kendi renginde
/// parlak geçişli zemin, beyaz simge (Netice'deki GlossyIcon ile aynı biçim).
class GlossyIcon extends StatelessWidget {
  final IconData icon;
  final Color color;
  final double size;
  const GlossyIcon(this.icon, {super.key, required this.color, this.size = 44});

  @override
  Widget build(BuildContext context) {
    // Açık renklerde beyaz simge kaybolmasın: renk, beyaz okunana dek koyulaşır.
    var deep = color.withValues(alpha: 1);
    while (deep.computeLuminance() > .22) {
      deep = Color.lerp(deep, Colors.black, .08)!;
    }
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color.lerp(deep, Colors.white, .22)!, deep]),
        borderRadius: BorderRadius.circular(size * .3),
        boxShadow: [BoxShadow(color: deep.withValues(alpha: .28), blurRadius: size * .28, offset: Offset(0, size * .1))],
      ),
      child: Icon(icon, color: Colors.white, size: size * .52),
    );
  }
}

/// Canva çizimi. Netice Kolluk derlemesi önce lacivert-altın takımı
/// (`assets/cizim_kolluk/`), Netice Sınav önce zümrüt takımı (`assets/cizim/`)
/// kullanır; çizim o takımda yoksa ötekine, o da yoksa [yoksa]'ya düşer.
class CizimImage extends StatelessWidget {
  final String ad;
  final double size;
  final Widget? yoksa;
  const CizimImage(this.ad, {super.key, required this.size, this.yoksa});

  static const _kolluk = 'assets/cizim_kolluk';
  static const _sinav = 'assets/cizim';

  Widget _img(String dir, ImageErrorWidgetBuilder err) => Image.asset('$dir/$ad.webp',
      width: size, height: size, fit: BoxFit.contain, filterQuality: FilterQuality.medium, errorBuilder: err);

  @override
  Widget build(BuildContext context) {
    final (ilk, ikinci) = AppFlavor.kolluk ? (_kolluk, _sinav) : (_sinav, _kolluk);
    return _img(ilk, (_, _, _) => _img(ikinci, (_, _, _) => yoksa ?? SizedBox(width: size, height: size)));
  }
}

/// Kahraman kart zemini (Netice Sınav'da zümrüt, Netice Kolluk'ta gece mavisi).
LinearGradient heroGradient(SinavColors c) =>
    LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [c.hero1, c.hero2]);

/// Halka gösterge (hedef halkası).
class Ring extends StatelessWidget {
  final double value; // 0–1
  final double size;
  final double stroke;
  final Color? color;
  final Color? track;
  final Widget? child;
  const Ring({super.key, required this.value, this.size = 96, this.stroke = 10, this.color, this.track, this.child});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return SizedBox.square(
      dimension: size,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: value.clamp(0, 1).toDouble()),
        duration: const Duration(milliseconds: 700),
        curve: Curves.easeOutCubic,
        builder: (_, v, ch) => CustomPaint(
          painter: _RingPainter(v, stroke, color ?? c.acc, track ?? Colors.white.withValues(alpha: .14)),
          child: Center(child: ch),
        ),
        child: child,
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  final double v, stroke;
  final Color color, track;
  _RingPainter(this.v, this.stroke, this.color, this.track);

  @override
  void paint(Canvas canvas, Size s) {
    final rect = Rect.fromLTWH(stroke / 2, stroke / 2, s.width - stroke, s.height - stroke);
    canvas.drawArc(rect, 0, math.pi * 2, false, Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..color = track);
    if (v > 0) {
      canvas.drawArc(rect, -math.pi / 2, math.pi * 2 * v, false, Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..strokeCap = StrokeCap.round
        ..color = color);
    }
  }

  @override
  bool shouldRepaint(_RingPainter o) => o.v != v || o.color != color;
}

/// İnce ilerleme çubuğu.
class Bar extends StatelessWidget {
  final double value;
  final Color? color;
  final double height;
  const Bar({super.key, required this.value, this.color, this.height = 6});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return ClipRRect(
      borderRadius: BorderRadius.circular(height),
      child: SizedBox(
        height: height,
        child: Stack(children: [
          Positioned.fill(child: ColoredBox(color: c.line)),
          FractionallySizedBox(
            alignment: AlignmentDirectional.centerStart,
            widthFactor: value.clamp(0, 1).toDouble(),
            heightFactor: 1,
            child: ColoredBox(color: color ?? c.acc),
          ),
        ]),
      ),
    );
  }
}

/// Bölüm başlığı + isteğe bağlı sağ bağlantı.
class SectionTitle extends StatelessWidget {
  final String text;
  final String? action;
  final VoidCallback? onAction;
  const SectionTitle(this.text, {super.key, this.action, this.onAction});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 22, 4, 10),
      child: Row(children: [
        Expanded(child: Text(text, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: c.ink))),
        if (action != null)
          InkWell(
            onTap: onAction,
            borderRadius: BorderRadius.circular(8),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
              child: Text(action!, style: TextStyle(fontWeight: FontWeight.w700, color: c.accInk)),
            ),
          ),
      ]),
    );
  }
}

/// Kare simge + altında yazı (hızlı erişim).
class QuickTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final String? badge;
  const QuickTile({super.key, required this.icon, required this.label, required this.onTap, this.badge});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Stack(clipBehavior: Clip.none, children: [
            GlossyIcon(icon, color: c.btn, size: 56),
            if (badge != null)
              Positioned(
                right: -6,
                top: -6,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(color: c.acc, borderRadius: BorderRadius.circular(10)),
                  child: Text(badge!, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: c.dark ? const Color(0xFF08102A) : Colors.white)),
                ),
              ),
          ]),
          const SizedBox(height: 8),
          Text(label, textAlign: TextAlign.center, maxLines: 2, style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: c.sub, height: 1.2)),
        ]),
      ),
    );
  }
}

/// Küçük etiket.
class Pill extends StatelessWidget {
  final String text;
  final Color? bg;
  final Color? fg;
  final IconData? icon;
  const Pill(this.text, {super.key, this.bg, this.fg, this.icon});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(color: bg ?? c.accSoft, borderRadius: BorderRadius.circular(20)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        if (icon != null) ...[Icon(icon, size: 14, color: fg ?? c.accInk), const SizedBox(width: 4)],
        Flexible(child: Text(text, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: fg ?? c.accInk))),
      ]),
    );
  }
}

/// Sayfa gövdesi: geniş ekranda ortalanmış, en çok [max] genişlikte.
class PageBody extends StatelessWidget {
  final List<Widget> children;
  final double max;
  final EdgeInsets padding;
  const PageBody({super.key, required this.children, this.max = 760, this.padding = const EdgeInsets.fromLTRB(16, 8, 16, 32)});

  @override
  Widget build(BuildContext context) => ListView(
        padding: EdgeInsets.zero,
        children: [
          Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: max),
              child: Padding(padding: padding, child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: children)),
            ),
          ),
        ],
      );
}

/// Boş durum.
class EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String text;
  final Widget? action;

  /// Simgenin yerine gösterilecek Canva çizimi; verilmezse simgeden seçilir.
  final String? art;
  const EmptyState({super.key, required this.icon, required this.title, required this.text, this.action, this.art});

  static final _simgeCizim = <int, String>{
    Icons.apartment_rounded.codePoint: 'school',
    Icons.collections_bookmark_outlined.codePoint: 'soru_bankasi',
    Icons.flag_outlined.codePoint: 'exams',
    Icons.forum_outlined.codePoint: 'students',
    Icons.group_add_outlined.codePoint: 'students',
    Icons.map_outlined.codePoint: 'sinavlar',
    Icons.military_tech_outlined.codePoint: 'trophy',
    Icons.timer_outlined.codePoint: 'yarisma',
    Icons.celebration_outlined.codePoint: 'trophy',
    Icons.hourglass_top_rounded.codePoint: 'yarisma',
    Icons.school_outlined.codePoint: 'school',
    Icons.task_alt_rounded.codePoint: 'results',
    Icons.route_outlined.codePoint: 'guide',
    Icons.inventory_2_outlined.codePoint: 'soru_bankasi',
  };

  /// Simgeye uygun Canva çizimi (yoksa null: eski yuvarlak simge kalır).
  static String? cizimFor(IconData i) => _simgeCizim[i.codePoint];

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
      child: Column(children: [
        if ((art ?? cizimFor(icon)) case final a?)
          ExcludeSemantics(
            child: CizimImage(a, size: 132, yoksa: _circle(c)),
          )
        else
          _circle(c),
        const SizedBox(height: 16),
        Text(title, textAlign: TextAlign.center, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: c.ink)),
        const SizedBox(height: 6),
        Text(text, textAlign: TextAlign.center, style: TextStyle(color: c.sub, height: 1.4)),
        if (action != null) ...[const SizedBox(height: 18), action!],
      ]),
    );
  }

  Widget _circle(SinavColors c) => Container(
        width: 76,
        height: 76,
        decoration: BoxDecoration(color: c.accSoft, shape: BoxShape.circle),
        child: Icon(icon, size: 36, color: c.accInk),
      );
}

String fmtDuration(int seconds) {
  final m = seconds ~/ 60, s = seconds % 60;
  return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
}

/// Binlik ayraçlı tam sayı (37.406).
String fmtInt(int v) {
  final s = v.abs().toString();
  final b = StringBuffer(v < 0 ? '-' : '');
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) b.write('.');
    b.write(s[i]);
  }
  return b.toString();
}

String fmtNet(double v) => v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toStringAsFixed(2).replaceAll('.', ',');

List<String> get trMonths => [tr('Ocak'), tr('Şubat'), tr('Mart'), tr('Nisan'), tr('Mayıs'), tr('Haziran'), tr('Temmuz'), tr('Ağustos'), tr('Eylül'), tr('Ekim'), tr('Kasım'), tr('Aralık')];

String fmtDate(DateTime d) => '${d.day} ${trMonths[d.month - 1]} ${d.year}';

/// Kart ızgarası: öğeleri yan yana, eşit yükseklikte yuvarlak kartlar olarak dizer
/// (ince uzun satır yerine). Sütun sayısı genişliğe göre: telefonda [phone],
/// tablette 3, geniş ekranda [wide].
class TileGrid extends StatelessWidget {
  final List<Widget> children;
  final int phone;
  final int wide;
  final double gap;
  /// Bu genişliğin altında tek sütun (çok dar ekran ya da uzun yazılı diller).
  final double minTile;
  const TileGrid({super.key, required this.children, this.phone = 2, this.wide = 4, this.gap = 10, this.minTile = 150});

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, box) {
        final w = box.maxWidth;
        var cols = w >= 980 ? wide : (w >= 640 ? math.min(3, wide) : phone);
        while (cols > 1 && (w - (cols - 1) * gap) / cols < minTile) {
          cols--;
        }
        final rows = <Widget>[];
        for (var i = 0; i < children.length; i += cols) {
          final row = children.sublist(i, math.min(i + cols, children.length));
          rows.add(Padding(
            padding: EdgeInsets.only(bottom: i + cols < children.length ? gap : 0),
            child: IntrinsicHeight(
              child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                // İki sütunda tek kalan son kart satırı doldurur, yanı boş durmaz.
                for (var j = 0; j < (cols == 2 ? row.length : cols); j++) ...[
                  if (j > 0) SizedBox(width: gap),
                  Expanded(child: j < row.length ? row[j] : const SizedBox()),
                ],
              ]),
            ),
          ));
        }
        return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: rows);
      });
}

/// Premium özellik kartı: köşede yumuşak daire, yuvarlak simge, başlık, açıklama,
/// isteğe bağlı değer/etiket ve sağ altta ok. Kart ızgaralarında kullanılır.
class FeatureTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? text;
  final String? trailing;
  final Color? tint;
  final VoidCallback? onTap;
  final Widget? leading;
  final bool arrow;
  final int textLines;

  /// Kartın altında doluluk çubuğu (0–1).
  final double? bar;
  const FeatureTile({super.key, this.bar, required this.icon, required this.title, this.text, this.trailing, this.tint, this.onTap, this.leading, this.arrow = true, this.textLines = 4});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final t = tint ?? c.acc;
    return Container(
      decoration: BoxDecoration(
        color: c.card,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: c.line),
        boxShadow: c.dark ? null : [BoxShadow(color: const Color(0xFF0F1B3D).withValues(alpha: .06), blurRadius: 22, offset: const Offset(0, 8))],
      ),
      clipBehavior: Clip.antiAlias,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          child: Stack(children: [
            Positioned(
              right: -26,
              top: -26,
              child: Container(width: 92, height: 92, decoration: BoxDecoration(shape: BoxShape.circle, color: t.withValues(alpha: c.dark ? .14 : .08))),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 14, 14),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  leading ??
                      GlossyIcon(icon, color: tint ?? c.btn),
                  const SizedBox(width: 8),
                  Expanded(
                    child: trailing == null
                        ? const SizedBox()
                        : Align(
                            alignment: AlignmentDirectional.topEnd,
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                              decoration: BoxDecoration(color: t.withValues(alpha: c.dark ? .24 : .12), borderRadius: BorderRadius.circular(20)),
                              child: Text(trailing!,
                                  style: TextStyle(fontWeight: FontWeight.w800, fontSize: 12.5, color: c.dark ? Colors.white : (tint == null ? c.accInk : Color.lerp(t, Colors.black, .25)!))),
                            ),
                          ),
                  ),
                ]),
                const SizedBox(height: 12),
                Text(title, style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15, color: c.ink, height: 1.25)),
                if (text != null && text!.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(text!, style: TextStyle(color: c.sub, fontSize: 12.5, height: 1.35)),
                ],
                const Spacer(),
                if (bar != null) Padding(padding: const EdgeInsets.only(top: 12), child: Bar(value: bar!, color: c.dark ? Color.lerp(t, Colors.white, .3) : t, height: 7)),
                if (arrow && onTap != null)
                  Align(
                    alignment: AlignmentDirectional.bottomEnd,
                    child: Container(
                      margin: const EdgeInsets.only(top: 10),
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(shape: BoxShape.circle, color: c.dark ? Colors.white.withValues(alpha: .08) : c.bg),
                      child: Icon(Directionality.of(context) == TextDirection.rtl ? Icons.arrow_back_rounded : Icons.arrow_forward_rounded, size: 16, color: c.sub),
                    ),
                  ),
              ]),
            ),
          ]),
        ),
      ),
    );
  }
}

/// iOS tarzı gruplu panel: başlıksız satırlar tek yuvarlak panelde, aralarında ince çizgi.
/// Telefonda ayar listeleri için (her satır ayrı ince kutu olmaz).
class GroupPanel extends StatelessWidget {
  final List<Widget> children;
  const GroupPanel({super.key, required this.children});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Container(
      decoration: BoxDecoration(
        color: c.card,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: c.line),
        boxShadow: c.dark ? null : [BoxShadow(color: c.hero2.withValues(alpha: .07), blurRadius: 18, offset: const Offset(0, 6))],
      ),
      clipBehavior: Clip.antiAlias,
      child: Material(
        type: MaterialType.transparency,
        child: Column(children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0) Divider(height: 1, indent: 64, color: c.line),
            children[i],
          ],
        ]),
      ),
    );
  }
}

/// Seçenek kartı: kart ızgarasında tek seçim (radyo satırları yerine).
/// Seçili kart yeşil çerçeveli, köşede dolu yeşil daire içinde beyaz tik.
class ChoiceTile extends StatelessWidget {
  final bool selected;
  final VoidCallback onTap;
  final Widget title;
  final Widget? subtitle;
  final Widget? action;
  const ChoiceTile({super.key, required this.selected, required this.onTap, required this.title, this.subtitle, this.action});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      decoration: BoxDecoration(
        color: selected ? (c.dark ? const Color(0xFF0F2E2A) : const Color(0xFFF0FBF6)) : c.card,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: selected ? c.em : c.line, width: selected ? 2 : 1),
        boxShadow: c.dark ? null : [BoxShadow(color: const Color(0xFF0F1B3D).withValues(alpha: .05), blurRadius: 16, offset: const Offset(0, 6))],
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          borderRadius: BorderRadius.circular(22),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 10, 12),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                  title,
                  if (subtitle != null) ...[const SizedBox(height: 4), subtitle!],
                ]),
              ),
              Column(mainAxisSize: MainAxisSize.min, children: [
                Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: selected ? c.btn : Colors.transparent,
                    border: selected ? null : Border.all(color: c.mute, width: 1.6),
                  ),
                  child: selected ? const Icon(Icons.check_rounded, size: 16, color: Colors.white) : null,
                ),
                ?action,
              ]),
            ]),
          ),
        ),
      ),
    );
  }
}

/// Yazıyı ayrılan yere sığdırır: "…" ile yarım bırakmak yerine gerekirse
/// yazıyı küçültür (en çok [minScale] oranına kadar), böylece tamamı okunur.
/// [maxLines] verilirse yazı o kadar satıra sığana dek küçülür (ör. sayfa
/// başlığı); verilmezse kutunun yüksekliğine göre. İkisi de yoksa düz [Text]
/// gibi alt satıra geçer.
class FitText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final TextAlign textAlign;
  final double minScale;
  final int? maxLines;
  const FitText(this.text, {super.key, this.style, this.textAlign = TextAlign.start, this.minScale = 0.6, this.maxLines});

  @override
  Widget build(BuildContext context) {
    // Tek satır: FittedBox ile küçülür (çip ve açılır liste gibi ölçüyü önceden
    // isteyen yerlerde LayoutBuilder çalışmaz, FittedBox çalışır).
    if (maxLines == 1) {
      return FittedBox(
        fit: BoxFit.scaleDown,
        alignment: switch (textAlign) {
          TextAlign.center => Alignment.center,
          TextAlign.right || TextAlign.end => AlignmentDirectional.centerEnd,
          _ => AlignmentDirectional.centerStart,
        },
        child: Text(text, style: style, textAlign: textAlign, maxLines: 1, softWrap: false, overflow: TextOverflow.visible),
      );
    }
    return _fit();
  }

  Widget _fit() => LayoutBuilder(builder: (context, box) {
        // Üstteki DefaultTextStyle (ör. AppBar) "…" ve tek satır dayatabilir; burada kapatılır.
        Widget plain() => Text(text, style: style, textAlign: textAlign, softWrap: true, overflow: TextOverflow.clip);
        if (!box.hasBoundedWidth || (maxLines == null && !box.hasBoundedHeight)) return plain();
        final base = DefaultTextStyle.of(context).style.merge(style);
        final size = base.fontSize ?? 14;
        final scaler = MediaQuery.textScalerOf(context);
        bool fits(double k) {
          final tp = TextPainter(
            text: TextSpan(text: text, style: base.copyWith(fontSize: size * k)),
            textAlign: textAlign,
            textDirection: Directionality.of(context),
            textScaler: scaler,
            maxLines: maxLines,
          )..layout(maxWidth: box.maxWidth);
          final ok = !tp.didExceedMaxLines && (!box.hasBoundedHeight || tp.height <= box.maxHeight);
          tp.dispose();
          return ok;
        }

        var k = 1.0;
        while (k > minScale && !fits(k)) {
          k -= 0.05;
        }
        if (k < minScale) k = minScale;
        final ok = fits(k);
        final lineH = size * k * (base.height ?? 1.25);
        final byHeight = box.hasBoundedHeight ? math.max(1, (box.maxHeight / scaler.scale(lineH)).floor()) : null;
        return Text(
          text,
          style: (style ?? const TextStyle()).copyWith(fontSize: size * k),
          textAlign: textAlign,
          softWrap: true,
          maxLines: ok ? maxLines : (maxLines == null ? byHeight : math.min(maxLines!, byHeight ?? maxLines!)),
          overflow: ok ? TextOverflow.clip : TextOverflow.ellipsis,
        );
      });
}
