import 'package:material_ui/material_ui.dart';

import '../core/kolluk_vaka.dart';
import '../core/kolluk_tutanak.dart' show kollukTutanakAdi;
import '../core/lesson.dart';
import '../core/search.dart' show foldSearch, searchWords;
import '../l10n/l10n.dart';
import 'kolluk_araclar.dart' show kollukTutanakAc;
import 'kolluk_kutuphane_screen.dart';
import 'pdf_export_sheet.dart';
import 'theme.dart';
import 'widgets.dart';

void _push(BuildContext context, Widget w) => Navigator.of(context).push(MaterialPageRoute(builder: (_) => w));

/// Dayanak satırlarında görünen kısa adlar.
const _kisaAd = <String, String>{
  'km_tck': 'TCK',
  'km_cmk': 'CMK',
  'km_arama': 'Arama Yön.',
  'km_gozalti': 'Gözaltı Yön.',
  'km_adli_kolluk': 'Adli Kolluk Yön.',
  'km_6284': '6284 s. K.',
  'km_silah': '6136 s. K.',
  'km_ktk': 'KTK',
  'km_bahis_kumar': '7258 s. K.',
};

String vakaDayanakAdi(VakaMadde m) => '${_kisaAd[m.kanun] ?? m.kanun} ${m.madde}';

/// Suç ve vaka rehberi: sahada en sık karşılaşılan suçlardan başlayarak
/// soruşturmanın ilk aşamasında yapılacaklar.
class KollukVakaScreen extends StatefulWidget {
  const KollukVakaScreen({super.key});

  static void open(BuildContext context) => _push(context, const KollukVakaScreen());

  @override
  State<KollukVakaScreen> createState() => _KollukVakaScreenState();
}

class _KollukVakaScreenState extends State<KollukVakaScreen> {
  String _q = '';
  String? _kat;

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final words = searchWords(_q);
    final liste = [
      for (final v in kollukVakalari)
        if ((_kat == null || v.kategori == _kat) &&
            (words.isEmpty || words.every(foldSearch('${v.ad} ${v.kategori} ${v.ozet} ${v.anahtar} ${v.suclar.map((s) => '${s.ad} ${s.madde.madde}').join(' ')}').contains)))
          v,
    ];
    final adim = kollukVakalari.fold<int>(0, (a, v) => a + v.bolumler.fold<int>(0, (b, x) => b + x.adimlar.length));
    return Scaffold(
      appBar: AppBar(title: FitText(tr('Suç ve vaka rehberi'), maxLines: 2)),
      body: PageBody(
        max: 960,
        children: [
          SCard(
            key: const ValueKey('vaka-ust'),
            gradient: heroGradient(c),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tr('Olay yerinde neye dikkat etmeliyim?'),
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 21),
                ),
                const SizedBox(height: 6),
                Text(
                  tr(
                    '{0} suç, {1} kontrol adımı. En sık karşılaşılanlardan başlar: ilk müdahale, delil, ifade, arama ve el koyma, savcılık, sık hatalar. Madde dayanağına dokununca resmî metin açılır.',
                    [kollukVakalari.length, adim],
                  ),
                  style: TextStyle(color: Colors.white.withValues(alpha: .9), height: 1.4),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            key: const ValueKey('vaka-ara'),
            onChanged: (v) => setState(() => _q = v),
            decoration: InputDecoration(prefixIcon: const Icon(Icons.search_rounded), hintText: tr('Suç ara: kavga, kapkaç, IBAN, esrar, kaza…'), hintMaxLines: 8),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final k in [null, ...vakaKategorileri.skip(1)])
                ChoiceChip(
                  label: Text(k == null ? tr('Tümü') : tr(k)),
                  selected: _kat == k,
                  showCheckmark: false,
                  selectedColor: c.btn,
                  backgroundColor: c.card,
                  side: BorderSide(color: _kat == k ? c.btn : c.line),
                  labelStyle: TextStyle(fontWeight: FontWeight.w700, color: _kat == k ? Colors.white : c.ink),
                  onSelected: (_) => setState(() => _kat = k),
                ),
            ],
          ),
          const SizedBox(height: 12),
          TileGrid(
            phone: 1,
            wide: 1,
            minTile: 150,
            children: [
              FeatureTile(
                key: const ValueKey('vaka-ortak'),
                icon: Icons.shield_outlined,
                title: tr('Her olayda: temel adımlar'),
                text: tr('Yakalama, haklar, olay yeri, delil zinciri, ifade, arama ve el koyma yetkisi, gözaltı süresi'),
                textLines: 2,
                onTap: () => _push(context, const KollukVakaDetay(id: null)),
              ),
            ],
          ),
          SectionTitle(_kat == null && words.isEmpty ? tr('En sık karşılaşılandan başlayarak') : tr('{0} sonuç', [liste.length])),
          TileGrid(
            phone: 1,
            wide: 2,
            minTile: 150,
            children: [
              for (final v in liste)
                FeatureTile(
                  key: ValueKey('vaka-${v.id}'),
                  icon: _simge(v.kategori),
                  title: v.ad,
                  text: v.suclar.map((s) => vakaDayanakAdi(s.madde)).join(' · '),
                  textLines: 2,
                  trailing: tr('{0} adım', [v.bolumler.fold<int>(0, (a, b) => a + b.adimlar.length)]),
                  onTap: () => _push(context, KollukVakaDetay(id: v.id)),
                ),
            ],
          ),
          if (liste.isEmpty)
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                tr('Sonuç yok.'),
                textAlign: TextAlign.center,
                style: TextStyle(color: c.sub),
              ),
            ),
          const SizedBox(height: 16),
          Text(
            tr(
              'Rehber, resmî metinlerden özetlenmiş çalışma ve hatırlatma aracıdır; her olayda Cumhuriyet savcısının talimatı ve güncel mevzuat esastır. Madde dayanağı olmayan satırlar uygulama önerisidir.',
            ),
            style: TextStyle(color: c.mute, fontSize: 12, height: 1.4),
          ),
        ],
      ),
    );
  }
}

