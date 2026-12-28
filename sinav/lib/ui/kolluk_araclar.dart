/// Netice Kolluk saha araçları: muadil uygulamalarda olmayan ya da dağınık
/// duranları tek yerde toplar.
///
/// * Süre hesaplayıcı: gözaltı bitişi, şikâyet ve itiraz süresi, indirimli ödeme.
/// * Adım adım kontrol listeleri: yakalama-gözaltı, ifade alma, aile içi şiddet,
///   önleme araması; her adım madde dayanaklı.
/// * Tutanak taslakları: alanları doldur, kopyala ya da paylaş.
/// * "Neden Netice Kolluk?": muadil uygulama gruplarıyla karşılaştırma.
///
/// Bilgiler bilgilendirme amaçlıdır; kesin işlem için güncel resmî metin ve
/// amirin talimatı esastır.
library;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../core/kolluk_vaka.dart' show kollukVakalari;
import '../core/kolluk_ses.dart';
import '../core/kolluk_tutanak.dart';
import '../core/lesson.dart';
import '../core/search.dart' show foldSearch, searchWords;
import '../l10n/l10n.dart';
import 'delil_ekle.dart';
import 'kolluk_vaka_screen.dart';
import 'kolluk_saha_screen.dart';
import 'kolluk_senaryo_screen.dart';
import 'kolluk_sesle_tutanak.dart';
import 'kolluk_tercuman_screen.dart';
import 'kolluk_tutanak_ornek_screen.dart';
import 'kolluk_tutanak_cikti.dart';
import 'pdf_export_sheet.dart';
import 'scope.dart';
import 'theme.dart';
import 'widgets.dart';

void _push(BuildContext context, Widget w) => Navigator.of(context).push(MaterialPageRoute(builder: (_) => w));

Widget _uyari(BuildContext context) => Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Text(
        tr('Bilgilendirme amaçlıdır. Kesin işlem için güncel resmî metin, Cumhuriyet savcısının ve amirinin talimatı esastır.'),
        style: TextStyle(color: context.c.mute, fontSize: 12, height: 1.4),
      ),
    );

String _ikiHane(int v) => v.toString().padLeft(2, '0');
String _tarihSaat(DateTime d) => '${fmtDate(d)} ${_ikiHane(d.hour)}:${_ikiHane(d.minute)}';

// ---------------------------------------------------------------------------
// Süre hesaplayıcı
// ---------------------------------------------------------------------------

enum _SureTuru { gozalti, sikayet, itiraz, odeme }

class KollukSureHesapScreen extends StatefulWidget {
  const KollukSureHesapScreen({super.key});

  static void open(BuildContext context) => _push(context, const KollukSureHesapScreen());

  @override
  State<KollukSureHesapScreen> createState() => _KollukSureHesapScreenState();
}

class _KollukSureHesapScreenState extends State<KollukSureHesapScreen> {
  _SureTuru tur = _SureTuru.gozalti;
  DateTime baslangic = DateTime.now();
  double yol = 0; // saat, en çok 12
  int uzatma = 0; // gün, toplu suçta en çok 3
  bool toplu = false;
  final tutar = TextEditingController();

  @override
  void dispose() {
    tutar.dispose();
    super.dispose();
  }

  String _ad(_SureTuru t) => switch (t) {
        _SureTuru.gozalti => tr('Gözaltı süresi'),
        _SureTuru.sikayet => tr('Şikâyet süresi'),
        _SureTuru.itiraz => tr('İdari para cezasına itiraz'),
        _SureTuru.odeme => tr('İndirimli ödeme'),
      };

  String _baslangicAdi() => switch (tur) {
        _SureTuru.gozalti => tr('Yakalama anı'),
        _SureTuru.sikayet => tr('Fiili ve faili öğrenme tarihi'),
        _SureTuru.itiraz || _SureTuru.odeme => tr('Tebliğ tarihi'),
      };

  (DateTime, String, String) _hesap() {
    switch (tur) {
      case _SureTuru.gozalti:
        final saat = 24 + yol.round() + (toplu ? uzatma * 24 : 0);
        return (
          baslangic.add(Duration(hours: saat)),
          tr('Yakalamadan itibaren 24 saat; en yakın hâkime gönderme için zorunlu yol süresi ayrıca, en çok 12 saat. Toplu suçlarda (3 veya daha fazla kişi) Cumhuriyet savcısı her defasında 1 günü geçmemek üzere en çok 3 gün yazılı uzatma verebilir.'),
          tr('CMK m. 91; Yakalama, Gözaltı ve İfade Alma Yönetmeliği m. 13–16'),
        );
      case _SureTuru.sikayet:
        final d = DateTime(baslangic.year, baslangic.month + 6, baslangic.day, 23, 59);
        return (d, tr('Şikâyete bağlı suçlarda şikâyet hakkı olan kişi fiili ve faili öğrendiği günden itibaren 6 ay içinde şikâyette bulunmazsa hakkı düşer; her hâlde dava zamanaşımı içinde.'), tr('TCK m. 73/1'));
      case _SureTuru.itiraz:
        final d = DateTime(baslangic.year, baslangic.month, baslangic.day + 15, 23, 59);
        return (d, tr('İdari para cezasına tebliğ veya tefhimden itibaren 15 gün içinde sulh ceza hâkimliğine başvurulur.'), tr('Kabahatler Kanunu m. 27/1'));
      case _SureTuru.odeme:
        final d = DateTime(baslangic.year, baslangic.month + 1, baslangic.day, 23, 59);
        return (d, tr('İdari para cezası tebliğden itibaren 1 ay içinde ödenir; bu süre içinde ödenirse dörtte bir (%25) indirim uygulanır.'), tr('Kabahatler Kanunu m. 17/6; KTK m. 115'));
    }
  }

