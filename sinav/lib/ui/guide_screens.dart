import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/content.dart';
import '../core/open_sources.dart';
import '../core/models.dart';
import '../l10n/l10n.dart';
import 'scope.dart';
import 'theme.dart';
import 'widgets.dart';
import 'word_games_screen.dart';

// =============================================================================
// Kadro ve tercih rehberi (internetsiz; resmî bilgi için ÖSYM/YÖK/MEB bağlantıları)

/// Türkiye'nin 81 ili (tercih listesinde il seçimi için).
const iller = [
  'Adana', 'Adıyaman', 'Afyonkarahisar', 'Ağrı', 'Aksaray', 'Amasya', 'Ankara', 'Antalya', 'Ardahan', 'Artvin', 'Aydın', 'Balıkesir', 'Bartın',
  'Batman', 'Bayburt', 'Bilecik', 'Bingöl', 'Bitlis', 'Bolu', 'Burdur', 'Bursa', 'Çanakkale', 'Çankırı', 'Çorum', 'Denizli', 'Diyarbakır', 'Düzce',
  'Edirne', 'Elazığ', 'Erzincan', 'Erzurum', 'Eskişehir', 'Gaziantep', 'Giresun', 'Gümüşhane', 'Hakkâri', 'Hatay', 'Iğdır', 'Isparta', 'İstanbul',
  'İzmir', 'Kahramanmaraş', 'Karabük', 'Karaman', 'Kars', 'Kastamonu', 'Kayseri', 'Kilis', 'Kırıkkale', 'Kırklareli', 'Kırşehir', 'Kocaeli', 'Konya',
  'Kütahya', 'Malatya', 'Manisa', 'Mardin', 'Mersin', 'Muğla', 'Muş', 'Nevşehir', 'Niğde', 'Ordu', 'Osmaniye', 'Rize', 'Sakarya', 'Samsun', 'Şanlıurfa',
  'Siirt', 'Sinop', 'Şırnak', 'Sivas', 'Tekirdağ', 'Tokat', 'Trabzon', 'Tunceli', 'Uşak', 'Van', 'Yalova', 'Yozgat', 'Zonguldak',
];

class _PrefInfo {
  final int? max; // en fazla tercih (bilinmiyorsa null: kılavuza bakılır)
  final List<String> steps;
  final List<(String, String)> links;
  const _PrefInfo(this.max, this.steps, this.links);
}

