import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/music.dart';
import '../l10n/l10n.dart';
import 'section_icons.dart';
import 'service_cards.dart';
import 'theme.dart';
import 'widgets.dart';

/// Müzik bölümü: telifsiz ünlü klasik eserler. Bir parça başlatılınca
/// uygulamada gezinirken de çalmaya devam eder (alttaki yüzen çalar).
class MusicScreen extends StatefulWidget {
  const MusicScreen({super.key});

  /// Müzik sayfası açıkken yüzen çalar gizlenir (aynı düğmeler sayfada var).
  static final visible = ValueNotifier<int>(0);

  static Future<void> open(BuildContext context) =>
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => const MusicScreen()));

  @override
  State<MusicScreen> createState() => _MusicScreenState();
}

class _MusicScreenState extends State<MusicScreen> {
  final music = MusicService.instance;

  @override
  void initState() {
    super.initState();
    // Sayfa çizilirken başka bir parçayı (yüzen çalar) yenilemek hata verir;
    // sayaç çizimden hemen sonra güncellenir.
    scheduleMicrotask(() => MusicScreen.visible.value++);
    music.loadList();
  }

  @override
  void dispose() {
    scheduleMicrotask(() => MusicScreen.visible.value--);
    super.dispose();
  }

  String _mb(int bytes) => (bytes / 1e6).toStringAsFixed(bytes >= 1e7 ? 0 : 1);

