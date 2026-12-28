import 'package:material_ui/material_ui.dart';

import '../core/flavor.dart';
import '../core/font_downloads.dart';
import '../core/fonts.dart';

import '../core/content.dart';
import '../core/mevzuat.dart';
import '../core/models.dart';
import '../core/progress.dart';
import '../core/vocab.dart';
import 'ai_screens.dart';
import 'solve_screen.dart';
import 'calendar_screen.dart';
import 'font_library_screen.dart' show openFontLibrary;
import 'community_screens.dart';
import 'guide_screens.dart';
import 'mevzuat_screen.dart';
import 'collection_screen.dart';
import 'pro_kilit.dart';
import 'quiz_screen.dart';
import '../core/pro_sinir.dart';
import 'score_screen.dart';
import 'splash_screen.dart';
import 'scope.dart';
import 'kolluk_rehber_screen.dart';
import 'netice_kolluk_screen.dart';
import 'security_screen.dart';
import 'share_card.dart';
import 'soru_sayisi.dart';
import 'theme.dart';
import 'widgets.dart';
import 'yazi_ayari.dart';
import 'word_games_screen.dart';
import '../l10n/l10n.dart';

/// "Benim sınavım": yalnız yanlış yaptığın ve zayıf olduğun konulardan deneme;
/// soru sayısını kullanıcı seçer (varsayılan 20). [max] verilmezse havuzun tamamı.
List<Question> myExamQuestions(BuildContext context, {int? max}) {
  final p = ProgressScope.read(context);
  final out = <Question>[];
  for (final id in p.wrongBook.keys) {
    final q = Content.question(id);
    final t = Content.topicOfQuestion(id);
    if (q != null && t != null && MevzuatService.instance.isValid(q) && Content.topicsOf(p.activeExam).contains(t)) out.add(q);
  }
  for (final t in p.weakTopics(p.activeExam)) {
    for (final q in validQuestions(t.questions)) {
      if (!out.contains(q)) out.add(q);
    }
  }
  out.shuffle();
  return max == null ? out : out.take(max).toList();
}

Future<void> openMyExam(BuildContext context) async {
  final havuz = myExamQuestions(context);
  if (havuz.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(tr('Önce birkaç test çöz; yanlış yaptığın konulardan sana özel deneme hazırlayalım.'))));
    return;
  }
  final n = await soruSayisiSor(context, title: tr('Benim sınavım'), enFazla: havuz.length, varsayilan: 20, dakikaSoruBasi: 1.25);
  if (n == null || !context.mounted) return;
  final izin = await proSoruIzni(context, n);
  if (izin == 0 || !context.mounted) return;
  final qs = havuz.take(izin).toList();
  Navigator.of(context).push(MaterialPageRoute(
    builder: (_) => QuizScreen(title: tr('Benim sınavım'), examId: ProgressScope.read(context).activeExam, questions: qs, mode: QuizMode.exam, timeLimit: qs.length * 75, onResult: (r) => ProSinir.instance.kullan(Kota.soru, r.correct + r.wrong)),
  ));
}

