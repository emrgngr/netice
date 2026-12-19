import 'dart:async';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:video_player/video_player.dart';

import '../core/music.dart';

import '../core/legal.dart';
import '../l10n/l10n.dart';
import 'theme.dart';
import 'video_offline.dart';
import 'widgets.dart';
import 'ad_slot.dart';
import '../core/ads.dart';

/// Seslendirmeli kullanım rehberi videoları (her uygulama dili için ayrı).
/// Videolar GitHub'daki "rehber-videolari" sürümünden oynatılır; internet gerekir.
class VideoGuide {
  static const baseUrl = 'https://github.com/emrgngr/netice/releases/download/rehber-videolari';

  /// Videosu hazır olan diller.
  static const languages = ['tr', 'en', 'de', 'fr', 'ru', 'az', 'es', 'it', 'ar', 'zh', 'ja', 'pt', 'hi', 'id', 'ko'];

  /// Kılavuzun bölüm videoları (GuideSection.icon ile aynı adlar).
  static const sections = ['start', 'exam', 'print', 'scan', 'report', 'results', 'library', 'fix', 'data', 'pro'];

  /// Dikey (9:16) genel tanıtım videosu: tool/video/egitim.py --dikey,
  /// "egitim-videolari" sürümünde. Instagram Reels / YouTube Shorts için de uygun.
  static const promo = 'tanitim';
  static const promoUrl = 'https://github.com/emrgngr/netice/releases/download/egitim-videolari';

  /// Bilgisayar programı: telefon için hazırlanmış dikey (9:16) videolar yerine
  /// yatay (16:9) videolar açılır.
  static bool get desktop => Platform.isWindows || Platform.isMacOS || Platform.isLinux;

  /// Yatay videolar: bilgisayar tanıtımı (site-videolari, 15 dil), yatay tanıtım
  /// videosu (egitim-videolari, 15 dil) ve Netice Akademi bölüm videoları.
  static const siteUrl = 'https://github.com/emrgngr/netice/releases/download/site-videolari';
  static const akademiUrl = 'https://github.com/emrgngr/netice/releases/download/netice-akademi';

  /// Akademi bölüm videoları hazır olan diller (akademi.yml): 15 dilin hepsi.
  static const akademiLanguages = languages;

  /// Akademi'nin tamamı ve bölümleri ([section] olarak).
  static const akademiFull = 'akademi';
  static String akademiPart(int n) => 'akademi_${n.toString().padLeft(2, '0')}';
  static const akademiChapters = 14;

  /// Yarışma başlat bölümü (Akademi 14. bölüm); telefonda da listelenir.
  static const raceChapter = 14;

  /// Bu video bir Akademi videosu mu (bilgisayarda kılavuz bölümleri de Akademi'yi açar).
  static bool isAkademi(String? section, [bool? wide]) =>
      section != null && (section.startsWith(akademiFull) || ((wide ?? desktop) && akademiChapter.containsKey(section)));

  /// Akademi seslendirmesi o dilde yoksa İngilizcesi açılır.
  static String akademiLang(String lang) => akademiLanguages.contains(lang) ? lang : 'en';

  /// Kılavuz bölümünün karşılığı olan Akademi bölümü.
  static const akademiChapter = {
    'start': 1, 'library': 4, 'exam': 3, 'print': 5, 'scan': 6, 'fix': 6,
    'results': 7, 'report': 8, 'data': 12, 'pro': 13,
  };

  /// [section] verilmezse tüm uygulamayı anlatan rehber videosu. [wide] verilmezse
  /// bilgisayarda yatay, telefonda dikey video.
  static String urlFor(String lang, [String? section, bool? wide]) {
    if (section == akademiFull) return '$akademiUrl/Netice_Akademi_${akademiLang(lang)}.mp4';
    if (section != null && section.startsWith('akademi_')) {
      return '$akademiUrl/akademi_${akademiLang(lang)}_${section.substring(8)}.mp4';
    }
    if (wide ?? desktop) {
      if (section == null) return '$siteUrl/${lang}_bilgisayar.mp4';
      if (section == promo) return '$promoUrl/egitim_$lang.mp4';
      final n = akademiChapter[section];
      if (n != null) return urlFor(lang, akademiPart(n));
    }
    return section == null
        ? '$baseUrl/rehber_$lang.mp4'
        : section == promo
            ? '$promoUrl/egitim_${lang}_dikey.mp4'
            : '$baseUrl/kilavuz_${section}_$lang.mp4';
  }

