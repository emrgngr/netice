/// Stüdyo ses: podcast satırlarını sunucu üzerinden profesyonel seslerle
/// seslendirir ve cihazda saklar. Hazır olan satırlar oynatıcıda stüdyo
/// sesiyle, hazır olmayanlar cihazın konuşma motoruyla okunur.
///
/// İki ses ailesi: uygulamadaki konuların podcastleri ElevenLabs'ın Türkçe
/// anadili seslendirme sanatçılarıyla ([StudioEngine.eleven]); kendi
/// notlarından podcastler Google'ın 30 stüdyo sesiyle, uygulamanın dilinde
/// ([StudioEngine.google]). Kullanıcı her ailede anlatanı ve soranı seçer.
///
/// Hak: ücretsiz sürümde bir kerelik deneme; Pro'da konu podcastleri
/// sınırsız, kendi notlarından ayda 10 (Pro + Yapay Zekâ'da 30) bölüm.
library;

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

import '../l10n/l10n.dart';
import 'ai.dart';
import 'library.dart';
import 'podcast.dart';
import 'pro.dart';
import 'progress.dart';

enum StudioState { idle, loading, ready, failed }

/// Ses ailesi: konu podcastleri ElevenLabs, not podcastleri Google.
enum StudioEngine { eleven, google }

/// Ses seçicideki bir ses. [key] sunucudaki katalogla aynıdır (sunucu/soru-uretici/src/sinav_ses.js).
class StudioVoiceOption {
  final String key;
  final String name;
  final bool female;

  /// Sesin karakteri (Türkçe; ekranda tr() ile çevrilir).
  final String style;
  final StudioEngine engine;

  /// Türkçe anadili seslendirme sanatçısı mı (ElevenLabs); değilse çok dilli.
  final bool native;
  const StudioVoiceOption(this.key, this.name, this.female, this.style, this.engine, {this.native = false});
}

