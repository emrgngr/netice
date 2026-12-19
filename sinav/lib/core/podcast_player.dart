import 'dart:async';
import 'dart:io';

import 'package:audio_service/audio_service.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';

import 'flavor.dart';
import 'library.dart';
import 'podcast.dart';
import 'studio_voice.dart';
import '../l10n/l10n.dart';

/// Podcast oynatıcı: bölümü cihazın konuşma motoruyla satır satır okur.
/// İnternet gerekmez. audio_service sayesinde ekran kapalıyken, kilit
/// ekranından ve kulaklık/araç düğmeleriyle (oynat-duraklat, ileri-geri)
/// yönetilir. Kalınan yer kaydedilir; aynı bölüm açılınca oradan devam eder.
class PodcastPlayer extends BaseAudioHandler {
  PodcastPlayer._();

  static PodcastPlayer? _instance;
  static Future<PodcastPlayer>? _starting;

  /// Ekran görüntüsü ve testlerde: konuşma motorunu ve sistem servisini açmaz.
  static bool debugSilent = false;

  /// Uygulamadaki tek oynatıcı. Sistem medya servisi açılamazsa (ör. Windows)
  /// oynatıcı yine çalışır; yalnız kilit ekranı denetimleri olmaz.
  static Future<PodcastPlayer> get() {
    if (_instance != null) return Future.value(_instance);
    return _starting ??= () async {
      PodcastPlayer p;
      if (debugSilent || !(Platform.isAndroid || Platform.isIOS || Platform.isMacOS)) {
        p = PodcastPlayer._();
      } else {
        try {
          p = await AudioService.init(
            builder: PodcastPlayer._,
            config: AudioServiceConfig(
              androidNotificationChannelId: 'com.netice.sinav.podcast',
              androidNotificationChannelName: tr('Podcast'),
              androidNotificationChannelDescription: tr('Netice Sınav podcast oynatıcısı'),
              androidNotificationOngoing: true,
              androidStopForegroundOnPause: true,
              fastForwardInterval: Duration(seconds: 15),
              rewindInterval: Duration(seconds: 15),
            ),
          );
        } catch (_) {
          p = PodcastPlayer._();
        }
      }
      _instance = p;
      return p;
    }();
  }

  /// Ekranda göstermek için (oynatıcı hiç açılmadıysa null).
  static PodcastPlayer? get current => _instance;

  /// Arayüz bu sayacı dinler: her değişiklikte artar.
  final revision = ValueNotifier<int>(0);

  final FlutterTts _tts = FlutterTts();

  /// Stüdyo ses dosyalarını çalan oynatıcı (ilk kullanımda açılır).
  AudioPlayer? _audio;
  Completer<void>? _audioDone;
  bool _ttsReady = false;

  PodcastEpisode? episode;
  int chapter = 0;
  int line = 0;
  bool playing = false;

  /// Uyku zamanlayıcısı: bu ana gelince ya da bölüm sonunda durur.
  DateTime? sleepAt;
  bool sleepAtChapterEnd = false;
  Timer? _sleepTimer;

  /// Konuşma motoru yoksa (ör. Türkçe ses yüklü değil) gösterilecek uyarı.
  String? problem;

  int _gen = 0;

  Library get _lib => Library.instance;

  void _bump() {
    revision.value++;
    _publish();
  }

  Future<void> _initTts() async {
    if (_ttsReady || debugSilent) return;
    _ttsReady = true;
    try {
      await _tts.awaitSpeakCompletion(true);
      if (Platform.isIOS) {
        await _tts.setSharedInstance(true);
        await _tts.setIosAudioCategory(
          IosTextToSpeechAudioCategory.playback,
          [
            IosTextToSpeechAudioCategoryOptions.allowBluetooth,
            IosTextToSpeechAudioCategoryOptions.allowBluetoothA2DP,
            IosTextToSpeechAudioCategoryOptions.allowAirPlay,
          ],
          IosTextToSpeechAudioMode.spokenAudio,
        );
      }
      final ok = await _tts.isLanguageAvailable('tr-TR');
      if (ok == false) {
        problem = tr('Cihazında Türkçe konuşma sesi yüklü değil. Telefon ayarlarında "Metin okuma" ya da "Konuşulan içerik" bölümünden Türkçe sesi indirebilirsin.');
      }
      await _tts.setLanguage('tr-TR');
      await _tts.setVolume(1.0);
      if (Platform.isAndroid) {
        // Doğal duraklamalar ve kuyruğun kesilmemesi için.
        await _tts.setQueueMode(0);
      }
    } catch (_) {}
  }

