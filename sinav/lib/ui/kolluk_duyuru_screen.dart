/// Netice Kolluk resmî duyurular: kaydırmalı haber şeridi (Başla sayfasında),
/// tüm duyurular ekranı ve sınav sınav güncel şartlar.
///
/// Veriyi [KollukDuyurular] kurumların kendi sayfalarından okur. Burada yalnız
/// başlık, tarih ve kurumun kısa özeti görünür; tam metin hep resmî sayfada açılır.
library;

import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/content.dart';
import '../core/kolluk_duyuru.dart';
import '../core/kolluk_sartlar.dart';
import '../core/mevzuat_kaynak.dart';
import '../l10n/l10n.dart';
import 'scope.dart';
import 'kolluk_kutuphane_screen.dart';
import 'theme.dart';
import 'widgets.dart';

void _ac(String url) => launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);

String _etiketAdi(DuyuruEtiket e) => switch (e) {
      DuyuruEtiket.ilan => tr('Alım ilanı'),
      DuyuruEtiket.sinav => tr('Sınav'),
      DuyuruEtiket.sonuc => tr('Sonuç'),
      DuyuruEtiket.duyuru => tr('Duyuru'),
      DuyuruEtiket.haber => tr('Haber'),
    };

IconData _etiketSimge(DuyuruEtiket e) => switch (e) {
      DuyuruEtiket.ilan => Icons.campaign_rounded,
      DuyuruEtiket.sinav => Icons.edit_note_rounded,
      DuyuruEtiket.sonuc => Icons.fact_check_rounded,
      DuyuruEtiket.duyuru => Icons.notifications_active_outlined,
      DuyuruEtiket.haber => Icons.newspaper_rounded,
    };

String _gun(DateTime d) {
  final n = DateTime.now();
  final bugun = DateTime(n.year, n.month, n.day);
  final g = DateTime(d.year, d.month, d.day);
  final fark = bugun.difference(g).inDays;
  if (fark == 0) return tr('Bugün');
  if (fark == 1) return tr('Dün');
  return fmtDate(d);
}

String _saat(DateTime d) => '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';

/// Kurum rengini koyu tutar: üstündeki yazı her temada beyaz okunur.
Color _kurumRengi(Kurum k) {
  final c = HSLColor.fromColor(Color(k.renk));
  return c.withLightness(c.lightness.clamp(.16, .30)).toColor();
}

/// Kullanıcının sınavıyla ilgili duyurular öne, sonra alım/sınav/sonuç, sonra diğerleri.
List<Duyuru> _vitrin(List<Duyuru> l, String aktifSinav, {int adet = 8}) {
  final sart = sinavSartlari(aktifSinav);
  final simdi = DateTime.now();
  int puan(Duyuru d) {
    var p = 0;
    if (sart != null && sart.ilgili(d)) p += 3;
    if (d.etiket != DuyuruEtiket.haber && d.etiket != DuyuruEtiket.duyuru) p += 2;
    if (simdi.difference(d.siraTarihi).inDays <= 30) p += 2;
    return p;
  }

  final s = [...l]..sort((a, b) {
      final f = puan(b).compareTo(puan(a));
      return f != 0 ? f : b.siraTarihi.compareTo(a.siraTarihi);
    });
  return s.take(adet).toList();
}

// ---------------------------------------------------------------------------
// Kaydırmalı haber şeridi
// ---------------------------------------------------------------------------

class KollukDuyuruSlider extends StatefulWidget {
  const KollukDuyuruSlider({super.key});

  @override
  State<KollukDuyuruSlider> createState() => _KollukDuyuruSliderState();
}

class _KollukDuyuruSliderState extends State<KollukDuyuruSlider> {
  final _pc = PageController();
  Timer? _t;
  int _i = 0;
  bool _dur = false;

  @override
  void initState() {
    super.initState();
    KollukDuyurular.instance.load();
    _t = Timer.periodic(const Duration(seconds: 6), (_) => _ileri());
  }

  void _ileri() {
    if (_dur || !_pc.hasClients || !mounted) return;
    final l = _vitrin(KollukDuyurular.instance.liste, ProgressScope.of(context).activeExam).length;
    final n = MediaQuery.sizeOf(context).width >= 900 ? (l + 1) ~/ 2 : l;
    if (n < 2) return;
    _pc.animateToPage((_i + 1) % n, duration: const Duration(milliseconds: 520), curve: Curves.easeOutCubic);
  }

