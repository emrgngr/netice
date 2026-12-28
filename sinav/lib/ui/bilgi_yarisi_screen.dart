import 'dart:async';
import 'dart:math' as math;

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

import '../core/bilgi_yarisi.dart';
import '../core/community.dart';
import '../core/flavor.dart';
import '../core/models.dart';
import '../core/pro_sinir.dart';
import '../core/progress.dart';
import '../core/yaris_hatirlatma.dart';
import '../l10n/l10n.dart';
import 'community_screens.dart';
import 'hap_screen.dart';
import 'konfeti.dart';
import 'pro_kilit.dart';
import 'scope.dart';
import 'share_card.dart';
import 'theme.dart';
import 'widgets.dart';

part 'yaris_odasi_screen.dart';

const _altin = Color(0xFFE9C46A);
const _koyu = Color(0xFF14203F);
const _dogru = Color(0xFF15803D);
const _yanlis = Color(0xFFB91C1C);

const _sahne = LinearGradient(
  colors: AppFlavor.kolluk
      ? [Color(0xFF1B2F63), Color(0xFF0C1737), Color(0xFF070E24)]
      : [Color(0xFF0B4F3D), Color(0xFF07322A), Color(0xFF041A15)],
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
);

/// Yarışma sahnesi: gündüz de gece de koyu, yazılar beyaz, vurgu altın.
class _Sahne extends StatelessWidget {
  final Widget child;
  const _Sahne({required this.child});

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    return Theme(
      data: buildTheme(SinavColors.night, font: p.fontFamily),
      child: Scaffold(
        backgroundColor: _sahne.colors.last,
        body: DecoratedBox(
          decoration: const BoxDecoration(gradient: _sahne),
          child: SafeArea(child: Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 760), child: child))),
        ),
      ),
    );
  }
}

BoxDecoration _cam({Color? kenar, double r = 20}) => BoxDecoration(
      color: Colors.white.withValues(alpha: .08),
      borderRadius: BorderRadius.circular(r),
      border: Border.all(color: kenar ?? Colors.white.withValues(alpha: .14)),
    );

/// Düğme yazısı, kullanıcının seçtiği yazı tipiyle.
TextStyle _yazi(BuildContext c, double boy) =>
    TextStyle(fontFamily: ProgressScope.of(c).fontFamily, fontWeight: FontWeight.w800, fontSize: boy);

ButtonStyle _altinDugme(BuildContext c) => FilledButton.styleFrom(
  backgroundColor: _altin,
  foregroundColor: _koyu,
  minimumSize: const Size(0, 52),
  textStyle: _yazi(c, 16),
);

ButtonStyle _camDugme(BuildContext c) => OutlinedButton.styleFrom(
  foregroundColor: Colors.white,
  side: BorderSide(color: Colors.white.withValues(alpha: .4)),
  minimumSize: const Size(0, 50),
  textStyle: _yazi(c, 15),
);

// ---------------------------------------------------------------------------
// Giriş
// ---------------------------------------------------------------------------

/// Günlük soru hakkı bittiyse Pro ekranını açar.
bool _kilitli(BuildContext context) {
  if (ProSinir.instance.izinVar(Kota.soru)) return false;
  proKilitAc(context, Kota.soru);
  return true;
}

/// Bilgi yarışması girişi: logo, günün yarışı ve serbest yarış.
class BilgiYarisiScreen extends StatefulWidget {
  const BilgiYarisiScreen({super.key});

  static Future<void> open(BuildContext context) => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const BilgiYarisiScreen()));

  @override
  State<BilgiYarisiScreen> createState() => _BilgiYarisiScreenState();
}

