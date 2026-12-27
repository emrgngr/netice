import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:video_player/video_player.dart';

import '../core/guide.dart';
import '../core/pro_sinir.dart';
import '../core/guide_content.g.dart';
import '../core/updates.dart';
import '../l10n/l10n.dart';
import 'theme.dart';
import 'widgets.dart';

/// Yardım: kullanım kılavuzu (bölüm bölüm, her bölümde Videoyu izle / paylaş),
/// rehber videoları ve sık sorulan sorular. Netice'deki Yardım ekranının karşılığı.
class HelpScreen extends StatefulWidget {
  /// 0: kılavuz, 1: videolar, 2: sık sorulanlar.
  final int initialTab;
  const HelpScreen({super.key, this.initialTab = 0});

  static Future<void> open(BuildContext context, {int tab = 0}) =>
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => HelpScreen(initialTab: tab)));

  @override
  State<HelpScreen> createState() => _HelpScreenState();
}

IconData guideIcon(String name) => switch (name) {
      'rocket' => Icons.rocket_launch_outlined,
      'book' => Icons.menu_book_outlined,
      'quiz' => Icons.quiz_outlined,
      'notebook' => Icons.sticky_note_2_outlined,
      'calculate' => Icons.calculate_outlined,
      'ai' => Icons.auto_awesome_outlined,
      'headphones' => Icons.headphones_outlined,
      'badge' => Icons.emoji_events_outlined,
      'duel' => Icons.sports_kabaddi_outlined,
      'groups' => Icons.groups_outlined,
      'backpack' => Icons.backpack_outlined,
      'shield' => Icons.shield_outlined,
      'menu' => Icons.menu_rounded,
      'gavel' => Icons.gavel_rounded,
      'settings' => Icons.tune_rounded,
      'route' => Icons.route_rounded,
      'public' => Icons.public_rounded,
      _ => Icons.help_outline_rounded,
    };

void _toast(BuildContext context, String s) =>
    ScaffoldMessenger.maybeOf(context)?.showSnackBar(SnackBar(content: Text(s), duration: const Duration(seconds: 3)));

Rect? _origin(BuildContext context) {
  final box = context.findRenderObject() as RenderBox?;
  return box == null || !box.hasSize ? null : box.localToGlobal(Offset.zero) & box.size;
}

/// Videoyu paylaşım menüsüyle gönderir (WhatsApp, Instagram, e-posta…). Önce video
/// dosyası indirilir; olmazsa bağlantısı paylaşılır.
Future<void> shareGuideVideo(BuildContext context, {required String lang, required String id, required String title}) async {
  final url = GuideVideo.urlFor(lang, id);
  final text = tr('{0} · Netice Sınav ile sınavına hazırlan.\n\nİndir: {1}', [title, websiteUrl]);
  final origin = _origin(context);
  _toast(context, tr('Video paylaşıma hazırlanıyor…'));
  try {
    final f = await GuideVideo.fetch(lang, id).timeout(const Duration(minutes: 3));
    await SharePlus.instance.share(ShareParams(files: [XFile(f.path, mimeType: 'video/mp4')], text: text, subject: title, sharePositionOrigin: origin));
  } catch (_) {
    try {
      await SharePlus.instance.share(ShareParams(text: '$text\n\n$url', subject: title, sharePositionOrigin: origin));
    } catch (_) {
      if (context.mounted) _toast(context, tr('Paylaşım açılamadı.'));
    }
  }
}

Future<void> downloadGuideVideo(BuildContext context, {required String lang, required String id}) async {
  _toast(context, tr('Video indiriliyor…'));
  try {
    final p = await GuideVideo.saveToDownloads(lang, id);
    if (context.mounted) _toast(context, tr('Video kaydedildi: {0}', [p]));
  } catch (_) {
    if (context.mounted) _toast(context, tr('Video indirilemedi. İnternet bağlantını kontrol et.'));
  }
}

