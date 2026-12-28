/// Çevrilen kart: hap bilgi ekranı ve hap kart çalışması ortak kullanır.
library;

import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'theme.dart';
import 'widgets.dart';

/// [acik] değişince kart kendi ekseninde tam döner. Dönüş yarıdayken yeniden
/// istenirse bulunduğu açıdan geri döner; durunca hiç dönüşüm uygulanmaz, kart
/// yan ya da ters takılı kalamaz. "Hareketi azalt" açıksa doğrudan yüz değişir.
class FlipCard extends StatefulWidget {
  final bool acik;
  final Widget on, arka;
  const FlipCard({super.key, required this.acik, required this.on, required this.arka});

  @override
  State<FlipCard> createState() => _FlipCardState();
}

class _FlipCardState extends State<FlipCard> with SingleTickerProviderStateMixin {
  late final AnimationController _a = AnimationController(vsync: this, duration: const Duration(milliseconds: 420), value: widget.acik ? 1 : 0);
  late final Animation<double> _egri = CurvedAnimation(parent: _a, curve: Curves.easeInOutCubic, reverseCurve: Curves.easeInOutCubic);

  @override
  void didUpdateWidget(FlipCard old) {
    super.didUpdateWidget(old);
    if (old.acik == widget.acik) return;
    if (MediaQuery.disableAnimationsOf(context)) {
      _a.value = widget.acik ? 1 : 0;
    } else if (widget.acik) {
      _a.forward();
    } else {
      _a.reverse();
    }
  }

  @override
  void dispose() {
    _a.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
        animation: _egri,
        builder: (context, _) {
          final v = _egri.value;
          final arkada = v >= .5;
          final yuz = KeyedSubtree(key: ValueKey(arkada), child: arkada ? widget.arka : widget.on);
          if (_a.isDismissed || _a.isCompleted) return yuz;
          // Arka yüz -90°'den 0°'a gelir: ayna görüntüsü hiç oluşmaz.
          final aci = arkada ? (v - 1) * math.pi : v * math.pi;
          final kucuk = 1 - .05 * math.sin(v * math.pi);
          return Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()
              ..setEntry(3, 2, .001)
              ..rotateY(aci)
              ..scaleByDouble(kucuk, kucuk, 1, 1),
            child: yuz,
          );
        },
      );
}

/// Kartın bir yüzü. Ön yüz koyu zeminde soru; arka yüz açık zeminde üstte soru,
/// altında cevap. Uzun metin küçülür, yine sığmazsa kart içinde kayar.
class KartYuzu extends StatelessWidget {
  final bool arkaYuz;
  final String on;

  /// Arka yüzdeki cevap (ön yüzde kullanılmaz).
  final String arka;
  final IconData simge;
  final String baslik;

  /// "SINAVDA ÇIKAR", "RESMÎ METİN" gibi etiket.
  final String? etiket;

  /// Aralıklı tekrar kutusu (0–[kutuSayisi]); null ise gösterilmez.
  final int? kutu;
  final int kutuSayisi;
  final String ipucu;
  const KartYuzu({
    super.key,
    required this.arkaYuz,
    required this.on,
    required this.simge,
    required this.baslik,
    this.arka = '',
    this.etiket,
    this.kutu,
    this.kutuSayisi = 6,
    this.ipucu = '',
  });

  static double _boyut(int n) => n > 600 ? 15.5 : n > 320 ? 17 : n > 160 ? 19 : 22;

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final koyu = !arkaYuz;
    final sub = koyu ? Colors.white.withValues(alpha: .74) : c.sub;
    final vurgu = koyu ? SinavColors.gold : c.accInk;
    final kisa = arka.length <= 160;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 16),
      decoration: BoxDecoration(
        gradient: koyu ? heroGradient(c) : null,
        color: koyu ? null : c.card,
        borderRadius: BorderRadius.circular(28),
        border: koyu ? null : Border.all(color: c.line, width: 1.5),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: c.dark ? .3 : .1), blurRadius: 24, offset: const Offset(0, 10))],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(simge, size: 18, color: vurgu),
          const SizedBox(width: 7),
          Expanded(child: Text(baslik, style: TextStyle(color: sub, fontWeight: FontWeight.w700, fontSize: 12.5, height: 1.35))),
          if (kutu != null)
            Padding(
              padding: const EdgeInsets.only(top: 5, left: 8),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                for (var k = 1; k <= kutuSayisi; k++)
                  Container(
                    width: 7,
                    height: 7,
                    margin: const EdgeInsets.only(left: 3),
                    decoration: BoxDecoration(shape: BoxShape.circle, color: k <= kutu! ? (koyu ? SinavColors.gold : c.em) : sub.withValues(alpha: .3)),
                  ),
              ]),
            ),
        ]),
        if (etiket != null) ...[
          const SizedBox(height: 10),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: Pill(etiket!, bg: koyu ? SinavColors.gold : c.accSoft, fg: koyu ? SinavColors.goldInk : c.accInk),
          ),
        ],
        const SizedBox(height: 12),
        Expanded(
          child: LayoutBuilder(
            builder: (context, box) => SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: box.maxHeight),
                child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  if (koyu)
                    Text(
                      on,
                      textAlign: on.length > 200 ? TextAlign.start : TextAlign.center,
                      style: TextStyle(color: Colors.white, fontSize: _boyut(on.length), fontWeight: FontWeight.w800, height: 1.45),
                    )
                  else ...[
                    Text(on, textAlign: kisa ? TextAlign.center : TextAlign.start, style: TextStyle(color: c.sub, fontSize: 15, fontWeight: FontWeight.w600, height: 1.4)),
                    Padding(padding: const EdgeInsets.symmetric(vertical: 16), child: Divider(color: c.line, height: 1, thickness: 1.5)),
                    Text(
                      arka,
                      textAlign: kisa ? TextAlign.center : TextAlign.start,
                      style: TextStyle(color: c.ink, fontSize: _boyut(arka.length), fontWeight: kisa ? FontWeight.w800 : FontWeight.w600, height: 1.5),
                    ),
                  ],
                ]),
              ),
            ),
          ),
        ),
        if (ipucu.isNotEmpty) ...[
          const SizedBox(height: 10),
          Text(ipucu, textAlign: TextAlign.center, style: TextStyle(color: sub, fontSize: 12, fontWeight: FontWeight.w600, height: 1.35)),
        ],
      ]),
    );
  }
}