/// Bütün stüdyo sesleri. ElevenLabs: 12 Türkçe anadili + 7 çok dilli; Google: 30 ses (15 dilde).
class StudioCatalog {
  static const _e = StudioEngine.eleven, _g = StudioEngine.google;
  static const all = <StudioVoiceOption>[
    StudioVoiceOption('eda', 'Eda', true, 'Akıcı, dengeli, net', _e, native: true),
    StudioVoiceOption('gonul', 'Gönül', true, 'Yumuşak, sakin anlatıcı', _e, native: true),
    StudioVoiceOption('fusun', 'Füsun', true, 'Canlı, enerjik', _e, native: true),
    StudioVoiceOption('meloxia', 'Melis', true, 'Sakin, profesyonel', _e, native: true),
    StudioVoiceOption('adam', 'Adem', false, 'Derin, ciddi, öğretici', _e, native: true),
    StudioVoiceOption('doga', 'Doğa', false, 'Sesli kitap ustası', _e, native: true),
    StudioVoiceOption('mustafa', 'Mustafa', false, 'Usta seslendirme sanatçısı', _e, native: true),
    StudioVoiceOption('adilcan', 'Adilcan', false, 'Sakin, sıcak rehber', _e, native: true),
    StudioVoiceOption('kadir', 'Kadir', false, 'Olgun, yumuşak', _e, native: true),
    StudioVoiceOption('serin', 'Selim', false, 'Derin, bilgilendirici', _e, native: true),
    StudioVoiceOption('seyfullah', 'Seyfullah', false, 'Tok, anlatıcı', _e, native: true),
    StudioVoiceOption('mert', 'Mert', false, 'Enerjik, samimi', _e, native: true),
    StudioVoiceOption('alice', 'Alice', true, 'Net, öğretmen', _e),
    StudioVoiceOption('matilda', 'Matilda', true, 'Bilgili, profesyonel', _e),
    StudioVoiceOption('sarah', 'Sarah', true, 'Olgun, güven veren', _e),
    StudioVoiceOption('bella', 'Bella', true, 'Parlak, sıcak', _e),
    StudioVoiceOption('george', 'George', false, 'Sıcak hikâye anlatıcısı', _e),
    StudioVoiceOption('daniel', 'Daniel', false, 'Ağırbaşlı spiker', _e),
    StudioVoiceOption('brian', 'Brian', false, 'Derin, rahatlatıcı', _e),
    // Google Chirp 3 HD (kadın)
    StudioVoiceOption('g_kore', 'Kore', true, 'Kararlı', _g),
    StudioVoiceOption('g_aoede', 'Aoede', true, 'Ferah', _g),
    StudioVoiceOption('g_sulafat', 'Sulafat', true, 'Sıcak', _g),
    StudioVoiceOption('g_achernar', 'Achernar', true, 'Yumuşak', _g),
    StudioVoiceOption('g_autonoe', 'Autonoe', true, 'Parlak', _g),
    StudioVoiceOption('g_callirrhoe', 'Callirrhoe', true, 'Rahat', _g),
    StudioVoiceOption('g_despina', 'Despina', true, 'Akıcı', _g),
    StudioVoiceOption('g_erinome', 'Erinome', true, 'Net', _g),
    StudioVoiceOption('g_gacrux', 'Gacrux', true, 'Olgun', _g),
    StudioVoiceOption('g_laomedeia', 'Laomedeia', true, 'Neşeli', _g),
    StudioVoiceOption('g_leda', 'Leda', true, 'Genç', _g),
    StudioVoiceOption('g_pulcherrima', 'Pulcherrima', true, 'Atılgan', _g),
    StudioVoiceOption('g_vindemiatrix', 'Vindemiatrix', true, 'Nazik', _g),
    StudioVoiceOption('g_zephyr', 'Zephyr', true, 'Parlak', _g),
    // Google Chirp 3 HD (erkek)
    StudioVoiceOption('g_charon', 'Charon', false, 'Bilgilendirici', _g),
    StudioVoiceOption('g_sadaltager', 'Sadaltager', false, 'Bilgili', _g),
    StudioVoiceOption('g_iapetus', 'Iapetus', false, 'Net', _g),
    StudioVoiceOption('g_achird', 'Achird', false, 'Samimi', _g),
    StudioVoiceOption('g_algenib', 'Algenib', false, 'Tok', _g),
    StudioVoiceOption('g_algieba', 'Algieba', false, 'Akıcı', _g),
    StudioVoiceOption('g_alnilam', 'Alnilam', false, 'Kararlı', _g),
    StudioVoiceOption('g_enceladus', 'Enceladus', false, 'Nefesli, sakin', _g),
    StudioVoiceOption('g_fenrir', 'Fenrir', false, 'Coşkulu', _g),
    StudioVoiceOption('g_orus', 'Orus', false, 'Kararlı', _g),
    StudioVoiceOption('g_puck', 'Puck', false, 'Neşeli', _g),
    StudioVoiceOption('g_rasalgethi', 'Rasalgethi', false, 'Bilgilendirici', _g),
    StudioVoiceOption('g_sadachbia', 'Sadachbia', false, 'Canlı', _g),
    StudioVoiceOption('g_schedar', 'Schedar', false, 'Dengeli', _g),
    StudioVoiceOption('g_umbriel', 'Umbriel', false, 'Rahat', _g),
    StudioVoiceOption('g_zubenelgenubi', 'Zubenelgenubi', false, 'Gündelik', _g),
  ];

  /// Ailenin varsayılan anlatan (A) ve soran (B) sesi (sunucudaki DEFAULT_VOICES).
  static String defaultKey(StudioEngine e, bool second) => switch (e) {
        StudioEngine.eleven => second ? 'eda' : 'adam',
        StudioEngine.google => second ? 'g_kore' : 'g_charon',
      };

  static List<StudioVoiceOption> of(StudioEngine e) => [for (final v in all) if (v.engine == e) v];

  static StudioVoiceOption byKey(String key) => all.firstWhere((v) => v.key == key, orElse: () => all.first);

  /// Sesin kısa örneği (sunucuda bir kez üretilir, önbellekten gelir).
  static String sampleUrl(String key) => '${StudioVoice.url}/ornek?v=$key&lang=${L10n.code}';
}

class StudioVoice extends ChangeNotifier {
  StudioVoice._();
  static final instance = StudioVoice._();

  static const url = 'https://netice-soru.bilgi-7ff.workers.dev/sinav/ses';

  /// Testlerde sahte istemci ve klasör.
  static http.Client? client;
  static Directory? debugDir;

  /// Bölüm kimliği → durum.
  final _state = <String, StudioState>{};
  final _done = <String, int>{};
  final _total = <String, int>{};