  /// Cihazdaki [lang] sesleri, en doğal olan önce. Kurulu olmayan (indirilmemiş)
  /// sesler sona konur.
  Future<List<TtsVoice>> voices([String lang = 'tr']) async {
    if (debugSilent) return const [];
    await _initTts();
    try {
      final raw = await _tts.getVoices;
      final out = <TtsVoice>[];
      final seen = <String>{};
      for (final v in (raw as List? ?? const [])) {
        if (v is! Map) continue;
        final m = v.map((k, x) => MapEntry('$k', '$x'));
        final loc = (m['locale'] ?? '').replaceAll('_', '-');
        if (!loc.toLowerCase().startsWith(lang.toLowerCase())) continue;
        final name = m['name'] ?? '';
        if (name.isEmpty || !seen.add(name)) continue;
        out.add(TtsVoice(name, loc, quality: m['quality'] ?? '', network: m['network_required'] == '1', notInstalled: (m['features'] ?? '').contains('notInstalled'), gender: m['gender'] ?? ''));
      }
      out.sort((a, b) => b.score.compareTo(a.score));
      return out;
    } catch (_) {
      return const [];
    }
  }

  /// Seçili sesler (A öğretmen, B öğrenci). Kullanıcı seçmediyse en iyi iki
  /// farklı ses; mümkünse biri kadın biri erkek.
  Future<(TtsVoice?, TtsVoice?)> _pickVoices() async {
    if (_picked != null) return _picked!;
    final list = (await voices()).where((v) => !v.notInstalled).toList();
    TtsVoice? byName(String n) => n.isEmpty ? null : list.where((v) => v.name == n).firstOrNull;
    final a = byName(_lib.voiceA) ?? list.firstOrNull;
    var b = byName(_lib.voiceB);
    if (b == null && a != null) {
      final others = list.where((v) => v.name != a.name && v.network == a.network).toList();
      b = others.where((v) => a.gender.isNotEmpty && v.gender.isNotEmpty && v.gender != a.gender).firstOrNull ??
          others.firstOrNull ??
          list.where((v) => v.name != a.name).firstOrNull;
    }
    return _picked = (a, b);
  }

  (TtsVoice?, TtsVoice?)? _picked;
  String? _voice;

  /// Ses seçimi değişince çağrılır.
  void resetVoices() {
    _picked = null;
    _voice = null;
  }

  /// Bir sesi dener (seçim ekranında "Dinle").
  Future<void> preview(TtsVoice v, String text) async {
    if (debugSilent) return;
    await _initTts();
    await _halt();
    _bump();
    try {
      await _tts.setVoice({'name': v.name, 'locale': v.locale});
      _voice = null;
      _lang = null;
      await _tts.setSpeechRate(_rate);
      await _tts.setPitch(1.0);
      await _tts.speak(text);
    } catch (_) {}
  }

  /// Platforma göre doğal hız: Android'de 0.5, iOS/macOS'ta 0.5 normaldir;
  /// Windows'ta 1.0.
  double get _rate => Platform.isWindows ? (1.0 * _lib.speed).clamp(0.5, 3.0) : (0.5 * _lib.speed).clamp(0.1, 1.0);

  /// Bölümü açar; [restart] değilse kalınan yerden başlar.
  Future<void> open(PodcastEpisode e, {bool autoplay = true, bool restart = false}) async {
    if (episode?.id != e.id || restart) {
      await _halt();
      episode = e;
      final pos = restart ? null : _lib.positions[e.id];
      chapter = (pos?.firstOrNull ?? 0).clamp(0, e.chapters.length - 1);
      line = (pos != null && pos.length > 1 ? pos[1] : 0).clamp(0, e.chapters[chapter].lines.length - 1);
      // Bitmiş bölüm baştan başlar.
      if (chapter == e.chapters.length - 1 && line >= e.chapters[chapter].lines.length - 1) {
        chapter = 0;
        line = 0;
      }
      mediaItem.add(MediaItem(
        id: e.id,
        title: e.title,
        album: tr('Netice Sınav podcast'),
        artist: AppFlavor.name,
        duration: e.estimate,
      ));
      _bump();
    }
    if (autoplay) await play();
  }

  PodChapter? get currentChapter => episode == null ? null : episode!.chapters[chapter];
  PodLine? get currentLine => currentChapter?.lines[line];

  Duration get position => episode?.elapsed(chapter, line) ?? Duration.zero;