  /// Videoyu telefonun paylaşım menüsüyle gönderir (WhatsApp, e-posta…).
  /// Önce video dosyası indirilir; olmazsa bağlantısı paylaşılır.
  static Future<void> share(BuildContext context, {required String lang, String? section, required String title}) async {
    final url = urlFor(lang, section);
    final text = tr('{0} · Netice ile optik kâğıtları telefonla saniyeler içinde okuyun.\n\nİndir: {1}', [title, downloadUrl]);
    final box = context.findRenderObject() as RenderBox?;
    final origin = box == null ? null : box.localToGlobal(Offset.zero) & box.size;
    toast(context, tr('Video paylaşıma hazırlanıyor…'));
    try {
      final r = await http.get(Uri.parse(url)).timeout(const Duration(seconds: 60));
      if (r.statusCode != 200) throw Exception(r.statusCode);
      final dir = await getTemporaryDirectory();
      final f = File('${dir.path}/${url.split('/').last}');
      await f.writeAsBytes(r.bodyBytes);
      await SharePlus.instance.share(ShareParams(
        files: [XFile(f.path, mimeType: 'video/mp4')],
        text: text,
        subject: title,
        sharePositionOrigin: origin,
      ));
    } catch (_) {
      try {
        await SharePlus.instance.share(ShareParams(text: '$text\n\n$url', subject: title, sharePositionOrigin: origin));
      } catch (_) {
        if (context.mounted) toast(context, tr('Paylaşım açılamadı.'));
      }
    }
  }

  static String defaultLang() =>
      languages.contains(L10n.code) ? L10n.code : (languages.contains('en') ? 'en' : languages.first);

  /// Uygulama içinde oynatılabilir mi (yalnız Linux'ta tarayıcıda açılır).
  static bool get inApp => !Platform.isLinux;

  /// Bilgisayarda video önce bu cihaza indirilip dosyadan oynatılır (Windows'un
  /// oynatıcısı yönlendirmeli adresleri her zaman açamıyor); sonraki açılışta
  /// indirmeden oynar.
  static bool get playFromFile => Platform.isWindows || Platform.isMacOS;

  static Future<File> cacheFile(String lang, [String? section]) async {
    final dir = Directory('${(await getApplicationSupportDirectory()).path}/rehber_videolari');
    await dir.create(recursive: true);
    return File('${dir.path}/${urlFor(lang, section).split('/').last}');
  }

  /// Videoyu bu cihaza indirir ([onProgress] 0–1). İndirilmişse yeniden indirmez.
  /// Aynı video aynı anda iki kez indirilmez (izlerken arka plan kaydı + toplu
  /// indirme); ikinci çağıran da ilerlemeyi görür.
  static final _inflight = <String, Future<File>>{};
  static final _listeners = <String, Set<void Function(double)>>{};

  /// Ekranda video açıkken toplu indirme bekler; izlenen video öncelikli iner.
  static int watching = 0;

  static Future<File> fetch(String lang, String? section, {void Function(double)? onProgress}) {
    final key = urlFor(lang, section);
    if (onProgress != null) (_listeners[key] ??= {}).add(onProgress);
    return _inflight[key] ??= _fetch(lang, section, (p) {
      for (final l in [...?_listeners[key]]) {
        l(p);
      }
    }).whenComplete(() {
      _inflight.remove(key);
      _listeners.remove(key);
    });
  }

  /// İndirilmiş, tam dosya varsa onu döndürür.
  static Future<File?> cached(String lang, [String? section]) async {
    final f = await cacheFile(lang, section);
    return await f.exists() && await f.length() > 1024 ? f : null;
  }

  static Future<File> _fetch(String lang, String? section, void Function(double) onProgress) async {
    final have = await cached(lang, section);
    if (have != null) return have;
    final f = await cacheFile(lang, section);
    final client = http.Client();
    final tmp = File('${f.path}.part');
    try {
      final res = await client
          .send(http.Request('GET', Uri.parse(urlFor(lang, section))))
          .timeout(const Duration(seconds: 25));
      if (res.statusCode != 200) throw HttpException('${res.statusCode}');
      final total = res.contentLength ?? 0;
      final sink = tmp.openWrite();
      var got = 0;
      try {
        // Bağlantı takılırsa sonsuza dek beklenmez.
        await for (final chunk in res.stream.timeout(const Duration(seconds: 30))) {
          sink.add(chunk);
          got += chunk.length;
          if (total > 0) onProgress(got / total);
        }
      } finally {
        await sink.close();
      }
      // Yarım kalan indirme kaydedilmez; yoksa video hiç açılmaz.
      if (total > 0 && got != total) throw const HttpException('eksik indirme');
      if (await f.exists()) await f.delete();
      return await tmp.rename(f.path);
    } catch (_) {
      try {
        if (await tmp.exists()) await tmp.delete();
      } catch (_) {}
      rethrow;
    } finally {
      client.close();
    }
  }

