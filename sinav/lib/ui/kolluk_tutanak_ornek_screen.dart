// Tutanakların kurgusal, doldurulmuş örnekleri: okumak, öğrenmek, forma aktarmak.
import 'package:material_ui/material_ui.dart';

import '../core/kolluk_tutanak.dart';
import '../core/kolluk_tutanak_ornek.dart';
import '../l10n/l10n.dart';
import 'kolluk_tutanak_cikti.dart';
import 'theme.dart';
import 'widgets.dart';

/// Tutanak ekranındaki "Örnek tutanaklar" kartı. Bir örnek forma aktarılmak
/// istenirse [onAktar] o örneğin değerleriyle çağrılır.
class KollukOrnekTutanaklarKarti extends StatelessWidget {
  final KollukTutanakSablon t;
  final ValueChanged<Map<String, String>> onAktar;
  const KollukOrnekTutanaklarKarti({super.key, required this.t, required this.onAktar});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return FutureBuilder<Map<String, List<KollukTutanakOrnek>>>(
      future: kollukTutanakOrnekleri(),
      initialData: kollukTutanakOrnekleriHazir,
      builder: (context, s) {
        final liste = s.data?[t.id] ?? const <KollukTutanakOrnek>[];
        if (liste.isEmpty) return const SizedBox.shrink();
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: SCard(
            key: const ValueKey('tutanak-ornekler'),
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 8),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Icon(Icons.menu_book_rounded, color: c.accInk, size: 20),
                const SizedBox(width: 8),
                Expanded(child: Text(tr('Örnek tutanaklar ({0})', [liste.length]), style: TextStyle(color: c.ink, fontWeight: FontWeight.w900))),
              ]),
              const SizedBox(height: 2),
              Text(tr('Kurgusal olaylarla doldurulmuş örnekler: oku, nasıl yazıldığını gör, istersen forma aktar.'),
                  style: TextStyle(color: c.sub, fontSize: 12.5, height: 1.35)),
              const SizedBox(height: 6),
              for (final (i, o) in liste.indexed)
                InkWell(
                  key: ValueKey('tutanak-ornek-$i'),
                  borderRadius: BorderRadius.circular(10),
                  onTap: () async {
                    final v = await Navigator.of(context).push<Map<String, String>>(
                      MaterialPageRoute(builder: (_) => KollukTutanakOrnekEkrani(t: t, ornekler: liste, ilk: i)),
                    );
                    if (v != null) onAktar(v);
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(children: [
                      CircleAvatar(radius: 13, backgroundColor: c.accSoft, child: Text('${i + 1}', style: TextStyle(color: c.accInk, fontWeight: FontWeight.w900, fontSize: 12.5))),
                      const SizedBox(width: 10),
                      Expanded(child: Text(o.baslik, style: TextStyle(color: c.ink, fontWeight: FontWeight.w700, height: 1.3))),
                      Icon(Icons.chevron_right_rounded, color: c.sub),
                    ]),
                  ),
                ),
            ]),
          ),
        );
      },
    );
  }
}

/// Bir örneği resmî kâğıt görünümünde gösterir; ders notu, Word/PDF çıktısı
/// ve "forma aktar" düğmesiyle. Forma aktarılırsa değerlerle kapanır.
class KollukTutanakOrnekEkrani extends StatefulWidget {
  final KollukTutanakSablon t;
  final List<KollukTutanakOrnek> ornekler;
  final int ilk;
  const KollukTutanakOrnekEkrani({super.key, required this.t, required this.ornekler, this.ilk = 0});

  @override
  State<KollukTutanakOrnekEkrani> createState() => _KollukTutanakOrnekEkraniState();
}

