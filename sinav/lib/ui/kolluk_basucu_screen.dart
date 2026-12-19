/// Netice Kolluk başucu ekranları: kategorize kolluk teşkilatları, teşkilat
/// ayrıntısı, sahada ve masada en çok yapılan hatalar, doğru bilinen yanlışlar.
library;

import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../core/content.dart';
import '../core/kolluk_basucu.dart';
import '../core/lesson.dart';
import '../core/models.dart';
import '../core/search.dart';
import '../l10n/l10n.dart';
import 'hap_screen.dart';
import 'kolluk_rehber_screen.dart';
import 'pdf_export_sheet.dart';
import 'scope.dart';
import 'theme.dart';
import 'topic_screen.dart';
import 'widgets.dart';

void _push(BuildContext context, Widget w) => Navigator.of(context).push(MaterialPageRoute(builder: (_) => w));

IconData teskilatSimge(String id) => switch (id) {
      'emniyet' => Icons.local_police_outlined,
      'jandarma' => Icons.shield_outlined,
      'sahil' => Icons.directions_boat_outlined,
      'bekci' => Icons.nightlight_outlined,
      'korucu' => Icons.cottage_outlined,
      'gumruk' => Icons.inventory_2_outlined,
      'orman' => Icons.forest_outlined,
      'zabita' => Icons.storefront_outlined,
      'infaz' => Icons.lock_outline_rounded,
      'tsk' => Icons.military_tech_outlined,
      'sinir' => Icons.fence_outlined,
      'ozel_guvenlik' => Icons.security_outlined,
      'mit' => Icons.visibility_outlined,
      _ => Icons.badge_outlined,
    };

/// Bir teşkilatla ilgili hata ve yanlış sayıları (genel olanlar dahil değil).
int _hataSayisi(String id) => kollukHatalari.where((h) => h.teskilatlar.contains(id)).length;
int _yanlisSayisi(String id) => yanlisBilinenler.where((y) => y.teskilatlar.contains(id)).length;

/// Hata kartları (ön: hata, arka: doğrusu ve dayanak).
List<Hap> kollukHataHaplari({HataYeri? yer, String? teskilat}) => [
      for (final h in kollukHatalari)
        if ((yer == null || h.yer == yer) && h.ilgili(teskilat)) Hap('kh_${h.id}', '${h.baslik}\n\n✗ ${h.hata}', '✓ ${h.dogru}\n\n${h.dayanak}'),
    ];

List<Hap> yanlisHaplari({String? teskilat}) => [
      for (final y in yanlisBilinenler)
        if (y.ilgili(teskilat)) Hap('ky_${y.id}', '✗ ${y.yanlis}', '✓ ${y.dogru}\n\n${y.dayanak}'),
    ];

/// "Doğru mu, yanlış mı?" testi: yanlış inanış ya da doğrusunun ilk cümlesi sorulur.
List<Question> yanlisTesti(int adet, {int? seed, String? teskilat}) {
  final r = Random(seed);
  final havuz = [for (final y in yanlisBilinenler) if (y.ilgili(teskilat)) y]..shuffle(r);
  final secenek = [tr('Doğru'), tr('Yanlış')];
  return [
    for (final y in havuz.take(adet))
      () {
        final dogruSor = r.nextBool();
        final ilk = y.dogru.split(RegExp(r'(?<=\.)\s')).first;
        return Question(
          'ky_${y.id}_${dogruSor ? 'd' : 'y'}',
          '${tr('Bu ifade doğru mu?')}\n\n“${dogruSor ? ilk : y.yanlis}”',
          secenek,
          dogruSor ? 0 : 1,
          '${dogruSor ? '' : '${tr('Doğru bilinen yanlış.')} '}${y.dogru} (${y.dayanak})',
          source: y.dayanak,
        );
      }(),
  ];
}

// ---------------------------------------------------------------------------
// Teşkilatlar sekmesi
// ---------------------------------------------------------------------------

