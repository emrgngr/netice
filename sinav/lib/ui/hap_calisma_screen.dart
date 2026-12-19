import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../ads/ad_slot.dart';
import '../ads/ads.dart';
import '../core/content.dart';
import '../core/flavor.dart';
import '../core/hap_calisma.dart';
import '../core/models.dart';
import '../core/progress.dart';
import '../l10n/l10n.dart';
import 'pdf_export_sheet.dart';
import 'scope.dart';
import 'theme.dart';
import 'widgets.dart';
import 'word_games_screen.dart' show Speaker;

void _push(BuildContext context, Widget w) => Navigator.of(context).push(MaterialPageRoute(builder: (_) => w));

/// Hap kart çalışması: bugünün kartları (aralıklı tekrar + her gün yeni
/// kartlar), Keşfet akışı, hızlı tur, bilmediklerim, ders ders çalışma,
/// kutular, 7 günlük tekrar tahmini ve bütün ayarlar.
class HapCalismaScreen extends StatefulWidget {
  const HapCalismaScreen({super.key});

  static void open(BuildContext context) => _push(context, const HapCalismaScreen());

  @override
  State<HapCalismaScreen> createState() => _HapCalismaScreenState();
}

class _HapCalismaScreenState extends State<HapCalismaScreen> {
  Future<void> _basla(BuildContext context, String baslik, List<CalismaKarti> deste, {bool sonsuz = false}) async {
    await Navigator.of(context).push(MaterialPageRoute(builder: (_) => KartOturumuScreen(baslik: baslik, deste: deste, sonsuz: sonsuz)));
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final c = context.c;
    final a = p.hapCalisma;
    final havuz = HapDeste.havuz(p);
    final bugun = HapDeste.bugun(p);
    final vadeli = HapDeste.vadesiGelenler(p, havuz).length;
    final yeni = bugun.length - math.min(vadeli, bugun.length);
    final dagilim = HapDeste.dagilim(p, havuz);
    final ogrenilen = dagilim.skip(2).fold<int>(0, (x, y) => x + y);
    final usta = dagilim[5] + dagilim[6];
    final tahmin = HapDeste.tahmin(p, havuz);
    final bilmedigim = dagilim[1];
    final sikler = [for (final k in havuz) if (k.sik) k];

    return Scaffold(
      appBar: AppBar(title: Text(tr('Hap kart çalışması')), actions: [
        if (havuz.isNotEmpty)
          IconButton(
            tooltip: tr('PDF olarak al / paylaş'),
            onPressed: () => PdfExport.haps(context, tr('Bugünün kartları'), [for (final k in (bugun.isEmpty ? havuz.take(60) : bugun)) k.hap]),
            icon: const Icon(Icons.picture_as_pdf_outlined),
          ),
        const SizedBox(width: 4),
      ]),
      bottomNavigationBar: const AdBannerBar(AdPage.hap),
      body: PageBody(max: 1100, children: [
        // Bugünün kartları
        SCard(
          key: const ValueKey('hap-bugun'),
          gradient: heroGradient(c),
          padding: const EdgeInsets.all(20),
          art: 'term',
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Pill(tr('BUGÜNÜN KARTLARI'), bg: Colors.white.withValues(alpha: .16), fg: Colors.white),
              const Spacer(),
              if (a.seri > 0) Pill('🔥 ${tr('{0} gün', [a.seri])}', bg: Colors.white.withValues(alpha: .16), fg: Colors.white),
            ]),
            const SizedBox(height: 14),
            Text(
              bugun.isEmpty ? tr('Bugünlük bitti!') : tr('{0} kart seni bekliyor', [bugun.length]),
              style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900, height: 1.2),
            ),
            const SizedBox(height: 6),
            Text(
              bugun.isEmpty
                  ? tr('Yarın {0} tekrar kartı ve {1} yeni kart gelecek. İstersen şimdi daha fazla çalış.', [tahmin.length > 1 ? tahmin[1] : 0, a.yeniGunluk])
                  : tr('{0} tekrar · {1} yeni kart · her gün farklı bilgiler', [math.min(vadeli, bugun.length), yeni]),
              style: TextStyle(color: Colors.white.withValues(alpha: .86), height: 1.4),
            ),
            if (a.bugunCalisilan > 0) ...[
              const SizedBox(height: 10),
              Text(tr('Bugün {0} kart çalıştın.', [a.bugunCalisilan]), style: TextStyle(color: Colors.white.withValues(alpha: .86), fontWeight: FontWeight.w700)),
            ],
            const SizedBox(height: 16),
            Wrap(spacing: 10, runSpacing: 10, children: [
              if (bugun.isNotEmpty)
                FilledButton.icon(
                  key: const ValueKey('hap-basla'),
                  onPressed: () => _basla(context, tr('Bugünün kartları'), bugun),
                  icon: const Icon(Icons.play_arrow_rounded),
                  label: Text(tr('Çalışmaya başla')),
                )
              else
                FilledButton.icon(
                  key: const ValueKey('hap-ekstra'),
                  onPressed: havuz.isEmpty ? null : () => _basla(context, tr('Ek kartlar'), HapDeste.bugun(p, ekstra: 10)),
                  icon: const Icon(Icons.add_rounded),
                  label: Text(tr('10 yeni kart daha')),
                ),
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(foregroundColor: Colors.white, side: BorderSide(color: Colors.white.withValues(alpha: .6))),
                onPressed: havuz.isEmpty ? null : () => _basla(context, tr('Keşfet'), HapDeste.kesfet(p, 30), sonsuz: true),
                icon: const Icon(Icons.explore_outlined),
                label: Text(tr('Keşfet')),
              ),
            ]),
          ]),
        ),
        if (havuz.isEmpty) ...[
          const SizedBox(height: 16),
          EmptyState(icon: Icons.medication_outlined, title: tr('Kart bulunamadı'), text: tr('Ayarlardan kart türlerini ya da dersleri değiştir.')),
        ],
        const SizedBox(height: 16),
        TileGrid(phone: 2, wide: 4, minTile: 140, children: [
          _Sayi(icon: Icons.style_outlined, deger: havuz.length, ad: tr('Kart havuzu')),
          _Sayi(icon: Icons.school_outlined, deger: ogrenilen, ad: tr('Öğrenilen')),
          _Sayi(icon: Icons.workspace_premium_outlined, deger: usta, ad: tr('Ustalaşılan')),
          _Sayi(icon: Icons.replay_rounded, deger: bilmedigim, ad: tr('Tekrar listem')),
        ]),
        SectionTitle(tr('Çalışma biçimleri')),
        TileGrid(phone: 2, wide: 3, minTile: 150, children: [
          FeatureTile(
            icon: Icons.event_repeat_rounded,
            title: tr('Günlük çalışma'),
            text: tr('Unutmak üzere olduğun kartlar ve bugünün yeni kartları'),
            trailing: '${bugun.length}',
            onTap: bugun.isEmpty ? null : () => _basla(context, tr('Bugünün kartları'), bugun),
          ),
          FeatureTile(
            key: const ValueKey('hap-kesfet'),
            icon: Icons.explore_outlined,
            title: tr('Keşfet: sonsuz akış'),
            text: tr('Kaydır, her kartta yeni bir bilgi; akış hiç bitmez'),
            onTap: havuz.isEmpty ? null : () => _basla(context, tr('Keşfet'), HapDeste.kesfet(p, 30), sonsuz: true),
          ),
          FeatureTile(
            icon: Icons.bolt_rounded,
            title: tr('Hızlı tur'),
            text: tr('Rastgele 10 kart, 2 dakikada'),
            onTap: havuz.isEmpty ? null : () => _basla(context, tr('Hızlı tur'), HapDeste.kesfet(p, 10)),
          ),
          FeatureTile(
            icon: Icons.replay_rounded,
            title: tr('Tekrar listem'),
            text: tr('"Tekrar et" dediğin kartlar'),
            trailing: '$bilmedigim',
            onTap: bilmedigim == 0 ? null : () => _basla(context, tr('Tekrar listem'), List.of(HapDeste.bilmediklerim(p))..shuffle()),
          ),
          FeatureTile(
            icon: Icons.local_fire_department_outlined,
            title: tr('Sınavda sık çıkanlar'),
            text: tr('Yalnız sık sorulan bilgiler, karışık'),
            trailing: fmtInt(sikler.length),
            onTap: sikler.isEmpty ? null : () => _basla(context, tr('Sınavda sık çıkanlar'), (List.of(sikler)..shuffle()).take(30).toList()),
          ),
          FeatureTile(
            icon: Icons.menu_book_outlined,
            title: tr('Ders ders çalış'),
            text: tr('Bir ders ya da konu seç, kartlarını çalış'),
            onTap: () => _push(context, _DersSec(onSec: (baslik, kartlar) => _basla(context, baslik, kartlar))),
          ),
        ]),
        SectionTitle(tr('Kutular')),
        _Kutular(dagilim: dagilim),
        SectionTitle(tr('Önümüzdeki 7 gün')),
        _Tahmin(tahmin: tahmin),
        SectionTitle(tr('Ayarlar')),
        _Ayarlar(onDegisti: () => setState(() {})),
        const SizedBox(height: 14),
        SCard(
          color: c.accSoft,
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(Icons.info_outline_rounded, color: c.accInk),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                tr('Nasıl çalışır? Bildiğin kart bir üst kutuya çıkar ve daha geç gelir (1, 3, 7, 16, 35, 90 gün). "Tekrar et" dediğin kart 1. kutuya döner, yarın yine gelir. Her gün daha önce görmediğin yeni kartlar o güne özgü bir sırayla gelir; böylece her gün farklı bilgiler öğrenirsin. Kartı sağa kaydır: biliyorum, sola: tekrar et, yukarı: çok kolay.'),
                style: TextStyle(color: c.ink, height: 1.5, fontSize: 13.5),
              ),
            ),
          ]),
        ),
      ]),
    );
  }
}

