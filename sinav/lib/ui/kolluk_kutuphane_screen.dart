/// Netice Kolluk › Kolluk kütüphanesi ekranları: bütün resmî metinler,
/// tümünde anında arama (vurgulu), madde madde okuyucu, içindekiler,
/// metinde bul, resmî kaynak ve güncellik bilgisi.
library;

import 'dart:async';

import 'package:flutter/services.dart' show Clipboard, ClipboardData;
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/content.dart';
import '../core/kolluk_kutuphane.dart';
import '../core/lesson.dart';
import '../l10n/l10n.dart';
import 'pdf_export_sheet.dart';
import 'theme.dart';
import 'topic_screen.dart';
import 'widgets.dart';
import 'yazi_ayari.dart';

String _gun(DateTime? d) => d == null ? '' : '${d.day.toString().padLeft(2, '0')}.${d.month.toString().padLeft(2, '0')}.${d.year}';

/// Arama önerileri (boş kutuda).
const kutuphaneOrnekAramalar = [
  'gözaltı süresi',
  'zor kullanma',
  'kimlik sorma',
  '"kırk sekiz saat"',
  'arama kararı',
  'ruhsatsız silah',
  'uzaklaştırma',
  'disiplin cezası',
  'yakalama tutanağı',
  'gecikmesinde sakınca',
];

IconData _turSimge(String tur) => switch (tur) {
  'KANUN' => Icons.gavel_rounded,
  'CB_GENELGE' => Icons.campaign_outlined,
  _ => Icons.rule_rounded,
};

/// Vurgu renkleri: koyu yazı her iki temada okunur.
const _vurguBg = Color(0xFFFFE08A);
const _aktifBg = Color(0xFFFF9F43);
const _vurguInk = Color(0xFF1B1400);

/// [metin] parçasını, katlanmış metindeki [yerler]e (metnin [ofset]'ten başladığı) göre vurgular.
List<InlineSpan> kutuphaneVurgula(String metin, List<int> yerler, int ofset, {TextStyle? stil, int? aktifBas}) {
  final out = <InlineSpan>[];
  var i = 0;
  for (var k = 0; k < yerler.length; k += 2) {
    final b = yerler[k] - ofset, e = b + yerler[k + 1];
    if (e <= 0 || b >= metin.length) continue;
    final bb = b < i ? i : b, ee = e > metin.length ? metin.length : e;
    if (bb >= ee) continue;
    if (bb > i) out.add(TextSpan(text: metin.substring(i, bb), style: stil));
    final aktif = aktifBas != null && yerler[k] == aktifBas;
    out.add(
      TextSpan(
        text: metin.substring(bb, ee),
        style: (stil ?? const TextStyle()).copyWith(backgroundColor: aktif ? _aktifBg : _vurguBg, color: _vurguInk, fontWeight: FontWeight.w800),
      ),
    );
    i = ee;
  }
  if (i < metin.length) out.add(TextSpan(text: metin.substring(i), style: stil));
  return out;
}

// ---------------------------------------------------------------------------
// Kütüphane (sekme ve tam sayfa)
// ---------------------------------------------------------------------------

/// Tam sayfa kütüphane (menüden, aramadan).
class KollukKutuphaneScreen extends StatelessWidget {
  final String? sorgu;
  const KollukKutuphaneScreen({super.key, this.sorgu});

  static Future<void> open(BuildContext context, {String? sorgu}) =>
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => KollukKutuphaneScreen(sorgu: sorgu)));

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: FitText(tr('Kolluk kütüphanesi'), maxLines: 2)),
    body: KollukKutuphaneSekmesi(sorgu: sorgu),
  );
}

class KollukKutuphaneSekmesi extends StatefulWidget {
  final String? sorgu;
  const KollukKutuphaneSekmesi({super.key, this.sorgu});

  @override
  State<KollukKutuphaneSekmesi> createState() => _KutuphaneState();
}