  Future<void> _sec() async {
    final g = await showDatePicker(context: context, initialDate: baslangic, firstDate: DateTime(2000), lastDate: DateTime(2100));
    if (g == null || !mounted) return;
    TimeOfDay? s = TimeOfDay.fromDateTime(baslangic);
    if (tur == _SureTuru.gozalti) s = await showTimePicker(context: context, initialTime: s);
    if (!mounted) return;
    setState(() => baslangic = DateTime(g.year, g.month, g.day, s?.hour ?? 0, s?.minute ?? 0));
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final (bitis, aciklama, dayanak) = _hesap();
    final kalan = bitis.difference(DateTime.now());
    final gecti = kalan.isNegative;
    String kalanYazi() {
      final k = kalan.abs();
      if (k.inDays >= 2) return tr('{0} gün', [k.inDays]);
      return tr('{0} sa {1} dk', [k.inHours, k.inMinutes % 60]);
    }

    final t = double.tryParse(tutar.text.replaceAll('.', '').replaceAll(',', '.'));
    return Scaffold(
      appBar: AppBar(title: FitText(tr('Süre hesaplayıcı'), maxLines: 2)),
      body: PageBody(max: 820, children: [
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final s in _SureTuru.values)
            ChoiceChip(
              key: ValueKey('sure-${s.name}'),
              label: Text(_ad(s)),
              selected: tur == s,
              showCheckmark: false,
              selectedColor: c.btn,
              labelStyle: TextStyle(fontWeight: FontWeight.w700, color: tur == s ? Colors.white : c.ink),
              onSelected: (_) => setState(() => tur = s),
            ),
        ]),
        const SizedBox(height: 14),
        SCard(
          onTap: _sec,
          child: Row(children: [
            Icon(Icons.event_rounded, color: c.accInk),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(_baslangicAdi(), style: TextStyle(color: c.sub, fontSize: 12.5)),
                Text(tur == _SureTuru.gozalti ? _tarihSaat(baslangic) : fmtDate(baslangic), style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: c.ink)),
              ]),
            ),
            Text(tr('Değiştir'), style: TextStyle(color: c.accInk, fontWeight: FontWeight.w800)),
          ]),
        ),
        if (tur == _SureTuru.gozalti) ...[
          const SizedBox(height: 10),
          SCard(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(tr('Hâkime gönderme için zorunlu yol süresi: {0} saat', [yol.round()]), style: TextStyle(fontWeight: FontWeight.w700, color: c.ink)),
              Slider(value: yol, min: 0, max: 12, divisions: 12, label: '${yol.round()}', onChanged: (v) => setState(() => yol = v)),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                value: toplu,
                activeThumbColor: Colors.white,
                activeTrackColor: c.btn,
                onChanged: (v) => setState(() => toplu = v),
                title: Text(tr('Toplu suç (3 veya daha fazla kişi)'), style: TextStyle(color: c.ink, fontWeight: FontWeight.w700)),
              ),
              if (toplu) ...[
                Text(tr('Savcının yazılı uzatması: {0} gün', [uzatma]), style: TextStyle(fontWeight: FontWeight.w700, color: c.ink)),
                Slider(value: uzatma.toDouble(), min: 0, max: 3, divisions: 3, label: '$uzatma', onChanged: (v) => setState(() => uzatma = v.round())),
              ],
            ]),
          ),
        ],
        if (tur == _SureTuru.odeme) ...[
          const SizedBox(height: 10),
          TextField(
            controller: tutar,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(labelText: tr('Ceza tutarı (TL)'), prefixIcon: const Icon(Icons.payments_outlined)),
          ),
        ],
        const SizedBox(height: 14),
        Container(
          key: const ValueKey('sure-sonuc'),
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(gradient: heroGradient(c), borderRadius: BorderRadius.circular(22)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(tr('Son an'), style: TextStyle(color: Colors.white.withValues(alpha: .8), fontWeight: FontWeight.w700)),
            Text(_tarihSaat(bitis), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 24)),
            const SizedBox(height: 4),
            Text(gecti ? tr('Süre {0} önce doldu', [kalanYazi()]) : tr('Kalan: {0}', [kalanYazi()]),
                style: TextStyle(color: gecti ? const Color(0xFFFCA5A5) : const Color(0xFFF3D27A), fontWeight: FontWeight.w800)),
            if (tur == _SureTuru.odeme && t != null && t > 0) ...[
              const SizedBox(height: 8),
              Text(tr('Süresinde ödenecek: {0} TL (indirim {1} TL)', [_tl(t * .75), _tl(t * .25)]),
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800)),
            ],
          ]),
        ),
        const SizedBox(height: 12),
        Text(aciklama, style: TextStyle(color: c.ink, height: 1.45)),
        const SizedBox(height: 8),
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(Icons.gavel_rounded, size: 16, color: c.accInk),
          const SizedBox(width: 6),
          Expanded(child: Text(tr('Dayanak: {0}', [dayanak]), style: TextStyle(color: c.accInk, fontWeight: FontWeight.w800, fontSize: 13))),
        ]),
        _uyari(context),
      ]),
    );
  }
}

String _tl(double v) {
  final s = v.toStringAsFixed(2).replaceAll('.', ',');
  final parts = s.split(',');
  final b = StringBuffer();
  final n = parts[0];
  for (var i = 0; i < n.length; i++) {
    if (i > 0 && (n.length - i) % 3 == 0) b.write('.');
    b.write(n[i]);
  }
  return '$b,${parts[1]}';
}

// ---------------------------------------------------------------------------
// Adım adım kontrol listeleri
// ---------------------------------------------------------------------------

class KollukKontrol {
  final String id;
  final IconData simge;
  final String ad;
  final String ozet;
  final List<(String, String)> adimlar; // (adım, dayanak)
  const KollukKontrol(this.id, this.simge, this.ad, this.ozet, this.adimlar);
}

