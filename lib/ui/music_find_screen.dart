import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/music.dart';
import '../l10n/l10n.dart';
import 'music_screen.dart' show MusicScreen, addTrackToPlaylistDialog, musicErrorText;
import 'service_cards.dart';
import 'theme.dart';
import 'widgets.dart';
import 'ad_slot.dart';
import '../core/ads.dart';

/// Konunun kullanıcıya görünen adı.
String musicTopicName(String key) => switch (key) {
      'piyano' => tr('Klasik piyano'),
      'senfoni' => tr('Senfoni ve orkestra'),
      'barok' => tr('Barok'),
      'yayli' => tr('Yaylı sazlar'),
      'gitar' => tr('Klasik gitar'),
      'opera' => tr('Opera ve uvertür'),
      'turk' => tr('Türk müziği'),
      'marslar' => tr('Marşlar'),
      'caz' => tr('Eski caz ve ragtime'),
      'halk' => tr('Halk müziği'),
      'sakin' => tr('Sakin ve dinlendirici'),
      'koro' => tr('Koro'),
      _ => key,
    };

IconData _topicIcon(String key) => switch (key) {
      'piyano' => Icons.piano_rounded,
      'senfoni' => Icons.speaker_group_rounded,
      'barok' => Icons.account_balance_rounded,
      'yayli' => Icons.music_note_rounded,
      'gitar' => Icons.queue_music_rounded,
      'opera' => Icons.theater_comedy_rounded,
      'turk' => Icons.mosque_rounded,
      'marslar' => Icons.military_tech_rounded,
      'caz' => Icons.nightlife_rounded,
      'halk' => Icons.forest_rounded,
      'sakin' => Icons.spa_rounded,
      'koro' => Icons.groups_rounded,
      _ => Icons.music_note_rounded,
    };

/// Telifsiz müzik bul: Wikimedia Commons'ta yalnız kamu malı (Public domain)
/// ya da CC0 lisanslı kayıtları arar. Kullanıcı parçaları tek tek ekler ya da
/// "Otomatik bul ve ekle" ile seçtiği konudan parçalar kendiliğinden bulunur,
/// indirilir ve o konunun adını taşıyan çalma listesine konur.
class MusicFindScreen extends StatefulWidget {
  const MusicFindScreen({super.key});

  @override
  State<MusicFindScreen> createState() => _MusicFindScreenState();
}

