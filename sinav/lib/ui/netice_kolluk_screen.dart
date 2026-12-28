/// Netice Kolluk: kolluğu ilgilendiren her şey tek bölümde; teşkilatlar,
/// sahada ve masada sık yapılan hatalar ve doğru bilinen yanlışlar dahil. Polis,
/// jandarma, sahil güvenlik, bekçi, özel güvenlik, askerî personel, gümrük
/// muhafaza ve infaz koruma adayları ile görevdeki personel için mevzuat,
/// ders anlatımları, hap bilgiler, soru bankası, sözlük ve kariyer araçları.
///
/// İçerik kolluk mevzuatı derslerinden (kmev_*) ve meslek derslerinden gelir;
/// bu ekran yalnız düzenler. Rehberin ayrıntılı sayfaları (görev yolu, saha
/// kartları, süreler) kolluk_rehber_screen.dart'tadır.
library;

import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import 'sinav_bilgi_screen.dart';
import '../ads/ad_slot.dart';
import '../ads/ads.dart';
import '../core/content.dart';
import '../core/flavor.dart';
import '../core/kolluk_basucu.dart';
import '../core/kolluk_kutuphane.dart';
import '../core/kolluk_rehber.dart';
import '../core/kolluk_sartlar.dart';
import '../core/kolluk_sozluk.dart';
import '../core/mevzuat_kaynak.dart';
import '../core/models.dart';
import '../core/pro.dart';
import '../core/pro_deger.dart';
import '../core/search.dart';
import '../l10n/l10n.dart';
import 'hap_calisma_screen.dart';
import 'hap_screen.dart';
import 'ders_yolu.dart';
import 'kolluk_ana_sayfa.dart' show gorevSec;
import 'kolluk_basucu_screen.dart';
import 'kolluk_duyuru_screen.dart';
import 'kolluk_kutuphane_screen.dart';
import 'kolluk_logo.dart';
import 'kolluk_rehber_screen.dart';
import 'pdf_export_sheet.dart';
import 'pro_deger_ui.dart';
import 'pro_screen.dart';
import 'question_bank_screen.dart';
import 'bilgi_yarisi_screen.dart';
import 'scope.dart';
import 'security_screen.dart';
import 'theme.dart';
import 'topic_screen.dart';
import 'widgets.dart';

void _push(BuildContext context, Widget w) => Navigator.of(context).push(MaterialPageRoute(builder: (_) => w));

/// Sekmeler (sıra = ekrandaki sıra).
enum KollukSekme { basla, sinav, teskilat, hatalar, mevzuat, kutuphane, anlatim, hap, soru, sozluk, kariyer }

String _sekmeAdi(KollukSekme s) => switch (s) {
      KollukSekme.basla => AppFlavor.kolluk ? tr('Görev yolu') : tr('Başla'),
      KollukSekme.sinav => tr('Sınavım'),
      KollukSekme.teskilat => tr('Teşkilatlar'),
      KollukSekme.hatalar => tr('Hatalar ve yanlışlar'),
      KollukSekme.mevzuat => tr('Mevzuat'),
      KollukSekme.kutuphane => tr('Kütüphane'),
      KollukSekme.anlatim => tr('Ders anlatımları'),
      KollukSekme.hap => tr('Hap bilgiler'),
      KollukSekme.soru => tr('Soru bankası'),
      KollukSekme.sozluk => tr('Sözlük'),
      KollukSekme.kariyer => AppFlavor.kolluk ? tr('Kariyer ve saha') : tr('Kariyer'),
    };

IconData _sekmeSimge(KollukSekme s) => switch (s) {
      KollukSekme.basla => Icons.flag_rounded,
      KollukSekme.sinav => Icons.assignment_turned_in_outlined,
      KollukSekme.teskilat => Icons.account_tree_outlined,
      KollukSekme.hatalar => Icons.rule_rounded,
      KollukSekme.mevzuat => Icons.gavel_rounded,
      KollukSekme.kutuphane => Icons.local_library_rounded,
      KollukSekme.anlatim => Icons.menu_book_rounded,
      KollukSekme.hap => Icons.medication_outlined,
      KollukSekme.soru => Icons.inventory_2_outlined,
      KollukSekme.sozluk => Icons.translate_rounded,
      KollukSekme.kariyer => Icons.military_tech_outlined,
    };

/// Netice Sınav'da gösterilen sekmeler. Tam mevzuat kütüphanesi (ve saha
/// araçları) yalnız Netice Kolluk uygulamasında; Sınav'da kolluk sınavlarının
/// soruları ve konu anlatımları kalır, yerine "Netice Kolluk'u indir" kartı çıkar.
List<KollukSekme> get kollukGorunenSekmeler =>
    AppFlavor.kolluk ? KollukSekme.values : [for (final s in KollukSekme.values) if (s != KollukSekme.kutuphane) s];

/// Kolluk sınavları (Güvenlik grubu).
List<Exam> get kollukSinavlari => [for (final e in Content.exams) if (e.group == 'Güvenlik') e];

class NeticeKollukScreen extends StatelessWidget {
  final KollukSekme sekme;

  /// Gösterilecek sekmeler (boşsa hepsi). Netice Kolluk uygulamasında alt
  /// menünün Mevzuat, Saha ve Sınav sayfaları bu ekranın bir bölümünü gösterir.
  final List<KollukSekme> sekmeler;

  /// Alt menüdeki sayfa (geri oku yok, başlık yazı).
  final String? baslik;

  const NeticeKollukScreen({super.key, this.sekme = KollukSekme.basla, this.sekmeler = const [], this.baslik});

  static void open(BuildContext context, {KollukSekme sekme = KollukSekme.basla}) => _push(context, NeticeKollukScreen(sekme: sekme));

  static Widget _govde(KollukSekme s) => switch (s) {
        KollukSekme.basla => const _Basla(),
        KollukSekme.sinav => const _Sinavim(),
        KollukSekme.teskilat => const KollukTeskilatlarSekmesi(),
        KollukSekme.hatalar => const KollukHatalarSekmesi(),
        KollukSekme.mevzuat => const _Mevzuat(),
        KollukSekme.kutuphane => const KollukKutuphaneSekmesi(),
        KollukSekme.anlatim => const _Anlatim(),
        KollukSekme.hap => const _Hap(),
        KollukSekme.soru => const _Soru(),
        KollukSekme.sozluk => const _Sozluk(),
        KollukSekme.kariyer => const _Kariyer(),
      };

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final liste = sekmeler.isEmpty ? kollukGorunenSekmeler : sekmeler;
    final ilk = liste.indexOf(sekme);
    // Kütüphane arka planda hazırlanmaya başlasın; sekmeye gelince arama anında çalışır.
    if (AppFlavor.kolluk) KollukKutuphane.instance.hazirla();
    return DefaultTabController(
      length: liste.length,
      initialIndex: ilk < 0 ? 0 : ilk,
      child: Scaffold(
        // Alt menüdeki Mevzuat, Netice Sınav'ın Çalış sayfasının yerini tutar: aynı şerit reklam yeri.
        bottomNavigationBar: baslik != null && sekme == KollukSekme.mevzuat ? const AdBannerBar(AdPage.study) : null,
        appBar: AppBar(
          automaticallyImplyLeading: baslik == null,
          title: baslik == null
              ? Semantics(label: tr('Netice Kolluk'), child: const KollukLockup(height: 38))
              : Text(baslik!, style: const TextStyle(fontWeight: FontWeight.w900)),
          bottom: TabBar(
            // Dört sekmeye kadar hepsi ekrana sığar; kenarda yarım sekme kalmaz.
            isScrollable: liste.length > 4,
            tabAlignment: liste.length > 4 ? TabAlignment.start : TabAlignment.fill,
            labelPadding: liste.length > 4 ? null : const EdgeInsets.symmetric(horizontal: 4),
            labelColor: c.accInk,
            unselectedLabelColor: c.sub,
            indicatorColor: c.accInk,
            labelStyle: const TextStyle(fontWeight: FontWeight.w800),
            tabs: [
              for (final s in liste) Tab(
                  key: ValueKey('ksekme-${s.name}'),
                  height: 60,
                  child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Icon(_sekmeSimge(s), size: 20),
                    const SizedBox(height: 4),
                    FitText(_sekmeAdi(s), maxLines: 1, textAlign: TextAlign.center),
                  ]),
                ),
            ],
          ),
        ),
        body: ListenableBuilder(
          listenable: MevzuatIzleme.instance..load(),
          builder: (context, _) => _SekmeListesi(
            liste: liste,
            child: TabBarView(children: [for (final s in liste) _govde(s)]),
          ),
        ),
      ),
    );
  }
}

