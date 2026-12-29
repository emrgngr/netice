import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/mevzuat_degisiklik.dart';
import '../l10n/l10n.dart';
import 'kolluk_kutuphane_screen.dart';
import 'scope.dart';
import 'theme.dart';
import 'widgets.dart';

/// Mevzuat değişiklikleri: kullanıcının sınavını ya da görevini ilgilendiren
/// bütün değişiklikler, yeniden eskiye.
class MevzuatDegisiklikListesi extends StatelessWidget {
  const MevzuatDegisiklikListesi({super.key});

  static Future<void> open(BuildContext context) =>
      Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const MevzuatDegisiklikListesi()));

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: FitText(tr('Mevzuat değişiklikleri'), maxLines: 1)),
        body: ListenableBuilder(
          listenable: DegisiklikService.instance,
          builder: (context, _) {
            final c = context.c;
            final p = ProgressScope.of(context);
            final list = DegisiklikService.instance.ilgililer(p);
            return PageBody(max: 860, children: [
              const MevzuatBildirimAnahtari(),
              const SizedBox(height: 14),
              if (list.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 48),
                  child: Text(tr('Konularını ilgilendiren bir değişiklik yok. Olduğunda burada görürsün.'), textAlign: TextAlign.center, style: TextStyle(color: c.sub, height: 1.45)),
                ),
              for (final d in list)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Material(
                    color: c.card,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20), side: BorderSide(color: c.line)),
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      key: ValueKey('degisiklik-${d.id}'),
                      onTap: () => MevzuatDegisiklikEkrani.open(context, d),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          GlossyIcon(Icons.gavel_rounded, color: c.btn),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                              Wrap(spacing: 6, runSpacing: 6, children: [
                                if (!p.mevzuatSeen.contains(d.id)) Pill(tr('Yeni'), bg: c.btn, fg: Colors.white),
                                if (d.tarih != null) Pill(fmtDate(d.tarih!)),
                                Pill(tr('{0} madde', [d.maddeler.length])),
                              ]),
                              const SizedBox(height: 8),
                              Text(d.baslik, style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16, height: 1.3, color: c.ink)),
                              const SizedBox(height: 4),
                              Text(d.kisa, style: TextStyle(color: c.sub, fontSize: 13.5, height: 1.4)),
                            ]),
                          ),
                        ]),
                      ),
                    ),
                  ),
                ),
            ]);
          },
        ),
      );
}

/// Bir değişikliğin okunduğu sayfa: ne değişti, önce nasıldı, şimdi nasıl,
/// maddenin güncel metni ve resmî kaynağı.
class MevzuatDegisiklikEkrani extends StatelessWidget {
  final MevzuatDegisikligi d;
  const MevzuatDegisiklikEkrani({super.key, required this.d});

  static Future<void> open(BuildContext context, MevzuatDegisikligi d) {
    ProgressScope.read(context).markMevzuatSeen(d.id);
    return Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => MevzuatDegisiklikEkrani(d: d)));
  }

  /// Telefon bildirimindeki hedef: kimlik boşsa ya da listede yoksa liste açılır.
  static Future<void> openId(BuildContext context, String id) async {
    final s = DegisiklikService.instance;
    await s.load();
    if (id.isNotEmpty && s.bul(id) == null) await s.yenile();
    if (!context.mounted) return;
    final d = s.bul(id);
    await (d == null ? MevzuatDegisiklikListesi.open(context) : open(context, d));
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Scaffold(
      appBar: AppBar(title: FitText(tr('Mevzuat değişikliği'), maxLines: 1)),
      body: PageBody(max: 860, children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [c.hero1, c.hero2]),
          ),
          padding: const EdgeInsets.all(18),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text([if (d.kanun.isNotEmpty) d.kanun, if (d.yururluk != null) tr('Yürürlük: {0}', [fmtDate(d.yururluk!)]) else if (d.tespit != null) tr('Resmî metinde görüldü: {0}', [fmtDate(d.tespit!)])].join(' · '),
                style: TextStyle(color: Colors.white.withValues(alpha: .9), fontSize: 13, fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Text(d.baslik, style: const TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.w800, height: 1.25)),
            if (d.ozet.isNotEmpty) ...[
              const SizedBox(height: 10),
              Text(d.ozet, style: const TextStyle(color: Colors.white, fontSize: 14.5, height: 1.5)),
            ],
          ]),
        ),
        SectionTitle(tr('Neler değişti?')),
        for (final m in d.maddeler) Padding(padding: const EdgeInsets.only(bottom: 12), child: _MaddeKarti(m)),
        if (d.kaynak.isNotEmpty)
          OutlinedButton.icon(
            onPressed: () => launchUrl(Uri.parse(d.kaynak), mode: LaunchMode.externalApplication),
            icon: const Icon(Icons.open_in_new_rounded),
            label: Text(tr('Resmî metni aç')),
          ),
        const SizedBox(height: 12),
        const MevzuatBildirimAnahtari(),
      ]),
    );
  }
}