class _KutuphaneState extends State<KollukKutuphaneSekmesi> with AutomaticKeepAliveClientMixin {
  final _k = KollukKutuphane.instance;
  late final _ctrl = TextEditingController(text: widget.sorgu ?? '');
  Timer? _gecikme;
  KAramaBicim _bicim = KAramaBicim.tumu;
  KSiralama _siralama = KSiralama.ilgi;
  final Set<String> _gruplar = {};
  int? _mevzuatSuzgec;
  KAramaSonucu _sonuc = KAramaSonucu.bos;
  int _gosterilen = 40;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _k.addListener(_degisti);
    _k.hazirla();
    if (_k.hazir) _ara();
  }

  @override
  void dispose() {
    _k.removeListener(_degisti);
    _gecikme?.cancel();
    _ctrl.dispose();
    super.dispose();
  }

  void _degisti() {
    if (!mounted) return;
    setState(_ara);
  }

  void _ara() {
    _sonuc = _k.ara(_ctrl.text, bicim: _bicim, siralama: _siralama, gruplar: _gruplar, mevzuatSira: _mevzuatSuzgec);
    _gosterilen = 40;
  }

  void _yaz(String _) {
    // Her tuşta arar; çok hızlı yazarken araya çok kısa bir bekleme.
    _gecikme?.cancel();
    _gecikme = Timer(const Duration(milliseconds: 60), () {
      if (!mounted) return;
      setState(() {
        _mevzuatSuzgec = null;
        _ara();
      });
    });
  }

  void _sorguYaz(String q) {
    _ctrl.text = q;
    _ctrl.selection = TextSelection.collapsed(offset: q.length);
    setState(() {
      _mevzuatSuzgec = null;
      _ara();
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final c = context.c;
    final w = MediaQuery.sizeOf(context).width;
    final yan = w > 1012 ? (w - 980) / 2 : 16.0;
    final aramaVar = _ctrl.text.trim().isNotEmpty;
    final isabet = _sonuc.isabetler;
    return CustomScrollView(
      key: const PageStorageKey('kolluk-kutuphane'),
      slivers: [
        SliverPadding(
          padding: EdgeInsets.fromLTRB(yan, 8, yan, 0),
          sliver: SliverList.list(
            children: [
              // Arama yapılırken üst kart küçülür; sonuçlara yer kalsın.
              if (aramaVar) _UstKucuk(k: _k) else _Ust(k: _k),
              const SizedBox(height: 12),
              TextField(
                key: const ValueKey('kutuphane-ara'),
                controller: _ctrl,
                onChanged: _yaz,
                textInputAction: TextInputAction.search,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.manage_search_rounded),
                  hintText: tr('Bütün mevzuatta ara: kelime, ifade, madde…'), hintMaxLines: 8,
                  suffixIcon: aramaVar ? IconButton(tooltip: tr('Temizle'), icon: const Icon(Icons.close_rounded), onPressed: () => _sorguYaz('')) : null,
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  for (final (b, ad) in [
                    (KAramaBicim.tumu, tr('Bütün kelimeler')),
                    (KAramaBicim.tamIfade, tr('Tam ifade')),
                    (KAramaBicim.herhangi, tr('Herhangi biri')),
                  ])
                    ChoiceChip(
                      key: ValueKey('kbicim-${b.name}'),
                      label: Text(ad),
                      selected: _bicim == b,
                      onSelected: (_) => setState(() {
                        _bicim = b;
                        _ara();
                      }),
                    ),
                  if (aramaVar)
                    ActionChip(
                      avatar: Icon(_siralama == KSiralama.ilgi ? Icons.star_outline_rounded : Icons.format_list_numbered_rounded, size: 18),
                      label: Text(_siralama == KSiralama.ilgi ? tr('İlgiye göre') : tr('Mevzuat sırasıyla')),
                      onPressed: () => setState(() {
                        _siralama = _siralama == KSiralama.ilgi ? KSiralama.mevzuat : KSiralama.ilgi;
                        _ara();
                      }),
                    ),
                ],
              ),
              const SizedBox(height: 8),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 6),
                      child: FilterChip(
                        label: Text(tr('Tüm bölümler')),
                        selected: _gruplar.isEmpty,
                        onSelected: (_) => setState(() {
                          _gruplar.clear();
                          _ara();
                        }),
                      ),
                    ),
                    for (final g in _k.gruplar)
                      Padding(
                        padding: const EdgeInsets.only(right: 6),
                        child: FilterChip(
                          label: Text(tr(g)),
                          selected: _gruplar.contains(g),
                          onSelected: (s) => setState(() {
                            s ? _gruplar.add(g) : _gruplar.remove(g);
                            _ara();
                          }),
                        ),
                      ),
                  ],
                ),
              ),
              if (!_k.hazir) ...[
                const SizedBox(height: 24),
                if (_k.hata != null) ...[
                  Text(tr('Kütüphane açılamadı. Uygulamayı yeniden başlatın.'), style: TextStyle(color: c.bad)),
                  const SizedBox(height: 4),
                  // Sorunu bildirmek için ayrıntı (ilk satır).
                  SelectableText('${_k.hata}'.split('\n').first, style: TextStyle(color: c.mute, fontSize: 11.5)),
                ]
                else
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2.4)),
                      const SizedBox(width: 10),
                      Text(tr('Kütüphane hazırlanıyor…'), style: TextStyle(color: c.sub)),
                    ],
                  ),
              ] else if (aramaVar) ...[
                const SizedBox(height: 12),
                _SonucOzeti(sonuc: _sonuc, k: _k),
                if (_sonuc.mevzuatSayisi.length > 1) ...[
                  const SizedBox(height: 8),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        for (final e in (_sonuc.mevzuatSayisi.entries.toList()..sort((a, b) => b.value.compareTo(a.value))).take(30))
                          Padding(
                            padding: const EdgeInsets.only(right: 6),
                            child: ChoiceChip(
                              label: Text('${_k.mevzuat[e.key].gorunenKisa} · ${e.value}'),
                              selected: _mevzuatSuzgec == e.key,
                              onSelected: (s) => setState(() {
                                _mevzuatSuzgec = s ? e.key : null;
                                _ara();
                              }),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 6),
              ] else ...[
                SectionTitle(tr('Örnek aramalar')),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final q in kutuphaneOrnekAramalar)
                      ActionChip(avatar: const Icon(Icons.search_rounded, size: 16), label: Text(q), onPressed: () => _sorguYaz(q)),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  tr('İpucu: "çift tırnak" içindeki sözler aynen aranır. Kelimenin başını yazmak yeter: "gözalt" gözaltı, gözaltına… hepsini bulur.'),
                  style: TextStyle(color: c.mute, fontSize: 12.5, height: 1.4),
                ),
              ],
            ],
          ),
        ),
        if (_k.hazir && aramaVar)
          SliverPadding(
            padding: EdgeInsets.fromLTRB(yan, 0, yan, 8),
            sliver: SliverList.builder(
              itemCount: isabet.length < _gosterilen ? isabet.length : _gosterilen,
              itemBuilder: (context, i) => _SonucKarti(i: isabet[i], k: _k, sorgu: _ctrl.text, bicim: _bicim),
            ),
          ),
        if (_k.hazir && aramaVar && isabet.length > _gosterilen)
          SliverPadding(
            padding: EdgeInsets.fromLTRB(yan, 0, yan, 8),
            sliver: SliverToBoxAdapter(
              child: Center(
                child: FilledButton.tonalIcon(
                  key: const ValueKey('kutuphane-daha'),
                  icon: const Icon(Icons.expand_more_rounded),
                  label: Text(tr('{0} sonuç daha göster', [fmtInt(isabet.length - _gosterilen)])),
                  onPressed: () => setState(() => _gosterilen += 60),
                ),
              ),
            ),
          ),
        if (_k.hazir && !aramaVar)
          SliverPadding(
            padding: EdgeInsets.fromLTRB(yan, 0, yan, 8),
            sliver: SliverList.list(
              children: [
                for (final g in _k.gruplar)
                  if (_gruplar.isEmpty || _gruplar.contains(g)) ...[
                    SectionTitle('${tr(g)} (${_k.mevzuat.where((m) => m.grup == g).length})'),
                    for (final m in _k.mevzuat)
                      if (m.grup == g) _MevzuatKarti(m: m),
                  ],
              ],
            ),
          ),
        SliverPadding(
          padding: EdgeInsets.fromLTRB(yan, 8, yan, 32),
          sliver: SliverToBoxAdapter(
            child: Text(
              tr(
                'Metinler Adalet Bakanlığı mevzuat veritabanından (mevzuat.gov.tr) ve Resmî Gazete\'den alınmıştır; her metnin altında alındığı gün ve resmî bağlantısı yazar. Hukuki işlemde resmî metni esas alın.',
              ),
              style: TextStyle(color: c.mute, fontSize: 12, height: 1.4),
            ),
          ),
        ),
      ],
    );
  }
}

