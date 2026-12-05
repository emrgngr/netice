import 'package:material_ui/material_ui.dart';

import '../core/content.dart';
import '../core/mevzuat.dart';
import '../core/models.dart';
import '../core/vocab.dart';
import 'ai_screens.dart';
import 'calendar_screen.dart';
import 'community_screens.dart';
import 'guide_screens.dart';
import 'mevzuat_screen.dart';
import 'collection_screen.dart';
import 'quiz_screen.dart';
import 'score_screen.dart';
import 'splash_screen.dart';
import 'scope.dart';
import 'security_screen.dart';
import 'share_card.dart';
import 'theme.dart';
import 'widgets.dart';
import 'word_games_screen.dart';
import '../l10n/l10n.dart';

/// "Benim sınavım": yalnız yanlış yaptığın ve zayıf olduğun konulardan en çok
/// 20 soruluk deneme.
List<Question> myExamQuestions(BuildContext context) {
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
  return out.take(20).toList();
}

void openMyExam(BuildContext context) {
  final qs = myExamQuestions(context);
  if (qs.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(tr('Önce birkaç test çöz; yanlış yaptığın konulardan sana özel deneme hazırlayalım.'))));
    return;
  }
  Navigator.of(context).push(MaterialPageRoute(
    builder: (_) => QuizScreen(title: tr('Benim sınavım'), examId: ProgressScope.read(context).activeExam, questions: qs, mode: QuizMode.exam, timeLimit: qs.length * 75),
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
      (Icons.shield_outlined, tr('Güvenlik ve Askerî'), tr('Fiziki yeterlilik, mülakat, nöbet modu, terfi takvimi'), () => push(const SecurityScreen())),
      (Icons.gavel_rounded, tr('Güncel mevzuat'), tr('Kanunların resmî metni: mevzuat.gov.tr'), () => push(const MevzuatScreen())),
      (Icons.slow_motion_video_rounded, tr('Kısa anlatımlar'), tr('60 saniyede "Sınavda çıkar" kartları'), () => push(const ShortLessonsScreen())),
      (Icons.map_outlined, tr('Kadro ve tercih rehberi'), tr('Tercih adımları, il il tercih listem'), () => push(const PreferenceGuideScreen())),
      (Icons.document_scanner_outlined, tr('Fotoğraftan soru'), tr('Çözemediğin soruyu çek, adım adım öğren'), () => push(const PhotoSolveScreen())),
      (Icons.auto_awesome_rounded, tr('Haftalık plan'), tr('Zayıf konularına göre 7 günlük plan'), () => push(const WeeklyPlanScreen())),
      (Icons.calculate_outlined, tr('Puan hesaplama'), tr('Netlerini yaz, tahmini puanını gör'), () => push(const ScoreScreen())),
      (Icons.fact_check_outlined, tr('Cevap kontrolü'), tr('Sınav sonrası anahtarla karşılaştır'), () => push(const ScoreScreen(tab: 1))),
      (Icons.event_note_outlined, tr('Sınav takvimi'), tr('Sınav, başvuru ve hatırlatıcılar'), () => push(const CalendarScreen())),
      (Icons.person_search_outlined, tr('Benim sınavım'), tr('Yalnız yanlış yaptığın konulardan 20 soru'), () => openMyExam(context)),
      (Icons.hexagon_outlined, tr('Konu haritası'), tr('Konuları tek tek fethet'), () => push(const ConquerScreen())),
      (Icons.collections_bookmark_outlined, tr('Hap koleksiyonu'), tr('Kartları topla, parlakları bul'), () => push(const CollectionScreen())),
      if (lang) (Icons.spellcheck_rounded, tr('Kelime oyunları'), tr('Eşleştir, hızlı seçim, okunuş'), () => push(const WordGamesScreen())),
      (Icons.family_restroom_outlined, tr('Haftalık özet'), tr('Veline ya da öğretmenine gönder'), () => ShareCardScreen.open(context, ShareKind.weekly)),
      (Icons.local_fire_department_outlined, tr('Seri kartı'), tr('Serini hikâyende paylaş'), () => ShareCardScreen.open(context, ShareKind.streak)),
      (Icons.text_fields_rounded, tr('Okuma ve ses'), tr('Yazı tipi, satır aralığı, okuma hızı'), () => push(const ReadingSettingsScreen())),
      if (!lang) (Icons.spellcheck_rounded, tr('Kelime oyunları'), tr('Dil sınavları için akademik kelimeler'), () => push(const WordGamesScreen())),
    ];
    return Scaffold(
      appBar: AppBar(title: Text(tr('Araçlar'))),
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
      child: SizedBox(
        height: 116,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(color: c.accSoft, borderRadius: BorderRadius.circular(13)),
            child: Icon(icon, color: c.accInk),
          ),
          const Spacer(),
          Text(title, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontWeight: FontWeight.w800, color: c.ink, fontSize: 15)),
          const SizedBox(height: 2),
          Text(text, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(color: c.sub, fontSize: 12.5, height: 1.3)),
        ]),
      ),
    );
  }
}

