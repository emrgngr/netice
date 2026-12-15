/// PDF çıktısı sınırı ve Netice Sınav mağaza bağlantıları.
///
/// Ücretsiz sürümde konu anlatımı, hap bilgi ve test PDF'leri dönem başına
/// [PdfKota.sinir] adetle sınırlıdır; Pro'da sınırsızdır. Sayaç cihazda
/// tutulur (hesap yok). Aynı belgeyi paylaşmak, yazdırmak ve kaydetmek tek
/// sayılır: sayaç yeni bir belge üretildiğinde artar.
library;

import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

import 'pro.dart';
import 'updates.dart' show playStoreUrl, websiteUrl;

enum PdfDonem { gun, ay }

class PdfKota extends ChangeNotifier {
  PdfKota._();
  static final instance = PdfKota._();

  /// Ücretsiz sürümde dönem başına PDF hakkı ve dönem (kullanıcı kararı).
  static const sinir = 3;
  static const donem = PdfDonem.gun;

  String _anahtar = '';
  int _kullanilan = 0;
  bool _yuklendi = false;
  DateTime? _debugNow;

  /// Testlerde dosyaya yazılmaz.
  bool persist = !kIsWeb;

  DateTime get _now => _debugNow ?? DateTime.now();
  String get _buDonem => donem == PdfDonem.gun
      ? '${_now.year}-${_now.month}-${_now.day}'
      : '${_now.year}-${_now.month}';

  bool get sinirsiz => SinavPro.instance.isPro;
  int get kullanilan => _anahtar == _buDonem ? _kullanilan : 0;
  int get kalan => sinirsiz ? 1 << 30 : (sinir - kullanilan).clamp(0, sinir);
  bool get izinVar => sinirsiz || kalan > 0;

  @visibleForTesting
  void debugSet({int kullanilan = 0, DateTime? now}) {
    _debugNow = now;
    _anahtar = _buDonem;
    _kullanilan = kullanilan;
    _yuklendi = true;
    persist = false;
    notifyListeners();
  }

  Future<File> _file() async {
    final dir = await getApplicationSupportDirectory();
    return File('${dir.path}${Platform.pathSeparator}netice_sinav_pdf.json');
  }

  Future<void> load() async {
    if (_yuklendi) return;
    _yuklendi = true;
    if (!persist) return;
    try {
      final f = await _file();
      if (!await f.exists()) return;
      final j = jsonDecode(await f.readAsString());
      if (j is! Map) return;
      _anahtar = '${j['donem'] ?? ''}';
      _kullanilan = (j['adet'] as num?)?.toInt() ?? 0;
      notifyListeners();
    } catch (_) {}
  }

  /// Yeni bir belge üretildi: ücretsiz sürümde hakkı bir azaltır.
  Future<void> kullan() async {
    if (sinirsiz) return;
    if (_anahtar != _buDonem) {
      _anahtar = _buDonem;
      _kullanilan = 0;
    }
    _kullanilan++;
    notifyListeners();
    if (!persist) return;
    try {
      await (await _file()).writeAsString(jsonEncode({'donem': _anahtar, 'adet': _kullanilan}));
    } catch (_) {}
  }
}

/// Netice Sınav'ın mağaza bağlantıları (PDF alt bilgisi ve indirme kartları).
/// Bir mağazada yayına girince [canli] true yapılır ve bağlantı doldurulur;
/// o zamana kadar rozet indirme sayfasına gider ve "çok yakında" notu çıkar.
class SinavMagaza {
  final String id, ad, url;
  final bool canli;
  const SinavMagaza(this.id, this.ad, this.url, this.canli);

  /// Herkesin açabileceği indirme sayfası (karekod buraya gider).
  static const indirmeSayfasi = '$websiteUrl#indir';

  static const hepsi = [
    SinavMagaza('google_play', 'Google Play', playStoreUrl, false),
    SinavMagaza('app_store', 'App Store', indirmeSayfasi, false),
    SinavMagaza('microsoft', 'Microsoft Store', indirmeSayfasi, false),
    SinavMagaza('mac_app_store', 'Mac App Store', indirmeSayfasi, false),
  ];

  static bool get hepsiCanli => hepsi.every((m) => m.canli);
}
