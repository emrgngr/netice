import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import 'kolluk_duyuru_screen.dart';
import 'theme.dart';
import 'widgets.dart';

/// Aday ön kontrolü: boy-kilo (VKİ) hesaplayıcı ve renk görme ön testi.
/// Bilgiler cihazdan çıkmaz; sonuçlar tıbbi tanı ya da resmî karar değildir.
class KollukAdayKontrolScreen extends StatelessWidget {
  final int sekme;
  const KollukAdayKontrolScreen({super.key, this.sekme = 0});

  static Future<void> open(BuildContext context, {int sekme = 0}) =>
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => KollukAdayKontrolScreen(sekme: sekme)));

  @override
  Widget build(BuildContext context) => DefaultTabController(
        length: 2,
        initialIndex: sekme,
        child: Scaffold(
          appBar: AppBar(
            title: FitText(tr('Aday ön kontrolü'), maxLines: 2),
            bottom: TabBar(tabs: [
              Tab(icon: const Icon(Icons.monitor_weight_outlined), text: tr('Boy ve kilo')),
              Tab(icon: const Icon(Icons.palette_outlined), text: tr('Renk görme')),
            ]),
          ),
          body: const TabBarView(children: [VkiHesaplayici(), RenkGormeTesti()]),
        ),
      );
}

// =============================================================================
// Boy – kilo – VKİ

/// Vücut kitle indeksi: kilo (kg) / boy (m)².
double vki(double boyCm, double kiloKg) => kiloKg / math.pow(boyCm / 100, 2);

/// Dünya Sağlık Örgütü yetişkin sınıflaması.
String vkiSinifi(double v) => v < 18.5
    ? 'Zayıf'
    : v < 25
        ? 'Normal'
        : v < 30
            ? 'Fazla kilolu'
            : 'Obez';

class VkiHesaplayici extends StatefulWidget {
  const VkiHesaplayici({super.key});

  @override
  State<VkiHesaplayici> createState() => _VkiHesaplayiciState();
}

class _VkiHesaplayiciState extends State<VkiHesaplayici> {
  // Ekran kapanıp açılınca girilenler kalsın (yalnız bu oturumda, cihazda).
  static final _boy = TextEditingController();
  static final _kilo = TextEditingController();
  static final _ilanBoy = TextEditingController();
  static final _ilanAlt = TextEditingController();
  static final _ilanUst = TextEditingController();

  double? _say(TextEditingController t) => double.tryParse(t.text.trim().replaceAll(',', '.'));