  Future<void> _sources() async {
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(tr('Kaynaklar ve lisanslar')),
        content: SizedBox(
          width: 560,
          child: ListView(shrinkWrap: true, children: [
            Text(
              tr('Bestelerin hepsi kamu malıdır. Kayıtların her biri Wikimedia Commons\'ta kamu malı (Public domain) ya da CC0 lisansıyla yayımlanmıştır: ücretsizdir, telif ödenmez, atıf şartı yoktur. Yine de icracılar ve kaynaklar aşağıdadır.'),
              style: const TextStyle(fontSize: 13.5, height: 1.4),
            ),
            const SizedBox(height: 12),
            for (final t in music.tracks)
              ListTile(
                contentPadding: EdgeInsets.zero,
                dense: true,
                title: Text('${t.composer} · ${t.title}', style: const TextStyle(fontWeight: FontWeight.w700)),
                subtitle: Text([if (t.performer.isNotEmpty) t.performer, t.license].join(' · ')),
                trailing: t.source.isEmpty ? null : const Icon(Icons.open_in_new_rounded, size: 18),
                onTap: t.source.isEmpty ? null : () => launchUrl(Uri.parse(t.source), mode: LaunchMode.externalApplication),
              ),
          ]),
        ),
        actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: Text(tr('Kapat')))],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: music,
      builder: (context, _) {
        final t = Theme.of(context);
        final dark = t.brightness == Brightness.dark;
        final muted = t.colorScheme.onSurface.withValues(alpha: dark ? 0.72 : 0.62);
        final total = music.tracks.fold<int>(0, (a, x) => a + x.bytes);
        final allDownloaded = music.tracks.isNotEmpty && music.tracks.every((x) => music.downloaded.contains(x.id));
        return Scaffold(
          appBar: AppBar(
            title: Text(tr('Müzik')),
            actions: [
              IconButton(
                key: const Key('muzik_karisik'),
                tooltip: tr('Karışık çal'),
                isSelected: music.shuffle,
                onPressed: () => music.setShuffle(!music.shuffle),
                icon: const Icon(Icons.shuffle_rounded),
                selectedIcon: Icon(Icons.shuffle_on_rounded, color: NColors.on(context, NColors.deepEmerald)),
              ),
              IconButton(
                tooltip: tr('Kaynaklar ve lisanslar'),
                onPressed: music.tracks.isEmpty ? null : _sources,
                icon: const Icon(Icons.info_outline_rounded),
              ),
            ],
          ),
          body: Watermark(
            child: RefreshIndicator(
              onRefresh: () => music.loadList(force: true),
              child: ListView(
                padding: EdgeInsets.fromLTRB(16, 8, 16, 40 + MediaQuery.paddingOf(context).bottom),
                children: [
                  Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 1100),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                        const _NowPlayingPanel(),
                        const SizedBox(height: 12),
                        Row(children: [
                          Icon(Icons.verified_rounded, size: 18, color: NColors.on(context, NColors.deepEmerald)),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              tr('Tüm kayıtlar telifsizdir. Müzik internetten çalınır; indirdiğiniz parçalar internetsiz de çalar.'),
                              style: TextStyle(fontSize: 13, color: muted),
                            ),
                          ),
                        ]),
                        if (music.tracks.isNotEmpty) ...[
                          const SizedBox(height: 10),
                          Wrap(spacing: 8, runSpacing: 8, children: [
                            if (!allDownloaded)
                              OutlinedButton.icon(
                                key: const Key('muzik_tumunu_indir'),
                                onPressed: music.downloading.isNotEmpty ? null : () => music.downloadAll(),
                                icon: const Icon(Icons.download_rounded, size: 18),
                                label: Text(total > 0
                                    ? tr('Tümünü indir ({0} MB)', [_mb(total)])
                                    : tr('Tümünü indir')),
                              ),
                            if (music.downloaded.isNotEmpty)
                              Padding(
                                padding: const EdgeInsets.only(top: 10),
                                child: Text(
                                  tr('Cihazda: {0} parça, {1} MB', [music.downloaded.length, _mb(music.downloadedBytes)]),
                                  style: TextStyle(fontSize: 12.5, color: muted),
                                ),
                              ),
                          ]),
                        ],
                        if (music.tracks.isEmpty) SectionTitle(tr('Ünlü klasik eserler')),
                        if (music.tracks.isEmpty && music.loading)
                          const Padding(padding: EdgeInsets.all(40), child: Center(child: CircularProgressIndicator()))
                        else if (music.tracks.isEmpty)
                          _EmptyState(failed: music.loadFailed, onRetry: () => music.loadList(force: true))
                        else
                          for (final turkish in [false, true])
                            if (music.tracks.any((x) => x.turkish == turkish)) ...[
                              SectionTitle(turkish ? tr('Klasik Türk müziği') : tr('Batı klasik müziği')),
                              AutoGrid(minItemWidth: 320, children: [
                                for (final (i, track) in music.tracks.indexed)
                                  if (track.turkish == turkish) _TrackCard(index: i, track: track),
                              ]),
                            ],
                      ]),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _EmptyState extends StatelessWidget {
  final bool failed;
  final VoidCallback onRetry;
  const _EmptyState({required this.failed, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 30),
      child: Column(children: [
        Icon(Icons.wifi_off_rounded, size: 40, color: t.colorScheme.onSurface.withValues(alpha: 0.5)),
        const SizedBox(height: 10),
        Text(
          failed ? tr('Müzik listesi alınamadı. İnternet bağlantınızı kontrol edip yeniden deneyin.') : tr('Liste hazırlanıyor…'),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 12),
        FilledButton.icon(onPressed: onRetry, icon: const Icon(Icons.refresh_rounded), label: Text(tr('Yeniden dene'))),
      ]),
    );
  }
}

/// Üstte lacivert panel: çalan parça, ilerleme, düğmeler ve ses düzeyi.
/// Lacivert zemin üstünde yazılar beyaz; yeşil düğmede simge beyaz.
class _NowPlayingPanel extends StatelessWidget {
  const _NowPlayingPanel();

