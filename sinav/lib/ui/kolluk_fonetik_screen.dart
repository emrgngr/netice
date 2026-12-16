import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../core/kolluk_fonetik.dart';
import '../l10n/l10n.dart';
import 'scope.dart';
import 'theme.dart';
import 'widgets.dart';
import 'word_games_screen.dart' show Speaker;

/// Telsiz fonetik alfabesi: alfabe tablosu, heceleme aracı ve hız testi.
class KollukFonetikScreen extends StatefulWidget {
  final int sekme;
  const KollukFonetikScreen({super.key, this.sekme = 0});

  static Future<void> open(BuildContext context, {int sekme = 0}) =>
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => KollukFonetikScreen(sekme: sekme)));

  /// Oturumdaki en iyi test sonucu (doğru sayısı).
  static int enIyi = 0;

  @override
  State<KollukFonetikScreen> createState() => _KollukFonetikScreenState();
}

class _KollukFonetikScreenState extends State<KollukFonetikScreen> {
  bool _nato = false;

  void _oku(List<String> parcalar) =>
      Speaker.say(parcalar.join(', '), ProgressScope.read(context).ttsRate, lang: _nato ? 'en-US' : 'tr-TR');

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return DefaultTabController(
      length: 3,
      initialIndex: widget.sekme,
      child: Scaffold(
        appBar: AppBar(
          title: Text(tr('Telsiz ve fonetik alfabe')),
          bottom: TabBar(tabs: [
            Tab(icon: const Icon(Icons.abc_rounded), text: tr('Alfabe')),
            Tab(icon: const Icon(Icons.spellcheck_rounded), text: tr('Hecele')),
            Tab(icon: const Icon(Icons.timer_outlined), text: tr('Hız testi')),
          ]),
        ),
        body: TabBarView(children: [
          _alfabe(c),
          _Hecele(nato: _nato, oku: _oku, natoDegis: (v) => setState(() => _nato = v)),
          const _HizTesti(),
        ]),
      ),
    );
  }

  Widget _natoSecici(SinavColors c) => SegmentedButton<bool>(
        segments: [
          ButtonSegment(value: false, label: Text(tr('Türkçe'))),
          ButtonSegment(value: true, label: Text(tr('Uluslararası'))),
        ],
        selected: {_nato},
        onSelectionChanged: (s) => setState(() => _nato = s.first),
      );

  Widget _alfabe(SinavColors c) => PageBody(max: 900, children: [
        SCard(
          gradient: heroGradient(c),
          art: 'kolluk',
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(tr('Telsizde harf karışmasın'), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 20)),
            const SizedBox(height: 6),
            Text(
              tr('Plaka, ad ve adresi telsizde harf harf hecelemek için Türkiye\'de yaygın fonetik alfabe ve uluslararası alfabe. Harfe dokun, sesli dinle.'),
              style: TextStyle(color: Colors.white.withValues(alpha: .9), height: 1.4),
            ),
          ]),
        ),
        const SizedBox(height: 12),
        Center(child: _natoSecici(c)),
        const SizedBox(height: 12),
        LayoutBuilder(builder: (context, box) {
          final sutun = box.maxWidth > 640 ? 4 : 3;
          final w = (box.maxWidth - (sutun - 1) * 8) / sutun;
          return Wrap(spacing: 8, runSpacing: 8, children: [
            for (final f in fonetikAlfabe)
              SizedBox(
                width: w,
                child: SCard(
                  key: ValueKey('fonetik-${f.harf}'),
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  onTap: () => _oku([_nato && f.nato.isNotEmpty ? f.nato : f.tr]),
                  child: Column(children: [
                    Text(f.harf, style: TextStyle(color: c.accInk, fontWeight: FontWeight.w900, fontSize: 24)),
                    Text(
                      _nato ? (f.nato.isEmpty ? f.tr : f.nato) : f.tr,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: c.ink, fontWeight: FontWeight.w700, fontSize: 13.5),
                    ),
                  ]),
                ),
              ),
          ]);
        }),
        const SizedBox(height: 14),
        Text(
          tr('Rakamlar tek tek okunur: 34 → "Üç, Dört". Q, W, X Türk alfabesinde yoktur, harf adıyla okunur. Biriminizin telsiz talimatı farklıysa o esastır.'),
          style: TextStyle(color: c.sub, fontSize: 12.5, height: 1.4),
        ),
      ]);
}