  @override
  void dispose() {
    _t?.cancel();
    _pc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final s = KollukDuyurular.instance;
    return ListenableBuilder(
      listenable: s,
      builder: (context, _) {
        final l = _vitrin(s.liste, ProgressScope.of(context).activeExam);
        final baslik = SectionTitle(tr('Resmî duyurular ve haberler'), action: tr('Tümü'), onAction: () => KollukDuyuruScreen.open(context));
        if (l.isEmpty) {
          return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            baslik,
            SCard(
              key: const ValueKey('kolluk-duyuru-bos'),
              child: Row(children: [
                if (s.yukleniyor)
                  SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2.4, color: c.accInk))
                else
                  Icon(Icons.wifi_off_rounded, color: c.sub),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    s.yukleniyor
                        ? tr('EGM, Polis Akademisi, Jandarma, JSGA, MSB ve ÖSYM duyuruları alınıyor…')
                        : tr('Duyurular şu an alınamadı. İnternet bağlantınızı kontrol edip yeniden deneyin.'),
                    style: TextStyle(color: c.sub, height: 1.35),
                  ),
                ),
                if (!s.yukleniyor) TextButton(onPressed: () => s.load(zorla: true), child: Text(tr('Yenile'))),
              ]),
            ),
          ]);
        }
        final gen = MediaQuery.sizeOf(context).width >= 700;
        // Geniş ekranda bir sayfada iki duyuru.
        final ikili = MediaQuery.sizeOf(context).width >= 900;
        final sayfalar = ikili ? [for (var k = 0; k < l.length; k += 2) l.sublist(k, k + 2 > l.length ? l.length : k + 2)] : [for (final d in l) [d]];
        return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          baslik,
          MouseRegion(
            onEnter: (_) => _dur = true,
            onExit: (_) => _dur = false,
            child: SizedBox(
              height: ikili ? 212 : (gen ? 206 : 232),
              child: NotificationListener<ScrollStartNotification>(
                onNotification: (n) {
                  if (n.dragDetails != null) _dur = true;
                  return false;
                },
                child: PageView.builder(
                  key: const ValueKey('kolluk-duyuru-slider'),
                  controller: _pc,
                  itemCount: sayfalar.length,
                  onPageChanged: (i) => setState(() => _i = i),
                  itemBuilder: (context, i) => Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                      for (var k = 0; k < sayfalar[i].length; k++) ...[
                        if (k > 0) const SizedBox(width: 14),
                        Expanded(child: _SliderKart(d: sayfalar[i][k])),
                      ],
                      if (ikili && sayfalar[i].length == 1) ...[const SizedBox(width: 14), const Expanded(child: SizedBox())],
                    ]),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            if (gen)
              IconButton(
                tooltip: tr('Önceki'),
                visualDensity: VisualDensity.compact,
                onPressed: () => _pc.animateToPage((_i - 1 + sayfalar.length) % sayfalar.length, duration: const Duration(milliseconds: 400), curve: Curves.easeOut),
                icon: Icon(Icons.chevron_left_rounded, color: c.sub),
              ),
            for (var k = 0; k < sayfalar.length; k++)
              GestureDetector(
                onTap: () => _pc.animateToPage(k, duration: const Duration(milliseconds: 400), curve: Curves.easeOut),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: k == _i ? 22 : 8,
                  height: 8,
                  decoration: BoxDecoration(color: k == _i ? c.accInk : c.line, borderRadius: BorderRadius.circular(8)),
                ),
              ),
            if (gen)
              IconButton(
                tooltip: tr('Sonraki'),
                visualDensity: VisualDensity.compact,
                onPressed: () => _pc.animateToPage((_i + 1) % sayfalar.length, duration: const Duration(milliseconds: 400), curve: Curves.easeOut),
                icon: Icon(Icons.chevron_right_rounded, color: c.sub),
              ),
          ]),
        ]);
      },
    );
  }
}

class _SliderKart extends StatelessWidget {
  final Duyuru d;
  const _SliderKart({required this.d});