_PrefInfo _info(Exam e) {
  const osym = ('ÖSYM', 'https://www.osym.gov.tr');
  const ais = ('ÖSYM AİS (tercih)', 'https://ais.osym.gov.tr');
  switch (e.group) {
    case 'Kamu':
      return const _PrefInfo(30, [
        'Tercih kılavuzu yayımlanınca kadroları, kontenjanları ve nitelik kodlarını incele.',
        'Puan türünü kontrol et: lisans P3, ön lisans P93, ortaöğretim P94; öğretmenlikte ÖABT puanı.',
        'Nitelik kodlarını tek tek oku (bölüm, sertifika, cinsiyet, yaş, sürücü belgesi...). Uymayan tercih boşa gider.',
        'Geçmiş dönemlerin en düşük ve en yüksek yerleşme puanlarına ÖSYM\'nin yerleştirme sonuç tablolarından bak.',
        'Listeyi karışık kur: birkaç hayal, çoğunluk hedef, sona güvenli kadrolar. İl ve kurum sırası tamamen senin önceliğin.',
        'Tercihini ÖSYM AİS\'ten yap ve onayla; son günü bekleme.',
      ], [osym, ais]);
    case 'Üniversite':
      return const _PrefInfo(24, [
        'Sonuçlarını ve başarı sıranı not et; tercihte sıralama, puandan daha güvenilirdir.',
        'YÖK Atlas\'ta bölümlerin geçmiş yıllardaki taban puan ve başarı sıralarına bak.',
        'Bölümün ders planını, kontenjanını, burs durumunu ve şehri karşılaştır.',
        'Listeyi karışık kur: hayal, hedef ve güvenli tercihler; en çok istediğin en üstte olsun.',
        'Tercihini ÖSYM AİS\'ten yap ve onayla.',
      ], [osym, ais, ('YÖK Atlas', 'https://yokatlas.yok.gov.tr')]);
    case 'Lise':
      return const _PrefInfo(5, [
        'Merkezi sınavla öğrenci alan okulların taban puan ve yüzdelik dilimlerine MEB\'in açıkladığı tablolardan bak.',
        'Okulun türünü (fen, Anadolu, sosyal bilimler...), yabancı dilini ve ulaşımı karşılaştır.',
        'Listeyi karışık kur; tercih ve yerleştirme kılavuzundaki kurallara göre okul müdürlüğünden onaylat.',
      ], [('MEB', 'https://www.meb.gov.tr')]);
    case 'Öğretmenlik':
      return const _PrefInfo(null, [
        'MEB-AGS ve ÖABT başvuru kılavuzunu oku: hangi alanın sınavına girebileceğin mezun olduğun programa göre belirlenir.',
        'Millî Eğitim Akademisi hazırlık eğitimine alınacak aday sayısı ve alan kontenjanları duyurulunca kendi alanını kontrol et.',
        'Sıralama AGS ve ÖABT sonuçlarına göre yapılır; iki oturuma da hazırlan, ağırlıkları güncel kılavuzdan doğrula.',
        'Geçmiş dönemin alan bazında en düşük puanlarına ÖSYM ve MEB duyurularından bak.',
        'Başvuru ve tercih tarihlerini takvime ekle; MEB duyurularını düzenli takip et.',
      ], [osym, ('MEB', 'https://www.meb.gov.tr')]);
    case 'Lisansüstü':
      return const _PrefInfo(null, [
        'Programların başvuru koşullarını ve istenen puan türünü (ALES sayısal, sözel, eşit ağırlık; DGS puanı) kontrol et.',
        'Geçmiş dönem taban puanlarına ÖSYM ya da üniversitenin duyurularından bak.',
        'Başvuru tarihlerini takvime ekle; belgelerini önceden hazırla.',
      ], [osym, ais]);
    default:
      return const _PrefInfo(null, [
        'Başvuru ya da tercih koşullarını resmî kılavuzdan oku.',
        'Geçmiş dönem puanlarını resmî kaynaktan karşılaştır.',
        'Tarihleri takvime ekle; son günü bekleme.',
      ], [osym]);
  }
}

/// Kadro ve tercih rehberi: sınava göre adımlar, resmî bağlantılar ve il il
/// "tercih listem" (cihazda saklanır).
class PreferenceGuideScreen extends StatelessWidget {
  const PreferenceGuideScreen({super.key});