class _Hecele extends StatefulWidget {
  final bool nato;
  final void Function(List<String>) oku;
  final ValueChanged<bool> natoDegis;
  const _Hecele({required this.nato, required this.oku, required this.natoDegis});

  @override
  State<_Hecele> createState() => _HeceleState();
}

class _HeceleState extends State<_Hecele> {
  static final _ctl = TextEditingController(text: '06 KLK 2026');
  final _r = math.Random();

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final p = hecele(_ctl.text, nato: widget.nato);
    return PageBody(max: 820, children: [
      TextField(
        key: const ValueKey('fonetik-giris'),
        controller: _ctl,
        textCapitalization: TextCapitalization.characters,
        style: TextStyle(color: c.ink, fontSize: 22, fontWeight: FontWeight.w800, letterSpacing: 1.5),
        decoration: InputDecoration(
          labelText: tr('Plaka, ad ya da adres'),
          suffixIcon: IconButton(
            tooltip: tr('Rastgele plaka'),
            icon: const Icon(Icons.casino_outlined),
            onPressed: () => setState(() => _ctl.text = rastgelePlaka(_r)),
          ),
        ),
        onChanged: (_) => setState(() {}),
      ),
      const SizedBox(height: 10),
      SwitchListTile(
        contentPadding: EdgeInsets.zero,
        value: widget.nato,
        onChanged: widget.natoDegis,
        title: Text(tr('Uluslararası alfabeyle hecele'), style: TextStyle(color: c.ink, fontWeight: FontWeight.w700)),
      ),
      const SizedBox(height: 6),
      SCard(
        key: const ValueKey('fonetik-sonuc'),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(tr('Telsizde söyleyeceğin'), style: TextStyle(color: c.sub, fontWeight: FontWeight.w700)),
          const SizedBox(height: 10),
          Wrap(spacing: 6, runSpacing: 6, children: [
            for (final x in p)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(color: c.accSoft, borderRadius: BorderRadius.circular(10)),
                child: Text(x, style: TextStyle(color: c.accInk, fontWeight: FontWeight.w800, fontSize: 16)),
              ),
          ]),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: p.isEmpty ? null : () => widget.oku(p),
            icon: const Icon(Icons.volume_up_rounded),
            label: Text(tr('Sesli dinle')),
          ),
        ]),
      ),
    ]);
  }
}

/// 10 soruluk hız testi: harfin fonetik karşılığını ya da plakanın doğru hecelemesini bul.
class _HizTesti extends StatefulWidget {
  const _HizTesti();

  @override
  State<_HizTesti> createState() => _HizTestiState();
}

class _HizSoru {
  final String soru;
  final List<String> secenekler;
  final int dogru;
  const _HizSoru(this.soru, this.secenekler, this.dogru);
}

class _HizTestiState extends State<_HizTesti> {
  static const _adet = 10;
  final _r = math.Random();
  List<_HizSoru>? _sorular;
  int _i = 0, _dogru = 0;
  int? _secim;
  final _sw = Stopwatch();

