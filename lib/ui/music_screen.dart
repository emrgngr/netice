import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/music.dart';
import '../l10n/l10n.dart';
import 'music_find_screen.dart';
import 'section_icons.dart';
import 'service_cards.dart';
import 'theme.dart';
import 'widgets.dart';
import 'ad_slot.dart';
import '../core/ads.dart';

/// Hata kodunun kullanıcıya görünen açıklaması.
String musicErrorText(String code) => switch (code) {
      'indirilemedi' => tr('Parça indirilemedi. İnternet bağlantınızı kontrol edip yeniden deneyin.'),
      'aranamadi' => tr('Arama yapılamadı. İnternet bağlantınızı kontrol edip yeniden deneyin.'),
      _ => tr('Parça çalınamadı. Başka bir parça deneyin.'),
    };

/// Müzik bölümü: telifsiz ünlü eserler, kullanıcının çalma listeleri ve
/// "Müzik bul" ile eklenen parçalar. Bir parça başlatılınca uygulamada
/// gezinirken de çalmaya devam eder (alttaki yüzen çalar).
class MusicScreen extends StatefulWidget {
  /// Açılışta gösterilecek çalma listesi.
  final String? initialList;
  const MusicScreen({super.key, this.initialList});

  /// Müzik sayfası açıkken yüzen çalar gizlenir (aynı düğmeler sayfada var).
  static final visible = ValueNotifier<int>(0);

  static Future<void> open(BuildContext context) =>
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => const MusicScreen()));

  @override
  State<MusicScreen> createState() => _MusicScreenState();
}

/// Parçayı bir çalma listesine ekleme penceresi (yeni liste de açılabilir).
Future<void> addTrackToPlaylistDialog(BuildContext context, MusicTrack t) async {
  final music = MusicService.instance;
  final picked = await showDialog<Object>(
    context: context,
    builder: (ctx) => SimpleDialog(
      title: Text(tr('Çalma listesine ekle')),
      children: [
        for (final p in music.playlists)
          SimpleDialogOption(
            onPressed: () => Navigator.pop(ctx, p),
            child: Row(children: [
              Icon(p.trackIds.contains(t.id) ? Icons.check_circle_rounded : Icons.queue_music_rounded,
                  color: NColors.on(ctx, NColors.deepEmerald)),
              const SizedBox(width: 12),
              Expanded(child: Text(p.name)),
              Text('${p.trackIds.length}'),
            ]),
          ),
        SimpleDialogOption(
          key: const Key('liste_yeni_pencere'),
          onPressed: () => Navigator.pop(ctx, 'yeni'),
          child: Row(children: [
            Icon(Icons.add_rounded, color: NColors.on(ctx, NColors.deepEmerald)),
            const SizedBox(width: 12),
            Text(tr('Yeni çalma listesi'), style: const TextStyle(fontWeight: FontWeight.w700)),
          ]),
        ),
      ],
    ),
  );
  if (!context.mounted || picked == null) return;
  if (picked is MusicPlaylist) {
    music.addToPlaylist(picked, t);
    toast(context, tr('"{0}" listesine eklendi.', [picked.name]));
  } else {
    final name = await askPlaylistName(context);
    if (name == null || !context.mounted) return;
    final p = music.createPlaylist(name, trackIds: [t.id]);
    toast(context, tr('"{0}" listesine eklendi.', [p.name]));
  }
}

/// Liste adı sorar (yeni liste ya da yeniden adlandırma).
Future<String?> askPlaylistName(BuildContext context, {String initial = ''}) {
  final c = TextEditingController(text: initial);
  return showDialog<String>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(initial.isEmpty ? tr('Yeni çalma listesi') : tr('Listeyi yeniden adlandır')),
      content: TextField(
        key: const Key('liste_adi'),
        controller: c,
        autofocus: true,
        decoration: InputDecoration(hintText: tr('Örn. Sabah çalışması')),
        onSubmitted: (v) => Navigator.pop(ctx, v),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx), child: Text(tr('Vazgeç'))),
        FilledButton(key: const Key('liste_kaydet'), onPressed: () => Navigator.pop(ctx, c.text), child: Text(tr('Kaydet'))),
      ],
    ),
  );
}

class _MusicScreenState extends State<MusicScreen> {
  final music = MusicService.instance;

  /// Gösterilen liste: null tüm müzikler, yoksa çalma listesinin kimliği.
  String? _view;