class _Ust extends StatelessWidget {
  final KollukKutuphane k;
  const _Ust({required this.k});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    Widget stat(String v, String l) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          v,
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 19),
        ),
        Text(l, style: TextStyle(color: Colors.white.withValues(alpha: .85), fontSize: 12)),
      ],
    );
    final kanun = k.mevzuat.where((m) => m.tur == 'KANUN').length;
    return SCard(
      key: const ValueKey('kutuphane-ust'),
      gradient: heroGradient(c),
      art: 'kutuphane',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(color: Colors.white.withValues(alpha: .14), borderRadius: BorderRadius.circular(16)),
                child: const Icon(Icons.local_library_rounded, color: Color(0xFFF6DC8C), size: 30),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tr('Kolluk kütüphanesi'),
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 21),
                    ),
                    Text(
                      tr('Netice Kolluk\'taki bütün mevzuatın resmî metni, madde madde'),
                      style: TextStyle(color: Colors.white.withValues(alpha: .9), fontWeight: FontWeight.w600, height: 1.3),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 22,
            runSpacing: 10,
            children: [
              stat(fmtInt(k.mevzuat.length), tr('resmî metin')),
              stat(fmtInt(kanun), tr('kanun')),
              stat(fmtInt(k.mevzuat.length - kanun), tr('yönetmelik ve genelge')),
              stat(fmtInt(k.maddeler.length), tr('madde')),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            tr('İnternetsiz çalışır. Yazdığınız her harfte bütün metinler taranır.'),
            style: TextStyle(color: Colors.white.withValues(alpha: .85), fontSize: 12.5),
          ),
        ],
      ),
    );
  }
}

class _UstKucuk extends StatelessWidget {
  final KollukKutuphane k;
  const _UstKucuk({required this.k});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Row(
      children: [
        Icon(Icons.local_library_rounded, color: c.accInk, size: 20),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            tr('Kolluk kütüphanesi · {0} resmî metin, {1} madde', [fmtInt(k.mevzuat.length), fmtInt(k.maddeler.length)]),
            style: TextStyle(color: c.ink, fontWeight: FontWeight.w800),
          ),
        ),
      ],
    );
  }
}

class _SonucOzeti extends StatelessWidget {
  final KAramaSonucu sonuc;
  final KollukKutuphane k;
  const _SonucOzeti({required this.sonuc, required this.k});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final ms = sonuc.sure.inMicroseconds / 1000;
    if (sonuc.isabetler.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 18),
        child: Column(
          children: [
            Icon(Icons.search_off_rounded, size: 36, color: c.mute),
            const SizedBox(height: 6),
            Text(
              tr('Sonuç yok.'),
              style: TextStyle(color: c.ink, fontWeight: FontWeight.w800),
            ),
            Text(
              tr('Daha kısa yazın ya da "Herhangi biri" seçeneğini deneyin.'),
              textAlign: TextAlign.center,
              style: TextStyle(color: c.sub),
            ),
          ],
        ),
      );
    }
    return Text.rich(
      key: const ValueKey('kutuphane-ozet'),
      TextSpan(
        children: [
          TextSpan(
            text: tr('{0} madde', [fmtInt(sonuc.isabetler.length)]),
            style: TextStyle(fontWeight: FontWeight.w900, color: c.ink),
          ),
          TextSpan(text: ' · ${tr('{0} geçiş', [fmtInt(sonuc.gecis)])} · ${tr('{0} mevzuat', [sonuc.mevzuatSayisi.length])} · '),
          TextSpan(
            text: tr('{0} ms', [ms < 10 ? ms.toStringAsFixed(1) : ms.round()]),
            style: TextStyle(color: c.accInk, fontWeight: FontWeight.w800),
          ),
        ],
      ),
      style: TextStyle(color: c.sub, fontSize: 13.5),
    );
  }
}

class _SonucKarti extends StatelessWidget {
  final KIsabet i;
  final KollukKutuphane k;
  final String sorgu;
  final KAramaBicim bicim;
  const _SonucKarti({required this.i, required this.k, required this.sorgu, required this.bicim});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final md = i.madde;
    final m = k.mevzuat[md.mevzuat];
    // Metindeki ilk eşleşmenin çevresi.
    final yer = [
      for (var x = 0; x < i.yerler.length; x += 2)
        if (i.yerler[x] >= md.metinBas) i.yerler[x],
    ];
    var bas = 0, son = md.metin.length;
    if (yer.isNotEmpty) {
      final p = yer.first - md.metinBas;
      bas = p - 90 < 0 ? 0 : p - 90;
      son = p + 200 > md.metin.length ? md.metin.length : p + 200;
      if (bas > 0) {
        final s = md.metin.indexOf(' ', bas);
        if (s >= 0 && s < p) bas = s + 1;
      }
    } else {
      son = md.metin.length > 220 ? 220 : md.metin.length;
    }
    if (son < md.metin.length) {
      final s = md.metin.lastIndexOf(' ', son);
      if (s > bas + 60) son = s;
    }
    final parca = md.metin.substring(bas, son).replaceAll('\n', ' ');
    return SCard(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      onTap: () => KollukMevzuatScreen.open(context, m, madde: md.sira, sorgu: sorgu, bicim: bicim),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(_turSimge(m.tur), size: 16, color: c.accInk),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  '${m.gorunenKisa} · ${md.etiket}',
                  style: TextStyle(color: c.accInk, fontWeight: FontWeight.w900, fontSize: 13),
                ),
              ),
              if (md.mulga) ...[Pill(tr('Mülga')), const SizedBox(width: 6)],
              Pill(tr('{0} kez', [i.adet])),
            ],
          ),
          if (md.baslik.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text.rich(
              TextSpan(children: kutuphaneVurgula(md.baslik, i.yerler, 0)),
              style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: 15),
            ),
          ],
          const SizedBox(height: 4),
          Text.rich(
            TextSpan(
              children: [
                if (bas > 0) const TextSpan(text: '… '),
                ...kutuphaneVurgula(parca, i.yerler, md.metinBas + bas),
                if (son < md.metin.length) const TextSpan(text: ' …'),
              ],
            ),
            style: TextStyle(color: c.sub, height: 1.45, fontSize: 14),
          ),
          const SizedBox(height: 2),
          Text(
            m.ad,
            style: TextStyle(color: c.mute, fontSize: 11.5),
          ),
        ],
      ),
    );
  }
}