/// Ekrandaki sekme listesi: sekmeler arası bağlantılar doğru sıraya gider.
class _SekmeListesi extends InheritedWidget {
  final List<KollukSekme> liste;
  const _SekmeListesi({required this.liste, required super.child});

  @override
  bool updateShouldNotify(_SekmeListesi old) => old.liste != liste;
}

void _sekmeyeGit(BuildContext context, KollukSekme s) {
  final liste = context.dependOnInheritedWidgetOfExactType<_SekmeListesi>()?.liste ?? KollukSekme.values;
  final i = liste.indexOf(s);
  if (i >= 0) {
    DefaultTabController.of(context).animateTo(i);
  } else {
    NeticeKollukScreen.open(context, sekme: s);
  }
}

// ---------------------------------------------------------------------------
// Başla
// ---------------------------------------------------------------------------

class _Basla extends StatelessWidget {
  const _Basla();

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final p = ProgressScope.of(context);
    final n = kollukSayilar();
    final rolId = p.kollukRol.isEmpty ? varsayilanRol(p.activeExam) : p.kollukRol;
    final rol = kollukRol(rolId);
    Widget stat(String v, String l) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(v, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 20)),
          Text(l, style: TextStyle(color: Colors.white.withValues(alpha: .85), fontSize: 12)),
        ]);
    return PageBody(max: 980, children: [
      SCard(
        key: const ValueKey('netice-kolluk-hero'),
        gradient: heroGradient(c),
        art: 'akademi',
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            const KollukLogo(size: 72),
            const SizedBox(width: 14),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(kollukAkademiAdi, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 22, height: 1.2)),
                const SizedBox(height: 2),
                Text(kollukAkademiSlogan, style: const TextStyle(color: Color(0xFFF6DC8C), fontWeight: FontWeight.w800, height: 1.3)),
                Text(tr('Kolluğu ilgilendiren her şey tek yerde'), style: TextStyle(color: Colors.white.withValues(alpha: .9), fontWeight: FontWeight.w600)),
              ]),
            ),
          ]),
          const SizedBox(height: 10),
          Text(
            tr('Polis, jandarma, sahil güvenlik, bekçi, özel güvenlik, askerî personel, gümrük muhafaza ve infaz koruma için kanun, yönetmelik ve yönergeler; ders anlatımı, hap bilgi, soru bankası ve sözlük.'),
            style: TextStyle(color: Colors.white.withValues(alpha: .88), height: 1.4),
          ),
          const SizedBox(height: 14),
          Wrap(spacing: 22, runSpacing: 10, children: [
            stat('${n.konu}', tr('mevzuat konusu')),
            stat(fmtInt(n.soru), tr('soru')),
            stat(fmtInt(n.hap), tr('hap bilgi')),
            stat('${kollukKanunlari.length}', tr('resmî metin')),
            stat(fmtInt(kollukSozluk.length), tr('sözlük terimi')),
          ]),
        ]),
      ),
      const KollukDuyuruSlider(),
      if (!AppFlavor.kolluk) const KollukIndirKarti(),
      SectionTitle(tr('Görevine göre çalışma yolu')),
      KollukRolKarti(rol: rol),
      const SizedBox(height: 10),
      for (final (kume, roller) in gorevKumeleri()) ...[
      Padding(padding: const EdgeInsets.only(top: 6, bottom: 8), child: Text(kume, style: TextStyle(color: c.sub, fontWeight: FontWeight.w800))),
      Wrap(spacing: 8, runSpacing: 8, children: [
        for (final r in roller)
          ChoiceChip(
            avatar: Icon(rolSimge(r.id), size: 16, color: r.id == rol.id ? Colors.white : c.accInk),
            label: Text(rolAdi(r.id)),
            selected: r.id == rol.id,
            showCheckmark: false,
            selectedColor: c.btn,
            backgroundColor: c.card,
            side: BorderSide(color: r.id == rol.id ? c.btn : c.line),
            labelStyle: TextStyle(fontWeight: FontWeight.w700, color: r.id == rol.id ? Colors.white : c.ink),
            onSelected: (_) => p.setKollukRol(r.id),
          ),
      ]),
      ],
      SectionTitle(tr('Bölümler')),
      TileGrid(children: [
        for (final s in kollukGorunenSekmeler.skip(1))
          FeatureTile(
            icon: _sekmeSimge(s),
            title: _sekmeAdi(s),
            text: switch (s) {
              KollukSekme.sinav => tr('{0} kolluk sınavı: seç, dersi, konusu, soru bankası ve mevzuatı hazır gelsin', [kollukSinavlari.length]),
              KollukSekme.teskilat => tr('{0} teşkilat, 6 kategori: görev alanı, yetkiler, mevzuat', [kollukTeskilatlari.length]),
              KollukSekme.hatalar => tr('Sahada ve masada {0} sık hata, {1} doğru bilinen yanlış', [kollukHatalari.length, yanlisBilinenler.length]),
              KollukSekme.mevzuat => tr('8 mevzuat bölümü ve {0} resmî metin', [kollukKanunlari.length]),
              KollukSekme.kutuphane => tr('Bütün resmî metinler madde madde; her kelimede anında arama'),
              KollukSekme.anlatim => tr('{0} konu, madde madde anlatım', [kollukKonulari.length]),
              KollukSekme.hap => tr('Sık çıkanlar, süreler ve saha kartları'),
              KollukSekme.soru => tr('{0} soru; test, prova, kanun numarası', [fmtInt(n.soru)]),
              KollukSekme.sozluk => tr('{0} terim, dayanak maddesiyle', [fmtInt(kollukSozluk.length)]),
              _ => tr('Fiziki yeterlilik, mülakat, nöbet, terfi'),
            },
            onTap: () => _sekmeyeGit(context, s),
          ),
        FeatureTile(
          icon: Icons.campaign_outlined,
          title: tr('Resmî duyurular ve şartlar'),
          text: tr('EGM, Polis Akademisi, Jandarma, JSGA, MSB, ÖSYM ilanları; sınav sınav başvuru şartları'),
          onTap: () => KollukDuyuruScreen.open(context),
        ),
        FeatureTile(
          key: const ValueKey('nk-uygun'),
          icon: Icons.how_to_reg_outlined,
          title: tr('Uygun muyum?'),
          text: tr('Doğum tarihini ve öğrenimini gir; başvurabileceğin kolluk sınavlarını gör'),
          onTap: () => KollukDuyuruScreen.open(context, sekme: 2),
        ),
        FeatureTile(
          icon: Icons.local_police_outlined,
          title: tr('Kolluk rehberi'),
          text: tr('Arama, saha kartları ve görev yolları tek sayfada'),
          onTap: () => KollukRehberiScreen.open(context),
        ),
      ]),
      SectionTitle(tr('Kolluk sınavları')),
      Wrap(spacing: 8, runSpacing: 8, children: [
        for (final e in kollukSinavlari)
          ChoiceChip(
            label: Text(e.name),
            selected: p.activeExam == e.id,
            showCheckmark: false,
            selectedColor: c.btn,
            backgroundColor: c.card,
            side: BorderSide(color: p.activeExam == e.id ? c.btn : c.line),
            labelStyle: TextStyle(fontWeight: FontWeight.w700, color: p.activeExam == e.id ? Colors.white : c.ink),
            onSelected: (_) {
              p.addExam(e.id);
              p.setActiveExam(e.id);
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(tr('{0} ana ekrana getirildi.', [e.name]))));
            },
          ),
      ]),
      if (!SinavPro.instance.isPro) ...[
        const SizedBox(height: 16),
        SCard(
          key: const ValueKey('kolluk-akademi-pro-davet'),
          onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ProScreen())),
          child: Row(children: [
            const ProRozet(size: 11),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(tr('Netice Kolluk Akademi Pro\'da tam güçte'), style: TextStyle(fontWeight: FontWeight.w900, color: c.ink)),
                const SizedBox(height: 2),
                Text(tr('Reklamsız çalış, her soruda çözüm yolunu aç, mevzuatı stüdyo sesiyle dinle. Tek Pro, ayrı kolluk paketi yok.'),
                    style: TextStyle(color: c.sub, height: 1.35)),
              ]),
            ),
            Icon(Icons.chevron_right_rounded, color: c.sub),
          ]),
        ),
      ],
      const SizedBox(height: 14),
      Text(tr('Bilgiler resmî metne dayanır; kesin işlem için bağlantıdaki güncel metne bakın. Netice Sınav resmî bir kurumla bağlantılı değildir.'),
          style: TextStyle(color: c.mute, fontSize: 12, height: 1.4)),
    ]);
  }
}