List<KollukKontrol> kollukKontrolleri() => [
      KollukKontrol('yakalama', Icons.front_hand_outlined, tr('Yakalama ve gözaltı'), tr('Yakaladığın andan nezarethaneye kadar'), [
        (tr('Yakalama nedenini belirle: suçüstü, gecikmesinde sakınca olan hâl ya da yakalama emri.'), 'CMK m. 90'),
        (tr('Kaba üst araması yap; kaçma veya tehlike belirtisi varsa kelepçe tak.'), tr('Yakalama, Gözaltı ve İfade Alma Yön. m. 5–7')),
        (tr('Haklarını yazılı olarak, mümkün değilse sözlü olarak derhal bildir (hak formu).'), tr('CMK m. 90/4; Yön. m. 6')),
        (tr('Cumhuriyet savcısına derhal bilgi ver, talimatını al.'), 'CMK m. 90/5'),
        (tr('Gözaltına alınacaksa hekim kontrolünden geçir; ifadeyi alacak görevli muayeneye götüren olmasın.'), tr('Yön. m. 9')),
        (tr('Savcının emriyle bir yakınına gecikmeksizin haber ver; yabancıysa, yazılı itirazı yoksa konsolosluğa.'), tr('CMK m. 95; Yön. m. 8')),
        (tr('Eşyasını tutanakla emanete al; aynı olayın şüphelilerini, kadın ve erkeği, çocukları ayrı tut.'), tr('Yön. m. 10–12')),
        (tr('Süreyi takip et: 24 saat; yol süresi en çok 12 saat; toplu suçta savcının yazılı uzatması.'), tr('CMK m. 91; Yön. m. 13–16')),
        (tr('Çocuksa: 12 yaşını doldurmamış yakalanamaz (yalnız kimlik ve suç tespiti). 12–18 yaş: derhal başsavcılığa bildir, müdafi zorunlu, kelepçe yok, yetişkinlerden ayrı.'), tr('Yön. m. 19')),
        (tr('Yakalama ve gözaltı tutanağını eksiksiz düzenle.'), tr('Yön. m. 6')),
      ]),
      KollukKontrol('ifade', Icons.record_voice_over_outlined, tr('İfade alma'), tr('Şüphelinin kollukta dinlenmesi'), [
        (tr('Kimliğini tespit et; isnat edilen suçu açıkla.'), 'CMK m. 147'),
        (tr('Müdafi seçme ve yardımından yararlanma hakkını bildir; isterse baro görevlendirir.'), 'CMK m. 147, 149'),
        (tr('Zorunlu müdafi: 18 yaşından küçük, sağır, dilsiz ya da kendini savunamayacak derecede malul olan ve alt sınırı 5 yıldan fazla hapis cezasını gerektiren suçlarda talep aranmaz.'), 'CMK m. 150'),
        (tr('Susma hakkını ve lehine delil toplanmasını isteyebileceğini bildir.'), 'CMK m. 147'),
        (tr('Kötü davranma, yorma, tehdit, vaat gibi yasak yöntem kullanma; rıza olsa bile bu ifade delil olamaz.'), 'CMK m. 148'),
        (tr('Müdafi olmadan kollukta alınan ifade, hâkim önünde doğrulanmadıkça hükme esas alınamaz.'), 'CMK m. 148/4'),
        (tr('İfadeyi tutanağa geçir, okut, imzalat; imzadan kaçınırsa nedenini yaz.'), 'CMK m. 147'),
      ]),
      KollukKontrol('aile', Icons.family_restroom_outlined, tr('Aile içi şiddet ihbarı'), tr('6284 sayılı Kanun kapsamında müdahale'), [
        (tr('Önce güvenliği sağla; yaralı varsa sağlık ekibi çağır.'), tr('PVSK m. 1')),
        (tr('Şiddet mağduruna 6284 kapsamındaki haklarını ve tedbirleri anlat.'), '6284 m. 3–5'),
        (tr('Gecikmesinde sakınca varsa hâkimin önleyici tedbirlerinden (a)–(d) bentlerini (ör. tehdit etmeme, konuttan uzaklaştırma, yaklaşmama) kolluk amiri alabilir; ilk iş günü hâkime sunulur, 24 saatte onaylanmazsa kalkar.'), '6284 m. 5'),
        (tr('Barınma yeri ve geçici koruma tedbirlerini gecikmesinde sakınca varsa kolluk amiri alabilir; ilk iş günü mülki amire, 48 saatte onaylanmazsa kalkar.'), '6284 m. 3'),
        (tr('Suç varsa ayrıca adli süreci başlat, savcıya bilgi ver.'), 'CMK m. 161'),
        (tr('Silah varsa tedbir kararına göre teslim al; kararları ve tebliği kayda geçir.'), '6284 m. 5, 10'),
      ]),
      KollukKontrol('onleme', Icons.policy_outlined, tr('Önleme araması'), tr('Suçu önlemek için yapılan arama'), [
        (tr('Karar hâkimin; gecikmesinde sakınca varsa mülki amirin yazılı emri olmalı. Emri yanında bulundur.'), tr('PVSK m. 9; Adli ve Önleme Aramaları Yön. m. 18–20')),
        (tr('Emirde aramanın yeri, zamanı, süresi ve amacı yazılı olmalı; kapsam dışına çıkma.'), tr('Adli ve Önleme Aramaları Yön. m. 18–20')),
        (tr('Konutta, yerleşim yerinde ve kamuya açık olmayan özel işyerinde önleme araması yapılamaz.'), tr('Yön. m. 18–20')),
        (tr('Kişinin üstünü ve eşyasını kural olarak dıştan, el ile yokla; kadını kadın görevli arar.'), tr('Yön. m. 22–25')),
        (tr('Suç delili bulunursa adli aramaya dönüşür: savcıya derhal bilgi ver.'), tr('CMK m. 116–119')),
        (tr('Arama tutanağı düzenle; istenirse bir örneğini ver.'), tr('Yön. m. 22–25')),
      ]),
    ];