  Future<void> _add(BuildContext context, {int? edit}) async {
    final p = ProgressScope.read(context);
    final old = edit == null ? const <String, String>{} : p.prefs[edit];
    final name = TextEditingController(text: old['kurum'] ?? '');
    final code = TextEditingController(text: old['kod'] ?? '');
    final note = TextEditingController(text: old['not'] ?? '');
    var il = old['il'] ?? '';
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, set) => AlertDialog(
          title: Text(edit == null ? tr('Tercih ekle') : tr('Tercihi düzenle')),
          content: SingleChildScrollView(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              TextField(controller: name, autofocus: true, decoration: InputDecoration(labelText: tr('Kurum, kadro ya da bölüm'))),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                initialValue: il.isEmpty ? null : il,
                isExpanded: true,
                decoration: InputDecoration(labelText: tr('İl')),
                items: [for (final x in iller) DropdownMenuItem(value: x, child: Text(x))],
                onChanged: (v) => set(() => il = v ?? ''),
              ),
              const SizedBox(height: 8),
              TextField(controller: code, decoration: InputDecoration(labelText: tr('Tercih kodu (isteğe bağlı)'))),
              const SizedBox(height: 8),
              TextField(controller: note, maxLines: 2, decoration: InputDecoration(labelText: tr('Not (taban puan, nitelik kodu...)'))),
            ]),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(tr('Vazgeç'))),
            FilledButton(onPressed: () => Navigator.pop(ctx, name.text.trim().isNotEmpty), child: Text(tr('Kaydet'))),
          ],
        ),
      ),
    );
    if (ok != true) return;
    final row = {'kurum': name.text.trim(), 'il': il, 'kod': code.text.trim(), 'not': note.text.trim()};
    final list = [...p.prefs];
    if (edit == null) {
      list.add(row);
    } else {
      list[edit] = row;
    }
    p.setPrefs(list);
  }

  void _share(BuildContext context) {
    final p = ProgressScope.read(context);
    final lines = [
      tr('Tercih listem · {0}', [p.exam.name]),
      for (var i = 0; i < p.prefs.length; i++)
        '${i + 1}. ${p.prefs[i]['kurum']}${(p.prefs[i]['il'] ?? '').isEmpty ? '' : ' · ${p.prefs[i]['il']}'}${(p.prefs[i]['kod'] ?? '').isEmpty ? '' : ' (${p.prefs[i]['kod']})'}',
    ];
    SharePlus.instance.share(ShareParams(text: lines.join('\n')));
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final p = ProgressScope.of(context);
    final info = _info(p.exam);
    final byCity = <String, int>{};
    for (final x in p.prefs) {
      final il = x['il'] ?? '';
      if (il.isNotEmpty) byCity[il] = (byCity[il] ?? 0) + 1;
    }
    final target = p.targetScores[p.activeExam];
    return Scaffold(
      appBar: AppBar(title: FitText(tr('Kadro ve tercih rehberi'), maxLines: 2)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: info.max != null && p.prefs.length >= info.max! ? null : () => _add(context),
        icon: const Icon(Icons.add_rounded),
        label: Text(tr('Tercih ekle')),
      ),
      body: PageBody(children: [
        SCard(
          gradient: heroGradient(c),
          art: 'guide',
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(p.exam.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 20)),
            const SizedBox(height: 4),
            Text(
              info.max == null ? tr('Tercih sayısı ve koşullar resmî kılavuzda yazar.') : tr('En fazla {0} tercih yapılabilir (kılavuzu yine de kontrol et).', [info.max]),
              style: TextStyle(color: Colors.white.withValues(alpha: .85)),
            ),
            if (target != null) Text(tr('Hedef puanın: {0}', [target]), style: TextStyle(color: Colors.white.withValues(alpha: .85))),
          ]),
        ),
        SectionTitle(tr('Adım adım')),
        for (var i = 0; i < info.steps.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              CircleAvatar(radius: 12, backgroundColor: c.em, child: Text('${i + 1}', style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w800))),
              const SizedBox(width: 10),
              Expanded(child: Text(tr(info.steps[i]), style: TextStyle(color: c.ink, height: 1.45))),
            ]),
          ),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final (name, url) in info.links)
            OutlinedButton.icon(
              onPressed: () => launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication),
              icon: const Icon(Icons.open_in_new_rounded, size: 18),
              label: Text(name),
            ),
        ]),
        const SizedBox(height: 6),
        Text(tr('Kadro ilanları, kontenjanlar ve taban puanlar her dönem değişir; doğru bilgi yalnız resmî kılavuzdadır.'),
            style: TextStyle(color: c.mute, fontSize: 12)),
        SectionTitle(tr('Tercih listem ({0})', [p.prefs.length]), action: p.prefs.isEmpty ? null : tr('Paylaş'), onAction: () => _share(context)),
        if (byCity.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Wrap(spacing: 6, runSpacing: 6, children: [
              for (final e in (byCity.entries.toList()..sort((a, b) => b.value.compareTo(a.value)))) Pill('${e.key} · ${e.value}', icon: Icons.place_outlined),
            ]),
          ),
        if (p.prefs.isEmpty)
          EmptyState(icon: Icons.map_outlined, title: tr('Listen boş'), text: tr('Kadro, bölüm ya da okulları il il ekle; sürükleyerek sırala. Liste yalnız bu cihazda durur.'))
        else
          ReorderableListView(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            buildDefaultDragHandles: true,
            onReorderItem: (a, b) {
              final list = [...p.prefs];
              final x = list.removeAt(a);
              list.insert(b, x);
              p.setPrefs(list);
            },
            children: [
              for (var i = 0; i < p.prefs.length; i++)
                Padding(
                  key: ValueKey('pref-$i-${p.prefs[i]['kurum']}'),
                  padding: const EdgeInsets.only(bottom: 6),
                  child: SCard(
                    onTap: () => _add(context, edit: i),
                    padding: const EdgeInsets.fromLTRB(14, 10, 40, 10),
                    child: Row(children: [
                      CircleAvatar(radius: 14, backgroundColor: c.accSoft, child: Text('${i + 1}', style: TextStyle(color: c.accInk, fontWeight: FontWeight.w800, fontSize: 12))),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text('${p.prefs[i]['kurum']}', style: TextStyle(fontWeight: FontWeight.w700, color: c.ink)),
                          Text(
                            [p.prefs[i]['il'], p.prefs[i]['kod'], p.prefs[i]['not']].where((x) => (x ?? '').isNotEmpty).join(' · '),
                            style: TextStyle(color: c.sub, fontSize: 12.5),
                          ),
                        ]),
                      ),
                      IconButton(
                        tooltip: tr('Sil'),
                        onPressed: () => p.setPrefs([...p.prefs]..removeAt(i)),
                        icon: Icon(Icons.close_rounded, color: c.mute, size: 20),
                      ),
                    ]),
                  ),
                ),
            ],
          ),
        const SizedBox(height: 80),
      ]),
    );
  }
}