  String _f(double v, [int k = 1]) => v.toStringAsFixed(k).replaceAll('.', ',');

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final boy = _say(_boy), kilo = _say(_kilo);
    final gecerli = boy != null && kilo != null && boy >= 100 && boy <= 250 && kilo >= 25 && kilo <= 300;
    final v = gecerli ? vki(boy, kilo) : null;
    final ilanBoy = _say(_ilanBoy), alt = _say(_ilanAlt), ust = _say(_ilanUst);
    Widget alan(TextEditingController t, String etiket, String son, String anahtar) => TextField(
          key: ValueKey(anahtar),
          controller: t,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          onChanged: (_) => setState(() {}),
          decoration: InputDecoration(labelText: etiket, suffixText: son, border: const OutlineInputBorder()),
        );
    return PageBody(max: 820, children: [
      SCard(
        gradient: heroGradient(c),
        art: 'uygun',
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(tr('Boy, kilo ve VKİ'), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 20)),
          const SizedBox(height: 6),
          Text(
            tr('Boyunu ve kilonu yaz; vücut kitle indeksin hesaplanır. Sınav ilanındaki boy ve VKİ şartını da yazarsan uyup uymadığını görürsün. Bilgiler cihazından çıkmaz.'),
            style: TextStyle(color: Colors.white.withValues(alpha: .9), height: 1.4),
          ),
        ]),
      ),
      const SizedBox(height: 14),
      Row(children: [
        Expanded(child: alan(_boy, tr('Boy'), 'cm', 'vki-boy')),
        const SizedBox(width: 10),
        Expanded(child: alan(_kilo, tr('Kilo'), 'kg', 'vki-kilo')),
      ]),
      const SizedBox(height: 12),
      if (v != null)
        SCard(
          key: const ValueKey('vki-sonuc'),
          child: Row(children: [
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(tr('VKİ'), style: TextStyle(color: c.sub, fontWeight: FontWeight.w700)),
              Text(_f(v), style: TextStyle(color: c.ink, fontWeight: FontWeight.w900, fontSize: 34)),
            ]),
            const SizedBox(width: 18),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(tr(vkiSinifi(v)), style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: 17)),
                const SizedBox(height: 4),
                Text(
                  tr('Dünya Sağlık Örgütü sınıflaması: 18,5 altı zayıf, 18,5–24,9 normal, 25–29,9 fazla kilolu, 30 ve üzeri obez.'),
                  style: TextStyle(color: c.sub, fontSize: 12.5, height: 1.35),
                ),
              ]),
            ),
          ]),
        )
      else
        Text(tr('Boyu santimetre (ör. 175), kiloyu kilogram (ör. 72) olarak yaz.'), style: TextStyle(color: c.sub)),
      SectionTitle(tr('İlandaki şart'), action: tr('Son ilanlar'), onAction: () => KollukDuyuruScreen.open(context)),
      Text(
        tr('Boy ve VKİ sınırları kuruma, cinsiyete ve yıla göre değişir; resmî ilanda ya da sınav kılavuzunda yazanı gir.'),
        style: TextStyle(color: c.sub, height: 1.4),
      ),
      const SizedBox(height: 10),
      alan(_ilanBoy, tr('En az boy'), 'cm', 'vki-ilan-boy'),
      const SizedBox(height: 10),
      Row(children: [
        Expanded(child: alan(_ilanAlt, tr('VKİ en az'), '', 'vki-ilan-alt')),
        const SizedBox(width: 10),
        Expanded(child: alan(_ilanUst, tr('VKİ en çok'), '', 'vki-ilan-ust')),
      ]),
      const SizedBox(height: 12),
      if (v != null && (ilanBoy != null || alt != null || ust != null)) ...[
        if (ilanBoy != null)
          _SartSonuc(ok: boy! >= ilanBoy, metin: boy >= ilanBoy ? tr('Boy şartını karşılıyorsun.') : tr('Boy şartı için {0} cm eksik.', [_f(ilanBoy - boy, 0)])),
        if (alt != null)
          _SartSonuc(
              ok: v >= alt,
              metin: v >= alt
                  ? tr('VKİ alt sınırını karşılıyorsun.')
                  : tr('VKİ alt sınırı için yaklaşık {0} kg alman gerekir.', [_f(alt * math.pow(boy! / 100, 2) - kilo!)])),
        if (ust != null)
          _SartSonuc(
              ok: v <= ust,
              metin: v <= ust
                  ? tr('VKİ üst sınırının altındasın.')
                  : tr('VKİ üst sınırı için yaklaşık {0} kg vermen gerekir.', [_f(kilo! - ust * math.pow(boy! / 100, 2))])),
      ],
      const SizedBox(height: 10),
      Text(
        tr('Sonuç ön bilgidir; kesin ölçüm ve karar sınav günündeki komisyona ve sağlık kuruluna aittir.'),
        style: TextStyle(color: c.sub, fontSize: 12.5, height: 1.4),
      ),
    ]);
  }
}

class _SartSonuc extends StatelessWidget {
  final bool ok;
  final String metin;
  const _SartSonuc({required this.ok, required this.metin});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(children: [
        Icon(ok ? Icons.check_circle_rounded : Icons.error_outline_rounded, color: ok ? c.good : c.warn),
        const SizedBox(width: 8),
        Expanded(child: Text(metin, style: TextStyle(color: c.ink, fontWeight: FontWeight.w600))),
      ]),
    );
  }
}

// =============================================================================
// Renk görme ön testi (uygulamanın kendi ürettiği noktalı plakalar)

/// 5×7 nokta harf yazısında rakamlar (her satır 5 bit, soldan sağa).
const _rakamlar = <List<String>>[
  ['01110', '10001', '10011', '10101', '11001', '10001', '01110'], // 0
  ['00100', '01100', '00100', '00100', '00100', '00100', '01110'], // 1
  ['01110', '10001', '00001', '00010', '00100', '01000', '11111'], // 2
  ['11110', '00001', '00001', '01110', '00001', '00001', '11110'], // 3
  ['00010', '00110', '01010', '10010', '11111', '00010', '00010'], // 4
  ['11111', '10000', '11110', '00001', '00001', '10001', '01110'], // 5
  ['00110', '01000', '10000', '11110', '10001', '10001', '01110'], // 6
  ['11111', '00001', '00010', '00100', '01000', '01000', '01000'], // 7
  ['01110', '10001', '10001', '01110', '10001', '10001', '01110'], // 8
  ['01110', '10001', '10001', '01111', '00001', '00010', '01100'], // 9
];

class RenkPlaka {
  final int sayi;

  /// Kontrol plakası: renk görmesi ne olursa olsun herkesin okuması beklenir.
  final bool kontrol;
  final List<int> secenekler;
  const RenkPlaka(this.sayi, this.secenekler, {this.kontrol = false});
}

const renkPlakalari = [
  RenkPlaka(12, [12, 17, 72], kontrol: true),
  RenkPlaka(8, [8, 3, 6]),
  RenkPlaka(29, [29, 70, 20]),
  RenkPlaka(74, [74, 21, 71]),
  RenkPlaka(5, [5, 2, 6]),
  RenkPlaka(45, [45, 15, 46]),
  RenkPlaka(97, [97, 37, 91]),
  RenkPlaka(6, [6, 5, 8]),
];