  /// Son hata ya da hak bilgisi (ekranda gösterilir).
  String? message;
  bool quotaReached = false;
  int? used, limit;

  StudioState stateOf(String episodeId) => _state[episodeId] ?? StudioState.idle;
  int doneOf(String id) => _done[id] ?? 0;
  int totalOf(String id) => _total[id] ?? 0;

  /// Hak sayılmadan önce kullanıcıya gösterilen kural.
  static String rule(PodcastEpisode e) {
    final pro = SinavPro.instance;
    if (!pro.hasPlan) {
      return tr('Bir podcasti ücretsiz olarak profesyonel stüdyo sesiyle dinle. Pro\'da konu podcastleri sınırsız, kendi notlarından ayda {0} podcast.', [SinavPro.studioLimitPro]);
    }
    if (isTopic(e)) return tr('Konu podcastleri Pro\'da sınırsız stüdyo sesle.');
    return tr('Notlarından ayda {0} podcast stüdyo sesle hazırlanır.', [pro.studioLimit]);
  }

  static bool isTopic(PodcastEpisode e) => e.source.startsWith('konu:');

  /// Bölümün ses ailesi.
  static StudioEngine engineOf(PodcastEpisode e) => isTopic(e) ? StudioEngine.eleven : StudioEngine.google;

  /// Bölüm için seçili anlatan ve soran sesi (tek seste ikisi aynı).
  static (String, String) voicesFor(PodcastEpisode e) {
    final lib = Library.instance;
    final en = engineOf(e);
    final a = lib.studioVoice(en, false);
    return (a, lib.twoVoices ? lib.studioVoice(en, true) : a);
  }

  /// Sunucuya giden bölüm kimliği: konu podcastleri "konu:" ile başlar.
  static String serverEpisode(PodcastEpisode e) => e.source.startsWith('konu:') ? 'konu:${e.id}' : 'not:${e.id}';

  Future<Directory> _dir(PodcastEpisode e) async {
    final base = debugDir ?? await getApplicationSupportDirectory();
    final (va, vb) = voicesFor(e);
    final lang = isTopic(e) ? 'tr' : L10n.code;
    final key = sha1.convert(utf8.encode('${e.id}|${e.transcript}|$va|$vb|$lang')).toString().substring(0, 20);
    return Directory('${base.path}${Platform.pathSeparator}podcast_ses${Platform.pathSeparator}$key');
  }

  final _dirs = <String, Directory>{};

  /// Satırın ses dosyası (hazırsa).
  File? fileFor(PodcastEpisode e, int chapter, int line) {
    final d = _dirs[e.id];
    if (d == null) return null;
    final f = File('${d.path}${Platform.pathSeparator}${chapter}_$line.mp3');
    return f.existsSync() ? f : null;
  }

  /// Cihazda daha önce hazırlanmış bölümü tanır (açılışta çağrılır).
  Future<void> attach(PodcastEpisode e) async {
    final Directory d;
    try {
      d = await _dir(e);
    } catch (_) {
      return; // Dosya sistemi yok (ör. ekran görüntüsü testi): stüdyo ses kullanılmaz.
    }
    if (_dirs[e.id]?.path == d.path && stateOf(e.id) == StudioState.loading) return;
    // Ses ya da dil değişince yeni klasöre geçilir; eski durum sıfırlanır.
    if (_dirs[e.id]?.path != d.path) {
      _state.remove(e.id);
      _done.remove(e.id);
    }
    _dirs[e.id] = d;
    final total = e.chapters.fold<int>(0, (n, c) => n + c.lines.where((l) => l.text.trim().isNotEmpty).length);
    _total[e.id] = total;
    if (await d.exists()) {
      final n = d.listSync().whereType<File>().where((f) => f.path.endsWith('.mp3')).length;
      _done[e.id] = n;
      if (n >= total && total > 0) _state[e.id] = StudioState.ready;
    }
    notifyListeners();
  }

