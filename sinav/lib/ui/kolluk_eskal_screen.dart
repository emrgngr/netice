import 'dart:async';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../core/kolluk_eskal.dart';
import '../l10n/l10n.dart';
import 'theme.dart';
import 'widgets.dart';

/// Gözlem ve eşkal hafızası: şüpheli kısa süre görünür, sonra ayrıntı sorulur.
class KollukEskalScreen extends StatefulWidget {
  /// Önizleme ve testler için sabit tohum.
  final int? tohum;
  const KollukEskalScreen({super.key, this.tohum});

  static Future<void> open(BuildContext context) =>
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => const KollukEskalScreen()));

  /// Seviye adı → en iyi yüzde (oturum boyunca).
  static final enIyi = <String, int>{};

  @override
  State<KollukEskalScreen> createState() => _KollukEskalScreenState();
}

enum _Asama { secim, goster, soru, sonuc }

class _KollukEskalScreenState extends State<KollukEskalScreen> {
  late final math.Random _r = math.Random(widget.tohum);
  _Asama _asama = _Asama.secim;
  EskalSeviye _seviye = eskalSeviyeler[1];
  EskalKisi? _kisi;
  List<EskalSoru> _sorular = const [];
  final _cevaplar = <int>[];
  int _kalan = 0;
  Timer? _t;

  @override
  void dispose() {
    _t?.cancel();
    super.dispose();
  }

