part of 'bilgi_yarisi_screen.dart';

void _git(BuildContext context, Widget w) => Navigator.of(context).push(MaterialPageRoute(builder: (_) => w));

void _bildir(BuildContext context, String metin) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(metin)));

/// Yarış kipi kartı: simge, ad, kısa açıklama ve düğme.
class _ModKarti extends StatelessWidget {
  final IconData simge;
  final String ad, metin, dugme;
  final String? alt;
  final Key? dugmeKey;
  final VoidCallback? onTap;
  final Widget? ek;
  final String? art;
  const _ModKarti({required this.simge, this.art, required this.ad, required this.metin, required this.dugme, required this.onTap, this.alt, this.dugmeKey, this.ek});

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(18),
        decoration: _cam(),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          _baslik(simge, ad, art: art),
          const SizedBox(height: 8),
          Text(metin, style: TextStyle(color: Colors.white.withValues(alpha: .85), height: 1.45, fontSize: 14.5)),
          if (alt != null) ...[
            const SizedBox(height: 6),
            Text(alt!, style: const TextStyle(color: _altin, fontWeight: FontWeight.w800, fontSize: 14.5)),
          ],
          if (ek != null) ...[const SizedBox(height: 12), ek!],
          if (onTap != null) ...[
            const SizedBox(height: 14),
            OutlinedButton(key: dugmeKey, style: _camDugme(context), onPressed: onTap, child: Text(dugme, textAlign: TextAlign.center)),
          ],
        ]),
      );
}

/// Kart başlığı. [art]: Canva çizimi; yüklenemezse [simge] görünür.
Widget _baslik(IconData simge, String ad, {String? art}) => Row(children: [
      if (art == null)
        Icon(simge, color: _altin, size: 28)
      else
        ExcludeSemantics(child: CizimImage(art, size: 56, yoksa: Icon(simge, color: _altin, size: 28))),
      const SizedBox(width: 12),
      Expanded(child: Text(ad, style: const TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.w800))),
    ]);

/// Yarış sırasında üstte görünen küçük sıralama.
class _Rakip extends StatelessWidget {
  final int sira;
  final Yarismaci x;
  const _Rakip(this.sira, this.x);

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: _cam(r: 12, kenar: x.ben ? _altin : null),
        child: Text('$sira. ${x.ad} · ${fmtInt(x.puan)}', style: TextStyle(color: x.ben ? _altin : Colors.white, fontWeight: FontWeight.w700, fontSize: 13)),
      );
}

/// Sıralama satırı: sıra, ad, doğru sayısı, puan.
class _SiraSatiri extends StatelessWidget {
  final int sira, puan;
  final String ad, alt;
  final bool ben;
  const _SiraSatiri({required this.sira, required this.ad, required this.alt, required this.puan, required this.ben});

  @override
  Widget build(BuildContext context) {
    const madalya = [_altin, Color(0xFFD1D5DB), Color(0xFFD9975B)];
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: _cam(r: 16, kenar: ben ? _altin : null),
      child: Row(children: [
        Container(
          width: 32,
          height: 32,
          alignment: Alignment.center,
          decoration: BoxDecoration(shape: BoxShape.circle, color: sira <= 3 ? madalya[sira - 1] : Colors.white.withValues(alpha: .14)),
          child: FitText('$sira', maxLines: 1, style: TextStyle(color: sira <= 3 ? _koyu : Colors.white, fontWeight: FontWeight.w900, fontSize: 14)),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(ben ? '$ad · ${tr('sen')}' : ad, style: TextStyle(color: ben ? _altin : Colors.white, fontWeight: FontWeight.w800, fontSize: 15)),
            Text(alt, style: TextStyle(color: Colors.white.withValues(alpha: .78), fontSize: 12.5)),
          ]),
        ),
        const SizedBox(width: 8),
        Text(fmtInt(puan), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 17)),
      ]),
    );
  }
}

List<Widget> _siralama(YarisOdasi o) => [
      for (final (i, x) in o.yarismacilar.indexed)
        _SiraSatiri(
          sira: i + 1,
          ad: x.ad,
          ben: x.ben,
          puan: x.puan,
          alt: x.bitti ? tr('{0}/{1} doğru', [x.dogru, o.sorular.length]) : (x.cevap == 0 ? tr('Henüz başlamadı') : tr('Yarışıyor: {0}/{1}', [x.cevap, o.sorular.length])),
        ),
    ];