class _KollukTutanakOrnekEkraniState extends State<KollukTutanakOrnekEkrani> {
  late int i = widget.ilk;

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final t = widget.t;
    final o = widget.ornekler[i];
    final v = o.sablonaGore(t);
    final metin = t.metin(v, birim: o.birim);
    return Scaffold(
      appBar: AppBar(title: FitText(t.ad, maxLines: 2), actions: [
        IconButton(
          key: const ValueKey('ornek-cikti'),
          tooltip: tr('Çıktı al ve paylaş (Word, PDF)'),
          onPressed: () => tutanakCiktiAl(context, o.belge(t), metin),
          icon: const Icon(Icons.ios_share_rounded),
        ),
      ]),
      body: PageBody(max: 900, children: [
        if (widget.ornekler.length > 1)
          Wrap(spacing: 8, runSpacing: 8, children: [
            for (final (j, _) in widget.ornekler.indexed)
              ChoiceChip(
                key: ValueKey('ornek-sec-$j'),
                label: Text(tr('Örnek {0}', [j + 1])),
                selected: i == j,
                onSelected: (_) => setState(() => i = j),
              ),
          ]),
        const SizedBox(height: 12),
        Text(o.baslik, style: TextStyle(color: c.ink, fontWeight: FontWeight.w900, fontSize: 18, height: 1.3)),
        const SizedBox(height: 8),
        SCard(
          color: c.accSoft,
          padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(Icons.info_outline_rounded, color: c.accInk, size: 20),
            const SizedBox(width: 8),
            Expanded(
              child: Text(tr('Kurgusal örnektir: kişiler, kurumlar, numaralar ve olaylar gerçek değildir. Eğitim amaçlıdır.'),
                  style: TextStyle(color: c.ink, fontSize: 12.5, height: 1.35, fontWeight: FontWeight.w600)),
            ),
          ]),
        ),
        if (o.olay.isNotEmpty) ...[
          const SizedBox(height: 10),
          SCard(
            key: const ValueKey('ornek-olay'),
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Icon(Icons.auto_stories_rounded, color: c.accInk, size: 22),
              const SizedBox(width: 10),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(tr('Olay: ne oldu?'), style: TextStyle(color: c.ink, fontWeight: FontWeight.w900)),
                  const SizedBox(height: 4),
                  Text(o.olay, style: TextStyle(color: c.ink, fontSize: 14, height: 1.5)),
                ]),
              ),
            ]),
          ),
        ],
        if (o.not.isNotEmpty) ...[
          const SizedBox(height: 10),
          SCard(
            key: const ValueKey('ornek-ders-notu'),
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Icon(Icons.lightbulb_outline_rounded, color: c.accInk, size: 22),
              const SizedBox(width: 10),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(tr('Ders notu: neden böyle yazıldı?'), style: TextStyle(color: c.ink, fontWeight: FontWeight.w900)),
                  const SizedBox(height: 4),
                  Text(o.not, style: TextStyle(color: c.ink, fontSize: 13.5, height: 1.45)),
                ]),
              ),
            ]),
          ),
        ],
        const SizedBox(height: 12),
        Row(children: [
          Expanded(
            child: FilledButton.icon(
              key: const ValueKey('ornek-aktar'),
              style: FilledButton.styleFrom(backgroundColor: c.btn, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 13)),
              onPressed: () => Navigator.of(context).pop(v),
              icon: const Icon(Icons.edit_note_rounded),
              label: Text(tr('Bu örnekle formu doldur'), style: const TextStyle(fontWeight: FontWeight.w800)),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: OutlinedButton.icon(
              key: const ValueKey('ornek-cikti-alt'),
              style: OutlinedButton.styleFrom(foregroundColor: c.accInk, padding: const EdgeInsets.symmetric(vertical: 13)),
              onPressed: () => tutanakCiktiAl(context, o.belge(t), metin),
              icon: const Icon(Icons.description_rounded),
              label: Text(tr('Word / PDF'), style: const TextStyle(fontWeight: FontWeight.w800)),
            ),
          ),
        ]),
        SectionTitle(tr('Tutanak')),
        Container(
          key: const ValueKey('ornek-kagit'),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8), border: Border.all(color: c.line)),
          child: SelectableText(metin, style: const TextStyle(color: Color(0xFF111111), height: 1.5, fontSize: 13.5, fontFamily: 'PTSerif')),
        ),
      ]),
    );
  }
}