  void _basla(EskalSeviye s) {
    _t?.cancel();
    setState(() {
      _seviye = s;
      _kisi = EskalKisi.rastgele(_r);
      _sorular = eskalSorulari(_kisi!, s.soru, _r);
      _cevaplar.clear();
      _kalan = s.saniye;
      _asama = _Asama.goster;
    });
    _t = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return t.cancel();
      setState(() {
        _kalan--;
        if (_kalan <= 0) {
          t.cancel();
          _asama = _Asama.soru;
        }
      });
    });
  }

  void _cevapla(int k) {
    setState(() {
      _cevaplar.add(k);
      if (_cevaplar.length >= _sorular.length) {
        _asama = _Asama.sonuc;
        final yuzde = (_dogruSayisi * 100 / _sorular.length).round();
        if (yuzde > (KollukEskalScreen.enIyi[_seviye.ad] ?? -1)) KollukEskalScreen.enIyi[_seviye.ad] = yuzde;
      }
    });
  }

  int get _dogruSayisi => [for (var i = 0; i < _cevaplar.length; i++) if (_cevaplar[i] == _sorular[i].dogru) 1].length;

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Scaffold(
      appBar: AppBar(title: FitText(tr('Gözlem ve eşkal hafızası'), maxLines: 2)),
      body: switch (_asama) {
        _Asama.secim => _secim(c),
        _Asama.goster => _goster(c),
        _Asama.soru => _soru(c),
        _Asama.sonuc => _sonuc(c),
      },
    );
  }

  Widget _secim(SinavColors c) => PageBody(max: 820, children: [
        SCard(
          gradient: heroGradient(c),
          art: 'kolluk',
          child: HeroArtRow(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(tr('Gördüğünü doğru aktar'), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 20)),
            const SizedBox(height: 6),
            Text(
              tr('Bir şüpheli ve aracı birkaç saniye görünür. Sonra kıyafet, yön, plaka ve ayırt edici izleri sorulur. Telsiz anonsu ve tanık ifadesi için gözlem gücünü geliştirir.'),
              style: TextStyle(color: Colors.white.withValues(alpha: .9), height: 1.4),
            ),
          ])),
        ),
        const SizedBox(height: 12),
        for (final s in eskalSeviyeler)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: SCard(
              key: ValueKey('eskal-${s.ad}'),
              onTap: () => _basla(s),
              child: Row(children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(color: c.accSoft, shape: BoxShape.circle),
                  child: Icon(Icons.visibility_outlined, color: c.accInk),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(tr(s.ad), style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: 16)),
                    Text(tr('{0} saniye görme · {1} soru', [s.saniye, s.soru]), style: TextStyle(color: c.sub, fontSize: 13)),
                  ]),
                ),
                if (KollukEskalScreen.enIyi[s.ad] case final y?)
                  Text('%$y', style: TextStyle(color: c.accInk, fontWeight: FontWeight.w900))
                else
                  Icon(Icons.chevron_right_rounded, color: c.sub),
              ]),
            ),
          ),
      ]);

  Widget _kart(SinavColors c, EskalKisi k) => SCard(
        key: const ValueKey('eskal-kart'),
        child: LayoutBuilder(builder: (context, box) {
          final genis = box.maxWidth > 520;
          final figur = SizedBox(
            width: genis ? 180 : 140,
            height: genis ? 260 : 210,
            child: CustomPaint(painter: EskalFigurCizer(k)),
          );
          final bilgi = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            _satir(c, Icons.cake_outlined, tr(k.yas)),
            _satir(c, Icons.height_rounded, tr('Boy: {0}', [tr(k.boy)])),
            _satir(c, Icons.checkroom_outlined, tr('{0} {1}', [tr(k.ust.ad), tr(k.ustTur)])),
            _satir(c, Icons.fingerprint_rounded, tr(k.iz)),
            _satir(c, Icons.directions_run_rounded, tr('Kaçış: {0}', [tr(k.yon)])),
            _satir(c, Icons.directions_car_outlined, tr(k.arac)),
            const SizedBox(height: 6),
            _Plaka(k.plaka),
          ]);
          return genis
              ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: [figur, const SizedBox(width: 18), Expanded(child: bilgi)])
              : Column(children: [figur, const SizedBox(height: 10), bilgi]);
        }),
      );

  Widget _satir(SinavColors c, IconData i, String t) => Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: Row(children: [
          Icon(i, size: 18, color: c.accInk),
          const SizedBox(width: 8),
          Expanded(child: Text(t, style: TextStyle(color: c.ink, fontWeight: FontWeight.w700, fontSize: 15))),
        ]),
      );

  Widget _goster(SinavColors c) => PageBody(max: 820, children: [
        Row(children: [
          Text(tr('Dikkatle bak'), style: TextStyle(color: c.ink, fontWeight: FontWeight.w900, fontSize: 18)),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(color: c.btn, borderRadius: BorderRadius.circular(20)),
            child: Text(tr('{0} sn', [_kalan]), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900)),
          ),
        ]),
        const SizedBox(height: 8),
        LinearProgressIndicator(value: _kalan / _seviye.saniye, minHeight: 6, borderRadius: BorderRadius.circular(6)),
        const SizedBox(height: 12),
        _kart(c, _kisi!),
        const SizedBox(height: 10),
        OutlinedButton.icon(
          key: const ValueKey('eskal-hazirim'),
          onPressed: () {
            _t?.cancel();
            setState(() => _asama = _Asama.soru);
          },
          icon: const Icon(Icons.done_rounded),
          label: Text(tr('Hazırım, sorulara geç')),
        ),
      ]);

  Widget _soru(SinavColors c) {
    final i = _cevaplar.length;
    final q = _sorular[i];
    return PageBody(max: 720, children: [
      Text(tr('Soru {0}/{1}', [i + 1, _sorular.length]), style: TextStyle(color: c.sub, fontWeight: FontWeight.w700)),
      const SizedBox(height: 6),
      Text(tr(q.soru), style: TextStyle(color: c.ink, fontWeight: FontWeight.w900, fontSize: 20)),
      const SizedBox(height: 12),
      for (final (k, x) in q.secenekler.indexed)
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: SCard(
            key: ValueKey('eskal-secenek-$k'),
            onTap: () => _cevapla(k),
            child: Text(tr(x), style: TextStyle(color: c.ink, fontWeight: FontWeight.w700, fontSize: 16)),
          ),
        ),
    ]);
  }

  Widget _sonuc(SinavColors c) {
    final d = _dogruSayisi;
    final n = _sorular.length;
    return PageBody(max: 820, children: [
      SCard(
        key: const ValueKey('eskal-sonuc'),
        child: Column(children: [
          Icon(d == n ? Icons.verified_rounded : Icons.visibility_outlined, size: 52, color: d == n ? c.good : c.accInk),
          const SizedBox(height: 6),
          Text(tr('{0}/{1} doğru', [d, n]), style: TextStyle(color: c.ink, fontWeight: FontWeight.w900, fontSize: 22)),
          const SizedBox(height: 4),
          Text(
            d == n
                ? tr('Kusursuz gözlem. Bir üst seviyeyi dene.')
                : tr('İpucu: önce yönü ve plakayı, sonra yukarıdan aşağı kıyafeti sırayla tekrar et.'),
            textAlign: TextAlign.center,
            style: TextStyle(color: c.sub, height: 1.4),
          ),
        ]),
      ),
      const SizedBox(height: 12),
      for (final (i, q) in _sorular.indexed)
        Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(_cevaplar[i] == q.dogru ? Icons.check_circle_rounded : Icons.cancel_rounded,
                size: 20, color: _cevaplar[i] == q.dogru ? c.good : c.bad),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                _cevaplar[i] == q.dogru
                    ? '${tr(q.soru)} ${tr(q.secenekler[q.dogru])}'
                    : tr('{0} Doğrusu: {1} (senin cevabın: {2})', [tr(q.soru), tr(q.secenekler[q.dogru]), tr(q.secenekler[_cevaplar[i]])]),
                style: TextStyle(color: c.ink, height: 1.35),
              ),
            ),
          ]),
        ),
      const SizedBox(height: 10),
      Text(tr('Gördüğün kişi'), style: TextStyle(color: c.ink, fontWeight: FontWeight.w900, fontSize: 16)),
      const SizedBox(height: 6),
      _kart(c, _kisi!),
      const SizedBox(height: 12),
      FilledButton.icon(onPressed: () => _basla(_seviye), icon: const Icon(Icons.replay_rounded), label: Text(tr('Yeni şüpheli'))),
      const SizedBox(height: 8),
      OutlinedButton(onPressed: () => setState(() => _asama = _Asama.secim), child: Text(tr('Seviye seç'))),
    ]);
  }
}

