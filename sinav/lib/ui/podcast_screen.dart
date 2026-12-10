import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

import '../core/library.dart';
import '../core/podcast.dart';
import '../core/podcast_player.dart';
import '../core/pro.dart';
import '../core/studio_voice.dart';
import 'pro_screen.dart';
import 'scope.dart';
import 'theme.dart';
import 'widgets.dart';
import '../l10n/l10n.dart';

/// Podcast oynatıcı ekranı: o an okunan cümle büyük yazılır, bölüm listesiyle
/// istenen yere atlanır. Ekran kapatılabilir; kulaklık düğmeleri çalışır.
class PodcastScreen extends StatefulWidget {
  final PodcastEpisode episode;
  final bool restart;
  final bool autoplay;
  const PodcastScreen({super.key, required this.episode, this.restart = false, this.autoplay = true});

  @override
  State<PodcastScreen> createState() => _PodcastScreenState();
}

class _PodcastScreenState extends State<PodcastScreen> {
  PodcastPlayer? player;

  @override
  void initState() {
    super.initState();
    PodcastPlayer.get().then((p) async {
      if (!mounted) return;
      setState(() => player = p);
      unawaited(StudioVoice.instance.attach(widget.episode));
      await p.open(widget.episode, restart: widget.restart, autoplay: widget.autoplay);
    });
  }

  @override
  Widget build(BuildContext context) {
    final p = player;
    if (p == null) return Scaffold(appBar: AppBar(), body: const Center(child: CircularProgressIndicator()));
    return ValueListenableBuilder<int>(
      valueListenable: p.revision,
      builder: (context, _, _) => _body(context, p),
    );
  }