  @override
  Widget build(BuildContext context) {
    final s = KollukDuyurular.instance;
    final k = s.kurum(d.kurum);
    final renk = _kurumRengi(k);
    final beyaz = Colors.white;
    final soluk = Colors.white.withValues(alpha: .82);
    Widget rozet(String t, {IconData? i, bool altin = false}) => Container(
          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
          decoration: BoxDecoration(
            color: altin ? const Color(0xFFF3D27A) : Colors.white.withValues(alpha: .16),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            if (i != null) ...[Icon(i, size: 13, color: altin ? const Color(0xFF3A2A05) : beyaz), const SizedBox(width: 4)],
            Text(t, style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w800, color: altin ? const Color(0xFF3A2A05) : beyaz)),
          ]),
        );
    final e = d.etiket;
    return Semantics(
      button: true,
      label: '${k.kisa}, ${_etiketAdi(e)}: ${d.baslik}',
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(22),
          onTap: () => _ac(d.url),
          child: Ink(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [renk, Color.lerp(renk, Colors.black, .35)!],
              ),
            ),
            child: Stack(children: [
              Positioned(
                right: -18,
                bottom: -22,
                child: Icon(_etiketSimge(e), size: 150, color: Colors.white.withValues(alpha: .07)),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 16, 18, 14),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Wrap(spacing: 6, runSpacing: 6, crossAxisAlignment: WrapCrossAlignment.center, children: [
                    rozet(k.kisa, i: Icons.account_balance_rounded),
                    rozet(_etiketAdi(e), i: _etiketSimge(e), altin: e == DuyuruEtiket.ilan || e == DuyuruEtiket.sinav || e == DuyuruEtiket.sonuc),
                    if (d.tarih != null) Text(_gun(d.tarih!), style: TextStyle(color: soluk, fontSize: 12, fontWeight: FontWeight.w700)),
                  ]),
                  const SizedBox(height: 10),
                  Text(d.baslik,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: beyaz, fontWeight: FontWeight.w900, fontSize: 16.5, height: 1.28)),
                  if (d.ozet.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Text(d.ozet, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(color: soluk, height: 1.35, fontSize: 13)),
                  ],
                  const Spacer(),
                  Row(children: [
                    Expanded(
                      child: Text(k.ad, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: soluk, fontSize: 12)),
                    ),
                    Text(tr('Resmî sayfada oku'), style: TextStyle(color: beyaz, fontWeight: FontWeight.w800, fontSize: 13)),
                    const SizedBox(width: 4),
                    Icon(Icons.open_in_new_rounded, size: 16, color: beyaz),
                  ]),
                ]),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Tüm duyurular + sınav şartları
// ---------------------------------------------------------------------------

class KollukDuyuruScreen extends StatelessWidget {
  final int sekme;
  const KollukDuyuruScreen({super.key, this.sekme = 0});

  static void open(BuildContext context, {int sekme = 0}) =>
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => KollukDuyuruScreen(sekme: sekme)));

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final s = KollukDuyurular.instance..load();
    return DefaultTabController(
      length: 2,
      initialIndex: sekme,
      child: Scaffold(
        appBar: AppBar(
          title: Text(tr('Resmî duyurular')),
          actions: [
            ListenableBuilder(
              listenable: s,
              builder: (context, _) => s.yukleniyor
                  ? Padding(
                      padding: const EdgeInsets.all(16),
                      child: SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2.2, color: c.accInk)),
                    )
                  : IconButton(tooltip: tr('Yenile'), onPressed: () => s.load(zorla: true), icon: const Icon(Icons.refresh_rounded)),
            ),
          ],
          bottom: TabBar(
            labelColor: c.accInk,
            unselectedLabelColor: c.sub,
            indicatorColor: c.accInk,
            labelStyle: const TextStyle(fontWeight: FontWeight.w800),
            tabs: [
              Tab(key: const ValueKey('kd-sekme-duyuru'), icon: const Icon(Icons.campaign_outlined, size: 20), text: tr('Duyurular'), height: 60),
              Tab(key: const ValueKey('kd-sekme-sart'), icon: const Icon(Icons.rule_rounded, size: 20), text: tr('Sınav şartları'), height: 60),
            ],
          ),
        ),
        body: const TabBarView(children: [_DuyuruListesi(), _SartListesi()]),
      ),
    );
  }
}

enum _Suzgec { tumu, benim, ilan, sinav, sonuc, haber }

class _DuyuruListesi extends StatefulWidget {
  const _DuyuruListesi();

  @override
  State<_DuyuruListesi> createState() => _DuyuruListesiState();
}