  List<_HizSoru> _uret() {
    final out = <_HizSoru>[];
    for (var n = 0; n < _adet; n++) {
      if (n % 3 == 2) {
        final p = rastgelePlaka(_r);
        final d = hecele(p).join(' · ');
        final yanlis = <String>{};
        while (yanlis.length < 3) {
          final parca = hecele(p);
          final k = _r.nextInt(parca.length);
          final f = fonetikAlfabe[_r.nextInt(fonetikAlfabe.length)].tr;
          if (f == parca[k]) continue;
          parca[k] = f;
          yanlis.add(parca.join(' · '));
        }
        final s = [d, ...yanlis]..shuffle(_r);
        out.add(_HizSoru(tr('{0} nasıl hecelenir?', [p]), s, s.indexOf(d)));
      } else {
        final f = fonetikAlfabe[_r.nextInt(fonetikAlfabe.length)];
        final diger = fonetikAlfabe.where((x) => x != f).map((x) => x.tr).toList()..shuffle(_r);
        final s = [f.tr, ...diger.take(3)]..shuffle(_r);
        out.add(_HizSoru(tr('"{0}" harfi telsizde nasıl söylenir?', [f.harf]), s, s.indexOf(f.tr)));
      }
    }
    return out;
  }

  void _basla() => setState(() {
        _sorular = _uret();
        _i = 0;
        _dogru = 0;
        _secim = null;
        _sw
          ..reset()
          ..start();
      });

  void _sec(int k) {
    if (_secim != null) return;
    setState(() {
      _secim = k;
      if (k == _sorular![_i].dogru) _dogru++;
    });
    Future.delayed(const Duration(milliseconds: 650), () {
      if (!mounted) return;
      setState(() {
        _secim = null;
        _i++;
        if (_i >= _adet) {
          _sw.stop();
          if (_dogru > KollukFonetikScreen.enIyi) KollukFonetikScreen.enIyi = _dogru;
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final s = _sorular;
    if (s == null || _i >= _adet) {
      return PageBody(max: 720, children: [
        SCard(
          child: Column(children: [
            Icon(s == null ? Icons.timer_outlined : Icons.emoji_events_outlined, size: 54, color: c.accInk),
            const SizedBox(height: 8),
            Text(
              s == null ? tr('10 soruluk hız testi') : tr('{0}/{1} doğru · {2} sn', [_dogru, _adet, (_sw.elapsedMilliseconds / 1000).toStringAsFixed(1)]),
              key: const ValueKey('fonetik-test-sonuc'),
              style: TextStyle(color: c.ink, fontWeight: FontWeight.w900, fontSize: 21),
            ),
            const SizedBox(height: 6),
            Text(
              s == null
                  ? tr('Harflerin telsiz karşılığını ve plaka hecelemesini olabildiğince hızlı bul.')
                  : tr('En iyi sonucun: {0}/{1}', [KollukFonetikScreen.enIyi, _adet]),
              textAlign: TextAlign.center,
              style: TextStyle(color: c.sub, height: 1.4),
            ),
            const SizedBox(height: 14),
            FilledButton.icon(
              key: const ValueKey('fonetik-test-basla'),
              onPressed: _basla,
              icon: const Icon(Icons.play_arrow_rounded),
              label: Text(s == null ? tr('Başla') : tr('Tekrar')),
            ),
          ]),
        ),
      ]);
    }
    final q = s[_i];
    return PageBody(max: 720, children: [
      LinearProgressIndicator(value: _i / _adet, minHeight: 6, borderRadius: BorderRadius.circular(6)),
      const SizedBox(height: 14),
      Text(q.soru, style: TextStyle(color: c.ink, fontWeight: FontWeight.w900, fontSize: 20, height: 1.3)),
      const SizedBox(height: 12),
      for (final (k, x) in q.secenekler.indexed)
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: SCard(
            key: ValueKey('fonetik-secenek-$k'),
            color: _secim == null
                ? null
                : k == q.dogru
                    ? c.good
                    : (k == _secim ? c.bad : null),
            onTap: () => _sec(k),
            child: Text(x,
                style: TextStyle(
                  color: _secim != null && (k == q.dogru || k == _secim) ? Colors.white : c.ink,
                  fontWeight: FontWeight.w700,
                  fontSize: 15.5,
                )),
          ),
        ),
    ]);
  }
}