/// Araçlar: puan hesaplama, cevap kontrolü, sınav takvimi, konu haritası, hap
/// koleksiyonu, kelime oyunları, benim sınavım, haftalık özet, okuma ve ses.
class ToolsScreen extends StatelessWidget {
  const ToolsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    void push(Widget w) => Navigator.of(context).push(MaterialPageRoute(builder: (_) => w));
    final lang = Vocab.forExam(p.activeExam);
    final items = <(IconData, String, String, VoidCallback)>[
      (Icons.diversity_3_rounded, tr('Topluluk'), tr('Lig, Türkiye geneli deneme, gruplar'), () => push(const CommunityScreen())),
      (Icons.local_police_rounded, tr('Netice Kolluk'), tr('Kolluk mevzuatı, ders anlatımı, hap bilgi, soru bankası, sözlük'), () => push(const NeticeKollukScreen())),
      (Icons.shield_outlined, tr('Güvenlik ve Askerî'), tr('Fiziki yeterlilik, mülakat, nöbet modu, terfi takvimi'), () => push(const SecurityScreen())),
      (Icons.local_police_outlined, tr('Kolluk rehberi'), tr('Görevine göre mevzuat, saha kartları, süreler, resmî metin'), () => push(const KollukRehberiScreen())),
      (Icons.gavel_rounded, tr('Güncel mevzuat'), tr('Kanunların resmî metni: mevzuat.gov.tr'), () => push(const MevzuatScreen())),
      (Icons.slow_motion_video_rounded, tr('Kısa anlatımlar'), tr('60 saniyede "Sınavda çıkar" kartları'), () => push(const ShortLessonsScreen())),
      (Icons.map_outlined, tr('Kadro ve tercih rehberi'), tr('Tercih adımları, il il tercih listem'), () => push(const PreferenceGuideScreen())),
      (Icons.route_rounded, tr('Çözüm defteri'), tr('Adım adım çözüm yolları ve hata türlerin'), () => push(const SolutionBookScreen())),
      (Icons.document_scanner_outlined, tr('Fotoğraftan soru'), tr('Çözemediğin soruyu çek, adım adım öğren'), () => push(const PhotoSolveScreen())),
      (Icons.auto_awesome_rounded, tr('Haftalık plan'), tr('Zayıf konularına göre 7 günlük plan'), () => push(const WeeklyPlanScreen())),
      (Icons.calculate_outlined, tr('Puan hesaplama'), tr('Netlerini yaz, tahmini puanını gör'), () => push(const ScoreScreen())),
      (Icons.fact_check_outlined, tr('Cevap kontrolü'), tr('Sınav sonrası anahtarla karşılaştır'), () => push(const ScoreScreen(tab: 1))),
      (Icons.event_note_outlined, tr('Sınav takvimi'), tr('Sınav, başvuru ve hatırlatıcılar'), () => push(const CalendarScreen())),
      (Icons.person_search_outlined, tr('Benim sınavım'), tr('Yalnız yanlış yaptığın konulardan; soru sayısını sen seç'), () => openMyExam(context)),
      (Icons.hexagon_outlined, tr('Konu haritası'), tr('Konuları tek tek fethet'), () => push(const ConquerScreen())),
      (Icons.collections_bookmark_outlined, tr('Hap koleksiyonu'), tr('Kartları topla, parlakları bul'), () => push(const CollectionScreen())),
      if (lang) (Icons.spellcheck_rounded, tr('Kelime oyunları'), tr('Eşleştir, hızlı seçim, okunuş'), () => push(const WordGamesScreen())),
      (Icons.family_restroom_outlined, tr('Haftalık özet'), tr('Veline ya da öğretmenine gönder'), () => ShareCardScreen.open(context, ShareKind.weekly)),
      (Icons.local_fire_department_outlined, tr('Seri kartı'), tr('Serini hikâyende paylaş'), () => ShareCardScreen.open(context, ShareKind.streak)),
      (Icons.text_fields_rounded, tr('Okuma ve ses'), tr('Yazı tipi, satır aralığı, okuma hızı'), () => push(const ReadingSettingsScreen())),
      if (!lang) (Icons.spellcheck_rounded, tr('Kelime oyunları'), tr('Dil sınavları için akademik kelimeler'), () => push(const WordGamesScreen())),
    ];
    return Scaffold(
      appBar: AppBar(title: FitText(tr('Araçlar'), maxLines: 2)),
      body: PageBody(max: 980, children: [
        LayoutBuilder(builder: (context, box) {
          final cols = box.maxWidth > 700 ? 3 : 2;
          final w = (box.maxWidth - (cols - 1) * 10) / cols;
          return Wrap(spacing: 10, runSpacing: 10, children: [
            for (final it in items) SizedBox(width: w, child: _ToolCard(icon: it.$1, title: it.$2, text: it.$3, onTap: it.$4)),
          ]);
        }),
      ]),
    );
  }
}

class _ToolCard extends StatelessWidget {
  final IconData icon;
  final String title, text;
  final VoidCallback onTap;
  const _ToolCard({required this.icon, required this.title, required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return SCard(
      onTap: onTap,
      padding: const EdgeInsets.all(14),
      child: ConstrainedBox(
        // En az 116 yükseklik; uzun açıklamada kart uzar, yazı kesilmez.
        constraints: const BoxConstraints(minHeight: 116),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(color: c.accSoft, borderRadius: BorderRadius.circular(13)),
            child: Icon(icon, color: c.accInk),
          ),
          const SizedBox(height: 10),
          FitText(title, maxLines: 2, minScale: 0.75, style: TextStyle(fontWeight: FontWeight.w800, color: c.ink, fontSize: 15)),
          const SizedBox(height: 2),
          Text(text, style: TextStyle(color: c.sub, fontSize: 12.5, height: 1.3)),
        ]),
      ),
    );
  }
}