class KollukTeskilatlarSekmesi extends StatelessWidget {
  const KollukTeskilatlarSekmesi({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return PageBody(max: 980, children: [
      Text(
        tr('Kolluk teşkilatları kanundaki yerlerine göre gruplandı. Her kartta bağlı olduğu makam, görev alanı, temel yetkiler, mevzuat, sık yapılan hatalar ve ilgili konular var.'),
        style: TextStyle(color: c.sub, height: 1.4),
      ),
      for (final k in TeskilatKategori.values) ...[
        SectionTitle(tr(teskilatKategoriAdi(k))),
        Text(teskilatKategoriAciklama(k), style: TextStyle(color: c.sub, fontSize: 13, height: 1.4)),
        const SizedBox(height: 8),
        TileGrid(children: [
          for (final t in kollukTeskilatlari.where((t) => t.kategori == k))
            FeatureTile(
              key: ValueKey('teskilat-${t.id}'),
              icon: teskilatSimge(t.id),
              title: t.ad,
              text: '${t.bagli}\n${tr('{0} hata · {1} yanlış · {2} konu', [_hataSayisi(t.id), _yanlisSayisi(t.id), t.konuListesi.length])}',
              onTap: () => _push(context, TeskilatDetayScreen(teskilat: t)),
            ),
        ]),
      ],
      const SizedBox(height: 12),
      Text(tr('Bilgiler resmî metne dayanır; kesin işlem için bağlantıdaki güncel metne bakın. Netice Sınav resmî bir kurumla bağlantılı değildir.'),
          style: TextStyle(color: c.mute, fontSize: 12, height: 1.4)),
    ]);
  }
}

/// "Sık yapılan hatalar" ve "Doğru bilinen yanlışlar" PDF bölümleri.
List<LessonBlock> hatalarPdf(List<KollukHata> hatalar, List<YanlisBilinen> yanlislar) => [
      if (hatalar.isNotEmpty) ...[
        LHeading(tr('Sık yapılan hatalar'), 2),
        for (final h in hatalar)
          LBox(BoxKind.dikkat, h.baslik, [LPara('**${tr('Hata')}:** ${h.hata}'), LPara('**${tr('Doğrusu')}:** ${h.dogru}'), LPara('*${h.dayanak}*')], const []),
      ],
      if (yanlislar.isNotEmpty) ...[
        LHeading(tr('Doğru bilinen yanlışlar'), 2),
        LTable([tr('Yanlış'), tr('Doğru'), tr('Dayanak')], [for (final y in yanlislar) [y.yanlis, y.dogru, '*${y.dayanak}*']]),
      ],
    ];

/// Teşkilat kartının PDF'i.
List<LessonBlock> teskilatPdf(KollukTeskilat t, List<KollukHata> hatalar, List<YanlisBilinen> yanlislar) => [
      LPara(t.ozet),
      LBox(BoxKind.bilgi, tr('Bağlı olduğu makam'), [LPara(t.bagli)], const []),
      LHeading(tr('Görev alanı'), 2),
      LPara(t.gorevAlani),
      LHeading(tr('Temel görev ve yetkiler'), 2),
      LList(t.yetkiler, false),
      LHeading(tr('Temel mevzuat'), 2),
      LList(t.mevzuat, false),
      if (t.konuListesi.isNotEmpty) ...[LHeading(tr('İlgili konular'), 2), LList([for (final k in t.konuListesi) k.title], false)],
      ...hatalarPdf(hatalar, yanlislar),
    ];

class TeskilatDetayScreen extends StatelessWidget {
  final KollukTeskilat teskilat;
  const TeskilatDetayScreen({super.key, required this.teskilat});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final t = teskilat;
    final p = ProgressScope.of(context);
    final hatalar = [for (final h in kollukHatalari) if (h.ilgili(t.id)) h];
    final yanlislar = [for (final y in yanlisBilinenler) if (y.ilgili(t.id)) y];
    final sinavlar = [for (final id in t.sinavlar) if (Content.exams.any((e) => e.id == id)) Content.exam(id)];
    Widget madde(String s) => Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Padding(padding: const EdgeInsets.only(top: 2), child: Icon(Icons.check_circle_outline_rounded, size: 18, color: c.accInk)),
            const SizedBox(width: 8),
            Expanded(child: Text(s, style: TextStyle(color: c.ink, height: 1.45))),
          ]),
        );
    return Scaffold(
      appBar: AppBar(title: FitText(t.ad, maxLines: 2), actions: [
        PdfButton(onPressed: () => PdfExport.document(context, t.ad, teskilatPdf(t, hatalar, yanlislar), subtitle: t.bagli)),
      ]),
      body: PageBody(max: 900, children: [
        SCard(
          gradient: heroGradient(c),
          art: 'kolluk',
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Icon(teskilatSimge(t.id), color: Colors.white, size: 40),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(t.ad, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 20)),
                  Text(tr(teskilatKategoriAdi(t.kategori)), style: TextStyle(color: Colors.white.withValues(alpha: .9), fontWeight: FontWeight.w700)),
                ]),
              ),
            ]),
            const SizedBox(height: 10),
            Text('${tr('Bağlı olduğu makam')}: ${t.bagli}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
            const SizedBox(height: 6),
            Text(t.ozet, style: TextStyle(color: Colors.white.withValues(alpha: .92), height: 1.45)),
          ]),
        ),
        SectionTitle(tr('Görev alanı')),
        SCard(child: Text(t.gorevAlani, style: TextStyle(color: c.ink, height: 1.45))),
        SectionTitle(tr('Temel görev ve yetkiler')),
        SCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [for (final y in t.yetkiler) madde(y)])),
        SectionTitle(tr('Temel mevzuat')),
        Wrap(spacing: 8, runSpacing: 8, children: [for (final m in t.mevzuat) Pill(m, icon: Icons.gavel_rounded)]),
        if (t.rol.isNotEmpty) ...[
          const SizedBox(height: 12),
          FilledButton.icon(
            key: const ValueKey('teskilat-rol'),
            onPressed: () {
              p.setKollukRol(t.rol);
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(tr('Çalışma yolun "{0}" olarak seçildi.', [rolAdi(t.rol)]))));
            },
            icon: const Icon(Icons.route_outlined),
            label: Text(tr('Bu görevin çalışma yolunu seç')),
          ),
        ],
        SectionTitle(tr('Sahada ve masada sık yapılan hatalar · {0}', [hatalar.length])),
        for (final h in hatalar.take(6)) ...[HataKarti(hata: h), const SizedBox(height: 8)],
        if (hatalar.length > 6)
          OutlinedButton.icon(
            onPressed: () => _push(context, KollukHatalarScreen(teskilat: t.id)),
            icon: const Icon(Icons.list_alt_rounded),
            label: Text(tr('Tümünü gör ({0})', [hatalar.length])),
          ),
        SectionTitle(tr('Doğru bilinen yanlışlar · {0}', [yanlislar.length])),
        for (final y in yanlislar.take(6)) ...[YanlisKarti(yanlis: y), const SizedBox(height: 8)],
        Wrap(spacing: 8, runSpacing: 8, children: [
          if (yanlislar.length > 6)
            OutlinedButton.icon(
              onPressed: () => _push(context, KollukHatalarScreen(teskilat: t.id, bolum: 2)),
              icon: const Icon(Icons.list_alt_rounded),
              label: Text(tr('Tümünü gör ({0})', [yanlislar.length])),
            ),
          if (yanlislar.length >= 4)
            OutlinedButton.icon(
              onPressed: () => kollukTestSec(context, title: tr('Doğru mu, yanlış mı?'), enFazla: yanlislar.length, uret: (n) => yanlisTesti(n, teskilat: t.id)),
              icon: const Icon(Icons.quiz_outlined),
              label: Text(tr('Doğru mu, yanlış mı? testi')),
            ),
        ]),
        if (t.konuListesi.isNotEmpty) ...[
          SectionTitle(tr('İlgili konular')),
          for (final k in t.konuListesi)
            Card(
              margin: const EdgeInsets.only(bottom: 6),
              child: ListTile(
                leading: Icon(Icons.menu_book_rounded, color: c.accInk),
                title: Text(k.title, style: TextStyle(fontWeight: FontWeight.w700, color: c.ink)),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => _push(context, TopicScreen(topic: k)),
              ),
            ),
        ],
        if (sinavlar.isNotEmpty) ...[
          SectionTitle(tr('Sınavlar')),
          Wrap(spacing: 8, runSpacing: 8, children: [
            for (final e in sinavlar)
              ActionChip(
                label: Text(e.name),
                onPressed: () {
                  p.addExam(e.id);
                  p.setActiveExam(e.id);
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(tr('{0} ana ekrana getirildi.', [e.name]))));
                },
              ),
          ]),
        ],
        const SizedBox(height: 16),
      ]),
    );
  }
}