  Widget _body(BuildContext context, PodcastPlayer p) {
    final c = context.c;
    final e = p.episode ?? widget.episode;
    final ch = p.episode == null ? 0 : p.chapter;
    final ln = p.episode == null ? 0 : p.line;
    final line = e.chapters[ch].lines[ln];
    final total = e.estimate.inSeconds.clamp(1, 1 << 30);
    final at = e.elapsed(ch, ln).inSeconds;
    final lib = Library.instance;
    final wide = MediaQuery.sizeOf(context).width >= 900;

    final playerCard = SCard(
      gradient: heroGradient(c),
      radius: 28,
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 14),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [
          Pill('${ch + 1}/${e.chapters.length} · ${trUpper(e.chapters[ch].title)}',
              bg: Colors.white.withValues(alpha: .14), fg: Colors.white),
          const Spacer(),
          Icon(Icons.headphones_rounded, color: Colors.white.withValues(alpha: .7), size: 20),
        ]),
        const SizedBox(height: 18),
        SizedBox(
          height: 150,
          child: Center(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: Text(
                line.text,
                key: ValueKey('$ch/$ln'),
                textAlign: TextAlign.center,
                maxLines: 6,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: line.second && lib.twoVoices ? const Color(0xFFFBCFE8) : Colors.white,
                  fontSize: 19,
                  height: 1.4,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: at / total,
            minHeight: 6,
            backgroundColor: Colors.white.withValues(alpha: .16),
            valueColor: AlwaysStoppedAnimation(c.acc2),
          ),
        ),
        const SizedBox(height: 6),
        Row(children: [
          Text(fmtDuration(at), style: TextStyle(color: Colors.white.withValues(alpha: .75), fontSize: 12.5)),
          const Spacer(),
          Text('-${fmtDuration((total - at).clamp(0, total))}', style: TextStyle(color: Colors.white.withValues(alpha: .75), fontSize: 12.5)),
        ]),
        const SizedBox(height: 6),
        Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
          _RoundBtn(Icons.skip_previous_rounded, tr('Önceki bölüm'), p.skipToPrevious),
          _RoundBtn(Icons.fast_rewind_rounded, tr('Geri'), () => p.step(-2)),
          _PlayBtn(playing: p.playing, onTap: () => p.playing ? p.pause() : p.play()),
          _RoundBtn(Icons.fast_forward_rounded, tr('İleri'), () => p.step(2)),
          _RoundBtn(Icons.skip_next_rounded, tr('Sonraki bölüm'), p.skipToNext),
        ]),
      ]),
    );

    final options = Wrap(spacing: 8, runSpacing: 8, children: [
      _Chip(
        icon: Icons.speed_rounded,
        label: '${_speedText(lib.speed)}x',
        onTap: () async {
          final v = await _pick<double>(context, tr('Dinleme hızı'), {for (final s in const [.75, 1.0, 1.25, 1.5, 1.75, 2.0]) s: '${_speedText(s)}x'}, lib.speed);
          if (v != null) p.setSpeed(v);
        },
      ),
      _Chip(
        icon: Icons.bedtime_outlined,
        label: p.sleepAtChapterEnd
            ? tr('Bölüm sonunda')
            : p.sleepAt == null
                ? tr('Uyku zamanlayıcı')
                : tr('{0} dk sonra', [p.sleepAt!.difference(DateTime.now()).inMinutes + 1]),
        onTap: () async {
          final v = await _pick<int>(context, tr('Uyku zamanlayıcı'), {0: tr('Kapalı'), -1: tr('Bu bölüm bitince'), 10: tr('10 dakika'), 15: tr('15 dakika'), 30: tr('30 dakika'), 45: tr('45 dakika'), 60: tr('1 saat')}, null);
          if (v == null) return;
          if (v == 0) {
            p.cancelSleep();
          } else if (v < 0) {
            p.sleepIn(null, chapterEnd: true);
          } else {
            p.sleepIn(Duration(minutes: v));
          }
        },
      ),
      _Chip(
        icon: lib.twoVoices ? Icons.record_voice_over_rounded : Icons.person_outline_rounded,
        label: lib.twoVoices ? tr('İki sesli') : tr('Tek ses'),
        onTap: () {
          lib.setTwoVoices(!lib.twoVoices);
          unawaited(StudioVoice.instance.attach(e));
          setState(() {});
        },
      ),
      _Chip(
        icon: Icons.tune_rounded,
        label: tr('Telefon sesleri'),
        onTap: () => _voices(context, p),
      ),
      _Chip(
        icon: Icons.ios_share_rounded,
        label: tr('Metni paylaş'),
        onTap: () => SharePlus.instance.share(ShareParams(text: e.transcript, subject: e.title)),
      ),
    ]);

    final chapters = Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      SectionTitle(tr('Bölümler')),
      for (var i = 0; i < e.chapters.length; i++)
        Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: SCard(
            color: i == ch ? c.emSoft : null,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
            onTap: () => p.goToChapter(i),
            child: Row(children: [
              SizedBox(
                width: 26,
                child: i == ch && p.playing
                    ? Icon(Icons.graphic_eq_rounded, color: c.em, size: 20)
                    : Text('${i + 1}', style: TextStyle(color: c.mute, fontWeight: FontWeight.w800)),
              ),
              const SizedBox(width: 8),
              Expanded(child: Text(e.chapters[i].title, style: TextStyle(color: c.ink, fontWeight: i == ch ? FontWeight.w800 : FontWeight.w600))),
              Text(fmtDuration((e.elapsed(i + 1 < e.chapters.length ? i + 1 : i, i + 1 < e.chapters.length ? 0 : e.chapters[i].lines.length) - e.elapsed(i, 0)).inSeconds),
                  style: TextStyle(color: c.mute, fontSize: 12.5)),
            ]),
          ),
        ),
    ]);

    final tip = Text(
      tr('Ekranı kapatabilir, başka uygulamaya geçebilirsin; dinleme sürer. Kulaklıktaki düğmeyle durdurup devam ettirebilirsin. Kaldığın yer kaydedilir.'),
      textAlign: TextAlign.center,
      style: TextStyle(color: c.mute, fontSize: 12.5, height: 1.4),
    );

    return Scaffold(
      appBar: AppBar(title: Text(e.title, maxLines: 1, overflow: TextOverflow.ellipsis)),
      body: wide
          ? Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1100),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Expanded(
                    flex: 6,
                    child: ListView(padding: const EdgeInsets.all(24), children: [
                      if (p.problem != null) _Problem(p.problem!),
                      playerCard,
                      const SizedBox(height: 12),
                      _StudioCard(episode: e),
                      const SizedBox(height: 16),
                      options,
                      const SizedBox(height: 16),
                      tip,
                    ]),
                  ),
                  Expanded(flex: 4, child: ListView(padding: const EdgeInsets.fromLTRB(0, 12, 24, 24), children: [chapters])),
                ]),
              ),
            )
          : PageBody(max: 620, children: [
              if (p.problem != null) _Problem(p.problem!),
              playerCard,
              const SizedBox(height: 12),
              _StudioCard(episode: e),
              const SizedBox(height: 14),
              options,
              chapters,
              const SizedBox(height: 8),
              tip,
            ]),
    );
  }

  /// Öğretmen (A) ve öğrenci (B) sesini seçme; her ses "Dinle" ile denenir.
  Future<void> _voices(BuildContext context, PodcastPlayer p) async {
    final list = await p.voices();
    if (!context.mounted) return;
    final lib = Library.instance;
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(builder: (ctx, set) {
        final c = ctx.c;
        Widget section(String title, bool a) {
          final cur = a ? lib.voiceA : lib.voiceB;
          return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Padding(padding: const EdgeInsets.fromLTRB(4, 12, 4, 4), child: Text(title, style: TextStyle(fontWeight: FontWeight.w800, color: c.ink))),
            RadioGroup<String>(
              groupValue: cur,
              onChanged: (v) {
                lib.setVoices(a: a ? v : null, b: a ? null : v);
                p.resetVoices();
                set(() {});
              },
              child: Column(children: [
                RadioListTile<String>(dense: true, value: '', title: Text(tr('Otomatik (en doğal ses)'))),
                for (var i = 0; i < list.length; i++)
                  RadioListTile<String>(
                    dense: true,
                    value: list[i].name,
                    enabled: !list[i].notInstalled,
                    title: Text(list[i].label(i), style: TextStyle(color: c.ink)),
                    subtitle: list[i].notInstalled ? Text(tr('İndirilmemiş')) : null,
                    secondary: IconButton(
                      tooltip: tr('Dinle'),
                      icon: Icon(Icons.play_circle_outline_rounded, color: c.accInk),
                      onPressed: list[i].notInstalled
                          ? null
                          : () => p.preview(list[i], a ? tr('Merhaba, bugün bu konuyu birlikte özetleyeceğiz.') : tr('Harika, peki sınavda en çok neresi soruluyor?')),
                    ),
                  ),
              ]),
            ),
          ]);
        }

        return SafeArea(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(ctx).height * .85),
            child: ListView(padding: const EdgeInsets.fromLTRB(16, 0, 16, 20), shrinkWrap: true, children: [
              Text(tr('Podcast sesleri'), style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: c.ink)),
              const SizedBox(height: 6),
              Text(
                list.isEmpty
                    ? tr('Cihazında seçilebilir Türkçe ses bulunamadı. Telefon ayarlarında "Metin okuma" bölümünden Türkçe sesi indirebilirsin.')
                    : tr('Daha doğal ses için: Ayarlar › Erişilebilirlik › Metin okuma (iPhone: Konuşulan içerik › Sesler) bölümünden Türkçe "yüksek kaliteli / geliştirilmiş" sesi indir. İndirdiğin ses burada görünür.'),
                style: TextStyle(color: c.sub, fontSize: 12.5, height: 1.4),
              ),
              section(tr('Anlatan (öğretmen) sesi'), true),
              section(tr('Soran (öğrenci) sesi'), false),
            ]),
          ),
        );
      }),
    );
  }

  static String _speedText(double s) => s == s.roundToDouble() ? s.toStringAsFixed(0) : s.toString().replaceAll('.', ',');

  Future<T?> _pick<T>(BuildContext context, String title, Map<T, String> items, T? selected) => showDialog<T>(
        context: context,
        builder: (ctx) => SimpleDialog(
          title: Text(title),
          children: [
            for (final e in items.entries)
              SimpleDialogOption(
                onPressed: () => Navigator.pop(ctx, e.key),
                child: Text('${e.value}${e.key == selected ? '  ✓' : ''}', style: const TextStyle(fontSize: 16)),
              ),
          ],
        ),
      );
}

