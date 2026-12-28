import 'package:material_ui/material_ui.dart';

import '../core/content.dart';
import '../core/lesson.dart';
import '../core/kolluk_rehber.dart';
import '../core/mevzuat.dart';
import '../core/mevzuat_kaynak.dart';
import '../core/models.dart';
import '../core/quick_answer.dart';
import '../core/search.dart';
import '../l10n/l10n.dart';
import 'app_menu.dart' show QuickAnswerCard;
import 'hap_screen.dart';
import 'mevzuat_screen.dart';
import 'pdf_export_sheet.dart';
import 'pro_kilit.dart';
import 'quiz_screen.dart';
import '../core/pro_sinir.dart';
import '../core/progress.dart' show TestResult;
import 'ders_yolu.dart';
import 'scope.dart';
import 'soru_sayisi.dart';
import 'study_screen.dart' show SinavProvasiKarti;
import 'theme.dart';
import 'topic_screen.dart';
import 'widgets.dart';

String _tarih(DateTime d) => '${d.day.toString().padLeft(2, '0')}.${d.month.toString().padLeft(2, '0')}.${d.year}';

void _push(BuildContext context, Widget w) => Navigator.of(context).push(MaterialPageRoute(builder: (_) => w));

void kollukQuiz(BuildContext context, String title, List<Question> qs, {QuizMode mode = QuizMode.practice, int? timeLimit, void Function(TestResult r)? onResult}) {
  if (qs.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(tr('Bu bölümde henüz soru yok.'))));
    return;
  }
  _push(context, QuizScreen(title: title, examId: ProgressScope.read(context).activeExam, questions: qs, mode: mode, timeLimit: timeLimit, onResult: onResult));
}

/// Soru sayısını kullanıcı seçer (soru_sayisi.dart). [uret] seçilen sayıda soruyu üretir; [enFazla] o bölümdeki soru sayısı.
/// [dakikaSoruBasi] verilirse test süreli açılır (süre soru sayısıyla orantılı).
Future<void> kollukTestSec(
  BuildContext context, {
  required String title,
  required int enFazla,
  required List<Question> Function(int n) uret,
  int varsayilan = 20,
  double? dakikaSoruBasi,
}) async {
  if (enFazla <= 0) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(tr('Bu bölümde henüz soru yok.'))));
    return;
  }
  // Süreli sınav provası haftalık deneme hakkından düşer.
  if (dakikaSoruBasi != null && (!await proHakVar(context, Kota.deneme) || !context.mounted)) return;
  final n = await soruSayisiSor(context, title: title, enFazla: enFazla, varsayilan: varsayilan, dakikaSoruBasi: dakikaSoruBasi);
  if (n == null || !context.mounted) return;
  final sure = dakikaSoruBasi == null ? null : (n * dakikaSoruBasi * 60).round().clamp(60, 24 * 3600);
  kollukQuiz(context, title, uret(n), mode: sure == null ? QuizMode.practice : QuizMode.exam, timeLimit: sure, onResult: sure == null ? null : (_) => ProSinir.instance.kullan(Kota.deneme));
}

/// Konulardan karma test; soru sayısını kullanıcı seçer.
Future<void> kollukKarmaSec(BuildContext context, String title, Iterable<Topic> topics, {int varsayilan = 20, double? dakikaSoruBasi}) {
  final liste = topics.toList();
  return kollukTestSec(
    context,
    title: title,
    enFazla: validQuestions([for (final t in liste) ...t.questions]).length,
    uret: (n) => kollukKarma(liste, n),
    varsayilan: varsayilan,
    dakikaSoruBasi: dakikaSoruBasi,
  );
}

// ---------------------------------------------------------------------------
// Adlar ve simgeler
// ---------------------------------------------------------------------------

String rolAdi(String id) => switch (id) {
      'polis' => tr('Polis'),
      'pa_aday' => tr('Polis Akademisi öğrenci adayı'),
      'po_aday' => tr('Polis okulu öğrenci adayı'),
      'pomem_aday' => tr('POMEM öğrenci adayı'),
      'jandarma' => tr('Jandarma'),
      'sahil' => tr('Sahil Güvenlik'),
      'bekci' => tr('Çarşı ve mahalle bekçisi'),
      'ozel_guvenlik' => tr('Özel güvenlik'),
      'tsk' => tr('Askerî personel (TSK)'),
      'gumruk' => tr('Gümrük muhafaza'),
      'infaz' => tr('İnfaz ve koruma'),
      'terfi' => tr('Rütbe terfi ve komiser yardımcılığı'),
      'korucu' => tr('Güvenlik korucusu'),
      'ozel_harekat_aday' => tr('Özel harekât adayı'),
      'bekci_aday' => tr('Bekçi adayı'),
      'jsga_aday' => tr('Jandarma ve Sahil Güvenlik Akademisi adayı'),
      'jandarma_aday' => tr('Jandarma astsubay ve uzman erbaş adayı'),
      'msu_aday' => tr('Harp okulu (MSÜ) adayı'),
      'amyo_aday' => tr('Astsubay meslek yüksekokulu adayı'),
      'uzman_aday' => tr('Uzman çavuş ve sözleşmeli er adayı'),
      'korucu_aday' => tr('Güvenlik korucusu adayı'),
      'ozel_guvenlik_aday' => tr('Özel güvenlik adayı'),
      'gumruk_aday' => tr('Gümrük muhafaza adayı'),
      'infaz_aday' => tr('İnfaz ve koruma adayı'),
      'itfaiye_aday' => tr('İtfaiye eri adayı'),
      'misyon_aday' => tr('Misyon koruma adayı'),
      _ => id,
    };