// ---------------------------------------------------------------------------
// Hata ve yanlış kartları
// ---------------------------------------------------------------------------

class _Satir extends StatelessWidget {
  final IconData icon;
  final Color renk;
  final String etiket;
  final String metin;
  const _Satir(this.icon, this.renk, this.etiket, this.metin);

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Padding(padding: const EdgeInsets.only(top: 1), child: Icon(icon, size: 20, color: renk)),
      const SizedBox(width: 8),
      Expanded(
        child: Text.rich(TextSpan(children: [
          TextSpan(text: '$etiket  ', style: TextStyle(fontWeight: FontWeight.w900, color: renk)),
          TextSpan(text: metin, style: TextStyle(color: c.ink, height: 1.45)),
        ])),
      ),
    ]);
  }
}

class _Dayanak extends StatelessWidget {
  final String dayanak;
  final String konu;
  const _Dayanak(this.dayanak, this.konu);

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final t = Content.topic(konu);
    return Row(children: [
      Icon(Icons.bookmark_border_rounded, size: 16, color: c.accInk),
      const SizedBox(width: 4),
      Expanded(child: Text(dayanak, style: TextStyle(color: c.accInk, fontWeight: FontWeight.w700, fontSize: 12.5))),
      if (t != null)
        TextButton(
          onPressed: () => _push(context, TopicScreen(topic: t)),
          child: Text(tr('Konuya git')),
        ),
    ]);
  }
}