class _Sayi extends StatelessWidget {
  final IconData icon;
  final int deger;
  final String ad;
  const _Sayi({required this.icon, required this.deger, required this.ad});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return SCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(icon, color: c.accInk, size: 22),
        const SizedBox(height: 8),
        Text(fmtInt(deger), style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: c.ink)),
        Text(ad, style: TextStyle(color: c.sub, fontSize: 12.5, fontWeight: FontWeight.w600)),
      ]),
    );
  }
}

/// Kutu renkleri: yeni (gri) → 6. kutu (zümrüt / altın).
Color _kutuRenk(SinavColors c, int k) => switch (k) {
      0 => c.mute,
      1 => c.bad,
      2 => c.warn,
      3 => c.acc,
      4 => Color.lerp(c.acc, c.em, .5)!,
      5 => c.em,
      _ => SinavColors.gold,
    };

String _kutuAd(int k) => k == 0 ? tr('Yeni') : tr('{0}. kutu', [k]);

class _Kutular extends StatelessWidget {
  final List<int> dagilim;
  const _Kutular({required this.dagilim});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final top = dagilim.fold<int>(0, (a, b) => a + b);
    return SCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: SizedBox(
            height: 14,
            child: Row(children: [
              for (var k = 0; k < dagilim.length; k++)
                if (dagilim[k] > 0) Expanded(flex: math.max(1, (dagilim[k] * 1000 / math.max(1, top)).round()), child: Container(color: _kutuRenk(c, k))),
              if (top == 0) Expanded(child: Container(color: c.line)),
            ]),
          ),
        ),
        const SizedBox(height: 12),
        Wrap(spacing: 14, runSpacing: 8, children: [
          for (var k = 0; k < dagilim.length; k++)
            Row(mainAxisSize: MainAxisSize.min, children: [
              Container(width: 10, height: 10, decoration: BoxDecoration(color: _kutuRenk(c, k), shape: BoxShape.circle)),
              const SizedBox(width: 6),
              Text('${_kutuAd(k)}: ${fmtInt(dagilim[k])}', style: TextStyle(color: c.sub, fontSize: 12.5, fontWeight: FontWeight.w600)),
            ]),
        ]),
      ]),
    );
  }
}