  @override
  Future<void> play() async {
    final e = episode;
    if (e == null || playing) return;
    await _initTts();
    playing = true;
    _bump();
    unawaited(_run(++_gen));
  }

  @override
  Future<void> pause() async {
    if (!playing) return;
    await _halt();
    _bump();
  }

  @override
  Future<void> stop() async {
    await _halt();
    cancelSleep();
    episode = null;
    playbackState.add(playbackState.value.copyWith(processingState: AudioProcessingState.idle, playing: false));
    revision.value++;
    await super.stop();
  }

  Future<void> _halt() async {
    playing = false;
    _gen++;
    if (!debugSilent) {
      try {
        await _tts.stop();
      } catch (_) {}
      try {
        await _audio?.stop();
      } catch (_) {}
      if (_audioDone?.isCompleted == false) _audioDone!.complete();
    }
  }

  /// Satırın stüdyo sesi hazırsa onu çalar; değilse false döner.
  Future<bool> _playStudio(int chapterIndex, int lineIndex) async {
    final e = episode;
    if (e == null || !_lib.studio) return false;
    final f = StudioVoice.instance.fileFor(e, chapterIndex, lineIndex);
    if (f == null) return false;
    try {
      final a = _audio ??= AudioPlayer()..setReleaseMode(ReleaseMode.stop);
      final done = _audioDone = Completer<void>();
      final sub = a.onPlayerComplete.listen((_) {
        if (!done.isCompleted) done.complete();
      });
      await a.setPlaybackRate(_lib.speed.clamp(0.5, 2.0));
      await a.play(DeviceFileSource(f.path));
      await done.future.timeout(const Duration(minutes: 3), onTimeout: () {});
      await sub.cancel();
      return true;
    } catch (_) {
      return false;
    }
  }

  /// Satırları sırayla okur; [gen] değişince (duraklat, atla) bırakır.
  Future<void> _run(int gen) async {
    while (gen == _gen && playing) {
      final e = episode!;
      final l = e.chapters[chapter].lines[line];
      _lib.setPosition(e.id, chapter, line);
      if (l.pause > 0) {
        await Future<void>.delayed(Duration(seconds: l.pause));
        if (gen != _gen) return;
      }
      if (!await _playStudio(chapter, line)) {
        if (gen != _gen) return;
        await _speak(l);
      }
      if (gen != _gen) return;
      // Sonraki satır.
      if (line + 1 < e.chapters[chapter].lines.length) {
        line++;
      } else if (chapter + 1 < e.chapters.length) {
        chapter++;
        line = 0;
        if (sleepAtChapterEnd) {
          sleepAtChapterEnd = false;
          await pause();
          return;
        }
        await Future<void>.delayed(const Duration(milliseconds: 700));
      } else {
        playing = false;
        _lib.setPosition(e.id, chapter, line);
        _bump();
        return;
      }
      _bump();
    }
  }

  static final _englishWords = RegExp(r'\b(the|and|of|is|are|to|in|that|which|with|was|were|have|has|for|this)\b', caseSensitive: false);
  static final _turkishLetters = RegExp(r'[çğışöüÇĞİŞÖÜ]');

  /// İngilizce satırı (ör. YDS notu) İngilizce sesle okur.
  static bool looksEnglish(String s) =>
      !_turkishLetters.hasMatch(s) && _englishWords.allMatches(s).length >= 2;

  String? _lang;

  Future<void> _speak(PodLine l) async {
    if (debugSilent) {
      await Future<void>.delayed(const Duration(milliseconds: 10));
      return;
    }
    try {
      final lang = looksEnglish(l.text) ? 'en-US' : 'tr-TR';
      if (lang != _lang) {
        await _tts.setLanguage(lang);
        _lang = lang;
        _voice = null;
      }
      var pitch = 1.0;
      if (lang == 'tr-TR') {
        final (a, b) = await _pickVoices();
        final second = _lib.twoVoices && l.second;
        final v = second ? (b ?? a) : a;
        if (v != null && v.name != _voice) {
          await _tts.setVoice({'name': v.name, 'locale': v.locale});
          _voice = v.name;
        }
        // Tek ses varsa ikinci sunucu hafif farklı tonla konuşur.
        if (second && (b == null || b.name == a?.name)) pitch = 1.1;
      }
      await _tts.setSpeechRate(_rate);
      await _tts.setPitch(pitch);
      await _tts.speak(l.text);
    } catch (_) {
      await Future<void>.delayed(const Duration(seconds: 1));
    }
  }