class HataKarti extends StatelessWidget {
  final KollukHata hata;
  const HataKarti({super.key, required this.hata});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final h = hata;
    return SCard(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Wrap(spacing: 8, runSpacing: 6, crossAxisAlignment: WrapCrossAlignment.center, children: [
          Text(h.baslik, style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16, color: c.ink)),
          Pill(h.yer == HataYeri.saha ? tr('Sahada') : tr('Masada'), icon: h.yer == HataYeri.saha ? Icons.directions_walk_rounded : Icons.edit_note_rounded),
        ]),
        const SizedBox(height: 8),
        _Satir(Icons.cancel_outlined, c.bad, tr('Hata'), h.hata),
        const SizedBox(height: 6),
        _Satir(Icons.check_circle_outline_rounded, c.good, tr('Doğrusu'), h.dogru),
        const SizedBox(height: 4),
        _Dayanak(h.dayanak, h.konu),
      ]),
    );
  }
}

class YanlisKarti extends StatelessWidget {
  final YanlisBilinen yanlis;
  const YanlisKarti({super.key, required this.yanlis});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final y = yanlis;
    return SCard(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        _Satir(Icons.cancel_outlined, c.bad, tr('Yanlış'), y.yanlis),
        const SizedBox(height: 6),
        _Satir(Icons.check_circle_outline_rounded, c.good, tr('Doğrusu'), y.dogru),
        const SizedBox(height: 4),
        _Dayanak(y.dayanak, y.konu),
      ]),
    );
  }
}

// ---------------------------------------------------------------------------
// Hatalar ve yanlışlar sekmesi
// ---------------------------------------------------------------------------

/// Bölümler: 0 sahada, 1 masada, 2 doğru bilinen yanlışlar.
class KollukHatalarSekmesi extends StatefulWidget {
  final String? teskilat;
  final int bolum;
  const KollukHatalarSekmesi({super.key, this.teskilat, this.bolum = 0});

  @override
  State<KollukHatalarSekmesi> createState() => _KollukHatalarSekmesiState();
}