/// Kontrol listesinin PDF'i: işaretlenecek kutulu adımlar ve dayanakları.
List<LessonBlock> kontrolPdf(KollukKontrol k) => [
      LTable(['☐', tr('Adım'), tr('Dayanak')], [
        for (final (i, (adim, dayanak)) in k.adimlar.indexed) ['${i + 1}', adim, '*$dayanak*'],
      ]),
      LBox(BoxKind.dikkat, '', [LPara(tr('Bilgilendirme amaçlıdır. Kesin işlem için güncel resmî metin, Cumhuriyet savcısının ve amirinin talimatı esastır.'))], const []),
    ];

class KollukKontrolScreen extends StatelessWidget {
  const KollukKontrolScreen({super.key});

  static void open(BuildContext context) => _push(context, const KollukKontrolScreen());

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Scaffold(
      appBar: AppBar(title: FitText(tr('Adım adım kontrol listeleri'), maxLines: 2), actions: [
        PdfButton(
          onPressed: () => PdfExport.document(context, tr('Adım adım kontrol listeleri'), [
            for (final k in kollukKontrolleri()) ...[LHeading(k.ad, 2), LPara('*${k.ozet}*'), ...kontrolPdf(k).take(1)],
            ...kontrolPdf(kollukKontrolleri().first).skip(1),
          ]),
        ),
      ]),
      body: PageBody(max: 900, children: [
        Text(tr('Sahada adım atlamamak için: her adım dayanak maddesiyle. İşaretle, sonra baştan başla.'), style: TextStyle(color: c.sub, height: 1.4)),
        const SizedBox(height: 12),
        TileGrid(children: [
          for (final k in kollukKontrolleri())
            FeatureTile(
              key: ValueKey('kontrol-${k.id}'),
              icon: k.simge,
              title: k.ad,
              text: k.ozet,
              trailing: tr('{0} adım', [k.adimlar.length]),
              onTap: () => _push(context, _KontrolDetay(k: k)),
            ),
        ]),
        _uyari(context),
      ]),
    );
  }
}

class _KontrolDetay extends StatefulWidget {
  final KollukKontrol k;
  const _KontrolDetay({required this.k});

  @override
  State<_KontrolDetay> createState() => _KontrolDetayState();
}

class _KontrolDetayState extends State<_KontrolDetay> {
  final tamam = <int>{};

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final k = widget.k;
    return Scaffold(
      appBar: AppBar(title: FitText(k.ad, maxLines: 2), actions: [
        PdfButton(onPressed: () => PdfExport.document(context, k.ad, kontrolPdf(k), subtitle: k.ozet)),
        IconButton(tooltip: tr('Baştan başla'), onPressed: () => setState(tamam.clear), icon: const Icon(Icons.restart_alt_rounded)),
      ]),
      body: PageBody(max: 820, children: [
        LinearProgressIndicator(value: tamam.length / k.adimlar.length, minHeight: 8, borderRadius: BorderRadius.circular(8)),
        const SizedBox(height: 6),
        Text(tr('{0} / {1} adım', [tamam.length, k.adimlar.length]), style: TextStyle(color: c.sub, fontWeight: FontWeight.w700)),
        const SizedBox(height: 10),
        for (var i = 0; i < k.adimlar.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: SCard(
              padding: const EdgeInsets.fromLTRB(12, 12, 14, 12),
              onTap: () => setState(() => tamam.contains(i) ? tamam.remove(i) : tamam.add(i)),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(tamam.contains(i) ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded, color: tamam.contains(i) ? c.good : c.mute),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('${i + 1}. ${k.adimlar[i].$1}',
                        style: TextStyle(color: c.ink, height: 1.4, decoration: tamam.contains(i) ? TextDecoration.lineThrough : null, decorationColor: c.mute)),
                    const SizedBox(height: 4),
                    Text(k.adimlar[i].$2, style: TextStyle(color: c.accInk, fontWeight: FontWeight.w800, fontSize: 12.5)),
                  ]),
                ),
              ]),
            ),
          ),
        _uyari(context),
      ]),
    );
  }
}

// ---------------------------------------------------------------------------
// Tutanak taslakları
// ---------------------------------------------------------------------------

/// Tutanak taslakları: kategori kategori, aramalı. Veri lib/core/kolluk_tutanak.dart.
class KollukTutanakScreen extends StatefulWidget {
  const KollukTutanakScreen({super.key});

  static void open(BuildContext context) => _push(context, const KollukTutanakScreen());

  @override
  State<KollukTutanakScreen> createState() => _KollukTutanakScreenState();
}

