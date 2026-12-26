/// Netice Sınav yapay zekâ asistanı (Netice sunucusu üzerinden).
///
/// İşler: yanlışımı açıkla, fotoğraftan soru çöz, haftalık çalışma planı,
/// nottan/konudan iki sunuculu podcast metni.
/// Hesap gerekmez; kota rastgele bir cihaz kimliğiyle sayılır. Soru ve
/// fotoğraflar sunucuda saklanmaz.
library;

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:http/http.dart' as http;

import '../l10n/l10n.dart';
import 'content.dart';
import 'models.dart';
import 'pro.dart';
import 'progress.dart';

/// Asistan hatası; [code] sunucunun hata kodu (quota, busy, offline...).
class AiError implements Exception {
  final String code;
  final int? used, limit;
  const AiError(this.code, {this.used, this.limit});

  /// Öğrenciye gösterilecek kısa açıklama.
  String get message => switch (code) {
        'quota' => SinavPro.instance.hasPlan
            ? tr('Bu ayki yapay zekâ hakkın doldu ({0}/{1}). Gelecek ay yenilenir.', [used ?? 0, limit ?? 0])
            : tr('Bu ayki yapay zekâ hakkın doldu ({0}/{1}). Gelecek ay yenilenir; Pro ile hakkın artar.', [used ?? 0, limit ?? 0]),
        'busy' => tr('Asistan şu an çok yoğun. Biraz sonra tekrar dene.'),
        'offline' => tr('İnternet bağlantısı yok. Bağlanınca tekrar dene.'),
        'bad_image' => tr('Fotoğraf okunamadı ya da çok büyük. Daha yakından, net bir fotoğraf çek.'),
        'refused' => tr('Asistan bu isteğe yardımcı olamıyor.'),
        'too_short' => tr('Metin çok kısa. Biraz daha uzun bir not ekle.'),
        'not_configured' => tr('Asistan henüz hazır değil. Yakında açılacak.'),
        'pro_only' => tr('Bu anlatım Pro\'ya özel.'),
        _ => tr('Asistana ulaşılamadı. Biraz sonra tekrar dene.'),
      };

  @override
  String toString() => 'AiError($code)';
}

/// Sunucunun döndürdüğü cevap + kota bilgisi.
class AiAnswer {
  final Map<String, dynamic> data;
  final int used, limit;
  const AiAnswer(this.data, this.used, this.limit);

  String s(String k) => '${data[k] ?? ''}'.trim();
  List<String> list(String k) => [for (final x in (data[k] as List?) ?? const []) '$x'.trim()].where((x) => x.isNotEmpty).toList();
}

class SinavAi {
  static const url = 'https://netice-soru.bilgi-7ff.workers.dev/sinav';
  static const appKey = 'netice-sinav-1';

  /// Testlerde sahte istemci verilebilir.
  static http.Client? client;

  static Future<AiAnswer> _send(Progress p, Map<String, Object?> body) async {
    final c = client ?? http.Client();
    try {
      final res = await c
          .post(
            Uri.parse(url),
            headers: {'content-type': 'application/json', 'x-netice-app': appKey, 'x-netice-device': p.ensureDeviceId(), 'x-netice-plan': SinavPro.instance.serverPlan},
            body: jsonEncode({...body, 'lang': L10n.code, 'exam': p.exam.name}),
          )
          .timeout(const Duration(seconds: 150));
      Map<String, dynamic> m;
      try {
        m = jsonDecode(utf8.decode(res.bodyBytes)) as Map<String, dynamic>;
      } catch (_) {
        throw const AiError('upstream');
      }
      if (res.statusCode != 200) {
        throw AiError('${m['error'] ?? 'upstream'}', used: (m['used'] as num?)?.toInt(), limit: (m['limit'] as num?)?.toInt());
      }
      return AiAnswer(m, (m['used'] as num?)?.toInt() ?? 0, (m['limit'] as num?)?.toInt() ?? 0);
    } on SocketException {
      throw const AiError('offline');
    } on TimeoutException {
      throw const AiError('upstream');
    } on http.ClientException {
      throw const AiError('offline');
    } finally {
      if (client == null) c.close();
    }
  }

  /// Genel istek (ör. çözüm yolu, bkz. solve.dart).
  static Future<AiAnswer> send(Progress p, Map<String, Object?> body) => _send(p, body);

  /// "Yanlışımı açıkla": [chosen] öğrencinin cevabı (boşsa null).
  static Future<AiAnswer> explain(Progress p, Question q, int? chosen) => _send(p, {
        'kind': 'explain',
        'question': {'text': q.text, 'options': q.options, 'answer': q.answer, 'chosen': chosen, 'explanation': q.explanation},
      });

  /// "Fotoğraftan soru": JPEG/PNG baytları ve isteğe bağlı not.
  static Future<AiAnswer> photo(Progress p, Uint8List bytes, {bool png = false, String note = ''}) {
    if (bytes.lengthInBytes > 2900000) throw const AiError('bad_image');
    return _send(p, {
      'kind': 'photo',
      'image': {'type': png ? 'image/png' : 'image/jpeg', 'data': base64Encode(bytes)},
      'note': note,
    });
  }

  /// Haftalık plan: zayıf ve okunmamış konular ilerlemeden alınır.
  static Future<AiAnswer> plan(Progress p) {
    final id = p.activeExam;
    final topics = Content.topicsOf(id);
    return _send(p, {
      'kind': 'plan',
      'daysLeft': p.daysLeft(id),
      'dailyGoal': p.dailyGoal,
      'subjects': [for (final s in Content.subjectsOf(id)) s.name],
      'weak': [for (final t in p.weakTopics(id)) t.title],
      'unread': [for (final t in topics.where((t) => !p.readTopics.contains(t.id)).take(12)) t.title],
    });
  }

  /// Özet çıkar: ders notundan konu özeti, hap kartları, kavramlar ve
  /// 5 şıklı sorular. [depth] kisa, orta ya da detayli; [questions] 0–10.
  static Future<AiAnswer> summary(Progress p, {required String title, required String text, String depth = 'orta', int questions = 5}) => _send(p, {
        'kind': 'summary',
        'title': title,
        'text': text.length > 24000 ? text.substring(0, 24000) : text,
        'depth': depth,
        'questions': questions,
      });

  /// Podcast: metin gerçekten özetlenir, iki sunuculu sohbete çevrilir.
  /// [minutes] 4, 8 ya da 15; [quiz] sonda sorulacak soru sayısı (0–4).
  static Future<AiAnswer> podcast(Progress p, {required String title, required String text, required int minutes, int quiz = 0, bool shared = false}) => _send(p, {
        'kind': 'podcast',
        'title': title,
        'text': text.length > 24000 ? text.substring(0, 24000) : text,
        'minutes': minutes,
        'quiz': quiz,
        // Uygulamadaki konu: metin herkes için aynı, sunucuda saklanır (stüdyo sesi de paylaşılır).
        if (shared) 'shared': true,
      });
}