  /// GitHub adresi asıl dosyaya yönlendirir; bazı oynatıcılar (Windows) bunu
  /// izleyemediği için son adres önceden bulunur.
  static Future<Uri> directUrl(String lang, String? section) async {
    final url = Uri.parse(urlFor(lang, section));
    final client = HttpClient();
    try {
      final req = await client.headUrl(url).timeout(const Duration(seconds: 15));
      req.followRedirects = false;
      final res = await req.close().timeout(const Duration(seconds: 15));
      await res.drain<void>();
      final loc = res.headers.value(HttpHeaders.locationHeader);
      return loc == null ? url : url.resolve(loc);
    } catch (_) {
      return url;
    } finally {
      client.close(force: true);
    }
  }

  /// Videoyu İndirilenler klasörüne (yoksa belgeler klasörüne) kaydeder.
  static Future<void> download(BuildContext context, {required String lang, String? section}) async {
    toast(context, tr('Video indiriliyor…'));
    try {
      final src = await fetch(lang, section);
      final dir = await getDownloadsDirectory() ?? await getApplicationDocumentsDirectory();
      final name = 'Netice_${urlFor(lang, section).split('/').last}';
      final out = await src.copy('${dir.path}${Platform.pathSeparator}$name');
      if (context.mounted) toast(context, tr('Video kaydedildi: {0}', [out.path]));
    } catch (_) {
      if (context.mounted) toast(context, tr('Video indirilemedi. İnternet bağlantınızı kontrol edin.'));
    }
  }
}

/// Yardım ekranındaki "Video rehber" kartı.
class VideoGuideCard extends StatelessWidget {
  /// [VideoGuide.promo] verilirse genel tanıtım videosu kartı.
  final String? section;
  const VideoGuideCard({super.key, this.section});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final promo = section == VideoGuide.promo;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => VideoGuideScreen.open(context, section: section, title: promo ? tr('Tanıtım videosu') : null),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                gradient: promo
                    ? const LinearGradient(colors: [Color(0xFF059669), Color(0xFF10B981)])
                    : const LinearGradient(colors: [NColors.ink, Color(0xFF1C2E63)]),
                borderRadius: BorderRadius.circular(16),
              ),
              // Yeşil zeminde simge beyaz.
              child: Icon(promo ? Icons.movie_rounded : Icons.play_arrow_rounded,
                  color: promo ? Colors.white : NColors.emerald, size: promo ? 30 : 34),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(promo ? tr('Tanıtım videosu') : tr('Video rehber'),
                    style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
                const SizedBox(height: 2),
                Text(
                    promo
                        ? tr('Netice\'yi 3 dakikada tanıyın. İndirip Instagram, YouTube ya da WhatsApp\'ta paylaşabilirsiniz.')
                        : tr('Açılıştan raporlara kadar, sesli anlatımla adım adım.'),
                    style: t.textTheme.bodySmall),
              ]),
            ),
            Builder(
              builder: (ctx) => IconButton(
                tooltip: tr('Videoyu paylaş'),
                icon: const Icon(Icons.share_rounded),
                onPressed: () => VideoGuide.share(ctx,
                    lang: VideoGuide.defaultLang(),
                    section: section,
                    title: promo ? tr('Tanıtım videosu') : tr('Video rehber')),
              ),
            ),
            const Icon(Icons.chevron_right_rounded),
          ]),
        ),
      ),
    );
  }
}

class VideoGuideScreen extends StatefulWidget {
  /// Kılavuz bölümü (ör. 'scan'); boşsa tüm rehber videosu.
  final String? section;
  final String? title;
  const VideoGuideScreen({super.key, this.section, this.title});

  static Future<void> open(BuildContext context, {String? section, String? title}) async {
    if (!VideoGuide.inApp) {
      await launchUrl(Uri.parse(VideoGuide.urlFor(VideoGuide.defaultLang(), section)), mode: LaunchMode.externalApplication);
      return;
    }
    await Navigator.of(context)
        .push(MaterialPageRoute(builder: (_) => VideoGuideScreen(section: section, title: title)));
  }

  @override
  State<VideoGuideScreen> createState() => _VideoGuideScreenState();
}

class _VideoGuideScreenState extends State<VideoGuideScreen> {
  late String _lang = VideoGuide.defaultLang();
  VideoPlayerController? _c;
  bool _error = false;
  double? _progress;

  @override
  void initState() {
    super.initState();
    VideoGuide.watching++;
    _load();
  }