// =============================================================================
// Kısa anlatımlar ("Sınavda çıkar" serisi, 60 saniyelik kartlar)

/// Konu konu kısa anlatım: kart kart "Sınavda çıkar" bilgileri belirir ve
/// sesli okunur; bitince sonraki konuya geçer (yukarı kaydırarak da geçilir).
class ShortLessonsScreen extends StatefulWidget {
  const ShortLessonsScreen({super.key});
  @override
  State<ShortLessonsScreen> createState() => _ShortLessonsScreenState();
}

class _ShortLessonsScreenState extends State<ShortLessonsScreen> {
  final page = PageController();
  int index = 0;
  int shown = 0; // görünen madde sayısı
  bool playing = true;
  bool voice = true;
  int _run = 0;

  List<Topic> get topics => Content.topicsOf(ProgressScope.read(context).activeExam).where((t) => t.mustKnow.isNotEmpty || t.haps.isNotEmpty).toList();

  List<String> _items(Topic t) => [...t.mustKnow.take(4), if (t.haps.isNotEmpty) '${t.haps.first.front} → ${t.haps.first.back}'];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _play());
  }

  @override
  void dispose() {
    _run++;
    Speaker.stop();
    page.dispose();
    super.dispose();
  }

  Future<void> _play() async {
    final run = ++_run;
    final list = topics;
    if (list.isEmpty || !mounted) return;
    final t = list[index];
    final items = _items(t);
    final rate = ProgressScope.read(context).ttsRate;
    if (voice) await Speaker.say(t.title, rate, lang: 'tr-TR', wait: true);
    for (var i = shown; i < items.length; i++) {
      if (run != _run || !mounted || !playing) return;
      setState(() => shown = i + 1);
      if (voice) {
        await Speaker.say(items[i], rate, lang: 'tr-TR', wait: true);
      } else {
        await Future<void>.delayed(Duration(milliseconds: 1500 + items[i].length * 45));
      }
    }
    if (run != _run || !mounted || !playing) return;
    await Future<void>.delayed(const Duration(milliseconds: 900));
    if (run != _run || !mounted || !playing) return;
    if (index < list.length - 1) page.nextPage(duration: const Duration(milliseconds: 450), curve: Curves.easeOutCubic);
  }

  void _toggle() {
    setState(() => playing = !playing);
    if (playing) {
      _play();
    } else {
      _run++;
      Speaker.stop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final list = topics;
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        title: FitText(tr('Kısa anlatımlar'), style: const TextStyle(color: Colors.white), maxLines: 2),
        actions: [
          IconButton(
            tooltip: voice ? tr('Sesi kapat') : tr('Sesi aç'),
            onPressed: () {
              setState(() => voice = !voice);
              if (!voice) Speaker.stop();
            },
            icon: Icon(voice ? Icons.volume_up_rounded : Icons.volume_off_rounded, color: Colors.white),
          ),
        ],
      ),
      extendBodyBehindAppBar: true,
      body: list.isEmpty
          ? Center(child: Text(tr('Bu sınav için kısa anlatım henüz yok.'), style: const TextStyle(color: Colors.white)))
          : PageView.builder(
              controller: page,
              scrollDirection: Axis.vertical,
              itemCount: list.length,
              onPageChanged: (i) {
                _run++;
                Speaker.stop();
                setState(() {
                  index = i;
                  shown = 0;
                });
                if (playing) _play();
              },
              itemBuilder: (context, i) => _LessonCard(
                topic: list[i],
                items: _items(list[i]),
                shown: i == index ? shown : 0,
                n: i + 1,
                total: list.length,
                playing: playing,
                onToggle: _toggle,
              ),
            ),
    );
  }
}