  @override
  void initState() {
    super.initState();
    _view = widget.initialList;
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
                title: Text([if (t.composer.isNotEmpty) t.composer, t.title].join(' · '),
                    style: const TextStyle(fontWeight: FontWeight.w700)),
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

  Future<void> _newList() async {
    final name = await askPlaylistName(context);
    if (name == null || !mounted) return;
    final p = music.createPlaylist(name);
    setState(() => _view = p.id);
  }

  Future<void> _listMenu(MusicPlaylist p, String action) async {
    switch (action) {
      case 'cal':
        final q = [for (final id in p.trackIds) ?music.byId(id)];
        if (q.isNotEmpty) await music.play(music.tracks.indexOf(q.first), fromList: p.id);
      case 'ad':
        final name = await askPlaylistName(context, initial: p.name);
        if (name != null) music.renamePlaylist(p, name);
      case 'indir':
        music.downloadAll([for (final id in p.trackIds) ?music.byId(id)]);
      case 'sil':
        final ok = await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: Text(tr('Liste silinsin mi?')),
            content: Text(tr('"{0}" listesi silinir. Parçalar müzik bölümünde kalır.', [p.name])),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(tr('Vazgeç'))),
              FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(tr('Sil'))),
            ],
          ),
        );
        if (ok == true) {
          music.deletePlaylist(p);
          if (mounted) setState(() => _view = null);
        }
    }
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
        final view = music.playlistById(_view);
        final green = NColors.buttonBg(dark);
        Widget grid(Iterable<MusicTrack> list) => AutoGrid(minItemWidth: 320, children: [
              for (final track in list) _TrackCard(track: track, inList: view),
            ]);
        return Scaffold(
          bottomNavigationBar: const AdBannerBar(AdPage.music),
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
                              tr('Tüm kayıtlar telifsizdir. Bir parçayı ilk çalışınızda cihaza iner; sonra internetsiz de çalar.'),
                              style: TextStyle(fontSize: 13, color: muted),
                            ),
                          ),
                        ]),
                        const SizedBox(height: 12),
                        Wrap(spacing: 8, runSpacing: 8, crossAxisAlignment: WrapCrossAlignment.center, children: [
                          FilledButton.icon(
                            key: const Key('muzik_bul'),
                            style: FilledButton.styleFrom(backgroundColor: green, foregroundColor: NColors.onGreen),
                            onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const MusicFindScreen())),
                            icon: const Icon(Icons.travel_explore_rounded, size: 20),
                            label: Text(tr('Telifsiz müzik bul')),
                          ),
                          OutlinedButton.icon(
                            key: const Key('liste_yeni'),
                            onPressed: _newList,
                            icon: const Icon(Icons.playlist_add_rounded, size: 20),
                            label: Text(tr('Yeni çalma listesi')),
                          ),
                          if (music.tracks.isNotEmpty && !allDownloaded)
                            OutlinedButton.icon(
                              key: const Key('muzik_tumunu_indir'),
                              onPressed: music.downloading.isNotEmpty ? null : () => music.downloadAll(),
                              icon: const Icon(Icons.download_rounded, size: 18),
                              label: Text(total > 0 ? tr('Tümünü indir ({0} MB)', [_mb(total)]) : tr('Tümünü indir')),
                            ),
                          if (music.downloaded.isNotEmpty)
                            Text(
                              tr('Cihazda: {0} parça, {1} MB', [music.downloaded.length, _mb(music.downloadedBytes)]),
                              style: TextStyle(fontSize: 12.5, color: muted),
                            ),
                        ]),
                        const SizedBox(height: 14),
                        // Çalma listeleri: "Tüm müzikler" ve kullanıcının listeleri.
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(children: [
                            ChoiceChip(
                              key: const Key('liste_tumu'),
                              selected: _view == null,
                              onSelected: (_) => setState(() => _view = null),
                              avatar: const Icon(Icons.library_music_rounded, size: 18),
                              label: Text(tr('Tüm müzikler ({0})', [music.tracks.length])),
                            ),
                            for (final p in music.playlists) ...[
                              const SizedBox(width: 8),
                              ChoiceChip(
                                key: Key('liste_${p.id}'),
                                selected: _view == p.id,
                                onSelected: (_) => setState(() => _view = p.id),
                                avatar: Icon(
                                  music.queueListId == p.id && music.playing ? Icons.graphic_eq_rounded : Icons.queue_music_rounded,
                                  size: 18,
                                ),
                                label: Text('${p.name} (${p.trackIds.length})'),
                              ),
                            ],
                          ]),
                        ),
                        if (music.tracks.isEmpty && music.loading)
                          const Padding(padding: EdgeInsets.all(40), child: Center(child: CircularProgressIndicator()))
                        else if (music.tracks.isEmpty)
                          _EmptyState(failed: music.loadFailed, onRetry: () => music.loadList(force: true))
                        else if (view != null) ...[
                          SectionTitle(
                            view.name,
                            trailing: PopupMenuButton<String>(
                              key: const Key('liste_menu'),
                              tooltip: tr('Liste seçenekleri'),
                              onSelected: (a) => _listMenu(view, a),
                              itemBuilder: (_) => [
                                PopupMenuItem(value: 'cal', child: Text(tr('Bu listeyi çal'))),
                                PopupMenuItem(value: 'ad', child: Text(tr('Yeniden adlandır'))),
                                PopupMenuItem(value: 'indir', child: Text(tr('Listeyi cihaza indir'))),
                                PopupMenuItem(value: 'sil', child: Text(tr('Listeyi sil'))),
                              ],
                            ),
                          ),
                          if (view.trackIds.isEmpty)
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 24),
                              child: Text(
                                tr('Liste boş. Parçaların yanındaki ⋮ düğmesinden "Çalma listesine ekle"yi seçin ya da "Telifsiz müzik bul" ile yeni parçalar ekleyin.'),
                                textAlign: TextAlign.center,
                                style: TextStyle(color: muted),
                              ),
                            )
                          else ...[
                            Align(
                              alignment: AlignmentDirectional.centerStart,
                              child: FilledButton.icon(
                                key: const Key('liste_cal'),
                                style: FilledButton.styleFrom(backgroundColor: green, foregroundColor: NColors.onGreen),
                                onPressed: () => _listMenu(view, 'cal'),
                                icon: const Icon(Icons.play_arrow_rounded),
                                label: Text(tr('Bu listeyi çal')),
                              ),
                            ),
                            const SizedBox(height: 12),
                            grid([for (final id in view.trackIds) ?music.byId(id)]),
                          ],
                        ] else
                          for (final (kind, title) in [
                            ('bati', tr('Batı klasik müziği')),
                            ('turk', tr('Klasik Türk müziği')),
                            ('bulunan', tr('Bulduğunuz müzikler')),
                          ])
                            if (music.tracks.any((x) => x.kind == kind)) ...[
                              SectionTitle(title),
                              grid(music.tracks.where((x) => x.kind == kind)),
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

  // Sabit (const) bir parça olduğu için üstteki sayfa yenilenince yeniden
  // çizilmez; ses düzeyi, ilerleme ve çalma durumu değiştikçe kendisi yenilenir.
  @override
  Widget build(BuildContext context) =>
      ListenableBuilder(listenable: MusicService.instance, builder: (context, _) => _content(context));

  Widget _content(BuildContext context) {
    final music = MusicService.instance;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final cur = music.current;
    final dur = music.duration.inMilliseconds > 0 ? music.duration : Duration(seconds: cur?.seconds ?? 0);
    final pos = music.position > dur ? dur : music.position;
    final white70 = Colors.white.withValues(alpha: 0.78);
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 14),
      decoration: BoxDecoration(
        gradient: NDesign.heroOf(context),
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
              if (cur != null && music.buffering && music.downloading.containsKey(cur.id))
                Text(
                  tr('Hazırlanıyor… %{0}', [((music.downloading[cur.id] ?? 0) * 100).round()]),
                  style: TextStyle(color: white70, fontSize: 13.5),
                )
              else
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
            IconButton(
              key: const Key('muzik_tekrar'),
              tooltip: tr('Bu parçayı tekrarla'),
              color: music.repeatOne ? NColors.emerald : Colors.white.withValues(alpha: 0.8),
              onPressed: () => music.setRepeatOne(!music.repeatOne),
              icon: Icon(music.repeatOne ? Icons.repeat_one_on_rounded : Icons.repeat_one_rounded),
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
        if (music.error != null) ...[
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(color: NColors.coral.withValues(alpha: 0.22), borderRadius: BorderRadius.circular(14)),
            child: Row(children: [
              const Icon(Icons.wifi_off_rounded, color: Colors.white, size: 18),
              const SizedBox(width: 8),
              Expanded(
                child: Text(musicErrorText(music.error!), style: const TextStyle(color: Colors.white, fontSize: 13)),
              ),
            ]),
          ),
        ],
        const SizedBox(height: 4),
        Row(children: [
          IconButton(
            key: const Key('muzik_kis'),
            tooltip: tr('Sesi kıs'),
            onPressed: () => music.stepVolume(-1),
            icon: Icon(music.volume == 0 ? Icons.volume_off_rounded : Icons.volume_down_rounded, color: white70, size: 22),
          ),
          Expanded(
            child: SliderTheme(
              data: SliderTheme.of(context).copyWith(
                activeTrackColor: Colors.white,
                inactiveTrackColor: Colors.white.withValues(alpha: 0.18),
                thumbColor: Colors.white,
                trackHeight: 3,
              ),
              child: Slider(
                key: const Key('muzik_ses'),
                value: music.volume,
                divisions: 100,
                label: '%${(music.volume * 100).round()}',
                onChanged: music.setVolume,
              ),
            ),
          ),
          IconButton(
            key: const Key('muzik_ac'),
            tooltip: tr('Sesi aç'),
            onPressed: () => music.stepVolume(1),
            icon: Icon(Icons.volume_up_rounded, color: white70, size: 22),
          ),
          SizedBox(
            width: 44,
            child: Text('%${(music.volume * 100).round()}',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w700)),
          ),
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
/// Sağdaki ⋮ menüsünden listeye ekleme, indirme ve silme yapılır.
class _TrackCard extends StatelessWidget {
  final MusicTrack track;

  /// Kart bir çalma listesinin içinde mi gösteriliyor.
  final MusicPlaylist? inList;
  const _TrackCard({required this.track, this.inList});

  @override
  Widget build(BuildContext context) {
    final music = MusicService.instance;
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    final isCurrent = music.current?.id == track.id;
    final green = NColors.buttonBg(dark);
    final progress = music.downloading[track.id];
    final isDownloaded = music.downloaded.contains(track.id);
    final muted = t.colorScheme.onSurface.withValues(alpha: dark ? 0.72 : 0.6);
    final index = music.tracks.indexOf(track);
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
        onTap: () => isCurrent ? music.toggle() : music.play(index, fromList: inList?.id ?? ''),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 2, 12),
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
              child: isCurrent && music.buffering
                  ? const Padding(
                      padding: EdgeInsets.all(13),
                      child: CircularProgressIndicator(strokeWidth: 2.4, color: NColors.onGreen),
                    )
                  : Icon(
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
                  [
                    if (track.composer.isNotEmpty) track.composer,
                    if (track.seconds > 0) formatTrackTime(Duration(seconds: track.seconds)),
                  ].join(' · '),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 12.5, color: muted),
                ),
              ]),
            ),
            if (progress != null)
              Padding(
                padding: const EdgeInsets.all(10),
                child: SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(strokeWidth: 2.5, value: progress == 0 ? null : progress),
                ),
              )
            else if (isDownloaded)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: Icon(Icons.download_done_rounded, size: 20, color: NColors.on(context, NColors.deepEmerald)),
              ),
            PopupMenuButton<String>(
              key: Key('parca_menu_${track.id}'),
              tooltip: tr('Seçenekler'),
              icon: Icon(Icons.more_vert_rounded, color: muted),
              onSelected: (a) async {
                switch (a) {
                  case 'liste':
                    await addTrackToPlaylistDialog(context, track);
                  case 'cikar':
                    if (inList != null) music.removeFromPlaylist(inList!, track);
                  case 'yukari':
                    if (inList != null) {
                      final i = inList!.trackIds.indexOf(track.id);
                      music.movePlaylistTrack(inList!, i, i - 1);
                    }
                  case 'asagi':
                    if (inList != null) {
                      final i = inList!.trackIds.indexOf(track.id);
                      music.movePlaylistTrack(inList!, i, i + 1);
                    }
                  case 'indir':
                    music.download(track);
                  case 'sil':
                    music.removeDownload(track);
                  case 'kaldir':
                    music.removeFound(track);
                  case 'kaynak':
                    launchUrl(Uri.parse(track.source), mode: LaunchMode.externalApplication);
                }
              },
              itemBuilder: (_) => [
                PopupMenuItem(value: 'liste', child: Text(tr('Çalma listesine ekle'))),
                if (inList != null) ...[
                  PopupMenuItem(value: 'yukari', child: Text(tr('Yukarı taşı'))),
                  PopupMenuItem(value: 'asagi', child: Text(tr('Aşağı taşı'))),
                  PopupMenuItem(value: 'cikar', child: Text(tr('Listeden çıkar'))),
                ],
                if (!isDownloaded) PopupMenuItem(value: 'indir', child: Text(tr('İndir (internetsiz çalsın)'))),
                if (isDownloaded) PopupMenuItem(value: 'sil', child: Text(tr('Cihazdan sil'))),
                if (track.found) PopupMenuItem(value: 'kaldir', child: Text(tr('Müzik bölümünden kaldır'))),
                if (track.source.isNotEmpty) PopupMenuItem(value: 'kaynak', child: Text(tr('Kaynağı ve lisansı gör'))),
              ],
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
