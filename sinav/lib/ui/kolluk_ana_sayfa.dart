/// Netice Kolluk uygulamasının ana sayfası: yalnız kolluk personeli için.
///
/// Netice Sınav'ın sınav odaklı ana sayfası (geri sayım, net, lig) yerine
/// görev merkezli bir pano: görevim, hızlı cevap, saha kartları, bugünün
/// saha uyarısı ve maddesi, resmî duyurular, görev yolu ve araçlar.
library;

import 'package:material_ui/material_ui.dart';

import '../ads/ad_slot.dart';
import '../ads/ads.dart';
import '../core/kolluk_basucu.dart';
import '../core/kolluk_rehber.dart';
import '../core/kolluk_vaka.dart' show kollukVakalari;
import '../core/models.dart';
import '../l10n/l10n.dart';
import 'app_menu.dart';
import 'hap_calisma_screen.dart';
import 'hap_screen.dart';
import 'community_screens.dart' show MeydanKarti;
import 'kolluk_araclar.dart';
import 'kolluk_basucu_screen.dart';
import 'kolluk_duyuru_screen.dart';
import 'kolluk_logo.dart';
import 'kolluk_rehber_screen.dart';
import 'kolluk_vaka_screen.dart';
import 'netice_kolluk_screen.dart';
import 'notebook_screen.dart';
import 'pro_deger_ui.dart';
import 'pro_kilit.dart';
import 'bilgi_yarisi_screen.dart';
import 'scope.dart';
import 'shell.dart';
import 'theme.dart';
import 'security_screen.dart';
import 'topic_screen.dart';
import 'update_ui.dart';
import 'widgets.dart';

void _push(BuildContext context, Widget w) => Navigator.of(context).push(MaterialPageRoute(builder: (_) => w));

/// Lacivert-altın kahraman zemini (logodaki kare ile aynı aile).
const _lacivert = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [Color(0xFF22377A), Color(0xFF101C47), Color(0xFF070E2A)],
);
const _altin = Color(0xFFF3D27A);

int get _gun {
  final n = DateTime.now();
  return n.difference(DateTime(n.year)).inDays + n.year * 366;
}