/// Yol aşamasının adı: sınav dersleri kendi adıyla, diğerleri göreve göre.
String yolAsamaAdi(KollukRol r, YolAsamasi y, Subject s) => switch (y) {
      YolAsamasi.temel => r.aday == null ? tr('Önce kendi mevzuatın') : tr('Kurumunun mevzuatı'),
      YolAsamasi.sik => r.aday == null ? tr('Görevde sık karşılaşılanlar') : tr('Temel kolluk konuları'),
      YolAsamasi.tamamlayici => tr('Personel, disiplin ve haklar'),
      YolAsamasi.ders => dersKisaAdi(s),
    };

/// Göreve özel ders yolu: aşama aşama, yalnız o göreve ait konular.
class GorevYolu extends StatelessWidget {
  final KollukRol rol;
  const GorevYolu({super.key, required this.rol});

  @override
  Widget build(BuildContext context) {
    final a = {for (final (y, s) in rol.asamalar) s.id: y};
    return DersYolu(
      key: ValueKey('gorev-yolu-${rol.id}'),
      subjects: [for (final (_, s) in rol.asamalar) s],
      ad: (s) => yolAsamaAdi(rol, a[s.id]!, s),
      son: rol.aday == null ? null : SinavProvasiKarti(examId: rol.aday!),
    );
  }
}

/// Görev seçim listesi: önce görevdekiler, sonra adaylar.
List<(String, List<KollukRol>)> gorevKumeleri() => [
      (tr('Görevdeyim'), kollukPersonelRolleri),
      (tr('Adayım, sınava hazırlanıyorum'), kollukAdayRolleri),
    ];

String rolAciklama(String id) => switch (id) {
      'polis' => tr('PVSK, gözaltı, arama, adli kolluk; sahada en çok kullanılan yetkiler'),
      'pa_aday' => tr('Polis Akademisi mevzuatı ve temel kolluk yetkileri'),
      'po_aday' => tr('Polis meslek yüksekokulu sınavı, Polis Akademisi mevzuatı, temel yetkiler'),
      'pomem_aday' => tr('Polis meslek eğitim merkezi sınavı, mülakat ve temel kolluk yetkileri'),
      'jandarma' => tr('Jandarma kanunu ve yönetmeliği, köy ve il idaresi, kaçakçılık'),
      'sahil' => tr('Sahil Güvenlik kanunu, kaçakçılık, yabancılar ve insan ticareti'),
      'bekci' => tr('Bekçi kanunu ve yönetmeliği, durdurma, kimlik sorma, yakalama'),
      'ozel_guvenlik' => tr('5188 sayılı kanun, arama, silah ve spor alanları'),
      'tsk' => tr('Disiplin, personel, iç hizmet, askerî ceza ve askeralma'),
      'gumruk' => tr('Kaçakçılık, uyuşturucu, aklama ve el koyma'),
      'infaz' => tr('İnfaz kanunu, ceza muhakemesi ve personel mevzuatı'),
      'terfi' => tr('Rütbe terfi, disiplin, Devlet memurları ve resmî yazışma'),
      'korucu' => tr('Köy Kanunu, il idaresi, silah ve terörle mücadele'),
      _ when kollukRol(id).aday != null => tr('Sınavının dersleri, kurumunun mevzuatı ve mülakat hazırlığı sırayla'),
      _ => '',
    };

IconData rolSimge(String id) => switch (id) {
      'polis' => Icons.local_police_outlined,
      'pa_aday' => Icons.school_outlined,
      'po_aday' => Icons.menu_book_outlined,
      'pomem_aday' => Icons.how_to_reg_outlined,
      'jandarma' => Icons.shield_outlined,
      'sahil' => Icons.sailing_outlined,
      'bekci' => Icons.nightlight_outlined,
      'ozel_guvenlik' => Icons.security_rounded,
      'tsk' => Icons.military_tech_outlined,
      'gumruk' => Icons.inventory_2_outlined,
      'infaz' => Icons.lock_outline_rounded,
      'terfi' => Icons.workspace_premium_outlined,
      'korucu' || 'korucu_aday' => Icons.landscape_outlined,
      'ozel_harekat_aday' => Icons.gps_fixed_rounded,
      'bekci_aday' => Icons.nightlight_outlined,
      'jsga_aday' || 'jandarma_aday' => Icons.shield_outlined,
      'msu_aday' || 'amyo_aday' => Icons.school_outlined,
      'uzman_aday' => Icons.military_tech_outlined,
      'ozel_guvenlik_aday' => Icons.security_rounded,
      'gumruk_aday' => Icons.inventory_2_outlined,
      'infaz_aday' => Icons.lock_outline_rounded,
      'itfaiye_aday' => Icons.local_fire_department_outlined,
      'misyon_aday' => Icons.public_rounded,
      _ => Icons.shield_outlined,
    };

String sahaAdi(String id) => switch (id) {
      'durdurma' => tr('Durdurma ve kimlik sorma'),
      'yakalama' => tr('Yakalama ve gözaltı'),
      'ifade' => tr('İfade alma ve soruşturma'),
      'arama' => tr('Arama ve el koyma'),
      'zor' => tr('Zor ve silah kullanma'),
      'aile' => tr('Aile içi şiddet ve çocuk'),
      'toplanti' => tr('Toplantı ve gösteri'),
      'silah' => tr('Silah ve bıçak'),
      'trafik' => tr('Trafik denetimi ve kaza'),
      'yabanci' => tr('Yabancılar ve sınır dışı'),
      'kimlik' => tr('Kimlik bildirme ve umuma açık yerler'),
      _ => id,
    };