class _DuyuruListesiState extends State<_DuyuruListesi> {
  _Suzgec _s = _Suzgec.tumu;
  String? _kurum;

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final p = ProgressScope.of(context);
    final s = KollukDuyurular.instance;
    return ListenableBuilder(
      listenable: s,
      builder: (context, _) {
        final sart = sinavSartlari(p.activeExam);
        final l = s.liste.where((d) {
          if (_kurum != null && d.kurum != _kurum) return false;
          return switch (_s) {
            _Suzgec.tumu => true,
            _Suzgec.benim => sart != null && sart.ilgili(d),
            _Suzgec.ilan => d.etiket == DuyuruEtiket.ilan,
            _Suzgec.sinav => d.etiket == DuyuruEtiket.sinav,
            _Suzgec.sonuc => d.etiket == DuyuruEtiket.sonuc,
            _Suzgec.haber => d.tur == 'haber',
          };
        }).toList();
        final kurumlar = <String>{for (final d in s.liste) d.kurum}.toList();
        Widget secim(String ad, bool secili, VoidCallback f, {Key? key}) => ChoiceChip(
              key: key,
              label: Text(ad),
              selected: secili,
              showCheckmark: false,
              selectedColor: c.btn,
              backgroundColor: c.card,
              side: BorderSide(color: secili ? c.btn : c.line),
              labelStyle: TextStyle(fontWeight: FontWeight.w700, color: secili ? Colors.white : c.ink),
              onSelected: (_) => setState(f),
            );
        return RefreshIndicator(
          onRefresh: () => s.load(zorla: true),
          child: PageBody(max: 900, children: [
            Wrap(spacing: 8, runSpacing: 8, children: [
              for (final x in _Suzgec.values)
                if (x != _Suzgec.benim || sart != null)
                  secim(
                    switch (x) {
                      _Suzgec.tumu => tr('Tümü'),
                      _Suzgec.benim => tr('Benim sınavım'),
                      _Suzgec.ilan => tr('Alım ilanları'),
                      _Suzgec.sinav => tr('Sınav'),
                      _Suzgec.sonuc => tr('Sonuçlar'),
                      _Suzgec.haber => tr('Haberler'),
                    },
                    _s == x,
                    () => _s = x,
                    key: ValueKey('kd-suz-${x.name}'),
                  ),
            ]),
            const SizedBox(height: 10),
            SizedBox(
              height: 40,
              child: ListView(scrollDirection: Axis.horizontal, children: [
                secim(tr('Tüm kurumlar'), _kurum == null, () => _kurum = null),
                for (final k in kurumlar) ...[const SizedBox(width: 8), secim(s.kurum(k).kisa, _kurum == k, () => _kurum = k)],
              ]),
            ),
            const SizedBox(height: 12),
            if (l.isEmpty)
              EmptyState(
                icon: Icons.campaign_outlined,
                title: s.yukleniyor ? tr('Duyurular alınıyor…') : tr('Bu seçimde duyuru yok'),
                text: s.liste.isEmpty && !s.yukleniyor
                    ? tr('Kurumların sayfalarına şu an ulaşılamadı. İnternet bağlantınızı kontrol edip yenileyin.')
                    : tr('Başka bir süzgeç seçin ya da sayfayı yenileyin.'),
              )
            else
              for (final d in l) ...[_DuyuruKarti(d: d), const SizedBox(height: 10)],
            const SizedBox(height: 8),
            _KaynakDurumu(),
          ]),
        );
      },
    );
  }
}