// ---------------------------------------------------------------------------
// Günün genel sıralaması
// ---------------------------------------------------------------------------

/// Günün (ya da hafta sonunun) sırası. Kullanıcı bir kez "katıl" deyince sonraki
/// günler kendiliğinden gönderilir; yalnız takma ad ve puan paylaşılır.
class _GunSirasi extends StatefulWidget {
  final String gun;
  final YarisSonuc sonuc;
  final int sure;
  const _GunSirasi({required this.gun, required this.sonuc, required this.sure});

  @override
  State<_GunSirasi> createState() => _GunSirasiState();
}

class _GunSirasiState extends State<_GunSirasi> {
  Map<String, dynamic>? veri;
  CommunityError? hata;
  bool yukleniyor = false;

  @override
  void initState() {
    super.initState();
    if (ProgressScope.read(context).yarisSirala) _gonder();
  }

  Future<void> _gonder() async {
    final p = ProgressScope.read(context);
    yukleniyor = true;
    hata = null;
    try {
      final v = await Community.yarisGun(p, widget.gun, BilgiYarisi.alan(p), widget.sonuc, widget.sure);
      if (mounted) setState(() => veri = v);
    } on CommunityError catch (e) {
      if (mounted) setState(() => hata = e);
    } finally {
      if (mounted) setState(() => yukleniyor = false);
    }
  }

  Future<void> _katil() async {
    if (!await ensureNick(context) || !mounted) return;
    ProgressScope.read(context).yarisSiralaAc();
    setState(() {});
    await _gonder();
  }

  @override
  Widget build(BuildContext context) {
    if (yukleniyor && veri == null) return const Padding(padding: EdgeInsets.all(12), child: Center(child: CircularProgressIndicator(color: _altin)));
    if (veri case final v?) {
      final ben = v['me'] as Map?;
      return Semantics(
        button: true,
        child: InkWell(
          key: const ValueKey('gun-sirasi'),
          borderRadius: BorderRadius.circular(18),
          onTap: () => _git(context, _GunSiralamasiScreen(veri: v)),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: _cam(r: 18, kenar: _altin),
            child: Row(children: [
              const Icon(Icons.leaderboard_rounded, color: _altin, size: 30),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(tr('Genel sıralamada {0}. sıradasın', [ben?['rank'] ?? '-']), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 16)),
                  Text(tr('{0} yarışmacı · listeyi gör', [fmtInt((v['count'] as num).toInt())]), style: TextStyle(color: Colors.white.withValues(alpha: .82), fontSize: 13.5)),
                ]),
              ),
              const Icon(Icons.chevron_right_rounded, color: Colors.white),
            ]),
          ),
        ),
      );
    }
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Text(hata?.message ?? tr('Diğer kullanıcılar arasında kaçıncısın? Yalnız takma adın ve puanın paylaşılır.'),
          textAlign: TextAlign.center, style: TextStyle(color: Colors.white.withValues(alpha: .85), height: 1.4)),
      const SizedBox(height: 10),
      OutlinedButton.icon(
        key: const ValueKey('siralamaya-katil'),
        style: _camDugme(context),
        onPressed: hata == null ? _katil : () => setState(_gonder),
        icon: Icon(hata == null ? Icons.leaderboard_rounded : Icons.refresh_rounded),
        label: Text(hata == null ? tr('Genel sıralamaya katıl') : tr('Tekrar dene'), textAlign: TextAlign.center),
      ),
    ]);
  }
}

class _GunSiralamasiScreen extends StatelessWidget {
  final Map<String, dynamic> veri;
  const _GunSiralamasiScreen({required this.veri});