  Future<void> _jump(int c, int l) async {
    final e = episode;
    if (e == null) return;
    final was = playing;
    await _halt();
    chapter = c.clamp(0, e.chapters.length - 1);
    line = l.clamp(0, e.chapters[chapter].lines.length - 1);
    _lib.setPosition(e.id, chapter, line);
    _bump();
    if (was) await play();
  }

  Future<void> goToChapter(int c) => _jump(c, 0);

  /// Bir cümle ileri/geri.
  Future<void> step(int delta) async {
    final e = episode;
    if (e == null) return;
    var c = chapter, l = line + delta;
    while (l < 0 && c > 0) {
      c--;
      l += e.chapters[c].lines.length;
    }
    while (l >= e.chapters[c].lines.length && c + 1 < e.chapters.length) {
      l -= e.chapters[c].lines.length;
      c++;
    }
    await _jump(c, l);
  }

  @override
  Future<void> skipToNext() => chapter + 1 < (episode?.chapters.length ?? 0) ? goToChapter(chapter + 1) : Future.value();

  @override
  Future<void> skipToPrevious() => line > 1 || chapter == 0 ? goToChapter(chapter) : goToChapter(chapter - 1);

  @override
  Future<void> fastForward() => step(2);

  @override
  Future<void> rewind() => step(-2);

  @override
  Future<void> setSpeed(double speed) async {
    _lib.setSpeed(speed);
    _bump();
  }

  void sleepIn(Duration? d, {bool chapterEnd = false}) {
    _sleepTimer?.cancel();
    sleepAt = d == null ? null : DateTime.now().add(d);
    sleepAtChapterEnd = chapterEnd;
    if (d != null) {
      _sleepTimer = Timer(d, () {
        sleepAt = null;
        pause();
      });
    }
    _bump();
  }

  void cancelSleep() => sleepIn(null);

  void _publish() {
    playbackState.add(PlaybackState(
      controls: [
        MediaControl.skipToPrevious,
        MediaControl.rewind,
        if (playing) MediaControl.pause else MediaControl.play,
        MediaControl.fastForward,
        MediaControl.skipToNext,
      ],
      androidCompactActionIndices: const [1, 2, 3],
      systemActions: const {MediaAction.seek, MediaAction.skipToNext, MediaAction.skipToPrevious},
      processingState: episode == null ? AudioProcessingState.idle : AudioProcessingState.ready,
      playing: playing,
      updatePosition: position,
      speed: playing ? _lib.speed : 0,
    ));
    final e = episode;
    final m = mediaItem.value;
    if (e != null && m != null && m.id == e.id) {
      final sub = e.chapters[chapter].title;
      if (m.displaySubtitle != sub) mediaItem.add(m.copyWith(displaySubtitle: sub, artist: sub));
    }
  }

  /// Sistemin ileri sarma çubuğu: süreye en yakın satıra gider.
  @override
  Future<void> seek(Duration position) async {
    final e = episode;
    if (e == null) return;
    for (var c = 0; c < e.chapters.length; c++) {
      for (var l = 0; l < e.chapters[c].lines.length; l++) {
        if (e.elapsed(c, l) >= position) return _jump(c, l);
      }
    }
  }
}

/// Cihazın bir konuşma sesi.
class TtsVoice {
  final String name, locale, quality, gender;
  final bool network, notInstalled;
  const TtsVoice(this.name, this.locale, {this.quality = '', this.network = false, this.notInstalled = false, this.gender = ''});

  /// Doğallık sırası: premium/enhanced (iOS), very high/high (Android).
  int get score {
    final q = switch (quality.toLowerCase()) {
      'premium' || 'very high' => 50,
      'enhanced' || 'high' => 40,
      'normal' || 'default' => 20,
      'low' => 10,
      _ => 15,
    };
    return q + (network ? 3 : 5) - (notInstalled ? 100 : 0) - (name.toLowerCase().contains('compact') ? 15 : 0);
  }

  /// Seçim listesinde gösterilecek ad.
  String label(int i) {
    final q = switch (quality.toLowerCase()) {
      'premium' => tr('Çok doğal'),
      'very high' || 'enhanced' => tr('Doğal'),
      'high' => tr('İyi'),
      _ => tr('Standart'),
    };
    final g = switch (gender.toLowerCase()) { 'female' => tr('Kadın'), 'male' => tr('Erkek'), _ => '' };
    final short = name.contains('#') ? name.split('#').last : name;
    return [tr('Ses {0}', [i + 1]), q, if (g.isNotEmpty) g, if (network) tr('İnternetle'), short].join(' · ');
  }
}