class _LessonCard extends StatelessWidget {
  final Topic topic;
  final List<String> items;
  final int shown, n, total;
  final bool playing;
  final VoidCallback onToggle;
  const _LessonCard({required this.topic, required this.items, required this.shown, required this.n, required this.total, required this.playing, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    final subject = Content.subjectOfTopic(topic.id);
    final col = Color(subject?.color ?? 0xFFE8467C);
    final dark = Color.lerp(col, Colors.black, .55)!;
    return GestureDetector(
      onTap: onToggle,
      child: Container(
        decoration: BoxDecoration(gradient: LinearGradient(colors: [dark, const Color(0xFF0B1026)], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    for (var k = 0; k < items.length; k++)
                      Expanded(
                        child: Container(
                          height: 3,
                          margin: const EdgeInsets.symmetric(horizontal: 2),
                          decoration: BoxDecoration(color: Colors.white.withValues(alpha: k < shown ? .95 : .25), borderRadius: BorderRadius.circular(2)),
                        ),
                      ),
                  ]),
                  const SizedBox(height: 18),
                  Text('${subject?.name ?? ''} · $n/$total', style: TextStyle(color: Colors.white.withValues(alpha: .7), fontWeight: FontWeight.w700)),
                  const SizedBox(height: 6),
                  Text(topic.title, style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w800, height: 1.15)),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(color: const Color(0xFF059669), borderRadius: BorderRadius.circular(20)),
                    child: Text(tr('SINAVDA ÇIKAR'), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 12, letterSpacing: 1.5)),
                  ),
                  const SizedBox(height: 18),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        for (var k = 0; k < items.length; k++)
                          AnimatedOpacity(
                            duration: const Duration(milliseconds: 450),
                            opacity: k < shown ? 1 : 0,
                            child: AnimatedSlide(
                              duration: const Duration(milliseconds: 450),
                              offset: k < shown ? Offset.zero : const Offset(0, .2),
                              child: Padding(
                                padding: const EdgeInsets.only(bottom: 14),
                                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 3),
                                    child: Icon(k == items.length - 1 && topic.haps.isNotEmpty ? Icons.lightbulb_rounded : Icons.check_circle_rounded, color: const Color(0xFF34D399), size: 22),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(child: Text(items[k], style: const TextStyle(color: Colors.white, fontSize: 19, height: 1.4, fontWeight: FontWeight.w600))),
                                ]),
                              ),
                            ),
                          ),
                      ]),
                    ),
                  ),
                  Row(children: [
                    Icon(playing ? Icons.pause_circle_filled_rounded : Icons.play_circle_fill_rounded, color: Colors.white, size: 40),
                    const SizedBox(width: 10),
                    Expanded(child: Text(tr('Dokun: durdur / sürdür · yukarı kaydır: sonraki konu'), style: TextStyle(color: Colors.white.withValues(alpha: .6), fontSize: 12.5))),
                    IconButton(
                      tooltip: tr('Paylaş'),
                      onPressed: () => SharePlus.instance.share(ShareParams(text: '${topic.title} · ${tr('Sınavda çıkar')}\n\n${items.map((x) => '✓ $x').join('\n')}\n\nNetice Sınav')),
                      icon: const Icon(Icons.ios_share_rounded, color: Colors.white),
                    ),
                  ]),
                ]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// Sorularımız nasıl hazırlanır + resmî çıkmış sorular (bağlantı)

/// "Sorularımız nasıl hazırlanır": içerik ilkeleri ve denetimler (dürüst özet).
class QuestionMethodScreen extends StatelessWidget {
  const QuestionMethodScreen({super.key});