  @override
  Widget build(BuildContext context) {
    final ben = veri['me'] as Map?;
    final l = [for (final x in veri['players'] as List) x as Map];
    Widget satir(int sira, Map x, bool me) => _SiraSatiri(
        sira: sira, ad: '${x['nick']}', ben: me, puan: (x['score'] as num).toInt(), alt: tr('{0}/{1} doğru', [x['correct'], x['total']]));
    return _Sahne(
      child: ListView(padding: const EdgeInsets.fromLTRB(18, 6, 18, 24), children: [
        _UstCubuk(tr('Genel sıralama')),
        Text(tr('{0} yarışmacı', [fmtInt((veri['count'] as num).toInt())]), textAlign: TextAlign.center, style: TextStyle(color: Colors.white.withValues(alpha: .85))),
        const SizedBox(height: 14),
        for (final (i, x) in l.indexed) satir(i + 1, x, x['me'] == true),
        if (ben != null && !l.any((x) => x['me'] == true)) ...[
          const Center(child: Icon(Icons.more_vert_rounded, color: Colors.white54)),
          const SizedBox(height: 8),
          satir((ben['rank'] as num).toInt(), ben, true),
        ],
      ]),
    );
  }
}

class _UstCubuk extends StatelessWidget {
  final String ad;
  const _UstCubuk(this.ad);

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Row(children: [
          IconButton(
            onPressed: () => Navigator.of(context).maybePop(),
            icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
            tooltip: MaterialLocalizations.of(context).backButtonTooltip,
          ),
          Expanded(
            child: Text(ad, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w900, height: 1.2)),
          ),
          const SizedBox(width: 48),
        ]),
      );
}

// ---------------------------------------------------------------------------
// Kullanıcılarla yarış
// ---------------------------------------------------------------------------

/// Girişteki "Kullanıcılarla yarış" kartı: hemen yarış, oda kur, kodla katıl, son yarışlar.
class _KullanicilarlaKarti extends StatefulWidget {
  const _KullanicilarlaKarti();

  @override
  State<_KullanicilarlaKarti> createState() => _KullanicilarlaKartiState();
}

class _KullanicilarlaKartiState extends State<_KullanicilarlaKarti> {
  bool mesgul = false;

  Future<void> _calis(Future<YarisOdasi?> Function(Progress p) f) async {
    if (mesgul || !await ensureNick(context) || !mounted) return;
    setState(() => mesgul = true);
    try {
      final o = await f(ProgressScope.read(context));
      if (o != null && mounted) YarisOdasiScreen.ac(context, o);
    } on CommunityError catch (e) {
      if (mounted) _bildir(context, e.message);
    } finally {
      if (mounted) setState(() => mesgul = false);
    }
  }

  void _hemen() {
    if (_kilitli(context)) return;
    _calis((p) {
      final h = BilgiYarisi.havuz(p);
      return Community.yarisEslesme(p, BilgiYarisi.alan(p), BilgiYarisi.banka(h), BilgiYarisi.serbest(h, BilgiYarisi.gunlukSoru), BilgiYarisi.gunlukSureOf(h));
    });
  }