  /// Bütün bölümü indirir: bölüm bölüm, en çok 20 satır ve ~5.000 harflik parçalarla.
  Future<void> prepare(PodcastEpisode e, Progress p) async {
    if (stateOf(e.id) == StudioState.loading) return;
    await attach(e);
    if (stateOf(e.id) == StudioState.ready) return;
    final (va, vb) = voicesFor(e);
    final d = _dirs[e.id];
    if (d == null) return;
    await d.create(recursive: true);
    _state[e.id] = StudioState.loading;
    message = null;
    notifyListeners();
    final c = client ?? http.Client();
    try {
      for (var ci = 0; ci < e.chapters.length; ci++) {
        final lines = e.chapters[ci].lines;
        var li = 0;
        while (li < lines.length) {
          final batch = <(int, PodLine)>[];
          var chars = 0;
          while (li < lines.length && batch.length < 20 && chars + lines[li].text.length <= 5000) {
            if (lines[li].text.trim().isNotEmpty && fileFor(e, ci, li) == null) batch.add((li, lines[li]));
            chars += lines[li].text.length;
            li++;
          }
          if (batch.isEmpty) continue;
          final res = await c
              .post(
                Uri.parse(url),
                headers: {
                  'content-type': 'application/json',
                  'x-netice-app': SinavAi.appKey,
                  'x-netice-device': p.ensureDeviceId(),
                  'x-netice-plan': SinavPro.instance.plan?.server ?? 'free',
                },
                body: jsonEncode({
                  'episode': serverEpisode(e),
                  'lang': isTopic(e) ? 'tr' : L10n.code,
                  'voices': {'A': va, 'B': vb},
                  'lines': [for (final (_, l) in batch) {'host': l.second ? 'B' : 'A', 'text': l.text}],
                }),
              )
              .timeout(const Duration(seconds: 120));
          final m = jsonDecode(utf8.decode(res.bodyBytes));
          if (m is! Map) throw const AiError('upstream');
          if (res.statusCode != 200) {
            throw AiError('${m['error'] ?? 'upstream'}', used: (m['used'] as num?)?.toInt(), limit: (m['limit'] as num?)?.toInt());
          }
          used = (m['used'] as num?)?.toInt();
          limit = (m['limit'] as num?)?.toInt();
          final audio = (m['audio'] as List?) ?? const [];
          for (var i = 0; i < batch.length && i < audio.length; i++) {
            final f = File('${d.path}${Platform.pathSeparator}${ci}_${batch[i].$1}.mp3');
            await f.writeAsBytes(base64Decode('${audio[i]}'), flush: true);
          }
          _done[e.id] = doneOf(e.id) + batch.length;
          notifyListeners();
        }
      }
      _state[e.id] = StudioState.ready;
    } on AiError catch (err) {
      _state[e.id] = StudioState.failed;
      quotaReached = err.code == 'quota' || err.code == 'trial';
      message = switch (err.code) {
        'trial' => tr('Ücretsiz stüdyo ses denemeni kullandın. Pro ile bütün konu podcastlerini Türkçe anadili seslendirme sanatçılarının sesiyle, sınırsız dinle.'),
        'quota' => tr('Bu ayki stüdyo ses hakkın doldu ({0}/{1}). Podcast telefonunun sesiyle devam eder.', [err.used ?? 0, err.limit ?? 0]),
        'not_configured' => tr('Stüdyo ses henüz açılmadı. Podcast telefonunun sesiyle okunur.'),
        'busy' => tr('Stüdyo ses şu an çok yoğun. Biraz sonra yeniden dene; podcast telefonunun sesiyle devam eder.'),
        _ => '${err.message} ${tr('Podcast telefonunun sesiyle devam eder.')}',
      };
    } on SocketException {
      _state[e.id] = StudioState.failed;
      message = tr('İnternet bağlantısı yok. Podcast telefonunun sesiyle devam eder.');
    } on TimeoutException {
      _state[e.id] = StudioState.failed;
      message = tr('Stüdyo ses yanıt vermedi. Podcast telefonunun sesiyle devam eder.');
    } catch (_) {
      _state[e.id] = StudioState.failed;
      message = tr('Stüdyo ses hazırlanamadı. Podcast telefonunun sesiyle devam eder.');
    }
    notifyListeners();
  }

  /// Saklanan sesleri siler (yer açmak için).
  Future<void> remove(PodcastEpisode e) async {
    try {
      final d = _dirs[e.id] ?? await _dir(e);
      if (await d.exists()) await d.delete(recursive: true);
    } catch (_) {}
    _state.remove(e.id);
    _done.remove(e.id);
    notifyListeners();
  }
}