/// Okuma ve ses tercihleri: yazı tipi (okuma kolaylığı/disleksi dostu), yazı
/// boyutu, satır aralığı, sesli okuma hızı.
class ReadingSettingsScreen extends StatelessWidget {
  const ReadingSettingsScreen({super.key});

  static const fonts = [
    ('PlusJakartaSans', 'Plus Jakarta Sans', 'Varsayılan'),
    ('AtkinsonHyperlegible', 'Atkinson Hyperlegible', 'Az gören okurlar için, harfler kolay ayırt edilir'),
    ('Lexend', 'Lexend', 'Akıcı okuma için geniş aralıklı'),
    ('Andika', 'Andika', 'Disleksi dostu, sade harf biçimleri'),
  ];

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final c = context.c;
    return Scaffold(
      appBar: AppBar(title: Text(tr('Okuma ve ses'))),
      body: PageBody(children: [
        SectionTitle(tr('Yazı tipi')),
        for (final f in fonts)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: SCard(
              onTap: () => p.setFont(f.$1),
              padding: const EdgeInsets.all(14),
              child: Row(children: [
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(f.$2, style: TextStyle(fontFamily: f.$1, fontWeight: FontWeight.w700, fontSize: 17, color: c.ink)),
                    const SizedBox(height: 2),
                    Text('Iı İi lI1 0O · ${tr(f.$3)}', style: TextStyle(fontFamily: f.$1, color: c.sub, fontSize: 13)),
                  ]),
                ),
                Icon(p.font == f.$1 ? Icons.radio_button_checked_rounded : Icons.radio_button_off_rounded, color: p.font == f.$1 ? c.em : c.mute),
              ]),
            ),
          ),
        SectionTitle(tr('Yazı boyutu')),
        Slider(value: p.textScale, min: .85, max: 1.4, divisions: 11, activeColor: c.btn, label: '%${(p.textScale * 100).round()}', onChanged: p.setTextScale),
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
        for (final (id, name, text) in [
          ('sinav', tr('SINAV'), tr('Cevap daireleri kodlanır, harfler büyük SINAV yazısına dönüşür')),
          ('tarama', tr('Optik tarama'), tr('Optik form taranır, Netice logosuna dönüşür')),
          ('kapali', tr('Kapalı'), tr('Uygulama doğrudan açılır')),
        ])
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: SCard(
              onTap: () => p.setSplash(style: id),
              padding: const EdgeInsets.all(14),
              child: Row(children: [
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(name, style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15.5, color: c.ink)),
                    const SizedBox(height: 2),
                    Text(text, style: TextStyle(color: c.sub, fontSize: 13)),
                  ]),
                ),
                if (id != 'kapali')
                  IconButton(
                    tooltip: tr('Önizle'),
                    onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => SplashScreen(style: id))),
                    icon: Icon(Icons.play_circle_outline_rounded, color: c.accInk),
                  ),
                Icon(p.splashStyle == id ? Icons.radio_button_checked_rounded : Icons.radio_button_off_rounded, color: p.splashStyle == id ? c.em : c.mute),
              ]),
            ),
          ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          value: p.splashSound,
          activeThumbColor: Colors.white,
          activeTrackColor: c.btn,
          onChanged: (v) => p.setSplash(sound: v),
          title: Text(tr('Açılış sesi'), style: TextStyle(color: c.ink, fontWeight: FontWeight.w700)),
        ),
        if (p.splashSound)
          for (final (id, name, text) in [
            ('enerjik', tr('Enerjik'), tr('Modern synth notaları, davul ve el çırpma')),
            ('sinematik', tr('Sinematik'), tr('Tel tınısı, yükselen hava, sıcak akor ve derin vuruş')),
            ('piyano', tr('Piyano'), tr('Yumuşak piyano arpeji ve dolgun akor')),
            ('kristal', tr('Kristal'), tr('Cam çanlar ve ışıltı')),
            ('klasik', tr('Klasik'), tr('İlk sürümdeki sade ses')),
          ])
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: SCard(
                onTap: () {
                  p.setSplash(tune: id);
                  playSplashTune(id);
                },
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                child: Row(children: [
                  Icon(Icons.music_note_rounded, color: c.accInk),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(name, style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
                      Text(text, style: TextStyle(color: c.sub, fontSize: 12.5)),
                    ]),
                  ),
                  IconButton(tooltip: tr('Dinle'), onPressed: () => playSplashTune(id), icon: Icon(Icons.play_circle_outline_rounded, color: c.accInk)),
                  Icon(p.splashTune == id ? Icons.radio_button_checked_rounded : Icons.radio_button_off_rounded, color: p.splashTune == id ? c.em : c.mute),
                ]),
              ),
            ),
      ]),
    );
  }
}
