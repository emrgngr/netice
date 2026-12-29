/// Pro'nun değerini gösteren parçalar: Netice Kolluk Akademi kartı, benzer
/// çözümlerle karşılaştırma tablosu, fiyat karşılaştırması, Pro hoş geldin
/// ekranı, "Kazandıkların" özeti ve Pro rozeti.
library;

import 'package:material_ui/material_ui.dart';

import '../core/pro.dart';
import '../core/pro_deger.dart';
import '../core/pro_sinir.dart';
import '../core/solve.dart';
import '../l10n/l10n.dart';
import 'kolluk_logo.dart';
import 'netice_kolluk_screen.dart';
import 'pro_screen.dart';
import 'scope.dart';
import 'theme.dart';
import 'widgets.dart';

// ---------------------------------------------------------------------------
// Pro rozeti
// ---------------------------------------------------------------------------

/// Küçük altın "PRO" rozeti (profil, ana sayfa, hoş geldin ekranı).
class ProRozet extends StatelessWidget {
  final double size;
  final String text;
  const ProRozet({super.key, this.size = 12, this.text = 'PRO'});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: size * .7, vertical: size * .25),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFFF6DC8C), SinavColors.gold]),
        borderRadius: BorderRadius.circular(40),
        boxShadow: [BoxShadow(color: SinavColors.gold.withValues(alpha: .35), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(Icons.workspace_premium_rounded, size: size * 1.25, color: SinavColors.goldInk),
        SizedBox(width: size * .3),
        Text(text, style: TextStyle(color: SinavColors.goldInk, fontWeight: FontWeight.w900, fontSize: size, letterSpacing: text == 'PRO' ? 1.2 : .2)),
      ]),
    );
  }
}

// ---------------------------------------------------------------------------
// Ücretsiz deneme özeti
// ---------------------------------------------------------------------------

/// Ana sayfadaki deneme kartı: denemenin açık olduğunu bir kez bildirir; son
/// günlerde neler yapıldığını, ne ücretsiz kalıp ne kapanacağını
/// özetler. Gerek yoksa yer kaplamaz.
class ProDenemeKarti extends StatelessWidget {
  const ProDenemeKarti({super.key});

  /// Denemenin bugünkü durumu (kartta ve Pro ekranında aynı cümle).
  static String durum() {
    final pro = SinavPro.instance;
    return pro.trialWaiting
        ? tr('{0} günlük ücretsiz denemen ilk çalışmanla başlar. Kart istenmez, süre bitince ücret çekilmez.', [pro.trialDaysLeft])
        : tr('Ücretsiz denemende {0} gün kaldı. Kart istenmez, süre bitince ücret çekilmez.', [pro.trialDaysLeft]);
  }

  @override
  Widget build(BuildContext context) {
    final pro = SinavPro.instance;
    return ListenableBuilder(
      listenable: pro,
      builder: (context, _) {
        final notice = pro.trialNotice;
        if (notice == 0) return const SizedBox.shrink();
        final c = context.c;
        final k = ProKazanc.hesapla(ProgressScope.of(context), pro.trialBegan);
        final body = TextStyle(color: c.sub, height: 1.4);
        return Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: SCard(
            key: const ValueKey('deneme-ozeti'),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                const ProRozet(size: 11),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    switch (notice) {
                      1 => tr('Pro {0} gün ücretsiz açık', [SinavPro.trialLength.inDays]),
                      _ => tr('Pro denemenin bitmesine {0} gün kaldı', [pro.trialDaysLeft]),
                    },
                    style: TextStyle(color: c.ink, fontWeight: FontWeight.w900, fontSize: 16),
                  ),
                ),
              ]),
              const SizedBox(height: 8),
              if (notice > 1 && (k.soru > 0 || k.konu > 0))
                Text(tr('Denemede: {0} soru, {1} konu, {2} dakika çalışma.', [k.soru, k.konu, k.dakika]),
                    style: TextStyle(color: c.ink, fontWeight: FontWeight.w700, height: 1.4)),
              const SizedBox(height: 4),
              if (notice == 1) ...[
                Text(ProDenemeKarti.durum(), style: body.copyWith(color: c.ink, fontWeight: FontWeight.w700)),
                const SizedBox(height: 4),
              ],
              Text(
                ProSinir.instance.planli
                    ? tr('Deneme bitince konu anlatımları, hap bilgiler ve günde {0} yeni soru ücretsiz kalır; sınırsız çalışma Pro ile sürer. Çalışmaların silinmez.', [ProSinir.instance.sinir(Kota.soru)])
                    : notice == 1
                    ? tr('Sınırsız PDF ve derin çözüm açık; reklamlar Pro satın alınınca kalkar. Deneme bitince sorular, özetler ve denemeler ücretsiz kalır.')
                    : tr('Sorular, özetler ve denemeler ücretsiz kalır. Sınırsız PDF ve derin çözüm Pro ile sürer, reklamlar da kalkar. Çalışmaların silinmez.'),
                style: body,
              ),
              const SizedBox(height: 6),
              Wrap(spacing: 8, children: [
                FilledButton(
                  style: FilledButton.styleFrom(backgroundColor: c.btn, foregroundColor: Colors.white),
                  onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ProScreen())),
                  child: Text(tr('Pro\'yu incele')),
                ),
                TextButton(onPressed: pro.dismissTrialNotice, child: Text(tr('Kapat'))),
              ]),
            ]),
          ),
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Netice Kolluk Akademi kartı
// ---------------------------------------------------------------------------