  Future<void> _load() async {
    // Sesli anlatım müzikle karışmasın: çalan müzik duraklatılır.
    MusicService.instance.pause();
    final old = _c;
    setState(() {
      _c = null;
      _error = false;
      _progress = null;
    });
    await old?.dispose();
    final lang = _lang;
    final section = widget.section;
    bool stale() => !mounted || lang != _lang;

    // 1) Bu cihaza indirilmişse dosyadan (internetsiz de açılır).
    final have = await VideoGuide.cached(lang, section);
    if (have != null) {
      if (await _start(VideoPlayerController.file(have))) return;
      if (stale()) return;
      // Dosya açılmadıysa bozuktur: silinir, aşağıda yeniden denenir.
      try {
        await have.delete();
      } catch (_) {}
    }

    // 2) Bilgisayarda önce indirilir (Windows oynatıcısı yönlendirmeli adresi her zaman açamıyor).
    if (VideoGuide.playFromFile) {
      try {
        final f = await VideoGuide.fetch(lang, section, onProgress: (p) {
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
    // Telefonda asıl adres verilir (imzalı son adresin süresi dolabilir); Windows'ta yönlendirme önceden çözülür.
    final url = VideoGuide.playFromFile
        ? await VideoGuide.directUrl(lang, section)
        : Uri.parse(VideoGuide.urlFor(lang, section));
    if (stale()) return;
    if (await _start(VideoPlayerController.networkUrl(url))) {
      // İzlenen video arka planda bu cihaza da kaydedilir; sonra internetsiz açılır.
      if (!VideoGuide.playFromFile) VideoGuide.fetch(lang, section).ignore();
      return;
    }
    if (!stale()) setState(() => _error = true);
  }

  /// Oynatıcıyı açar; açılamaz ya da takılırsa false döndürür (dönen halka sonsuza dek kalmaz).
  Future<bool> _start(VideoPlayerController c) async {
    final lang = _lang;
    try {
      await c.initialize().timeout(const Duration(seconds: 25));
      if (!c.value.isInitialized || c.value.hasError || c.value.duration == Duration.zero) {
        throw StateError('açılamadı');
      }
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
    VideoGuide.watching--;
    _c?.dispose();
    super.dispose();
  }

  String _time(Duration d) => '${d.inMinutes}:${(d.inSeconds % 60).toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final c = _c;
    return Scaffold(
      bottomNavigationBar: const AdBannerBar(AdPage.videoGuide),
      backgroundColor: NColors.ink,
      appBar: AppBar(
        backgroundColor: NColors.ink,
        foregroundColor: Colors.white,
        title: FitText(widget.title ?? tr('Video rehber'), maxLines: 2),
        actions: [
          IconButton(
            tooltip: tr('Videoyu indir'),
            icon: const Icon(Icons.download_rounded),
            onPressed: () => VideoGuide.download(context, lang: _lang, section: widget.section),
          ),
          Builder(
            builder: (ctx) => IconButton(
              tooltip: tr('Videoyu paylaş'),
              icon: const Icon(Icons.share_rounded),
              onPressed: () => VideoGuide.share(ctx,
                  lang: _lang, section: widget.section, title: widget.title ?? tr('Video rehber')),
            ),
          ),
          PopupMenuButton<String>(
            tooltip: tr('Video dili'),
            icon: const Icon(Icons.translate_rounded),
            onSelected: (l) {
              _lang = l;
              _load();
            },
            itemBuilder: (_) => [
              for (final l in AppLanguage.all)
                if ((VideoGuide.isAkademi(widget.section) ? VideoGuide.akademiLanguages : VideoGuide.languages)
                    .contains(l.code))
                  CheckedPopupMenuItem(
                      value: l.code,
                      checked: l.code == (VideoGuide.isAkademi(widget.section) ? VideoGuide.akademiLang(_lang) : _lang),
                      child: Text('${l.flag}  ${l.name}')),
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
                        Text(tr('Video açılamadı. Bu video bu cihaza henüz indirilmedi; internete bağlıyken Yardım bölümündeki "İnternetsiz izleme" kartından indirebilirsiniz.'),
                            textAlign: TextAlign.center, style: const TextStyle(color: Colors.white)),
                        const SizedBox(height: 8),
                        Text(tr('İnternet olmayan bilgisayarlar için video paketini başka bir cihazda indirip buradan yükleyin.'),
                            textAlign: TextAlign.center, style: const TextStyle(color: Colors.white70)),
                        const SizedBox(height: 16),
                        Wrap(spacing: 8, runSpacing: 8, alignment: WrapAlignment.center, children: [
                          FilledButton.icon(
                              onPressed: _load, icon: const Icon(Icons.refresh_rounded), label: Text(tr('Tekrar dene'))),
                          OutlinedButton.icon(
                            style: OutlinedButton.styleFrom(foregroundColor: Colors.white, side: const BorderSide(color: Colors.white54)),
                            onPressed: () async {
                              if (await VideoOffline.pickAndImport(context) > 0) _load();
                            },
                            icon: const Icon(Icons.folder_open_rounded),
                            label: Text(tr('Dosyadan yükle')),
                          ),
                        ]),
                      ]),
                    )
                  : c == null
                      ? Column(mainAxisSize: MainAxisSize.min, children: [
                          CircularProgressIndicator(color: NColors.emerald, value: _progress),
                          if (_progress != null) ...[
                            const SizedBox(height: 14),
                            Text(tr('Video yükleniyor… %{0}', [(_progress! * 100).round()]),
                                style: const TextStyle(color: Colors.white70)),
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
                      allowScrubbing: true,
                      colors: const VideoProgressColors(playedColor: NColors.emerald, bufferedColor: Colors.white24)),
                ),
                const SizedBox(width: 10),
                Text('${_time(c.value.position)} / ${_time(c.value.duration)}',
                    style: const TextStyle(color: Colors.white70, fontSize: 12)),
              ]),
            ),
        ]),
      ),
    );
  }
}