Future<void> openGuidePdf(BuildContext context) async {
  final ok = await launchUrl(Uri.parse(GuidePdf.urlFor(GuideVideo.defaultLang())), mode: LaunchMode.externalApplication);
  if (!ok && context.mounted) _toast(context, tr('Kılavuz açılamadı. İnternet bağlantını kontrol et.'));
}

Future<void> shareGuidePdf(BuildContext context) async {
  final lang = GuideVideo.defaultLang();
  final title = tr('Netice Sınav kullanım kılavuzu');
  final text = tr('{0} (PDF)\n\nİndir: {1}', [title, websiteUrl]);
  final origin = _origin(context);
  _toast(context, tr('Kılavuz paylaşıma hazırlanıyor…'));
  try {
    final f = await GuidePdf.fetch(lang).timeout(const Duration(seconds: 90));
    await SharePlus.instance.share(ShareParams(files: [XFile(f.path, mimeType: 'application/pdf')], text: text, subject: title, sharePositionOrigin: origin));
  } catch (_) {
    try {
      await SharePlus.instance.share(ShareParams(text: '$text\n\n${GuidePdf.urlFor(lang)}', subject: title, sharePositionOrigin: origin));
    } catch (_) {
      if (context.mounted) _toast(context, tr('Paylaşım açılamadı.'));
    }
  }
}

class _HelpScreenState extends State<HelpScreen> {
  String _q = '';
  late final _sections = guideKolluk ? kollukGuideSections() : guideSections();
  late final _faqs = [
    for (final f in guideKolluk ? kollukGuideFaqs() : guideFaqs())
      // Ücretsiz sürüm sınırları açıksa "ücretli mi?" cevabı bugünkü sayıları söyler.
      ProSinir.instance.planli && f.q == (guideKolluk ? tr('Netice Kolluk ücretli mi?') : tr('Netice Sınav ücretli mi?'))
          ? GuideFaq(f.category, f.q, _ucretCevabi())
          : f,
  ];

  static String _ucretCevabi() {
    final s = ProSinir.instance;
    return guideKolluk
        ? tr('Hayır. Uygulama ücretsiz indirilir. Mevzuat kütüphanesi, vaka rehberi ve konu anlatımları sınırsız; günde {0} yeni soru, haftada {1} sınav provası ve ayda {2} tutanak çıktısı ücretsizdir. Netice Kolluk Pro bu sınırları ve reklamları kaldırır.',
            [s.sinir(Kota.soru), s.sinir(Kota.deneme), s.sinir(Kota.tutanak)])
        : tr('Hayır. Uygulama ücretsiz indirilir. Konu anlatımları, hap bilgiler ve yanlış defteri sınırsız; günde {0} yeni soru ve haftada {1} karma deneme ücretsizdir. Pro bu sınırları ve reklamları kaldırır.',
            [s.sinir(Kota.soru), s.sinir(Kota.deneme)]);
  }

  static String _norm(String s) => s
      .toLowerCase()
      .replaceAll('ı', 'i')
      .replaceAll('i̇', 'i')
      .replaceAll('ş', 's')
      .replaceAll('ğ', 'g')
      .replaceAll('ü', 'u')
      .replaceAll('ö', 'o')
      .replaceAll('ç', 'c')
      .replaceAll('â', 'a')
      .replaceAll('î', 'i');

  bool _match(String text) => _q.isEmpty || _norm(text).contains(_norm(_q));