class _MaddeKarti extends StatelessWidget {
  final DegisenMadde m;
  const _MaddeKarti(this.m);

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    Widget bolum(String ad, String metin, IconData simge, {required bool yeni}) => Container(
          width: double.infinity,
          margin: const EdgeInsets.only(top: 10),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: yeni ? c.accSoft : c.bg,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: yeni ? c.accInk.withValues(alpha: .35) : c.line),
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Icon(simge, size: 17, color: yeni ? c.accInk : c.sub),
              const SizedBox(width: 6),
              Expanded(child: Text(ad, style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w800, color: yeni ? c.accInk : c.sub))),
            ]),
            const SizedBox(height: 5),
            Text(metin, style: TextStyle(color: yeni ? c.ink : c.sub, fontSize: 14.5, height: 1.5)),
          ]),
        );
    return Container(
      decoration: BoxDecoration(color: c.card, borderRadius: BorderRadius.circular(20), border: Border.all(color: c.line)),
      padding: const EdgeInsets.all(16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        if (m.konu.isNotEmpty) Text(m.konu, style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: c.ink)),
        const SizedBox(height: 2),
        Text(m.ad, style: TextStyle(color: c.sub, fontSize: 13, fontWeight: FontWeight.w600)),
        if (m.eski.isNotEmpty) bolum(tr('Önce'), m.eski, Icons.history_rounded, yeni: false),
        bolum(tr('Şimdi'), m.yeni, Icons.check_circle_rounded, yeni: true),
        if (m.kanun.isNotEmpty) ...[
          const SizedBox(height: 10),
          FilledButton.icon(
            key: ValueKey('maddeyi-oku-${m.ad}-${m.konu}'),
            onPressed: () => KollukMevzuatScreen.openId(context, m.kanun, maddeNo: m.no.isEmpty ? null : m.no, tur: m.tur, guncel: true),
            icon: const Icon(Icons.menu_book_rounded, size: 18),
            label: Text(tr('Maddenin tamamını oku')),
          ),
        ],
      ]),
    );
  }
}

/// Bildirim izninin ve "haber ver" ayarının ortak durumu. Telefonun
/// ayarlarından dönünce izin yeniden okunur.
mixin _BildirimDurumu<T extends StatefulWidget> on State<T> {
  bool? izin;
  late final AppLifecycleListener _dinle;

  @override
  void initState() {
    super.initState();
    _dinle = AppLifecycleListener(onResume: _oku);
    _oku();
  }

  @override
  void dispose() {
    _dinle.dispose();
    super.dispose();
  }

  void _oku() => MevzuatBildirim.izinli().then((v) {
        if (mounted && v != izin) setState(() => izin = v);
      });

  Future<void> degis(bool v) async {
    final p = ProgressScope.read(context);
    final m = ScaffoldMessenger.of(context);
    if (!v) {
      p.setMevzuatBildirim(false);
      await MevzuatBildirim.guncelle(p);
      return;
    }
    final oldu = await MevzuatBildirim.izinIste(p);
    if (!mounted) return;
    setState(() => izin = oldu);
    if (oldu) return;
    m.showSnackBar(SnackBar(
      content: Text(tr('Bildirim izni kapalı. Telefonunun ayarlarından bu uygulama için bildirimleri aç.')),
      action: SnackBarAction(label: tr('Ayarları aç'), onPressed: MevzuatBildirim.ayarAc),
    ));
  }
}

/// Telefon bildirimi açık mı? İzin yoksa tek dokunuşla istenir. Telefon dışında
/// (bilgisayar) anahtar yer kaplamaz: orada kart ana sayfada çıkar. Altında hangi
/// değişikliklerin gösterileceği seçilir.
class MevzuatBildirimAnahtari extends StatefulWidget {
  const MevzuatBildirimAnahtari({super.key});