/// Okuma ve ses tercihleri: yazı tipi (okuma kolaylığı/disleksi dostu), yazı
/// boyutu, satır aralığı, sesli okuma hızı.
class ReadingSettingsScreen extends StatelessWidget {
  const ReadingSettingsScreen({super.key});

  /// Uygulamayla gelen yazı tipleri, gruplarıyla (Netice ile aynı geniş yelpaze;
  /// 1.750'yi aşkın yazı tipi daha kütüphaneden indirilir).
  static List<(FontCat, List<SFont>)> get fontGroups => [
        for (final g in FontCat.values)
          if (AppFonts.bundled.any((f) => f.cat == g)) (g, [for (final f in AppFonts.bundled) if (f.cat == g) f]),
      ];

  static Widget _fontTile(BuildContext context, SFont f, Progress p) {
    final c = context.c;
    // Kütüphaneden gelen yazı tipi henüz yüklenmediyse varsayılan yazıyla görünür.
    final fam = FontDownloads.isRegistered(f) ? f.family : null;
    return ChoiceTile(
      key: ValueKey('font-${f.key}'),
      selected: p.font == f.key,
      onTap: () => p.setFont(f.key),
      title: Text(f.name, style: TextStyle(fontFamily: fam, fontWeight: FontWeight.w700, fontSize: 16, color: c.ink)),
      subtitle: Text('${fontSample()} · Iı lI1 0O · ${f.online ? tr('Kütüphaneden') : tr(f.hint)}',
          style: TextStyle(fontFamily: fam, color: c.sub, fontSize: 12.5)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final c = context.c;
    return Scaffold(
      appBar: AppBar(title: FitText(tr('Okuma ve ses'), maxLines: 2)),
      body: PageBody(max: 1080, children: [
        SectionTitle(tr('Yazı boyutu (punto)')),
        const YaziBoyutuAyari(),
        SectionTitle(tr('Yazı tipi')),
        _FontLibraryCard(selected: p.font, onSelected: p.setFont),
        if (AppFonts.of(p.font).online) ...[
          const SizedBox(height: 10),
          TileGrid(phone: 2, wide: 4, minTile: 150, children: [_fontTile(context, AppFonts.of(p.font), p)]),
        ],
        for (final g in fontGroups) ...[
          Padding(
            padding: const EdgeInsets.only(top: 10, bottom: 6),
            child: Text(g.$1.label, style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13.5, color: c.accInk)),
          ),
          TileGrid(phone: 2, wide: 4, minTile: 150, children: [for (final f in g.$2) _fontTile(context, f, p)]),
        ],
        SectionTitle(tr('Satır aralığı')),
        Slider(value: p.lineHeight, min: 1.2, max: 2.0, divisions: 8, activeColor: c.btn, label: p.lineHeight.toStringAsFixed(1), onChanged: p.setLineHeight),
        SCard(
          child: Text(
            tr('Osmanlı Devleti\'nin ilk parası Orhan Bey döneminde, 1327\'de basıldı. İlk medrese 1331\'de İznik\'te açıldı.'),
            style: TextStyle(fontSize: 15.5, height: p.lineHeight, color: c.ink),
          ),
        ),
        SectionTitle(tr('Sesli okuma hızı')),
        Row(children: [
          Expanded(
            child: Slider(value: p.ttsRate, min: .5, max: 2, divisions: 6, activeColor: c.btn, label: '${p.ttsRate}x', onChanged: p.setTtsRate),
          ),
          IconButton(tooltip: tr('Dinle'), onPressed: () => Speaker.say('Netice, unprecedented, vulnerable', p.ttsRate), icon: Icon(Icons.volume_up_rounded, color: c.accInk)),
        ]),
        Text(tr('Kelime okunuşlarında kullanılır. Podcast hızını oynatıcıdan ayrıca seçebilirsin.'), style: TextStyle(color: c.sub, fontSize: 13)),
        SectionTitle(tr('Açılış')),
        TileGrid(phone: 1, wide: 3, minTile: 150, children: [
          for (final (id, name, text) in [
            ('sinav', tr('SINAV'), tr('Cevap daireleri kodlanır, harfler büyük SINAV yazısına dönüşür')),
            ('tarama', tr('Optik tarama'), tr('Optik form taranır, Netice logosuna dönüşür')),
            ('kapali', tr('Kapalı'), tr('Uygulama doğrudan açılır')),
          ])
            ChoiceTile(
              selected: p.splashStyle == id,
              onTap: () => p.setSplash(style: id),
              title: Text(name, style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15.5, color: c.ink)),
              subtitle: Text(text, style: TextStyle(color: c.sub, fontSize: 13)),
              action: id == 'kapali'
                  ? null
                  : IconButton(
                      tooltip: tr('Önizle'),
                      onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => SplashScreen(style: id))),
                      icon: Icon(Icons.play_circle_outline_rounded, color: c.accInk),
                    ),
            ),
        ]),
        const SizedBox(height: 8),
        // Netice Kolluk açılışında tek ses (orkestral vuruş): yalnız aç/kapat.
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          value: p.splashSound,
          activeThumbColor: Colors.white,
          activeTrackColor: c.btn,
          onChanged: (v) => p.setSplash(sound: v),
          title: Text(tr('Açılış sesi'), style: TextStyle(color: c.ink, fontWeight: FontWeight.w700)),
        ),
        if (p.splashSound && !AppFlavor.kolluk)
          TileGrid(phone: 2, wide: 4, minTile: 150, children: [
            for (final (id, name, text) in [
              ('enerjik', tr('Enerjik'), tr('Modern synth notaları, davul ve el çırpma')),
              ('sinematik', tr('Sinematik'), tr('Tel tınısı, yükselen hava, sıcak akor ve derin vuruş')),
              ('piyano', tr('Piyano'), tr('Yumuşak piyano arpeji ve dolgun akor')),
              ('kristal', tr('Kristal'), tr('Cam çanlar ve ışıltı')),
              ('klasik', tr('Klasik'), tr('İlk sürümdeki sade ses')),
            ])
              ChoiceTile(
                selected: p.splashTune == id,
                onTap: () {
                  p.setSplash(tune: id);
                  playSplashTune(id);
                },
                title: Row(children: [
                  Icon(Icons.music_note_rounded, color: c.accInk, size: 18),
                  const SizedBox(width: 6),
                  Flexible(child: Text(name, style: TextStyle(fontWeight: FontWeight.w800, color: c.ink))),
                ]),
                subtitle: Text(text, style: TextStyle(color: c.sub, fontSize: 12.5)),
                action: IconButton(tooltip: tr('Dinle'), onPressed: () => playSplashTune(id), icon: Icon(Icons.play_circle_outline_rounded, color: c.accInk)),
              ),
          ]),
      ]),
    );
  }
}



/// Okuma ve ses › Yazı tipi: 1.750'yi aşkın Google Fonts yazı tipinin
/// bulunduğu kütüphaneyi açan kart.
class _FontLibraryCard extends StatelessWidget {
  const _FontLibraryCard({required this.selected, required this.onSelected});
  final String selected;
  final void Function(String key) onSelected;

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return SCard(
      key: const ValueKey('font-kutuphane'),
      onTap: () => openFontLibrary(context, selected, onSelected),
      child: Row(children: [
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(color: c.accSoft, borderRadius: BorderRadius.circular(14)),
          child: Icon(Icons.font_download_outlined, color: c.accInk),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            FitText(tr('Yazı tipi kütüphanesi'), maxLines: 2, style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15.5, color: c.ink)),
            const SizedBox(height: 2),
            Text(
              tr('{0} yazı tipi uygulamada hazır; 1.700\'ü aşkın yazı tipi daha internetten bir kez indirilir. Arama, grup ve dil süzgeci var.',
                  [AppFonts.bundled.length]),
              style: TextStyle(color: c.sub, fontSize: 12.5, height: 1.3),
            ),
          ]),
        ),
        Icon(Icons.chevron_right_rounded, color: c.sub),
      ]),
    );
  }
}