IconData sahaSimge(String id) => switch (id) {
      'durdurma' => Icons.front_hand_outlined,
      'yakalama' => Icons.timer_outlined,
      'ifade' => Icons.record_voice_over_outlined,
      'arama' => Icons.search_rounded,
      'zor' => Icons.warning_amber_rounded,
      'aile' => Icons.family_restroom_outlined,
      'toplanti' => Icons.groups_outlined,
      'silah' => Icons.gpp_maybe_outlined,
      'trafik' => Icons.traffic_outlined,
      'yabanci' => Icons.flight_land_outlined,
      'kimlik' => Icons.badge_outlined,
      _ => Icons.description_outlined,
    };

IconData dersSimge(String id) => switch (id) {
      'kmev_teskilat' => Icons.account_balance_outlined,
      'kmev_yonetmelik' => Icons.rule_rounded,
      'kmev_ceza' => Icons.gavel_rounded,
      'kmev_kamu' => Icons.public_rounded,
      'kmev_yabanci' => Icons.flight_land_outlined,
      'kmev_trafik' => Icons.traffic_outlined,
      'kmev_personel' => Icons.badge_outlined,
      'kmev_askeri' => Icons.military_tech_outlined,
      'kolluk' => Icons.local_police_outlined,
      'askeri' => Icons.flag_outlined,
      'mulakat' => Icons.record_voice_over_outlined,
      'guvenlik_meslek' => Icons.security_outlined,
      'silah' => Icons.gps_fixed_rounded,
      'itfaiye' => Icons.local_fire_department_outlined,
      _ => Icons.menu_book_outlined,
    };

/// "Kolluk Mevzuatı: Trafik" → "Trafik".
String dersKisaAdi(Subject s) => s.name.startsWith('Kolluk Mevzuatı: ') ? s.name.substring('Kolluk Mevzuatı: '.length) : s.name;

/// Konuların ilerlemesi (okunan + çözülen), 0–1.
double _ilerleme(BuildContext context, List<Topic> topics) {
  if (topics.isEmpty) return 0;
  final p = ProgressScope.of(context);
  var done = 0.0;
  for (final t in topics) {
    if (p.readTopics.contains(t.id)) done += .5;
    final s = p.topicStats[t.id];
    if (s != null && t.questions.isNotEmpty) done += .5 * ((s[0] + s[1]) / t.questions.length).clamp(0, 1);
  }
  return done / topics.length;
}

String _yuzde(double v) => '%${(v * 100).round()}';

// ---------------------------------------------------------------------------
// Ana ekran
// ---------------------------------------------------------------------------

/// Kolluk rehberi: görevine göre çalışma yolu, saha kartları, mevzuat bölümleri,
/// süreler, testler ve resmî metin güncelliği tek sayfada.
class KollukRehberiScreen extends StatefulWidget {
  /// Açılışta aranacak ifade (ana sayfadaki hızlı cevap kutusundan).
  final String sorgu;
  const KollukRehberiScreen({super.key, this.sorgu = ''});

  static void open(BuildContext context) => _push(context, const KollukRehberiScreen());

  @override
  State<KollukRehberiScreen> createState() => _KollukRehberiScreenState();
}

class _KollukRehberiScreenState extends State<KollukRehberiScreen> {
  late final _q = TextEditingController(text: widget.sorgu);
  late final List<SearchEntry> _index = [
    for (final t in kollukKonulari)
      SearchEntry(SearchKind.topic, t.title,
          subtitle: Content.subjectOfTopic(t.id)?.name ?? '',
          keywords: [...t.summary.map((s) => s.heading), ...t.haps.map((h) => h.front), t.source ?? ''].join(' '),
          ref: t,
          boost: t.id.startsWith('km_') ? 1 : 0),
  ];

  @override
  void initState() {
    super.initState();
    MevzuatIzleme.instance.load();
  }

  @override
  void dispose() {
    _q.dispose();
    super.dispose();
  }