  Widget _search(String hint) => Padding(
        padding: const EdgeInsets.only(top: 14, bottom: 4),
        child: TextField(
          onChanged: (v) => setState(() => _q = v.trim()),
          decoration: InputDecoration(
            hintText: hint, hintMaxLines: 8,
            prefixIcon: const Icon(Icons.search_rounded),
            isDense: true,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final wide = MediaQuery.sizeOf(context).width >= 900;
    final lang = GuideVideo.defaultLang();

    Widget heroButton(IconData icon, String label, VoidCallback onTap, {bool primary = false}) => primary
        ? FilledButton.icon(
            // Yeşil zeminde yazı her zaman beyaz.
            style: FilledButton.styleFrom(backgroundColor: c.btn, foregroundColor: Colors.white),
            onPressed: onTap,
            icon: Icon(icon, size: 18),
            label: Text(label),
          )
        : OutlinedButton.icon(
            style: OutlinedButton.styleFrom(foregroundColor: Colors.white, side: BorderSide(color: Colors.white.withValues(alpha: .45))),
            onPressed: onTap,
            icon: Icon(icon, size: 18),
            label: Text(label),
          );

    final hero = Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(gradient: heroGradient(c), borderRadius: BorderRadius.circular(22)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(color: Colors.white.withValues(alpha: .12), borderRadius: BorderRadius.circular(16)),
            child: const Icon(Icons.menu_book_rounded, color: Colors.white, size: 28),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(tr('Kullanım kılavuzu'), style: const TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.w800)),
              const SizedBox(height: 4),
              Text(tr('İlk açılıştan sınav gününe, adım adım. Her bölümün sesli videosu var.'),
                  style: TextStyle(color: Colors.white.withValues(alpha: .75), fontSize: 13, height: 1.35)),
            ]),
          ),
        ]),
        const SizedBox(height: 14),
        Wrap(spacing: 8, runSpacing: 8, children: [
          heroButton(Icons.play_arrow_rounded, tr('Tüm rehberi izle'),
              () => GuideVideoScreen.open(context, id: GuideVideo.full, title: tr('Netice Sınav video rehberi')), primary: true),
          heroButton(Icons.picture_as_pdf_rounded, tr('Kılavuzu PDF olarak aç'), () => openGuidePdf(context)),
          Builder(builder: (ctx) => heroButton(Icons.share_rounded, tr('Kılavuzu paylaş'), () => shareGuidePdf(ctx))),
        ]),
      ]),
    );

    Widget sectionView(GuideSection s) {
      final topics = s.topics.where((tp) => _match('${s.title} ${tp.title} ${tp.steps.join(' ')} ${tp.tip ?? ''}')).toList();
      if (topics.isEmpty) return const SizedBox.shrink();
      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 18, 0, 8),
          child: Row(children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(color: c.accSoft, borderRadius: BorderRadius.circular(11)),
              child: Icon(guideIcon(s.icon), size: 19, color: c.accInk),
            ),
            const SizedBox(width: 10),
            Expanded(child: Text(s.title, style: TextStyle(fontSize: 16.5, fontWeight: FontWeight.w800, color: c.ink))),
            if (s.video != null) ...[
              TextButton.icon(
                style: TextButton.styleFrom(foregroundColor: c.em, visualDensity: VisualDensity.compact, padding: const EdgeInsets.symmetric(horizontal: 8)),
                onPressed: () => GuideVideoScreen.open(context, id: s.video!, title: s.title),
                icon: const Icon(Icons.play_circle_fill_rounded, size: 20),
                label: Text(tr('Videoyu izle')),
              ),
              Builder(
                builder: (ctx) => IconButton(
                  tooltip: tr('Videoyu paylaş'),
                  visualDensity: VisualDensity.compact,
                  icon: Icon(Icons.share_rounded, size: 20, color: c.sub),
                  onPressed: () => shareGuideVideo(ctx, lang: lang, id: s.video!, title: s.title),
                ),
              ),
            ],
          ]),
        ),
        SCard(
          padding: EdgeInsets.zero,
          child: Column(children: [
            for (final tp in topics)
              Theme(
                data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                child: ExpansionTile(
                  key: PageStorageKey('${s.id}/${tp.title}/$_q'),
                  initiallyExpanded: _q.isNotEmpty,
                  shape: const Border(),
                  title: Text(tp.title, style: TextStyle(fontWeight: FontWeight.w700, color: c.ink)),
                  childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                  children: [
                    for (var i = 0; i < tp.steps.length; i++)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Container(
                            width: 22,
                            height: 22,
                            alignment: Alignment.center,
                            // Yeşil daire, beyaz rakam (gündüz ve gece).
                            decoration: BoxDecoration(color: c.btn, shape: BoxShape.circle),
                            child: Text('${i + 1}', style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w800)),
                          ),
                          const SizedBox(width: 10),
                          Expanded(child: Text(tp.steps[i], style: TextStyle(height: 1.4, color: c.ink))),
                        ]),
                      ),
                    if (tp.tip != null)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(color: c.bg, borderRadius: BorderRadius.circular(12), border: Border.all(color: c.line)),
                        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Icon(Icons.lightbulb_outline_rounded, color: c.warn, size: 20),
                          const SizedBox(width: 8),
                          Expanded(child: Text(tp.tip!, style: TextStyle(height: 1.4, color: c.ink))),
                        ]),
                      ),
                    if (tp.video != null)
                      Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: TextButton.icon(
                          key: ValueKey('konu-video-${tp.video}'),
                          style: TextButton.styleFrom(foregroundColor: c.em),
                          onPressed: () => GuideVideoScreen.open(context, id: tp.video!, title: tp.title),
                          icon: const Icon(Icons.play_circle_fill_rounded, size: 20),
                          label: Text(tr('Videoyu izle')),
                        ),
                      ),
                  ],
                ),
              ),
          ]),
        ),
      ]);
    }

    Widget columns(List<Widget> items) {
      if (!wide) return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: items);
      final left = <Widget>[], right = <Widget>[];
      for (var i = 0; i < items.length; i++) {
        (i.isEven ? left : right).add(items[i]);
      }
      return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: left)),
        const SizedBox(width: 20),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: right)),
      ]);
    }

    final visible = _sections.where((s) => s.topics.any((tp) => _match('${s.title} ${tp.title} ${tp.steps.join(' ')} ${tp.tip ?? ''}'))).toList();
    final guide = PageBody(max: wide ? 1180 : 760, children: [
      hero,
      _search(tr('Kılavuzda ara (ör. podcast, düello, puan)')),
      columns([for (final s in visible) sectionView(s)]),
      if (visible.isEmpty)
        Padding(
          padding: const EdgeInsets.all(32),
          child: Text(tr('Aramana uygun bölüm bulunamadı.'), textAlign: TextAlign.center, style: TextStyle(color: c.mute)),
        ),
    ]);

    final videos = PageBody(max: wide ? 1180 : 760, children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(4, 8, 4, 4),
        child: Text(tr('Her video uygulamanın dilinde seslendirilir. Telefonda dikey, bilgisayarda yatay açılır; indirip sosyal medyada paylaşabilirsin.'),
            style: TextStyle(color: c.sub, height: 1.4)),
      ),
      const SizedBox(height: 8),
      LayoutBuilder(builder: (context, box) {
        final cols = box.maxWidth >= 900 ? 3 : (box.maxWidth >= 560 ? 2 : 1);
        final items = [
          (GuideVideo.promo, Icons.movie_rounded, tr('30 saniyelik tanıtım'), tr('Instagram, TikTok, YouTube Shorts ve WhatsApp için')),
          (GuideVideo.full, Icons.ondemand_video_rounded, tr('Netice Sınav video rehberi'), tr('Uygulamanın tamamı baştan sona, bölüm bölüm')),
          if (guideKolluk) ...[
            (GuideVideo.intro, Icons.local_police_rounded, tr('Netice Kolluk tanıtımı'), tr('Uygulamanın öne çıkanları iki buçuk dakikada')),
            for (final (i, v) in kollukGuideClips().indexed) (v.id, guideIcon(v.icon), '${i + 1}. ${v.title}', v.about),
          ] else ...[
            ('neden', Icons.compare_arrows_rounded, tr('Neden Netice Sınav?'), tr('Benzer uygulamalarla karşılaştırma: onlarda olan bizde de var, fazlası da')),
            (GuideVideo.kollukTanitim, Icons.local_police_rounded, tr('Netice Kolluk tanıtımı'), tr('Polis, jandarma ve tüm kolluk personeli için ayrı uygulamamız (Türkçe)')),
            for (final s in _sections)
              if (s.video != null) (s.video!, guideIcon(s.icon), s.title, s.intro),
          ],
        ];
        return Wrap(spacing: 12, runSpacing: 12, children: [
          for (final (id, icon, title, sub) in items)
            SizedBox(
              width: (box.maxWidth - 12 * (cols - 1)) / cols,
              child: _VideoCard(id: id, icon: icon, title: title, subtitle: sub, lang: lang),
            ),
        ]);
      }),
    ]);

    final cats = <String>{for (final f in _faqs) f.category}.toList();
    final faq = PageBody(max: wide ? 1180 : 760, children: [
      _search(tr('Soru ara (ör. hesap, internet, dil)')),
      columns([
        for (final cat in cats)
          if (_faqs.any((f) => f.category == cat && _match('${f.q} ${f.a}')))
            Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(4, 18, 4, 8),
                child: Text(L10n.code == 'tr' ? cat.replaceAll('i', 'İ').toUpperCase() : cat.toUpperCase(),
                    style: TextStyle(color: c.mute, fontSize: 12, fontWeight: FontWeight.w800, letterSpacing: 1.2)),
              ),
              SCard(
                padding: EdgeInsets.zero,
                child: Column(children: [
                  for (final f in _faqs.where((f) => f.category == cat && _match('${f.q} ${f.a}')))
                    Theme(
                      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                      child: ExpansionTile(
                        initiallyExpanded: _q.isNotEmpty,
                        shape: const Border(),
                        leading: Icon(Icons.help_outline_rounded, color: c.em),
                        title: Text(f.q, style: TextStyle(fontWeight: FontWeight.w600, color: c.ink)),
                        childrenPadding: const EdgeInsets.fromLTRB(56, 0, 16, 14),
                        expandedAlignment: AlignmentDirectional.centerStart,
                        children: [Text(f.a, style: TextStyle(height: 1.45, color: c.ink))],
                      ),
                    ),
                ]),
              ),
            ]),
      ]),
      if (!_faqs.any((f) => _match('${f.q} ${f.a}')))
        Padding(
          padding: const EdgeInsets.all(32),
          child: Text(tr('Aramana uygun soru bulunamadı.'), textAlign: TextAlign.center, style: TextStyle(color: c.mute)),
        ),
    ]);

    return DefaultTabController(
      length: 3,
      initialIndex: widget.initialTab.clamp(0, 2),
      child: Scaffold(
        appBar: AppBar(
          title: FitText(tr('Yardım'), maxLines: 2),
          bottom: TabBar(
            labelColor: c.ink,
            unselectedLabelColor: c.sub,
            indicatorColor: c.acc,
            tabs: [
              Tab(icon: const Icon(Icons.menu_book_outlined), text: tr('Kılavuz')),
              Tab(icon: const Icon(Icons.play_circle_outline_rounded), text: tr('Videolar')),
              Tab(icon: const Icon(Icons.quiz_outlined), text: tr('Sık sorulanlar')),
            ],
          ),
        ),
        body: TabBarView(children: [guide, videos, faq]),
      ),
    );
  }
}