  void _kodla() => _calis((p) async {
        final ctl = TextEditingController();
        final kod = await showDialog<String>(
          context: context,
          builder: (c) => AlertDialog(
            title: Text(tr('Kodla katıl')),
            content: TextField(
              key: const ValueKey('yaris-kod'),
              controller: ctl,
              autofocus: true,
              maxLength: 6,
              textCapitalization: TextCapitalization.characters,
              decoration: InputDecoration(labelText: tr('Yarış kodu'), hintText: 'AB12CD', hintMaxLines: 8),
              onSubmitted: (v) => Navigator.pop(c, v),
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(c), child: Text(tr('Vazgeç'))),
              FilledButton(onPressed: () => Navigator.pop(c, ctl.text), child: Text(tr('Katıl'))),
            ],
          ),
        );
        return kod == null || kod.trim().isEmpty ? null : Community.yarisKatil(p, kod);
      });

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: _cam(kenar: _altin),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        _baslik(Icons.groups_rounded, tr('Kullanıcılarla yarış'), art: 'yaris_kullanici'),
        const SizedBox(height: 8),
        Text(tr('Netice kullanıcılarıyla aynı sorularda yarış, sıralamayı canlı gör. Hesap gerekmez; yalnız takma adın görünür.'),
            style: TextStyle(color: Colors.white.withValues(alpha: .85), height: 1.45, fontSize: 14.5)),
        const SizedBox(height: 14),
        FilledButton.icon(
          key: const ValueKey('yaris-hemen'),
          style: _altinDugme(context),
          onPressed: mesgul ? null : _hemen,
          icon: mesgul ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2.5)) : const Icon(Icons.bolt_rounded),
          label: Text(tr('Hemen yarış'), textAlign: TextAlign.center),
        ),
        const SizedBox(height: 10),
        IntrinsicHeight(
          child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Expanded(
              child: OutlinedButton(
                key: const ValueKey('yaris-oda-kur'),
                style: _camDugme(context),
                onPressed: mesgul ? null : () => _git(context, const YarisKurScreen()),
                child: Text(tr('Arkadaş odası kur'), textAlign: TextAlign.center),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: OutlinedButton(
                key: const ValueKey('yaris-kodla'),
                style: _camDugme(context),
                onPressed: mesgul ? null : _kodla,
                child: Text(tr('Kodla katıl'), textAlign: TextAlign.center),
              ),
            ),
          ]),
        ),
        if (p.yarisOdalari.isNotEmpty) ...[
          const SizedBox(height: 14),
          Text(tr('Son yarışların'), style: const TextStyle(color: _altin, fontWeight: FontWeight.w800, fontSize: 13.5)),
          const SizedBox(height: 8),
          Wrap(spacing: 8, runSpacing: 8, children: [
            for (final o in p.yarisOdalari.take(4))
              InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: mesgul ? null : () => _calis((p) => Community.yaris(p, o.kod)),
                child: Container(
                  constraints: const BoxConstraints(minHeight: 44),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
                  decoration: _cam(r: 14),
                  child: Text('${o.ad.isEmpty ? o.kod : o.ad} · ${fmtDate(DateTime.parse(o.gun))}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 13)),
                ),
              ),
          ]),
        ],
      ]),
    );
  }
}

/// Arkadaş odası ya da (öğretmen) sınıf yarışı kurma: ders, soru sayısı, süre.
class YarisKurScreen extends StatefulWidget {
  final CommunityGroup? grup;
  const YarisKurScreen({super.key, this.grup});

  @override
  State<YarisKurScreen> createState() => _YarisKurScreenState();
}

class _YarisKurScreenState extends State<YarisKurScreen> {
  static const adetler = [5, 10, 15, 20, 30, 50];
  static const sureler = [10, 15, 20, 30, 45, 60, 90];
  static const saatler = [1, 6, 24, 72, 168, 336];
  int adet = 10, sure = 20, saat = 24;
  String ders = '';
  String ara = '';
  bool mesgul = false;
  late final String sinav = widget.grup?.exam ?? ProgressScope.read(context).activeExam;
  late final List<Subject> dersler = BilgiYarisi.dersler(sinav);
  late final List<Question> _hepsi = widget.grup == null ? BilgiYarisi.havuz(ProgressScope.read(context)) : BilgiYarisi.havuzOf(sinav);
  late List<Question> havuz = _hepsi;

  @override
  void initState() {
    super.initState();
    _sec('');
  }

  void _sec(String id) {
    ders = id;
    final s = dersler.where((s) => s.id == id).firstOrNull;
    havuz = s == null ? _hepsi : BilgiYarisi.dersHavuzu(s);
    sure = BilgiYarisi.gunlukSureOf(havuz);
  }