  void _ara(String s) => setState(() => _q.text = s);

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final p = ProgressScope.of(context);
    final n = kollukSayilar();
    final rolId = p.kollukRol.isEmpty ? varsayilanRol(p.activeExam) : p.kollukRol;
    final rol = kollukRol(rolId);
    final sorgu = _q.text.trim();
    return Scaffold(
      appBar: AppBar(title: FitText(tr('Kolluk rehberi'), maxLines: 2)),
      body: ListenableBuilder(
        listenable: MevzuatIzleme.instance,
        builder: (context, _) => PageBody(max: 980, children: [
          _Hero(n: n),
          const SizedBox(height: 12),
          TextField(
            key: const ValueKey('kolluk-ara'),
            controller: _q,
            onChanged: (_) => setState(() {}),
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.search_rounded),
              hintText: tr('Rehberde ara: ifade alma, gözaltı süresi, silah ruhsatı…'), hintMaxLines: 8,
              suffixIcon: sorgu.isEmpty ? null : IconButton(tooltip: tr('Temizle'), onPressed: () => _ara(''), icon: const Icon(Icons.close_rounded)),
            ),
          ),
          if (sorgu.isEmpty) ...[
            const SizedBox(height: 10),
            Wrap(spacing: 8, runSpacing: 8, children: [
              for (final s in [
                tr('İfade alma'),
                tr('Gözaltı süresi'),
                tr('Kimlik sorma'),
                tr('Önleme araması'),
                tr('Zor kullanma'),
                tr('Silah ruhsatı'),
                tr('Uzaklaştırma kararı'),
                tr('Alkollü araç'),
                tr('Sınır dışı'),
                tr('Disiplin cezası'),
              ])
                ActionChip(label: Text(s), onPressed: () => _ara(s)),
            ]),
          ] else
            ..._sonuclar(context, sorgu),
          SectionTitle(tr('Görevine göre çalışma yolu')),
          KollukRolKarti(rol: rol),
          const SizedBox(height: 10),
          for (final (kume, roller) in gorevKumeleri()) ...[
          Padding(padding: const EdgeInsets.only(top: 6, bottom: 8), child: Text(kume, style: TextStyle(color: c.sub, fontWeight: FontWeight.w800))),
          Wrap(spacing: 8, runSpacing: 8, children: [
            for (final r in roller)
              ChoiceChip(
                key: ValueKey('rol-${r.id}'),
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
          SectionTitle(tr('Saha kartları')),
          Text(tr('Görevde en çok başvurulan durumlar: dayanak maddesiyle kısa bilgi, konunun tamamı ve resmî metin.'),
              style: TextStyle(color: c.sub, height: 1.4)),
          const SizedBox(height: 10),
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
          SectionTitle(tr('Mevzuat bölümleri')),
          TileGrid(children: [
            for (final s in [...kollukMevzuat, ...kollukMeslek]) KollukDersTile(s: s),
          ]),
          SectionTitle(tr('Çalışma araçları')),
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
              text: tr('50 soru, 60 dakika; sonuçta net ve konu konu analiz'),
              onTap: () => kollukKarmaSec(context, tr('Kolluk sınav provası'), kollukMevzuatKonulari, varsayilan: 50, dakikaSoruBasi: 1.2),
            ),
            FeatureTile(
              icon: Icons.local_fire_department_outlined,
              title: tr('Sık çıkan hap bilgiler'),
              text: tr('Sınavda en çok sorulan kısa bilgiler; çevir, öğren'),
              trailing: '${kollukMevzuatKonulari.fold(0, (a, t) => a + t.haps.where((h) => h.hot).length)}',
              onTap: () => _push(context, HapScreen(title: tr('Sık çıkan hap bilgiler'), haps: [for (final t in kollukMevzuatKonulari) ...t.haps.where((h) => h.hot)])),
            ),
            FeatureTile(
              icon: Icons.hourglass_bottom_rounded,
              title: tr('Süreler ve sayılar'),
              text: tr('Gözaltı, itiraz, ruhsat, disiplin… süre geçen bütün bilgiler'),
              trailing: '${kollukSureleri().length}',
              onTap: () => _push(context, const KollukSureScreen()),
            ),
            FeatureTile(
              icon: Icons.gavel_rounded,
              title: tr('Resmî metinler'),
              text: tr('Kanun ve yönetmeliklerin güncel hâli: mevzuat.gov.tr'),
              trailing: '${kollukKanunlari.length}',
              onTap: () => _push(context, const MevzuatScreen()),
            ),
          ]),
          SectionTitle(tr('Mevzuat güncelliği')),
          KollukGuncellik(),
          const SizedBox(height: 14),
          Text(tr('Bilgiler resmî metne dayanır; kesin işlem için bağlantıdaki güncel metne bakın. Netice Sınav resmî bir kurumla bağlantılı değildir.'),
              style: TextStyle(color: c.mute, fontSize: 12, height: 1.4)),
        ]),
      ),
    );
  }

  List<Widget> _sonuclar(BuildContext context, String sorgu) {
    final c = context.c;
    final qa = quickAnswer(sorgu, topics: kollukKonulari);
    final bulunan = [for (final e in runSearch(_index, sorgu, perKind: 8, limit: 8)) e.ref as Topic];
    return [
      const SizedBox(height: 12),
      if (qa != null)
        QuickAnswerCard(
          answer: qa,
          onTopic: () => _push(context, TopicScreen(topic: qa.topic)),
          onQuiz: () => kollukQuiz(context, qa.topic.title, validQuestions(qa.topic.questions)),
        ),
      if (bulunan.isNotEmpty) ...[
        SectionTitle(tr('Konular')),
        for (final t in bulunan) KollukKonuKarti(topic: t),
      ],
      if (qa == null && bulunan.isEmpty)
        Padding(
          padding: const EdgeInsets.all(16),
          child: Text(tr('"{0}" için rehberde sonuç yok. Başka bir sözcük dene.', [sorgu]), textAlign: TextAlign.center, style: TextStyle(color: c.sub)),
        ),
    ];
  }
}

/// "Polis Vazife ve Salahiyet Kanunu (2559)" → "2559" gibi kısa ad yoksa başlık.
String kisaKonu(Topic t) {
  final m = RegExp(r'\((\d{3,4})\)').firstMatch(t.title);
  if (m != null) return m.group(1)!;
  final ks = kanunlarOf(t.id);
  return ks.isNotEmpty ? ks.first.kisa : t.title;
}

class _Hero extends StatelessWidget {
  final KollukSayilar n;
  const _Hero({required this.n});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final son = MevzuatIzleme.instance.sonKontrol;
    Widget stat(String v, String l) => Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(color: Colors.white.withValues(alpha: .12), borderRadius: BorderRadius.circular(14)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
            Text(v, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 18)),
            Text(l, style: TextStyle(color: Colors.white.withValues(alpha: .85), fontSize: 12)),
          ]),
        );
    return SCard(
      gradient: heroGradient(c),
      art: 'kolluk',
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          const Icon(Icons.local_police_outlined, color: Colors.white, size: 34),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(tr('Kolluk rehberi'), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 20)),
              const SizedBox(height: 2),
              Text(tr('Sınava hazırlıkta da görevde de başvuru rehberi'), style: TextStyle(color: Colors.white.withValues(alpha: .88), height: 1.3)),
            ]),
          ),
        ]),
        const SizedBox(height: 10),
        Text(
          tr('Polis, jandarma, sahil güvenlik, bekçi, özel güvenlik, askerî personel, gümrük muhafaza ve infaz koruma için kollukla ilgili kanun, yönetmelik ve yönergeler madde madde.'),
          style: TextStyle(color: Colors.white.withValues(alpha: .88), height: 1.4, fontSize: 13.5),
        ),
        const SizedBox(height: 12),
        Wrap(spacing: 8, runSpacing: 8, children: [
          stat('${n.konu}', tr('mevzuat konusu')),
          stat(fmtInt(n.soru), tr('soru')),
          stat(fmtInt(n.hap), tr('hap bilgi')),
          stat('${kollukKanunlari.length}', tr('resmî metin')),
        ]),
        if (son != null) ...[
          const SizedBox(height: 10),
          Row(children: [
            const Icon(Icons.verified_rounded, color: Colors.white, size: 16),
            const SizedBox(width: 6),
            Expanded(child: Text(tr('Değişiklik kontrolü: {0} (her hafta)', [_tarih(son)]), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 12.5))),
          ]),
        ],
      ]),
    );
  }
}