// ---------------------------------------------------------------------------
// Mevzuat
// ---------------------------------------------------------------------------

class _Mevzuat extends StatefulWidget {
  const _Mevzuat();

  @override
  State<_Mevzuat> createState() => _MevzuatState();
}

class _MevzuatState extends State<_Mevzuat> {
  String _q = '';

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final words = searchWords(_q);
    final liste = [
      for (final k in kollukKanunlari)
        if (words.isEmpty || words.every((w) => foldSearch('${k.ad} ${k.kisa} ${k.no}').contains(w))) k,
    ];
    return PageBody(max: 980, children: [
      Text(tr('Kollukla ilgili kanun, yönetmelik ve yönergeler sekiz bölümde. Her konuda anlatım, hap bilgi, soru ve resmî metin bağlantısı var.'),
          style: TextStyle(color: c.sub, height: 1.4)),
      const SizedBox(height: 12),
      if (!AppFlavor.kolluk) const KollukIndirKarti(kompakt: true),
      if (AppFlavor.kolluk) SCard(
        key: const ValueKey('kolluk-kutuphane-kart'),
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
        onTap: () => _sekmeyeGit(context, KollukSekme.kutuphane),
        child: ListTile(
          leading: CircleAvatar(backgroundColor: c.accSoft, child: Icon(Icons.local_library_rounded, color: c.accInk)),
          title: Text(tr('Kolluk kütüphanesi'), style: TextStyle(fontWeight: FontWeight.w900, color: c.ink)),
          subtitle: Text(tr('Bütün resmî metinler madde madde; her kelimede anında arama'), style: TextStyle(color: c.sub)),
          trailing: Icon(Icons.chevron_right_rounded, color: c.mute),
        ),
      ),
      SectionTitle(tr('Mevzuat bölümleri')),
      TileGrid(children: [for (final s in kollukMevzuat) KollukDersTile(s: s)]),
      SectionTitle(tr('Resmî metinler ({0})', [kollukKanunlari.length])),
      TextField(
        key: const ValueKey('kolluk-mevzuat-ara'),
        onChanged: (v) => setState(() => _q = v),
        decoration: InputDecoration(prefixIcon: const Icon(Icons.search_rounded), hintText: tr('Kanun adı ya da sayısı: 2559, CMK, silah…'), hintMaxLines: 8),
      ),
      const SizedBox(height: 8),
      for (final k in liste) _KanunSatiri(k: k),
      if (liste.isEmpty)
        Padding(
          padding: const EdgeInsets.all(16),
          child: Text(tr('Sonuç yok.'), textAlign: TextAlign.center, style: TextStyle(color: c.sub)),
        ),
      SectionTitle(tr('Mevzuat güncelliği')),
      const KollukGuncellik(),
    ]);
  }
}

/// Mevzuat listesindeki kaydın kütüphanedeki karşılığı (km_* konu ya da aynı kimlik).
String? _kutuphaneId(Kanun k) {
  if (!AppFlavor.kolluk) return null; // Tam kütüphane yalnız Netice Kolluk'ta.
  final kk = KollukKutuphane.instance;
  for (final id in [k.id, ...k.konular]) {
    if (!id.startsWith('km_')) continue;
    if (!kk.hazir || kk.bul(id) != null) return id;
  }
  return null;
}