class RenkGormeTesti extends StatefulWidget {
  const RenkGormeTesti({super.key});

  @override
  State<RenkGormeTesti> createState() => _RenkGormeTestiState();
}

class _RenkGormeTestiState extends State<RenkGormeTesti> {
  int _i = -1; // -1: giriş
  final _cevap = <int?>[];

  void _yanit(int? x) => setState(() {
        _cevap.add(x);
        _i++;
      });

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    if (_i < 0) {
      return PageBody(max: 760, children: [
        SCard(
          gradient: heroGradient(c),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(tr('Renk görme ön testi'), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 20)),
            const SizedBox(height: 6),
            Text(
              tr('{0} noktalı plakada gizli sayıyı bul. Kolluk ve askerî okulların sağlık muayenesinde renk görme bakılır; bu test yalnız ön fikir verir.', [renkPlakalari.length]),
              style: TextStyle(color: Colors.white.withValues(alpha: .9), height: 1.4),
            ),
          ]),
        ),
        const SizedBox(height: 12),
        for (final m in [
          tr('Ekran parlaklığını artır, gece modunu ve mavi ışık süzgecini kapat.'),
          tr('Telefonu kol mesafesinde tut; her plakaya 3–5 saniye bak.'),
          tr('Gözlük ya da lens kullanıyorsan tak.'),
        ])
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Icon(Icons.check_rounded, size: 18, color: c.accInk),
              const SizedBox(width: 8),
              Expanded(child: Text(m, style: TextStyle(color: c.ink, height: 1.4))),
            ]),
          ),
        const SizedBox(height: 10),
        FilledButton.icon(
          key: const ValueKey('renk-basla'),
          onPressed: () => setState(() {
            _cevap.clear();
            _i = 0;
          }),
          icon: const Icon(Icons.play_arrow_rounded),
          label: Text(tr('Teste başla')),
        ),
        const SizedBox(height: 12),
        Text(
          tr('Bu bir tıbbi tanı değildir. Ekran renkleri cihaza göre değişir; kesin sonuç için göz hekimine ve resmî sağlık kuruluna başvur.'),
          style: TextStyle(color: c.sub, fontSize: 12.5, height: 1.4),
        ),
      ]);
    }
    if (_i >= renkPlakalari.length) return _sonuc(c);
    final p = renkPlakalari[_i];
    return PageBody(max: 620, children: [
      Text(tr('Plaka {0}/{1}', [_i + 1, renkPlakalari.length]), style: TextStyle(color: c.sub, fontWeight: FontWeight.w700)),
      const SizedBox(height: 10),
      Center(
        child: LayoutBuilder(builder: (context, box) {
          final d = math.min(box.maxWidth, 360.0);
          return SizedBox(
            key: ValueKey('renk-plaka-$_i'),
            width: d,
            height: d,
            child: CustomPaint(painter: RenkPlakaCizer(p.sayi, tohum: 17 + _i * 31, kontrol: p.kontrol)),
          );
        }),
      ),
      const SizedBox(height: 16),
      Text(tr('Hangi sayıyı görüyorsun?'), textAlign: TextAlign.center, style: TextStyle(color: c.ink, fontWeight: FontWeight.w800, fontSize: 17)),
      const SizedBox(height: 10),
      Wrap(alignment: WrapAlignment.center, spacing: 10, runSpacing: 10, children: [
        for (final x in [...p.secenekler]..sort())
          SizedBox(width: 86, child: OutlinedButton(onPressed: () => _yanit(x), child: Text('$x', style: const TextStyle(fontSize: 18)))),
        OutlinedButton(onPressed: () => _yanit(null), child: Text(tr('Sayı görmüyorum'))),
      ]),
    ]);
  }

  Widget _sonuc(SinavColors c) {
    var dogru = 0, kontrolHata = false;
    for (final (i, p) in renkPlakalari.indexed) {
      final ok = _cevap[i] == p.sayi;
      if (ok) dogru++;
      if (p.kontrol && !ok) kontrolHata = true;
    }
    final tam = dogru == renkPlakalari.length;
    final mesaj = kontrolHata
        ? tr('Herkesin görmesi beklenen ilk plakayı okuyamadın; ekran ayarlarını kontrol edip testi tekrarla.')
        : tam
            ? tr('Tüm plakaları doğru okudun.')
            : tr('Bazı plakaları okumakta zorlandın. Bu bir tanı değildir; başvurudan önce bir göz hekimine görünmen iyi olur.');
    return PageBody(max: 620, children: [
      SCard(
        key: const ValueKey('renk-sonuc'),
        child: Column(children: [
          Icon(tam ? Icons.verified_rounded : Icons.visibility_outlined, size: 56, color: tam ? c.good : c.accInk),
          const SizedBox(height: 8),
          Text(tr('{0}/{1} plaka doğru', [dogru, renkPlakalari.length]), style: TextStyle(color: c.ink, fontWeight: FontWeight.w900, fontSize: 22)),
          const SizedBox(height: 6),
          Text(mesaj, textAlign: TextAlign.center, style: TextStyle(color: c.sub, height: 1.4)),
        ]),
      ),
      const SizedBox(height: 12),
      OutlinedButton.icon(
        onPressed: () => setState(() {
          _cevap.clear();
          _i = 0;
        }),
        icon: const Icon(Icons.replay_rounded),
        label: Text(tr('Tekrar dene')),
      ),
    ]);
  }
}