class KollukRolKarti extends StatelessWidget {
  final KollukRol rol;
  const KollukRolKarti({super.key, required this.rol});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final konular = rol.tumKonular;
    final v = _ilerleme(context, konular);
    return SCard(
      key: const ValueKey('rol-karti'),
      onTap: () => _push(context, KollukRolScreen(rol: rol)),
      child: Row(children: [
        Ring(value: v, size: 64, stroke: 7, child: Text(_yuzde(v), style: TextStyle(fontWeight: FontWeight.w800, color: c.ink))),
        const SizedBox(width: 14),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Icon(rolSimge(rol.id), color: c.accInk, size: 20),
              const SizedBox(width: 6),
              Expanded(child: Text(rolAdi(rol.id), style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: c.ink))),
            ]),
            const SizedBox(height: 4),
            Text(rolAciklama(rol.id), style: TextStyle(color: c.sub, fontSize: 13, height: 1.35)),
            const SizedBox(height: 6),
            Text(tr('{0} konu · {1} aşama', [konular.length, rol.asamalar.length]),
                style: TextStyle(color: c.ink, fontWeight: FontWeight.w700, fontSize: 12.5)),
          ]),
        ),
        Icon(Icons.chevron_right_rounded, color: c.sub),
      ]),
    );
  }
}

class KollukDersTile extends StatelessWidget {
  final Subject s;
  const KollukDersTile({super.key, required this.s});

  @override
  Widget build(BuildContext context) {
    final soru = s.topics.fold(0, (a, t) => a + t.questions.length);
    final v = _ilerleme(context, s.topics);
    return FeatureTile(
      key: ValueKey('ders-${s.id}'),
      icon: dersSimge(s.id),
      tint: context.c.dark ? null : Color(s.color),
      title: dersKisaAdi(s),
      text: tr('{0} konu · {1} soru', [s.topics.length, fmtInt(soru)]),
      trailing: v > 0 ? _yuzde(v) : null,
      onTap: () => _push(context, KollukDersScreen(subject: s)),
    );
  }
}

class KollukGuncellik extends StatelessWidget {
  const KollukGuncellik({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final durum = MevzuatIzleme.instance.durum;
    final gerekli = [
      for (final t in kollukMevzuatKonulari)
        if (konuGuncellik(t.id, durum) case final g? when g.guncellenmeli) t,
    ];
    if (gerekli.isEmpty) {
      return SCard(
        color: c.emSoft,
        child: Row(children: [
          Icon(Icons.verified_rounded, color: c.dark ? Colors.white : c.em),
          const SizedBox(width: 12),
          Expanded(
            child: Text(tr('Konular resmî metinle karşılaştırıldı; yazıldıktan sonra değişen mevzuat yok. Değişiklikler her hafta denetlenir.'),
                style: TextStyle(color: c.ink, fontWeight: FontWeight.w600, height: 1.35)),
          ),
        ]),
      );
    }
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Text(tr('Bu konuların dayandığı mevzuat değişti; konu ve sorular gözden geçiriliyor. Resmî metne bakın.'), style: TextStyle(color: c.sub, height: 1.4)),
      const SizedBox(height: 8),
      for (final t in gerekli) KollukKonuKarti(topic: t),
    ]);
  }
}

// ---------------------------------------------------------------------------
// Konu kartı
// ---------------------------------------------------------------------------