class _BilgiYarisiScreenState extends State<BilgiYarisiScreen> {
  static const adetler = [5, 10, 15, 20, 30, 50];
  static const sureler = [10, 15, 20, 30, 45, 0];
  int adet = 10;
  int sure = 20;
  List<Question>? _havuz;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_havuz != null) return;
    _havuz = BilgiYarisi.havuz(ProgressScope.read(context));
    if (_havuz!.isNotEmpty) sure = BilgiYarisi.gunlukSureOf(_havuz!);
  }

  void _oyna(List<Question> sorular, int sure, {String? gun, YarisTuru tur = YarisTuru.serbest, Question? yedek}) =>
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => YarisScreen(sorular: sorular, sure: sure, gun: gun, tur: tur, yedek: yedek)));

  void _gunluk(Progress p) {
    final gun = dayKey(DateTime.now());
    _oyna(BilgiYarisi.gunun(_havuz!, BilgiYarisi.alan(p), gun), BilgiYarisi.gunlukSureOf(_havuz!), gun: gun, tur: YarisTuru.gunluk);
  }

  void _haftaSonu(Progress p, String gun) => _oyna(BilgiYarisi.gunun(_havuz!, BilgiYarisi.alan(p), gun, adet: BilgiYarisi.haftaSonuSoru), BilgiYarisi.gunlukSureOf(_havuz!),
      gun: gun, tur: YarisTuru.haftaSonu);

  void _merdiven() {
    if (_kilitli(context)) return;
    final (sorular, yedek) = BilgiMerdiveni.sec(_havuz!);
    _oyna(sorular, BilgiYarisi.gunlukSureOf(_havuz!), tur: YarisTuru.merdiven, yedek: yedek);
  }

  void _yanlislar(Progress p) {
    final l = BilgiYarisi.yanlislar(p);
    _oyna(BilgiYarisi.serbest(l, 10), BilgiYarisi.gunlukSureOf(l), tur: YarisTuru.yanlis);
  }


  void _serbest() {
    if (_kilitli(context)) return;
    final l = BilgiYarisi.serbest(_havuz!, adet + 1);
    _oyna(l.take(adet).toList(), sure, yedek: l.length > adet ? l.last : null);
  }

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final alan = BilgiYarisi.alan(p);
    final bugun = p.gununYarisi(alan);
    final seri = p.yarisSerisi(alan);
    final rekor = p.yarisRekor[alan] ?? 0;
    final bos = _havuz!.isEmpty;
    return _Sahne(
      child: ListView(padding: const EdgeInsets.fromLTRB(18, 6, 18, 24), children: [
        Row(children: [
          IconButton(
            onPressed: () => Navigator.of(context).maybePop(),
            icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
            tooltip: MaterialLocalizations.of(context).backButtonTooltip,
          ),
          const Spacer(),
          IconButton(
            onPressed: () => p.setYarisSes(!p.yarisSes),
            icon: Icon(p.yarisSes ? Icons.volume_up_rounded : Icons.volume_off_rounded, color: Colors.white),
            tooltip: p.yarisSes ? tr('Sesi kapat') : tr('Sesi aç'),
          ),
        ]),
        const SizedBox(height: 4),
        const Center(child: BrandLockup(height: 54)),
        const SizedBox(height: 18),
        Text(tr('Bilgi yarışması'),
            textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.w900, height: 1.1)),
        const SizedBox(height: 6),
        Text(tr('Hap bilgilerle yarış: süreye karşı bil, rekorunu kır, puanını paylaş.'),
            textAlign: TextAlign.center, style: TextStyle(color: Colors.white.withValues(alpha: .82), fontSize: 15, height: 1.4)),
        const SizedBox(height: 18),
        Row(children: [
          _Kutu(Icons.emoji_events_rounded, fmtInt(rekor), tr('Rekorun')),
          const SizedBox(width: 10),
          _Kutu(Icons.local_fire_department_rounded, '$seri', tr('Günlük seri')),
          const SizedBox(width: 10),
          _Kutu(Icons.favorite_rounded, '${BilgiYarisi.canSayisi}', tr('Can')),
        ]),
        const SizedBox(height: 16),
        if (bos)
          Container(
            padding: const EdgeInsets.all(18),
            decoration: _cam(),
            child: Text(tr('Bu sınavda yarışmaya uygun kısa soru henüz yok.'), style: const TextStyle(color: Colors.white, fontSize: 15)),
          )
        else ...[
          Container(
            padding: const EdgeInsets.all(18),
            decoration: _cam(kenar: _altin),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Row(children: [
                const Icon(Icons.today_rounded, color: _altin, size: 28),
                const SizedBox(width: 10),
                Expanded(child: Text(tr('Günün bilgi yarışı'), style: const TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.w800))),
              ]),
              const SizedBox(height: 8),
              if (bugun == null) ...[
                Text(tr('{0} soru, soru başına {1} saniye. Bugün herkese aynı sorular gelir; arkadaşınla karşılaştır.', [math.min(BilgiYarisi.gunlukSoru, _havuz!.length), BilgiYarisi.gunlukSureOf(_havuz!)]),
                    style: TextStyle(color: Colors.white.withValues(alpha: .85), height: 1.45, fontSize: 14.5)),
                const SizedBox(height: 14),
                FilledButton.icon(
                  key: const ValueKey('yaris-gunluk'),
                  style: _altinDugme(context),
                  onPressed: () => _gunluk(p),
                  icon: const Icon(Icons.play_arrow_rounded),
                  label: Text(tr('Yarışmaya başla'), textAlign: TextAlign.center),
                ),
              ] else ...[
                _Kareler(bugun),
                const SizedBox(height: 10),
                Text(tr('{0} puan · {1}/{2} doğru', [fmtInt(bugun.puan), bugun.dogru, bugun.toplam]),
                    style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w800)),
                const SizedBox(height: 4),
                Text(tr('Bugünkü yarışı bitirdin. Yarın yeni sorular seni bekliyor.'), style: TextStyle(color: Colors.white.withValues(alpha: .82), height: 1.4)),
                const SizedBox(height: 14),
                _GunSirasi(gun: dayKey(DateTime.now()), sonuc: bugun, sure: BilgiYarisi.gunlukSureOf(_havuz!)),
                const SizedBox(height: 10),
                FilledButton.icon(
                  style: _altinDugme(context),
                  onPressed: () => ShareCardScreen.open(context, ShareKind.yarisma, yaris: bugun, gunluk: true),
                  icon: const Icon(Icons.ios_share_rounded),
                  label: Text(tr('Arkadaşına meydan oku'), textAlign: TextAlign.center),
                ),
              ],
            ]),
          ),
          const SizedBox(height: 14),
          const _KullanicilarlaKarti(),
          const SizedBox(height: 14),
          _ModKarti(
            simge: Icons.stairs_rounded,
            ad: tr('Bilgi merdiveni'),
            metin: tr('{0} basamak, giderek zorlaşan sorular. Yanlışta son baraja düşersin; istediğin an puanınla çekil.', [BilgiMerdiveni.basamaklar.length]),
            alt: (p.yarisRekor['$alan:m'] ?? 0) == 0 ? null : tr('Rekorun: {0} puan', [fmtInt(p.yarisRekor['$alan:m']!)]),
            dugmeKey: const ValueKey('yaris-merdiven'),
            dugme: tr('Tırmanmaya başla'),
            onTap: _havuz!.length < BilgiMerdiveni.basamaklar.length ? null : _merdiven,
          ),
          const SizedBox(height: 14),
          _haftaSonuKarti(p, alan),
          if (BilgiYarisi.yanlislar(p).length case final n when n >= BilgiYarisi.yanlisEnAz) ...[
            const SizedBox(height: 14),
            _ModKarti(
              simge: Icons.replay_circle_filled_rounded,
              ad: tr('Yanlışlarımla yarış'),
              metin: tr('Yanlış defterindeki {0} sorudan kişisel bir yarış. Bu kez bilirsen puan senin.', [n]),
              dugmeKey: const ValueKey('yaris-yanlis'),
              dugme: tr('Yanlışlarımla yarış'),
              onTap: () => _yanlislar(p),
            ),
          ],
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: _cam(),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Row(children: [
                const Icon(Icons.all_inclusive_rounded, color: _altin, size: 28),
                const SizedBox(width: 10),
                Expanded(child: Text(tr('Serbest yarış'), style: const TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.w800))),
              ]),
              const SizedBox(height: 12),
              _Secim(tr('Soru sayısı'), [for (final a in adetler) (a, '$a')], adet, (v) => setState(() => adet = v)),
              const SizedBox(height: 12),
              _Secim(tr('Soru başına süre'), [for (final s in sureler) (s, s == 0 ? tr('Süresiz') : tr('{0} sn', [s]))], sure, (v) => setState(() => sure = v)),
              const SizedBox(height: 14),
              OutlinedButton.icon(
                key: const ValueKey('yaris-serbest'),
                style: _camDugme(context),
                onPressed: _serbest,
                icon: const Icon(Icons.play_arrow_rounded),
                label: Text(tr('Serbest yarışa başla'), textAlign: TextAlign.center),
              ),
            ]),
          ),
          if (YarisHatirlatma.destekli) ...[const SizedBox(height: 14), const _HatirlatmaKarti()],
        ],
      ]),
    );
  }

  Widget _haftaSonuKarti(Progress p, String alan) {
    final gun = BilgiYarisi.haftaSonu(DateTime.now());
    final sonuc = gun == null ? null : p.yarisSonucu(gun, '$alan:hs');
    return _ModKarti(
      simge: Icons.celebration_rounded,
      ad: tr('Hafta sonu özel yarışı'),
      metin: gun == null
          ? tr('Cumartesi açılır, pazar gece yarısı kapanır: {0} soru, {1} can ve özel rozetler.', [BilgiYarisi.haftaSonuSoru, YarisScreen.haftaSonuCan])
          : (sonuc == null
              ? tr('{0} soru, {1} can, tek hak. Pazar gece yarısına kadar açık; rozetler seni bekliyor.', [BilgiYarisi.haftaSonuSoru, YarisScreen.haftaSonuCan])
              : tr('{0} puan · {1}/{2} doğru', [fmtInt(sonuc.puan), sonuc.dogru, sonuc.toplam])),
      dugmeKey: const ValueKey('yaris-haftasonu'),
      dugme: sonuc != null ? tr('Arkadaşına meydan oku') : tr('Hafta sonu yarışına başla'),
      onTap: gun == null ? null : (sonuc == null ? () => _haftaSonu(p, gun) : () => ShareCardScreen.open(context, ShareKind.yarisma, yaris: sonuc)),
      ek: sonuc == null ? null : _GunSirasi(gun: gun!, sonuc: sonuc, sure: BilgiYarisi.gunlukSureOf(_havuz!)),
    );
  }
}

