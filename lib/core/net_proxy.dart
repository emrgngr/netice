import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart' show rootBundle;

/// Windows'ta Dart'ın ağ istemcisi sistemin vekil sunucu (proxy) ayarını
/// kendiliğinden kullanmaz: okul/kurum ağlarında ya da vekil kullanan
/// güvenlik programlarında tarayıcı açılırken uygulamanın aramaları ve
/// indirmeleri bağlanamaz. Burada Windows'un "Internet Settings" kaydındaki
/// vekil okunur ve tüm HttpClient'lara uygulanır.
///
/// Ayrıca Windows'ta Dart yalnız bilgisayarda o an kurulu kök sertifikalara
/// güvenir; Windows eksik kökleri ancak tarayıcı gibi bir program isteyince
/// indirir. Bu yüzden bazı sitelerde (ör. Wikimedia) "HandshakeException"
/// alınıyordu. Mozilla'nın kök sertifika listesi uygulamayla gelir ve
/// Windows'un kendi kökleriyle birlikte kullanılır.
class SystemProxy {
  static String? _proxy;
  static List<String> _bypass = const [];
  static SecurityContext? _context;

  /// Uygulama açılışında bir kez çağrılır (yalnız Windows).
  static Future<void> init() async {
    if (!Platform.isWindows) return;
    try {
      const key = r'HKCU\Software\Microsoft\Windows\CurrentVersion\Internet Settings';
      final r = await Process.run('reg', ['query', key]);
      final cfg = r.exitCode == 0 ? parseRegQuery(r.stdout.toString()) : null;
      if (cfg != null) {
        _proxy = cfg.$1;
        _bypass = cfg.$2;
      }
    } catch (_) {
      // Kayıt okunamazsa doğrudan bağlanılır.
    }
    try {
      // Sertifikalar burada yalnız okunur; ~150 sertifikanın işlenmesi ilk
      // bağlantıya bırakılır (açılış animasyonu sırasında ana iş parçacığı
      // meşgul olmasın).
      _pem = utf8.decode((await rootBundle.load('assets/certs/mozilla_roots.pem')).buffer.asUint8List());
    } catch (_) {
      // Liste okunamazsa yalnız Windows'un kökleri kullanılır.
    }
    HttpOverrides.global = _ProxyOverrides();
  }

  static String? _pem;

  /// İlk bağlantıda bir kez hazırlanır.
  static SecurityContext? get _rootContext {
    final pem = _pem;
    if (_context == null && pem != null) {
      _pem = null;
      try {
        _context = contextWithRoots(pem);
      } catch (_) {}
    }
    return _context;
  }

  /// Sistemin köklerine [pem] içindeki kök sertifikaları ekler. Zaten kurulu
  /// olan bir kök hata verirse o tek sertifika atlanır.
  static SecurityContext contextWithRoots(String pem, {bool system = true}) {
    final ctx = SecurityContext(withTrustedRoots: system);
    final certs = RegExp(r'-----BEGIN CERTIFICATE-----[\s\S]*?-----END CERTIFICATE-----').allMatches(pem);
    for (final m in certs) {
      try {
        ctx.setTrustedCertificatesBytes(utf8.encode(m.group(0)!));
      } catch (_) {}
    }
    return ctx;
  }

  /// `reg query` çıktısından (vekil, atlanacaklar) çıkarır; vekil kapalıysa null.
  static (String, List<String>)? parseRegQuery(String out) {
    String? v(String name) {
      final m = RegExp('^\\s*$name\\s+REG_\\w+\\s+(.*)\$', multiLine: true).firstMatch(out);
      return m?.group(1)?.trim();
    }

    final enabled = v('ProxyEnable');
    if (enabled == null || int.tryParse(enabled.replaceFirst('0x', ''), radix: 16) != 1) return null;
    final server = v('ProxyServer');
    if (server == null || server.isEmpty) return null;
    // "http=a:8080;https=b:8080" ya da yalnız "a:8080".
    String? proxy;
    if (server.contains('=')) {
      final parts = {
        for (final p in server.split(';'))
          if (p.contains('=')) p.split('=').first.trim().toLowerCase(): p.split('=').last.trim(),
      };
      proxy = parts['https'] ?? parts['http'];
    } else {
      proxy = server;
    }
    if (proxy == null || proxy.isEmpty) return null;
    proxy = proxy.replaceFirst(RegExp(r'^https?://'), '');
    final bypass = (v('ProxyOverride') ?? '')
        .split(';')
        .map((s) => s.trim().toLowerCase())
        .where((s) => s.isNotEmpty)
        .toList();
    return (proxy, bypass);
  }

  static String findProxy(Uri uri) {
    final p = _proxy;
    if (p == null) return 'DIRECT';
    final host = uri.host.toLowerCase();
    final local = host == 'localhost' || host == '127.0.0.1' || !host.contains('.');
    for (final b in _bypass) {
      if (b == '<local>' && local) return 'DIRECT';
      final re = RegExp('^${RegExp.escape(b).replaceAll(r'\*', '.*')}\$');
      if (re.hasMatch(host)) return 'DIRECT';
    }
    // Yerel ağdaki cihazlar (telefondan al, Wi-Fi aktarma) vekilden geçmez.
    if (RegExp(r'^(10|127|192\.168|172\.(1[6-9]|2\d|3[01]))\.').hasMatch(host)) return 'DIRECT';
    return 'PROXY $p; DIRECT';
  }
}

class _ProxyOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) =>
      super.createHttpClient(context ?? SystemProxy._rootContext)..findProxy = SystemProxy.findProxy;
}
