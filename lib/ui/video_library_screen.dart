// Tüm videolar tek listede.
// * Telefon: telefon için hazırlanan dikey videoların tamamı (genel rehber,
//   kılavuzun bölüm videoları, Akademi'nin Yarışma başlat bölümü, tanıtım videosu).
// * Bilgisayar: Netice Akademi'nin tamamı ve 14 bölümü (yatay), sesli bilgisayar
//   tanıtımı ve yatay tanıtım videosu.
import 'package:material_ui/material_ui.dart';
import 'widgets.dart' show FitText;

import '../core/akademi_chapters.dart';
import '../core/help_content.dart';
import '../l10n/l10n.dart';
import 'service_cards.dart';
import 'video_guide_screen.dart';

class VideoItem {
  final String? section;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  const VideoItem(this.section, this.title, this.subtitle, this.icon, this.color);
}

/// Bu cihazda gösterilen videolar, sırasıyla.
List<VideoItem> videoItems({bool? wide}) {
  final lang = VideoGuide.defaultLang();
  if (wide ?? VideoGuide.desktop) {
    final al = VideoGuide.akademiLang(lang);
    final names = akademiChapterNames[lang] ?? akademiChapterNames['en']!;
    final title = akademiTitles[lang] ?? akademiTitles['en']!;
    return [
      VideoItem(VideoGuide.akademiFull, title[0], title[1], Icons.school_rounded, const Color(0xFF059669)),
      for (var n = 1; n <= VideoGuide.akademiChapters; n++)
        VideoItem(VideoGuide.akademiPart(n), '$n. ${names[n - 1]}',
            al == lang ? tr('Netice Akademi · {0}. bölüm', ['$n']) : tr('Netice Akademi · {0}. bölüm · İngilizce', ['$n']),
            Icons.play_arrow_rounded, const Color(0xFF3B4BC8)),
      VideoItem(null, tr('Bilgisayar tanıtımı'), tr('Programın ekranları, sesli anlatımla kısaca.'), Icons.desktop_windows_rounded,
          const Color(0xFF6C5CE7)),
      VideoItem(VideoGuide.promo, tr('Tanıtım videosu'),
          tr('Netice\'yi 3 dakikada tanıyın. İndirip Instagram, YouTube ya da WhatsApp\'ta paylaşabilirsiniz.'),
          Icons.movie_rounded, const Color(0xFF059669)),
    ];
  }
  final titles = {for (final s in guideSections) s.icon: s.title};
  return [
    VideoItem(null, tr('Video rehber'), tr('Açılıştan raporlara kadar, sesli anlatımla adım adım.'), Icons.play_arrow_rounded,
        const Color(0xFF3B4BC8)),
    for (final s in VideoGuide.sections)
      if (titles[s] != null)
        VideoItem(s, titles[s]!, tr('Kılavuz bölümünün videosu'), Icons.play_circle_outline_rounded, const Color(0xFF0E7490)),
    VideoItem(VideoGuide.akademiPart(VideoGuide.raceChapter), tr('Yarışma başlat'),
        tr('Netice Akademi · {0}. bölüm', ['${VideoGuide.raceChapter}']), Icons.emoji_events_rounded, const Color(0xFFEA580C)),
    VideoItem(VideoGuide.promo, tr('Tanıtım videosu'),
        tr('Netice\'yi 3 dakikada tanıyın. İndirip Instagram, YouTube ya da WhatsApp\'ta paylaşabilirsiniz.'),
        Icons.movie_rounded, const Color(0xFF059669)),
  ];
}

class VideoLibraryScreen extends StatelessWidget {
  const VideoLibraryScreen({super.key});

  static Future<void> open(BuildContext context) =>
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => const VideoLibraryScreen()));

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final items = videoItems();
    return Scaffold(
      appBar: AppBar(title: FitText(VideoGuide.desktop ? tr('Netice Akademi videoları') : tr('Videolar'), maxLines: 2)),
      body: ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 32), children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
            child: RoundedPanel(
              child: Column(children: [
                for (var i = 0; i < items.length; i++) ...[
                  if (i > 0) const Divider(height: 1),
                  ListTile(
                    key: Key('video_${items[i].section ?? 'rehber'}'),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                    leading: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(color: items[i].color, borderRadius: BorderRadius.circular(12)),
                      // Renkli zeminde simge beyaz.
                      child: Icon(items[i].icon, color: Colors.white),
                    ),
                    title: Text(items[i].title, style: const TextStyle(fontWeight: FontWeight.w700)),
                    subtitle: Text(items[i].subtitle, style: t.textTheme.bodySmall),
                    trailing: Builder(
                      builder: (ctx) => IconButton(
                        tooltip: tr('Videoyu paylaş'),
                        icon: const Icon(Icons.share_rounded),
                        onPressed: () => VideoGuide.share(ctx,
                            lang: VideoGuide.defaultLang(), section: items[i].section, title: items[i].title),
                      ),
                    ),
                    onTap: () => VideoGuideScreen.open(context, section: items[i].section, title: items[i].title),
                  ),
                ],
              ]),
            ),
          ),
        ),
      ]),
    );
  }
}