  static List<(IconData, String, String)> get items => [
        (Icons.edit_note_rounded, tr('Özgün sorular'),
            tr('Uygulamadaki sorular bizim yazdığımız özgün sorulardır. ÖSYM ya da MEB sorularını kopyalamayız; resmî çıkmış sorulara bağlantı veririz.')),
        (Icons.account_balance_outlined, tr('Güncel program ve resmî mevzuat'),
            tr('Sorular güncel öğretim programları ve sınav içerikleri esas alınarak yazılır; hukuk ve vatandaşlık sorularında resmî mevzuat (mevzuat.gov.tr) temel alınır.')),
        (Icons.menu_book_outlined, tr('Her soruda dayanak'),
            tr('Açıklamanın altında sorunun dayanağı yazar: kanun maddesi (ör. Anayasa m. 104), yönetmelik, kılavuz ya da öğretim programı. Kanun dayanaklarına dokununca resmî metin açılır.')),
        (Icons.calculate_outlined, tr('Hesaplanarak doğrulanan sayısal sorular'),
            tr('Sayısal soruların bir kısmı program tarafından üretilir; doğru cevap ve şıklar hesaplanarak doğrulanır.')),
        (Icons.fact_check_outlined, tr('Otomatik denetimler'),
            tr('Her soru yayımlanmadan önce program tarafından denetlenir: tam 5 şık, tek doğru cevap, açıklamanın doğru şıkla uyumu ve tekrar eden soru olmaması.')),
        (Icons.update_rounded, tr('Mevzuat takibi'),
            tr('Dayandığımız kanunlar haftalık olarak izlenir. Mevzuat değişince etkilenen sorular uygulamadan kaldırılır ve güncellenir.')),
        (Icons.flag_outlined, tr('Senin katkın'),
            tr('Bir hata görürsen sorunun altındaki "Hata bildir" düğmesine dokun. Bildirimin e-postayla bize ulaşır; inceleyip soruyu düzeltir ya da kaldırırız.')),
      ];

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Scaffold(
      appBar: AppBar(title: FitText(tr('Sorularımız nasıl hazırlanır'), maxLines: 2)),
      body: PageBody(max: 1080, children: [
        TileGrid(phone: 1, wide: 3, minTile: 260, children: [
          for (final (icon, title, text) in items)
            FeatureTile(icon: icon, tint: c.em, title: title, text: text, textLines: 8),
        ]),
        const SizedBox(height: 6),
        const OfficialPapersCard(),
        const SizedBox(height: 10),
        Center(
          child: TextButton.icon(
            onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const OpenSourcesScreen())),
            icon: const Icon(Icons.copyright_outlined),
            label: Text(tr('Açık kaynaklar ve lisanslar')),
          ),
        ),
        const SizedBox(height: 6),
        Text(tr('Soru ve önerilerin için: info@neticeoptik.com'), textAlign: TextAlign.center, style: TextStyle(color: c.mute, fontSize: 12.5)),
        const SizedBox(height: 40),
      ]),
    );
  }
}

/// Açık lisanslı soru kaynakları: ad, sahibi, lisans, nerede kullanıldığı ve
/// yapılan uyarlama (lisansların istediği atıf).
class OpenSourcesScreen extends StatelessWidget {
  const OpenSourcesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    Widget link(String label, String url) => TextButton.icon(
          onPressed: () => launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication),
          icon: const Icon(Icons.open_in_new_rounded, size: 18),
          label: Text(label),
        );
    return Scaffold(
      appBar: AppBar(title: FitText(tr('Açık kaynaklar ve lisanslar'), maxLines: 2)),
      body: PageBody(max: 920, children: [
        Text(
            tr('Netice Sınav\'daki soruların 158.000\'i aşkını bizim yazdığımız özgün sorulardır. Soru sayısını artırmak için ticari kullanıma izin veren açık lisanslı kaynaklardan 108.300\'ü aşkın soru eklendi. Bu sorularda dayanak satırında kaynak ve lisans yazar.'),
            style: TextStyle(color: c.sub, height: 1.45)),
        const SizedBox(height: 14),
        for (final s in openSources)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: SCard(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(s.name, style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: c.ink)),
                const SizedBox(height: 2),
                Text('${s.owner} · ${s.license}', style: TextStyle(color: c.em, fontWeight: FontWeight.w700, fontSize: 13)),
                const SizedBox(height: 8),
                Text(tr(s.used), style: TextStyle(color: c.ink)),
                const SizedBox(height: 6),
                Text(tr(s.changes), style: TextStyle(color: c.sub, fontSize: 13)),
                Wrap(spacing: 4, children: [link(tr('Kaynak'), s.url), link(tr('Lisans'), s.licenseUrl)]),
              ]),
            ),
          ),
        const SizedBox(height: 30),
      ]),
    );
  }
}

/// Resmî çıkmış soru bağlantısı: sınavı yapan kurumun soru kitapçıklarını
/// listelediği sayfa ve bu bağlantının ilgili olduğu sınavlar.
class OfficialPaperLink {
  final String org;
  final String title;
  final String sub;
  final String url;
  final bool Function(String examId) matches;
  const OfficialPaperLink(this.org, this.title, this.sub, this.url, this.matches);
}

/// "Resmî çıkmış sorular": her sınav için kurumun soru kitapçığı sayfasına
/// doğrudan bağlantı (ana sayfaya değil). Çıkmış sorular ÖSYM ve MEB
/// tarafından yayımlanır; uygulamaya kopyalanmaz.
class OfficialPapersCard extends StatelessWidget {
  const OfficialPapersCard({super.key});