  @override
  State<MevzuatBildirimAnahtari> createState() => _MevzuatBildirimAnahtariState();
}

class _MevzuatBildirimAnahtariState extends State<MevzuatBildirimAnahtari> with _BildirimDurumu {
  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final p = ProgressScope.of(context);
    return Material(
      color: c.card,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20), side: BorderSide(color: c.line)),
      clipBehavior: Clip.antiAlias,
      child: Column(children: [
        if (izin != null)
          SwitchListTile(
            key: const ValueKey('mevzuat-bildirim'),
            value: izin! && p.mevzuatBildirim,
            onChanged: degis,
            secondary: Icon(Icons.notifications_active_rounded, color: c.accInk),
            title: Text(tr('Mevzuat değişince haber ver'), style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
            subtitle: Text(tr('Resmî metinler her gün denetlenir. Değişiklik olunca kısa bir bildirim gelir.'), style: TextStyle(color: c.sub, height: 1.35)),
          ),
        RadioGroup<bool>(
          groupValue: p.mevzuatHepsi,
          onChanged: (v) {
            p.setMevzuatHepsi(v ?? p.mevzuatHepsi);
            MevzuatBildirim.guncelle(p);
          },
          child: Column(children: [
            for (final (v, ad) in [(true, tr('Bütün mevzuat')), (false, tr('Yalnız benim konularım'))])
              RadioListTile<bool>(
                key: ValueKey('mevzuat-hepsi-$v'),
                value: v,
                dense: true,
                title: Text(ad, style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w600, color: c.ink)),
              ),
          ]),
        ),
      ]),
    );
  }
}

/// Profil: bildirimler kapalıysa ne işe yaradığını anlatan kart ve "Bildirimleri
/// aç" düğmesi; açıksa tek satır. Telefon dışında görünmez.
class BildirimleriAcKarti extends StatefulWidget {
  const BildirimleriAcKarti({super.key});

  @override
  State<BildirimleriAcKarti> createState() => _BildirimleriAcKartiState();
}

class _BildirimleriAcKartiState extends State<BildirimleriAcKarti> with _BildirimDurumu {
  @override
  Widget build(BuildContext context) {
    if (izin == null) return const SizedBox.shrink();
    final c = context.c;
    final p = ProgressScope.of(context);
    if (izin! && p.mevzuatBildirim) {
      return Padding(
        padding: const EdgeInsets.only(top: 12),
        child: SCard(
          onTap: () => MevzuatDegisiklikListesi.open(context),
          child: Row(children: [
            Icon(Icons.notifications_active_rounded, color: c.accInk),
            const SizedBox(width: 12),
            Expanded(child: Text(tr('Bildirimler açık: mevzuat değişince haberin olur.'), style: TextStyle(color: c.ink, fontWeight: FontWeight.w700, height: 1.35))),
            Icon(Icons.chevron_right_rounded, color: c.sub),
          ]),
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Container(
        key: const ValueKey('bildirimleri-ac-karti'),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [c.hero1, c.hero2]),
        ),
        padding: const EdgeInsets.all(18),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            const Icon(Icons.notifications_off_rounded, color: Colors.white, size: 26),
            const SizedBox(width: 12),
            Expanded(child: Text(tr('Bildirimler kapalı'), style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w800))),
          ]),
          const SizedBox(height: 8),
          Text(tr('Bir kanun ya da yönetmelik değiştiğinde haberin olsun. Bildirimleri açarsan değişikliği kısa sürede öğrenir, önceki ve yeni hâlini okursun.'),
              style: const TextStyle(color: Colors.white, fontSize: 14.5, height: 1.45)),
          const SizedBox(height: 14),
          FilledButton.icon(
            key: const ValueKey('bildirimleri-ac'),
            style: FilledButton.styleFrom(backgroundColor: Colors.white, foregroundColor: c.hero2),
            onPressed: () => degis(true),
            icon: const Icon(Icons.notifications_active_rounded, size: 18),
            label: Text(tr('Bildirimleri aç'), style: const TextStyle(fontWeight: FontWeight.w800)),
          ),
        ]),
      ),
    );
  }
}