class _KollukTutanakScreenState extends State<KollukTutanakScreen> {
  String _q = '';
  String? _kat;

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final hepsi = kollukTutanaklari();
    final words = searchWords(_q);
    final liste = [
      for (final t in hepsi)
        if ((_kat == null || t.kategori == _kat) && (words.isEmpty || words.every(foldSearch('${t.ad} ${t.kategori} ${t.dayanak}').contains))) t,
    ];
    return Scaffold(
      appBar: AppBar(title: FitText(tr('Tutanak taslakları'), maxLines: 2)),
      body: PageBody(max: 900, children: [
        Text(tr('{0} tutanak, {1} kategoride; mevzuat eklerindeki resmî formlar dahil. Alanları elle ya da sesle doldur; Word (düzenlenebilir) ya da PDF olarak al, paylaş.',
                [hepsi.length, kollukTutanakKategorileri().length]),
            style: TextStyle(color: c.sub, height: 1.4)),
        const SizedBox(height: 12),
        const KollukKimlikKarti(),
        const SizedBox(height: 12),
        SCard(
          key: const ValueKey('ornek-tutanaklar'),
          gradient: heroGradient(c),
          onTap: () => OrnekTutanaklarScreen.open(context),
          child: Row(children: [
            const Icon(Icons.auto_stories_rounded, color: Colors.white, size: 32),
            const SizedBox(width: 14),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(tr('Örnek tutanaklar'), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 17)),
                const SizedBox(height: 3),
                Text(tr('Kurgusal olaylarla baştan sona doldurulmuş tutanakları oku'), style: TextStyle(color: Colors.white.withValues(alpha: .88), height: 1.35)),
              ]),
            ),
            const Icon(Icons.chevron_right_rounded, color: Colors.white),
          ]),
        ),
        const SizedBox(height: 12),
        TextField(
          key: const ValueKey('tutanak-ara'),
          onChanged: (v) => setState(() => _q = v),
          decoration: InputDecoration(prefixIcon: const Icon(Icons.search_rounded), hintText: tr('Tutanak ara: arama, alkol, el koyma, çocuk…'), hintMaxLines: 8),
        ),
        const SizedBox(height: 10),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final k in [null, ...kollukTutanakKategorileri()])
            ChoiceChip(
              label: Text(k ?? tr('Tümü')),
              selected: _kat == k,
              showCheckmark: false,
              selectedColor: c.btn,
              backgroundColor: c.card,
              side: BorderSide(color: _kat == k ? c.btn : c.line),
              labelStyle: TextStyle(fontWeight: FontWeight.w700, color: _kat == k ? Colors.white : c.ink),
              onSelected: (_) => setState(() => _kat = k),
            ),
        ]),
        for (final k in kollukTutanakKategorileri())
          if (liste.where((t) => t.kategori == k).toList() case final grup when grup.isNotEmpty) ...[
            SectionTitle('$k (${grup.length})'),
            TileGrid(children: [
              for (final t in grup)
                FeatureTile(
                  key: ValueKey('tutanak-${t.id}'),
                  icon: Icons.description_outlined,
                  title: t.ad,
                  text: t.dayanak,
                  textLines: 2,
                  trailing: tr('{0} alan', [t.alanlar.length]),
                  onTap: () => _push(context, _TutanakDetay(t: t)),
                ),
            ]),
          ],
        if (liste.isEmpty)
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(tr('Sonuç yok.'), textAlign: TextAlign.center, style: TextStyle(color: c.sub)),
          ),
        Padding(
          padding: const EdgeInsets.only(top: 16),
          child: Text(
            tr('Taslaklar örnek niteliğindedir; resmî belge yerine geçmez. Birimindeki güncel şablon ve mevzuat esastır. Bilgiler yalnız cihazında kalır.'),
            style: TextStyle(color: c.mute, fontSize: 12, height: 1.4),
          ),
        ),
      ]),
    );
  }
}

/// Kimliği verilen tutanak taslağını açar (Suç ve vaka rehberi bağlantıları).
/// [degerler] verilirse form bir örnekten doldurulmuş açılır.
void kollukTutanakAc(BuildContext context, String id, {Map<String, String>? degerler}) {
  for (final t in kollukTutanaklari()) {
    if (t.id == id) return _push(context, _TutanakDetay(t: t, degerler: degerler));
  }
}

class _TutanakDetay extends StatefulWidget {
  final KollukTutanakSablon t;
  final Map<String, String>? degerler;
  const _TutanakDetay({required this.t, this.degerler});

  @override
  State<_TutanakDetay> createState() => _TutanakDetayState();
}

/// Aynı olayın tutanakları arasında taşınan bilgiler (yalnız bu oturumda,
/// bellekte; kaydedilmez).
final Map<String, String> _sonOlay = {};

/// Olaydan olaya taşınan alanlar (kişi, yer, olay, savcı, araç, sürücü…).
Set<String> _tasinanAlanlar() => {
      tr('Yer (adres)'),
      tr('Kişi (ad soyad, T.C. kimlik no)'),
      tr('Olayın özeti'),
      tr('Bilgi verilen Cumhuriyet savcısı'),
      tr('Hazır bulunanlar / tanıklar'),
      tr('Araç (plaka, marka, model, renk)'),
      tr('Sürücü (ad soyad, T.C. kimlik no, belge no)'),
      tr('Müdafi (ad soyad, baro sicil)'),
    };

class _TutanakDetayState extends State<_TutanakDetay> {
  late final ctrl = {for (final a in widget.t.alanlar) a: TextEditingController()};
  late final _delil = delilAlanlari(widget.t);

  /// Önceki tutanaktan alınan alanlar (bilgi şeridinde gösterilir).
  final List<String> _alinan = [];

  @override
  void initState() {
    super.initState();
    final kimlik = ProgressScope.read(context).kollukKimlik;
    final gorevli = kollukGorevliSatiri(kimlik);
    final kurum = [kimlik['kurum'] ?? '', kimlik['birim'] ?? ''].where((x) => x.trim().isNotEmpty).join(' / ');
    for (final a in widget.t.alanlar) {
      if (a == tr('Tarih ve saat') || a == tr('Tarih/saat')) {
        ctrl[a]!.text = kollukTarihSaat(DateTime.now());
      } else if (a == tr('Tarih')) {
        ctrl[a]!.text = kollukTarihSaat(DateTime.now()).split(' ').first;
      } else if (kurum.isNotEmpty && (a == tr('Tanzim eden kuruluş') || a == tr('Belgeyi geri alan kuruluş'))) {
        ctrl[a]!.text = kurum;
      } else if (gorevli.isNotEmpty &&
          (a.startsWith(tr('Görevliler')) || a.startsWith(tr('Görevli (')) || a.startsWith(tr('Tutanağı düzenleyen')) || a.startsWith(tr('Düzenleyen görevli')) || a == tr('Devreden') || a == tr('Zimmet veren') || a == tr('Teslim eden'))) {
        ctrl[a]!.text = gorevli;
      } else if (_sonOlay[a] case final v? when v.isNotEmpty) {
        ctrl[a]!.text = v;
        _alinan.add(a);
      }
    }
    SesliYazim.instance.addListener(_sesDinle);
    if (widget.degerler case final v?) WidgetsBinding.instance.addPostFrameCallback((_) => mounted ? _ornekAktar(v) : null);
  }