IconData _simge(String kategori) => switch (kategori) {
  'Kişilere karşı' => Icons.person_outline_rounded,
  'Malvarlığına karşı' => Icons.account_balance_wallet_outlined,
  'Aile ve çocuk' => Icons.family_restroom_rounded,
  'Cinsel suçlar' => Icons.front_hand_outlined,
  'Uyuşturucu ve silah' => Icons.medication_outlined,
  'Trafik' => Icons.directions_car_outlined,
  'Bilişim ve belge' => Icons.devices_outlined,
  _ => Icons.gavel_rounded,
};

/// Bir suçun (ya da [id] null ise "her olayda" ortak adımlarının) ayrıntısı.
/// Satırlar işaretlenebilir kontrol listesidir (yalnız bu oturumda).
/// Vaka rehberinin PDF'i: özet, suçlar ve maddeleri, soruşturma koşulu,
/// uzlaştırma, bölüm bölüm işaretlenecek adımlar ve dayanakları.
List<LessonBlock> vakaPdf(KollukVaka? v, {bool ortak = false}) {
  final bolumler = v == null ? vakaOrtakAdimlar : v.bolumler;
  List<String> satir(VakaAdim a) => ['☐', a.metin, a.dayanak == null ? '' : '*${vakaDayanakAdi(a.dayanak!)}*'];
  return [
    LPara(v?.ozet ?? tr('Hangi suç olursa olsun ilk müdahaleden savcılığa bildirime kadar geçerli adımlar.')),
    if (v != null) ...[
      if (v.suclar.isNotEmpty) LList([for (final s in v.suclar) '**${s.ad}** · ${vakaDayanakAdi(s.madde)}'], false),
      LBox(BoxKind.bilgi, tr('Soruşturma koşulu'), [LPara(v.sikayet)], const []),
      LBox(BoxKind.akilda, tr('Uzlaştırma (CMK m. 253)'), [LPara(v.uzlasma)], const []),
    ],
    for (final (i, b) in bolumler.indexed) ...[
      LHeading('${i + 1}. ${tr(b.baslik)}', 2),
      LTable(['☐', tr('Adım'), tr('Dayanak')], [
        if (ortak && v != null)
          for (final o in vakaOrtakAdimlar.where((o) => o.baslik == b.baslik))
            for (final a in o.adimlar) satir(a),
        for (final a in b.adimlar) satir(a),
      ]),
    ],
    if (v != null && v.tutanaklar.isNotEmpty) ...[
      LHeading(tr('İlgili tutanak taslakları'), 2),
      LList([for (final id in v.tutanaklar) ?kollukTutanakAdi(id)], false),
    ],
    LBox(BoxKind.dikkat, '', [LPara(tr('Bilgilendirme amaçlıdır. Kesin işlem için güncel resmî metin, Cumhuriyet savcısının ve amirinin talimatı esastır.'))], const []),
  ];
}