class _DuyuruKarti extends StatelessWidget {
  final Duyuru d;
  const _DuyuruKarti({required this.d});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final k = KollukDuyurular.instance.kurum(d.kurum);
    final renk = _kurumRengi(k);
    final e = d.etiket;
    final sinavlar = duyurununSinavlari(d);
    return SCard(
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
      onTap: () => _ac(d.url),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(color: renk, borderRadius: BorderRadius.circular(14)),
          child: Icon(_etiketSimge(e), color: Colors.white, size: 22),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Wrap(spacing: 6, runSpacing: 4, crossAxisAlignment: WrapCrossAlignment.center, children: [
              Text(k.kisa, style: TextStyle(fontWeight: FontWeight.w800, color: c.accInk, fontSize: 12.5)),
              Pill(_etiketAdi(e)),
              if (d.tarih != null) Text(_gun(d.tarih!), style: TextStyle(color: c.sub, fontSize: 12)),
            ]),
            const SizedBox(height: 6),
            Text(d.baslik, style: TextStyle(fontWeight: FontWeight.w800, color: c.ink, height: 1.3)),
            if (d.ozet.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(d.ozet, maxLines: 3, overflow: TextOverflow.ellipsis, style: TextStyle(color: c.sub, height: 1.35, fontSize: 13)),
            ],
            if (sinavlar.isNotEmpty) ...[
              const SizedBox(height: 8),
              Wrap(spacing: 6, runSpacing: 6, children: [
                for (final id in sinavlar.take(3))
                  ActionChip(
                    visualDensity: VisualDensity.compact,
                    avatar: Icon(Icons.rule_rounded, size: 15, color: c.accInk),
                    label: Text(tr('{0} şartları', [Content.exam(id).name]), style: TextStyle(fontSize: 12, color: c.ink)),
                    backgroundColor: c.card,
                    side: BorderSide(color: c.line),
                    onPressed: () => KollukSartScreen.open(context, id),
                  ),
              ]),
            ],
          ]),
        ),
        const SizedBox(width: 6),
        Icon(Icons.open_in_new_rounded, size: 18, color: c.sub),
      ]),
    );
  }
}

class _KaynakDurumu extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final s = KollukDuyurular.instance;
    final kaynaklar = s.kaynaklar;
    return SCard(
      key: const ValueKey('kd-kaynaklar'),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(tr('Kaynaklar'), style: TextStyle(fontWeight: FontWeight.w900, color: c.ink)),
        const SizedBox(height: 4),
        Text(
          s.yenilendi == null ? tr('Henüz kontrol edilmedi.') : tr('Son kontrol: {0}, {1}', [_gun(s.yenilendi!), _saat(s.yenilendi!)]),
          style: TextStyle(color: c.sub, fontSize: 12.5),
        ),
        const SizedBox(height: 8),
        for (final k in kaynaklar)
          InkWell(
            onTap: () => _ac(k.sayfa),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: Row(children: [
                Icon(
                  s.durum[k.id]?.hata == null ? Icons.check_circle_rounded : Icons.error_outline_rounded,
                  size: 16,
                  color: s.durum[k.id]?.hata == null ? c.good : c.warn,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text('${s.kurum(k.kurum).ad} · ${k.tur == 'haber' ? tr('Haberler') : tr('Duyurular')}',
                      style: TextStyle(color: c.ink, fontSize: 13)),
                ),
                if (s.durum[k.id]?.hata != null) Text(tr('açılamadı'), style: TextStyle(color: c.sub, fontSize: 12)),
                const SizedBox(width: 6),
                Icon(Icons.open_in_new_rounded, size: 15, color: c.sub),
              ]),
            ),
          ),
        const SizedBox(height: 8),
        Text(
          tr('Başlık, tarih ve kısa özet kurumların resmî sayfalarından alınır; tam metin ve kesin bilgi için kurumun sayfasını açın. Netice resmî bir kurumla bağlantılı değildir.'),
          style: TextStyle(color: c.mute, fontSize: 12, height: 1.4),
        ),
      ]),
    );
  }
}

class _SartListesi extends StatelessWidget {
  const _SartListesi();

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final s = KollukDuyurular.instance;
    return ListenableBuilder(
      listenable: s,
      builder: (context, _) => PageBody(max: 900, children: [
        Text(
          tr('Girebileceğin kolluk sınavlarını seç: resmî metne dayanan başvuru şartları ve ilgili kurumun son ilanları birlikte görünür.'),
          style: TextStyle(color: c.sub, height: 1.4),
        ),
        const SizedBox(height: 12),
        TileGrid(children: [
          for (final sart in kollukSartlari)
            () {
              final son = sinavDuyurulari(sart.sinav, s.liste).firstOrNull;
              final madde = sart.gruplar.fold<int>(0, (a, g) => a + g.maddeler.length);
              return FeatureTile(
                key: ValueKey('kd-sart-${sart.sinav}'),
                icon: madde > 0 ? Icons.rule_rounded : Icons.campaign_outlined,
                title: Content.exam(sart.sinav).name,
                text: [
                  if (madde > 0) tr('{0} şart, madde dayanaklı', [madde]) else tr('Şartlar ilanda'),
                  if (son != null) tr('Son ilan: {0}', [_gun(son.siraTarihi)]),
                ].join(' · '),
                onTap: () => KollukSartScreen.open(context, sart.sinav),
              );
            }(),
        ]),
      ]),
    );
  }
}