  /// Alan mikrofonu: dinleme başlarken alandaki metin; konuşulan bunun sonuna eklenir.
  String _taban = '';

  void _sesDinle() {
    final y = SesliYazim.instance;
    final c = ctrl[y.hedef];
    if (c == null || !mounted) return;
    c.text = [_taban, y.metin].where((x) => x.trim().isNotEmpty).join(' ');
    setState(() {});
  }

  Future<void> _alanMik(String a) async {
    final y = SesliYazim.instance;
    if (y.aktif && y.hedef == a) {
      await y.bitir();
      return;
    }
    if (y.aktif) await y.bitir();
    _taban = ctrl[a]!.text.trim();
    if (!await y.basla(a) && mounted) sesHatasiGoster(context);
  }

  Future<void> _sesleDoldur() async {
    if (SesliYazim.instance.aktif) await SesliYazim.instance.bitir();
    if (!mounted) return;
    final r = await sesleTutanakDoldur(context, widget.t, {for (final e in ctrl.entries) e.key: e.value.text});
    if (r == null || !mounted) return;
    for (final e in r.entries) {
      ctrl[e.key]?.text = e.value;
    }
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(tr('{0} alan dolduruldu. İmzadan önce kontrol et.', [r.length]))));
  }

  void _ornekAktar(Map<String, String> v) {
    for (final e in v.entries) {
      ctrl[e.key]?.text = e.value;
    }
    setState(_alinan.clear);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(tr('Örnek forma aktarıldı. Kendi olayına göre değiştir.'))));
  }

  Map<String, String> get _degerler => {for (final e in ctrl.entries) e.key: e.value.text};

  void _cikti() {
    final kimlik = ProgressScope.read(context).kollukKimlik;
    tutanakCiktiAl(context, widget.t.belge(_degerler, kimlik: kimlik), widget.t.metin(_degerler, birim: kimlik['birim'] ?? ''));
  }

  @override
  void dispose() {
    SesliYazim.instance.removeListener(_sesDinle);
    if (ctrl.containsKey(SesliYazim.instance.hedef)) SesliYazim.instance.bitir();
    for (final e in ctrl.entries) {
      if (_tasinanAlanlar().contains(e.key) && e.value.text.trim().isNotEmpty) _sonOlay[e.key] = e.value.text.trim();
    }
    for (final c in ctrl.values) {
      c.dispose();
    }
    super.dispose();
  }

  void _temizle() {
    for (final a in _alinan) {
      ctrl[a]!.clear();
    }
    _sonOlay.clear();
    setState(_alinan.clear);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final metin = widget.t.metin({for (final e in ctrl.entries) e.key: e.value.text}, birim: ProgressScope.of(context).kollukKimlik['birim'] ?? '');
    return Scaffold(
      appBar: AppBar(title: FitText(widget.t.ad, maxLines: 2), actions: [
        IconButton(
          tooltip: tr('Kopyala'),
          onPressed: () {
            Clipboard.setData(ClipboardData(text: metin));
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(tr('Kopyalandı'))));
          },
          icon: const Icon(Icons.copy_rounded),
        ),
        IconButton(key: const ValueKey('tutanak-cikti'), tooltip: tr('Çıktı al ve paylaş (Word, PDF)'), onPressed: _cikti, icon: const Icon(Icons.ios_share_rounded)),
      ]),
      body: PageBody(max: 900, children: [
        Row(children: [
          Icon(Icons.gavel_rounded, size: 16, color: c.accInk),
          const SizedBox(width: 6),
          Expanded(child: Text(widget.t.dayanak, style: TextStyle(color: c.accInk, fontWeight: FontWeight.w700, fontSize: 13))),
        ]),
        if (widget.t.resmi) ...[
          const SizedBox(height: 10),
          SCard(
            key: const ValueKey('tutanak-resmi'),
            padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Icon(Icons.verified_outlined, color: c.accInk, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(tr('Resmî form: {0}', [widget.t.ek!]), style: TextStyle(color: c.ink, fontWeight: FontWeight.w900)),
                  if (widget.t.kaynak != null) Text(widget.t.kaynak!, style: TextStyle(color: c.sub, fontSize: 12, height: 1.35)),
                  if (widget.t.seriNolu)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(tr('Seri numaralı matbu evraktır; çıktı taslak ve kontrol içindir.'), style: TextStyle(color: c.bad, fontSize: 12, fontWeight: FontWeight.w700, height: 1.35)),
                    ),
                ]),
              ),
            ]),
          ),
        ],
        const SizedBox(height: 12),
        KollukOrnekTutanaklarKarti(t: widget.t, onAktar: _ornekAktar),
        SesleDoldurKarti(onTap: _sesleDoldur),
        const SizedBox(height: 12),
        if (_alinan.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: SCard(
              key: const ValueKey('tutanak-tasinan'),
              color: c.accSoft,
              padding: const EdgeInsets.fromLTRB(14, 8, 6, 8),
              child: Row(children: [
                Icon(Icons.link_rounded, color: c.accInk, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(tr('Önceki tutanaktan alındı: {0}', [_alinan.map((a) => a.split(' (').first).join(', ')]),
                      style: TextStyle(color: c.ink, fontSize: 13, height: 1.3)),
                ),
                TextButton(onPressed: _temizle, child: Text(tr('Temizle'), style: TextStyle(color: c.accInk, fontWeight: FontWeight.w800))),
              ]),
            ),
          ),
        for (final (b, al) in widget.t.gruplar) ...[
          if (b.isNotEmpty) Padding(padding: const EdgeInsets.only(top: 4, bottom: 8), child: Text(b, style: TextStyle(color: c.accInk, fontWeight: FontWeight.w900, fontSize: 13.5))),
          for (final a in al) ...[
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: TextField(
                key: ValueKey('alan-$a'),
                controller: ctrl[a],
                onChanged: (_) => setState(() {}),
                minLines: widget.t.uzun.contains(a) ? 2 : 1,
                maxLines: widget.t.uzun.contains(a) ? 8 : 2,
                decoration: InputDecoration(labelText: a, suffixIcon: AlanMikrofonu(alan: a, onTap: () => _alanMik(a))),
              ),
            ),
            if (_delil.contains(a))
              Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: DelilDokumu(alan: a, ctrl: ctrl[a]!, onChanged: () => setState(() {})),
              ),
          ],
        ],
        const SizedBox(height: 4),
        FilledButton.icon(
          key: const ValueKey('tutanak-cikti-alt'),
          style: FilledButton.styleFrom(backgroundColor: c.btn, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 14)),
          onPressed: _cikti,
          icon: const Icon(Icons.description_rounded),
          label: Text(tr('Word / PDF çıktı al ve paylaş'), style: const TextStyle(fontWeight: FontWeight.w800)),
        ),
        SectionTitle(tr('Taslak')),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8), border: Border.all(color: c.line)),
          child: SelectableText(metin, style: const TextStyle(color: Color(0xFF111111), height: 1.5, fontSize: 13.5, fontFamily: 'PTSerif')),
        ),
      ]),
    );
  }
}