class _KanunSatiri extends StatelessWidget {
  final Kanun k;
  const _KanunSatiri({required this.k});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final konular = [for (final id in k.konular) if (id.startsWith('km_')) ?Content.topic(id)];
    final tarih = k.metinGunu;
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      color: c.card,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: c.line)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: c.accSoft,
          child: Icon(k.tur == 1 ? Icons.gavel_rounded : Icons.rule_rounded, color: c.accInk, size: 20),
        ),
        title: Text(k.ad, style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
        subtitle: Text(
          [
            if (k.tur == 1 && k.no > 0) tr('{0} sayılı {1}', [k.no, tr(k.turAdi)]) else tr(k.turAdi),
            if (tarih != null) tr('metin {0}', ['${tarih.day.toString().padLeft(2, '0')}.${tarih.month.toString().padLeft(2, '0')}.${tarih.year}']),
          ].join(' · '),
          style: TextStyle(color: c.sub, fontSize: 12.5),
        ),
        onTap: konular.isEmpty ? () => launchUrl(k.url, mode: LaunchMode.externalApplication) : () => _push(context, TopicScreen(topic: konular.first)),
        trailing: Row(mainAxisSize: MainAxisSize.min, children: [
          if (_kutuphaneId(k) case final id?)
            IconButton(
              tooltip: tr('Kütüphanede oku'),
              icon: Icon(Icons.local_library_rounded, color: c.accInk),
              onPressed: () => KollukMevzuatScreen.openId(context, id),
            ),
          IconButton(
            tooltip: tr('Resmî metin'),
            icon: Icon(Icons.open_in_new_rounded, color: c.accInk),
            onPressed: () => launchUrl(k.url, mode: LaunchMode.externalApplication),
          ),
        ]),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Ders anlatımları
// ---------------------------------------------------------------------------

class _Anlatim extends StatefulWidget {
  const _Anlatim();

  @override
  State<_Anlatim> createState() => _AnlatimState();
}

class _AnlatimState extends State<_Anlatim> {
  String _q = '';
  String? _ders;

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final p = ProgressScope.of(context);
    final words = searchWords(_q);
    final yolda = words.isEmpty && p.pathView;
    final gorev = gorevOf(p.kollukRol, p.activeExam);
    final dersler = [...kollukMevzuat, ...kollukMeslek];
    bool uygun(Topic t) => words.isEmpty || words.every((w) => foldSearch('${t.title} ${t.source ?? ''} ${t.summary.map((s) => s.heading).join(' ')}').contains(w));
    return PageBody(max: 980, children: [
      TextField(
        key: const ValueKey('kolluk-anlatim-ara'),
        onChanged: (v) => setState(() => _q = v),
        decoration: InputDecoration(prefixIcon: const Icon(Icons.search_rounded), hintText: tr('Konu ara: gözaltı, 6284, disiplin…'), hintMaxLines: 8),
      ),
      const SizedBox(height: 10),
      // Arama yapılırken sonuçlar her zaman listede.
      if (words.isEmpty) Center(child: YolListeSecici(yol: p.pathView, onChanged: p.setPathView)),
      // Ders süzgeci ve PDF listede; yolda dersler zaten açılıp kapanır.
      if (!yolda) ...[
      const SizedBox(height: 10),
      Wrap(spacing: 8, runSpacing: 8, children: [
        ChoiceChip(label: Text(tr('Tümü')), selected: _ders == null, onSelected: (_) => setState(() => _ders = null)),
        for (final s in dersler)
          ChoiceChip(
            avatar: Icon(dersSimge(s.id), size: 16),
            label: Text(dersKisaAdi(s)),
            selected: _ders == s.id,
            onSelected: (_) => setState(() => _ders = _ders == s.id ? null : s.id),
          ),
      ]),
      if ([for (final s in dersler) if (_ders == null || _ders == s.id) ...s.topics.where(uygun)] case final gorunen when gorunen.isNotEmpty)
        Padding(
          padding: const EdgeInsets.only(top: 10),
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: OutlinedButton.icon(
              key: const ValueKey('kolluk-anlatim-pdf'),
              onPressed: () => PdfExport.topics(
                context,
                _ders == null ? tr('Kolluk konu anlatımları') : dersKisaAdi(dersler.firstWhere((s) => s.id == _ders)),
                gorunen,
                subtitle: words.isEmpty ? '' : _q.trim(),
              ),
              icon: const Icon(Icons.picture_as_pdf_outlined),
              label: Text(tr('Bu konuları PDF al ({0} konu)', [gorunen.length])),
            ),
          ),
        ),
      ],
      if (yolda)
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              const SizedBox(height: 12),
              // Yalnız kullanıcının görevine ait konular; tamamı "Liste"de.
              SCard(
                key: const ValueKey('yol-gorevi'),
                onTap: () => gorevSec(context),
                padding: const EdgeInsets.all(14),
                child: Row(children: [
                  Icon(rolSimge(gorev.id), color: c.accInk),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(rolAdi(gorev.id), style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
                      Text(tr('Yol yalnız senin görevine göre kuruldu. Değiştirmek için dokun; bütün mevzuat Liste\'de.'), style: TextStyle(color: c.sub, fontSize: 12.5, height: 1.35)),
                    ]),
                  ),
                  Icon(Icons.edit_outlined, color: c.accInk, size: 20),
                ]),
              ),
              GorevYolu(rol: gorev),
            ]),
          ),
        )
      else
      for (final s in dersler)
        if (_ders == null || _ders == s.id)
          if (s.topics.where(uygun).toList() case final konular when konular.isNotEmpty) ...[
            SectionTitle(dersKisaAdi(s), action: tr('Bölüm'), onAction: () => _push(context, KollukDersScreen(subject: s))),
            for (final t in konular) KollukKonuKarti(topic: t),
          ],
      const SizedBox(height: 8),
      Text(tr('Her konu resmî metne dayanır; konunun altında dayanak ve güncelleme tarihi yazar.'), style: TextStyle(color: c.mute, fontSize: 12)),
    ]);
  }
}

// ---------------------------------------------------------------------------
// Hap bilgiler
// ---------------------------------------------------------------------------

class _Hap extends StatelessWidget {
  const _Hap();

  @override
  Widget build(BuildContext context) {
    final sik = [for (final t in kollukMevzuatKonulari) ...t.haps.where((h) => h.hot)];
    final tum = [for (final t in kollukKonulari) ...t.haps];
    final ozet = [for (final h in tum) if (!h.madde) h];
    final madde = [for (final h in tum) if (h.madde) h];
    return PageBody(max: 980, children: [
      const BilgiYarisiKarti(),
      const SizedBox(height: 14),
      const HapCalismaKarti(),
      const SizedBox(height: 14),
      TileGrid(children: [
        FeatureTile(
          icon: Icons.local_fire_department_outlined,
          title: tr('Sık çıkan hap bilgiler'),
          text: tr('Sınavda en çok sorulan kısa bilgiler; çevir, öğren'),
          trailing: fmtInt(sik.length),
          onTap: () => _push(context, HapScreen(title: tr('Sık çıkan hap bilgiler'), haps: sik)),
        ),
        FeatureTile(
          icon: Icons.hourglass_bottom_rounded,
          title: tr('Süreler ve sayılar'),
          text: tr('Gözaltı, itiraz, ruhsat, disiplin… süre geçen bütün bilgiler'),
          trailing: fmtInt(kollukSureleri().length),
          onTap: () => _push(context, const KollukSureScreen()),
        ),
        FeatureTile(
          icon: Icons.medication_outlined,
          title: tr('Özet hap kartları'),
          text: tr('Konuların kısa, sınav odaklı bilgileri'),
          trailing: fmtInt(ozet.length),
          onTap: () => _push(context, HapScreen(title: tr('Özet hap kartları'), haps: ozet)),
        ),
        FeatureTile(
          key: const ValueKey('kolluk-madde-kartlari'),
          icon: Icons.gavel_rounded,
          title: tr('Madde kartları'),
          text: tr('Kanun ve yönetmeliklerin her maddesi: başlığı gör, resmî metni çevir'),
          trailing: fmtInt(madde.length),
          onTap: () => _push(context, const KollukMaddeKartlariScreen()),
        ),
        FeatureTile(
          icon: Icons.style_outlined,
          title: tr('Tüm hap kartları'),
          text: tr('Özet ve madde kartlarının hepsi'),
          trailing: fmtInt(tum.length),
          onTap: () => _push(context, HapScreen(title: tr('Netice Kolluk: hap kartları'), haps: tum)),
        ),
        FeatureTile(
          icon: Icons.translate_rounded,
          title: tr('Sözlük kartları'),
          text: tr('Terimi gör, tanımı ve dayanağı çevir'),
          trailing: fmtInt(kollukSozluk.length),
          onTap: () => _push(context, HapScreen(title: tr('Kolluk sözlüğü'), haps: kollukSozlukHaplari())),
        ),
      ]),
      SectionTitle(tr('Saha kartları')),
      TileGrid(children: [
        for (final k in sahaKartlari)
          FeatureTile(
            icon: sahaSimge(k.id),
            title: sahaAdi(k.id),
            text: k.konular.map(kisaKonu).join(' · '),
            textLines: 2,
            trailing: tr('{0} bilgi', [k.bolumler.length]),
            onTap: () => _push(context, SahaKartiScreen(kart: k)),
          ),
      ]),
      SectionTitle(tr('Bölüm bölüm hap kartları')),
      TileGrid(children: [
        for (final s in [...kollukMevzuat, ...kollukMeslek])
          if ([for (final t in s.topics) ...t.haps] case final h when h.isNotEmpty)
            FeatureTile(
              icon: dersSimge(s.id),
              title: dersKisaAdi(s),
              text: tr('{0} hap bilgi', [fmtInt(h.length)]),
              trailing: fmtInt(h.length),
              onTap: () => _push(context, HapScreen(title: dersKisaAdi(s), haps: h)),
            ),
      ]),
    ]);
  }
}

// ---------------------------------------------------------------------------
// Sınavım: sınavı seç, içeriği otomatik gelsin
// ---------------------------------------------------------------------------

