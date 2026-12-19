import 'package:material_ui/material_ui.dart';

import '../core/kolluk_senaryo.dart';
import '../core/models.dart';
import '../l10n/l10n.dart';
import 'kolluk_kutuphane_screen.dart';
import 'pdf_export_sheet.dart';
import 'theme.dart';
import 'widgets.dart';

/// Saha senaryoları listesi: "Olay yerinde ne yapardın?"
class KollukSenaryoScreen extends StatefulWidget {
  const KollukSenaryoScreen({super.key});

  static Future<void> open(BuildContext context) =>
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => const KollukSenaryoScreen()));

  /// Bu oturumda tamamlanan senaryoların doğru sayısı (senaryo kimliği → doğru adım sayısı).
  static final sonuclar = <String, int>{};

  @override
  State<KollukSenaryoScreen> createState() => _KollukSenaryoScreenState();
}

class _KollukSenaryoScreenState extends State<KollukSenaryoScreen> {
  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final adim = kollukSenaryolari.fold<int>(0, (a, s) => a + s.adimlar.length);
    return Scaffold(
      appBar: AppBar(title: FitText(tr('Saha senaryoları'), maxLines: 2), actions: [
        PdfButton(
          onPressed: () => PdfExport.questions(context, tr('Saha senaryoları'), [for (final x in kollukSenaryolari) ...senaryoSorulari(x, olayIle: true)]),
        ),
      ]),
      body: PageBody(max: 900, children: [
        SCard(
          key: const ValueKey('senaryo-ust'),
          gradient: heroGradient(c),
          art: 'kolluk',
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(tr('Olay yerinde ne yapardın?'), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 21)),
            const SizedBox(height: 6),
            Text(
              tr('{0} olay, {1} karar anı. Her seçeneğin gerekçesi resmî metindeki maddeye bağlı; dokununca kütüphanede o madde açılır.', [kollukSenaryolari.length, adim]),
              style: TextStyle(color: Colors.white.withValues(alpha: .9), height: 1.4),
            ),
          ]),
        ),
        const SizedBox(height: 6),
        for (final s in kollukSenaryolari)
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: SCard(
              key: ValueKey('senaryo-${s.id}'),
              onTap: () async {
                await Navigator.of(context).push(MaterialPageRoute(builder: (_) => KollukSenaryoOyna(senaryo: s)));
                if (mounted) setState(() {});
              },
              child: Row(children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(color: c.accSoft, shape: BoxShape.circle),
                  child: Icon(Icons.local_police_outlined, color: c.accInk),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(tr(s.baslik), style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: 16)),
                    const SizedBox(height: 2),
                    Text(tr('{0} · {1} adım', [tr(s.kimin), s.adimlar.length]), style: TextStyle(color: c.sub, fontSize: 13)),
                  ]),
                ),
                if (KollukSenaryoScreen.sonuclar[s.id] case final d?)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: d == s.adimlar.length ? c.good : c.accSoft,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text('$d/${s.adimlar.length}',
                        style: TextStyle(color: d == s.adimlar.length ? Colors.white : c.accInk, fontWeight: FontWeight.w800)),
                  )
                else
                  Icon(Icons.chevron_right_rounded, color: c.sub),
              ]),
            ),
          ),
        const SizedBox(height: 14),
        Text(
          tr('Olaylar kurgudur. Açıklamalar resmî metinlerin özetidir; uygulamada kütüphanedeki tam metin ve amirlerinizin talimatı esastır.'),
          style: TextStyle(color: c.sub, fontSize: 12.5, height: 1.4),
        ),
      ]),
    );
  }
}

/// Tek senaryo: olay, adım adım karar, açıklama ve dayanak.
/// Senaryonun adımları PDF'te soru olur: doğru seçenek cevap anahtarında,
/// açıklama ve dayanak madde çözümlerde. [olayIle]: ilk sorunun başında olay
/// metni (birden çok senaryo tek belgede).
List<Question> senaryoSorulari(KollukSenaryo s, {bool olayIle = false}) => [
      for (final (i, a) in s.adimlar.indexed)
        Question(
          'senaryo_${s.id}_$i',
          [
            if (olayIle && i == 0) '**${tr(s.baslik)}** · *${tr(s.olay)}*\n\n',
            tr(a.soru),
          ].join(),
          [for (final x in a.secenekler) tr(x.metin)],
          a.secenekler.indexWhere((x) => x.dogru).clamp(0, a.secenekler.length - 1),
          [for (final x in a.secenekler) if (x.dogru) tr(x.aciklama)].join(' '),
          source: '${senaryoKaynakAdlari[a.kanun] ?? a.kanun} ${a.madde}',
        ),
    ];

