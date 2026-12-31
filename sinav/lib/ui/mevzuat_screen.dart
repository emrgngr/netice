import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/content.dart';
import '../core/mevzuat_degisiklik.dart';
import '../core/mevzuat_kaynak.dart';
import '../core/updates.dart';
import '../l10n/l10n.dart';
import 'mevzuat_degisiklik_screen.dart';
import 'theme.dart';
import 'widgets.dart';

String _tarih(DateTime d) => '${d.day.toString().padLeft(2, '0')}.${d.month.toString().padLeft(2, '0')}.${d.year}';

Future<void> openKanun(Kanun k) => launchUrl(k.url, mode: LaunchMode.externalApplication);

/// Güncel mevzuat: uygulamanın dayandığı kanunlar, mevzuat.gov.tr'deki resmî
/// metne bağlantı, son denetim tarihi ve yakında değişenler için rozet.
class MevzuatScreen extends StatefulWidget {
  /// Verilirse yalnız bu konuyla ilgili kanunlar üstte gösterilir.
  final String? topicId;
  const MevzuatScreen({super.key, this.topicId});

  static void open(BuildContext context, {String? topicId}) =>
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => MevzuatScreen(topicId: topicId)));

  @override
  State<MevzuatScreen> createState() => _MevzuatScreenState();
}

class _MevzuatScreenState extends State<MevzuatScreen> {
  @override
  void initState() {
    super.initState();
    MevzuatIzleme.instance.load();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final ilgili = widget.topicId == null ? const <Kanun>[] : kanunlarOf(widget.topicId!);
    final digerleri = [for (final k in kanunlar) if (!ilgili.contains(k)) k];
    return Scaffold(
      appBar: AppBar(title: FitText(tr('Güncel mevzuat'), maxLines: 2)),
      body: ListenableBuilder(
        listenable: MevzuatIzleme.instance,
        builder: (context, _) {
          final iz = MevzuatIzleme.instance;
          final son = iz.sonKontrol;
          return PageBody(children: [
            SCard(
              color: c.btn,
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Icon(Icons.gavel_rounded, color: Colors.white, size: 32),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(tr('Resmî metin: mevzuat.gov.tr'), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 17)),
                    const SizedBox(height: 4),
                    Text(
                      tr('Kanunların her zaman güncel hâli Cumhurbaşkanlığı Mevzuat Bilgi Sistemi\'ndedir. Değişiklikleri her hafta denetliyoruz; değişen kanunlarla ilgili soruları gözden geçiriyoruz.'),
                      style: TextStyle(color: Colors.white.withValues(alpha: .92), height: 1.35, fontSize: 13.5),
                    ),
                    if (son != null) ...[
                      const SizedBox(height: 8),
                      Text(tr('Son kontrol: {0}', [_tarih(son)]), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 13)),
                    ],
                  ]),
                ),
              ]),
            ),
            if (ilgili.isNotEmpty) ...[
              SectionTitle(tr('Bu konuyla ilgili')),
              for (final k in ilgili) _KanunCard(k: k),
              SectionTitle(tr('Diğer mevzuat')),
            ] else
              const SizedBox(height: 14),
            for (final k in digerleri) _KanunCard(k: k),
          ]);
        },
      ),
    );
  }
}

class _KanunCard extends StatelessWidget {
  final Kanun k;
  const _KanunCard({required this.k});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final d = MevzuatIzleme.instance.of(k.id);
    final degisti = d != null && d.yeniDegisti(DateTime.now());
    final konular = [for (final id in k.konular) if (Content.topic(id) case final t?) t.title];
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: SCard(
        padding: const EdgeInsets.all(14),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(k.ad, style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15.5, color: c.ink)),
                const SizedBox(height: 2),
                Text(
                  [
                    if (k.tur == 1) tr('Kanun no: {0}', [k.no]) else tr(k.turAdi),
                    if (k.rg != null && DateTime.tryParse(k.rg!) != null) tr('Resmî Gazete: {0}', [_tarih(DateTime.parse(k.rg!))]),
                    if (k.metinGunu != null) tr('Resmî metne göre güncellendi: {0}', [_tarih(k.metinGunu!)]),
                  ].join(' · '),
                  style: TextStyle(color: c.sub, fontSize: 12.5),
                ),
              ]),
            ),
            if (degisti) ...[
              const SizedBox(width: 8),
              Pill(tr('Değişti'), icon: Icons.update_rounded, bg: c.btn, fg: Colors.white),
            ],
          ]),
          if (konular.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(konular.join(' · '), style: TextStyle(color: c.sub, fontSize: 12.5, height: 1.3)),
          ],
          if (d != null) ...[
            const SizedBox(height: 6),
            Text(
              [
                if (d.sonKontrol case final t?) tr('Son kontrol: {0}', [_tarih(t)]),
                if (degisti && d.sonDegisim != null) tr('Değişiklik: {0}', [_tarih(d.sonDegisim!)]),
                if (!d.urlOk) tr('Son denetimde sayfa açılamadı'),
              ].join(' · '),
              style: TextStyle(color: d.urlOk ? c.mute : c.warn, fontSize: 12),
            ),
          ],
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerLeft,
            child: FilledButton.icon(
              style: FilledButton.styleFrom(minimumSize: const Size(48, 40)),
              onPressed: () => openKanun(k),
              icon: const Icon(Icons.open_in_new_rounded, size: 18),
              label: Text(tr('mevzuat.gov.tr\'de aç')),
            ),
          ),
        ]),
      ),
    );
  }
}