/// Kolluk sınavlarının kümeleri (ekrandaki sıra). Listede olmayan yeni bir
/// kolluk sınavı "Diğer kolluk ve güvenlik" kümesine düşer; hiçbiri kaybolmaz.
const _sinavKumeleri = <(String, IconData, List<String>)>[
  ('Polis', Icons.local_police_outlined, ['guv_polis_akademisi', 'guv_polis_okullari', 'guv_komiser_terfi', 'guv_ozel_harekat', 'guv_bekci']),
  ('Jandarma ve Sahil Güvenlik', Icons.shield_outlined, ['guv_jsga', 'guv_jandarma_astsubay', 'guv_korucu']),
  ('Askerî', Icons.military_tech_outlined, ['guv_msu', 'guv_amyo', 'guv_uzman_cavus', 'guv_tsk_terfi']),
];

/// Sınavları kümelere ayırır: (küme adı, simge, sınavlar).
List<(String, IconData, List<Exam>)> kollukSinavKumeleri() {
  final tum = kollukSinavlari;
  final kullanilan = <String>{};
  final sonuc = <(String, IconData, List<Exam>)>[];
  for (final (ad, simge, ids) in _sinavKumeleri) {
    final liste = [for (final e in tum) if (ids.contains(e.id)) e];
    kullanilan.addAll(liste.map((e) => e.id));
    if (liste.isNotEmpty) sonuc.add((ad, simge, liste));
  }
  final diger = [for (final e in tum) if (!kullanilan.contains(e.id)) e];
  if (diger.isNotEmpty) sonuc.add(('Diğer kolluk ve güvenlik', Icons.verified_user_outlined, diger));
  return sonuc;
}

/// Seçilen sınavın otomatik hazırlanan paketi: dersler, konular, sorular,
/// hap bilgiler ve ilgili resmî metinler (sınavın derslerinden türetilir).
class KollukSinavPaketi {
  final Exam exam;
  final List<Subject> dersler;
  final List<Topic> konular;
  final List<Kanun> mevzuat;
  KollukSinavPaketi._(this.exam, this.dersler, this.konular, this.mevzuat);

  factory KollukSinavPaketi(String examId) {
    final e = Content.exam(examId);
    final dersler = [for (final s in Content.subjectsOf(e.id)) if (s.topics.isNotEmpty) s];
    final konular = [for (final s in dersler) ...s.topics];
    final ids = {for (final t in konular) t.id};
    final mevzuat = [for (final k in kanunlar) if (k.konular.any(ids.contains)) k];
    return KollukSinavPaketi._(e, dersler, konular, mevzuat);
  }

  int get soru => konular.fold(0, (a, t) => a + t.questions.length);
  int get hap => konular.fold(0, (a, t) => a + t.haps.length);
}

/// Bu sınava bağlı görev yolu (rol); yoksa null.
String? sinavinRolu(String examId) {
  for (final r in kollukRolleri) {
    if (r.sinavlar.contains(examId)) return r.id;
  }
  return null;
}

class _Sinavim extends StatefulWidget {
  const _Sinavim();

  @override
  State<_Sinavim> createState() => _SinavimState();
}

class _SinavimState extends State<_Sinavim> {
  bool _tumMevzuat = false;

  void _sec(BuildContext context, Exam e) {
    final p = ProgressScope.of(context);
    p.setActiveExam(e.id);
    if (sinavinRolu(e.id) case final rol?) p.setKollukRol(rol);
    setState(() => _tumMevzuat = false);
    // Paket en üstte açılır: sayfayı başa kaydır ([context] kartın kendi
    // bağlamıdır; en yakın dikey kaydırılabilir alan sayfanın listesi).
    Scrollable.maybeOf(context, axis: Axis.vertical)?.position.animateTo(0, duration: const Duration(milliseconds: 350), curve: Curves.easeOutCubic);
    final n = KollukSinavPaketi(e.id);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(
        content: Text(tr('{0} seçildi: {1} ders, {2} konu, {3} soru ve {4} resmî metin hazır.', [e.name, n.dersler.length, n.konular.length, fmtInt(n.soru), n.mevzuat.length])),
      ));
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final p = ProgressScope.of(context);
    final kumeler = kollukSinavKumeleri();
    final secili = kollukSinavlari.any((e) => e.id == p.activeExam) ? p.activeExam : null;
    final paket = secili == null ? null : KollukSinavPaketi(secili);
    return PageBody(max: 980, children: [
      Text(tr('Hazırlandığın kolluk sınavını seç; o sınavın dersleri, konu anlatımları, soru bankası, hap bilgileri ve mevzuatı otomatik hazırlanır.'),
          style: TextStyle(color: c.sub, height: 1.4)),
      // Seçili sınavın paketi en üstte; sınav listesi altında (değiştirmek için).
      if (paket != null) ..._paket(context, paket),
      if (paket != null) SectionTitle(tr('Sınavını değiştir')),
      for (final (ad, simge, sinavlar) in kumeler) ...[
        SectionTitle(tr(ad)),
        TileGrid(children: [
          for (final e in sinavlar)
            Builder(
              key: ValueKey('ksinav-${e.id}'),
              builder: (tile) => ChoiceTile(
                selected: e.id == secili,
                onTap: () => _sec(tile, e),
              title: Row(children: [
                Icon(simge, size: 20, color: c.accInk),
                const SizedBox(width: 8),
                Expanded(child: Text(tr(e.name), style: TextStyle(fontWeight: FontWeight.w800, color: c.ink, height: 1.25))),
              ]),
              subtitle: Text(
                tr('{0} ders · {1} soru', [Content.subjectsOf(e.id).where((s) => s.topics.isNotEmpty).length, fmtInt(Content.topicsOf(e.id).fold(0, (a, t) => a + t.questions.length))]),
                style: TextStyle(color: c.sub, fontSize: 12.5),
              ),
            )),
        ]),
      ],
      const SizedBox(height: 10),
      Text(tr('Sınav içeriği sınavın derslerinden otomatik oluşur. Resmî soru sayısı, süre ve tarih için kurumun güncel kılavuzuna bakın.'),
          style: TextStyle(color: c.mute, fontSize: 12, height: 1.4)),
    ]);
  }

  List<Widget> _paket(BuildContext context, KollukSinavPaketi n) {
    final c = context.c;
    final e = n.exam;
    final rol = sinavinRolu(e.id);
    final sik = [for (final t in n.konular) ...t.haps.where((h) => h.hot)];
    final haplar = [for (final t in n.konular) ...t.haps];
    final mevzuat = _tumMevzuat ? n.mevzuat : n.mevzuat.take(8).toList();
    Widget stat(String v, String l) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(v, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 20)),
          Text(l, style: TextStyle(color: Colors.white.withValues(alpha: .85), fontSize: 12)),
        ]);
    return [
      const SizedBox(height: 14),
      SCard(
        key: const ValueKey('ksinav-paket'),
        gradient: heroGradient(c),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(tr('Sınavına özel hazırlık paketi'), style: const TextStyle(color: Color(0xFFF6DC8C), fontWeight: FontWeight.w800)),
          const SizedBox(height: 2),
          Text(tr(e.name), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 21, height: 1.2)),
          const SizedBox(height: 12),
          Wrap(spacing: 22, runSpacing: 10, children: [
            stat('${n.dersler.length}', tr('ders')),
            stat(fmtInt(n.konular.length), tr('konu')),
            stat(fmtInt(n.soru), tr('soru')),
            stat(fmtInt(n.hap), tr('hap bilgi')),
            if (n.mevzuat.isNotEmpty) stat('${n.mevzuat.length}', tr('resmî metin')),
          ]),
        ]),
      ),
      const SizedBox(height: 12),
      SinavBilgiKarti(examId: e.id),
      const SizedBox(height: 12),
      TileGrid(children: [
        FeatureTile(
          key: const ValueKey('ksinav-prova'),
          icon: Icons.timer_outlined,
          title: tr('Sınav provası'),
          text: tr('{0} soru, {1} dakika (soru sayısını değiştirebilirsin); bu sınavın bütün derslerinden', [e.questionCount, e.minutes]),
          onTap: () => kollukKarmaSec(context, tr('{0}: sınav provası', [tr(e.name)]), n.konular, varsayilan: e.questionCount, dakikaSoruBasi: e.minutes / e.questionCount),
        ),
        FeatureTile(
          icon: Icons.shuffle_rounded,
          title: tr('Karma test'),
          text: tr('Soru sayısını sen seç; her sorudan sonra açıklama'),
          onTap: () => kollukKarmaSec(context, tr('{0}: karma test', [tr(e.name)]), n.konular),
        ),
        FeatureTile(
          key: const ValueKey('ksinav-banka'),
          icon: Icons.inventory_2_outlined,
          title: tr('Soru bankası'),
          text: tr('Bu sınavın {0} sorusu; derse ve konuya göre süz', [fmtInt(n.soru)]),
          onTap: () => QuestionBankScreen.open(context, examId: e.id),
        ),
        if (sik.isNotEmpty)
          FeatureTile(
            icon: Icons.local_fire_department_outlined,
            title: tr('Sık çıkan hap bilgiler'),
            text: tr('Bu sınavın derslerinden en çok sorulanlar'),
            trailing: fmtInt(sik.length),
            onTap: () => _push(context, HapScreen(title: tr('{0}: sık çıkanlar', [tr(e.name)]), haps: sik)),
          ),
        if (haplar.isNotEmpty)
          FeatureTile(
            icon: Icons.medication_outlined,
            title: tr('Hap kartları'),
            text: tr('Bu sınavın bütün hap bilgileri'),
            trailing: fmtInt(haplar.length),
            onTap: () => _push(context, HapScreen(title: tr('{0}: hap kartları', [tr(e.name)]), haps: haplar)),
          ),
        FeatureTile(
          icon: Icons.picture_as_pdf_outlined,
          title: tr('Konu anlatımları PDF'),
          text: tr('Bu sınavın konularını yazdır, paylaş, indir'),
          onTap: () => PdfExport.topics(context, tr(e.name), n.konular, subtitle: tr('Konu anlatımları')),
        ),
        if (sinavSartlari(e.id) != null)
          FeatureTile(
            icon: Icons.how_to_reg_outlined,
            title: tr('Başvuru şartları'),
            text: tr('Yaş, öğrenim, boy-kilo ve diğer şartlar; resmî ilan bağlantısıyla'),
            onTap: () => KollukSartScreen.open(context, e.id),
          ),
        if (rol != null)
          FeatureTile(
            icon: rolSimge(rol),
            title: tr('Görev yolu: {0}', [rolAdi(rol)]),
            text: tr('Önce temel, sonra sık çıkan, en son tamamlayıcı konular'),
            onTap: () => _sekmeyeGit(context, KollukSekme.basla),
          ),
      ]),
      SectionTitle(tr('Dersler ve konular ({0})', [n.dersler.length])),
      for (final s in n.dersler)
        Card(
          margin: const EdgeInsets.only(bottom: 8),
          color: c.card,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: c.line)),
          child: ListTile(
            key: ValueKey('ksinav-ders-${s.id}'),
            leading: Icon(dersSimge(s.id), color: c.accInk),
            title: Text(dersKisaAdi(s), style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
            subtitle: Text(tr('{0} konu · {1} soru', [s.topics.length, fmtInt(s.topics.fold(0, (a, t) => a + t.questions.length))]),
                style: TextStyle(color: c.sub, fontSize: 12.5)),
            onTap: () => _push(context, KollukDersScreen(subject: s)),
            trailing: TextButton(
              onPressed: () => kollukKarmaSec(context, dersKisaAdi(s), s.topics),
              child: Text(tr('Test çöz')),
            ),
          ),
        ),
      if (n.mevzuat.isNotEmpty) ...[
        SectionTitle(tr('Sınavın mevzuatı ({0})', [n.mevzuat.length])),
        for (final k in mevzuat) _KanunSatiri(k: k),
        if (n.mevzuat.length > mevzuat.length)
          Center(
            child: TextButton.icon(
              key: const ValueKey('ksinav-mevzuat-tumu'),
              onPressed: () => setState(() => _tumMevzuat = true),
              icon: const Icon(Icons.expand_more_rounded),
              label: Text(tr('Tümünü göster ({0})', [n.mevzuat.length])),
            ),
          ),
      ],
    ];
  }
}