  @override
  Widget build(BuildContext context) {
    final music = MusicService.instance;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final cur = music.current;
    final dur = music.duration.inMilliseconds > 0 ? music.duration : Duration(seconds: cur?.seconds ?? 0);
    final pos = music.position > dur ? dur : music.position;
    final white70 = Colors.white.withValues(alpha: 0.78);
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 14),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF22306A), Color(0xFF0F1B3D)],
        ),
        borderRadius: BorderRadius.circular(26),
        border: dark ? Border.all(color: Colors.white.withValues(alpha: 0.08)) : null,
        boxShadow: [BoxShadow(color: NColors.ink.withValues(alpha: 0.25), blurRadius: 24, offset: const Offset(0, 10))],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [
          const SectionIcon(Section.music, size: 54),
          const SizedBox(width: 14),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(
                cur?.title ?? tr('Çalışırken dinleyin'),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 3),
              Text(
                cur?.composer ??
                    tr('Ünlü bestecilerin eserleri, uygulamada gezinirken arka planda çalar. İstediğiniz zaman durdurun.'),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: white70, fontSize: 13.5),
              ),
            ]),
          ),
        ]),
        if (cur != null) ...[
          const SizedBox(height: 10),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: NColors.emerald,
              inactiveTrackColor: Colors.white.withValues(alpha: 0.18),
              thumbColor: Colors.white,
              overlayColor: Colors.white.withValues(alpha: 0.12),
              trackHeight: 4,
            ),
            child: Slider(
              value: dur.inMilliseconds == 0 ? 0 : pos.inMilliseconds / dur.inMilliseconds,
              onChanged: dur.inMilliseconds == 0
                  ? null
                  : (v) => music.seek(Duration(milliseconds: (v * dur.inMilliseconds).round())),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22),
            child: Row(children: [
              Text(formatTrackTime(pos), style: TextStyle(color: white70, fontSize: 12, fontFeatures: tabular)),
              const Spacer(),
              Text(formatTrackTime(dur), style: TextStyle(color: white70, fontSize: 12, fontFeatures: tabular)),
            ]),
          ),
        ],
        const SizedBox(height: 8),
        Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 6,
          runSpacing: 6,
          children: [
            IconButton(
              tooltip: tr('Önceki'),
              color: Colors.white,
              iconSize: 30,
              onPressed: music.tracks.isEmpty ? null : music.previous,
              icon: const Icon(Icons.skip_previous_rounded),
            ),
            _PlayButton(size: 62),
            IconButton(
              tooltip: tr('Sonraki'),
              color: Colors.white,
              iconSize: 30,
              onPressed: music.tracks.isEmpty ? null : () => music.next(),
              icon: const Icon(Icons.skip_next_rounded),
            ),
            if (cur != null)
              IconButton(
                key: const Key('muzik_kapat'),
                tooltip: tr('Müziği kapat'),
                color: Colors.white,
                onPressed: music.close,
                icon: const Icon(Icons.stop_circle_outlined),
              ),
          ],
        ),
        const SizedBox(height: 4),
        Row(children: [
          Icon(music.volume == 0 ? Icons.volume_off_rounded : Icons.volume_down_rounded, color: white70, size: 20),
          Expanded(
            child: SliderTheme(
              data: SliderTheme.of(context).copyWith(
                activeTrackColor: Colors.white,
                inactiveTrackColor: Colors.white.withValues(alpha: 0.18),
                thumbColor: Colors.white,
                trackHeight: 3,
              ),
              child: Slider(key: const Key('muzik_ses'), value: music.volume, onChanged: music.setVolume),
            ),
          ),
          Icon(Icons.volume_up_rounded, color: white70, size: 20),
        ]),
      ]),
    );
  }
}

/// Yuvarlak yeşil çal/duraklat düğmesi (yeşil zemin, beyaz simge).
class _PlayButton extends StatelessWidget {
  final double size;
  const _PlayButton({required this.size});

  @override
  Widget build(BuildContext context) {
    final music = MusicService.instance;
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Semantics(
      button: true,
      label: music.playing ? tr('Duraklat') : tr('Çal'),
      child: Material(
        color: NColors.buttonBg(dark),
        shape: const CircleBorder(),
        elevation: 4,
        child: InkWell(
          key: const Key('muzik_cal'),
          customBorder: const CircleBorder(),
          onTap: music.toggle,
          child: SizedBox(
            width: size,
            height: size,
            child: music.buffering
                ? const Padding(
                    padding: EdgeInsets.all(18),
                    child: CircularProgressIndicator(strokeWidth: 3, color: NColors.onGreen),
                  )
                : Icon(music.playing ? Icons.pause_rounded : Icons.play_arrow_rounded, color: NColors.onGreen, size: size * 0.55),
          ),
        ),
      ),
    );
  }
}