class _VideoCard extends StatelessWidget {
  final String id;
  final IconData icon;
  final String title;
  final String subtitle;
  final String lang;
  const _VideoCard({required this.id, required this.icon, required this.title, required this.subtitle, required this.lang});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return SCard(
      onTap: () => GuideVideoScreen.open(context, id: id, title: title),
      padding: const EdgeInsets.fromLTRB(14, 14, 6, 10),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(gradient: heroGradient(c), borderRadius: BorderRadius.circular(14)),
          child: Icon(icon, color: Colors.white, size: 24),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
            const SizedBox(height: 3),
            Text(subtitle, style: TextStyle(fontSize: 12.5, color: c.sub, height: 1.3)),
            const SizedBox(height: 4),
            Row(children: [
              Icon(Icons.play_circle_fill_rounded, size: 18, color: c.em),
              const SizedBox(width: 4),
              Text(tr('İzle'), style: TextStyle(fontWeight: FontWeight.w700, color: c.em, fontSize: 13)),
              const Spacer(),
              IconButton(
                tooltip: tr('Videoyu indir'),
                visualDensity: VisualDensity.compact,
                icon: Icon(Icons.download_rounded, size: 20, color: c.sub),
                onPressed: () => downloadGuideVideo(context, lang: lang, id: id),
              ),
              Builder(
                builder: (ctx) => IconButton(
                  tooltip: tr('Videoyu paylaş'),
                  visualDensity: VisualDensity.compact,
                  icon: Icon(Icons.share_rounded, size: 20, color: c.sub),
                  onPressed: () => shareGuideVideo(ctx, lang: lang, id: id, title: title),
                ),
              ),
            ]),
          ]),
        ),
      ]),
    );
  }
}