/// Noktalı renk plakası: daire içinde rastgele (tohumlu) noktalar; sayının
/// hücrelerine düşen noktalar turuncu-kırmızı, diğerleri yeşil-zeytin tonlarında.
/// Kontrol plakasında sayı koyu, zemin açık renktedir.
class RenkPlakaCizer extends CustomPainter {
  final int sayi;
  final int tohum;
  final bool kontrol;
  RenkPlakaCizer(this.sayi, {required this.tohum, this.kontrol = false});

  static const _sekil = [Color(0xFFE2703A), Color(0xFFD9622B), Color(0xFFEE8A4E), Color(0xFFCC5A3C), Color(0xFFE88B5A)];
  static const _zemin = [Color(0xFF8FA44A), Color(0xFFA3B35A), Color(0xFF7C9A45), Color(0xFFB2B866), Color(0xFF98A955)];
  static const _kontrolSekil = [Color(0xFF2B3A67), Color(0xFF1F2E5A), Color(0xFF34457A)];
  static const _kontrolZemin = [Color(0xFFE9E1CF), Color(0xFFDCD3BF), Color(0xFFF1EADB)];

  /// Sayının hücre ızgarası (her rakam 5 sütun, arada 1 boşluk; 7 satır).
  List<List<bool>> get _izgara {
    final r = '$sayi'.split('').map((x) => _rakamlar[int.parse(x)]).toList();
    final sut = r.length * 5 + (r.length - 1);
    return [
      for (var y = 0; y < 7; y++)
        [
          for (var x = 0; x < sut; x++)
            () {
              final k = x ~/ 6, i = x % 6;
              return i < 5 && r[k][y][i] == '1';
            }()
        ]
    ];
  }

  @override
  void paint(Canvas canvas, Size size) {
    final rnd = math.Random(tohum);
    final R = size.shortestSide / 2;
    final mer = Offset(size.width / 2, size.height / 2);
    // Basılı plaka gibi açık zemin: gece modunda da sayı koyu boşluklarda kaybolmaz.
    canvas.drawCircle(mer, R, Paint()..color = const Color(0xFFF6F1E4));
    final iz = _izgara;
    final sut = iz[0].length;
    // Sayının kapladığı kutu: yükseklik çapın %56'sı, en orantılı.
    final h = R * 1.12, w = math.min(R * 1.5, h * sut / 7 * .95);
    final kutu = Rect.fromCenter(center: mer, width: w, height: h);
    bool icinde(Offset p) {
      if (!kutu.contains(p)) return false;
      final x = ((p.dx - kutu.left) / kutu.width * sut).floor().clamp(0, sut - 1);
      final y = ((p.dy - kutu.top) / kutu.height * 7).floor().clamp(0, 6);
      return iz[y][x];
    }

    final noktalar = <(Offset, double)>[];
    var deneme = 0;
    while (noktalar.length < 900 && deneme < 30000) {
      deneme++;
      final a = rnd.nextDouble() * math.pi * 2, rr = math.sqrt(rnd.nextDouble()) * (R - 4);
      final p = mer + Offset(math.cos(a) * rr, math.sin(a) * rr);
      final r = R * (.018 + rnd.nextDouble() * .03);
      if ((p - mer).distance + r > R) continue;
      var bos = true;
      for (final (q, qr) in noktalar) {
        if ((p - q).distance < r + qr + 1) {
          bos = false;
          break;
        }
      }
      if (bos) noktalar.add((p, r));
    }
    final paint = Paint()..isAntiAlias = true;
    for (final (p, r) in noktalar) {
      final s = icinde(p);
      final pal = kontrol ? (s ? _kontrolSekil : _kontrolZemin) : (s ? _sekil : _zemin);
      paint.color = pal[rnd.nextInt(pal.length)];
      canvas.drawCircle(p, r, paint);
    }
  }

  @override
  bool shouldRepaint(RenkPlakaCizer old) => old.sayi != sayi || old.tohum != tohum || old.kontrol != kontrol;
}