  Future<void> _kur() async {
    final g = widget.grup;
    if (g == null && (!await ensureNick(context) || !mounted)) return;
    setState(() => mesgul = true);
    final p = ProgressScope.read(context);
    final ad = dersler.where((s) => s.id == ders).firstOrNull?.name ?? tr('Karışık yarış');
    try {
      final o = await Community.yarisKur(p, g == null ? BilgiYarisi.alan(p) : sinav, BilgiYarisi.serbest(havuz, adet), sure,
          ad: ad.length > 60 ? ad.substring(0, 60) : ad, grup: g, saat: saat);
      if (!mounted) return;
      if (g != null) {
        Navigator.of(context).pop(true);
      } else {
        Navigator.of(context).pop();
        YarisOdasiScreen.ac(context, o);
      }
    } on CommunityError catch (e) {
      if (mounted) _bildir(context, e.message);
    } finally {
      if (mounted) setState(() => mesgul = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final g = widget.grup;
    final aranan = ara.trim().toLowerCase();
    // Netice Kolluk'ta yüzden çok konu var: seçili olan ve aramaya uyanlar görünür.
    final gorunen = [
      for (final s in dersler)
        if (s.id == ders || s.name.toLowerCase().contains(aranan)) s
    ];
    final cok = dersler.length > 24;
    Widget cip(String id, String ad) => Semantics(
          button: true,
          selected: id == ders,
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () => setState(() => _sec(id)),
            child: Container(
              constraints: const BoxConstraints(minHeight: 44),
              padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 10),
              decoration: id == ders ? BoxDecoration(color: _altin, borderRadius: BorderRadius.circular(14)) : _cam(r: 14),
              child: Text(ad, style: TextStyle(color: id == ders ? _koyu : Colors.white, fontWeight: FontWeight.w800, fontSize: 14)),
            ),
          ),
        );
    return _Sahne(
      child: ListView(padding: const EdgeInsets.fromLTRB(18, 6, 18, 24), children: [
        _UstCubuk(g == null ? tr('Arkadaş odası kur') : tr('Sınıfa yarış aç')),
        Text(
          g == null
              ? tr('Kodu arkadaşlarınla paylaş, herkes gelince yarışı başlat. Odaya 100 kişi girebilir.')
              : tr('"{0}" üyeleri istedikleri saatte bir kez yarışır; sıralamayı hepiniz görürsünüz.', [g.name]),
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white.withValues(alpha: .85), height: 1.45),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: _cam(),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text(AppFlavor.kolluk ? tr('Konu') : tr('Ders'), style: TextStyle(color: Colors.white.withValues(alpha: .8), fontWeight: FontWeight.w700, fontSize: 13.5)),
            const SizedBox(height: 8),
            if (cok) ...[
              TextField(
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(prefixIcon: const Icon(Icons.search_rounded), hintText: tr('Konu ara'), hintMaxLines: 8),
                onChanged: (v) => setState(() => ara = v),
              ),
              const SizedBox(height: 10),
            ],
            Wrap(spacing: 8, runSpacing: 8, children: [
              cip('', tr('Hepsi (karışık)')),
              for (final s in cok ? gorunen.take(12) : gorunen) cip(s.id, s.name),
            ]),
            const SizedBox(height: 14),
            _Secim(tr('Soru sayısı'), [for (final a in adetler) if (a <= havuz.length) (a, '$a')], math.min(adet, havuz.length), (v) => setState(() => adet = v)),
            const SizedBox(height: 14),
            _Secim(tr('Soru başına süre'), [for (final s in sureler) (s, tr('{0} sn', [s]))], sure, (v) => setState(() => sure = v)),
            if (g != null) ...[
              const SizedBox(height: 14),
              _Secim(tr('Yarış ne kadar açık kalsın?'), [for (final h in saatler) (h, h < 24 ? tr('{0} saat', [h]) : tr('{0} gün', [h ~/ 24]))], saat, (v) => setState(() => saat = v)),
            ],
            const SizedBox(height: 18),
            FilledButton.icon(
              key: const ValueKey('yaris-kur'),
              style: _altinDugme(context),
              onPressed: mesgul ? null : _kur,
              icon: const Icon(Icons.flag_rounded),
              label: Text(g == null ? tr('Odayı kur') : tr('Yarışı aç'), textAlign: TextAlign.center),
            ),
          ]),
        ),
      ]),
    );
  }
}

/// Yarış odası: bekleme (kod, yarışmacılar, geri sayım) ve biten yarışın sıralaması.
class YarisOdasiScreen extends StatefulWidget {
  final YarisOdasi oda;
  const YarisOdasiScreen({super.key, required this.oda});

  static void ac(BuildContext context, YarisOdasi oda) => _git(context, YarisOdasiScreen(oda: oda));

  @override
  State<YarisOdasiScreen> createState() => _YarisOdasiScreenState();
}

class _YarisOdasiScreenState extends State<YarisOdasiScreen> {
  late YarisOdasi oda = widget.oda;
  Timer? _saat;
  int _tik = 0;
  bool _girdi = false, _soruyor = false;

  /// Yarışılabilir mi: üyeyim, hiç cevap vermedim ve süre dolmadı.
  bool get _oynanir => oda.ben != null && !oda.ben!.bitti && oda.ben!.cevap == 0 && oda.bitis.isAfter(DateTime.now());