class KollukVakaDetay extends StatefulWidget {
  final String? id;
  const KollukVakaDetay({super.key, required this.id});

  /// Bu oturumda işaretlenen satırlar (vaka kimliği → satır anahtarları).
  static final isaretler = <String, Set<String>>{};

  @override
  State<KollukVakaDetay> createState() => _KollukVakaDetayState();
}

class _KollukVakaDetayState extends State<KollukVakaDetay> {
  bool _ortak = false;

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final v = widget.id == null ? null : kollukVaka(widget.id!);
    final anahtar = widget.id ?? 'ortak';
    final isaret = KollukVakaDetay.isaretler.putIfAbsent(anahtar, () => <String>{});
    final bolumler = v == null ? vakaOrtakAdimlar : v.bolumler;
    final toplam = bolumler.fold<int>(0, (a, b) => a + b.adimlar.length);
    return Scaffold(
      appBar: AppBar(
        title: FitText(v?.ad ?? tr('Her olayda: temel adımlar'), maxLines: 2),
        actions: [
          PdfButton(onPressed: () => PdfExport.document(context, v?.ad ?? tr('Her olayda: temel adımlar'), vakaPdf(v, ortak: _ortak), subtitle: v?.kategori ?? '')),
          if (isaret.isNotEmpty) IconButton(tooltip: tr('İşaretleri temizle'), onPressed: () => setState(isaret.clear), icon: const Icon(Icons.restart_alt_rounded))],
      ),
      body: PageBody(
        max: 900,
        children: [
          SCard(
            gradient: heroGradient(c),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  v?.ad ?? tr('Her olayda: temel adımlar'),
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 20),
                ),
                const SizedBox(height: 6),
                Text(v?.ozet ?? tr('Hangi suç olursa olsun ilk müdahaleden savcılığa bildirime kadar geçerli adımlar.'), style: TextStyle(color: Colors.white.withValues(alpha: .9), height: 1.4)),
                if (v != null) ...[
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final s in v.suclar)
                        Material(
                          key: ValueKey('vaka-suc-${s.madde.maddeNo}'),
                          color: Colors.white.withValues(alpha: .14),
                          shape: StadiumBorder(side: BorderSide(color: Colors.white.withValues(alpha: .3))),
                          child: InkWell(
                            customBorder: const StadiumBorder(),
                            onTap: () => KollukMevzuatScreen.openId(context, s.madde.kanun, maddeNo: s.madde.maddeNo),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                              child: Row(mainAxisSize: MainAxisSize.min, children: [
                                const Icon(Icons.gavel_rounded, size: 15, color: Colors.white),
                                const SizedBox(width: 6),
                                Flexible(child: Text('${s.ad} · ${vakaDayanakAdi(s.madde)}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 13))),
                              ]),
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(value: toplam == 0 ? 0 : isaret.length / toplam, minHeight: 6, backgroundColor: Colors.white.withValues(alpha: .18), color: Colors.white),
                ),
                const SizedBox(height: 6),
                Text(tr('{0}/{1} adım işaretlendi', [isaret.length, toplam]), style: TextStyle(color: Colors.white.withValues(alpha: .85), fontSize: 12.5)),
              ],
            ),
          ),
          if (v != null) ...[
            const SizedBox(height: 12),
            TileGrid(
              phone: 1,
              wide: 2,
              minTile: 150,
              children: [
                _Bilgi(key: const ValueKey('vaka-sikayet'), icon: Icons.record_voice_over_outlined, baslik: tr('Soruşturma koşulu'), metin: v.sikayet),
                _Bilgi(
                  key: const ValueKey('vaka-uzlasma'),
                  icon: Icons.handshake_outlined,
                  baslik: tr('Uzlaştırma (CMK m. 253)'),
                  metin: v.uzlasma,
                  onTap: () => KollukMevzuatScreen.openId(context, 'km_cmk', maddeNo: '253'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            SwitchListTile(
              key: const ValueKey('vaka-ortak-goster'),
              contentPadding: EdgeInsets.zero,
              value: _ortak,
              activeThumbColor: Colors.white,
              activeTrackColor: c.btn,
              onChanged: (x) => setState(() => _ortak = x),
              title: Text(
                tr('Her olayda geçerli temel adımları da göster'),
                style: TextStyle(color: c.ink, fontWeight: FontWeight.w700),
              ),
            ),
          ],
          for (final (i, b) in bolumler.indexed) ...[
            SectionTitle('${i + 1}. ${tr(b.baslik)}'),
            SCard(
              padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
              child: Column(
                children: [
                  if (_ortak && v != null)
                    for (final o in vakaOrtakAdimlar.where((o) => o.baslik == b.baslik))
                      for (final a in o.adimlar) _satir(context, isaret, 'o:${b.baslik}:${a.metin}', a, ortak: true),
                  for (final a in b.adimlar) _satir(context, isaret, '${b.baslik}:${a.metin}', a),
                ],
              ),
            ),
          ],
          if (v != null && v.tutanaklar.isNotEmpty) ...[
            SectionTitle(tr('İlgili tutanak taslakları')),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final t in v.tutanaklar)
                  ActionChip(
                    key: ValueKey('vaka-tutanak-$t'),
                    avatar: Icon(Icons.description_outlined, size: 18, color: c.accInk),
                    label: Text(_tutanakAdi(t)),
                    labelStyle: TextStyle(color: c.ink, fontWeight: FontWeight.w700),
                    backgroundColor: c.card,
                    side: BorderSide(color: c.line),
                    onPressed: () => kollukTutanakAc(context, t),
                  ),
              ],
            ),
          ],
          const SizedBox(height: 16),
          Text(
            tr('Özet ve hatırlatma niteliğindedir; her olayda Cumhuriyet savcısının talimatı ve güncel mevzuat esastır. Madde dayanağı olmayan satırlar uygulama önerisidir.'),
            style: TextStyle(color: c.mute, fontSize: 12, height: 1.4),
          ),
        ],
      ),
    );
  }

  Widget _satir(BuildContext context, Set<String> isaret, String k, VakaAdim a, {bool ortak = false}) {
    final c = context.c;
    final secili = isaret.contains(k);
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () => setState(() => secili ? isaret.remove(k) : isaret.add(k)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(secili ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded, color: secili ? c.good : c.sub, size: 22),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (ortak)
                    Text(
                      tr('Her olayda'),
                      style: TextStyle(color: c.accInk, fontSize: 11.5, fontWeight: FontWeight.w800),
                    ),
                  Text(
                    a.metin,
                    style: TextStyle(color: secili ? c.sub : c.ink, height: 1.42, decoration: secili ? TextDecoration.lineThrough : null, decorationColor: c.sub),
                  ),
                  if (a.dayanak case final d?)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: InkWell(
                        onTap: () => KollukMevzuatScreen.openId(context, d.kanun, maddeNo: d.maddeNo),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.gavel_rounded, size: 14, color: c.accInk),
                            const SizedBox(width: 4),
                            Flexible(
                              child: Text(
                                tr('Dayanak: {0}', [vakaDayanakAdi(d)]),
                                style: TextStyle(color: c.accInk, fontWeight: FontWeight.w700, fontSize: 12.5, decoration: TextDecoration.underline),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

String _tutanakAdi(String id) => kollukTutanakAdi(id) ?? id;

class _Bilgi extends StatelessWidget {
  final IconData icon;
  final String baslik;
  final String metin;
  final VoidCallback? onTap;
  const _Bilgi({super.key, required this.icon, required this.baslik, required this.metin, this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return SCard(
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: c.accInk),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  baslik,
                  style: TextStyle(color: c.ink, fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 4),
                Text(metin, style: TextStyle(color: c.ink, height: 1.4)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