/// Bir parçanın kartı: yuvarlatılmış köşeler, çalan parça yeşil çerçeveli.
class _TrackCard extends StatelessWidget {
  final int index;
  final MusicTrack track;
  const _TrackCard({required this.index, required this.track});

  @override
  Widget build(BuildContext context) {
    final music = MusicService.instance;
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    final isCurrent = music.index == index;
    final green = NColors.buttonBg(dark);
    final progress = music.downloading[track.id];
    final isDownloaded = music.downloaded.contains(track.id);
    final muted = t.colorScheme.onSurface.withValues(alpha: dark ? 0.72 : 0.6);
    return Material(
      color: t.cardColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: BorderSide(
          color: isCurrent ? green : t.colorScheme.outlineVariant.withValues(alpha: 0.6),
          width: isCurrent ? 2 : 1,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        key: Key('parca_${track.id}'),
        onTap: () => isCurrent ? music.toggle() : music.play(index),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 6, 12),
          child: Row(children: [
            // Yeşil daire içinde beyaz simge.
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: isCurrent
                    ? LinearGradient(colors: [NColors.emerald, green], begin: Alignment.topLeft, end: Alignment.bottomRight)
                    : null,
                color: isCurrent ? null : NColors.on(context, NColors.deepEmerald).withValues(alpha: dark ? 0.16 : 0.1),
              ),
              child: Icon(
                isCurrent && music.playing ? Icons.graphic_eq_rounded : Icons.play_arrow_rounded,
                color: isCurrent ? NColors.onGreen : NColors.on(context, NColors.deepEmerald),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(track.title,
                    maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14.5)),
                const SizedBox(height: 2),
                Text(
                  [track.composer, if (track.seconds > 0) formatTrackTime(Duration(seconds: track.seconds))].join(' · '),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 12.5, color: muted),
                ),
              ]),
            ),
            if (progress != null)
              Padding(
                padding: const EdgeInsets.all(12),
                child: SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(strokeWidth: 2.5, value: progress == 0 ? null : progress),
                ),
              )
            else
              IconButton(
                tooltip: isDownloaded ? tr('Cihazdan sil') : tr('İndir (internetsiz çalsın)'),
                onPressed: () => isDownloaded ? music.removeDownload(track) : music.download(track),
                icon: Icon(
                  isDownloaded ? Icons.download_done_rounded : Icons.download_for_offline_outlined,
                  color: isDownloaded ? NColors.on(context, NColors.deepEmerald) : muted,
                ),
              ),
          ]),
        ),
      ),
    );
  }
}

/// Ayarlar ve Profil'deki "Müzik" kartı: bölümü açar, çalan parçayı gösterir.
class MusicEntryCard extends StatelessWidget {
  const MusicEntryCard({super.key});

  @override
  Widget build(BuildContext context) {
    final music = MusicService.instance;
    return ListenableBuilder(
      listenable: music,
      builder: (context, _) {
        final cur = music.current;
        return Card(
          clipBehavior: Clip.antiAlias,
          child: ListTile(
            key: const Key('muzik_karti'),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            leading: const SectionIcon(Section.music, size: 40),
            title: Text(tr('Müzik'), style: const TextStyle(fontWeight: FontWeight.w700)),
            subtitle: Text(cur == null
                ? tr('Beethoven, Mozart, Dede Efendi... Telifsiz eserler, çalışırken dinleyin')
                : tr('Çalıyor: {0}', ['${cur.composer} · ${cur.title}']),
                maxLines: 2, overflow: TextOverflow.ellipsis),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => MusicScreen.open(context),
          ),
        );
      },
    );
  }
}
