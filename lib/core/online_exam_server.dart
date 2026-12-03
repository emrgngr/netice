// Ekrandan sınavın yerel ağ sunucusu: öğretmenin cihazında çalışır, sınav
// sayfasını ve soruları aynı Wi-Fi'daki öğrencilerin tarayıcılarına verir,
// cevapları alır. İnternete çıkmaz; yalnız oturum açıkken dinler.

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'lan_sync.dart' show LanHost;
import 'online_exam.dart';
import 'online_exam_page.dart';

/// Öğrencilerin bağlandığı kapı (diğer Netice kapılarından ayrı). Doluysa
/// sonraki birkaç kapı denenir.
const onlineExamPort = 47830;

class OnlineExamServer {
  final OnlineExamSession session;

  /// Görsel kimliği → bayt (soru bankası görselleri).
  final Uint8List? Function(String id) image;

  /// PDF kitapçığın sayfa görselleri (PNG), sırayla.
  final List<Uint8List> pages;

  HttpServer? _server;
  List<String> addresses = const [];

  /// Yanlış oda kodu denemeleri (adres → (sayı, ilk deneme)).
  final _tries = <String, (int, DateTime)>{};

  OnlineExamServer(this.session, {required this.image, this.pages = const []});

  int get port => _server?.port ?? 0;
  bool get running => _server != null;

  /// Öğrencinin tarayıcıya yazacağı adresler (ağ başına bir tane).
  List<String> get urls => [for (final a in addresses) 'http://$a${port == 80 ? '' : ':$port'}'];

  /// Karekoddaki bağlantı: oda kodu içinde gelir, öğrenci yalnız numarasını yazar.
  String? get qrUrl => urls.isEmpty ? null : '${urls.first}/?k=${session.roomCode}';

  Future<void> start() async {
    if (_server != null) return;
    Object? last;
    for (var p = onlineExamPort; p < onlineExamPort + 10; p++) {
      try {
        _server = await HttpServer.bind(InternetAddress.anyIPv4, p, shared: false);
        break;
      } catch (e) {
        last = e;
      }
    }
    if (_server == null) throw last ?? StateError('bind');
    _server!.idleTimeout = const Duration(seconds: 30);
    _server!.listen(_handle, onError: (_) {});
    addresses = await LanHost.localAddresses();
  }

  Future<void> stop() async {
    final s = _server;
    _server = null;
    await s?.close(force: true);
  }

  /// Önce Wi-Fi/ethernet gibi özel ağ adresleri.
  Future<void> refreshAddresses() async => addresses = await LanHost.localAddresses();

  Future<void> _handle(HttpRequest req) async {
    final res = req.response;
    res.headers.set('Cache-Control', 'no-store');
    res.headers.set('X-Content-Type-Options', 'nosniff');
    res.headers.set('Referrer-Policy', 'no-referrer');
    try {
      final path = req.uri.path;
      if (req.method == 'GET' && (path == '/' || path == '/index.html')) {
        res.headers.contentType = ContentType.html;
        res.headers.set(
          'Content-Security-Policy',
          "default-src 'self'; img-src 'self' data:; style-src 'unsafe-inline'; script-src 'unsafe-inline'; connect-src 'self'; frame-ancestors 'none'",
        );
        res.write(onlineExamPage);
      } else if (req.method == 'GET' && path == '/api/hello') {
        _json(res, {
          'app': 'netice-online',
          'exam': session.exam.name,
          'className': session.exam.className,
          'teacher': session.teacher,
          'school': session.school,
          'started': session.started,
          'ended': session.ended,
          'idCheck': session.settings.idCheck.name,
          'minutes': session.settings.minutes,
          'questions': session.exam.questionCount,
          'fullscreen': session.settings.fullscreen,
          'warningLimit': session.settings.warningLimit,
          'race': session.race,
          if (session.race) 'players': session.seats.length,
          if (session.race) 'maxPlayers': session.settings.maxPlayers,
          'feedback': session.settings.feedback.name,
        });
      } else if (req.method == 'GET' && path.startsWith('/img/')) {
        await _image(req, path.substring(5));
      } else if (req.method == 'GET' && path.startsWith('/page/')) {
        await _page(req, int.tryParse(path.substring(6)) ?? -1);
      } else if (req.method == 'POST' && path.startsWith('/api/')) {
        final body = await _body(req);
        _json(res, _api(path.substring(5), body, req));
      } else {
        res.statusCode = HttpStatus.notFound;
      }
    } catch (e) {
      try {
        res.statusCode = HttpStatus.badRequest;
      } catch (_) {}
    }
    try {
      await res.close();
    } catch (_) {}
  }