/// Pro ekranındaki "Netice Kolluk Akademi Pro'da" tanıtım kartı.
class KollukAkademiProKarti extends StatelessWidget {
  const KollukAkademiProKarti({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    Widget madde(String t) => Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Padding(padding: EdgeInsets.only(top: 2), child: Icon(Icons.check_circle_rounded, size: 18, color: Color(0xFFF6DC8C))),
            const SizedBox(width: 8),
            Expanded(child: Text(t, style: TextStyle(color: Colors.white.withValues(alpha: .92), height: 1.35))),
          ]),
        );
    return SCard(
      key: const ValueKey('kolluk-akademi-pro'),
      gradient: heroGradient(c),
      onTap: () => NeticeKollukScreen.open(context),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          const KollukLogo(size: 56),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(tr('Netice Kolluk Akademi Pro\'da'), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 19, height: 1.2)),
              const SizedBox(height: 2),
              Text(kollukAkademiSlogan, style: const TextStyle(color: Color(0xFFF6DC8C), fontWeight: FontWeight.w700, height: 1.3)),
            ]),
          ),
        ]),
        const SizedBox(height: 8),
        madde(tr('Tek Pro her şeyi açar: ayrı kolluk paketi yok.')),
        madde(tr('Teşkilatlar, sahada ve masada sık yapılan hatalar, doğru bilinen yanlışlar.')),
        madde(tr('Binlerce kolluk sorusunda reklamsız çalışma ve adım adım çözüm yolu.')),
        madde(tr('Mevzuat konularını stüdyo sesiyle dinle: yolda, nöbette, sporda.')),
      ]),
    );
  }
}

// ---------------------------------------------------------------------------
// Karşılaştırma tablosu
// ---------------------------------------------------------------------------

Widget _isaret(BuildContext context, Var v, {bool netice = false}) {
  final c = context.c;
  return switch (v) {
    Var.evet => Container(
        width: 26,
        height: 26,
        decoration: BoxDecoration(color: netice ? c.btn : c.em.withValues(alpha: .85), shape: BoxShape.circle),
        child: const Icon(Icons.check_rounded, size: 17, color: Colors.white),
      ),
    Var.kismen => Container(
        width: 26,
        height: 26,
        decoration: BoxDecoration(color: c.warn.withValues(alpha: .22), shape: BoxShape.circle),
        child: Icon(Icons.remove_rounded, size: 17, color: c.dark ? c.warn : const Color(0xFFB7791F)),
      ),
    Var.yok => Container(
        width: 26,
        height: 26,
        decoration: BoxDecoration(color: c.ink.withValues(alpha: .07), shape: BoxShape.circle),
        child: Icon(Icons.close_rounded, size: 16, color: c.ink.withValues(alpha: .4)),
      ),
  };
}