class _Tahmin extends StatelessWidget {
  final List<int> tahmin;
  const _Tahmin({required this.tahmin});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final enCok = tahmin.fold<int>(1, math.max);
    final now = DateTime.now();
    final gunler = [tr('Pzt'), tr('Sal'), tr('Çar'), tr('Per'), tr('Cum'), tr('Cmt'), tr('Paz')];
    return SCard(
      child: SizedBox(
        height: 128,
        child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
          for (var i = 0; i < tahmin.length; i++)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5),
                child: Column(mainAxisAlignment: MainAxisAlignment.end, children: [
                  Text('${tahmin[i]}', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: c.ink)),
                  const SizedBox(height: 4),
                  Container(
                    height: 70 * tahmin[i] / enCok + 3,
                    decoration: BoxDecoration(color: i == 0 ? c.em : c.acc.withValues(alpha: .75), borderRadius: BorderRadius.circular(6)),
                  ),
                  const SizedBox(height: 6),
                  Text(i == 0 ? tr('Bugün') : gunler[now.add(Duration(days: i)).weekday - 1],
                      maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 11.5, color: c.sub, fontWeight: FontWeight.w600)),
                ]),
              ),
            ),
        ]),
      ),
    );
  }
}

class _Ayarlar extends StatelessWidget {
  final VoidCallback onDegisti;
  const _Ayarlar({required this.onDegisti});

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final a = p.hapCalisma;
    final c = context.c;
    void degis(void Function() f) {
      f();
      p.hapAyarDegisti();
      onDegisti();
    }

    Widget baslik(String t) => Padding(
          padding: const EdgeInsets.only(top: 12, bottom: 8),
          child: Text(t, style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
        );

    final kapsamlar = <(String, String)>[
      if (AppFlavor.kolluk) ('gorev', tr('Görevime göre')),
      ('aktif', tr('Seçili sınavım')),
      ('tum', tr('Tüm sınavlarım')),
    ];
    final turler = [KartTur.hap, KartTur.bilgi, KartTur.soru, if (AppFlavor.kolluk) KartTur.terim];
    return SCard(
      key: const ValueKey('hap-ayarlar'),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        baslik(tr('Günde kaç yeni kart?')),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final n in const [5, 10, 20, 30, 50, 100, 200])
            ChoiceChip(label: Text('$n'), selected: a.yeniGunluk == n, onSelected: (_) => degis(() => a.yeniGunluk = n)),
        ]),
        baslik(tr('Kart türleri')),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final t in turler)
            FilterChip(
              label: Text(t.ad),
              selected: a.turler.contains(t.id),
              onSelected: (v) => degis(() {
                if (v) {
                  a.turler.add(t.id);
                } else if (a.turler.length > 1) {
                  a.turler.remove(t.id);
                }
              }),
            ),
        ]),
        baslik(tr('Kartlar nereden gelsin?')),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final (id, ad) in kapsamlar) ChoiceChip(label: Text(ad), selected: a.kapsam == id, onSelected: (_) => degis(() => a.kapsam = id)),
        ]),
        baslik(tr('Yeni kartların sırası')),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final (id, ad) in [('karisik', tr('Her gün karışık')), ('sik', tr('Önce sık çıkanlar')), ('konu', tr('Konu sırasıyla'))])
            ChoiceChip(label: Text(ad), selected: a.sira == id, onSelected: (_) => degis(() => a.sira = id)),
        ]),
        baslik(tr('Dersler')),
        OutlinedButton.icon(
          onPressed: () => _push(context, _DersSuzgeci(onDegisti: onDegisti)),
          icon: const Icon(Icons.tune_rounded),
          label: Text(a.dersler.isEmpty ? tr('Tüm dersler') : tr('{0} ders seçili', [a.dersler.length])),
        ),
        const SizedBox(height: 8),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(tr('Yalnız sınavda sık çıkanlar')),
          value: a.yalnizSik,
          onChanged: (v) => degis(() => a.yalnizSik = v),
        ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(tr('Okuma modu: kartın cevabı hemen görünsün')),
          value: a.onceCevap,
          onChanged: (v) => degis(() => a.onceCevap = v),
        ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(tr('Kartları sesli oku')),
          subtitle: Text(tr('Cihazın sesiyle, internetsiz')),
          value: a.sesli,
          onChanged: (v) => degis(() => a.sesli = v),
        ),
      ]),
    );
  }
}