class KollukSartScreen extends StatelessWidget {
  final String sinav;
  const KollukSartScreen({super.key, required this.sinav});

  static void open(BuildContext context, String sinav) =>
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => KollukSartScreen(sinav: sinav)));

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final sart = sinavSartlari(sinav);
    final exam = Content.exam(sinav);
    final s = KollukDuyurular.instance..load();
    return Scaffold(
      appBar: AppBar(title: Text(tr('Sınav şartları'))),
      body: ListenableBuilder(
        listenable: s,
        builder: (context, _) {
          final ilanlar = sinavDuyurulari(sinav, s.liste);
          return PageBody(max: 900, children: [
            SCard(
              gradient: heroGradient(c),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(exam.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 21, height: 1.2)),
                const SizedBox(height: 6),
                Text(
                  tr('Şartlar resmî metinden, ilanlar kurumların sayfalarından alınır. Başvurmadan önce son ilanı mutlaka okuyun.'),
                  style: TextStyle(color: Colors.white.withValues(alpha: .9), height: 1.4),
                ),
                if (sart != null) ...[
                  const SizedBox(height: 12),
                  FilledButton.icon(
                    style: FilledButton.styleFrom(backgroundColor: Colors.white, foregroundColor: const Color(0xFF0B3D2E)),
                    onPressed: () => _ac(sart.basvuruUrl),
                    icon: const Icon(Icons.open_in_new_rounded, size: 18),
                    label: Text(sart.basvuruAd),
                  ),
                ],
              ]),
            ),
            SectionTitle(tr('Son resmî ilanlar')),
            if (ilanlar.isEmpty)
              SCard(
                child: Text(
                  s.yukleniyor ? tr('Duyurular alınıyor…') : tr('Son bir yılda bu sınavla ilgili ilan bulunamadı. Yeni ilan çıktığında burada görünür.'),
                  style: TextStyle(color: c.sub, height: 1.4),
                ),
              )
            else
              for (final d in ilanlar.take(6)) ...[_DuyuruKarti(d: d), const SizedBox(height: 10)],
            if (sart != null && sart.not.isNotEmpty) ...[
              const SizedBox(height: 6),
              SCard(
                color: c.accSoft,
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Icon(Icons.info_outline_rounded, color: c.accInk),
                  const SizedBox(width: 10),
                  Expanded(child: Text(sart.not, style: TextStyle(color: c.ink, height: 1.4))),
                ]),
              ),
            ],
            for (final g in sart?.gruplar ?? const <SartGrubu>[]) ...[
              SectionTitle(g.baslik),
              SCard(
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  for (var i = 0; i < g.maddeler.length; i++) _SartSatiri(no: i + 1, m: g.maddeler[i]),
                ]),
              ),
            ],
            const SizedBox(height: 14),
            Text(
              tr('Bu sayfa bilgilendirme amaçlıdır; bağlayıcı olan resmî ilan, kılavuz ve mevzuat metnidir. Netice resmî bir kurumla bağlantılı değildir.'),
              style: TextStyle(color: c.mute, fontSize: 12, height: 1.4),
            ),
          ]);
        },
      ),
    );
  }
}

class _SartSatiri extends StatelessWidget {
  final int no;
  final SartMadde m;
  const _SartSatiri({required this.no, required this.m});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final k = kanun(m.kanun);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(
          width: 26,
          height: 26,
          alignment: Alignment.center,
          decoration: BoxDecoration(color: c.btn, borderRadius: BorderRadius.circular(9)),
          child: Text('$no', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 12.5)),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(m.metin, style: TextStyle(color: c.ink, height: 1.38)),
            const SizedBox(height: 3),
            InkWell(
              // Kolluk kütüphanesinde ilgili maddeyi açar (resmî metin, internetsiz).
              onTap: () => KollukMevzuatScreen.openId(context, 'km_${m.kanun}', maddeNo: RegExp(r'm\. (\d+)').firstMatch(m.madde)?[1]),
              child: Text(
                '${k?.kisa ?? m.kanun} ${m.madde}',
                style: TextStyle(color: c.accInk, fontSize: 12, fontWeight: FontWeight.w700, decoration: TextDecoration.underline),
              ),
            ),
          ]),
        ),
      ]),
    );
  }
}