class _Problem extends StatelessWidget {
  final String text;
  const _Problem(this.text);

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: SCard(
        color: c.accSoft,
        child: Row(children: [
          Icon(Icons.info_outline_rounded, color: c.accInk),
          const SizedBox(width: 10),
          Expanded(child: Text(text, style: TextStyle(color: c.ink, height: 1.4))),
        ]),
      ),
    );
  }
}

class _RoundBtn extends StatelessWidget {
  final IconData icon;
  final String tip;
  final VoidCallback onTap;
  const _RoundBtn(this.icon, this.tip, this.onTap);

  @override
  Widget build(BuildContext context) => IconButton(
        tooltip: tip,
        onPressed: onTap,
        iconSize: 30,
        color: Colors.white,
        icon: Icon(icon),
      );
}

class _PlayBtn extends StatelessWidget {
  final bool playing;
  final VoidCallback onTap;
  const _PlayBtn({required this.playing, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Material(
      color: c.btn,
      shape: const CircleBorder(),
      elevation: 3,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox.square(
          dimension: 68,
          child: Icon(playing ? Icons.pause_rounded : Icons.play_arrow_rounded, color: Colors.white, size: 40),
        ),
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _Chip({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return ActionChip(
      avatar: Icon(icon, size: 18, color: c.accInk),
      label: Text(label, style: TextStyle(color: c.ink, fontWeight: FontWeight.w700)),
      backgroundColor: c.card,
      side: BorderSide(color: c.line),
      shape: const StadiumBorder(),
      onPressed: onTap,
    );
  }
}

/// Stüdyo ses kartı: profesyonel sesle hazırlama, seçili sesler, ilerleme, hak
/// ve kapatma. Ücretsiz kullanıcıya Pro'nun ses ayrıcalıklarını tanıtır.
class _StudioCard extends StatelessWidget {
  final PodcastEpisode episode;
  const _StudioCard({required this.episode});

  @override
  Widget build(BuildContext context) {
    final sv = StudioVoice.instance;
    final lib = Library.instance;
    final pro = SinavPro.instance;
    return ListenableBuilder(
      listenable: Listenable.merge([sv, lib, pro]),
      builder: (context, _) {
        final c = context.c;
        final st = sv.stateOf(episode.id);
        final total = sv.totalOf(episode.id);
        final done = sv.doneOf(episode.id);
        final (va, vb) = StudioVoice.voicesFor(episode);
        final a = StudioCatalog.byKey(va), b = StudioCatalog.byKey(vb);
        String status;
        if (!lib.studio) {
          status = tr('Kapalı: telefonunun sesi kullanılıyor.');
        } else {
          status = switch (st) {
            StudioState.ready => tr('Stüdyo ses hazır. İnternetsiz de dinleyebilirsin.'),
            StudioState.loading => tr('Hazırlanıyor: {0}/{1} cümle. Hazır olan kısımlar stüdyo sesle çalar.', [done, total]),
            StudioState.failed => sv.message ?? tr('Stüdyo ses hazırlanamadı.'),
            StudioState.idle => done > 0 ? tr('{0}/{1} cümle hazır.', [done, total]) : StudioVoice.rule(episode),
          };
        }
        return SCard(
          padding: const EdgeInsets.fromLTRB(14, 12, 8, 12),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Row(children: [
              Icon(Icons.mic_external_on_rounded, color: c.accInk),
              const SizedBox(width: 10),
              Expanded(child: Text(tr('Stüdyo ses'), style: TextStyle(fontWeight: FontWeight.w800, color: c.ink))),
              if (!pro.isPro) const _ProBadge(),
              Switch(value: lib.studio, activeThumbColor: c.btn, onChanged: lib.setStudio),
            ]),
            if (lib.studio)
              Padding(
                padding: const EdgeInsets.only(right: 6, bottom: 4),
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () => showStudioVoicePicker(context, episode),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(children: [
                      Icon(Icons.record_voice_over_rounded, size: 18, color: c.em),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          lib.twoVoices ? tr('Anlatan: {0} · Soran: {1}', [a.name, b.name]) : tr('Anlatan: {0}', [a.name]),
                          style: TextStyle(color: c.ink, fontWeight: FontWeight.w700),
                        ),
                      ),
                      Text(tr('Değiştir'), style: TextStyle(color: c.em, fontWeight: FontWeight.w800)),
                    ]),
                  ),
                ),
              ),
            Padding(
              padding: const EdgeInsets.only(right: 6),
              child: Text(status, style: TextStyle(color: c.sub, height: 1.4)),
            ),
            if (lib.studio && st == StudioState.loading && total > 0)
              Padding(
                padding: const EdgeInsets.only(top: 8, right: 6),
                child: LinearProgressIndicator(value: total == 0 ? null : (done / total).clamp(0, 1), color: c.btn, backgroundColor: c.line),
              ),
            if (lib.studio && (st == StudioState.idle || st == StudioState.failed) && !(st == StudioState.failed && sv.quotaReached))
              Padding(
                padding: const EdgeInsets.only(top: 8, right: 6),
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(backgroundColor: c.btn, foregroundColor: Colors.white),
                  onPressed: () => sv.prepare(episode, ProgressScope.read(context)),
                  icon: const Icon(Icons.graphic_eq_rounded),
                  label: Text(st == StudioState.failed ? tr('Tekrar dene') : tr('Stüdyo sesle hazırla')),
                ),
              ),
            if (!pro.isPro && lib.studio)
              Padding(
                padding: const EdgeInsets.only(top: 12, right: 6),
                child: StudioProPromo(highlight: st == StudioState.failed && sv.quotaReached),
              ),
          ]),
        );
      },
    );
  }
}