/// Rehberde bir konu: başlık, dayanak, sayılar, ilerleme, güncellik ve
/// Anlatım / Hap / Soru çöz / Resmî metin düğmeleri.
class KollukKonuKarti extends StatelessWidget {
  final Topic topic;
  final String? etiket;
  const KollukKonuKarti({super.key, required this.topic, this.etiket});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final p = ProgressScope.of(context);
    final t = topic;
    final okundu = p.readTopics.contains(t.id);
    final oran = p.topicRate(t.id);
    final ks = kanunlarOf(t.id);
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: SCard(
        padding: const EdgeInsets.all(14),
        onTap: () => _push(context, TopicScreen(topic: t)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                if (etiket != null) ...[
                  Text(etiket!, style: TextStyle(color: c.accInk, fontWeight: FontWeight.w800, fontSize: 11.5, letterSpacing: .3)),
                  const SizedBox(height: 2),
                ],
                Text(t.title, style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15, color: c.ink, height: 1.3)),
                const SizedBox(height: 3),
                Text(
                  [
                    tr('{0} dk okuma', [t.minutes]),
                    tr('{0} soru', [t.questions.length]),
                    tr('{0} hap', [t.haps.length]),
                    if (oran != null) tr('Başarı {0}', [_yuzde(oran)]),
                  ].join(' · '),
                  style: TextStyle(color: c.sub, fontSize: 12.5),
                ),
              ]),
            ),
            if (okundu) ...[
              const SizedBox(width: 8),
              Pill(tr('Okundu'), icon: Icons.check_rounded, bg: c.btn, fg: Colors.white),
            ],
          ]),
          if (t.mustKnow.isNotEmpty) ...[
            const SizedBox(height: 8),
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Icon(Icons.push_pin_outlined, size: 16, color: c.accInk),
              const SizedBox(width: 6),
              Expanded(child: Text(t.mustKnow.first, style: TextStyle(color: c.ink, fontSize: 13, height: 1.35))),
            ]),
          ],
          const SizedBox(height: 8),
          KonuGuncellikSatiri(topicId: t.id),
          const SizedBox(height: 10),
          Wrap(spacing: 8, runSpacing: 8, children: [
            FilledButton.icon(
              style: FilledButton.styleFrom(minimumSize: const Size(48, 40), backgroundColor: c.btn, foregroundColor: Colors.white),
              onPressed: () => _push(context, TopicScreen(topic: t)),
              icon: const Icon(Icons.menu_book_outlined, size: 18),
              label: Text(tr('Anlatım')),
            ),
            if (t.haps.isNotEmpty)
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(minimumSize: const Size(48, 40)),
                onPressed: () => _push(context, HapScreen(title: t.title, haps: t.haps)),
                icon: const Icon(Icons.medication_outlined, size: 18),
                label: Text(tr('Hap')),
              ),
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(minimumSize: const Size(48, 40)),
              onPressed: () => kollukQuiz(context, t.title, validQuestions(t.questions)),
              icon: const Icon(Icons.quiz_outlined, size: 18),
              label: Text(tr('Soru çöz')),
            ),
            if (ks.isNotEmpty)
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(minimumSize: const Size(48, 40)),
                onPressed: () => ks.length == 1 ? openKanun(ks.first) : MevzuatScreen.open(context, topicId: t.id),
                icon: const Icon(Icons.gavel_rounded, size: 18),
                label: Text(tr('Resmî metin')),
              ),
          ]),
        ]),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Görevine göre yol
// ---------------------------------------------------------------------------

class KollukRolScreen extends StatelessWidget {
  final KollukRol rol;
  const KollukRolScreen({super.key, required this.rol});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final hepsi = rol.tumKonular;
    final v = _ilerleme(context, hepsi);
    final sonraki = hepsi.where((t) => !ProgressScope.of(context).readTopics.contains(t.id)).firstOrNull;
    return Scaffold(
      appBar: AppBar(title: FitText(rolAdi(rol.id), maxLines: 2), actions: [
        PdfButton(onPressed: () => PdfExport.topics(context, rolAdi(rol.id), hepsi, subtitle: rolAciklama(rol.id))),
      ]),
      body: PageBody(max: 900, children: [
        SCard(
          gradient: heroGradient(c),
          art: 'kolluk',
          child: Row(children: [
            Ring(
              value: v,
              size: 72,
              stroke: 8,
              color: Colors.white,
              track: Colors.white.withValues(alpha: .2),
              child: Text(_yuzde(v), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800)),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(rolAdi(rol.id), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 18)),
                const SizedBox(height: 4),
                Text(rolAciklama(rol.id), style: TextStyle(color: Colors.white.withValues(alpha: .88), height: 1.35)),
                const SizedBox(height: 6),
                Text(tr('{0} konu · {1} soru', [hepsi.length, fmtInt(hepsi.fold(0, (a, t) => a + t.questions.length))]),
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 13)),
              ]),
            ),
          ]),
        ),
        const SizedBox(height: 12),
        Wrap(spacing: 8, runSpacing: 8, children: [
          if (sonraki != null)
            FilledButton.icon(
              style: FilledButton.styleFrom(backgroundColor: c.btn, foregroundColor: Colors.white),
              onPressed: () => _push(context, TopicScreen(topic: sonraki)),
              icon: const Icon(Icons.play_arrow_rounded),
              label: Text(tr('Sıradaki konu: {0}', [kisaKonu(sonraki)])),
            ),
          OutlinedButton.icon(
            onPressed: () => kollukKarmaSec(context, tr('{0}: karma test', [rolAdi(rol.id)]), hepsi),
            icon: const Icon(Icons.shuffle_rounded),
            label: Text(tr('Bu yoldan test çöz')),
          ),
          OutlinedButton.icon(
            onPressed: () => kollukKarmaSec(context, tr('{0}: sınav provası', [rolAdi(rol.id)]), hepsi, varsayilan: 50, dakikaSoruBasi: 1.2),
            icon: const Icon(Icons.timer_outlined),
            label: Text(tr('50 soruluk prova')),
          ),
          OutlinedButton.icon(
            onPressed: () => _push(context, HapScreen(title: rolAdi(rol.id), haps: [for (final t in hepsi) ...t.haps])),
            icon: const Icon(Icons.medication_outlined),
            label: Text(tr('Hap kartları')),
          ),
          OutlinedButton.icon(
            onPressed: () => PdfExport.topics(context, rolAdi(rol.id), hepsi, subtitle: rolAciklama(rol.id)),
            icon: const Icon(Icons.picture_as_pdf_outlined),
            label: Text(tr('PDF olarak al / paylaş')),
          ),
        ]),
        if (rol.sinavlar.isNotEmpty) ...[
          const SizedBox(height: 10),
          Text(tr('Bu yol şu sınavlara uygundur: {0}', [rol.sinavlar.map((id) => Content.exam(id).name).join(', ')]),
              style: TextStyle(color: c.sub, fontSize: 12.5, height: 1.35)),
        ],
        const SizedBox(height: 14),
        Center(child: YolListeSecici(yol: ProgressScope.of(context).pathView, onChanged: ProgressScope.read(context).setPathView)),
        if (ProgressScope.of(context).pathView)
          Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 760), child: GorevYolu(rol: rol)))
        else
          for (final (i, (y, s)) in rol.asamalar.indexed) ...[
            SectionTitle('${i + 1}. ${yolAsamaAdi(rol, y, s)}'),
            for (final t in s.topics) KollukKonuKarti(topic: t),
          ],
      ]),
    );
  }
}