class _MusicFindScreenState extends State<MusicFindScreen> {
  final music = MusicService.instance;
  final _q = TextEditingController();
  String _topic = MusicTopic.all.first.key;
  List<MusicTrack>? _results;
  bool _searching = false;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    // Müzik sayfası altta açık kalsa da bu sayfada yüzen çalar görünsün.
    scheduleMicrotask(() => MusicScreen.visible.value--);
    music.loadList();
    _searchTopic();
  }

  @override
  void dispose() {
    scheduleMicrotask(() => MusicScreen.visible.value++);
    _q.dispose();
    super.dispose();
  }

  MusicTopic get _selected => MusicTopic.all.firstWhere((t) => t.key == _topic);

  Future<void> _run(String query) async {
    setState(() {
      _searching = true;
      _failed = false;
    });
    try {
      final r = await music.search(query);
      if (!mounted) return;
      setState(() => _results = r);
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    } finally {
      if (mounted) setState(() => _searching = false);
    }
  }

  void _searchTopic() => _run(_selected.query);

  void _searchText() {
    final q = _q.text.trim();
    if (q.isEmpty) return _searchTopic();
    _run(q);
  }

  Future<void> _auto() async {
    final name = musicTopicName(_topic);
    final n = await music.discover(_selected, name);
    if (!mounted) return;
    if (n > 0) {
      toast(context, tr('{0} yeni parça bulundu ve "{1}" listesine eklendi. İndirme sürüyor.', [n, name]));
    } else if (n == 0) {
      toast(context, tr('Bu konuda eklenmemiş yeni parça bulunamadı. Başka bir konu deneyin.'));
    } else {
      toast(context, musicErrorText('aranamadi'));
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
        final green = NColors.buttonBg(dark);
        final results = _results;
        return Scaffold(
          bottomNavigationBar: const AdBannerBar(AdPage.musicFind),
          appBar: AppBar(title: Text(tr('Telifsiz müzik bul'))),
          body: Watermark(
            child: ListView(
              padding: EdgeInsets.fromLTRB(16, 8, 16, 40 + MediaQuery.paddingOf(context).bottom),
              children: [
                Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1100),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                      Text(
                        tr('Wikimedia Commons\'ta yalnız kamu malı (Public domain) ya da CC0 lisanslı kayıtlar aranır: ücretsizdir, telif ödenmez. Bulduğunuz parçalar müzik bölümüne eklenir ve cihaza iner.'),
                        style: TextStyle(fontSize: 13.5, color: muted, height: 1.4),
                      ),
                      const SizedBox(height: 14),
                      TextField(
                        key: const Key('muzik_ara'),
                        controller: _q,
                        textInputAction: TextInputAction.search,
                        onSubmitted: (_) => _searchText(),
                        decoration: InputDecoration(
                          prefixIcon: const Icon(Icons.search_rounded),
                          hintText: tr('Besteci, eser ya da tür yazın (ör. Chopin, vals, ney)'),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(18)),
                          suffixIcon: IconButton(
                            tooltip: tr('Ara'),
                            onPressed: _searchText,
                            icon: const Icon(Icons.arrow_forward_rounded),
                          ),
                        ),
                      ),
                      SectionTitle(tr('Konular')),
                      Wrap(spacing: 8, runSpacing: 8, children: [
                        for (final topic in MusicTopic.all)
                          ChoiceChip(
                            key: Key('konu_${topic.key}'),
                            selected: _topic == topic.key,
                            avatar: Icon(_topicIcon(topic.key), size: 18),
                            label: Text(musicTopicName(topic.key)),
                            onSelected: (_) {
                              setState(() => _topic = topic.key);
                              _q.clear();
                              _searchTopic();
                            },
                          ),
                      ]),
                      const SizedBox(height: 14),
                      // Otomatik bul: konudan yeni parçaları bulup indirir ve listeye koyar.
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(gradient: NDesign.heroOf(context), borderRadius: BorderRadius.circular(24)),
                        child: Row(children: [
                          const Icon(Icons.auto_awesome_rounded, color: Colors.white, size: 30),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                              Text(tr('Otomatik bul ve ekle'),
                                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 16)),
                              const SizedBox(height: 2),
                              Text(
                                tr('"{0}" konusundan 8 yeni telifsiz parça bulunur, indirilir ve aynı adlı çalma listesine konur.',
                                    [musicTopicName(_topic)]),
                                style: TextStyle(color: Colors.white.withValues(alpha: 0.8), fontSize: 13),
                              ),
                            ]),
                          ),
                          const SizedBox(width: 10),
                          FilledButton(
                            key: const Key('otomatik_bul'),
                            style: FilledButton.styleFrom(backgroundColor: green, foregroundColor: NColors.onGreen),
                            onPressed: music.discovering != null ? null : _auto,
                            child: music.discovering != null
                                ? const SizedBox(
                                    width: 18,
                                    height: 18,
                                    child: CircularProgressIndicator(strokeWidth: 2.2, color: NColors.onGreen),
                                  )
                                : Text(tr('Bul ve ekle')),
                          ),
                        ]),
                      ),
                      SectionTitle(_q.text.trim().isEmpty ? musicTopicName(_topic) : tr('Arama sonuçları')),
                      if (_searching)
                        const Padding(padding: EdgeInsets.all(40), child: Center(child: CircularProgressIndicator()))
                      else if (_failed)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 24),
                          child: Column(children: [
                            Text(musicErrorText('aranamadi'), textAlign: TextAlign.center),
                            if ((music.lastSearchError ?? '').isNotEmpty)
                              Padding(
                                padding: const EdgeInsets.only(top: 6),
                                child: SelectableText(music.lastSearchError!,
                                    textAlign: TextAlign.center, style: TextStyle(color: muted, fontSize: 12)),
                              ),
                            const SizedBox(height: 10),
                            FilledButton.icon(
                              onPressed: _searchText,
                              icon: const Icon(Icons.refresh_rounded),
                              label: Text(tr('Yeniden dene')),
                            ),
                          ]),
                        )
                      else if (results != null && results.isEmpty)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 24),
                          child: Text(tr('Telifsiz kayıt bulunamadı. Başka bir sözcük deneyin.'),
                              textAlign: TextAlign.center, style: TextStyle(color: muted)),
                        )
                      else if (results != null)
                        AutoGrid(minItemWidth: 320, children: [
                          for (final r in results) _ResultCard(track: r),
                        ]),
                    ]),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _ResultCard extends StatelessWidget {
  final MusicTrack track;
  const _ResultCard({required this.track});

  @override
  Widget build(BuildContext context) {
    final music = MusicService.instance;
    final t = Theme.of(context);
    final dark = t.brightness == Brightness.dark;
    final muted = t.colorScheme.onSurface.withValues(alpha: dark ? 0.72 : 0.6);
    final added = music.inLibrary(track);
    final progress = music.downloading[track.id];
    final isCurrent = music.current?.id == track.id;
    final accent = NColors.on(context, NColors.deepEmerald);
    return Material(
      color: t.cardColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: BorderSide(color: t.colorScheme.outlineVariant.withValues(alpha: 0.6)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 10, 6, 10),
        child: Row(children: [
          // Dinle: parçayı ekler ve çalar.
          Material(
            color: NColors.buttonBg(dark),
            shape: const CircleBorder(),
            child: InkWell(
              key: Key('bulunan_cal_${track.id}'),
              customBorder: const CircleBorder(),
              onTap: () async {
                await music.addFound(track, downloadNow: false);
                await music.play(music.tracks.indexWhere((x) => x.id == track.id), fromList: '');
              },
              child: SizedBox(
                width: 44,
                height: 44,
                child: isCurrent && music.buffering
                    ? const Padding(
                        padding: EdgeInsets.all(12),
                        child: CircularProgressIndicator(strokeWidth: 2.4, color: NColors.onGreen),
                      )
                    : Icon(isCurrent && music.playing ? Icons.graphic_eq_rounded : Icons.play_arrow_rounded,
                        color: NColors.onGreen),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(track.title, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w800)),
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
              const SizedBox(height: 4),
              InkWell(
                onTap: track.source.isEmpty ? null : () => launchUrl(Uri.parse(track.source), mode: LaunchMode.externalApplication),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Icon(Icons.verified_rounded, size: 14, color: accent),
                  const SizedBox(width: 4),
                  Text(track.license, style: TextStyle(fontSize: 11.5, color: accent, fontWeight: FontWeight.w700)),
                ]),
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
              key: Key('bulunan_ekle_${track.id}'),
              tooltip: added ? tr('Çalma listesine ekle') : tr('Müzik bölümüne ekle'),
              onPressed: () async {
                if (!added) {
                  await music.addFound(track);
                  if (context.mounted) toast(context, tr('"{0}" müzik bölümüne eklendi.', [track.title]));
                } else {
                  await addTrackToPlaylistDialog(context, track);
                }
              },
              icon: Icon(added ? Icons.playlist_add_rounded : Icons.add_circle_outline_rounded, color: added ? accent : muted),
            ),
        ]),
      ),
    );
  }
}