class _ProBadge extends StatelessWidget {
  const _ProBadge();

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Container(
      margin: const EdgeInsets.only(right: 4),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(color: c.btn, borderRadius: BorderRadius.circular(99)),
      child: Text(tr('PRO'), style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w900, letterSpacing: .6)),
    );
  }
}

/// Ücretsiz kullanıcıya Pro'nun stüdyo ses ayrıcalıklarını anlatan tanıtım kutusu.
/// Zümrüt zeminde yazılar beyaz (renk kuralı).
class StudioProPromo extends StatefulWidget {
  /// Deneme hakkı bittiğinde daha belirgin başlık.
  final bool highlight;
  const StudioProPromo({super.key, this.highlight = false});

  @override
  State<StudioProPromo> createState() => _StudioProPromoState();
}

class _StudioProPromoState extends State<StudioProPromo> {
  final _sample = _SamplePlayer();

  @override
  void dispose() {
    _sample.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final native = StudioCatalog.all.where((v) => v.native).length;
    const white = TextStyle(color: Colors.white, height: 1.4);
    Widget point(IconData i, String t) => Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(i, color: Colors.white, size: 18),
            const SizedBox(width: 8),
            Expanded(child: Text(t, style: white)),
          ]),
        );
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: LinearGradient(colors: [c.btn, c.em], begin: Alignment.topLeft, end: Alignment.bottomRight),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(
          widget.highlight ? tr('Bu sesi sevdin mi? Pro ile hiç susmasın.') : tr('Ders çalışmayı radyo keyfine çevir'),
          style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w900, height: 1.25),
        ),
        const SizedBox(height: 4),
        Text(tr('Telefon sesi yerine gerçek bir stüdyo kaydı gibi: doğal vurgu, doğru telaffuz, sohbet eden iki sunucu.'), style: white),
        point(Icons.workspace_premium_rounded, tr('{0} Türkçe anadili seslendirme sanatçısı ve 15 dilde 30 stüdyo sesi', [native])),
        point(Icons.all_inclusive_rounded, tr('Bütün konu podcastleri sınırsız stüdyo sesle')),
        point(Icons.edit_note_rounded, tr('Kendi notlarından ayda {0} podcast (Pro + Yapay Zekâ\'da {1})', [SinavPro.studioLimitPro, SinavPro.studioLimitProAi])),
        point(Icons.download_done_rounded, tr('Bir kez hazırlanır, internetsiz dinlenir; yolda, serviste, yürürken')),
        const SizedBox(height: 12),
        Wrap(spacing: 8, runSpacing: 8, children: [
          FilledButton.icon(
            style: FilledButton.styleFrom(backgroundColor: Colors.white, foregroundColor: c.btn),
            onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ProScreen())),
            icon: const Icon(Icons.workspace_premium_rounded),
            label: Text(tr('Pro\'ya geç'), style: const TextStyle(fontWeight: FontWeight.w900)),
          ),
          ListenableBuilder(
            listenable: _sample,
            builder: (context, _) => OutlinedButton.icon(
              style: OutlinedButton.styleFrom(foregroundColor: Colors.white, side: const BorderSide(color: Colors.white)),
              onPressed: () => _sample.toggle(StudioCatalog.defaultKey(StudioEngine.eleven, false)),
              icon: Icon(_sample.playing != null ? Icons.stop_rounded : Icons.play_arrow_rounded),
              label: Text(tr('Örnek dinle')),
            ),
          ),
        ]),
      ]),
    );
  }
}