/// Tutanaklarda kendiliğinden yazılan görevli bilgileri kartı.
class KollukKimlikKarti extends StatelessWidget {
  const KollukKimlikKarti({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final k = ProgressScope.of(context).kollukKimlik;
    final satir = kollukGorevliSatiri(k);
    return SCard(
      key: const ValueKey('kolluk-kimlik-karti'),
      onTap: () => kollukKimlikDuzenle(context),
      padding: const EdgeInsets.fromLTRB(14, 12, 8, 12),
      child: Row(children: [
        CircleAvatar(backgroundColor: c.accSoft, child: Icon(Icons.badge_outlined, color: c.accInk)),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(tr('Tutanak bilgilerim'), style: TextStyle(color: c.ink, fontWeight: FontWeight.w900)),
            const SizedBox(height: 2),
            Text(
              satir.isEmpty
                  ? tr('Adını, rütbeni, sicilini ve birimini bir kez yaz; her tutanağa kendiliğinden gelsin.')
                  : [satir, if ((k['birim'] ?? '').isNotEmpty) k['birim']].join(' · '),
              style: TextStyle(color: c.sub, fontSize: 13, height: 1.3),
            ),
          ]),
        ),
        Icon(Icons.edit_outlined, color: c.accInk),
      ]),
    );
  }
}

/// Görevli bilgilerini düzenleme penceresi (yalnız cihazda kalır).
Future<void> kollukKimlikDuzenle(BuildContext context) async {
  final p = ProgressScope.read(context);
  final alanlar = [
    ('ad', tr('Ad soyad')),
    ('rutbe', tr('Rütbe / unvan')),
    ('sicil', tr('Sicil no')),
    ('kurum', tr('Kurum (ör. Ankara İl Emniyet Müdürlüğü, İl Jandarma Komutanlığı)')),
    ('birim', tr('Birim (şube, karakol, komutanlık)')),
  ];
  final ctrl = {for (final (k, _) in alanlar) k: TextEditingController(text: p.kollukKimlik[k] ?? '')};
  final ok = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(tr('Tutanak bilgilerim')),
      content: SingleChildScrollView(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          for (final (k, ad) in alanlar)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: TextField(key: ValueKey('kimlik-$k'), controller: ctrl[k], decoration: InputDecoration(labelText: ad)),
            ),
          Text(tr('Bu bilgiler yalnız cihazında kalır; tutanaklarda görevli satırına, Word ve PDF çıktısında T.C.\'nin altındaki kurum başlığına yazılır.'),
              style: TextStyle(color: ctx.c.sub, fontSize: 12, height: 1.35)),
        ]),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(tr('Vazgeç'))),
        FilledButton(key: const ValueKey('kimlik-kaydet'), onPressed: () => Navigator.pop(ctx, true), child: Text(tr('Kaydet'))),
      ],
    ),
  );
  if (ok == true) p.setKollukKimlik({for (final e in ctrl.entries) e.key: e.value.text});
  for (final c in ctrl.values) {
    c.dispose();
  }
}

// ---------------------------------------------------------------------------
// Neden Netice Kolluk?
// ---------------------------------------------------------------------------

/// Muadil uygulamalarla karşılaştırma (rakipler grup adıyla).
class NedenNeticeKollukScreen extends StatelessWidget {
  const NedenNeticeKollukScreen({super.key});

