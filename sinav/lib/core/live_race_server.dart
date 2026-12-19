// Canlı yarışmanın yerel ağ sunucusu: yarışmayı kuranın cihazında çalışır,
// oyuncu sayfasını aynı Wi-Fi'daki (ya da kuranın telefon hotspot'una bağlı)
// arkadaşların tarayıcısına verir, cevapları alır. İnternete çıkmaz; yalnız
// yarışma ekranı açıkken dinler.

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'flavor.dart';
import 'live_race.dart';
import 'live_race_page.dart';

const liveRacePort = 47860;

class LiveRaceServer {
  final LiveRace race;

  /// Bir oyuncu katıldığında ya da cevap verdiğinde (kuranın ekranı yenilenir).
  final void Function() onChange;

  HttpServer? _server;
  List<String> addresses = const [];

  /// Yanlış PIN denemeleri (adres → (sayı, ilk deneme)).
  final _tries = <String, (int, DateTime)>{};

  LiveRaceServer(this.race, {required this.onChange});

  int get port => _server?.port ?? 0;
  bool get running => _server != null;

  /// Tarayıcıya yazılacak adresler (ağ başına bir tane).
  List<String> get urls => [for (final a in addresses) 'http://$a:$port'];

  /// Karekoddaki bağlantı: PIN içinde gelir, oyuncu yalnız takma adını yazar.
  String? get qrUrl => urls.isEmpty ? null : '${urls.first}/?p=${race.pin}';

  Future<void> start() async {
    if (_server != null) return;
    Object? last;
    for (var p = liveRacePort; p < liveRacePort + 10; p++) {
      try {
        _server = await HttpServer.bind(InternetAddress.anyIPv4, p);
        break;
      } catch (e) {
        last = e;
      }
    }
    if (_server == null) throw last ?? StateError('bind');
    _server!.idleTimeout = const Duration(seconds: 20);
    _server!.listen(_handle, onError: (_) {});
    addresses = await localAddresses();
  }

  Future<void> stop() async {
    final s = _server;
    _server = null;
    await s?.close(force: true);
  }

  Future<void> refreshAddresses() async => addresses = await localAddresses();

  static Future<List<String>> localAddresses() async {
    try {
      final ifs = await NetworkInterface.list(type: InternetAddressType.IPv4, includeLoopback: false);
      final out = <String>[
        for (final i in ifs)
          for (final a in i.addresses)
            if (_private(a.address)) a.address,
      ];
      // Önce ev/okul Wi-Fi'ı (192.168.x), sonra diğerleri.
      out.sort((a, b) => (a.startsWith('192.168.') ? 0 : 1).compareTo(b.startsWith('192.168.') ? 0 : 1));
      return out.toSet().toList();
    } catch (_) {
      return const [];
    }
  }

  static bool _private(String a) {
    if (a.startsWith('10.') || a.startsWith('192.168.')) return true;
    final p = a.split('.');
    if (p.length == 4 && p[0] == '172') {
      final b = int.tryParse(p[1]) ?? 0;
      return b >= 16 && b <= 31;
    }
    return false;
  }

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
        // Netice Kolluk derlemesinde oyuncu sayfası da kendi adını gösterir.
        res.write(AppFlavor.kolluk ? liveRacePage.replaceAll('Netice Sınav', AppFlavor.name) : liveRacePage);
      } else if (req.method == 'GET' && path == '/api/hello') {
        _json(res, {'app': 'netice-sinav-yarisma', 'title': race.title, 'phase': race.phase.name, 'players': race.players.length});
      } else if (req.method == 'GET' && path == '/api/state') {
        final p = race.byToken(req.uri.queryParameters['t']);
        if (p == null) {
          _json(res, {'ok': false, 'error': 'token'});
        } else {
          p.seen = DateTime.now();
          _json(res, {'ok': true, ...race.stateFor(p)});
        }
      } else if (req.method == 'POST' && path == '/api/join') {
        final b = await _body(req);
        final ip = req.connectionInfo?.remoteAddress.address ?? '?';
        final now = DateTime.now();
        final t = _tries[ip];
        if (t != null && t.$1 >= 8 && now.difference(t.$2) < const Duration(minutes: 2)) {
          _json(res, {'ok': false, 'error': 'wait'});
        } else {
          final (p, err) = race.join(pin: '${b['pin'] ?? ''}', nick: '${b['nick'] ?? ''}', avatar: '${b['av'] ?? ''}', token: b['t'] as String?);
          if (err == 'pin') {
            final old = t == null || now.difference(t.$2) > const Duration(minutes: 2) ? (0, now) : t;
            _tries[ip] = (old.$1 + 1, old.$2);
          }
          if (p != null) onChange();
          _json(res, p == null ? {'ok': false, 'error': err} : {'ok': true, 't': p.token, 'nick': p.nick, 'av': p.avatar});
        }
      } else if (req.method == 'POST' && path == '/api/answer') {
        final b = await _body(req);
        final p = race.byToken(b['t'] as String?);
        final pts = p == null ? null : race.answer(p, (b['c'] as num?)?.toInt() ?? -1);
        if (pts != null) onChange();
        _json(res, pts == null ? {'ok': false} : {'ok': true});
      } else {
        res.statusCode = HttpStatus.notFound;
      }
    } catch (_) {
      try {
        res.statusCode = HttpStatus.badRequest;
      } catch (_) {}
    }
    try {
      await res.close();
    } catch (_) {}
  }

  static Future<Map<String, dynamic>> _body(HttpRequest req) async {
    final b = BytesBuilder(copy: false);
    await for (final chunk in req) {
      b.add(chunk);
      if (b.length > 8 * 1024) throw const FormatException('large');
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