/// Ses örneklerini çalar (bir seferde bir örnek).
class _SamplePlayer extends ChangeNotifier {
  AudioPlayer? _a;
  StreamSubscription<void>? _sub;
  String? playing;
  bool failed = false;

  Future<void> toggle(String key) async {
    final was = playing;
    await stop();
    if (was == key) return;
    try {
      final a = _a ??= AudioPlayer();
      _sub ??= a.onPlayerComplete.listen((_) {
        playing = null;
        notifyListeners();
      });
      playing = key;
      failed = false;
      notifyListeners();
      await a.play(UrlSource(StudioCatalog.sampleUrl(key)));
    } catch (_) {
      playing = null;
      failed = true;
      notifyListeners();
    }
  }

  Future<void> stop() async {
    try {
      await _a?.stop();
    } catch (_) {}
    if (playing != null) {
      playing = null;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _sub?.cancel();
    _a?.dispose();
    super.dispose();
  }
}

/// Stüdyo ses seçici: ses ailesi (konu / notlarım), anlatan / soran, kadın / erkek
/// süzgeci, her seste "Dinle". Seçim hemen kaydedilir; bölüm yeni sesle hazırlanır.
Future<void> showStudioVoicePicker(BuildContext context, PodcastEpisode? episode) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => FractionallySizedBox(heightFactor: .88, child: _StudioVoicePicker(episode: episode)),
  ).then((_) {
    if (episode != null) StudioVoice.instance.attach(episode);
  });
}