class _Kutu extends StatelessWidget {
  final IconData simge;
  final String deger, ad;
  const _Kutu(this.simge, this.deger, this.ad);

  @override
  Widget build(BuildContext context) => Expanded(
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
          decoration: _cam(r: 18),
          child: Column(children: [
            Icon(simge, color: _altin, size: 24),
            const SizedBox(height: 4),
            FitText(deger, maxLines: 1, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w900)),
            FitText(ad, maxLines: 1, textAlign: TextAlign.center, style: TextStyle(color: Colors.white.withValues(alpha: .8), fontSize: 12.5, fontWeight: FontWeight.w600)),
          ]),
        ),
      );
}

class _Secim extends StatelessWidget {
  final String baslik;
  final List<(int, String)> secenekler;
  final int secili;
  final ValueChanged<int> onSec;
  const _Secim(this.baslik, this.secenekler, this.secili, this.onSec);

  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(baslik, style: TextStyle(color: Colors.white.withValues(alpha: .8), fontWeight: FontWeight.w700, fontSize: 13.5)),
        const SizedBox(height: 8),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final (v, ad) in secenekler)
            Semantics(
              button: true,
              selected: v == secili,
              child: InkWell(
                onTap: () => onSec(v),
                borderRadius: BorderRadius.circular(14),
                child: Container(
                  constraints: const BoxConstraints(minWidth: 48, minHeight: 44),
                  padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 10),
                  decoration: v == secili ? BoxDecoration(color: _altin, borderRadius: BorderRadius.circular(14)) : _cam(r: 14),
                  child: Text(ad,
                      textAlign: TextAlign.center, style: TextStyle(color: v == secili ? _koyu : Colors.white, fontWeight: FontWeight.w800, fontSize: 14.5)),
                ),
              ),
            ),
        ]),
      ]);
}

/// Soru soru sonuç: doğru yeşil, yanlış kırmızı, görülmeyen boş.
class _Kareler extends StatelessWidget {
  final YarisSonuc s;
  const _Kareler(this.s);

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, box) {
        // Onar onar dizilir; dar ekranda kutular küçülür, satır taşmaz.
        const ara = 6.0;
        final boy = math.min(26.0, (box.maxWidth - ara * 9) / 10);
        return ConstrainedBox(
          constraints: BoxConstraints(maxWidth: boy * 10 + ara * 9 + .5),
          child: Wrap(spacing: ara, runSpacing: ara, children: [
            for (var i = 0; i < s.toplam; i++)
              Container(
                width: boy,
                height: boy,
                decoration: BoxDecoration(
                  color: i >= s.cevaplar.length ? Colors.white.withValues(alpha: .14) : (s.cevaplar[i] ? _dogru : _yanlis),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: i >= s.cevaplar.length ? null : Icon(s.cevaplar[i] ? Icons.check_rounded : Icons.close_rounded, size: boy * .7, color: Colors.white),
              ),
          ]),
        );
      });
}