/// Hangi derslerin kartları gelsin (boş: hepsi).
class _DersSuzgeci extends StatelessWidget {
  final VoidCallback onDegisti;
  const _DersSuzgeci({required this.onDegisti});

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final a = p.hapCalisma;
    final dersler = _dersler(p);
    return Scaffold(
      appBar: AppBar(title: Text(tr('Dersler')), actions: [
        TextButton(
          onPressed: () {
            a.dersler.clear();
            p.hapAyarDegisti();
            onDegisti();
          },
          child: Text(tr('Tümü')),
        ),
      ]),
      body: ListView(padding: const EdgeInsets.symmetric(vertical: 8), children: [
        for (final s in dersler)
          CheckboxListTile(
            title: Text(s.$2),
            subtitle: Text(tr('{0} konu', [s.$3])),
            value: a.dersler.isEmpty || a.dersler.contains(s.$1),
            onChanged: (v) {
              if (a.dersler.isEmpty) a.dersler.addAll([for (final d in dersler) d.$1]);
              if (v == true) {
                a.dersler.add(s.$1);
              } else {
                a.dersler.remove(s.$1);
              }
              if (a.dersler.length == dersler.length || a.dersler.isEmpty) a.dersler.clear();
              p.hapAyarDegisti();
              onDegisti();
            },
          ),
      ]),
    );
  }
}

/// Kapsamdaki dersler (kimlik, ad, konu sayısı); ders süzgeci uygulanmadan.
List<(String, String, int)> _dersler(Progress p) {
  final a = p.hapCalisma;
  final eski = Set.of(a.dersler);
  a.dersler.clear();
  final konular = HapDeste.konular(p);
  a.dersler.addAll(eski);
  final say = <String, int>{};
  final ad = <String, String>{};
  for (final t in konular) {
    final s = Content.subjectOfTopic(t.id);
    if (s == null) continue;
    say.update(s.id, (v) => v + 1, ifAbsent: () => 1);
    ad[s.id] = s.name;
  }
  return [for (final e in say.entries) (e.key, ad[e.key]!, e.value)];
}

/// Ders ve konu seçip yalnız onun kartlarını çalışma.
class _DersSec extends StatelessWidget {
  final void Function(String baslik, List<CalismaKarti> kartlar) onSec;
  const _DersSec({required this.onSec});

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final c = context.c;
    final a = p.hapCalisma;
    final eski = Set.of(a.dersler);
    a.dersler.clear();
    final konular = HapDeste.konular(p);
    a.dersler.addAll(eski);
    final gruplar = <String, List<Topic>>{};
    for (final t in konular) {
      final s = Content.subjectOfTopic(t.id);
      gruplar.putIfAbsent(s?.name ?? tr('Diğer'), () => []).add(t);
    }
    return Scaffold(
      appBar: AppBar(title: Text(tr('Ders ders çalış'))),
      body: ListView(padding: const EdgeInsets.only(bottom: 24), children: [
        for (final e in gruplar.entries)
          ExpansionTile(
            title: Text(e.key, style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
            subtitle: Text(tr('{0} konu', [e.value.length])),
            children: [
              ListTile(
                leading: Icon(Icons.style_outlined, color: c.accInk),
                title: Text(tr('Dersin bütün kartları')),
                onTap: () {
                  final kartlar = [for (final t in e.value) ...HapDeste.konuKartlari(t, a.turler)]..shuffle();
                  Navigator.of(context).pop();
                  onSec(e.key, kartlar);
                },
              ),
              for (final t in e.value)
                ListTile(
                  title: Text(t.title),
                  trailing: Text('${HapDeste.konuKartlari(t, a.turler).length}', style: TextStyle(color: c.sub, fontWeight: FontWeight.w700)),
                  onTap: () {
                    final kartlar = HapDeste.konuKartlari(t, a.turler).toList();
                    Navigator.of(context).pop();
                    onSec(t.title, kartlar);
                  },
                ),
            ],
          ),
      ]),
    );
  }
}