class _MevzuatKarti extends StatelessWidget {
  final KMevzuat m;
  const _MevzuatKarti({required this.m});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      color: c.card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: c.line),
      ),
      child: ListTile(
        key: ValueKey('kmevzuat-${m.id}'),
        leading: CircleAvatar(
          backgroundColor: c.accSoft,
          child: Icon(_turSimge(m.tur), color: c.accInk, size: 20),
        ),
        title: Text(
          m.ad,
          style: TextStyle(fontWeight: FontWeight.w800, color: c.ink),
        ),
        subtitle: Text(
          [
            if (m.no.isNotEmpty) tr('{0} sayılı {1}', [m.no, tr(m.turAdi)]) else tr(m.turAdi),
            tr('{0} madde', [m.adet]),
            if (m.gun != null) tr('güncel: {0}', [_gun(m.gun)]),
          ].join(' · '),
          style: TextStyle(color: c.sub, fontSize: 12.5),
        ),
        trailing: Icon(Icons.chevron_right_rounded, color: c.mute),
        onTap: () => KollukMevzuatScreen.open(context, m),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Okuyucu
// ---------------------------------------------------------------------------

/// Bir mevzuatın tam metni: künye, içindekiler, metinde bul, madde madde.
/// Resmî metnin PDF'i: giriş, bölüm başlıkları, madde madde tam metin ve
/// kaynak bilgisi (yürürlükteki metin, alındığı gün).
List<LessonBlock> mevzuatPdf(KMevzuat m, List<KMadde> maddeler) {
  final out = <LessonBlock>[
    LBox(BoxKind.dayanak, '', [
      LPara([
        if (m.rg != null) '${tr('Resmî Gazete')}: ${fmtDate(m.rg!)}${m.rgSayi.isNotEmpty ? ' · ${m.rgSayi}' : ''}',
        if (m.gun != null) '${tr('Metnin alındığı gün')}: ${fmtDate(m.gun!)}',
        if (m.url.isNotEmpty) m.url,
      ].join('\n')),
    ], const []),
    for (final g in m.giris) LPara(g),
  ];
  var bolum = -1;
  for (final x in maddeler) {
    if (x.bolum != bolum && x.bolum >= 0 && x.bolum < m.bolumler.length) {
      bolum = x.bolum;
      final b = m.bolumler[bolum];
      out.add(LHeading(b.ad, b.duzey == 0 ? 1 : 2));
    }
    final baslik = x.baslik.trim();
    out.add(LHeading(baslik.isEmpty ? x.etiket : '${x.etiket} – $baslik', 3));
    out.add(LPara(x.mulga ? '*${x.metin}*' : x.metin));
  }
  return out;
}

class KollukMevzuatScreen extends StatefulWidget {
  final KMevzuat mevzuat;
  final int? madde;
  final String? sorgu;
  final KAramaBicim bicim;
  const KollukMevzuatScreen({super.key, required this.mevzuat, this.madde, this.sorgu, this.bicim = KAramaBicim.tumu});

  static Future<void> open(BuildContext context, KMevzuat m, {int? madde, String? sorgu, KAramaBicim bicim = KAramaBicim.tumu}) => Navigator.of(context).push(
    MaterialPageRoute(
      builder: (_) => KollukMevzuatScreen(mevzuat: m, madde: madde, sorgu: sorgu, bicim: bicim),
    ),
  );

  /// Kimlikle aç (ör. konu ekranından "Resmî metni oku").
  /// [guncel]: değişiklik duyurusundan açılıyorsa önce yeni metin beklenir.
  static Future<void> openId(BuildContext context, String id, {String? maddeNo, KMaddeTur tur = KMaddeTur.madde, bool guncel = false}) async {
    final k = KollukKutuphane.instance;
    await k.hazirla();
    if (guncel) await k.tazele();
    final m = k.bul(id);
    if (m == null || !context.mounted) return;
    int? sira;
    if (maddeNo != null) {
      final i = k.maddelerOf(m).indexWhere((x) => x.tur == tur && x.no == maddeNo);
      if (i >= 0) sira = i;
    }
    await open(context, m, madde: sira);
  }

  @override
  State<KollukMevzuatScreen> createState() => _OkuyucuState();
}

class _OkuyucuState extends State<KollukMevzuatScreen> {
  final _k = KollukKutuphane.instance;
  late final List<KMadde> _maddeler = _k.maddelerOf(widget.mevzuat);
  late int _merkez = widget.madde ?? -1;
  Key _kaydirma = UniqueKey();
  static double _olcek = 1;

  // Metinde bul.
  bool _bulAcik = false;
  late final _bul = TextEditingController(text: widget.sorgu ?? '');
  KAramaBicim _bicim = KAramaBicim.tumu;
  Map<int, List<int>> _yerler = {}; // madde sırası → yerler
  List<(int, int)> _sira = []; // (madde sırası, baş) metin sırasıyla
  int _aktif = -1;

  @override
  void initState() {
    super.initState();
    _bicim = widget.bicim;
    if ((widget.sorgu ?? '').trim().isNotEmpty) {
      _bulAcik = true;
      _hesapla(ilk: widget.madde);
    }
  }

  @override
  void dispose() {
    _bul.dispose();
    super.dispose();
  }

  void _hesapla({int? ilk}) {
    final q = _bul.text;
    final s = _k.ara(q, bicim: _bicim == KAramaBicim.tumu ? KAramaBicim.herhangi : _bicim, siralama: KSiralama.mevzuat, mevzuatSira: widget.mevzuat.sira);
    _yerler = {for (final i in s.isabetler) i.madde.sira: i.yerler};
    _sira = [
      for (final i in s.isabetler)
        for (var x = 0; x < i.yerler.length; x += 2) (i.madde.sira, i.yerler[x]),
    ];
    _aktif = _sira.isEmpty ? -1 : 0;
    if (ilk != null) {
      final j = _sira.indexWhere((e) => e.$1 >= ilk);
      if (j >= 0) _aktif = j;
    }
  }

  void _git(int sira) => setState(() {
    _merkez = sira;
    _kaydirma = UniqueKey();
  });

  void _sonraki(int yon) {
    if (_sira.isEmpty) return;
    final y = (_aktif + yon) % _sira.length;
    final eski = _aktif >= 0 ? _sira[_aktif].$1 : -1;
    _aktif = y < 0 ? y + _sira.length : y;
    final yeni = _sira[_aktif].$1;
    if (yeni != eski || _merkez < 0) {
      _git(yeni);
    } else {
      setState(() {});
    }
  }

  void _icindekiler() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _Icindekiler(
        mevzuat: widget.mevzuat,
        maddeler: _maddeler,
        sec: (i) {
          Navigator.of(context).pop();
          _git(i);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final m = widget.mevzuat;
    final w = MediaQuery.sizeOf(context).width;
    final yan = w > 912 ? (w - 880) / 2 : 12.0;
    final merkez = _merkez.clamp(-1, _maddeler.length - 1);
    const ileri = ValueKey('okuyucu-merkez');
    Widget kunye() => _Kunye(m: m, maddeSayisi: _maddeler.length, icindekiler: _icindekiler);
    final aktifBas = _aktif >= 0 ? _sira[_aktif].$2 : null;
    final aktifMadde = _aktif >= 0 ? _sira[_aktif].$1 : null;
    Widget madde(int i) => _MaddeKarti(
      key: ValueKey('kmadde-$i'),
      mevzuat: m,
      maddeler: _maddeler,
      i: i,
      yerler: _yerler[i] ?? const [],
      aktifBas: aktifMadde == i ? aktifBas : null,
      olcek: _olcek,
    );
    return Scaffold(
      appBar: AppBar(
        title: FitText(m.gorunenKisa, maxLines: 2),
        actions: [
          const YaziAyariDugmesi(),
          IconButton(
            key: const ValueKey('okuyucu-bul'),
            tooltip: tr('Metinde bul'),
            icon: const Icon(Icons.search_rounded),
            onPressed: () => setState(() => _bulAcik = !_bulAcik),
          ),
          IconButton(key: const ValueKey('okuyucu-icindekiler'), tooltip: tr('İçindekiler'), icon: const Icon(Icons.toc_rounded), onPressed: _icindekiler),
          PdfButton(
            key: const ValueKey('okuyucu-pdf'),
            onPressed: () => PdfExport.document(context, m.ad, mevzuatPdf(m, _maddeler), subtitle: [m.turAdi, if (m.no.isNotEmpty) m.no].join(' · ')),
          ),
          PopupMenuButton<String>(
            onSelected: (v) {
              switch (v) {
                case 'buyut':
                  setState(() => _olcek = (_olcek + .1).clamp(.8, 1.8));
                case 'kucult':
                  setState(() => _olcek = (_olcek - .1).clamp(.8, 1.8));
                case 'resmi':
                  if (m.url.isNotEmpty) launchUrl(Uri.parse(m.url), mode: LaunchMode.externalApplication);
                case 'basa':
                  _git(-1);
              }
            },
            itemBuilder: (_) => [
              PopupMenuItem(
                value: 'buyut',
                child: ListTile(leading: const Icon(Icons.text_increase_rounded), title: Text(tr('Yazıyı büyüt'))),
              ),
              PopupMenuItem(
                value: 'kucult',
                child: ListTile(leading: const Icon(Icons.text_decrease_rounded), title: Text(tr('Yazıyı küçült'))),
              ),
              PopupMenuItem(
                value: 'basa',
                child: ListTile(leading: const Icon(Icons.vertical_align_top_rounded), title: Text(tr('Başa dön'))),
              ),
              if (m.url.isNotEmpty)
                PopupMenuItem(
                  value: 'resmi',
                  child: ListTile(leading: const Icon(Icons.open_in_new_rounded), title: Text(tr('Resmî kaynakta aç'))),
                ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          if (_bulAcik)
            Material(
              color: c.card,
              child: Padding(
                padding: EdgeInsets.fromLTRB(yan, 8, yan, 8),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        key: const ValueKey('okuyucu-bul-kutu'),
                        controller: _bul,
                        autofocus: (widget.sorgu ?? '').isEmpty,
                        onChanged: (_) => setState(() {
                          _hesapla(ilk: _merkez < 0 ? 0 : _merkez);
                          if (_aktif >= 0) {
                            _merkez = _sira[_aktif].$1;
                            _kaydirma = UniqueKey();
                          }
                        }),
                        onSubmitted: (_) => _sonraki(1),
                        decoration: InputDecoration(isDense: true, prefixIcon: const Icon(Icons.search_rounded), hintText: tr('Bu metinde bul'), hintMaxLines: 8),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      _sira.isEmpty ? (_bul.text.trim().isEmpty ? '' : '0/0') : '${_aktif + 1}/${_sira.length}',
                      key: const ValueKey('okuyucu-bul-sayac'),
                      style: TextStyle(color: c.sub, fontWeight: FontWeight.w800),
                    ),
                    IconButton(tooltip: tr('Önceki'), icon: const Icon(Icons.keyboard_arrow_up_rounded), onPressed: _sira.isEmpty ? null : () => _sonraki(-1)),
                    IconButton(
                      key: const ValueKey('okuyucu-sonraki'),
                      tooltip: tr('Sonraki'),
                      icon: const Icon(Icons.keyboard_arrow_down_rounded),
                      onPressed: _sira.isEmpty ? null : () => _sonraki(1),
                    ),
                  ],
                ),
              ),
            ),
          Expanded(
            child: CustomScrollView(
              key: _kaydirma,
              center: ileri,
              slivers: [
                // Merkezden önceki maddeler (yukarı doğru büyür) ve en üstte künye.
                SliverPadding(
                  padding: EdgeInsets.symmetric(horizontal: yan),
                  sliver: SliverList.builder(
                    itemCount: merkez + 1,
                    itemBuilder: (_, i) {
                      final x = merkez - 1 - i;
                      return x >= 0 ? madde(x) : kunye();
                    },
                  ),
                ),
                // Hedef madde ekranın başında.
                SliverPadding(
                  key: ileri,
                  padding: EdgeInsets.fromLTRB(yan, 0, yan, 40),
                  sliver: SliverList.builder(itemCount: _maddeler.length - merkez, itemBuilder: (_, i) => merkez + i >= 0 ? madde(merkez + i) : kunye()),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Kunye extends StatelessWidget {
  final KMevzuat m;
  final int maddeSayisi;
  final VoidCallback icindekiler;
  const _Kunye({required this.m, required this.maddeSayisi, required this.icindekiler});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final konu = Content.topic(m.konu);
    Widget satir(String a, String b) => Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 150,
            child: Text(a, style: TextStyle(color: c.sub, fontSize: 13)),
          ),
          Expanded(
            child: Text(
              b,
              style: TextStyle(color: c.ink, fontWeight: FontWeight.w700, fontSize: 13),
            ),
          ),
        ],
      ),
    );
    return Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 10),
      child: SCard(
        key: const ValueKey('okuyucu-kunye'),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(_turSimge(m.tur), color: c.accInk),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    tr(m.turAdi),
                    style: TextStyle(color: c.accInk, fontWeight: FontWeight.w900),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              m.ad,
              style: TextStyle(color: c.ink, fontWeight: FontWeight.w900, fontSize: 19, height: 1.25),
            ),
            const SizedBox(height: 10),
            if (m.no.isNotEmpty) satir(tr('Sayı'), m.no),
            if (m.kabul != null) satir(tr('Kabul tarihi'), _gun(m.kabul)),
            if (m.rg != null)
              satir(
                tr('Resmî Gazete'),
                [
                  _gun(m.rg),
                  if (m.rgSayi.isNotEmpty) tr('sayı {0}', [m.rgSayi]),
                ].join(' · '),
              ),
            satir(tr('Madde sayısı'), '$maddeSayisi'),
            if (m.gun != null) satir(tr('Metin güncelliği'), tr('{0} tarihinde resmî kaynaktan alındı', [_gun(m.gun)])),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                FilledButton.tonalIcon(onPressed: icindekiler, icon: const Icon(Icons.toc_rounded), label: Text(tr('İçindekiler'))),
                if (m.url.isNotEmpty)
                  OutlinedButton.icon(
                    onPressed: () => launchUrl(Uri.parse(m.url), mode: LaunchMode.externalApplication),
                    icon: const Icon(Icons.open_in_new_rounded),
                    label: Text(tr('Resmî kaynak')),
                  ),
                if (konu != null)
                  OutlinedButton.icon(
                    onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => TopicScreen(topic: konu))),
                    icon: const Icon(Icons.menu_book_rounded),
                    label: Text(tr('Konu anlatımı')),
                  ),
              ],
            ),
            if (m.genelDipnotlar.isNotEmpty) _Dipnotlar(d: m.genelDipnotlar, baslik: tr('Metnin geneline ilişkin notlar')),
          ],
        ),
      ),
    );
  }
}