// ---------------------------------------------------------------------------
// Yarış
// ---------------------------------------------------------------------------

class YarisScreen extends StatefulWidget {
  final List<Question> sorular;
  final int sure;

  /// Günün yarışıysa gün (dayKey); serbest yarışta null.
  final String? gun;
  final YarisTuru tur;

  /// Kullanıcılarla yarışta oda.
  final YarisOdasi? oda;

  /// "Soruyu değiştir" jokerinin sorusu.
  final Question? yedek;
  const YarisScreen({super.key, required this.sorular, required this.sure, this.gun, this.tur = YarisTuru.serbest, this.oda, this.yedek});

  static const haftaSonuCan = 5;

  /// Rekorun tutulduğu alan; yanlışlar ve kullanıcılarla yarış rekora girmez.
  static String? rekorAlani(Progress p, YarisTuru tur) => switch (tur) {
        YarisTuru.serbest || YarisTuru.gunluk => BilgiYarisi.alan(p),
        YarisTuru.haftaSonu => '${BilgiYarisi.alan(p)}:hs',
        YarisTuru.merdiven => '${BilgiYarisi.alan(p)}:m',
        YarisTuru.yanlis || YarisTuru.oda => null,
      };

  @override
  State<YarisScreen> createState() => _YarisScreenState();
}

class _YarisScreenState extends State<YarisScreen> with WidgetsBindingObserver {
  late final BilgiYarisi y = widget.tur == YarisTuru.merdiven
      ? BilgiMerdiveni(widget.sorular, sure: widget.sure, yedek: widget.yedek)
      : BilgiYarisi(widget.sorular,
          sure: widget.sure,
          yedek: widget.yedek,
          canHakki: switch (widget.tur) { YarisTuru.oda => 0, YarisTuru.haftaSonu => YarisScreen.haftaSonuCan, _ => BilgiYarisi.canSayisi });

  /// Kullanıcılarla yarışta son bilinen sıralama.
  late YarisOdasi? oda = widget.oda;

  /// Soru hakkından düşen yarışlar (günün yarışı, hafta sonu, yanlışlar ve sınıf yarışı düşmez).
  bool get _haktan => switch (widget.tur) { YarisTuru.serbest || YarisTuru.merdiven => true, YarisTuru.oda => !widget.oda!.sinif, _ => false };
  final _scroll = ScrollController();
  final _bilgi = GlobalKey();

  /// Kalan süre (saniye); yalnız süre halkası bunu dinler.
  late final kalan = ValueNotifier<double>(widget.sure.toDouble());
  late double _tam = widget.sure.toDouble();
  Timer? _saat;
  bool _arkada = false;
  bool bitti = false, rekor = false;