  static void open(BuildContext context) => _push(context, const NedenNeticeKollukScreen());

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final gruplar = [tr('Netice Kolluk'), tr('Mevzuat metni uygulamaları'), tr('Tutanak ve araç uygulamaları'), tr('Sınav hazırlık uygulamaları')];
    // ✓ var, ~ kısmen, – yok
    final satirlar = <(String, List<String>)>[
      (tr('Kanun, yönetmelik ve genelgeler tam metin, internetsiz arama'), ['✓', '✓', '~', '–']),
      (tr('Görevine göre kişisel ana sayfa (polis, jandarma, bekçi…)'), ['✓', '–', '–', '–']),
      (tr('Hızlı cevap: soru yaz, dayanak maddesiyle kısa cevap'), ['✓', '–', '~', '–']),
      (tr('Saha kartları ve adım adım kontrol listeleri'), ['✓', '–', '~', '–']),
      (tr('Süre hesaplayıcı (gözaltı, şikâyet, itiraz, indirim)'), ['✓', '–', '~', '–']),
      (tr('Tutanak taslakları'), ['✓', '–', '✓', '–']),
      (tr('Saha senaryoları: olay yerinde adım adım karar'), ['✓', '–', '~', '–']),
      (tr('9 dilde saha tercümanı, telsiz alfabesi, eşkal hafızası antrenmanı'), ['✓', '–', '–', '–']),
      (tr('Aday ön kontrolü (boy-kilo, renk görme), mülakat provası'), ['✓', '–', '–', '~']),
      (tr('Sahada ve masada sık yapılan hatalar, doğrusu'), ['✓', '–', '–', '–']),
      (tr('Madde dayanaklı ders anlatımı ve hap bilgi'), ['✓', '–', '–', '~']),
      (tr('Gerekçeli cevaplı soru bankası, terfi provası'), ['✓', '–', '–', '✓']),
      (tr('Kolluk sözlüğü (resmî tanımlar)'), ['✓', '~', '–', '–']),
      (tr('Mevzuat değişikliği takibi'), ['✓', '~', '~', '–']),
      (tr('Resmî duyurular ve sınav şartları, uygunluk hesabı'), ['✓', '–', '–', '~']),
      (tr('Sesli dinleme, gece modu, 15 dil arayüz'), ['✓', '–', '–', '~']),
      (tr('Hesap gerekmez, veriler cihazda'), ['✓', '~', '~', '–']),
    ];
    Widget hucre(String s, bool biz) => Center(
          child: Icon(
            s == '✓' ? Icons.check_circle_rounded : s == '~' ? Icons.adjust_rounded : Icons.remove_rounded,
            size: 20,
            color: s == '✓' ? (biz ? c.good : c.sub) : s == '~' ? c.warn : c.mute,
          ),
        );
    return Scaffold(
      appBar: AppBar(title: FitText(tr('Neden Netice Kolluk?'), maxLines: 2)),
      body: PageBody(max: 1000, children: [
        Text(tr('Kolluk personeli için yapılmış uygulamaları inceledik: kimi yalnız kanun metni, kimi yalnız tutanak, kimi yalnız sınav sorusu sunuyor. Netice Kolluk hepsini tek yerde, görevine göre birleştirir.'),
            style: TextStyle(color: c.ink, height: 1.45)),
        const SizedBox(height: 12),
        SCard(
          padding: const EdgeInsets.fromLTRB(10, 6, 6, 6),
          child: Table(
              columnWidths: const {0: FlexColumnWidth(2.4), 1: FlexColumnWidth(1), 2: FlexColumnWidth(1), 3: FlexColumnWidth(1), 4: FlexColumnWidth(1)},
              defaultVerticalAlignment: TableCellVerticalAlignment.middle,
              border: TableBorder(horizontalInside: BorderSide(color: c.line)),
              children: [
                TableRow(children: [
                  const SizedBox(),
                  for (var i = 0; i < gruplar.length; i++)
                    Padding(
                      padding: const EdgeInsets.all(8),
                      child: Text(gruplar[i],
                          textAlign: TextAlign.center,
                          style: TextStyle(fontWeight: FontWeight.w900, fontSize: 10.5, height: 1.2, color: i == 0 ? c.accInk : c.sub)),
                    ),
                ]),
                for (final (ad, d) in satirlar)
                  TableRow(children: [
                    Padding(padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 2), child: Text(ad, style: TextStyle(color: c.ink, fontWeight: FontWeight.w600, fontSize: 13, height: 1.3))),
                    for (var i = 0; i < d.length; i++) hucre(d[i], i == 0),
                  ]),
              ],
            ),
        ),
        const SizedBox(height: 10),
        Text(tr('Dolu daire: var · halka: kısmen · çizgi: yok. Uygulama mağazalarındaki benzer uygulamaların Aralık 2026 tanıtımlarına göre; gruplar genel değerlendirmedir.'),
            style: TextStyle(color: c.mute, fontSize: 12, height: 1.4)),
      ]),
    );
  }
}

/// Ana sayfa ve menüdeki "Saha araçları" kutusu için kısayol listesi.
List<(IconData, String, String, void Function(BuildContext))> kollukSahaAraclari() => [
      (Icons.manage_search_rounded, tr('Suç ve vaka rehberi'), tr('{0} suç: ilk müdahale, delil, ifade, arama, savcılık', [kollukVakalari.length]), KollukVakaScreen.open),
      (Icons.local_police_outlined, tr('Saha senaryoları'), tr('Olay yerinde ne yapardın? Adım adım karar, maddeye bağlı'), KollukSenaryoScreen.open),
      (Icons.translate_rounded, tr('Saha tercümanı'), tr('Yabancıyla konuş: hazır cümleler, 9 dil'), (c) => KollukTercumanScreen.open(c)),
      (Icons.handyman_outlined, tr('Saha becerileri'), tr('Telsiz alfabesi, eşkal hafızası, toparlanma'), KollukSahaScreen.open),
      (Icons.timer_outlined, tr('Süre hesaplayıcı'), tr('Gözaltı, şikâyet, itiraz, indirimli ödeme'), KollukSureHesapScreen.open),
      (Icons.checklist_rounded, tr('Adım adım kontrol listeleri'), tr('Yakalama, ifade, aile içi şiddet, önleme araması'), KollukKontrolScreen.open),
      (Icons.description_outlined, tr('Tutanak taslakları'), tr('{0} tutanak: doldur, kopyala, paylaş', [kollukTutanaklari().length]), KollukTutanakScreen.open),
      (Icons.auto_stories_rounded, tr('Örnek tutanaklar'), tr('Kurgusal olaylarla baştan sona doldurulmuş tutanakları oku'), OrnekTutanaklarScreen.open),
    ];

/// Ölçüyü göstermek için: tutar biçimi (testler).
@visibleForTesting
String tlBicim(double v) => _tl(v);