class _Plaka extends StatelessWidget {
  final String plaka;
  const _Plaka(this.plaka);

  @override
  Widget build(BuildContext context) => Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: Colors.black, width: 2),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Container(
            width: 22,
            height: 36,
            decoration: const BoxDecoration(
              color: Color(0xFF1E46A8),
              borderRadius: BorderRadius.horizontal(left: Radius.circular(3)),
            ),
            alignment: Alignment.bottomCenter,
            padding: const EdgeInsets.only(bottom: 3),
            child: const Text('TR', style: TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.w800)),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(plaka,
                style: const TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.w900, letterSpacing: 1.5)),
          ),
        ]),
      );
}

/// Ön cepheden sade şüpheli figürü: saç, üst/alt giysi rengi ve aksesuar.
class EskalFigurCizer extends CustomPainter {
  final EskalKisi k;
  EskalFigurCizer(this.k);

  @override
  void paint(Canvas canvas, Size s) {
    final w = s.width, h = s.height;
    final cx = w / 2;
    final ten = Paint()..color = const Color(0xFFE0B48E);
    final ust = Paint()..color = Color(k.ust.argb);
    final alt = Paint()..color = Color(k.alt.argb);
    final kontur = Paint()
      ..color = const Color(0x33000000)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    // Zemin gölgesi
    canvas.drawOval(Rect.fromCenter(center: Offset(cx, h * .97), width: w * .55, height: h * .04), Paint()..color = const Color(0x22000000));
    // Sırt çantası askıları arkada (gövdenin iki yanında görünür)
    if (k.aksesuar == 'sırt çantası') {
      final canta = Paint()..color = const Color(0xFF3A3F2A);
      canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(cx - w * .30, h * .30, w * .60, h * .30), const Radius.circular(10)), canta);
    }
    // Bacaklar
    final bacakUst = h * .58, bacakAlt = h * .93;
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTRB(cx - w * .17, bacakUst, cx - w * .015, bacakAlt), const Radius.circular(6)), alt);
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTRB(cx + w * .015, bacakUst, cx + w * .17, bacakAlt), const Radius.circular(6)), alt);
    // Ayakkabılar
    final ayak = Paint()..color = const Color(0xFF2A2A2A);
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTRB(cx - w * .19, bacakAlt - 4, cx - w * .01, bacakAlt + 6), const Radius.circular(4)), ayak);
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTRB(cx + w * .01, bacakAlt - 4, cx + w * .19, bacakAlt + 6), const Radius.circular(4)), ayak);
    // Kollar
    final kolW = w * .085;
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(cx - w * .27, h * .27, kolW, h * .30), const Radius.circular(8)), ust);
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(cx + w * .27 - kolW, h * .27, kolW, h * .30), const Radius.circular(8)), ust);
    canvas.drawCircle(Offset(cx - w * .27 + kolW / 2, h * .585), kolW * .55, ten);
    canvas.drawCircle(Offset(cx + w * .27 - kolW / 2, h * .585), kolW * .55, ten);
    // Gövde
    final govde = RRect.fromRectAndRadius(Rect.fromLTRB(cx - w * .19, h * .25, cx + w * .19, h * .61), const Radius.circular(14));
    canvas.drawRRect(govde, ust);
    canvas.drawRRect(govde, kontur);
    if (k.ustTur == 'kapüşonlu sweatshirt') {
      canvas.drawArc(Rect.fromCenter(center: Offset(cx, h * .25), width: w * .26, height: h * .07), 0, math.pi, false,
          Paint()
            ..color = Color(k.ust.argb).withValues(alpha: .7)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 5);
    } else if (k.ustTur == 'gömlek' || k.ustTur == 'ceket' || k.ustTur == 'mont') {
      canvas.drawLine(Offset(cx, h * .26), Offset(cx, h * .60), Paint()
        ..color = const Color(0x55000000)
        ..strokeWidth = 2);
    }
    // Boyun ve baş
    canvas.drawRect(Rect.fromLTWH(cx - w * .04, h * .20, w * .08, h * .06), ten);
    final bas = Offset(cx, h * .13);
    final r = w * .11;
    canvas.drawCircle(bas, r, ten);
    if (!k.kel) {
      canvas.drawArc(Rect.fromCircle(center: bas.translate(0, -r * .1), radius: r * 1.02), math.pi, math.pi, true, Paint()..color = Color(k.sac.argb));
    }
    if (k.iz == 'sakallı') {
      canvas.drawArc(Rect.fromCircle(center: bas, radius: r), .15, math.pi - .3, false, Paint()
        ..color = Color(k.kel ? 0xFF3A2A20 : k.sac.argb)
        ..style = PaintingStyle.stroke
        ..strokeWidth = r * .35);
    }
    // Gözler
    final goz = Paint()..color = const Color(0xFF222222);
    canvas.drawCircle(bas.translate(-r * .38, r * .05), r * .1, goz);
    canvas.drawCircle(bas.translate(r * .38, r * .05), r * .1, goz);
    if (k.aksesuar == 'gözlük') {
      final g = Paint()
        ..color = const Color(0xFF111111)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2;
      canvas.drawCircle(bas.translate(-r * .38, r * .05), r * .28, g);
      canvas.drawCircle(bas.translate(r * .38, r * .05), r * .28, g);
      canvas.drawLine(bas.translate(-r * .1, r * .05), bas.translate(r * .1, r * .05), g);
    }
    if (k.aksesuar == 'şapka') {
      final sp = Paint()..color = const Color(0xFF263238);
      canvas.drawArc(Rect.fromCircle(center: bas.translate(0, -r * .15), radius: r * 1.08), math.pi, math.pi, true, sp);
      canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(cx - r * 1.1, bas.dy - r * .25, r * 2.2, r * .22), const Radius.circular(3)), sp);
    }
  }

  @override
  bool shouldRepaint(EskalFigurCizer old) => old.k != k;
}