/// Konu ekranında küçük "Resmî metin: mevzuat.gov.tr" bağlantısı. Konuyla
/// ilgili kanun yoksa yer kaplamaz. Tek kanun varsa doğrudan açar.
class MevzuatLinkChip extends StatelessWidget {
  final String topicId;
  const MevzuatLinkChip({super.key, required this.topicId});

  @override
  Widget build(BuildContext context) {
    final ks = kanunlarOf(topicId);
    if (ks.isEmpty) return const SizedBox.shrink();
    final c = context.c;
    return ActionChip(
      avatar: Icon(Icons.gavel_rounded, size: 16, color: c.em),
      label: Text(
        ks.length == 1 ? '${tr('Resmî metin: mevzuat.gov.tr')} · ${ks.first.kisa}' : tr('Resmî metin: mevzuat.gov.tr'),
        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: c.dark ? Colors.white : c.em),
      ),
      backgroundColor: c.emSoft,
      side: BorderSide.none,
      shape: const StadiumBorder(),
      onPressed: () => ks.length == 1 ? openKanun(ks.first) : MevzuatScreen.open(context, topicId: topicId),
    );
  }
}

/// Konunun altında güncellik satırı: "Resmî metne göre güncellendi: tarih",
/// son kontrol; mevzuat sonradan değiştiyse uyarı, uygulamayı güncelleme ve
/// değişikliği okuma düğmeleri.
class KonuGuncellikSatiri extends StatefulWidget {
  final String topicId;
  const KonuGuncellikSatiri({super.key, required this.topicId});

  @override
  State<KonuGuncellikSatiri> createState() => _KonuGuncellikSatiriState();
}

class _KonuGuncellikSatiriState extends State<KonuGuncellikSatiri> {
  @override
  void initState() {
    super.initState();
    MevzuatIzleme.instance.load();
    DegisiklikService.instance.load();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return ListenableBuilder(
      listenable: Listenable.merge([MevzuatIzleme.instance, DegisiklikService.instance]),
      builder: (context, _) {
        final g = konuGuncellik(widget.topicId, MevzuatIzleme.instance.durum);
        if (g == null) return const SizedBox.shrink();
        final satirlar = <String>[
          if (g.metinTarihi != null) tr('Resmî metne göre güncellendi: {0}', [_tarih(g.metinTarihi!)]),
          if (g.sonKontrol != null) tr('Değişiklik kontrolü: {0} (her hafta)', [_tarih(g.sonKontrol!)]),
        ];
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Icon(Icons.verified_rounded, size: 16, color: c.em),
            const SizedBox(width: 6),
            Expanded(
              child: Text(satirlar.join(' · '),
                  style: TextStyle(fontSize: 12.5, height: 1.3, color: c.ink.withValues(alpha: .75), fontWeight: FontWeight.w600)),
            ),
          ]),
          if (g.guncellenmeli) ...[
            const SizedBox(height: 8),
            _DegistiUyarisi(topicId: widget.topicId, guncellik: g),
          ],
        ]);
      },
    );
  }
}

/// "Bu mevzuat değişti" uyarısı: okura iş yüklemez, güncellemeye ve
/// değişikliğin kendisine götürür.
class _DegistiUyarisi extends StatelessWidget {
  final String topicId;
  final KonuGuncellik guncellik;
  const _DegistiUyarisi({required this.topicId, required this.guncellik});

  static const _zemin = Color(0xFFB45309);

  @override
  Widget build(BuildContext context) {
    final kanunlar = guncellik.degisenler;
    final kanun = kanunlar.first;
    final degisiklik = DegisiklikService.instance.konununSonu(topicId, kanun.metinGunu!);
    const kalin = TextStyle(fontWeight: FontWeight.w700);
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: _zemin, borderRadius: BorderRadius.circular(14)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Icon(Icons.update_rounded, color: Colors.white, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              tr('{0} değişti. Güncel içerik yeni sürümle gelir.', [kanunlar.map((k) => k.ad).join(', ')]),
              style: const TextStyle(color: Colors.white, fontSize: 13, height: 1.35, fontWeight: FontWeight.w600),
            ),
          ),
        ]),
        const SizedBox(height: 10),
        Wrap(spacing: 8, runSpacing: 8, children: [
          FilledButton.icon(
            style: FilledButton.styleFrom(
                backgroundColor: Colors.white, foregroundColor: _zemin, minimumSize: const Size(48, 44), shape: const StadiumBorder()),
            onPressed: UpdateService.instance.startUpdate,
            icon: const Icon(Icons.system_update_rounded, size: 18),
            label: Text(tr('Uygulamayı güncelle'), style: kalin),
          ),
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
                backgroundColor: Colors.transparent,
                side: const BorderSide(color: Colors.white),
                minimumSize: const Size(48, 44),
                shape: const StadiumBorder()),
            onPressed: () => degisiklik == null ? openKanun(kanun) : MevzuatDegisiklikEkrani.open(context, degisiklik),
            icon: Icon(degisiklik == null ? Icons.open_in_new_rounded : Icons.article_outlined, size: 18),
            label: Text(degisiklik == null ? tr('Resmî metni aç') : tr('Değişikliği oku'), style: kalin),
          ),
        ]),
      ]),
    );
  }
}