class KollukAnaSayfa extends StatelessWidget {
  const KollukAnaSayfa({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final p = ProgressScope.of(context);
    final rol = kollukRol(p.kollukRol.isEmpty ? varsayilanRol(p.activeExam) : p.kollukRol);
    final hata = kollukHatalari[_gun % kollukHatalari.length];
    final maddeler = [for (final t in rol.konular(rol.temel)) ...t.haps.where((h) => h.madde)];
    final madde = maddeler.isEmpty ? null : maddeler[_gun % maddeler.length];
    final maddeKonu = madde == null ? null : rol.konular(rol.temel).firstWhere((t) => t.haps.contains(madde));
    final wide = MediaQuery.sizeOf(context).width >= 900;

    return Scaffold(
      bottomNavigationBar: const AdBannerBar(AdPage.home),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: wide ? null : IconButton(tooltip: tr('Tüm menü'), onPressed: () => AppMenuDrawer.open(context), icon: const Icon(Icons.menu_rounded)),
        title: wide ? null : Semantics(label: tr('Netice Kolluk'), child: const KollukLockup(height: 34)),
        actions: [
          // Canva A taslağı: altın çerçeveli yuvarlak arama düğmesi.
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Material(
              shape: CircleBorder(side: BorderSide(color: c.accInk.withValues(alpha: .55), width: 1.4)),
              color: Colors.transparent,
              clipBehavior: Clip.antiAlias,
              child: IconButton(tooltip: tr('Ara'), onPressed: () => SearchScreen.open(context), icon: Icon(Icons.search_rounded, color: c.accInk)),
            ),
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: PageBody(max: 1100, children: [
        // Yeni sürüm ve mevzuat değişikliği kartları (yoksa yer kaplamaz).
        const UpdateBanner(),
        const MevzuatBanner(),
        const ProDenemeKarti(),
        const ProGecisKarti(),
        _Gorevim(rolId: rol.id, ad: p.nickname),
        const SizedBox(height: 14),
        // Haber sitelerindeki manşet kaydırıcısı gibi: resmî duyurular ve sınav haberleri en üstte.
        const KollukDuyuruSlider(),
        const SizedBox(height: 16),
        const _Kisayollar(),
        const SizedBox(height: 16),
        const _HizliCevap(),
        const AdSlot.card(AdPage.home, padding: EdgeInsets.only(top: 16)),
        SectionTitle(tr('Suç ve vaka rehberi')),
        TileGrid(phone: 2, wide: 4, minTile: 150, children: [
          for (final v in kollukVakalari.take(7))
            FeatureTile(
              key: ValueKey('ana-vaka-${v.id}'),
              icon: Icons.manage_search_rounded,
              title: v.ad,
              trailing: tr('{0} adım', [v.bolumler.fold<int>(0, (a, b) => a + b.adimlar.length)]),
              arrow: false,
              onTap: () => _push(context, KollukVakaDetay(id: v.id)),
            ),
          FeatureTile(
            key: const ValueKey('ana-vaka-tumu'),
            icon: Icons.format_list_bulleted_rounded,
            title: tr('Tüm suçlar ve ortak adımlar'),
            trailing: '${kollukVakalari.length}',
            arrow: false,
            onTap: () => KollukVakaScreen.open(context),
          ),
        ]),
        SectionTitle(tr('Saha araçları')),
        TileGrid(phone: 2, wide: 4, minTile: 150, children: [
          for (final (i, ad, aciklama, ac) in kollukSahaAraclari())
            FeatureTile(icon: i, title: ad, text: aciklama, textLines: 2, onTap: () => ac(context)),
        ]),
        SectionTitle(tr('Sahada en çok lazım olanlar')),
        TileGrid(phone: 2, wide: 4, minTile: 150, children: [
          for (final k in sahaKartlari.take(7))
            FeatureTile(
              icon: sahaSimge(k.id),
              title: sahaAdi(k.id),
              trailing: tr('{0} bilgi', [k.bolumler.length]),
              arrow: false,
              onTap: () => _push(context, SahaKartiScreen(kart: k)),
            ),
          FeatureTile(
            icon: Icons.grid_view_rounded,
            title: tr('Tüm saha kartları'),
            trailing: '${sahaKartlari.length}',
            arrow: false,
            onTap: () => _push(context, const KollukSahaKartlariScreen()),
          ),
        ]),
        SectionTitle(tr('Bilgi yarışması')),
        const BilgiYarisiKarti(),
        const SizedBox(height: 12),
        const MeydanKarti(),
        SectionTitle(tr('Hap kart çalışması')),
        const HapCalismaKarti(),
        SectionTitle(tr('Bugünün saha uyarısı')),
        HataKarti(hata: hata),
        if (madde != null) ...[
          SectionTitle(tr('Bugünün maddesi')),
          _MaddeKarti(hap: madde, konu: maddeKonu),
        ],
        SectionTitle(tr('Görevine göre çalışma yolu')),
        KollukRolKarti(rol: rol),
        SectionTitle(tr('Araçlar')),
        TileGrid(phone: 2, wide: 4, minTile: 150, children: [
          FeatureTile(icon: Icons.hourglass_bottom_rounded, title: tr('Süreler ve sayılar'), arrow: false, onTap: () => _push(context, const KollukSureScreen())),
          FeatureTile(icon: Icons.rule_rounded, title: tr('Sık hatalar'), arrow: false, onTap: () => Shell.go(context, 2)),
          FeatureTile(icon: Icons.local_library_rounded, title: tr('Mevzuat kütüphanesi'), arrow: false,
              onTap: () => NeticeKollukScreen.open(context, sekme: KollukSekme.kutuphane)),
          FeatureTile(icon: Icons.translate_rounded, title: tr('Kolluk sözlüğü'), arrow: false,
              onTap: () => NeticeKollukScreen.open(context, sekme: KollukSekme.sozluk)),
          FeatureTile(icon: Icons.inventory_2_outlined, title: tr('Soru bankası'), arrow: false, onTap: () => Shell.go(context, 3)),
          FeatureTile(icon: Icons.error_outline_rounded, title: tr('Yanlış defteri'), arrow: false,
              trailing: p.wrongBook.isEmpty ? null : '${p.wrongBook.length}', onTap: () => _push(context, const NotebookScreen())),
          FeatureTile(icon: Icons.schedule_rounded, title: tr('Nöbet modu'), arrow: false, onTap: () => _push(context, const ShiftScreen())),
          FeatureTile(icon: Icons.military_tech_outlined, title: tr('Terfi takvimi'), arrow: false, onTap: () => _push(context, const PersonalDatesScreen())),
        ]),
        const SizedBox(height: 14),
        SCard(
          key: const ValueKey('neden-netice-kolluk'),
          onTap: () => NedenNeticeKollukScreen.open(context),
          child: Row(children: [
            Icon(Icons.workspace_premium_outlined, color: c.accInk),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(tr('Neden Netice Kolluk?'), style: TextStyle(fontWeight: FontWeight.w900, color: c.ink)),
                Text(tr('Benzer uygulamalarla karşılaştır'), style: TextStyle(color: c.sub, fontSize: 12.5)),
              ]),
            ),
            Icon(Icons.chevron_right_rounded, color: c.sub),
          ]),
        ),
        const SizedBox(height: 16),
        Text(tr('Bilgiler resmî metne dayanır; kesin işlem için bağlantıdaki güncel metne bakın. Netice Kolluk resmî bir kurumla bağlantılı değildir.'),
            style: TextStyle(color: c.mute, fontSize: 12, height: 1.4)),
      ]),
    );
  }
}