class _StudioVoicePicker extends StatefulWidget {
  final PodcastEpisode? episode;
  const _StudioVoicePicker({this.episode});

  @override
  State<_StudioVoicePicker> createState() => _StudioVoicePickerState();
}

class _StudioVoicePickerState extends State<_StudioVoicePicker> {
  late StudioEngine engine = widget.episode == null ? StudioEngine.eleven : StudioVoice.engineOf(widget.episode!);
  bool second = false;

  /// null: hepsi, true: kadın, false: erkek.
  bool? female;
  final _sample = _SamplePlayer();

  @override
  void dispose() {
    _sample.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final lib = Library.instance;
    return ListenableBuilder(
      listenable: Listenable.merge([lib, _sample]),
      builder: (context, _) {
        final selected = lib.studioVoice(engine, second);
        final list = [for (final v in StudioCatalog.of(engine)) if (female == null || v.female == female) v];
        return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 0, 18, 6),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(tr('Stüdyo sesleri'), style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: c.ink)),
              const SizedBox(height: 4),
              Text(
                engine == StudioEngine.eleven
                    ? tr('Uygulamadaki konuların podcastleri: Türkçe anadili seslendirme sanatçıları. Her sesi dinleyip seç.')
                    : tr('Kendi notlarından podcastler: 30 stüdyo sesi, uygulamanın dilinde ({0}).', [AppLanguage.byCode(L10n.code).name]),
                style: TextStyle(color: c.sub, height: 1.4),
              ),
              const SizedBox(height: 10),
              SegmentedButton<StudioEngine>(
                segments: [
                  ButtonSegment(value: StudioEngine.eleven, icon: const Icon(Icons.menu_book_rounded), label: Text(tr('Konu podcastleri'))),
                  ButtonSegment(value: StudioEngine.google, icon: const Icon(Icons.edit_note_rounded), label: Text(tr('Notlarım'))),
                ],
                selected: {engine},
                onSelectionChanged: (v) => setState(() => engine = v.first),
              ),
              const SizedBox(height: 8),
              Row(children: [
                Expanded(
                  child: SegmentedButton<bool>(
                    segments: [
                      ButtonSegment(value: false, label: Text(tr('Anlatan'))),
                      ButtonSegment(value: true, label: Text(tr('Soran'))),
                    ],
                    selected: {second},
                    onSelectionChanged: (v) => setState(() => second = v.first),
                  ),
                ),
              ]),
              const SizedBox(height: 8),
              Wrap(spacing: 8, children: [
                for (final (v, label) in [(null, tr('Tümü')), (true, tr('Kadın')), (false, tr('Erkek'))])
                  ChoiceChip(label: Text(label), selected: female == v, onSelected: (_) => setState(() => female = v)),
              ]),
              if (second && !lib.twoVoices)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(tr('Tek ses açık: bütün podcasti anlatan okur. İki sesli dinlemek için oynatıcıda "Tek ses" düğmesine dokun.'),
                      style: TextStyle(color: c.mute, fontSize: 12.5, height: 1.4)),
                ),
              if (_sample.failed)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(tr('Örnek çalınamadı. İnternet bağlantını kontrol et.'), style: TextStyle(color: c.bad, fontSize: 12.5)),
                ),
            ]),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(12, 4, 12, 20),
              itemCount: list.length,
              itemBuilder: (context, i) {
                final v = list[i];
                final on = v.key == selected;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: SCard(
                    color: on ? c.emSoft : null,
                    padding: const EdgeInsets.fromLTRB(12, 8, 6, 8),
                    onTap: () => lib.setStudioVoice(engine, second, v.key),
                    child: Row(children: [
                      Icon(on ? Icons.radio_button_checked_rounded : Icons.radio_button_off_rounded, color: on ? c.em : c.mute),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Wrap(spacing: 6, crossAxisAlignment: WrapCrossAlignment.center, children: [
                            Text(v.name, style: TextStyle(color: c.ink, fontWeight: FontWeight.w800)),
                            Text(v.female ? tr('Kadın') : tr('Erkek'), style: TextStyle(color: c.mute, fontSize: 12)),
                            if (v.native)
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                                decoration: BoxDecoration(color: c.btn, borderRadius: BorderRadius.circular(99)),
                                child: Text(tr('Türkçe anadili'), style: const TextStyle(color: Colors.white, fontSize: 10.5, fontWeight: FontWeight.w800)),
                              ),
                          ]),
                          Text(tr(v.style), style: TextStyle(color: c.sub, fontSize: 12.5)),
                        ]),
                      ),
                      IconButton(
                        tooltip: tr('Dinle'),
                        onPressed: () => _sample.toggle(v.key),
                        icon: Icon(_sample.playing == v.key ? Icons.stop_circle_rounded : Icons.play_circle_fill_rounded, color: c.em, size: 32),
                      ),
                    ]),
                  ),
                );
              },
            ),
          ),
        ]);
      },
    );
  }
}
