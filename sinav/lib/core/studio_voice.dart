/// Stüdyo ses: podcast satırlarını sunucu üzerinden ElevenLabs ile
/// seslendirir ve cihazda saklar. Hazır olan satırlar oynatıcıda stüdyo
/// sesiyle, hazır olmayanlar cihazın konuşma motoruyla okunur.
///
/// Hak: kendi notlarından podcast ücretsizde ayda 2, Pro'da 10, Pro + Yapay
/// Zekâ'da 30 bölüm; uygulamadaki konuların podcastleri Pro'da sınırsız.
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
import 'podcast.dart';
import 'pro.dart';
import 'progress.dart';

enum StudioState { idle, loading, ready, failed }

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
    if (e.source.startsWith('konu:')) {
      return SinavPro.instance.isPro
          ? tr('Konu podcastleri Pro\'da sınırsız stüdyo sesle.')
          : tr('Ücretsiz sürümde ayda {0} podcast stüdyo sesle; Pro\'da konu podcastleri sınırsız.', [SinavPro.instance.studioLimit]);
    }
    return tr('Notlarından ayda {0} podcast stüdyo sesle hazırlanır.', [SinavPro.instance.studioLimit]);
  }

  /// Sunucuya giden bölüm kimliği: konu podcastleri "konu:" ile başlar.
  static String serverEpisode(PodcastEpisode e) => e.source.startsWith('konu:') ? 'konu:${e.id}' : 'not:${e.id}';

  Future<Directory> _dir(PodcastEpisode e) async {
    final base = debugDir ?? await getApplicationSupportDirectory();
    final key = sha1.convert(utf8.encode('${e.id}|${e.transcript}')).toString().substring(0, 20);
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
    if (stateOf(e.id) == StudioState.loading || stateOf(e.id) == StudioState.ready) return;
    await attach(e);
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
                  'x-netice-plan': SinavPro.instance.serverPlan,
                },
                body: jsonEncode({
                  'episode': serverEpisode(e),
                  'lang': 'tr',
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
      quotaReached = err.code == 'quota';
      message = err.code == 'quota'
          ? tr('Bu ayki stüdyo ses hakkın doldu ({0}/{1}). Podcast telefonunun sesiyle devam eder.', [err.used ?? 0, err.limit ?? 0])
          : err.code == 'not_configured'
              ? tr('Stüdyo ses henüz açılmadı. Podcast telefonunun sesiyle okunur.')
              : '${err.message} ${tr('Podcast telefonunun sesiyle devam eder.')}';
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