// ---------------------------------------------------------------------------
// Ders
// ---------------------------------------------------------------------------

class KollukDersScreen extends StatelessWidget {
  final Subject subject;
  const KollukDersScreen({super.key, required this.subject});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final s = subject;
    final soru = s.topics.fold(0, (a, t) => a + t.questions.length);
    final hap = s.topics.fold(0, (a, t) => a + t.haps.length);
    final v = _ilerleme(context, s.topics);
    return Scaffold(
      appBar: AppBar(title: FitText(dersKisaAdi(s), maxLines: 2), actions: [
        PdfButton(onPressed: () => PdfExport.topics(context, dersKisaAdi(s), s.topics, subtitle: s.name)),
      ]),
      body: PageBody(max: 900, children: [
        SCard(
          child: Row(children: [
            Ring(value: v, size: 64, stroke: 7, color: Color(s.color), child: Text(_yuzde(v), style: TextStyle(fontWeight: FontWeight.w800, color: c.ink))),
            const SizedBox(width: 14),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(s.name, style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: c.ink)),
                const SizedBox(height: 4),
                Text(tr('{0} konu · {1} soru · {2} hap bilgi', [s.topics.length, fmtInt(soru), fmtInt(hap)]), style: TextStyle(color: c.sub)),
              ]),
            ),
          ]),
        ),
        const SizedBox(height: 10),
        Wrap(spacing: 8, runSpacing: 8, children: [
          FilledButton.icon(
            style: FilledButton.styleFrom(backgroundColor: c.btn, foregroundColor: Colors.white),
            onPressed: () => kollukKarmaSec(context, dersKisaAdi(s), s.topics),
            icon: const Icon(Icons.shuffle_rounded),
            label: Text(tr('Bu bölümden test çöz')),
          ),
          OutlinedButton.icon(
            onPressed: () => _push(context, HapScreen(title: dersKisaAdi(s), haps: [for (final t in s.topics) ...t.haps])),
            icon: const Icon(Icons.medication_outlined),
            label: Text(tr('Hap kartları')),
          ),
          OutlinedButton.icon(
            key: const ValueKey('kders-pdf'),
            onPressed: () => PdfExport.topics(context, dersKisaAdi(s), s.topics, subtitle: s.name),
            icon: const Icon(Icons.picture_as_pdf_outlined),
            label: Text(tr('PDF olarak al / paylaş')),
          ),
        ]),
        const SizedBox(height: 14),
        for (final t in s.topics) KollukKonuKarti(topic: t),
      ]),
    );
  }
}

// ---------------------------------------------------------------------------
// Saha kartı
// ---------------------------------------------------------------------------

/// Saha kartının PDF'i: her bölümün başlığı, konusu, metni ve dayanağı.
List<LessonBlock> sahaKartiPdf(SahaKarti kart) => [
      LBox(BoxKind.bilgi, '', [LPara(tr('Kısa bilgi ve dayanak maddesi. Ayrıntı için konunun tamamını, kesin işlem için resmî metni açın.'))], const []),
      for (final (t, s) in kart.bolumler) ...[
        LHeading(s.heading, 2),
        LPara('*${t.title}*'),
        LPara(s.body),
        if (t.source?.trim().isNotEmpty ?? false) LBox(BoxKind.dayanak, '', [LPara(t.source!)], const []),
      ],
    ];

class SahaKartiScreen extends StatelessWidget {
  final SahaKarti kart;
  const SahaKartiScreen({super.key, required this.kart});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final bolumler = kart.bolumler;
    final konular = kart.konular;
    return Scaffold(
      appBar: AppBar(title: FitText(sahaAdi(kart.id), maxLines: 2), actions: [
        PdfButton(onPressed: () => PdfExport.document(context, sahaAdi(kart.id), sahaKartiPdf(kart))),
      ]),
      body: PageBody(max: 860, children: [
        SCard(
          color: c.emSoft,
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(sahaSimge(kart.id), color: c.dark ? Colors.white : c.em),
            const SizedBox(width: 12),
            Expanded(
              child: Text(tr('Kısa bilgi ve dayanak maddesi. Ayrıntı için konunun tamamını, kesin işlem için resmî metni açın.'),
                  style: TextStyle(color: c.ink, fontWeight: FontWeight.w600, height: 1.4)),
            ),
          ]),
        ),
        const SizedBox(height: 12),
        for (final (t, s) in bolumler)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: SCard(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(s.heading, style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: c.ink)),
                const SizedBox(height: 2),
                Text(t.title, style: TextStyle(color: c.accInk, fontWeight: FontWeight.w700, fontSize: 12.5)),
                const SizedBox(height: 8),
                SelectableText(s.body, style: TextStyle(color: c.ink, fontSize: 14.5, height: 1.5)),
                const SizedBox(height: 10),
                Wrap(spacing: 8, runSpacing: 8, children: [
                  TextButton.icon(
                    onPressed: () => _push(context, TopicScreen(topic: t)),
                    icon: const Icon(Icons.menu_book_outlined, size: 18),
                    label: Text(tr('Konunun tamamı')),
                  ),
                  if (kanunlarOf(t.id) case final ks when ks.isNotEmpty)
                    TextButton.icon(
                      onPressed: () => ks.length == 1 ? openKanun(ks.first) : MevzuatScreen.open(context, topicId: t.id),
                      icon: const Icon(Icons.gavel_rounded, size: 18),
                      label: Text(tr('Resmî metin')),
                    ),
                ]),
              ]),
            ),
          ),
        SectionTitle(tr('Kendini dene')),
        SCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(tr('Bu durumla ilgili konulardan soru çöz.'), style: TextStyle(color: c.sub)),
            const SizedBox(height: 10),
            FilledButton.icon(
              style: FilledButton.styleFrom(backgroundColor: c.btn, foregroundColor: Colors.white),
              onPressed: () => kollukKarmaSec(context, sahaAdi(kart.id), konular, varsayilan: 15),
              icon: const Icon(Icons.quiz_outlined),
              label: Text(tr('15 soru çöz')),
            ),
          ]),
        ),
      ]),
    );
  }
}

