import 'package:material_ui/material_ui.dart';

import '../core/content.dart';
import '../core/pro_sinir.dart';
import '../core/progress.dart';
import '../core/sinav_denemesi.dart';
import '../core/sinav_mevzuat.dart';
import '../l10n/l10n.dart';
import 'guide_screens.dart';
import 'pdf_export_sheet.dart';
import 'pro_kilit.dart';
import 'quiz_screen.dart';
import 'scope.dart';
import 'theme.dart';
import 'widgets.dart';

/// Deneme sekmesindeki bölüm: gerçek sınav düzeninde hazır denemeler ve resmî
/// kitapçık bağlantıları. Dağılımı bilinmeyen sınavda yer kaplamaz.
class GecmisDuzenBolumu extends StatelessWidget {
  final String examId;
  const GecmisDuzenBolumu({super.key, required this.examId});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final takimlar = DenemeTakimi.of(examId);
    final kitapcik = OfficialPapersCard.links.any((l) => l.matches(examId));
    if (takimlar.isEmpty && !kitapcik) return const SizedBox.shrink();
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      SectionTitle(tr('Geçmiş sınav düzeninde denemeler')),
      TileGrid(wide: 2, minTile: 220, phone: 1, children: [
        for (final t in takimlar)
          FeatureTile(
            key: ValueKey('takim-${t.tablo.baslik}'),
            icon: Icons.assignment_rounded,
            tint: c.btn,
            title: t.tablo.baslik.isEmpty ? Content.exam(examId).name : tr(t.tablo.baslik),
            text: tr('{0} deneme · {1} soru · {2} dakika', [t.adet, t.soru, t.dakika]),
            onTap: () => DenemeTakimiScreen.open(context, t),
          ),
        if (kitapcik)
          FeatureTile(
            key: const ValueKey('resmi-kitapciklar'),
            icon: Icons.history_edu_rounded,
            tint: c.acc,
            title: tr('Çıkmış sorular: resmî kitapçıklar'),
            text: tr('Soru kitapçığı ve cevap anahtarı resmî sitede açılır'),
            onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const OfficialPapersScreen())),
          ),
      ]),
    ]);
  }
}

class DenemeTakimiScreen extends StatelessWidget {
  final DenemeTakimi takim;
  const DenemeTakimiScreen({super.key, required this.takim});

  static Future<void> open(BuildContext context, DenemeTakimi t) =>
      Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => DenemeTakimiScreen(takim: t)));

  String get _ad => takim.tablo.baslik.isEmpty ? Content.exam(takim.examId).name : tr(takim.tablo.baslik);
  String _baslik(int no) => '$_ad · ${tr('{0}. deneme', [no])}';

  Future<void> _coz(BuildContext context, int no) async {
    if (!await proHakVar(context, Kota.deneme) || !context.mounted) return;
    final p = ProgressScope.read(context);
    await Navigator.of(context).push(MaterialPageRoute<void>(
      builder: (_) => QuizScreen(
        title: _baslik(no),
        examId: takim.examId,
        questions: takim.sorular(no),
        mode: QuizMode.exam,
        timeLimit: takim.dakika * 60,
        onResult: (r) {
          ProSinir.instance.kullan(Kota.deneme);
          p.denemeBitti(takim.anahtar(no), r.percent);
        },
      ),
    ));
  }

  Future<void> _sec(BuildContext context, int no) => showModalBottomSheet<void>(
        context: context,
        showDragHandle: true,
        isScrollControlled: true,
        backgroundColor: context.c.card,
        builder: (ctx) {
          final c = ctx.c;
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Text(_baslik(no), style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800, color: c.ink, height: 1.3)),
                const SizedBox(height: 6),
                Text(tr('{0} soru · {1} dakika', [takim.soru, takim.dakika]), style: TextStyle(color: c.sub)),
                const SizedBox(height: 16),
                FilledButton.icon(
                  key: const ValueKey('takim-baslat'),
                  onPressed: () {
                    Navigator.of(ctx).pop();
                    _coz(context, no);
                  },
                  icon: const Icon(Icons.play_arrow_rounded),
                  label: Text(tr('Denemeyi başlat')),
                ),
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  onPressed: () {
                    Navigator.of(ctx).pop();
                    PdfExport.questions(context, _baslik(no), takim.sorular(no), subtitle: tr('{0} soru · {1} dakika', [takim.soru, takim.dakika]));
                  },
                  icon: const Icon(Icons.picture_as_pdf_outlined),
                  label: Text(tr('Kâğıda bas: PDF deneme kitapçığı')),
                ),
              ]),
            ),
          );
        },
      );

  String _kaynak() {
    final t = takim.tablo;
    if (t.tur == DagilimTuru.yaklasik) return tr('Bölümlerin soru sayısı yaklaşıktır; resmî belgeden doğrulanmadı.');
    if (t.dayanak.isEmpty) return tr('Bölümler ve soru sayıları resmî sınav kılavuzundan alındı.');
    return tr('Bölümler ve soru sayıları: {0}.', [t.dayanak]);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final p = ProgressScope.of(context);
    return Scaffold(
      appBar: AppBar(title: FitText(_ad, maxLines: 2)),
      body: PageBody(max: 900, children: [
        Container(
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(22), gradient: heroGradient(c)),
          padding: const EdgeInsets.all(18),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(tr('{0} soru · {1} dakika', [takim.soru, takim.dakika]), style: const TextStyle(color: Colors.white, fontSize: 23, fontWeight: FontWeight.w800)),
            const SizedBox(height: 8),
            Text(tr('Gerçek sınavın bölümleri ve sırasıyla kurulur. Soruların tamamı bize aittir; bitince çözüm, açıklama ve yanlış defteri çalışır.'),
                style: const TextStyle(color: Colors.white, height: 1.45)),
            const SizedBox(height: 14),
            Wrap(spacing: 8, runSpacing: 8, children: [
              for (final (s, n) in takim.bolumler)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                  decoration: BoxDecoration(color: Colors.white.withValues(alpha: .16), borderRadius: BorderRadius.circular(14)),
                  child: Text('${tr(s.bolum)}: $n', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 13)),
                ),
            ]),
            const SizedBox(height: 14),
            Text([_kaynak(), if (takim.sureTahmini) tr('Süre yaklaşıktır.')].join(' '),
                style: TextStyle(color: Colors.white.withValues(alpha: .9), fontSize: 12.5, height: 1.4)),
          ]),
        ),
        const SizedBox(height: 16),
        TileGrid(phone: 2, wide: 4, minTile: 140, children: [
          for (var no = 1; no <= takim.adet; no++)
            FeatureTile(
              key: ValueKey('deneme-$no'),
              icon: p.denemeler.containsKey(takim.anahtar(no)) ? Icons.check_circle_rounded : Icons.play_circle_fill_rounded,
              tint: p.denemeler.containsKey(takim.anahtar(no)) ? c.good : c.btn,
              title: tr('{0}. deneme', [no]),
              text: switch (p.denemeler[takim.anahtar(no)]) {
                null => tr('Henüz çözmedin'),
                final double y => tr('En iyi sonucun: %{0}', [y.round()]),
              },
              onTap: () => _sec(context, no),
            ),
        ]),
      ]),
    );
  }
}