class _Dipnotlar extends StatelessWidget {
  final List<(int, String)> d;
  final String baslik;
  const _Dipnotlar({required this.d, required this.baslik});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
      child: ExpansionTile(
        tilePadding: EdgeInsets.zero,
        dense: true,
        leading: Icon(Icons.history_edu_rounded, size: 18, color: c.sub),
        title: Text(
          '$baslik (${d.length})',
          style: TextStyle(color: c.sub, fontWeight: FontWeight.w700, fontSize: 13),
        ),
        children: [
          for (final (n, t) in d)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Text('[$n] $t', style: TextStyle(color: c.sub, fontSize: 12.5, height: 1.4)),
            ),
        ],
      ),
    );
  }
}

final _isaret = RegExp(r'^(\(\d+\)|[a-zçğıöşü]{1,2}\)|\d+\)|\d+\.|[A-ZÇĞİÖŞÜ]\)|[IVX]+\s*[-–)])\s?');
final _bent = RegExp(r'^([a-zçğıöşü]{1,2}\)|\d+\)|[A-ZÇĞİÖŞÜ]\)|[IVX]+\s*[-–)]|-)');

class _MaddeKarti extends StatelessWidget {
  final KMevzuat mevzuat;
  final List<KMadde> maddeler;
  final int i;
  final List<int> yerler;
  final int? aktifBas;
  final double olcek;
  const _MaddeKarti({
    super.key,
    required this.mevzuat,
    required this.maddeler,
    required this.i,
    required this.yerler,
    required this.aktifBas,
    required this.olcek,
  });