  /// ÖSYM'nin "Sınav Soru ve Cevapları" sayfaları (SinavGrubu/Menu) ve
  /// MEB ÖDSGM'nin kitapçık duyuruları. Adresler Aralık 2026'da denetlendi.
  static List<OfficialPaperLink> get links {
    final kitapcik = tr('Temel soru kitapçıkları ve cevap anahtarları');
    return [
      OfficialPaperLink('ÖSYM', 'KPSS', tr('Lisans, ön lisans, ortaöğretim, A grubu ve ÖABT kitapçıkları'),
          'https://www.osym.gov.tr/SinavGrubu/Menu/344', (e) => e.startsWith('kpss_') && e != 'kpss_oabt'),
      OfficialPaperLink('ÖSYM', 'MEB-AGS', tr('AGS ve ÖABT kitapçıkları, örnek sorular'),
          'https://www.osym.gov.tr/SinavGrubu/Menu/1145', (e) => e == 'kpss_oabt'),
      OfficialPaperLink('ÖSYM', 'YKS (TYT, AYT, YDT)', kitapcik,
          'https://www.osym.gov.tr/SinavGrubu/Menu/323', (e) => e.startsWith('yks_') || e.startsWith('ydt_')),
      OfficialPaperLink('ÖSYM', 'ALES', kitapcik, 'https://www.osym.gov.tr/SinavGrubu/Menu/374', (e) => e == 'ales'),
      OfficialPaperLink('ÖSYM', 'DGS', kitapcik, 'https://www.osym.gov.tr/SinavGrubu/Menu/770', (e) => e == 'dgs'),
      OfficialPaperLink('ÖSYM', 'YDS', kitapcik, 'https://www.osym.gov.tr/SinavGrubu/Menu/848', (e) => e == 'yds' || e.startsWith('yds_')),
      OfficialPaperLink('ÖSYM', 'YÖKDİL', kitapcik, 'https://www.osym.gov.tr/SinavGrubu/Menu/530', (e) => e.startsWith('yokdil')),
      OfficialPaperLink('ÖSYM', 'EKPSS', kitapcik, 'https://www.osym.gov.tr/SinavGrubu/Index/4', (e) => e == 'ekpss'),
      OfficialPaperLink('ÖSYM', 'HMGS', kitapcik, 'https://www.osym.gov.tr/SinavGrubu/Index/19', (e) => e == 'hmgs'),
      OfficialPaperLink('ÖSYM', 'TUS', kitapcik, 'https://www.osym.gov.tr/SinavGrubu/Index/6', (e) => e == 'tus'),
      OfficialPaperLink('ÖSYM', 'DUS', kitapcik, 'https://www.osym.gov.tr/SinavGrubu/Index/9', (e) => e == 'dus'),
      OfficialPaperLink('ÖSYM', tr('MSÜ (askerî öğrenci)'), tr('2025 temel soru kitapçığı ve cevap anahtarı'),
          'https://osym.gov.tr/2025msu-sinavi-temel-soru-kitapcigi-ve-cevap-anahtari-yayimlandi', _msu),
      OfficialPaperLink('ÖSYM', tr('Polis meslek yüksekokulu 2012'), tr('Soru kitapçığı ve cevap anahtarı'),
          'https://www.osym.gov.tr/TR,591/2012-polis-akademisi-polis-meslek-yuksekokullari-ogrenci-adayligi-sinavi-2012-pmyo-soru-kitapcigi-ile-cevap-anahtarinin-yayimlanmasi-09072012.html', _polis),
      OfficialPaperLink('ÖSYM', tr('Polis meslek yüksekokulu 2011'), tr('Soru kitapçığı ve cevap anahtarı'),
          'https://www.osym.gov.tr/TR,6066/2011-pmyo-soru-kitapcigi-ve-cevap-anahtarinin-yayimlanmasi-11072011.html', _polis),
      OfficialPaperLink('MEB', 'LGS', tr('Son LGS soru kitapçıkları ve cevap anahtarları'),
          'https://odsgm.meb.gov.tr/www/lgs-kapsamindaki-merkezi-sinavin-soru-kitapciklari-ve-cevap-anahtarlari-yayimlandi/icerik/1678',
          (e) => e == 'lgs'),
      OfficialPaperLink('MEB', tr('Ehliyet (e-sınav)'), tr('MEB e-sınav örnek soruları ve deneme uygulaması'),
          'https://odsgm.meb.gov.tr/www/motorlu-tasit-surucu-kursiyerlerine-yonelik-hazirlanan-e-sinav-ornek-sorulari-ve-deneme-uygulamasi-erisime-acildi/icerik/1547/tr',
          (e) => e == 'ehliyet'),
      OfficialPaperLink('MEB', tr('MEBİ platformu'), tr('MEB\'in ücretsiz bireysel öğrenme platformu'), 'https://mebi.eba.gov.tr/',
          (e) => e == 'lgs' || e.startsWith('yks_')),
    ];
  }