// ---------------------------------------------------------------------------
// Kart oturumu
// ---------------------------------------------------------------------------

/// Kaydırmalı kart oturumu. Sağa: biliyorum, sola: tekrar et, yukarı: çok
/// kolay; dokun: çevir. [sonsuz]: Keşfet akışı (kartlar bitmez).
class KartOturumuScreen extends StatefulWidget {
  final String baslik;
  final List<CalismaKarti> deste;
  final bool sonsuz;
  const KartOturumuScreen({super.key, required this.baslik, required this.deste, this.sonsuz = false});

  @override
  State<KartOturumuScreen> createState() => _KartOturumuScreenState();
}

class _Geri {
  final int i;
  final String id;
  final int? kutu, vade;
  final int yeniGun, yeniSayi, bugun;
  final Sonuc s;
  final bool eklendi;
  _Geri(this.i, this.id, this.kutu, this.vade, this.yeniGun, this.yeniSayi, this.bugun, this.s, this.eklendi);
}

class _KartOturumuScreenState extends State<KartOturumuScreen> {
  late final List<CalismaKarti> sira = List.of(widget.deste);
  final Map<String, int> tekrarSayisi = {};
  final List<_Geri> gecmis = [];
  int i = 0;
  bool cevrildi = false;
  int bildi = 0, tekrar = 0, kolay = 0;
  Offset surukle = Offset.zero;
  final math.Random _r = math.Random();
  final FocusNode _odak = FocusNode();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _sesli());
  }

  @override
  void dispose() {
    Speaker.stop();
    _odak.dispose();
    super.dispose();
  }

  bool get _bitti => i >= sira.length;
  CalismaKarti get _kart => sira[i];

  void _sesli() {
    if (!mounted || _bitti) return;
    final p = ProgressScope.read(context);
    if (!p.hapCalisma.sesli) return;
    final k = _kart;
    final acik = cevrildi || p.hapCalisma.onceCevap || k.tekYuz;
    Speaker.say(acik && !k.tekYuz ? k.arka : k.on, p.ttsRate, lang: 'tr-TR');
  }

  void _cevir() {
    if (_bitti || _kart.tekYuz) return;
    setState(() => cevrildi = !cevrildi);
    _sesli();
  }

  void _isle(Sonuc s) {
    if (_bitti) return;
    final p = ProgressScope.read(context);
    final a = p.hapCalisma;
    final k = _kart;
    gecmis.add(_Geri(i, k.id, a.kutu[k.id], a.vade[k.id], a.yeniGun, a.yeniSayi, a.gunluk[bugunNo] ?? 0, s, false));
    final tekrarlandi = (tekrarSayisi[k.id] ?? 0) > 0;
    p.kartCalis(k, s, tekrarlandi: tekrarlandi);
    var eklendi = false;
    switch (s) {
      case Sonuc.tekrar:
        tekrar++;
        // Bu oturumda en çok iki kez daha gelir (4 kart sonra).
        final n = tekrarSayisi.update(k.id, (v) => v + 1, ifAbsent: () => 1);
        if (n <= 2) {
          sira.insert(math.min(sira.length, i + 4), k);
          eklendi = true;
        }
      case Sonuc.biliyorum:
        bildi++;
      case Sonuc.kolay:
        kolay++;
    }
    if (eklendi) {
      final g = gecmis.removeLast();
      gecmis.add(_Geri(g.i, g.id, g.kutu, g.vade, g.yeniGun, g.yeniSayi, g.bugun, g.s, true));
    }
    if (widget.sonsuz && sira.length - i < 8) sira.addAll(HapDeste.kesfet(p, 20, r: _r));
    setState(() {
      i++;
      cevrildi = false;
      surukle = Offset.zero;
    });
    if (_bitti) {
      Speaker.stop();
      AdInterstitial.maybeShow(context, AdPage.hap);
    } else {
      _sesli();
    }
  }

  void _geriAl() {
    if (gecmis.isEmpty) return;
    final g = gecmis.removeLast();
    final p = ProgressScope.read(context);
    final a = p.hapCalisma;
    if (g.kutu == null) {
      a.kutu.remove(g.id);
      a.vade.remove(g.id);
    } else {
      a.kutu[g.id] = g.kutu!;
      a.vade[g.id] = g.vade ?? bugunNo;
    }
    a.yeniGun = g.yeniGun;
    a.yeniSayi = g.yeniSayi;
    if (g.bugun == 0) {
      a.gunluk.remove(bugunNo);
    } else {
      a.gunluk[bugunNo] = g.bugun;
    }
    if (g.eklendi) {
      final j = sira.indexWhere((k) => k.id == g.id, g.i + 1);
      if (j >= 0) sira.removeAt(j);
      tekrarSayisi.update(g.id, (v) => v - 1);
    }
    switch (g.s) {
      case Sonuc.tekrar:
        tekrar--;
      case Sonuc.biliyorum:
        bildi--;
      case Sonuc.kolay:
        kolay--;
    }
    p.hapAyarDegisti();
    setState(() {
      i = g.i;
      cevrildi = false;
      surukle = Offset.zero;
    });
  }

  void _surukleBitti() {
    const esik = 110.0;
    if (surukle.dx > esik) {
      _isle(Sonuc.biliyorum);
    } else if (surukle.dx < -esik) {
      _isle(Sonuc.tekrar);
    } else if (surukle.dy < -esik) {
      _isle(Sonuc.kolay);
    } else {
      setState(() => surukle = Offset.zero);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final p = ProgressScope.of(context);
    final toplam = sira.length;
    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.space): _cevir,
        const SingleActivator(LogicalKeyboardKey.arrowRight): () => _isle(Sonuc.biliyorum),
        const SingleActivator(LogicalKeyboardKey.arrowLeft): () => _isle(Sonuc.tekrar),
        const SingleActivator(LogicalKeyboardKey.arrowUp): () => _isle(Sonuc.kolay),
        const SingleActivator(LogicalKeyboardKey.keyZ, control: true): _geriAl,
        const SingleActivator(LogicalKeyboardKey.backspace): _geriAl,
      },
      child: Focus(
        focusNode: _odak,
        autofocus: true,
        child: Scaffold(
          bottomNavigationBar: const AdBannerBar(AdPage.hap),
          appBar: AppBar(title: Text(widget.baslik), actions: [
            IconButton(tooltip: tr('Geri al'), onPressed: gecmis.isEmpty ? null : _geriAl, icon: const Icon(Icons.undo_rounded)),
            IconButton(
              tooltip: p.hapCalisma.sesli ? tr('Sesli okumayı kapat') : tr('Kartları sesli oku'),
              onPressed: () {
                p.hapCalisma.sesli = !p.hapCalisma.sesli;
                p.hapAyarDegisti();
                if (p.hapCalisma.sesli) {
                  _sesli();
                } else {
                  Speaker.stop();
                }
              },
              icon: Icon(p.hapCalisma.sesli ? Icons.volume_up_rounded : Icons.volume_off_outlined),
            ),
            const SizedBox(width: 4),
          ]),
          body: toplam == 0
              ? EmptyState(icon: Icons.medication_outlined, title: tr('Kart yok'), text: tr('Bu seçim için kart bulunamadı.'))
              : _bitti
                  ? _Ozet(bildi: bildi, tekrar: tekrar, kolay: kolay, onKesfet: () {
                      setState(() {
                        sira.addAll(HapDeste.kesfet(p, 20, r: _r));
                      });
                    })
                  : Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 600),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
                          child: Column(children: [
                            Row(children: [
                              Text(widget.sonsuz ? tr('{0}. kart', [i + 1]) : '${i + 1} / $toplam',
                                  style: TextStyle(fontWeight: FontWeight.w800, color: c.sub)),
                              const SizedBox(width: 12),
                              Expanded(child: widget.sonsuz ? Bar(value: ((i % 10) + 1) / 10) : Bar(value: (i + 1) / toplam)),
                              const SizedBox(width: 12),
                              Icon(Icons.check_circle_outline_rounded, size: 16, color: c.em),
                              Text(' $bildi   ', style: TextStyle(fontWeight: FontWeight.w800, color: c.sub, fontSize: 12.5)),
                              Icon(Icons.replay_rounded, size: 16, color: c.bad),
                              Text(' $tekrar', style: TextStyle(fontWeight: FontWeight.w800, color: c.sub, fontSize: 12.5)),
                            ]),
                            const SizedBox(height: 16),
                            Expanded(child: _kartAlani(context)),
                            const SizedBox(height: 16),
                            _dugmeler(context),
                          ]),
                        ),
                      ),
                    ),
        ),
      ),
    );
  }

  Widget _kartAlani(BuildContext context) {
    final c = context.c;
    final p = ProgressScope.of(context);
    final k = _kart;
    final acik = cevrildi || p.hapCalisma.onceCevap || k.tekYuz;
    final dx = surukle.dx, dy = surukle.dy;
    final (etiket, renk) = dx > 40
        ? (tr('BİLİYORUM'), c.em)
        : dx < -40
            ? (tr('TEKRAR ET'), c.bad)
            : dy < -40
                ? (tr('ÇOK KOLAY'), SinavColors.gold)
                : ('', Colors.transparent);
    final guc = (math.max(dx.abs(), -dy) / 110).clamp(0.0, 1.0);
    return GestureDetector(
      key: const ValueKey('kart-alan'),
      onTap: _cevir,
      onPanUpdate: (d) => setState(() => surukle += d.delta),
      onPanEnd: (_) => _surukleBitti(),
      child: AnimatedContainer(
        duration: surukle == Offset.zero ? const Duration(milliseconds: 220) : Duration.zero,
        curve: Curves.easeOut,
        transform: Matrix4.identity()
          ..translateByDouble(dx, math.min(0, dy) + (dy > 0 ? dy * .2 : 0), 0, 1)
          ..rotateZ(dx / 1400),
        transformAlignment: Alignment.center,
        child: Stack(children: [
          Positioned.fill(
            child: _Yuz(
              key: ValueKey('${k.id}-$i'),
              kart: k,
              acik: acik,
              kutu: p.hapCalisma.kutu[k.id] ?? 0,
            ),
          ),
          if (etiket.isNotEmpty)
            Positioned(
              top: 22,
              left: dx < 0 ? null : 22,
              right: dx < 0 ? 22 : null,
              child: Opacity(
                opacity: guc,
                child: Transform.rotate(
                  angle: dx < 0 ? .18 : -.18,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                    decoration: BoxDecoration(border: Border.all(color: renk, width: 3), borderRadius: BorderRadius.circular(10), color: c.card.withValues(alpha: .9)),
                    child: Text(etiket, style: TextStyle(color: renk, fontWeight: FontWeight.w900, fontSize: 20, letterSpacing: 1.2)),
                  ),
                ),
              ),
            ),
        ]),
      ),
    );
  }

  Widget _dugmeler(BuildContext context) {
    final c = context.c;
    final p = ProgressScope.of(context);
    final k = _kart;
    final acik = cevrildi || p.hapCalisma.onceCevap || k.tekYuz;
    if (!acik) {
      return SizedBox(
        width: double.infinity,
        child: FilledButton.icon(
          key: const ValueKey('kart-cevir'),
          onPressed: _cevir,
          icon: const Icon(Icons.flip_rounded),
          label: Text(tr('Cevabı göster')),
        ),
      );
    }
    Widget dugme(Key key, IconData icon, String label, Color bg, Color fg, Color? kenar, VoidCallback onTap) => Expanded(
          child: SizedBox(
            height: 64,
            child: Material(
              key: key,
              color: bg,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18), side: kenar == null ? BorderSide.none : BorderSide(color: kenar, width: 1.4)),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: onTap,
                child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Icon(icon, color: fg, size: 22),
                  const SizedBox(height: 3),
                  Text(label, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: fg, fontWeight: FontWeight.w800, fontSize: 13.5)),
                ]),
              ),
            ),
          ),
        );
    final kolayRenk = c.dark ? SinavColors.gold : c.accInk;
    return Row(children: [
      dugme(const ValueKey('kart-tekrar'), Icons.replay_rounded, tr('Tekrar et'), c.card, c.bad, c.bad.withValues(alpha: .6), () => _isle(Sonuc.tekrar)),
      const SizedBox(width: 10),
      dugme(const ValueKey('kart-biliyorum'), Icons.check_rounded, k.tekYuz ? tr('Öğrendim') : tr('Biliyorum'), c.btn, Colors.white, null, () => _isle(Sonuc.biliyorum)),
      const SizedBox(width: 10),
      dugme(const ValueKey('kart-kolay'), Icons.bolt_rounded, tr('Çok kolay'), c.card, kolayRenk, kolayRenk.withValues(alpha: .6), () => _isle(Sonuc.kolay)),
    ]);
  }
}