  @override
  void initState() {
    super.initState();
    if (oda.ben != null) {
      final ad = oda.ad.isEmpty ? (oda.acik ? tr('Hemen yarış') : '') : oda.ad;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) ProgressScope.read(context).yarisOdasi(oda.kod, ad);
      });
    }
    _saat = Timer.periodic(const Duration(seconds: 1), (_) => _her());
  }

  @override
  void dispose() {
    _saat?.cancel();
    super.dispose();
  }

  void _her() {
    if (!mounted || !(ModalRoute.of(context)?.isCurrent ?? true)) return;
    _tik++;
    // Beklerken 3 saniyede bir; biten yarışta giderek seyrek yenilenir.
    final aralik = _oynanir ? 3 : (_tik < 60 ? 5 : 30);
    if (_tik % aralik == 0 && (oda.surenVar || _oynanir) && _tik < 1800) _yenile();
    final b = oda.baslangic;
    // Birlikte başlanan yarış kendiliğinden açılır; geç gelen ve sınıf yarışı düğmeyle başlar.
    if (!_girdi && _oynanir && !oda.sinif && b != null && !b.isAfter(DateTime.now()) && _beklenen) {
      _yaris();
      return;
    }
    if (b != null && b.isAfter(DateTime.now())) _beklenen = true;
    setState(() {});
  }

  /// Geri sayımı bu ekranda gördü mü?
  bool _beklenen = false;

  Future<void> _yenile() async {
    if (_soruyor) return;
    _soruyor = true;
    try {
      final o = await Community.yaris(ProgressScope.read(context), oda.kod);
      if (mounted) setState(() => oda = o);
    } catch (_) {
    } finally {
      _soruyor = false;
    }
  }

  Future<void> _basla() async {
    try {
      final o = await Community.yarisBasla(ProgressScope.read(context), oda.kod);
      if (mounted) setState(() => oda = o);
    } on CommunityError catch (e) {
      if (mounted) _bildir(context, e.message);
    }
  }

  void _yaris() {
    final sorular = BilgiYarisi.sorulariBul(oda.sorular);
    if (sorular == null) {
      _girdi = true;
      _bildir(context, const CommunityError('eski_surum').message);
      return;
    }
    if (!oda.sinif && _kilitli(context)) {
      _girdi = true;
      return;
    }
    _girdi = true;
    Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => YarisScreen(sorular: sorular, sure: oda.sure, tur: YarisTuru.oda, oda: oda)));
  }

  @override
  Widget build(BuildContext context) {
    final b = oda.baslangic;
    final kalan = b == null ? null : (b.difference(DateTime.now()).inMilliseconds / 1000).ceil();
    final bekliyor = _oynanir && (kalan == null || kalan > 0);
    return _Sahne(
      child: ListView(padding: const EdgeInsets.fromLTRB(18, 6, 18, 24), children: [
        _UstCubuk(oda.ad.isEmpty ? (oda.acik ? tr('Hemen yarış') : tr('Yarış odası')) : oda.ad),
        Text(tr('{0} soru · soru başına {1} saniye', [oda.sorular.length, oda.sure]), textAlign: TextAlign.center, style: TextStyle(color: Colors.white.withValues(alpha: .85))),
        const SizedBox(height: 16),
        if (oda.tur == 'oda' && bekliyor && b == null) ...[_kod(), const SizedBox(height: 14)],
        if (_oynanir) ...[
          if (kalan != null && kalan > 0) ...[
            Text('$kalan', textAlign: TextAlign.center, style: const TextStyle(color: _altin, fontSize: 72, fontWeight: FontWeight.w900, height: 1.05)),
            Text(oda.acik && oda.kisi < 2 ? tr('Rakip bekleniyor. Gelen olmazsa sen başla; sonraki yarışmacılar aynı sorularda seninle yarışır.') : tr('Yarış birazdan başlıyor'),
                textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, height: 1.45, fontWeight: FontWeight.w600)),
          ] else if (kalan == null)
            oda.kuran
                ? FilledButton.icon(
                    key: const ValueKey('yaris-baslat'),
                    style: _altinDugme(context),
                    onPressed: oda.kisi < 2 ? null : _basla,
                    icon: const Icon(Icons.play_arrow_rounded),
                    label: Text(oda.kisi < 2 ? tr('Arkadaşların bekleniyor') : tr('Yarışı başlat ({0} kişi)', [oda.kisi]), textAlign: TextAlign.center),
                  )
                : Text(tr('Odayı kuran yarışı başlatınca hepiniz aynı anda başlarsınız.'),
                    textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, height: 1.45, fontWeight: FontWeight.w600))
          else
            FilledButton.icon(
              key: const ValueKey('yaris-gir'),
              style: _altinDugme(context),
              onPressed: _yaris,
              icon: const Icon(Icons.play_arrow_rounded),
              label: Text(tr('Yarışmaya başla'), textAlign: TextAlign.center),
            ),
          const SizedBox(height: 18),
        ] else if (oda.surenVar && oda.bitis.isAfter(DateTime.now())) ...[
          Text(tr('Yarışanlar bitirdikçe sıralama güncellenir.'), textAlign: TextAlign.center, style: TextStyle(color: Colors.white.withValues(alpha: .85), height: 1.4)),
          const SizedBox(height: 14),
        ],
        if (oda.yarismacilar.isEmpty)
          Text(tr('Henüz kimse yarışmadı.'), textAlign: TextAlign.center, style: const TextStyle(color: Colors.white))
        else
          ..._siralama(oda),
      ]),
    );
  }

  Widget _kod() => Container(
        padding: const EdgeInsets.all(18),
        decoration: _cam(kenar: _altin),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text(tr('Yarış kodu'), textAlign: TextAlign.center, style: TextStyle(color: Colors.white.withValues(alpha: .8), fontWeight: FontWeight.w700)),
          FitText(oda.kod, maxLines: 1, textAlign: TextAlign.center, style: const TextStyle(color: _altin, fontSize: 44, fontWeight: FontWeight.w900, letterSpacing: 6)),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            style: _camDugme(context),
            onPressed: () => SharePlus.instance.share(ShareParams(
                text: tr('{0} uygulamasında bilgi yarışına gel! Yarış kodu: {1}\nUygulamada Bilgi yarışması › Kodla katıl.', [AppFlavor.name, oda.kod]))),
            icon: const Icon(Icons.ios_share_rounded),
            label: Text(tr('Kodu paylaş'), textAlign: TextAlign.center),
          ),
        ]),
      );
}

