import 'dart:io';

/// Windows'ta Dart'ın ağ istemcisi sistemin vekil sunucu (proxy) ayarını
/// kendiliğinden kullanmaz: okul/kurum ağlarında ya da vekil kullanan
/// güvenlik programlarında tarayıcı açılırken uygulamanın aramaları ve
/// indirmeleri bağlanamaz. Burada Windows'un "Internet Settings" kaydındaki
/// vekil okunur ve tüm HttpClient'lara uygulanır.
class SystemProxy {
  static String? _proxy;
  static List<String> _bypass = const [];

  /// Uygulama açılışında bir kez çağrılır (yalnız Windows).
  static Future<void> init() async {
    if (!Platform.isWindows) return;
    try {
      const key = r'HKCU\Software\Microsoft\Windows\CurrentVersion\Internet Settings';
      final r = await Process.run('reg', ['query', key]);
      if (r.exitCode != 0) return;
      final cfg = parseRegQuery(r.stdout.toString());
      if (cfg == null) return;
      _proxy = cfg.$1;
      _bypass = cfg.$2;
      HttpOverrides.global = _ProxyOverrides();
    } catch (_) {
      // Kayıt okunamazsa doğrudan bağlanılır.
    }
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
      super.createHttpClient(context)..findProxy = SystemProxy.findProxy;
}