/// Kartın yüzü: kapalıyken kahraman zemin + ön yüz; açıkken kart zemin + cevap.
class _Yuz extends StatelessWidget {
  final CalismaKarti kart;
  final bool acik;
  final int kutu;
  const _Yuz({super.key, required this.kart, required this.acik, required this.kutu});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final kapali = !acik;
    final ink = kapali ? Colors.white : c.ink;
    final sub = kapali ? Colors.white.withValues(alpha: .72) : c.sub;
    final simge = switch (kart.tur) {
      KartTur.hap => Icons.medication_outlined,
      KartTur.bilgi => Icons.priority_high_rounded,
      KartTur.soru => Icons.quiz_outlined,
      KartTur.terim => Icons.translate_rounded,
    };
    final uzun = (acik ? '${kart.on}\n${kart.arka}' : kart.on).length;
    final boyut = uzun > 600 ? 15.0 : uzun > 320 ? 17.0 : uzun > 160 ? 19.0 : 22.0;
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 260),
      transitionBuilder: (child, anim) => FadeTransition(opacity: anim, child: ScaleTransition(scale: Tween(begin: .97, end: 1.0).animate(anim), child: child)),
      child: Container(
        key: ValueKey(acik),
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(22, 18, 22, 22),
        decoration: BoxDecoration(
          gradient: kapali ? heroGradient(c) : null,
          color: kapali ? null : c.card,
          borderRadius: BorderRadius.circular(28),
          border: kapali ? null : Border.all(color: c.em, width: 2),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: c.dark ? .3 : .1), blurRadius: 24, offset: const Offset(0, 10))],
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(children: [
            Icon(simge, size: 18, color: kapali ? SinavColors.gold : c.accInk),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                kart.konu == null ? kart.tur.ad : '${kart.tur.ad} · ${kart.konu}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: sub, fontWeight: FontWeight.w700, fontSize: 12.5),
              ),
            ),
            const SizedBox(width: 8),
            // Kutu noktaları: kart ne kadar oturdu.
            for (var k = 1; k <= enBuyukKutu; k++)
              Container(
                width: 7,
                height: 7,
                margin: const EdgeInsets.only(left: 3),
                decoration: BoxDecoration(shape: BoxShape.circle, color: k <= kutu ? (kapali ? SinavColors.gold : c.em) : sub.withValues(alpha: .3)),
              ),
          ]),
          if (kart.sik || kart.madde) ...[
            const SizedBox(height: 10),
            Align(
              alignment: Alignment.centerLeft,
              child: Pill(kart.madde ? tr('RESMÎ METİN') : tr('SINAVDA ÇIKAR'),
                  bg: kapali ? SinavColors.gold : c.accSoft, fg: kapali ? SinavColors.goldInk : c.accInk),
            ),
          ],
          Expanded(
            child: Center(
              child: SingleChildScrollView(
                child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  if (acik && !kart.tekYuz) ...[
                    Text(kart.on, textAlign: TextAlign.center, style: TextStyle(color: c.sub, fontSize: boyut * .78, fontWeight: FontWeight.w700, height: 1.4)),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      child: Center(child: Icon(Icons.lightbulb_outline_rounded, color: c.em, size: 30)),
                    ),
                    Text(kart.arka,
                        textAlign: kart.arka.length > 160 ? TextAlign.start : TextAlign.center,
                        style: TextStyle(color: c.ink, fontSize: boyut, fontWeight: FontWeight.w800, height: 1.45)),
                  ] else
                    Text(
                      kart.on,
                      textAlign: kart.on.length > 200 ? TextAlign.start : TextAlign.center,
                      style: TextStyle(color: ink, fontSize: boyut, fontWeight: FontWeight.w800, height: 1.45),
                    ),
                ]),
              ),
            ),
          ),
          Text(
            kapali ? tr('Çevirmek için dokun · sağa kaydır: biliyorum · sola: tekrar') : tr('Sağa kaydır: biliyorum · sola: tekrar · yukarı: çok kolay'),
            textAlign: TextAlign.center,
            style: TextStyle(color: sub, fontSize: 12, fontWeight: FontWeight.w600),
          ),
        ]),
      ),
    );
  }
}