  static bool _msu(String e) => const {'guv_msu', 'guv_amyo'}.contains(e);
  static bool _polis(String e) => const {'guv_polis_okullari', 'guv_polis_akademisi'}.contains(e);

  /// Bağlantıyı tarayıcıda açar; açılamazsa adresi gösterip kopyalatır.
  static Future<void> open(BuildContext context, String url) async {
    final uri = Uri.parse(url);
    var ok = false;
    try {
      ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {}
    if (!ok) {
      try {
        ok = await launchUrl(uri);
      } catch (_) {}
    }
    if (ok || !context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text('${tr('Bağlantı açılamadı.')} $url'),
      action: SnackBarAction(label: tr('Kopyala'), onPressed: () => Clipboard.setData(ClipboardData(text: url))),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final mine = ProgressScope.of(context).exams;
    final all = links;
    final forMe = [for (final l in all) if (mine.any(l.matches)) l];
    Widget tile(OfficialPaperLink l) => ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Container(
            width: 46,
            padding: const EdgeInsets.symmetric(vertical: 4),
            alignment: Alignment.center,
            decoration: BoxDecoration(color: c.accSoft, borderRadius: BorderRadius.circular(8)),
            child: Text(l.org, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: c.accInk)),
          ),
          title: Text(l.title, style: TextStyle(fontWeight: FontWeight.w700, color: c.ink)),
          subtitle: Text(l.sub, style: TextStyle(color: c.sub, fontSize: 12.5)),
          trailing: Icon(Icons.open_in_new_rounded, size: 20, color: c.accInk),
          onTap: () => open(context, l.url),
        );
    Widget head(String t) => Padding(
          padding: const EdgeInsets.only(top: 12, bottom: 2),
          child: Text(t, style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13, color: c.mute, letterSpacing: .4)),
        );
    return SCard(
      padding: const EdgeInsets.all(14),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Icon(Icons.history_edu_rounded, color: c.accInk),
          const SizedBox(width: 10),
          Expanded(child: Text(tr('Resmî çıkmış sorular'), style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: c.ink))),
        ]),
        const SizedBox(height: 6),
        Text(
          tr('Resmî çıkmış sorular ÖSYM ve MEB tarafından yayımlanır. Biz onları kopyalamayız; aşağıdaki bağlantılar resmî sitede açılır.'),
          style: TextStyle(color: c.sub, height: 1.45),
        ),
        if (forMe.isNotEmpty) ...[
          head(tr('Senin sınavların')),
          for (final l in forMe) tile(l),
        ],
        head('ÖSYM'),
        for (final l in all.where((l) => l.org == 'ÖSYM' && !forMe.contains(l))) tile(l),
        head('MEB'),
        for (final l in all.where((l) => l.org == 'MEB' && !forMe.contains(l))) tile(l),
        const SizedBox(height: 8),
        Text(
          tr('ÖSYM soruların %10\'unu herkese açık yayımlar. Sınava girdiysen tamamını sınav günü başlayarak 10 gün boyunca ÖSYM AİS\'ten görebilirsin.'),
          style: TextStyle(color: c.sub, fontSize: 12.5, height: 1.4),
        ),
        TextButton.icon(
          onPressed: () => open(context, 'https://ais.osym.gov.tr/'),
          icon: const Icon(Icons.open_in_new_rounded, size: 18),
          label: const Text('ÖSYM AİS'),
        ),
      ]),
    );
  }
}

/// Profilden açılan "Resmî çıkmış sorular" sayfası.
class OfficialPapersScreen extends StatelessWidget {
  const OfficialPapersScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: FitText(tr('Resmî çıkmış sorular'), maxLines: 2)),
        body: const PageBody(children: [OfficialPapersCard()]),
      );
}