  bool get sureli => widget.sure > 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _ses('basla');
    if (sureli) _saat = Timer.periodic(const Duration(milliseconds: 100), _tik);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) => _arkada = state != AppLifecycleState.resumed;

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _saat?.cancel();
    kalan.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _tik(Timer _) {
    if (y.cevaplandi || bitti) return;
    // Çıkış sorusu ya da başka bir sayfa üstteyken süre işlemez; kullanıcılarla yarışta herkes için işler.
    if (oda == null && (_arkada || !(ModalRoute.of(context)?.isCurrent ?? true))) return;
    kalan.value = math.max(0, kalan.value - .1);
    if (kalan.value <= .001) _cevapla(null);
  }

  Future<void> _ses(String ad) async {
    if (!ProgressScope.read(context).yarisSes) return;
    try {
      final a = AudioPlayer();
      a.onPlayerComplete.first.then((_) => a.dispose()).catchError((_) {});
      await a.setReleaseMode(ReleaseMode.release);
      await a.play(AssetSource('sounds/yarisma_$ad.mp3'), volume: .8);
    } catch (_) {}
  }

  void _cevapla(int? sik) {
    if (y.cevaplandi || y.elenen.contains(sik)) return;
    if (sik != null && y.ciftDene(sik)) {
      HapticFeedback.mediumImpact();
      setState(() {});
      return;
    }
    if (_haktan && sik != null) ProSinir.instance.kullan(Kota.soru);
    late final bool d;
    setState(() => d = y.cevapla(sik, sureli ? kalan.value.ceil() : 0));
    // Süre dolunca soru cevaplanmış sayılmaz; yalnız can gider.
    if (sik != null) ProgressScope.read(context).answer(y.soru, d);
    d ? HapticFeedback.lightImpact() : HapticFeedback.mediumImpact();
    _ses(d ? 'dogru' : 'yanlis');
    if (oda != null && !oda!.sinif && !y.sonSoru) _puanYolla();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final b = _bilgi.currentContext;
      if (b != null) Scrollable.ensureVisible(b, alignment: 1, duration: const Duration(milliseconds: 300), alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtEnd);
    });
  }

  /// Ara puan: diğer yarışmacılar sıralamada görür. Ulaşmazsa sorun değil, bitişte tamamı gider.
  Future<void> _puanYolla() async {
    try {
      final o = await Community.yarisPuan(ProgressScope.read(context), oda!.kod, y.sonuc);
      if (mounted) setState(() => oda = o);
    } catch (_) {}
  }

  void _soruSuresiKur() {
    _tam = y.soruSuresi.toDouble();
    kalan.value = _tam;
  }

  void _cekil() {
    (y as BilgiMerdiveni).cekildi = true;
    _ilerle();
  }

  void _ilerle() {
    if (!y.sonSoru) {
      setState(y.sonraki);
      _soruSuresiKur();
      if (_scroll.hasClients) _scroll.jumpTo(0);
      return;
    }
    final p = ProgressScope.read(context);
    setState(() {
      bitti = true;
      final alan = YarisScreen.rekorAlani(p, widget.tur);
      if (alan != null) rekor = p.yarisBitti(alan, y.sonuc, gun: widget.gun);
    });
    _saat?.cancel();
    _ses('podyum');
  }

  Future<void> _cik() async {
    final cik = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(tr('Yarıştan çıkılsın mı?')),
        content: Text(oda == null ? tr('Bu yarışın puanı kaydedilmez.') : tr('Şimdiye kadarki puanın sıralamada kalır; bu yarışa yeniden giremezsin.')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, true), child: Text(tr('Çık'))),
          FilledButton(onPressed: () => Navigator.pop(c, false), child: Text(tr('Yarışa dön'))),
        ],
      ),
    );
    if (cik != true || !mounted) return;
    if (oda != null) Community.yarisPuan(ProgressScope.read(context), oda!.kod, y.sonuc, bitti: true).ignore();
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) => PopScope(
        canPop: bitti || (y.cevaplar.isEmpty && oda == null),
        onPopInvokedWithResult: (oldu, _) {
          if (!oldu) _cik();
        },
        child: _Sahne(child: bitti ? _Bitis(y: y, tur: widget.tur, gun: widget.gun, rekor: rekor, sure: widget.sure, oda: oda) : _oyun()),
      );

  Widget _oyun() {
    final q = y.soru;
    return Column(children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(8, 6, 16, 0),
        child: Row(children: [
          IconButton(
            onPressed: () => Navigator.of(context).maybePop(),
            icon: const Icon(Icons.close_rounded, color: Colors.white),
            tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
          ),
          const BrandMark(size: 26),
          const SizedBox(width: 10),
          if (oda != null)
            FitText(tr('Sıran: {0}/{1}', [oda!.siram, oda!.kisi]), maxLines: 1, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 16))
          else if (y is BilgiMerdiveni)
            FitText(tr('Basamak {0}', [y.sira + 1]), maxLines: 1, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 16))
          else
          Semantics(
            label: '${tr('Can')}: ${y.can}',
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              for (var i = 0; i < y.canHakki; i++)
                Icon(i < y.can ? Icons.favorite_rounded : Icons.favorite_border_rounded, color: i < y.can ? const Color(0xFFFB7185) : Colors.white54, size: 22),
            ]),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: FitText(tr('{0} puan', [fmtInt(y.puan)]),
                maxLines: 1, textAlign: TextAlign.end, style: const TextStyle(color: _altin, fontWeight: FontWeight.w900, fontSize: 19)),
          ),
        ]),
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
        child: Row(children: [
          for (var i = 0; i < y.sorular.length; i++)
            Expanded(
              child: Container(
                height: y is BilgiMerdiveni && BilgiMerdiveni.barajlar.contains(i + 1) ? 13 : 7,
                margin: EdgeInsets.symmetric(horizontal: y.sorular.length > 20 ? .7 : 1.5),
                decoration: BoxDecoration(
                  color: i < y.cevaplar.length
                      ? (y.cevaplar[i] ? const Color(0xFF22C55E) : const Color(0xFFEF4444))
                      : (i == y.sira ? _altin : Colors.white.withValues(alpha: .18)),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
        ]),
      ),
      if (oda != null && oda!.yarismacilar.length > 1)
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
          child: Wrap(spacing: 6, runSpacing: 6, children: [for (final (i, x) in oda!.yarismacilar.indexed.take(3)) _Rakip(i + 1, x)]),
        ),
      if (y is BilgiMerdiveni)
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
          child: Text(tr('Bu soru {0} puan · barajın {1} puan', [fmtInt(BilgiMerdiveni.basamaklar[y.sira]), fmtInt(BilgiMerdiveni.baraj(y.cevaplandi ? y.sira + (y.cevaplar.last ? 1 : 0) : y.sira))]),
              style: TextStyle(color: Colors.white.withValues(alpha: .85), fontWeight: FontWeight.w700, fontSize: 13.5)),
        ),
      Expanded(
        child: SingleChildScrollView(
          controller: _scroll,
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Row(children: [
              Expanded(
                child: Text(tr('Soru {0} / {1}', [y.sira + 1, y.sorular.length]),
                    style: TextStyle(color: Colors.white.withValues(alpha: .85), fontWeight: FontWeight.w800, fontSize: 15)),
              ),
              if (y.seri > 1) ...[
                const Icon(Icons.local_fire_department_rounded, color: _altin, size: 20),
                const SizedBox(width: 3),
                Text(tr('{0} üst üste', [y.seri]), style: const TextStyle(color: _altin, fontWeight: FontWeight.w800, fontSize: 14)),
                const SizedBox(width: 12),
              ],
              if (sureli) _SureHalkasi(kalan: kalan, tam: () => _tam),
            ]),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.fromLTRB(18, 22, 18, 22),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(22)),
              child: Text(q.text, textAlign: TextAlign.center, style: const TextStyle(color: _koyu, fontSize: 19, fontWeight: FontWeight.w700, height: 1.4)),
            ),
            const SizedBox(height: 14),
            LayoutBuilder(builder: (context, box) => _siklar(q, _ikiSutun(q, (box.maxWidth - 10) / 2) ? 2 : 1)),
            if (y.cevaplandi) ...[
              const SizedBox(height: 14),
              _HapBilgi(key: _bilgi, y: y),
            ],
          ]),
        ),
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
        child: y.cevaplandi
            ? Row(children: [
                if (y is BilgiMerdiveni && !y.sonSoru) ...[
                  Expanded(
                    child: OutlinedButton(
                      key: const ValueKey('yaris-cekil'),
                      style: _camDugme(context),
                      onPressed: _cekil,
                      child: Text(tr('Çekil'), textAlign: TextAlign.center),
                    ),
                  ),
                  const SizedBox(width: 10),
                ],
                Expanded(
                  flex: 2,
                  child: FilledButton(
                    key: const ValueKey('yaris-sonraki'),
                    style: _altinDugme(context),
                    onPressed: _ilerle,
                    child: Text(y.sonSoru ? tr('Sonucu gör') : tr('Sıradaki soru'), textAlign: TextAlign.center),
                  ),
                ),
              ])
            : IntrinsicHeight(
                child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  for (final (i, j) in _jokerler.indexed) ...[if (i > 0) const SizedBox(width: 8), Expanded(child: j)],
                ]),
              ),
      ),
    ]);
  }

  List<Widget> get _jokerler => [
        YarisJokeri(
          key: const ValueKey('joker-yari'),
          simge: Icons.filter_2_rounded,
          ad: tr('Yarı yarıya'),
          onTap: y.yariKullanilir ? () => setState(y.yariYariya) : null,
        ),
        YarisJokeri(
          key: const ValueKey('joker-cift'),
          simge: Icons.looks_two_rounded,
          ad: tr('Çift cevap'),
          acik: y.ciftAcik,
          onTap: y.ciftKullanilir ? () => setState(y.ciftCevap) : null,
        ),
        if (widget.yedek != null)
          YarisJokeri(
            key: const ValueKey('joker-degistir'),
            simge: Icons.swap_horiz_rounded,
            ad: tr('Soruyu değiştir'),
            onTap: y.degistirKullanilir
                ? () => setState(() {
                      y.degistir();
                      _soruSuresiKur();
                    })
                : null,
          ),
        if (sureli)
          YarisJokeri(
            key: const ValueKey('joker-sure'),
            simge: Icons.more_time_rounded,
            ad: tr('+{0} saniye', [BilgiYarisi.ekSure]),
            onTap: y.sureJoker
                ? () => setState(() {
                      y.sureJoker = false;
                      kalan.value += BilgiYarisi.ekSure;
                      _tam = math.max(_tam, kalan.value);
                    })
                : null,
          ),
      ];

  /// Şıklar [en] genişliğindeki karolara en çok iki satırda, kelime bölünmeden sığar mı?
  bool _ikiSutun(Question q, double en) {
    final harf = (en - 70) / MediaQuery.textScalerOf(context).scale(9.4);
    return q.options.every((o) => o.length <= math.min(26, harf * 1.8) && o.split(' ').every((k) => k.length <= harf));
  }

  /// Kısa şıklar ikişerli karolarda, uzunlar alt alta. Tek kalan son şık satırı doldurur.
  Widget _siklar(Question q, int sutun) => Column(children: [
        for (var i = 0; i < q.options.length; i += sutun)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: IntrinsicHeight(
              child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                for (var j = i; j < math.min(i + sutun, q.options.length); j++) ...[
                  if (j > i) const SizedBox(width: 10),
                  Expanded(child: _Sik(y: y, i: j, onTap: () => _cevapla(j))),
                ],
              ]),
            ),
          ),
      ]);
}