  String _alinti(KMadde md) => [
    '${mevzuat.ad} ${md.etiket}${md.baslik.isEmpty ? '' : ' – ${md.baslik}'}',
    md.metin,
    if (mevzuat.url.isNotEmpty) '${tr('Kaynak')}: ${mevzuat.url}',
  ].join('\n');

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final md = maddeler[i];
    final onceki = i > 0 ? maddeler[i - 1].bolum : -1;
    final bolumler = [
      if (md.bolum >= 0 && md.bolum != onceki)
        for (var b = onceki + 1; b <= md.bolum; b++) mevzuat.bolumler[b],
    ];
    final govde = TextStyle(color: c.ink, fontSize: 15.5 * olcek, height: 1.55);
    final paragraflar = <Widget>[];
    var ofset = md.metinBas;
    for (final p in md.metin.split('\n')) {
      final ilk = _isaret.firstMatch(p);
      final bent = _bent.hasMatch(p);
      final spans = <InlineSpan>[];
      if (ilk != null) {
        spans.addAll(
          kutuphaneVurgula(
            p.substring(0, ilk.end),
            yerler,
            ofset,
            stil: govde.copyWith(fontWeight: FontWeight.w900, color: c.accInk),
            aktifBas: aktifBas,
          ),
        );
        spans.addAll(kutuphaneVurgula(p.substring(ilk.end), yerler, ofset + ilk.end, stil: govde, aktifBas: aktifBas));
      } else {
        spans.addAll(kutuphaneVurgula(p, yerler, ofset, stil: govde, aktifBas: aktifBas));
      }
      paragraflar.add(
        Padding(
          padding: EdgeInsets.only(left: bent ? 16 : 0, bottom: 6),
          child: SelectableText.rich(TextSpan(children: spans)),
        ),
      );
      ofset += p.length + 1;
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final b in bolumler)
          Padding(
            padding: EdgeInsets.fromLTRB(4, b.duzey == 0 ? 22 : 14, 4, 8),
            child: Text(
              b.ad,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: b.duzey == 0 ? c.accInk : c.sub,
                fontWeight: FontWeight.w900,
                fontSize: (b.duzey == 0 ? 15 : 13.5) * olcek,
                letterSpacing: .3,
              ),
            ),
          ),
        Opacity(
          opacity: md.mulga ? .62 : 1,
          child: Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Material(
              // Material: içindeki açılır not listesinin dokunma efekti görünsün.
              color: c.card,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(color: aktifBas != null ? _aktifBg : c.line, width: aktifBas != null ? 2 : 1),
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 12, 6, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                          decoration: BoxDecoration(color: c.btn, borderRadius: BorderRadius.circular(10)),
                          // Yeşil zeminde yazı beyaz.
                          child: Text(
                            md.etiket,
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 12.5 * olcek),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(top: 2),
                            child: md.baslik.isEmpty
                                ? const SizedBox.shrink()
                                : Text.rich(
                                    TextSpan(children: kutuphaneVurgula(md.baslik, yerler, 0, aktifBas: aktifBas)),
                                    style: TextStyle(color: c.ink, fontWeight: FontWeight.w900, fontSize: 15.5 * olcek, height: 1.3),
                                  ),
                          ),
                        ),
                        if (md.mulga) Pill(tr('Mülga')),
                        PopupMenuButton<String>(
                          tooltip: tr('Madde işlemleri'),
                          icon: Icon(Icons.more_vert_rounded, color: c.mute, size: 20),
                          onSelected: (v) async {
                            final metin = _alinti(md);
                            if (v == 'kopyala') {
                              await Clipboard.setData(ClipboardData(text: metin));
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(tr('Madde kopyalandı.'))));
                              }
                            } else if (v == 'paylas') {
                              await SharePlus.instance.share(ShareParams(text: metin, subject: '${mevzuat.gorunenKisa} ${md.etiket}'));
                            }
                          },
                          itemBuilder: (_) => [
                            PopupMenuItem(
                              value: 'kopyala',
                              child: ListTile(leading: const Icon(Icons.copy_rounded), title: Text(tr('Maddeyi kopyala'))),
                            ),
                            PopupMenuItem(
                              value: 'paylas',
                              child: ListTile(leading: const Icon(Icons.share_rounded), title: Text(tr('Paylaş'))),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: paragraflar),
                    ),
                    if (md.dipnotlar.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: _Dipnotlar(d: md.dipnotlar, baslik: tr('Değişiklik notları')),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _Icindekiler extends StatefulWidget {
  final KMevzuat mevzuat;
  final List<KMadde> maddeler;
  final void Function(int) sec;
  const _Icindekiler({required this.mevzuat, required this.maddeler, required this.sec});

  @override
  State<_Icindekiler> createState() => _IcindekilerState();
}

class _IcindekilerState extends State<_Icindekiler> {
  String _q = '';

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final q = kutuphaneKatla(_q.trim());
    final satirlar = <Widget>[];
    var onceki = -1;
    for (final md in widget.maddeler) {
      if (q.isNotEmpty) {
        final etiket = kutuphaneKatla('${md.etiket} ${md.no} ${md.baslik}');
        if (!etiket.contains(q)) continue;
      } else if (md.bolum >= 0 && md.bolum != onceki) {
        for (var b = onceki + 1; b <= md.bolum; b++) {
          final bb = widget.mevzuat.bolumler[b];
          satirlar.add(
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
              child: Text(
                bb.ad,
                style: TextStyle(color: bb.duzey == 0 ? c.accInk : c.sub, fontWeight: FontWeight.w900, fontSize: 13),
              ),
            ),
          );
        }
        onceki = md.bolum;
      }
      satirlar.add(
        ListTile(
          dense: true,
          leading: SizedBox(
            width: 86,
            child: Text(
              md.kisaEtiket,
              style: TextStyle(color: c.accInk, fontWeight: FontWeight.w900),
            ),
          ),
          title: Text(
            md.baslik.isEmpty ? (md.metin.length > 70 ? '${md.metin.substring(0, 70)}…' : md.metin) : md.baslik,
            style: TextStyle(color: md.mulga ? c.mute : c.ink, fontWeight: FontWeight.w600),
          ),
          onTap: () => widget.sec(md.sira),
        ),
      );
    }
    return SizedBox(
      height: MediaQuery.sizeOf(context).height * .85,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: TextField(
              key: const ValueKey('icindekiler-ara'),
              onChanged: (v) => setState(() => _q = v),
              decoration: InputDecoration(
                isDense: true,
                prefixIcon: const Icon(Icons.search_rounded),
                hintText: tr('Madde numarası ya da başlık: 13, gözaltı…'), hintMaxLines: 8,
              ),
            ),
          ),
          Expanded(child: ListView(children: satirlar)),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Arama kutusunun altındaki mevzuat paneli
// ---------------------------------------------------------------------------

/// Bir maddenin kütüphanedeki yolu: Kolluk kütüphanesi › CMK › kitap/kısım › bölüm › Madde 147.
List<String> kutuphaneYolu(KMevzuat m, KMadde md) {
  final out = <String>[tr('Kolluk kütüphanesi'), m.gorunenKisa];
  final b = md.bolum;
  if (b >= 0 && b < m.bolumler.length) {
    final bb = m.bolumler[b];
    if (bb.duzey > 0) {
      for (var x = b - 1; x >= 0; x--) {
        if (m.bolumler[x].duzey == 0) {
          out.add(m.bolumler[x].ad);
          break;
        }
      }
    }
    out.add(bb.ad);
  }
  out.add(md.etiket);
  return out;
}

/// Netice Kolluk arama sayfasında: yazılan ifadenin geçtiği BÜTÜN mevzuat,
/// metin metin gruplu; her maddede vurgulu kısa metin, kaynak (künye) ve
/// kütüphanedeki yolu. Dokununca madde, ifadesi vurgulu açılır.
class KollukAramaPaneli extends StatefulWidget {
  final KAramaSonucu sonuc;

  /// Arama sayfasını kapatıp açan sayfada çalıştırır.
  final void Function(void Function(BuildContext)) git;
  const KollukAramaPaneli({super.key, required this.sonuc, required this.git});

  @override
  State<KollukAramaPaneli> createState() => _AramaPaneliState();
}

class _AramaPaneliState extends State<KollukAramaPaneli> {
  static const _ilkGrup = 30, _grupMadde = 2;
  bool _hepsi = false;
  final _acik = <int>{};
  late List<(int, List<KIsabet>)> _gruplar = _grupla();

  List<(int, List<KIsabet>)> _grupla() {
    final g = <int, List<KIsabet>>{};
    for (final i in widget.sonuc.isabetler) {
      (g[i.madde.mevzuat] ??= []).add(i);
    }
    return [for (final e in g.entries) (e.key, e.value)];
  }

  @override
  void didUpdateWidget(KollukAramaPaneli old) {
    super.didUpdateWidget(old);
    if (old.sonuc != widget.sonuc) {
      _gruplar = _grupla();
      if (old.sonuc.sorgu != widget.sonuc.sorgu) {
        _hepsi = false;
        _acik.clear();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final k = KollukKutuphane.instance;
    final s = widget.sonuc;
    final sorgu = s.sorgu;
    final gorunen = _hepsi ? _gruplar : _gruplar.take(_ilkGrup).toList();
    return Column(
      key: const ValueKey('arama-mevzuat'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(8, 14, 8, 6),
          child: Row(children: [
            Icon(Icons.local_library_rounded, size: 18, color: c.accInk),
            const SizedBox(width: 8),
            Expanded(
              child: Text.rich(
                TextSpan(children: [
                  TextSpan(text: tr('MEVZUATTA'), style: TextStyle(color: c.mute, fontSize: 12, fontWeight: FontWeight.w800, letterSpacing: .8)),
                  TextSpan(
                    text: '  ${tr('{0} metinde {1} madde', [fmtInt(_gruplar.length), fmtInt(s.isabetler.length)])}',
                    style: TextStyle(color: c.ink, fontSize: 13, fontWeight: FontWeight.w800),
                  ),
                  TextSpan(text: ' · ${tr('{0} ms', [s.sure.inMicroseconds < 1000 ? '<1' : (s.sure.inMicroseconds / 1000).toStringAsFixed(0)])}', style: TextStyle(color: c.mute, fontSize: 12)),
                ]),
              ),
            ),
            TextButton.icon(
              key: const ValueKey('arama-mevzuat-kutuphane'),
              onPressed: () => widget.git((c) => KollukKutuphaneScreen.open(c, sorgu: sorgu)),
              icon: const Icon(Icons.open_in_new_rounded, size: 16),
              label: Text(tr('Kütüphanede aç')),
            ),
          ]),
        ),
        for (final (sira, isabetler) in gorunen) _grup(context, k.mevzuat[sira], isabetler, sorgu),
        if (!_hepsi && _gruplar.length > _ilkGrup)
          Center(
            child: TextButton.icon(
              key: const ValueKey('arama-mevzuat-hepsi'),
              onPressed: () => setState(() => _hepsi = true),
              icon: const Icon(Icons.expand_more_rounded),
              label: Text(tr('{0} mevzuat daha göster', [fmtInt(_gruplar.length - _ilkGrup)])),
            ),
          ),
      ],
    );
  }

  Widget _grup(BuildContext context, KMevzuat m, List<KIsabet> isabetler, String sorgu) {
    final c = context.c;
    final acik = _acik.contains(m.sira);
    final liste = acik ? isabetler.take(40).toList() : isabetler.take(_grupMadde).toList();
    final kunye = [
      if (m.no.isNotEmpty) tr('{0} sayılı {1}', [m.no, tr(m.turAdi)]) else tr(m.turAdi),
      if (m.rg != null) '${tr('Resmî Gazete')} ${_gun(m.rg)}${m.rgSayi.isNotEmpty ? ' · ${m.rgSayi}' : ''}',
      if (m.gun != null) tr('güncel: {0}', [_gun(m.gun)]),
    ].join(' · ');
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 0, 4, 10),
      child: SCard(
        key: ValueKey('arama-mevzuat-${m.id}'),
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 8),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          InkWell(
            onTap: () => widget.git((c) => KollukMevzuatScreen.open(c, m, sorgu: sorgu)),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              CircleAvatar(radius: 16, backgroundColor: c.accSoft, child: Icon(_turSimge(m.tur), size: 17, color: c.accInk)),
              const SizedBox(width: 10),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(m.ad, style: TextStyle(color: c.ink, fontWeight: FontWeight.w900, fontSize: 14.5)),
                  const SizedBox(height: 2),
                  Text(kunye, style: TextStyle(color: c.sub, fontSize: 12)),
                ]),
              ),
              const SizedBox(width: 8),
              Pill(tr('{0} madde', [fmtInt(isabetler.length)])),
            ]),
          ),
          for (final i in liste) _madde(context, m, i, sorgu),
          if (isabetler.length > _grupMadde)
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton(
                onPressed: () {
                  if (acik && isabetler.length > 40) {
                    widget.git((c) => KollukMevzuatScreen.open(c, m, sorgu: sorgu));
                  } else {
                    setState(() => acik ? _acik.remove(m.sira) : _acik.add(m.sira));
                  }
                },
                child: Text(acik
                    ? (isabetler.length > 40 ? tr('Kalan {0} maddeyi metinde gör', [fmtInt(isabetler.length - 40)]) : tr('Daha az göster'))
                    : tr('{0} madde daha', [fmtInt(isabetler.length - _grupMadde)])),
              ),
            ),
        ]),
      ),
    );
  }

  Widget _madde(BuildContext context, KMevzuat m, KIsabet i, String sorgu) {
    final c = context.c;
    final md = i.madde;
    final yer = [
      for (var x = 0; x < i.yerler.length; x += 2)
        if (i.yerler[x] >= md.metinBas) i.yerler[x],
    ];
    var bas = 0, son = md.metin.length > 170 ? 170 : md.metin.length;
    if (yer.isNotEmpty) {
      final p = yer.first - md.metinBas;
      bas = p - 60 < 0 ? 0 : p - 60;
      son = p + 130 > md.metin.length ? md.metin.length : p + 130;
      if (bas > 0) {
        final s = md.metin.indexOf(' ', bas);
        if (s >= 0 && s < p) bas = s + 1;
      }
    }
    if (son < md.metin.length) {
      final s = md.metin.lastIndexOf(' ', son);
      if (s > bas + 40) son = s;
    }
    final parca = md.metin.substring(bas, son).replaceAll('\n', ' ');
    return InkWell(
      key: ValueKey('arama-madde-${m.id}-${md.sira}'),
      borderRadius: BorderRadius.circular(10),
      onTap: () => widget.git((c) => KollukMevzuatScreen.open(c, m, madde: md.sira, sorgu: sorgu)),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(4, 10, 4, 4),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text.rich(
            TextSpan(children: [
              TextSpan(text: '${md.etiket}${md.baslik.isEmpty ? '' : ' · '}', style: TextStyle(color: c.accInk, fontWeight: FontWeight.w900)),
              ...kutuphaneVurgula(md.baslik, i.yerler, 0, stil: TextStyle(color: c.ink, fontWeight: FontWeight.w800)),
              if (md.mulga) TextSpan(text: '  (${tr('Mülga')})', style: TextStyle(color: c.bad, fontSize: 12)),
            ]),
            style: const TextStyle(fontSize: 14),
          ),
          const SizedBox(height: 3),
          Text.rich(
            TextSpan(children: [
              if (bas > 0) const TextSpan(text: '… '),
              ...kutuphaneVurgula(parca, i.yerler, md.metinBas + bas),
              if (son < md.metin.length) const TextSpan(text: ' …'),
            ]),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(color: c.sub, height: 1.4, fontSize: 13.5),
          ),
          const SizedBox(height: 4),
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(Icons.subdirectory_arrow_right_rounded, size: 14, color: c.mute),
            const SizedBox(width: 4),
            Expanded(
              child: Text(
                kutuphaneYolu(m, md).join(' › '),
                key: ValueKey('arama-yol-${m.id}-${md.sira}'),
                style: TextStyle(color: c.mute, fontSize: 11.5, height: 1.3),
              ),
            ),
          ]),
        ]),
      ),
    );
  }
}