// ---------------------------------------------------------------------------
// Soru bankası
// ---------------------------------------------------------------------------

class _Soru extends StatelessWidget {
  const _Soru();

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final p = ProgressScope.of(context);
    final rolId = p.kollukRol.isEmpty ? varsayilanRol(p.activeExam) : p.kollukRol;
    final rol = kollukRol(rolId);
    final numarali = kollukNumaraliKanunlar(kollukKanunlari);
    return PageBody(max: 980, children: [
      TileGrid(children: [
        FeatureTile(
          icon: Icons.shuffle_rounded,
          title: tr('Karma kolluk testi'),
          text: tr('Tüm mevzuattan; soru sayısını sen seç, her sorudan sonra açıklama'),
          onTap: () => kollukKarmaSec(context, tr('Karma kolluk testi'), kollukMevzuatKonulari),
        ),
        FeatureTile(
          icon: Icons.timer_outlined,
          title: tr('Kolluk sınav provası'),
          text: tr('Varsayılan 50 soru, 60 dakika; soru sayısını sen seç, sonuçta net ve konu konu analiz'),
          onTap: () => kollukKarmaSec(context, tr('Kolluk sınav provası'), kollukMevzuatKonulari, varsayilan: 50, dakikaSoruBasi: 1.2),
        ),
        FeatureTile(
          icon: rolSimge(rol.id),
          title: tr('{0}: prova', [rolAdi(rol.id)]),
          text: tr('Görev yolundaki konulardan 50 soru, 60 dakika'),
          onTap: () => kollukKarmaSec(context, tr('{0}: sınav provası', [rolAdi(rol.id)]), rol.tumKonular, varsayilan: 50, dakikaSoruBasi: 1.2),
        ),
        FeatureTile(
          key: const ValueKey('kanun-no-testi'),
          icon: Icons.pin_outlined,
          title: tr('Kanun numarası testi'),
          text: tr('Sayıdan kanunu, kanundan sayıyı bul: {0} kanun', [numarali.length]),
          onTap: () => kollukTestSec(context, title: tr('Kanun numarası testi'), enFazla: numarali.length < 4 ? 0 : numarali.length, uret: (n) => kanunNumarasiTesti(numarali, n)),
        ),
        FeatureTile(
          key: const ValueKey('sozluk-testi'),
          icon: Icons.translate_rounded,
          title: tr('Sözlük testi'),
          text: tr('Tanımı oku, kavramı bul; soru sayısını sen seç'),
          onTap: () => kollukTestSec(context, title: tr('Sözlük testi'), enFazla: kollukSozluk.length, uret: kollukSozlukTesti),
        ),
        FeatureTile(
          key: const ValueKey('kolluk-soru-pdf'),
          icon: Icons.picture_as_pdf_outlined,
          title: tr('Soruları PDF al'),
          text: tr('Bölüm seç, soru sayısını belirle; cevap anahtarı ve çözümlerle yazdır, paylaş, indir'),
          onTap: () => PdfExport.topics(context, tr('Kolluk soru bankası'), [for (final s in [...kollukMevzuat, ...kollukMeslek]) ...s.topics], subtitle: rolAdi(rol.id)),
        ),
        FeatureTile(
          icon: Icons.inventory_2_outlined,
          title: tr('Tüm soru bankası'),
          text: tr('Sınavına göre süzgeç, arama ve çözmediklerin'),
          onTap: () => QuestionBankScreen.open(context),
        ),
      ]),
      SectionTitle(tr('Bölüm bölüm soru bankası')),
      for (final s in [...kollukMevzuat, ...kollukMeslek])
        if (s.topics.fold(0, (a, t) => a + t.questions.length) case final n when n > 0)
          Card(
            margin: const EdgeInsets.only(bottom: 8),
            color: c.card,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: c.line)),
            child: ListTile(
              key: ValueKey('kbanka-${s.id}'),
              leading: Icon(dersSimge(s.id), color: c.accInk),
              title: Text(dersKisaAdi(s), style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
              subtitle: Text(tr('{0} konu · {1} soru', [s.topics.length, fmtInt(n)]), style: TextStyle(color: c.sub, fontSize: 12.5)),
              onTap: () => QuestionBankScreen.open(context, subjectId: s.id),
              trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                IconButton(
                  key: ValueKey('kbanka-pdf-${s.id}'),
                  tooltip: tr('PDF olarak al / paylaş'),
                  onPressed: () => PdfExport.questions(context, dersKisaAdi(s), [for (final t in s.topics) ...t.questions], subtitle: s.name),
                  icon: Icon(Icons.picture_as_pdf_outlined, color: c.accInk),
                ),
                TextButton(
                  onPressed: () => kollukKarmaSec(context, dersKisaAdi(s), s.topics),
                  child: Text(tr('Test çöz')),
                ),
              ]),
            ),
          ),
    ]);
  }
}