/// "Görevim" kartı: personelin görevi, değiştirme düğmesi ve slogan.
class _Gorevim extends StatelessWidget {
  final String rolId;
  final String ad;
  const _Gorevim({required this.rolId, required this.ad});

  @override
  Widget build(BuildContext context) {
    // Sayılar seçili görevin yolundan gelir; bütün teşkilatların toplamı altta yazar.
    final konular = kollukRol(rolId).tumKonular;
    final kimlik = {for (final t in konular) t.id};
    final metin = kollukKanunlari.where((k) => k.konular.any(kimlik.contains)).length;
    final hap = konular.fold<int>(0, (a, t) => a + t.haps.length);
    final soru = konular.fold<int>(0, (a, t) => a + t.questions.length);
    // Canva A taslağı: cam görünümlü, altın çerçeveli sayı çipleri.
    Widget stat(IconData i, String v, String l, double w) => Container(
          width: w,
          padding: const EdgeInsets.fromLTRB(10, 9, 10, 9),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: .07),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: _altin.withValues(alpha: .28)),
          ),
          child: Row(children: [
            Icon(i, color: _altin, size: 18),
            const SizedBox(width: 8),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(v, maxLines: 1, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 17)),
                ),
                Text(l, style: TextStyle(color: Colors.white.withValues(alpha: .78), fontSize: 11.5)),
              ]),
            ),
          ]),
        );
    return Container(
      key: const ValueKey('kolluk-gorevim'),
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 16),
      decoration: BoxDecoration(
        gradient: _lacivert,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: _altin.withValues(alpha: .35)),
        boxShadow: [BoxShadow(color: const Color(0xFF070E2A).withValues(alpha: .25), blurRadius: 18, offset: const Offset(0, 8))],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          const KollukLogo(size: 56),
          const SizedBox(width: 14),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(ad.isEmpty ? tr('Görevin') : tr('Görevin, {0}', [ad]),
                  style: TextStyle(color: Colors.white.withValues(alpha: .8), fontWeight: FontWeight.w700, fontSize: 12.5, letterSpacing: .4)),
              const SizedBox(height: 2),
              Row(children: [
                Icon(rolSimge(rolId), color: _altin, size: 20),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(rolAdi(rolId),
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 20, height: 1.2)),
                ),
              ]),
            ]),
          ),
          TextButton(
            key: const ValueKey('gorev-degistir'),
            onPressed: () => gorevSec(context),
            style: TextButton.styleFrom(foregroundColor: _altin),
            child: Text(tr('Değiştir'), style: const TextStyle(fontWeight: FontWeight.w800)),
          ),
        ]),
        const SizedBox(height: 10),
        Text(tr('Sahada doğru karar, sınavda net başarı.'), style: const TextStyle(color: _altin, fontWeight: FontWeight.w800)),
        const SizedBox(height: 12),
        LayoutBuilder(builder: (context, box) {
          const gap = 8.0;
          final cols = box.maxWidth >= 560 ? 4 : 2;
          final w = (box.maxWidth - gap * (cols - 1)) / cols;
          return Wrap(spacing: gap, runSpacing: gap, children: [
            stat(Icons.menu_book_rounded, '${konular.length}', tr('konu'), w),
            stat(Icons.gavel_rounded, '$metin', tr('resmî metin'), w),
            stat(Icons.star_rounded, fmtInt(hap), tr('hap bilgi'), w),
            stat(Icons.quiz_rounded, fmtInt(soru), tr('soru'), w),
          ]);
        }),
        // Adayların sayısı sınav derslerini de içerir; mevzuat toplamıyla kıyaslanmaz.
        if (soru < kollukSayilar().soru) ...[
          const SizedBox(height: 10),
          Text(tr('Sayılar senin görevine göre. Bütün teşkilatların mevzuatında toplam {0} soru var.', [fmtInt(kollukSayilar().soru)]),
              style: TextStyle(color: Colors.white.withValues(alpha: .78), fontSize: 12, height: 1.35)),
        ],
      ]),
    );
  }
}