class KollukSenaryoOyna extends StatefulWidget {
  final KollukSenaryo senaryo;
  const KollukSenaryoOyna({super.key, required this.senaryo});

  @override
  State<KollukSenaryoOyna> createState() => _KollukSenaryoOynaState();
}

class _KollukSenaryoOynaState extends State<KollukSenaryoOyna> {
  int _adim = 0;
  int? _secim;
  int _dogru = 0;
  bool _bitti = false;

  KollukSenaryo get s => widget.senaryo;

  void _sec(int i) {
    if (_secim != null) return;
    setState(() {
      _secim = i;
      if (s.adimlar[_adim].secenekler[i].dogru) _dogru++;
    });
  }

  void _ileri() {
    setState(() {
      if (_adim + 1 >= s.adimlar.length) {
        _bitti = true;
        KollukSenaryoScreen.sonuclar[s.id] = _dogru;
      } else {
        _adim++;
        _secim = null;
      }
    });
  }

  void _bastan() => setState(() {
        _adim = 0;
        _secim = null;
        _dogru = 0;
        _bitti = false;
      });

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Scaffold(
      appBar: AppBar(title: FitText(tr(s.baslik), maxLines: 2), actions: [
        PdfButton(onPressed: () => PdfExport.questions(context, tr(s.baslik), senaryoSorulari(s), subtitle: tr(s.olay))),
      ]),
      body: PageBody(max: 820, children: [
        SCard(
          gradient: heroGradient(c),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              const Icon(Icons.campaign_outlined, color: Color(0xFFF6DC8C), size: 20),
              const SizedBox(width: 8),
              Text(tr('Olay'), style: const TextStyle(color: Color(0xFFF6DC8C), fontWeight: FontWeight.w800)),
              const Spacer(),
              if (!_bitti)
                Text(tr('Adım {0}/{1}', [_adim + 1, s.adimlar.length]),
                    style: TextStyle(color: Colors.white.withValues(alpha: .85), fontWeight: FontWeight.w700)),
            ]),
            const SizedBox(height: 8),
            Text(tr(s.olay), style: const TextStyle(color: Colors.white, height: 1.45, fontSize: 15.5)),
          ]),
        ),
        const SizedBox(height: 14),
        if (_bitti) _sonuc(c) else ..._adimGovde(c),
      ]),
    );
  }

  List<Widget> _adimGovde(SinavColors c) {
    final a = s.adimlar[_adim];
    return [
      Text(tr(a.soru), style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: 17, height: 1.35)),
      const SizedBox(height: 10),
      for (final (i, x) in a.secenekler.indexed)
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: _SecenekKarti(
            key: ValueKey('senaryo-secenek-$i'),
            harf: String.fromCharCode(65 + i),
            secenek: x,
            durum: _secim == null
                ? _Durum.bos
                : x.dogru
                    ? _Durum.dogru
                    : (_secim == i ? _Durum.yanlis : _Durum.soluk),
            onTap: () => _sec(i),
          ),
        ),
      if (_secim != null) ...[
        const SizedBox(height: 4),
        SCard(
          color: c.accSoft,
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Icon(a.secenekler[_secim!].dogru ? Icons.check_circle_rounded : Icons.info_outline_rounded,
                  color: a.secenekler[_secim!].dogru ? c.good : c.warn),
              const SizedBox(width: 8),
              Text(a.secenekler[_secim!].dogru ? tr('Doğru karar') : tr('Bu kez olmadı'),
                  style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: 16)),
            ]),
            const SizedBox(height: 8),
            Text(tr(a.secenekler[_secim!].aciklama), style: TextStyle(color: c.ink, height: 1.45)),
            if (!a.secenekler[_secim!].dogru) ...[
              const SizedBox(height: 8),
              Text(tr('Doğrusu: {0}', [tr(a.secenekler.firstWhere((x) => x.dogru).metin)]),
                  style: TextStyle(color: c.ink, fontWeight: FontWeight.w700, height: 1.4)),
            ],
            const SizedBox(height: 10),
            InkWell(
              key: const ValueKey('senaryo-dayanak'),
              onTap: () => KollukMevzuatScreen.openId(context, a.kanun, maddeNo: a.maddeNo),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                Icon(Icons.gavel_rounded, size: 16, color: c.accInk),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(tr('Dayanak: {0} {1} · resmî metni aç', [senaryoKaynakAdlari[a.kanun] ?? a.kanun, a.madde]),
                      style: TextStyle(color: c.accInk, fontWeight: FontWeight.w700, decoration: TextDecoration.underline)),
                ),
              ]),
            ),
          ]),
        ),
        const SizedBox(height: 12),
        FilledButton.icon(
          key: const ValueKey('senaryo-ileri'),
          onPressed: _ileri,
          icon: Icon(_adim + 1 >= s.adimlar.length ? Icons.flag_rounded : Icons.arrow_forward_rounded),
          label: Text(_adim + 1 >= s.adimlar.length ? tr('Sonucu gör') : tr('Sonraki adım')),
        ),
      ],
    ];
  }

  Widget _sonuc(SinavColors c) {
    final tam = _dogru == s.adimlar.length;
    final sonraki = kollukSenaryolari.indexWhere((x) => x.id == s.id) + 1;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      SCard(
        child: Column(children: [
          Icon(tam ? Icons.verified_rounded : Icons.school_outlined, size: 56, color: tam ? c.good : c.accInk),
          const SizedBox(height: 8),
          Text(tr('{0}/{1} doğru karar', [_dogru, s.adimlar.length]),
              style: TextStyle(color: c.ink, fontWeight: FontWeight.w900, fontSize: 22)),
          const SizedBox(height: 6),
          Text(
            tam ? tr('Tüm adımlarda mevzuata uygun karar verdin.') : tr('Açıklamaları ve dayanak maddeleri bir kez daha oku, sonra tekrar dene.'),
            textAlign: TextAlign.center,
            style: TextStyle(color: c.sub, height: 1.4),
          ),
        ]),
      ),
      const SizedBox(height: 12),
      OutlinedButton.icon(onPressed: _bastan, icon: const Icon(Icons.replay_rounded), label: Text(tr('Tekrar çöz'))),
      if (sonraki < kollukSenaryolari.length) ...[
        const SizedBox(height: 8),
        FilledButton.icon(
          onPressed: () => Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (_) => KollukSenaryoOyna(senaryo: kollukSenaryolari[sonraki]))),
          icon: const Icon(Icons.arrow_forward_rounded),
          label: Text(tr('Sonraki olay: {0}', [tr(kollukSenaryolari[sonraki].baslik)])),
        ),
      ],
    ]);
  }
}