class _Ozet extends StatelessWidget {
  final int bildi, tekrar, kolay;
  final VoidCallback onKesfet;
  const _Ozet({required this.bildi, required this.tekrar, required this.kolay, required this.onKesfet});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final p = ProgressScope.of(context);
    final havuz = HapDeste.havuz(p);
    final yarin = HapDeste.tahmin(p, havuz, gun: 2);
    final top = bildi + tekrar + kolay;
    return PageBody(max: 620, children: [
      const SizedBox(height: 24),
      Center(
        child: Ring(
          value: top == 0 ? 0 : (bildi + kolay) / top,
          size: 132,
          stroke: 12,
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text('%${top == 0 ? 0 : ((bildi + kolay) * 100 / top).round()}', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: c.ink)),
            Text(tr('biliyordun'), style: TextStyle(color: c.sub, fontSize: 12)),
          ]),
        ),
      ),
      const SizedBox(height: 18),
      Text(tr('Tebrikler, oturum bitti!'), textAlign: TextAlign.center, style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: c.ink)),
      const SizedBox(height: 8),
      Text(tr('{0} biliyorum · {1} çok kolay · {2} tekrar', [bildi, kolay, tekrar]), textAlign: TextAlign.center, style: TextStyle(color: c.sub)),
      const SizedBox(height: 6),
      Text(tr('Yarın {0} tekrar kartı ve yeni kartlar seni bekliyor.', [yarin.length > 1 ? yarin[1] : 0]),
          textAlign: TextAlign.center, style: TextStyle(color: c.sub)),
      const SizedBox(height: 22),
      FilledButton.icon(onPressed: onKesfet, icon: const Icon(Icons.explore_outlined), label: Text(tr('Keşfetmeye devam et'))),
      const SizedBox(height: 10),
      OutlinedButton.icon(onPressed: () => Navigator.of(context).maybePop(), icon: const Icon(Icons.check_rounded), label: Text(tr('Bitir'))),
    ]);
  }
}

