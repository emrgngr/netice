import 'package:material_ui/material_ui.dart';

import '../ads/ad_slot.dart';
import '../ads/ads.dart';
import '../core/models.dart';
import 'flip_card.dart';
import 'scope.dart';
import 'pdf_export_sheet.dart';
import 'theme.dart';
import 'widgets.dart';
import '../l10n/l10n.dart';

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
      appBar: AppBar(title: FitText(widget.title, maxLines: 2), actions: [
        if (widget.haps.isNotEmpty) IconButton(tooltip: tr('PDF olarak al / paylaş'), onPressed: () => PdfExport.haps(context, widget.title, widget.haps), icon: const Icon(Icons.picture_as_pdf_outlined)),
        const SizedBox(width: 4),
      ]),
      body: total == 0
          ? EmptyState(icon: Icons.medication_outlined, title: tr('Hap bilgi yok'), text: tr('Bu sınav için hap bilgiler yakında eklenecek.'))
          : i >= total
              ? EmptyState(
                  icon: Icons.celebration_outlined,
                  title: tr('Tamamlandı'),
                  text: tr('{0} kartın {1} tanesini biliyordun. Bilmediklerin tekrar listende.', [total, known]),
                  action: FilledButton(
                    onPressed: () => setState(() {
                      i = 0;
                      known = 0;
                    }),
                    child: Text(tr('Baştan başla')),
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
                          // Her kart kendi anahtarıyla yeni çizilir: önceki kartın "çevrili"
                          // hâlinden geri dönüş animasyonu sıradaki kartın cevabını göstermesin.
                          Expanded(child: _HapKarti(key: ValueKey('hap-$i'), hap: widget.haps[i], konu: widget.title, flipped: flipped, onTap: () => setState(() => flipped = !flipped))),
                        const SizedBox(height: 20),
                        if (sponsor)
                          SizedBox(
                            width: double.infinity,
                            child: FilledButton.icon(
                                onPressed: () => setState(() => sponsor = false),
                                icon: const Icon(Icons.arrow_forward_rounded),
                                label: Text(tr('Kartlara devam et'))),
                          )
                        else if (!flipped)
                          SizedBox(
                            width: double.infinity,
                            child: FilledButton(onPressed: () => setState(() => flipped = true), child: Text(tr('Cevabı göster'))),
                          )
                        else
                          Row(children: [
                            Expanded(child: OutlinedButton.icon(onPressed: () => _next(false), icon: const Icon(Icons.replay_rounded), label: Text(tr('Tekrar et')))),
                            const SizedBox(width: 12),
                            Expanded(child: FilledButton.icon(onPressed: () => _next(true), icon: const Icon(Icons.check_rounded), label: Text(tr('Biliyorum')))),
                          ]),
                      ]),
                    ),
                  ),
                ),
    );
  }
}

class _HapKarti extends StatelessWidget {
  final Hap hap;
  final String konu;
  final bool flipped;
  final VoidCallback onTap;
  const _HapKarti({super.key, required this.hap, required this.konu, required this.flipped, required this.onTap});

  @override
  Widget build(BuildContext context) {
    KartYuzu yuz(bool arka) => KartYuzu(
          arkaYuz: arka,
          on: hap.front,
          arka: hap.back,
          simge: hap.madde ? Icons.gavel_rounded : Icons.bolt_rounded,
          baslik: konu,
          etiket: hap.madde ? tr('RESMÎ METİN') : (hap.hot ? tr('SINAVDA ÇIKAR') : null),
          ipucu: arka ? '' : tr('Çevirmek için dokun'),
        );
    return GestureDetector(
      // Kart dönerken de dokunuş kaçmaz.
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: FlipCard(acik: flipped, on: yuz(false), arka: yuz(true)),
    );
  }
}