/// Netice Sınav Pro ile benzer çözümlerin özellik karşılaştırması.
class ProKarsilastirmaTablosu extends StatelessWidget {
  const ProKarsilastirmaTablosu({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final narrow = MediaQuery.sizeOf(context).width < 640;
    final colW = narrow ? 56.0 : 124.0;
    final heads = proKarsilastirmaBasliklari;
    final short = proKarsilastirmaKisa;
    final rows = proKarsilastirma();
    final neticeBg = c.em.withValues(alpha: c.dark ? .16 : .09);
    Widget hucre(Widget child, int i) => Container(width: colW, color: i == 0 ? neticeBg : null, alignment: Alignment.center, padding: const EdgeInsets.symmetric(vertical: 9), child: child);
    final cizgi = Border(top: BorderSide(color: c.line));
    return SCard(
      key: const ValueKey('pro-karsilastirma'),
      padding: EdgeInsets.zero,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Column(children: [
          IntrinsicHeight(
            child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(14, 12, 6, 12),
                  child: Align(alignment: AlignmentDirectional.bottomStart, child: Text(tr('Özellik'), style: TextStyle(color: c.mute, fontWeight: FontWeight.w700, fontSize: 12.5))),
                ),
              ),
              for (var i = 0; i < 4; i++)
                Container(
                  width: colW,
                  padding: const EdgeInsets.fromLTRB(4, 12, 4, 10),
                  decoration: i == 0 ? BoxDecoration(gradient: heroGradient(c)) : null,
                  alignment: Alignment.bottomCenter,
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    if (i == 0) ...[const BrandMark(size: 22), const SizedBox(height: 4)],
                    if (narrow)
                      FittedBox(fit: BoxFit.scaleDown, child: Text(short[i], maxLines: 1, style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w800, color: i == 0 ? Colors.white : c.sub)))
                    else
                      Text(heads[i], textAlign: TextAlign.center, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: i == 0 ? Colors.white : c.sub, height: 1.2)),
                  ]),
                ),
            ]),
          ),
          for (final r in rows)
            Container(
              decoration: BoxDecoration(border: cizgi),
              child: IntrinsicHeight(
                child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(14, 9, 6, 9),
                      child: Align(alignment: AlignmentDirectional.centerStart, child: Text(r.ozellik, style: TextStyle(color: c.ink, fontSize: narrow ? 12.5 : 14, fontWeight: FontWeight.w600, height: 1.3))),
                    ),
                  ),
                  for (var i = 0; i < 4; i++) hucre(_isaret(context, r.hucreler[i], netice: i == 0), i),
                ]),
              ),
            ),
          Container(
            width: double.infinity,
            decoration: BoxDecoration(border: cizgi),
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Wrap(spacing: 14, runSpacing: 6, children: [
                for (final (v, label) in [(Var.evet, tr('Var')), (Var.kismen, tr('Kısmen')), (Var.yok, tr('Yok'))])
                  Row(mainAxisSize: MainAxisSize.min, children: [
                    Transform.scale(scale: .75, child: _isaret(context, v)),
                    const SizedBox(width: 4),
                    Text(label, style: TextStyle(color: c.mute, fontSize: 12.5)),
                  ]),
              ]),
              if (narrow) ...[
                const SizedBox(height: 8),
                for (var i = 0; i < 4; i++) Text('${short[i]}: ${heads[i]}', style: TextStyle(color: c.mute, fontSize: 12, height: 1.4)),
              ],
              const SizedBox(height: 8),
              Text(
                tr('Karşılaştırma, Aralık 2026\'da kolluk ve genel sınav hazırlığı için satılan uygulamaların, kitap setlerinin ve online kursların mağaza ve ürün sayfalarındaki bilgilere dayanır.'),
                style: TextStyle(color: c.mute, fontSize: 12, height: 1.4),
              ),
            ]),
          ),
        ]),
      ),
    );
  }
}

/// Fiyat karşılaştırması: Netice Sınav Pro ve benzer çözümlerin yıllık bedeli.
class ProFiyatKarsilastirma extends StatelessWidget {
  const ProFiyatKarsilastirma({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final gruplar = proFiyatGruplari(SinavPro.instance.priceOf(ProPlan.yearly));
    return TileGrid(
      key: const ValueKey('pro-fiyat-karsilastirma'),
      phone: 1,
      wide: 4,
      minTile: 200,
      children: [
        for (final g in gruplar)
          SCard(
            radius: 22,
            gradient: g.netice ? heroGradient(c) : null,
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Expanded(child: Text(g.ad, style: TextStyle(fontWeight: FontWeight.w900, fontSize: 15, color: g.netice ? Colors.white : c.ink))),
                if (g.netice) const ProRozet(size: 10),
              ]),
              const SizedBox(height: 6),
              Text.rich(TextSpan(children: [
                TextSpan(text: g.fiyat, style: TextStyle(fontWeight: FontWeight.w900, fontSize: 22, color: g.netice ? const Color(0xFFF6DC8C) : c.ink)),
                TextSpan(text: ' ${g.birim}', style: TextStyle(color: g.netice ? Colors.white.withValues(alpha: .85) : c.sub)),
              ])),
              const SizedBox(height: 6),
              Text(g.not, style: TextStyle(color: g.netice ? Colors.white.withValues(alpha: .9) : c.sub, height: 1.4)),
            ]),
          ),
      ],
    );
  }
}