class _SureHalkasi extends StatelessWidget {
  final ValueNotifier<double> kalan;
  final double Function() tam;
  const _SureHalkasi({required this.kalan, required this.tam});

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
        valueListenable: kalan,
        builder: (_, v, _) {
          final az = v <= 5;
          return Ring(
            value: tam() == 0 ? 0 : v / tam(),
            size: 52,
            stroke: 6,
            color: az ? const Color(0xFFFB7185) : _altin,
            track: Colors.white.withValues(alpha: .15),
            child: Text('${v.ceil()}', style: TextStyle(color: az ? const Color(0xFFFDA4AF) : Colors.white, fontWeight: FontWeight.w900, fontSize: 18)),
          );
        },
      );
}

class _Sik extends StatelessWidget {
  final BilgiYarisi y;
  final int i;
  final VoidCallback onTap;
  const _Sik({required this.y, required this.i, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final elendi = y.elenen.contains(i);
    final dogru = y.cevaplandi && i == y.soru.answer;
    final yanlis = y.cevaplandi && i == y.secilen && !dogru;
    final renk = dogru ? _dogru : (yanlis ? _yanlis : Colors.white.withValues(alpha: .1));
    return Opacity(
      opacity: elendi || (y.cevaplandi && !dogru && !yanlis) ? .4 : 1,
      child: Material(
        color: renk,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(color: dogru || yanlis ? Colors.white70 : Colors.white.withValues(alpha: .28), width: 1.4),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          key: ValueKey('yaris-sik-$i'),
          onTap: y.cevaplandi || elendi ? null : onTap,
          child: Container(
            constraints: const BoxConstraints(minHeight: 62),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            child: Row(children: [
              Container(
                width: 32,
                height: 32,
                alignment: Alignment.center,
                decoration: BoxDecoration(color: dogru || yanlis ? Colors.white : _altin, shape: BoxShape.circle),
                child: dogru || yanlis
                    ? Icon(dogru ? Icons.check_rounded : Icons.close_rounded, color: renk, size: 21)
                    : Text(String.fromCharCode(65 + i), style: const TextStyle(color: _koyu, fontWeight: FontWeight.w900)),
              ),
              const SizedBox(width: 11),
              Expanded(
                child: Text(y.soru.options[i],
                    style: TextStyle(
                        color: Colors.white, fontSize: 15.5, fontWeight: FontWeight.w700, height: 1.3, decoration: elendi ? TextDecoration.lineThrough : null)),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}

/// Cevaptan sonra: kazanılan puan ve akılda kalacak kısa bilgi.
class _HapBilgi extends StatelessWidget {
  final BilgiYarisi y;
  const _HapBilgi({super.key, required this.y});

  @override
  Widget build(BuildContext context) {
    final d = y.cevaplar.last;
    return Semantics(
      liveRegion: true,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: _cam(kenar: _altin.withValues(alpha: .6)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Icon(d ? Icons.check_circle_rounded : (y.secilen == null ? Icons.timer_off_rounded : Icons.cancel_rounded),
                color: d ? const Color(0xFF4ADE80) : const Color(0xFFFB7185), size: 24),
            const SizedBox(width: 8),
            Expanded(
              child: Text(d ? tr('Doğru! +{0} puan', [y.sonPuan]) : (y.secilen == null ? tr('Süre doldu') : tr('Bu sefer olmadı')),
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 17)),
            ),
          ]),
          const SizedBox(height: 12),
          Text(tr('Hap bilgi'), style: const TextStyle(color: _altin, fontWeight: FontWeight.w800, fontSize: 13.5)),
          const SizedBox(height: 4),
          Text(y.soru.explanation, style: const TextStyle(color: Colors.white, fontSize: 15.5, height: 1.5)),
        ]),
      ),
    );
  }
}

/// Joker düğmesi: simge üstte, adı altta. Kullanılınca soluk kalır.
class YarisJokeri extends StatelessWidget {
  final IconData simge;
  final String ad;
  final bool acik;
  final VoidCallback? onTap;

  /// Koyu yarışma sahnesinin dışında (normal testte) kullanılan renkler.
  final Color yazi, zemin;
  const YarisJokeri({super.key, required this.simge, required this.ad, required this.onTap, this.acik = false, this.yazi = Colors.white, this.zemin = const Color(0x1FFFFFFF)});

  @override
  Widget build(BuildContext context) => Semantics(
        button: true,
        enabled: onTap != null,
        child: Opacity(
          opacity: onTap == null && !acik ? .4 : 1,
          child: Material(
            color: acik ? _altin : zemin,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: yazi.withValues(alpha: .28))),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: onTap,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
                child: Column(mainAxisSize: MainAxisSize.min, mainAxisAlignment: MainAxisAlignment.center, children: [
                  Icon(simge, color: acik ? _koyu : (yazi == Colors.white ? _altin : yazi), size: 24),
                  const SizedBox(height: 3),
                  Text(ad, textAlign: TextAlign.center, style: TextStyle(color: acik ? _koyu : yazi, fontWeight: FontWeight.w800, fontSize: 12, height: 1.15)),
                ]),
              ),
            ),
          ),
        ),
      );
}