  Map<String, Object?> _api(String name, Map<String, dynamic> b, HttpRequest req) {
    final token = b['token'] as String?;
    OnlineReply r;
    switch (name) {
      case 'join':
        final ip = req.connectionInfo?.remoteAddress.address ?? '?';
        final t = _tries[ip];
        final now = DateTime.now();
        if (t != null && t.$1 >= 8 && now.difference(t.$2) < const Duration(minutes: 2)) {
          r = const OnlineReply.fail('wait');
          break;
        }
        r = session.join(
          code: '${b['code'] ?? ''}',
          number: '${b['number'] ?? ''}',
          device: '${b['device'] ?? ''}',
          name: '${b['name'] ?? ''}',
          avatar: '${b['avatar'] ?? ''}',
        );
        if (r.error == 'code' || r.error == 'number' || r.error == 'name') {
          final old = t == null || now.difference(t.$2) > const Duration(minutes: 2) ? (0, now) : t;
          _tries[ip] = (old.$1 + 1, old.$2);
        } else if (r.ok) {
          _tries.remove(ip);
        }
      case 'paper':
        r = session.paper(token);
      case 'answer':
        r = session.answer(
          token,
          (b['q'] as num?)?.toInt() ?? -1,
          [for (final v in (b['marked'] as List?) ?? const []) (v as num).toInt()],
          ms: (b['ms'] as num?)?.toInt() ?? 0,
          text: b['text'] is String ? b['text'] as String : null,
          check: b['check'] == true,
        );
      case 'event':
        r = session.event(token, '${b['type'] ?? ''}', ms: (b['ms'] as num?)?.toInt() ?? 0, shown: (b['q'] as num?)?.toInt());
      case 'submit':
        r = session.submit(token);
      default:
        r = const OnlineReply.fail('bad');
    }
    return r.ok ? {'ok': true, ...r.data} : {'ok': false, 'error': r.error};
  }

  Future<void> _image(HttpRequest req, String id) async {
    final res = req.response;
    final allowed = <String>{
      for (final q in session.items) ...[?q.image, ?q.passageImage, for (final c in q.choiceImages) ?c, ?q.solutionImage],
    };
    final seat = session.seatByToken(req.uri.queryParameters['t']);
    final bytes = allowed.contains(id) && seat != null && session.started ? image(id) : null;
    if (bytes == null) {
      res.statusCode = HttpStatus.notFound;
      return;
    }
    res.headers.contentType = bytes.length > 4 && bytes[0] == 0x89 ? ContentType('image', 'png') : ContentType('image', 'jpeg');
    res.add(bytes);
  }

  Future<void> _page(HttpRequest req, int n) async {
    final res = req.response;
    final seat = session.seatByToken(req.uri.queryParameters['t']);
    if (seat == null || !session.started || n < 0 || n >= pages.length) {
      res.statusCode = HttpStatus.notFound;
      return;
    }
    res.headers.contentType = ContentType('image', 'png');
    res.add(pages[n]);
  }

  static Future<Map<String, dynamic>> _body(HttpRequest req) async {
    final b = BytesBuilder(copy: false);
    await for (final chunk in req) {
      b.add(chunk);
      if (b.length > 64 * 1024) throw const FormatException('large');
    }
    if (b.isEmpty) return {};
    final j = jsonDecode(utf8.decode(b.takeBytes()));
    return j is Map<String, dynamic> ? j : {};
  }

  static void _json(HttpResponse res, Map<String, Object?> data) {
    res.headers.contentType = ContentType.json;
    res.write(jsonEncode(data));
  }
}