/// Yarış bitince: son puanı gönderir ve sıralamayı canlı gösterir.
class _OdaSonucu extends StatefulWidget {
  final YarisOdasi oda;
  final YarisSonuc sonuc;
  const _OdaSonucu({required this.oda, required this.sonuc});

  @override
  State<_OdaSonucu> createState() => _OdaSonucuState();
}

class _OdaSonucuState extends State<_OdaSonucu> {
  late YarisOdasi oda = widget.oda;
  bool gitti = false;
  CommunityError? hata;
  Timer? _saat;
  int _tik = 0;

  @override
  void initState() {
    super.initState();
    _gonder();
    // İlk üç dakika 5 saniyede bir yenilenir; sonrası "Son yarışların"dan görülür.
    _saat = Timer.periodic(const Duration(seconds: 5), (t) {
      if (++_tik > 36) t.cancel();
      if (gitti && oda.surenVar) _yenile();
    });
  }

  @override
  void dispose() {
    _saat?.cancel();
    super.dispose();
  }

  void _al(YarisOdasi o) {
    if (!mounted) return;
    setState(() => oda = o);
    if (o.birinciyim && !o.surenVar) ProgressScope.read(context).yarisBirinci(o.kod);
  }

  Future<void> _gonder() async {
    final p = ProgressScope.read(context);
    try {
      final o = await Community.yarisPuan(p, oda.kod, widget.sonuc, bitti: true);
      gitti = true;
      if (!mounted) return;
      p.yarisOdaBitti();
      _al(o);
    } on CommunityError catch (e) {
      if (mounted) setState(() => hata = e);
    }
  }