// ---------------------------------------------------------------------------
// Süreler ve sayılar
// ---------------------------------------------------------------------------

class KollukSureScreen extends StatefulWidget {
  const KollukSureScreen({super.key});

  @override
  State<KollukSureScreen> createState() => _KollukSureScreenState();
}

class _KollukSureScreenState extends State<KollukSureScreen> {
  final _q = TextEditingController();
  String ders = '';
  int goster = 150;
  late final List<SureBilgi> hepsi = kollukSureleri();

  @override
  void dispose() {
    _q.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final words = searchWords(_q.text);
    final liste = [
      for (final b in hepsi)
        if ((ders.isEmpty || Content.subjectOfTopic(b.topic.id)?.id == ders) &&
            (words.isEmpty || words.every(foldSearch('${b.baslik} ${b.metin} ${b.topic.title}').contains)))
          b,
    ];
    final gruplar = <Topic, List<SureBilgi>>{};
    for (final b in liste.take(goster)) {
      gruplar.putIfAbsent(b.topic, () => []).add(b);
    }
    return Scaffold(
      appBar: AppBar(title: FitText(tr('Süreler ve sayılar'), maxLines: 2), actions: [
        PdfButton(
          onPressed: () {
            final g = <Topic, List<SureBilgi>>{};
            for (final b in liste) {
              g.putIfAbsent(b.topic, () => []).add(b);
            }
            PdfExport.document(context, tr('Süreler ve sayılar'), [
              LPara(tr('Mevzuattaki süre, gün, ay ve yıl geçen bilgiler. Sınavda en çok karıştırılan yerler bunlardır.')),
              for (final e in g.entries) ...[
                LHeading(e.key.title, 2),
                LTable([tr('Konu'), tr('Bilgi')], [for (final b in e.value) [b.baslik.isEmpty ? '•' : '**${b.baslik}**', b.metin]]),
              ],
            ]);
          },
        ),
      ]),
      body: PageBody(max: 900, children: [
        Text(tr('Mevzuattaki süre, gün, ay ve yıl geçen bilgiler. Sınavda en çok karıştırılan yerler bunlardır.'), style: TextStyle(color: c.sub, height: 1.4)),
        const SizedBox(height: 10),
        TextField(
          controller: _q,
          onChanged: (_) => setState(() => goster = 150),
          decoration: InputDecoration(prefixIcon: const Icon(Icons.search_rounded), hintText: tr('Süre ara: gözaltı, itiraz, ruhsat…'), hintMaxLines: 8),
        ),
        const SizedBox(height: 10),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final (id, ad) in [('', tr('Tümü')), for (final s in kollukMevzuat) (s.id, dersKisaAdi(s))])
            ChoiceChip(
              label: Text(ad),
              selected: ders == id,
              showCheckmark: false,
              selectedColor: c.btn,
              backgroundColor: c.card,
              side: BorderSide(color: ders == id ? c.btn : c.line),
              labelStyle: TextStyle(fontWeight: FontWeight.w700, color: ders == id ? Colors.white : c.ink),
              onSelected: (_) => setState(() {
                ders = id;
                goster = 150;
              }),
            ),
        ]),
        const SizedBox(height: 8),
        Text(tr('{0} bilgi', [fmtInt(liste.length)]), style: TextStyle(color: c.mute, fontSize: 12.5)),
        if (liste.isEmpty)
          Padding(padding: const EdgeInsets.all(20), child: Text(tr('Sonuç yok.'), textAlign: TextAlign.center, style: TextStyle(color: c.sub))),
        for (final e in gruplar.entries) ...[
          SectionTitle(e.key.title, action: tr('Konu'), onAction: () => _push(context, TopicScreen(topic: e.key))),
          SCard(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            child: Column(children: [
              for (final (i, b) in e.value.indexed) ...[
                if (i > 0) Divider(height: 1, color: c.line),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Icon(b.baslik.isEmpty ? Icons.push_pin_outlined : Icons.hourglass_bottom_rounded, size: 18, color: c.accInk),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        if (b.baslik.isNotEmpty) Text(b.baslik, style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
                        Text(b.metin, style: TextStyle(color: b.baslik.isEmpty ? c.ink : c.sub, height: 1.4)),
                      ]),
                    ),
                  ]),
                ),
              ],
            ]),
          ),
        ],
        if (liste.length > goster)
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: OutlinedButton.icon(
              onPressed: () => setState(() => goster += 200),
              icon: const Icon(Icons.expand_more_rounded),
              label: Text(tr('Daha fazla göster ({0} bilgi kaldı)', [fmtInt(liste.length - goster)])),
            ),
          ),
      ]),
    );
  }
}