// ---------------------------------------------------------------------------
// Bitiş
// ---------------------------------------------------------------------------

class _Bitis extends StatelessWidget {
  final BilgiYarisi y;
  final YarisTuru tur;
  final String? gun;
  final bool rekor;
  final int sure;
  final YarisOdasi? oda;
  const _Bitis({required this.y, required this.tur, required this.gun, required this.rekor, required this.sure, required this.oda});

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final s = y.sonuc;
    final alan = YarisScreen.rekorAlani(p, tur);
    final seri = p.yarisSerisi(BilgiYarisi.alan(p));
    final unvan = switch (s.oran) {
      _ when y is BilgiMerdiveni => tr('{0} basamak çıktın', [(y as BilgiMerdiveni).cikilan]),
      >= .9 => tr('Bilgi ustası'),
      >= .7 => tr('Çok iyi gidiyorsun'),
      >= .4 => tr('Güzel bir başlangıç'),
      _ => tr('Isınma turu tamam'),
    };
    final gorulen = y.sorular.take(s.cevaplar.length);
    return Konfeti(
      active: rekor || s.oran >= .7,
      child: ListView(padding: const EdgeInsets.fromLTRB(18, 18, 18, 24), children: [
        const Center(child: BrandLockup(height: 40)),
        const SizedBox(height: 18),
        const Icon(Icons.emoji_events_rounded, color: _altin, size: 82),
        const SizedBox(height: 6),
        Text(unvan, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w900, height: 1.15)),
        const SizedBox(height: 8),
        Text(fmtInt(s.puan), textAlign: TextAlign.center, style: const TextStyle(color: _altin, fontSize: 60, fontWeight: FontWeight.w900, height: 1.05)),
        if (alan != null) Text(rekor ? tr('Yeni rekor!') : tr('Rekorun: {0} puan', [fmtInt(p.yarisRekor[alan] ?? 0)]),
            textAlign: TextAlign.center, style: TextStyle(color: Colors.white.withValues(alpha: .85), fontWeight: FontWeight.w700, fontSize: 15.5)),
        const SizedBox(height: 16),
        Center(child: _Kareler(s)),
        const SizedBox(height: 16),
        Row(children: [
          _Kutu(Icons.check_circle_rounded, '${s.dogru}/${s.toplam}', tr('Doğru')),
          const SizedBox(width: 10),
          _Kutu(Icons.bolt_rounded, '${y.enSeri}', tr('En uzun seri')),
          const SizedBox(width: 10),
          _Kutu(Icons.local_fire_department_rounded, '$seri', tr('Günlük seri')),
        ]),
        if (tur == YarisTuru.oda) ...[const SizedBox(height: 18), _OdaSonucu(oda: oda!, sonuc: s)],
        if (gun != null) ...[const SizedBox(height: 18), _GunSirasi(gun: gun!, sonuc: s, sure: sure)],
        if (tur == YarisTuru.gunluk && YarisHatirlatma.destekli && !p.yarisSoruldu) ...[const SizedBox(height: 14), const _HatirlatmaOnerisi()],
        if (y.canHakki > 1 && y.can == 0 && s.cevaplar.length < s.toplam) ...[
          const SizedBox(height: 12),
          Text(tr('Canların bitti. Hap kartlarını tekrar edip yeniden dene.'),
              textAlign: TextAlign.center, style: TextStyle(color: Colors.white.withValues(alpha: .85), height: 1.4)),
        ],
        const SizedBox(height: 18),
        FilledButton.icon(
          style: _altinDugme(context),
          onPressed: () => ShareCardScreen.open(context, ShareKind.yarisma, yaris: s, gunluk: tur == YarisTuru.gunluk),
          icon: const Icon(Icons.ios_share_rounded),
          label: Text(tr('Arkadaşına meydan oku'), textAlign: TextAlign.center),
        ),
        const SizedBox(height: 10),
        OutlinedButton.icon(
          key: const ValueKey('yaris-hap'),
          style: _camDugme(context),
          onPressed: () => Navigator.of(context).push(MaterialPageRoute(
              builder: (_) => HapScreen(title: tr('Bu yarışın hap kartları'), haps: [
                    for (final q in gorulen) Hap('q:${q.id}', q.text, '${q.options[q.answer]}\n\n${q.explanation}'),
                  ]))),
          icon: const Icon(Icons.style_rounded),
          label: Text(tr('Bu yarışın hap kartları'), textAlign: TextAlign.center),
        ),
        const SizedBox(height: 10),
        OutlinedButton.icon(
          key: const ValueKey('yaris-tekrar'),
          style: _camDugme(context),
          onPressed: () {
            if (oda != null) {
              Navigator.of(context).pop();
              return;
            }
            if (tur != YarisTuru.yanlis && _kilitli(context)) return;
            final havuz = tur == YarisTuru.yanlis ? BilgiYarisi.yanlislar(p) : BilgiYarisi.havuz(p);
            final ayni = tur == YarisTuru.merdiven || (tur == YarisTuru.yanlis && havuz.length >= BilgiYarisi.yanlisEnAz);
            final kaynak = tur == YarisTuru.yanlis && !ayni ? BilgiYarisi.havuz(p) : havuz;
            final (sorular, yedek) = tur == YarisTuru.merdiven ? BilgiMerdiveni.sec(kaynak) : (BilgiYarisi.serbest(kaynak, y.sorular.length), null);
            Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (_) => YarisScreen(sorular: sorular, sure: sure, tur: ayni ? tur : YarisTuru.serbest, yedek: yedek)));
          },
          icon: const Icon(Icons.replay_rounded),
          label: Text(oda != null ? tr('Yarış salonuna dön') : gun == null ? tr('Yeniden yarış') : tr('Serbest yarışa devam et'), textAlign: TextAlign.center),
        ),
        const SizedBox(height: 4),
        TextButton(
          style: TextButton.styleFrom(foregroundColor: Colors.white, minimumSize: const Size(0, 48)),
          onPressed: () => Navigator.of(context).pop(),
          child: Text(tr('Bitir')),
        ),
      ]),
    );
  }
}