  Future<void> _yenile() async {
    try {
      _al(await Community.yaris(ProgressScope.read(context), oda.kod));
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text(gitti ? tr('Sıran: {0}/{1}', [oda.siram, oda.kisi]) : tr('Puanın gönderiliyor'),
            textAlign: TextAlign.center, style: const TextStyle(color: _altin, fontSize: 20, fontWeight: FontWeight.w900)),
        const SizedBox(height: 10),
        if (hata != null) ...[
          Text(hata!.message, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, height: 1.4)),
          const SizedBox(height: 8),
          OutlinedButton(
            style: _camDugme(context),
            onPressed: () {
              setState(() => hata = null);
              _gonder();
            },
            child: Text(tr('Tekrar dene')),
          ),
        ] else ...[
          ..._siralama(oda),
          if (oda.kisi < 2 && gitti)
            Text(tr('Şu an tek yarışmacısın. İki gün boyunca gelenler aynı sorularda seninle yarışacak; sonucu "Son yarışların" bölümünde gör.'),
                textAlign: TextAlign.center, style: TextStyle(color: Colors.white.withValues(alpha: .85), height: 1.4)),
        ],
      ]);
}

// ---------------------------------------------------------------------------
// Hatırlatma
// ---------------------------------------------------------------------------

Future<void> _hatirlat(BuildContext context, int dakika) async {
  final oldu = await YarisHatirlatma.ac(ProgressScope.read(context), dakika);
  if (!context.mounted) return;
  _bildir(context, oldu ? tr('Hatırlatma her gün saat {0} için kuruldu.', [YarisHatirlatma.saat(dakika)]) : tr('Bildirim izni kapalı. Telefonunun ayarlarından bu uygulama için bildirimleri aç.'));
}

/// İlk günün yarışından sonra bir kez çıkar.
class _HatirlatmaOnerisi extends StatelessWidget {
  const _HatirlatmaOnerisi();

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(16),
        decoration: _cam(kenar: _altin),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          _baslik(Icons.notifications_active_rounded, tr('Yarın da hatırlatalım mı?'), art: 'yaris_hatirlat'),
          const SizedBox(height: 8),
          Text(tr('Her akşam {0} civarında tek bir bildirim gelir. O gün yarıştıysan gelmez; istediğin zaman kapatırsın.', [YarisHatirlatma.saat(YarisHatirlatma.varsayilan)]),
              style: TextStyle(color: Colors.white.withValues(alpha: .85), height: 1.45)),
          const SizedBox(height: 12),
          Row(children: [
            Expanded(child: OutlinedButton(style: _camDugme(context), onPressed: ProgressScope.read(context).yarisSorulduYap, child: Text(tr('Şimdi değil'), textAlign: TextAlign.center))),
            const SizedBox(width: 10),
            Expanded(
              child: FilledButton(
                  key: const ValueKey('hatirlat-evet'),
                  style: _altinDugme(context),
                  onPressed: () => _hatirlat(context, YarisHatirlatma.varsayilan),
                  child: Text(tr('Hatırlat'), textAlign: TextAlign.center)),
            ),
          ]),
        ]),
      );
}

/// Girişteki ayar: kapalı ya da saat.
class _HatirlatmaKarti extends StatelessWidget {
  const _HatirlatmaKarti();

  Future<void> _baska(BuildContext context, int simdiki) async {
    final t = await showTimePicker(context: context, initialTime: TimeOfDay(hour: simdiki ~/ 60, minute: simdiki % 60));
    if (t != null && context.mounted) await _hatirlat(context, t.hour * 60 + t.minute);
  }

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final d = p.yarisHatirlat;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: _cam(),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        _baslik(Icons.notifications_active_rounded, tr('Günlük hatırlatma'), art: 'yaris_hatirlat'),
        const SizedBox(height: 12),
        _Secim(
          tr('Günün yarışını ne zaman hatırlatalım?'),
          [
            (-1, tr('Kapalı')),
            for (final s in {...YarisHatirlatma.saatler, if (d >= 0) d}.toList()..sort()) (s, YarisHatirlatma.saat(s)),
            (-2, tr('Başka saat')),
          ],
          d,
          (v) => switch (v) {
            -1 => YarisHatirlatma.kapat(p),
            -2 => _baska(context, d < 0 ? YarisHatirlatma.varsayilan : d),
            _ => _hatirlat(context, v),
          },
        ),
      ]),
    );
  }
}