/// Kullanım kılavuzunun PDF'i (her uygulama dili için ayrı). PDF'ler web
/// sitesinde durur (kilavuz-pdf.yml üretir); uygulamanın boyutunu büyütmez.
class GuidePdf {
  static String fileName(String lang) => 'Netice_Kullanim_Kilavuzu_$lang.pdf';
  static String urlFor(String lang) => '$websiteUrl/kilavuz/${fileName(lang)}';

  /// PDF'i tarayıcıda açar; oradan kaydedilip yazdırılabilir.
  static Future<void> open(BuildContext context) async {
    final ok = await launchUrl(Uri.parse(urlFor(VideoGuide.defaultLang())), mode: LaunchMode.externalApplication);
    if (!ok && context.mounted) toast(context, tr('Kılavuz açılamadı. İnternet bağlantınızı kontrol edin.'));
  }

  /// PDF dosyasını paylaşım menüsüyle gönderir; olmazsa bağlantısı paylaşılır.
  static Future<void> share(BuildContext context) async {
    final lang = VideoGuide.defaultLang();
    final url = urlFor(lang);
    final title = tr('Netice kullanım kılavuzu');
    final text = tr('{0} (PDF)\n\nİndir: {1}', [title, downloadUrl]);
    final box = context.findRenderObject() as RenderBox?;
    final origin = box == null ? null : box.localToGlobal(Offset.zero) & box.size;
    toast(context, tr('Kılavuz paylaşıma hazırlanıyor…'));
    try {
      final r = await http.get(Uri.parse(url)).timeout(const Duration(seconds: 90));
      if (r.statusCode != 200) throw Exception(r.statusCode);
      final dir = await getTemporaryDirectory();
      final f = File('${dir.path}/${fileName(lang)}');
      await f.writeAsBytes(r.bodyBytes);
      await SharePlus.instance.share(ShareParams(
        files: [XFile(f.path, mimeType: 'application/pdf')],
        text: text,
        subject: title,
        sharePositionOrigin: origin,
      ));
    } catch (_) {
      try {
        await SharePlus.instance.share(ShareParams(text: '$text\n\n$url', subject: title, sharePositionOrigin: origin));
      } catch (_) {
        if (context.mounted) toast(context, tr('Paylaşım açılamadı.'));
      }
    }
  }
}

/// Kılavuz ekranındaki "Kılavuzu PDF olarak indir" kartı.
class GuidePdfCard extends StatelessWidget {
  const GuidePdfCard({super.key});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => GuidePdf.open(context),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFF6366F1), Color(0xFF4338CA)]),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(Icons.picture_as_pdf_rounded, color: Colors.white, size: 30),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(tr('Kılavuzu PDF olarak indir'), style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
                const SizedBox(height: 2),
                Text(tr('Resimli kılavuzun tamamı, yazdırmaya hazır. İnternet gerekir.'), style: t.textTheme.bodySmall),
              ]),
            ),
            Builder(
              builder: (ctx) => IconButton(
                tooltip: tr('Kılavuzu paylaş'),
                icon: const Icon(Icons.share_rounded),
                onPressed: () => GuidePdf.share(ctx),
              ),
            ),
            const Icon(Icons.download_rounded),
          ]),
        ),
      ),
    );
  }
}