class _KollukHatalarSekmesiState extends State<KollukHatalarSekmesi> {
  late int _bolum = widget.bolum;
  late String? _teskilat = widget.teskilat;
  String _q = '';

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final words = searchWords(_q);
    bool uyar(String s) => words.isEmpty || words.every((w) => foldSearch(s).contains(w));
    final yer = _bolum == 1 ? HataYeri.masa : HataYeri.saha;
    final hatalar = [
      for (final h in kollukHatalari)
        if (h.yer == yer && h.ilgili(_teskilat) && uyar('${h.baslik} ${h.hata} ${h.dogru} ${h.dayanak}')) h,
    ];
    final yanlislar = [
      for (final y in yanlisBilinenler)
        if (y.ilgili(_teskilat) && uyar('${y.yanlis} ${y.dogru} ${y.dayanak}')) y,
    ];
    final sayi = _bolum == 2 ? yanlislar.length : hatalar.length;
    Widget bolumCip(int i, String ad, IconData icon) => ChoiceChip(
          key: ValueKey('hata-bolum-$i'),
          avatar: Icon(icon, size: 16, color: _bolum == i ? Colors.white : c.accInk),
          label: Text(ad),
          selected: _bolum == i,
          showCheckmark: false,
          selectedColor: c.btn,
          backgroundColor: c.card,
          side: BorderSide(color: _bolum == i ? c.btn : c.line),
          labelStyle: TextStyle(fontWeight: FontWeight.w800, color: _bolum == i ? Colors.white : c.ink),
          onSelected: (_) => setState(() => _bolum = i),
        );
    return PageBody(max: 900, children: [
      Text(
        tr('Görevde en sık yapılan hatalar ve sınavlarda en çok karıştırılan bilgiler; her biri doğrusu ve resmî dayanağıyla.'),
        style: TextStyle(color: c.sub, height: 1.4),
      ),
      const SizedBox(height: 10),
      Wrap(spacing: 8, runSpacing: 8, children: [
        bolumCip(0, tr('Sahada · {0}', [kollukHatalari.where((h) => h.yer == HataYeri.saha).length]), Icons.directions_walk_rounded),
        bolumCip(1, tr('Masada · {0}', [kollukHatalari.where((h) => h.yer == HataYeri.masa).length]), Icons.edit_note_rounded),
        bolumCip(2, tr('Doğru bilinen yanlışlar · {0}', [yanlisBilinenler.length]), Icons.lightbulb_outline_rounded),
      ]),
      const SizedBox(height: 10),
      Row(children: [
        Expanded(
          child: FilledButton.icon(
            onPressed: () => _push(
                context,
                HapScreen(
                  title: _bolum == 2 ? tr('Doğru bilinen yanlışlar') : tr('Sık yapılan hatalar'),
                  haps: _bolum == 2 ? yanlisHaplari(teskilat: _teskilat) : kollukHataHaplari(yer: yer, teskilat: _teskilat),
                )),
            icon: const Icon(Icons.style_outlined),
            label: Text(tr('Kartlarla çalış')),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () => kollukTestSec(context, title: tr('Doğru mu, yanlış mı?'), enFazla: yanlisBilinenler.where((y) => y.ilgili(_teskilat)).length, uret: (n) => yanlisTesti(n, teskilat: _teskilat)),
            icon: const Icon(Icons.quiz_outlined),
            label: Text(tr('Doğru mu, yanlış mı?')),
          ),
        ),
      ]),
      const SizedBox(height: 12),
      TextField(
        key: const ValueKey('kolluk-hata-ara'),
        onChanged: (v) => setState(() => _q = v),
        decoration: InputDecoration(prefixIcon: const Icon(Icons.search_rounded), hintText: tr('Ara: arama, gözaltı, müdafi, disiplin…'), hintMaxLines: 8),
      ),
      const SizedBox(height: 10),
      SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(children: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(label: Text(tr('Tüm teşkilatlar')), selected: _teskilat == null, onSelected: (_) => setState(() => _teskilat = null)),
          ),
          for (final t in kollukTeskilatlari)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(
                key: ValueKey('hata-teskilat-${t.id}'),
                avatar: Icon(teskilatSimge(t.id), size: 16),
                label: Text(t.ad.split(' (').first),
                selected: _teskilat == t.id,
                onSelected: (_) => setState(() => _teskilat = _teskilat == t.id ? null : t.id),
              ),
            ),
        ]),
      ),
      const SizedBox(height: 10),
      Text(tr('{0} madde', [sayi]), style: TextStyle(color: c.sub, fontWeight: FontWeight.w700)),
      const SizedBox(height: 6),
      if (_bolum == 2)
        for (final y in yanlislar) ...[YanlisKarti(yanlis: y), const SizedBox(height: 8)]
      else
        for (final h in hatalar) ...[HataKarti(hata: h), const SizedBox(height: 8)],
      if (sayi == 0)
        Padding(
          padding: const EdgeInsets.all(16),
          child: Text(tr('Sonuç yok.'), textAlign: TextAlign.center, style: TextStyle(color: c.sub)),
        ),
    ]);
  }
}

/// Ayrı sayfa olarak hatalar (teşkilat ayrıntısından açılır).
class KollukHatalarScreen extends StatelessWidget {
  final String? teskilat;
  final int bolum;
  const KollukHatalarScreen({super.key, this.teskilat, this.bolum = 0});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: FitText(tr('Hatalar ve yanlışlar'), maxLines: 2), actions: [
          PdfButton(
            onPressed: () => PdfExport.document(context, tr('Hatalar ve yanlışlar'), hatalarPdf(
              [for (final h in kollukHatalari) if (h.ilgili(teskilat)) h],
              [for (final y in yanlisBilinenler) if (y.ilgili(teskilat)) y],
            )),
          ),
        ]),
        body: KollukHatalarSekmesi(teskilat: teskilat, bolum: bolum),
      );
}