// ---------------------------------------------------------------------------
// Sözlük
// ---------------------------------------------------------------------------

class _Sozluk extends StatefulWidget {
  const _Sozluk();

  @override
  State<_Sozluk> createState() => _SozlukState();
}

class _SozlukState extends State<_Sozluk> {
  String _q = '';
  String? _alan;
  int _goster = 60;

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final words = searchWords(_q);
    final liste = [
      for (final t in kollukSozluk)
        if ((_alan == null || t.alan == _alan) && (words.isEmpty || words.every((w) => foldSearch('${t.terim} ${t.tanim} ${t.dayanak}').contains(w)))) t,
    ]..sort((a, b) => foldSearch(a.terim).compareTo(foldSearch(b.terim)));
    final gorunen = liste.take(_goster).toList();
    return PageBody(max: 900, children: [
      Text(tr('Kolluk sınavlarında ve görevde en çok geçen kavramlar; kısa tanım ve dayanak maddesiyle.'), style: TextStyle(color: c.sub, height: 1.4)),
      const SizedBox(height: 10),
      Row(children: [
        Expanded(
          child: FilledButton.icon(
            onPressed: () => _push(context, HapScreen(title: tr('Kolluk sözlüğü'), haps: kollukSozlukHaplari(_alan))),
            icon: const Icon(Icons.style_outlined),
            label: Text(tr('Kartlarla çalış')),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () => kollukTestSec(context, title: tr('Sözlük testi'), enFazla: kollukSozluk.where((t) => _alan == null || t.alan == _alan).length, uret: (n) => kollukSozlukTesti(n, alan: _alan)),
            icon: const Icon(Icons.quiz_outlined),
            label: Text(tr('Sözlük testi')),
          ),
        ),
      ]),
      const SizedBox(height: 12),
      TextField(
        key: const ValueKey('kolluk-sozluk-ara'),
        onChanged: (v) => setState(() {
          _q = v;
          _goster = 60;
        }),
        decoration: InputDecoration(prefixIcon: const Icon(Icons.search_rounded), hintText: tr('Terim ara: suçüstü, makul sebep, firar…'), hintMaxLines: 8),
      ),
      const SizedBox(height: 10),
      Wrap(spacing: 8, runSpacing: 8, children: [
        ChoiceChip(label: Text(tr('Tümü')), selected: _alan == null, onSelected: (_) => setState(() => _alan = null)),
        for (final a in kollukSozlukAlanlari)
          ChoiceChip(
            label: Text('${tr(a)} · ${kollukSozluk.where((t) => t.alan == a).length}'),
            selected: _alan == a,
            onSelected: (_) => setState(() {
              _alan = _alan == a ? null : a;
              _goster = 60;
            }),
          ),
      ]),
      const SizedBox(height: 10),
      Text(tr('{0} terim', [fmtInt(liste.length)]), style: TextStyle(color: c.sub, fontWeight: FontWeight.w700)),
      const SizedBox(height: 6),
      for (final t in gorunen)
        SCard(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Wrap(spacing: 8, runSpacing: 6, crossAxisAlignment: WrapCrossAlignment.center, children: [
              Text(t.terim, style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16, color: c.ink)),
              Pill(tr(t.alan)),
            ]),
            const SizedBox(height: 6),
            Text(t.tanim, style: TextStyle(color: c.ink, height: 1.45)),
            const SizedBox(height: 8),
            Row(children: [
              Icon(Icons.bookmark_border_rounded, size: 16, color: c.accInk),
              const SizedBox(width: 4),
              Expanded(
                child: Text(t.konu.isEmpty ? t.dayanak : '${t.dayanak} · ${tr('Resmî tanım')}',
                    style: TextStyle(color: c.accInk, fontWeight: FontWeight.w700, fontSize: 12.5)),
              ),
            ]),
          ]),
        ),
      if (liste.length > gorunen.length)
        OutlinedButton.icon(
          key: const ValueKey('kolluk-sozluk-daha'),
          onPressed: () => setState(() => _goster += 100),
          icon: const Icon(Icons.expand_more_rounded),
          label: Text(tr('Daha fazla göster ({0} terim kaldı)', [fmtInt(liste.length - gorunen.length)])),
        ),
      if (liste.isEmpty)
        Padding(
          padding: const EdgeInsets.all(16),
          child: Text(tr('Sonuç yok.'), textAlign: TextAlign.center, style: TextStyle(color: c.sub)),
        ),
    ].expand((w) => [w, if (w is SCard) const SizedBox(height: 8)]).toList());
  }
}

// ---------------------------------------------------------------------------
// Kariyer ve saha
// ---------------------------------------------------------------------------

class _Kariyer extends StatelessWidget {
  const _Kariyer();

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return PageBody(max: 980, children: [
      TileGrid(children: [
        FeatureTile(
          icon: Icons.directions_run_rounded,
          title: tr('Fiziki yeterlilik'),
          text: tr('Parkur kronometresi, haftalık plan, gelişim'),
          onTap: () => _push(context, const FitnessScreen()),
        ),
        FeatureTile(
          icon: Icons.record_voice_over_outlined,
          title: tr('Mülakat provası'),
          text: tr('Sesli soru, düşünme ve cevap süresi, öz puan'),
          onTap: () => _push(context, const InterviewScreen()),
        ),
        FeatureTile(
          icon: Icons.schedule_rounded,
          title: tr('Nöbet modu'),
          text: tr('Vardiyana göre çalışma saati, 5 dk mini test'),
          onTap: () => _push(context, const ShiftScreen()),
        ),
        FeatureTile(
          icon: Icons.military_tech_outlined,
          title: tr('Terfi ve sınav takvimi'),
          text: tr('Terfi, kurs, başvuru tarihlerin ve hatırlatıcılar'),
          onTap: () => _push(context, const PersonalDatesScreen()),
        ),
        FeatureTile(
          icon: Icons.shield_outlined,
          title: tr('Güvenlik merkezi'),
          text: tr('Polis, jandarma, sahil güvenlik ve TSK sınavları; emekliler ve kurum paketi'),
          onTap: () => SecurityScreen.open(context),
        ),
      ]),
      const SizedBox(height: 14),
      Text(tr('Soru sayısı ve süreler uygulamanın deneme boyutudur. Resmî şartlar, tarihler ve puanlar için kurumun güncel kılavuzunu kontrol edin.'),
          style: TextStyle(color: c.sub, fontSize: 12.5, height: 1.4)),
    ]);
  }
}

