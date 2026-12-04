import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../ads/ad_slot.dart';
import '../ads/ads.dart';
import '../core/models.dart';
import 'scope.dart';
import 'theme.dart';
import 'widgets.dart';

/// Hap bilgi kartları: dokununca döner; "Biliyorum" / "Tekrar et".
class HapScreen extends StatefulWidget {
  final String title;
  final List<Hap> haps;
  const HapScreen({super.key, required this.title, required this.haps});

  @override
  State<HapScreen> createState() => _HapScreenState();
}

class _HapScreenState extends State<HapScreen> {
  int i = 0;
  bool flipped = false;
  int known = 0;

  /// Sponsorlu kart ekranda mı (ayardaki sıklıkla kartların arasına girer).
  bool sponsor = AdService.instance.isHighlighted(AdPage.hap, AdFormat.native);
  int seen = 0;

  void _next(bool k) {
    final p = ProgressScope.read(context);
    p.seeHap(widget.haps[i].id, known: k);
    setState(() {
      if (k) known++;
      i++;
      seen++;
      flipped = false;
      sponsor = i < widget.haps.length && AdNativeCard.turn(context, AdPage.hap, seen);
    });
    // Deste bitti: doğal durakta (ayarlara göre) tam ekran reklam.
    if (i >= widget.haps.length) AdInterstitial.maybeShow(context, AdPage.hap);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final total = widget.haps.length;
    return Scaffold(
      bottomNavigationBar: const AdBannerBar(AdPage.hap),
      appBar: AppBar(title: Text(widget.title)),
      body: total == 0
          ? const EmptyState(icon: Icons.medication_outlined, title: 'Hap bilgi yok', text: 'Bu sınav için hap bilgiler yakında eklenecek.')
          : i >= total
              ? EmptyState(
                  icon: Icons.celebration_outlined,
                  title: 'Tamamlandı',
                  text: '$total kartın $known tanesini biliyordun. Bilmediklerin tekrar listende.',
                  action: FilledButton(
                    onPressed: () => setState(() {
                      i = 0;
                      known = 0;
                    }),
                    child: const Text('Baştan başla'),
                  ),
                )
              : Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 560),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(children: [
                        Row(children: [
                          Text('${i + 1} / $total', style: TextStyle(fontWeight: FontWeight.w800, color: c.sub)),
                          const SizedBox(width: 12),
                          Expanded(child: Bar(value: (i + 1) / total)),
                        ]),
                        const SizedBox(height: 20),
                        if (sponsor)
                          Expanded(child: Center(child: AdNativeCard(AdPage.hap, onContinue: () => setState(() => sponsor = false))))
                        else
                          Expanded(child: _FlipCard(hap: widget.haps[i], flipped: flipped, onTap: () => setState(() => flipped = !flipped))),
                        const SizedBox(height: 20),
                        if (sponsor)
                          SizedBox(
                            width: double.infinity,
                            child: FilledButton.icon(
                                onPressed: () => setState(() => sponsor = false),
                                icon: const Icon(Icons.arrow_forward_rounded),
                                label: const Text('Kartlara devam et')),
                          )
                        else if (!flipped)
                          SizedBox(
                            width: double.infinity,
                            child: FilledButton(onPressed: () => setState(() => flipped = true), child: const Text('Cevabı göster')),
                          )
                        else
                          Row(children: [
                            Expanded(child: OutlinedButton.icon(onPressed: () => _next(false), icon: const Icon(Icons.replay_rounded), label: const Text('Tekrar et'))),
                            const SizedBox(width: 12),
                            Expanded(child: FilledButton.icon(onPressed: () => _next(true), icon: const Icon(Icons.check_rounded), label: const Text('Biliyorum'))),
                          ]),
                      ]),
                    ),
                  ),
                ),
    );
  }
}

class _FlipCard extends StatelessWidget {
  final Hap hap;
  final bool flipped;
  final VoidCallback onTap;
  const _FlipCard({required this.hap, required this.flipped, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return GestureDetector(
      onTap: onTap,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: flipped ? 1 : 0),
        duration: const Duration(milliseconds: 380),
        curve: Curves.easeInOut,
        builder: (context, v, _) {
          final back = v > .5;
          return Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()
              ..setEntry(3, 2, .0012)
              ..rotateY(v * math.pi),
            child: Transform(
              alignment: Alignment.center,
              transform: back ? (Matrix4.identity()..rotateY(math.pi)) : Matrix4.identity(),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(26),
                decoration: BoxDecoration(
                  gradient: back ? null : heroGradient(c),
                  color: back ? c.card : null,
                  borderRadius: BorderRadius.circular(28),
                  border: back ? Border.all(color: c.em, width: 2) : null,
                ),
                child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                  if (hap.hot && !back) ...[
                    Pill('SINAVDA ÇIKAR', bg: c.acc, fg: c.dark ? const Color(0xFF08102A) : Colors.white),
                    const SizedBox(height: 18),
                  ],
                  if (back) ...[Icon(Icons.lightbulb_outline_rounded, color: c.em, size: 34), const SizedBox(height: 14)],
                  Text(
                    back ? hap.back : hap.front,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: back ? 22 : 21, height: 1.4, fontWeight: FontWeight.w800, color: back ? c.ink : Colors.white),
                  ),
                  if (!back) ...[
                    const SizedBox(height: 22),
                    Text('Çevirmek için dokun', style: TextStyle(color: Colors.white.withValues(alpha: .65), fontWeight: FontWeight.w600)),
                  ],
                ]),
              ),
            ),
          );
        },
      ),
    );
  }
}