/// Fiyat güvencesi notu.
class ProFiyatGuvencesi extends StatelessWidget {
  final bool onDark;
  const ProFiyatGuvencesi({super.key, this.onDark = false});

  @override
  Widget build(BuildContext context) {
    if (!proFiyatGuvencesi) return const SizedBox.shrink();
    final c = context.c;
    final fg = onDark ? Colors.white : c.ink;
    return Container(
      key: const ValueKey('pro-fiyat-guvencesi'),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: onDark ? Colors.white.withValues(alpha: .1) : c.accSoft,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: onDark ? Colors.white.withValues(alpha: .25) : c.line),
      ),
      child: Row(children: [
        Icon(Icons.verified_user_rounded, color: onDark ? const Color(0xFFF6DC8C) : c.accInk),
        const SizedBox(width: 10),
        Expanded(
          child: Text.rich(TextSpan(children: [
            TextSpan(text: '${tr('Fiyat güvencesi')}: ', style: TextStyle(fontWeight: FontWeight.w900, color: fg)),
            TextSpan(text: tr('Bugün abone olursan aboneliğin sürdükçe fiyatın değişmez. Yeni sorular, sınavlar ve özellikler ek ücret olmadan gelir.'), style: TextStyle(color: fg, height: 1.4)),
          ])),
        ),
      ]),
    );
  }
}

// ---------------------------------------------------------------------------
// Kazandıkların
// ---------------------------------------------------------------------------

String _sayi(int n) => fmtInt(n);

/// Pro açıkken: Pro'dan bu yana çalışma özeti ve soru başına maliyet.
class ProKazancKarti extends StatelessWidget {
  const ProKazancKarti({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final pro = SinavPro.instance;
    final k = ProKazanc.hesapla(ProgressScope.of(context), pro.since);
    final defter = SolutionBook.instance.items.length;
    // Ödenen yaklaşık tutar: yıllıkta yıl bedeli, aylıkta geçen ay sayısı kadar.
    final odenen = switch (pro.plan) {
      ProPlan.aiYearly => 599.0,
      ProPlan.monthly => 59.0 * (k.gun <= 0 ? 1 : (k.gun / 30).ceil()),
      _ => 349.0,
    };
    final kurus = k.soruBasinaKurus(odenen);
    Widget stat(IconData i, String v, String l) => SCard(
          radius: 18,
          padding: const EdgeInsets.all(12),
          child: Row(children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(color: c.accSoft, borderRadius: BorderRadius.circular(12)),
              child: Icon(i, color: c.accInk, size: 20),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(v, style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18, color: c.ink)),
                Text(l, maxLines: 2, style: TextStyle(color: c.sub, fontSize: 12, height: 1.2)),
              ]),
            ),
          ]),
        );
    return Column(key: const ValueKey('pro-kazanc'), crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      SectionTitle(k.gun > 0 ? tr('Pro ile {0} günde kazandıkların', [k.gun]) : tr('Pro ile kazandıkların')),
      TileGrid(phone: 2, wide: 3, minTile: 150, children: [
        stat(Icons.task_alt_rounded, _sayi(k.soru), tr('çözülen soru')),
        stat(Icons.check_rounded, _sayi(k.dogru), tr('doğru cevap')),
        stat(Icons.timer_outlined, _sayi(k.dakika), tr('dakika çalışma')),
        stat(Icons.menu_book_rounded, _sayi(k.konu), tr('okunan konu')),
        stat(Icons.style_outlined, _sayi(k.hap), tr('hap kartı')),
        stat(Icons.auto_stories_outlined, _sayi(defter), tr('kayıtlı çözüm')),
      ]),
      const SizedBox(height: 10),
      SCard(
        color: c.emSoft,
        child: Row(children: [
          Icon(Icons.savings_outlined, color: c.accInk, size: 28),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              kurus == null
                  ? tr('Her çözdüğün soruyla Pro\'nun soru başına maliyeti düşer. Bugün 20 soruyla başla.')
                  : kurus < 100
                      ? tr('Pro\'nun şu ana kadar soru başına maliyeti {0} kuruş. Çözdükçe daha da düşer; reklamsız geçen her dakika senin.', [kurus])
                      : tr('Pro\'nun şu ana kadar soru başına maliyeti {0} TL. Çözdükçe düşer; reklamsız geçen her dakika senin.', [(kurus / 100).toStringAsFixed(2).replaceAll('.', ',')]),
              style: TextStyle(color: c.ink, height: 1.4, fontWeight: FontWeight.w600),
            ),
          ),
        ]),
      ),
    ]);
  }
}