enum _Durum { bos, dogru, yanlis, soluk }

class _SecenekKarti extends StatelessWidget {
  final String harf;
  final SenaryoSecenek secenek;
  final _Durum durum;
  final VoidCallback onTap;
  const _SecenekKarti({super.key, required this.harf, required this.secenek, required this.durum, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final (zemin, kenar, yazi) = switch (durum) {
      _Durum.dogru => (c.good, c.good, Colors.white),
      _Durum.yanlis => (c.bad, c.bad, Colors.white),
      _Durum.soluk => (c.card, c.line, c.sub),
      _Durum.bos => (c.card, c.line, c.ink),
    };
    return Material(
      color: zemin,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: kenar, width: 1.4)),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: durum == _Durum.bos ? onTap : null,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(
              width: 28,
              height: 28,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: durum == _Durum.dogru || durum == _Durum.yanlis ? Colors.white.withValues(alpha: .22) : c.accSoft,
              ),
              child: Text(harf, style: TextStyle(color: durum == _Durum.dogru || durum == _Durum.yanlis ? Colors.white : c.accInk, fontWeight: FontWeight.w900)),
            ),
            const SizedBox(width: 12),
            Expanded(child: Text(tr(secenek.metin), style: TextStyle(color: yazi, height: 1.4, fontWeight: FontWeight.w600))),
          ]),
        ),
      ),
    );
  }
}