/// Canva A taslağı: lacivert cam karolarda altı ana kısayol (telefonda 3×2, genişte tek sıra).
class _Kisayollar extends StatelessWidget {
  const _Kisayollar();

  @override
  Widget build(BuildContext context) {
    final ogeler = <(Key, IconData, String, VoidCallback)>[
      (const ValueKey('kisayol-vaka'), Icons.manage_search_rounded, tr('Suç ve vaka rehberi'), () => KollukVakaScreen.open(context)),
      (const ValueKey('kisayol-mevzuat'), Icons.gavel_rounded, tr('Mevzuat'), () => Shell.go(context, 1)),
      (const ValueKey('kisayol-tutanak'), Icons.description_outlined, tr('Tutanaklar'), () => KollukTutanakScreen.open(context)),
      (const ValueKey('kisayol-saha'), Icons.local_police_outlined, tr('Saha araçları'), () => Shell.go(context, 2)),
      (const ValueKey('kisayol-hizli'), Icons.bolt_rounded, tr('Hızlı cevap'), () => _push(context, const KollukRehberiScreen())),
      (const ValueKey('kisayol-sinav'), Icons.military_tech_outlined, tr('Sınav'), () => Shell.go(context, 3)),
    ];
    return LayoutBuilder(builder: (context, box) {
      const gap = 10.0;
      final cols = box.maxWidth >= 720 ? 6 : 3;
      final w = (box.maxWidth - gap * (cols - 1)) / cols;
      return Wrap(spacing: gap, runSpacing: gap, children: [
        for (final (k, i, ad, ac) in ogeler)
          SizedBox(
            width: w,
            height: 104,
            child: Material(
              key: k,
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(18),
              clipBehavior: Clip.antiAlias,
              child: Ink(
                decoration: BoxDecoration(
                  gradient: _lacivert,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: _altin.withValues(alpha: .32)),
                  boxShadow: [BoxShadow(color: const Color(0xFF070E2A).withValues(alpha: .18), blurRadius: 10, offset: const Offset(0, 4))],
                ),
                child: InkWell(
                  onTap: ac,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(8, 12, 8, 10),
                    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                      Icon(i, color: _altin, size: 30),
                      const SizedBox(height: 8),
                      Flexible(
                        child: FitText(ad,
                            textAlign: TextAlign.center,
                            minScale: 0.6,
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 13, height: 1.15)),
                      ),
                    ]),
                  ),
                ),
              ),
            ),
          ),
      ]);
    });
  }
}

/// Görev seçimi (ana sayfa ve ilk açılış).
Future<void> gorevSec(BuildContext context) => showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) {
        final p = ProgressScope.read(context);
        final c = ctx.c;
        final secili = p.kollukRol.isEmpty ? varsayilanRol(p.activeExam) : p.kollukRol;
        return SafeArea(
          child: ListView(shrinkWrap: true, padding: const EdgeInsets.fromLTRB(16, 0, 16, 16), children: [
            Text(tr('Görevin ne?'), style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: c.ink)),
            const SizedBox(height: 4),
            Text(tr('Ana sayfa, saha kartları ve çalışma yolu görevine göre düzenlenir.'), style: TextStyle(color: c.sub)),
            const SizedBox(height: 10),
            for (final (kume, roller) in gorevKumeleri()) ...[
              Padding(padding: const EdgeInsets.fromLTRB(4, 12, 4, 6), child: Text(kume, style: TextStyle(color: c.accInk, fontWeight: FontWeight.w800))),
              for (final r in roller)
              ListTile(
                key: ValueKey('gorev-${r.id}'),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                selected: r.id == secili,
                selectedTileColor: c.accSoft,
                leading: Icon(rolSimge(r.id), color: c.accInk),
                title: Text(rolAdi(r.id), style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
                subtitle: Text(rolAciklama(r.id), style: TextStyle(color: c.sub, fontSize: 12.5)),
                trailing: r.id == secili ? Icon(Icons.check_circle_rounded, color: c.accInk) : null,
                onTap: () {
                  p.setKollukRol(r.id);
                  if (r.aday != null) {
                    p.addExam(r.aday!);
                    p.setActiveExam(r.aday!);
                  }
                  Navigator.pop(ctx);
                },
              ),
            ],
          ]),
        );
      },
    );