// ---------------------------------------------------------------------------
// Madde kartları
// ---------------------------------------------------------------------------

/// Konu konu madde kartları: her kanun ve yönetmeliğin maddeleri, resmî metinle.
class KollukMaddeKartlariScreen extends StatefulWidget {
  const KollukMaddeKartlariScreen({super.key});

  @override
  State<KollukMaddeKartlariScreen> createState() => _KollukMaddeKartlariScreenState();
}

class _KollukMaddeKartlariScreenState extends State<KollukMaddeKartlariScreen> {
  String _q = '';

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final words = searchWords(_q);
    final konular = [
      for (final t in kollukMevzuatKonulari)
        if (t.haps.where((h) => h.madde).toList() case final m when m.isNotEmpty) (t, m),
    ];
    final bulunan = words.isEmpty
        ? const <Hap>[]
        : [
            for (final (_, m) in konular)
              for (final h in m)
                if (words.every(foldSearch('${h.front} ${h.back}').contains)) h,
          ];
    return Scaffold(
      appBar: AppBar(title: FitText(tr('Madde kartları'), maxLines: 2), actions: [
        PdfButton(
          onPressed: () => PdfExport.haps(
            context,
            words.isEmpty ? tr('Madde kartları') : '${tr('Madde kartları')} · ${_q.trim()}',
            words.isEmpty ? [for (final (_, m) in konular) ...m] : bulunan,
          ),
        ),
      ]),
      body: PageBody(max: 900, children: [
        Text(
          tr('Her kartın ön yüzünde madde başlığı ve numarası, arka yüzünde resmî metin var. Uzun maddelerin devamı resmî kaynakta.'),
          style: TextStyle(color: c.sub, height: 1.4),
        ),
        const SizedBox(height: 10),
        TextField(
          key: const ValueKey('kolluk-madde-ara'),
          onChanged: (v) => setState(() => _q = v),
          decoration: InputDecoration(prefixIcon: const Icon(Icons.search_rounded), hintText: tr('Maddelerde ara: önleme araması, nezarethane…'), hintMaxLines: 8),
        ),
        const SizedBox(height: 10),
        if (words.isNotEmpty) ...[
          Text(tr('{0} madde', [fmtInt(bulunan.length)]), style: TextStyle(color: c.sub, fontWeight: FontWeight.w700)),
          const SizedBox(height: 6),
          if (bulunan.isNotEmpty)
            FilledButton.icon(
              onPressed: () => _push(context, HapScreen(title: tr('Madde kartları'), haps: bulunan)),
              icon: const Icon(Icons.style_outlined),
              label: Text(tr('Bulunanlarla çalış')),
            ),
          for (final h in bulunan.take(40))
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: SCard(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(h.front, style: TextStyle(fontWeight: FontWeight.w900, color: c.ink)),
                  const SizedBox(height: 4),
                  Text(h.back, style: TextStyle(color: c.ink, height: 1.45)),
                ]),
              ),
            ),
        ] else
          for (final (t, m) in konular)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: SCard(
                padding: EdgeInsets.zero,
                child: ListTile(
                  leading: Icon(Icons.gavel_rounded, color: c.accInk),
                  title: Text(t.title, style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
                  subtitle: Text(tr('{0} madde kartı', [fmtInt(m.length)]), style: TextStyle(color: c.sub)),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => _push(context, HapScreen(title: t.title, haps: m)),
                ),
              ),
            ),
      ]),
    );
  }
}

// ---------------------------------------------------------------------------
// Vitrin: Netice Sınav'dan Netice Kolluk'a
// ---------------------------------------------------------------------------

/// Netice Sınav'daki kolluk bölümünde "Tam deneyim için Netice Kolluk'u indir"
/// kartı. Mağaza bağlantıları açılana kadar sitedeki uygulama sayfasına gider.
class KollukIndirKarti extends StatelessWidget {
  /// Kısa biçim (Mevzuat sekmesinde, kütüphane kartının yerinde).
  final bool kompakt;
  const KollukIndirKarti({super.key, this.kompakt = false});

  static void indir() => launchUrl(Uri.parse(AppFlavor.kollukSayfasi), mode: LaunchMode.externalApplication);

  static List<(IconData, String)> get ozellikler => [
        (Icons.local_library_rounded, tr('Tam mevzuat kütüphanesi')),
        (Icons.local_police_outlined, tr('Saha senaryoları')),
        (Icons.translate_rounded, tr('Saha tercümanı')),
        (Icons.checklist_rounded, tr('Kontrol listeleri')),
        (Icons.description_outlined, tr('Tutanak taslakları')),
        (Icons.timer_outlined, tr('Süre hesaplayıcı')),
        (Icons.handyman_outlined, tr('Saha becerileri')),
      ];

  @override
  Widget build(BuildContext context) {
    const altin = Color(0xFFF6DC8C);
    final dugme = FilledButton.icon(
      key: const ValueKey('kolluk-indir'),
      onPressed: indir,
      style: FilledButton.styleFrom(
        backgroundColor: const Color(0xFFE9C46A),
        foregroundColor: const Color(0xFF2B1F05),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
      ),
      icon: const Icon(Icons.download_rounded, size: 20),
      label: Text(tr("Netice Kolluk'u indir"), style: const TextStyle(fontWeight: FontWeight.w900)),
    );
    return Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 4),
      child: SCard(
        key: const ValueKey('kolluk-indir-karti'),
        gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF213876), Color(0xFF0A1330)]),
        onTap: indir,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            const _KoyuLogo(size: 52),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(tr('Tam deneyim için Netice Kolluk'),
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 18, height: 1.2)),
                const SizedBox(height: 3),
                Text(tr('Polis, jandarma ve tüm kolluk personeli için ayrı uygulama'),
                    style: const TextStyle(color: altin, fontWeight: FontWeight.w700, height: 1.3)),
              ]),
            ),
          ]),
          const SizedBox(height: 10),
          Text(
            kompakt
                ? tr("Bütün resmî metinlerin madde madde okunduğu tam kütüphane Netice Kolluk'ta. Burada sınav soruları ve konu anlatımları seni bekliyor.")
                : tr("Saha araçları ve tam mevzuat kütüphanesi Netice Kolluk uygulamasında. Netice Sınav'da kolluk sınavlarının soruları, konu anlatımları, hap bilgiler ve sözlük kalıyor."),
            style: TextStyle(color: Colors.white.withValues(alpha: .9), height: 1.4),
          ),
          if (!kompakt) ...[
            const SizedBox(height: 12),
            Wrap(spacing: 8, runSpacing: 8, children: [
              for (final (i, ad) in ozellikler)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: .08),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: altin.withValues(alpha: .45)),
                  ),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    Icon(i, size: 16, color: altin),
                    const SizedBox(width: 6),
                    Flexible(child: Text(ad, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 13))),
                  ]),
                ),
            ]),
          ],
          const SizedBox(height: 14),
          dugme,
        ]),
      ),
    );
  }
}

/// Koyu zeminde logo: açık tema koyu altın çizer, burada her zaman açık altın.
class _KoyuLogo extends StatelessWidget {
  final double size;
  const _KoyuLogo({required this.size});

  @override
  Widget build(BuildContext context) => Theme(data: ThemeData(brightness: Brightness.dark), child: KollukLogo(size: size));
}