// ---------------------------------------------------------------------------
// Hoş geldin ekranı
// ---------------------------------------------------------------------------

IconData proAcilanSimge(int i) => const [
      Icons.block_rounded,
      Icons.route_rounded,
      Icons.local_police_outlined,
      Icons.graphic_eq_rounded,
      Icons.auto_awesome_rounded,
      Icons.workspace_premium_rounded,
      Icons.picture_as_pdf_outlined,
    ][i];

/// Satın alma tamamlanınca bir kez açılan sıcak karşılama: açılanlar,
/// Netice Kolluk Akademi, fiyat güvencesi ve ilk adımlar.
class ProHosGeldinScreen extends StatelessWidget {
  const ProHosGeldinScreen({super.key});

  static void open(BuildContext context) => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ProHosGeldinScreen()));

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final pro = SinavPro.instance;
    final plan = pro.plan ?? ProPlan.yearly;
    return Scaffold(
      appBar: AppBar(title: FitText(tr('Netice Sınav Pro'), maxLines: 2)),
      body: PageBody(max: 980, children: [
        SCard(
          key: const ValueKey('pro-hos-geldin'),
          gradient: heroGradient(c),
          padding: const EdgeInsets.all(22),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              const ProRozet(size: 14),
              const Spacer(),
              Text(plan.title, style: TextStyle(color: Colors.white.withValues(alpha: .85), fontWeight: FontWeight.w700)),
            ]),
            const SizedBox(height: 14),
            Text(tr('Hoş geldin, artık Pro\'sun!'), style: const TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w900, height: 1.2)),
            const SizedBox(height: 8),
            Text(
              tr('Doğru kararı verdin. Netice Kolluk Akademi dahil bütün Netice Sınav artık reklamsız, çözüm yollu ve stüdyo sesli. Yıllık planda bu, günde 1 TL\'den az.'),
              style: TextStyle(color: Colors.white.withValues(alpha: .92), height: 1.45),
            ),
            const SizedBox(height: 14),
            const ProFiyatGuvencesi(onDark: true),
          ]),
        ),
        SectionTitle(tr('Senin için açılanlar')),
        TileGrid(phone: 1, wide: 3, minTile: 220, children: [
          for (final (i, a) in proAcilanlar(plan.aiLimit).indexed)
            FeatureTile(icon: proAcilanSimge(a.simge), tint: i == 2 ? SinavColors.gold : c.em, title: a.baslik, text: a.metin, textLines: 6, arrow: false),
        ]),
        SectionTitle(tr('İlk üç adım')),
        TileGrid(phone: 1, wide: 3, minTile: 220, children: [
          FeatureTile(
            icon: Icons.local_police_outlined,
            title: tr('Netice Kolluk Akademi\'yi aç'),
            text: tr('Teşkilatını seç, sık yapılan hatalarla başla.'),
            onTap: () => NeticeKollukScreen.open(context),
          ),
          FeatureTile(
            icon: Icons.route_rounded,
            title: tr('Bir soruda çözüm yolunu dene'),
            text: tr('Yanlış yaptığın ilk soruda "Çözüm yolu" kendiliğinden açılır.'),
            arrow: false,
          ),
          FeatureTile(
            icon: Icons.graphic_eq_rounded,
            title: tr('Stüdyo sesli podcast dinle'),
            text: tr('Bir konunun podcastini aç, sesini seç.'),
            arrow: false,
          ),
        ]),
        const SizedBox(height: 18),
        SizedBox(
          width: double.infinity,
          child: FilledButton(
            style: FilledButton.styleFrom(backgroundColor: c.btn, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 14)),
            onPressed: () => Navigator.of(context).maybePop(),
            child: Text(tr('Çalışmaya başla')),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          tr('Netice\'yi seçtiğin için teşekkürler. Yeni sorular ve sınavlar senin desteğinle geliyor.'),
          textAlign: TextAlign.center,
          style: TextStyle(color: c.mute, height: 1.4),
        ),
      ]),
    );
  }
}