/// Hızlı cevap: kolluk rehberinde arama (internetsiz).
class _HizliCevap extends StatelessWidget {
  const _HizliCevap();

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    void ac(String s) => _push(context, KollukRehberiScreen(sorgu: s));
    return SCard(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Icon(Icons.bolt_rounded, color: c.accInk),
          const SizedBox(width: 8),
          Expanded(
            child: Text(tr('Hızlı cevap'), style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16, color: c.ink)),
          ),
          const SizedBox(width: 8),
          Pill(tr('İnternetsiz')),
        ]),
        const SizedBox(height: 10),
        TextField(
          key: const ValueKey('kolluk-hizli-cevap'),
          textInputAction: TextInputAction.search,
          onSubmitted: (s) => s.trim().isEmpty ? null : ac(s.trim()),
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.search_rounded),
            hintText: tr('Sor: gözaltı süresi, ifade alma, kimlik sorma…'), hintMaxLines: 8,
          ),
        ),
        const SizedBox(height: 10),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final s in [tr('Gözaltı süresi'), tr('Önleme araması'), tr('Zor kullanma'), tr('Uzaklaştırma kararı'), tr('Alkollü araç'), tr('Disiplin cezası')])
            ActionChip(label: Text(s), onPressed: () => ac(s)),
        ]),
      ]),
    );
  }
}

/// Bugünün maddesi: görevin temel mevzuatından bir madde kartı.
class _MaddeKarti extends StatelessWidget {
  final Hap hap;
  final Topic? konu;
  const _MaddeKarti({required this.hap, required this.konu});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return SCard(
      onTap: konu == null ? null : () => _push(context, TopicScreen(topic: konu!)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Icon(Icons.gavel_rounded, color: c.accInk, size: 20),
          const SizedBox(width: 8),
          Expanded(child: Text(hap.front, style: TextStyle(fontWeight: FontWeight.w900, color: c.ink, fontSize: 15.5))),
        ]),
        const SizedBox(height: 8),
        Text(hap.back, style: TextStyle(color: c.ink, height: 1.45)),
        if (konu != null) ...[
          const SizedBox(height: 8),
          Text(konu!.title, style: TextStyle(color: c.sub, fontSize: 12.5, fontWeight: FontWeight.w700)),
        ],
        const SizedBox(height: 6),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton.icon(
            onPressed: () => _push(context, HapScreen(title: tr('Bugünün maddesi'), haps: [hap])),
            icon: const Icon(Icons.style_outlined, size: 18),
            label: Text(tr('Kart olarak çalış')),
          ),
        ),
      ]),
    );
  }
}

/// Bütün saha kartları tek sayfada.
class KollukSahaKartlariScreen extends StatelessWidget {
  const KollukSahaKartlariScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Scaffold(
      appBar: AppBar(title: FitText(tr('Saha kartları'), maxLines: 2)),
      body: PageBody(max: 1000, children: [
        Text(tr('Görevde en çok başvurulan durumlar: dayanak maddesiyle kısa bilgi, konunun tamamı ve resmî metin.'), style: TextStyle(color: c.sub, height: 1.4)),
        const SizedBox(height: 12),
        TileGrid(children: [
          for (final k in sahaKartlari)
            FeatureTile(
              icon: sahaSimge(k.id),
              title: sahaAdi(k.id),
              text: k.konular.map((t) => kisaKonu(t)).join(' · '),
              textLines: 2,
              trailing: tr('{0} bilgi', [k.bolumler.length]),
              onTap: () => _push(context, SahaKartiScreen(kart: k)),
            ),
        ]),
      ]),
    );
  }
}
