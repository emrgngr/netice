import 'dart:io';

import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

import 'fonts.dart';

/// Kütüphaneden (Google Fonts) seçilen yazı tiplerini bir kez indirip cihazda
/// saklar; uygulamaya yükler ve PDF'ler için dosyalarını verir. İnternet
/// yalnız ilk seçimde gerekir.
class FontDownloads {
  /// Testlerde elle verilebilir; yoksa uygulama destek klasörü/fonts.
  static Directory? dir;

  /// Testlerde internete çıkılmasın diye kapatılır.
  static bool allowNetwork = true;
  static final _registered = <String>{};
  static final _pending = <String, Future<bool>>{};

  static Future<Directory> _dir() async {
    final d = dir ?? Directory('${(await getApplicationSupportDirectory()).path}/fonts');
    if (!d.existsSync()) d.createSync(recursive: true);
    return d;
  }

  static String _safe(String name) => name.replaceAll(RegExp(r'[^A-Za-z0-9]'), '_');

  static Future<File> _file(AppFont f, bool bold) async =>
      File('${(await _dir()).path}/${_safe(f.name)}-${bold ? 'Bold' : 'Regular'}.ttf');

  /// Cihazda var mı (uygulamayla gelenler hep var).
  static Future<bool> isReady(AppFont f) async => !f.online || (await _file(f, false)).existsSync();

  /// Bu oturumda uygulamaya yüklendi mi (önizleme kendi yazısıyla görünür).
  static bool isRegistered(AppFont f) => !f.online || _registered.contains(f.family);

  /// Yazı tipinin dosyası (kalın yoksa normal); indirilmemişse null.
  static Future<Uint8List?> bytes(AppFont f, {bool bold = false}) async {
    if (!f.online) {
      final a = f.asset(bold: bold);
      if (a == null) return null;
      return (await rootBundle.load(a)).buffer.asUint8List();
    }
    final b = await _file(f, bold);
    if (b.existsSync()) return b.readAsBytesSync();
    final r = await _file(f, false);
    return r.existsSync() ? r.readAsBytesSync() : null;
  }

  /// Google Fonts'tan TrueType adresini bulur. Eski tarayıcı kimliğiyle
  /// istenince CSS içinde .ttf dosyası verilir.
  static Future<String?> _url(String name, int weight, http.Client c) async {
    final q = Uri.encodeQueryComponent(name);
    final res = await c.get(Uri.parse('https://fonts.googleapis.com/css2?family=$q:wght@$weight'),
        headers: {'User-Agent': 'Mozilla/4.0'}).timeout(const Duration(seconds: 20));
    if (res.statusCode != 200) {
      if (weight != 400) return null;
      // Ağırlık ekseni olmayan yazı tipleri yalnız adla istenir.
      final r2 = await c.get(Uri.parse('https://fonts.googleapis.com/css2?family=$q'),
          headers: {'User-Agent': 'Mozilla/4.0'}).timeout(const Duration(seconds: 20));
      if (r2.statusCode != 200) return null;
      return RegExp(r'url\((https://[^)]+\.ttf)\)').firstMatch(r2.body)?.group(1);
    }
    return RegExp(r'url\((https://[^)]+\.ttf)\)').firstMatch(res.body)?.group(1);
  }

  /// İndirir (gerekirse) ve uygulamaya yükler. Başarılıysa true.
  static Future<bool> ensure(AppFont f) {
    if (!f.online) return Future.value(true);
    return _pending[f.key] ??= _ensure(f).whenComplete(() {
      _pending.remove(f.key);
    });
  }

  static Future<bool> _ensure(AppFont f) async {
    try {
      final regular = await _file(f, false);
      if (!regular.existsSync()) {
        if (!allowNetwork) return false;
        final c = http.Client();
        try {
          for (final bold in [false, true]) {
            final url = await _url(f.name, bold ? 700 : 400, c);
            if (url == null) {
              if (!bold) return false;
              continue;
            }
            final res = await c.get(Uri.parse(url)).timeout(const Duration(seconds: 90));
            if (res.statusCode != 200 || res.bodyBytes.length < 1000) {
              if (!bold) return false;
              continue;
            }
            final out = await _file(f, bold);
            await out.writeAsBytes(res.bodyBytes, flush: true);
          }
        } finally {
          c.close();
        }
      }
      return await register(f);
    } catch (_) {
      return false;
    }
  }

  /// Cihazdaki dosyaları uygulamaya yükler (indirmeden).
  static Future<bool> register(AppFont f) async {
    if (!f.online) return true;
    if (_registered.contains(f.family)) return true;
    final regular = await bytes(f);
    if (regular == null) return false;
    final loader = FontLoader(f.family)..addFont(Future.value(ByteData.sublistView(regular)));
    final bold = await _file(f, true);
    if (bold.existsSync()) loader.addFont(Future.value(ByteData.sublistView(bold.readAsBytesSync())));
    await loader.load();
    _registered.add(f.family);
    return true;
  }

  /// İndirilen yazı tiplerinin listesi (kütüphanede "İndirilenler").
  static Future<Set<String>> downloadedNames() async {
    try {
      final d = await _dir();
      return {
        for (final e in d.listSync())
          if (e.path.endsWith('-Regular.ttf')) e.uri.pathSegments.last.replaceAll('-Regular.ttf', ''),
      };
    } catch (_) {
      return {};
    }
  }

  static String safeName(String name) => _safe(name);
}