/// Ana sayfadaki "Hap kart çalışması" kartı: bugünün kart sayısı, seri, başla.
class HapCalismaKarti extends StatelessWidget {
  const HapCalismaKarti({super.key});

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final c = context.c;
    final a = p.hapCalisma;
    final bugun = HapDeste.bugun(p);
    return SCard(
      key: const ValueKey('hap-calisma-karti'),
      onTap: () => HapCalismaScreen.open(context),
      child: Row(children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(gradient: heroGradient(c), borderRadius: BorderRadius.circular(15)),
          child: const Icon(Icons.style_rounded, color: Colors.white),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(tr('Hap kart çalışması'), style: TextStyle(fontWeight: FontWeight.w900, color: c.ink, fontSize: 16)),
            const SizedBox(height: 3),
            Text(
              bugun.isEmpty
                  ? tr('Bugünlük bitti · Keşfet ile devam et')
                  : tr('Bugün {0} kart · her gün yeni bilgiler', [bugun.length]) + (a.seri > 0 ? '  🔥 ${a.seri}' : ''),
              style: TextStyle(color: c.sub, fontSize: 13),
            ),
          ]),
        ),
        const SizedBox(width: 8),
        FilledButton(
          onPressed: () => bugun.isEmpty
              ? HapCalismaScreen.open(context)
              : Navigator.of(context).push(MaterialPageRoute(builder: (_) => KartOturumuScreen(baslik: tr('Bugünün kartları'), deste: bugun))),
          child: Text(bugun.isEmpty ? tr('Aç') : tr('Başla')),
        ),
      ]),
    );
  }
}