/// Rehber videosu oynatıcısı (dil seçilebilir; indir ve paylaş düğmeleri).
class GuideVideoScreen extends StatefulWidget {
  final String id;
  final String title;
  const GuideVideoScreen({super.key, required this.id, required this.title});

  static Future<void> open(BuildContext context, {required String id, required String title}) async {
    if (!GuideVideo.inApp) {
      await launchUrl(Uri.parse(GuideVideo.urlFor(GuideVideo.defaultLang(), id)), mode: LaunchMode.externalApplication);
      return;
    }
    await Navigator.of(context).push(MaterialPageRoute(builder: (_) => GuideVideoScreen(id: id, title: title)));
  }

  @override
  State<GuideVideoScreen> createState() => _GuideVideoScreenState();
}

class _GuideVideoScreenState extends State<GuideVideoScreen> {
  late String _lang = GuideVideo.defaultLang();
  VideoPlayerController? _c;
  bool _error = false;
  double? _progress;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final old = _c;
    setState(() {
      _c = null;
      _error = false;
      _progress = null;
    });
    await old?.dispose();
    final lang = _lang;
    final id = widget.id;
    bool stale() => !mounted || lang != _lang;

    // 1) Bu cihaza indirilmişse dosyadan (internetsiz de açılır).
    final have = await GuideVideo.cached(lang, id);
    if (have != null) {
      if (await _start(VideoPlayerController.file(have))) return;
      if (stale()) return;
      try {
        await have.delete();
      } catch (_) {}
    }
    // 2) Bilgisayarda önce indirilir.
    if (GuideVideo.playFromFile) {
      try {
        final f = await GuideVideo.fetch(lang, id, onProgress: (p) {
          if (!stale()) setState(() => _progress = p);
        });
        if (stale()) return;
        if (await _start(VideoPlayerController.file(f))) return;
        try {
          await f.delete();
        } catch (_) {}
      } catch (_) {}
      if (stale()) return;
      setState(() => _progress = null);
    }
    // 3) İnternetten doğrudan oynatma.
    final url = GuideVideo.playFromFile ? await GuideVideo.directUrl(lang, id) : Uri.parse(GuideVideo.urlFor(lang, id));
    if (stale()) return;
    if (await _start(VideoPlayerController.networkUrl(url))) {
      // İzlenen video arka planda bu cihaza da kaydedilir; sonra internetsiz açılır.
      if (!GuideVideo.playFromFile) unawaited(GuideVideo.fetch(lang, id).then((_) {}, onError: (_) {}));
      return;
    }
    if (!stale()) setState(() => _error = true);
  }

  Future<bool> _start(VideoPlayerController c) async {
    final lang = _lang;
    try {
      await c.initialize().timeout(const Duration(seconds: 25));
      if (!c.value.isInitialized || c.value.hasError || c.value.duration == Duration.zero) throw StateError('açılamadı');
    } catch (_) {
      unawaited(c.dispose().catchError((_) {}));
      return false;
    }
    if (!mounted || lang != _lang) {
      await c.dispose();
      return true;
    }
    c.addListener(() {
      if (mounted) setState(() {});
    });
    setState(() => _c = c);
    await c.play();
    return true;
  }

  @override
  void dispose() {
    _c?.dispose();
    super.dispose();
  }

  String _time(Duration d) => '${d.inMinutes}:${(d.inSeconds % 60).toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final c = _c;
    const bg = Color(0xFF08102A);
    const em = Color(0xFF10B981);
    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: bg,
        foregroundColor: Colors.white,
        title: FitText(widget.title, maxLines: 2),
        actions: [
          IconButton(
            tooltip: tr('Videoyu indir'),
            icon: const Icon(Icons.download_rounded),
            onPressed: () => downloadGuideVideo(context, lang: _lang, id: widget.id),
          ),
          Builder(
            builder: (ctx) => IconButton(
              tooltip: tr('Videoyu paylaş'),
              icon: const Icon(Icons.share_rounded),
              onPressed: () => shareGuideVideo(ctx, lang: _lang, id: widget.id, title: widget.title),
            ),
          ),
          if (GuideVideo.languages.length > 1)
            PopupMenuButton<String>(
            tooltip: tr('Video dili'),
            icon: const Icon(Icons.translate_rounded),
            onSelected: (l) {
              _lang = l;
              _load();
            },
            itemBuilder: (_) => [
              for (final l in AppLanguage.all)
                if (GuideVideo.languages.contains(l.code))
                  CheckedPopupMenuItem(value: l.code, checked: l.code == _lang, child: Text('${l.flag}  ${l.name}')),
            ],
          ),
        ],
      ),
      body: SafeArea(
        child: Column(children: [
          Expanded(
            child: Center(
              child: _error
                  ? Padding(
                      padding: const EdgeInsets.all(32),
                      child: Column(mainAxisSize: MainAxisSize.min, children: [
                        const Icon(Icons.wifi_off_rounded, color: Colors.white70, size: 48),
                        const SizedBox(height: 12),
                        Text(tr('Video açılamadı. İnternet bağlantını kontrol et; izlediğin video bu cihaza kaydedilir ve sonra internetsiz de açılır.'),
                            textAlign: TextAlign.center, style: const TextStyle(color: Colors.white)),
                        const SizedBox(height: 16),
                        FilledButton.icon(
                          style: FilledButton.styleFrom(backgroundColor: const Color(0xFF059669), foregroundColor: Colors.white),
                          onPressed: _load,
                          icon: const Icon(Icons.refresh_rounded),
                          label: Text(tr('Tekrar dene')),
                        ),
                      ]),
                    )
                  : c == null
                      ? Column(mainAxisSize: MainAxisSize.min, children: [
                          CircularProgressIndicator(color: em, value: _progress),
                          if (_progress != null) ...[
                            const SizedBox(height: 14),
                            Text(tr('Video yükleniyor… {0}', [L10n.percent((_progress! * 100).round())]), style: const TextStyle(color: Colors.white70)),
                          ],
                        ])
                      : GestureDetector(
                          onTap: () => c.value.isPlaying ? c.pause() : c.play(),
                          child: AspectRatio(
                            aspectRatio: c.value.aspectRatio,
                            child: Stack(alignment: Alignment.center, children: [
                              VideoPlayer(c),
                              if (!c.value.isPlaying)
                                Container(
                                  decoration: const BoxDecoration(color: Colors.black45, shape: BoxShape.circle),
                                  padding: const EdgeInsets.all(12),
                                  child: const Icon(Icons.play_arrow_rounded, color: Colors.white, size: 48),
                                ),
                            ]),
                          ),
                        ),
            ),
          ),
          if (c != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 4, 16, 8),
              child: Row(children: [
                IconButton(
                  color: Colors.white,
                  icon: Icon(c.value.isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded),
                  onPressed: () => c.value.isPlaying ? c.pause() : c.play(),
                ),
                Expanded(
                  child: VideoProgressIndicator(c,
                      allowScrubbing: true, colors: const VideoProgressColors(playedColor: em, bufferedColor: Colors.white24)),
                ),
                const SizedBox(width: 10),
                Text('${_time(c.value.position)} / ${_time(c.value.duration)}', style: const TextStyle(color: Colors.white70, fontSize: 12)),
              ]),
            ),
        ]),
      ),
    );
  }
}