// ---------------------------------------------------------------------------
// Ana sayfa kartı
// ---------------------------------------------------------------------------

/// Ana sayfadaki logolu davet kartı.
class BilgiYarisiKarti extends StatelessWidget {
  const BilgiYarisiKarti({super.key});

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final alan = BilgiYarisi.alan(p);
    final bugun = p.gununYarisi(alan);
    final seri = p.yarisSerisi(alan);
    return SCard(
      key: const ValueKey('bilgi-yarisi-karti'),
      gradient: const LinearGradient(
        colors: AppFlavor.kolluk ? [Color(0xFF23407F), Color(0xFF0B1536)] : [Color(0xFF0F6B52), Color(0xFF062C22)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      onTap: () => BilgiYarisiScreen.open(context),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [
          Theme(data: buildTheme(SinavColors.night, font: p.fontFamily), child: const BrandMark(size: 46)),
          const SizedBox(width: 14),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(tr('Günün bilgi yarışı'), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 18)),
              const SizedBox(height: 3),
              Text(
                bugun == null
                    ? tr('{0} soru, 3 can. Bugün herkes aynı sorularda yarışıyor.', [BilgiYarisi.gunlukSoru])
                    : tr('{0} puan · {1}/{2} doğru', [fmtInt(bugun.puan), bugun.dogru, bugun.toplam]),
                style: TextStyle(color: Colors.white.withValues(alpha: .88), fontSize: 14, height: 1.35),
              ),
            ]),
          ),
          if (seri > 0) ...[
            const SizedBox(width: 8),
            const Icon(Icons.local_fire_department_rounded, color: _altin, size: 22),
            Text('$seri', style: const TextStyle(color: _altin, fontWeight: FontWeight.w900, fontSize: 18)),
          ],
        ]),
        const SizedBox(height: 14),
        FilledButton.icon(
          style: _altinDugme(context),
          onPressed: () => BilgiYarisiScreen.open(context),
          icon: Icon(bugun == null ? Icons.play_arrow_rounded : Icons.emoji_events_rounded),
          label: Text(bugun == null ? tr('Yarışmaya başla') : tr('Serbest yarışa devam et'), textAlign: TextAlign.center),
        ),
      ]),
    );
  }
}
