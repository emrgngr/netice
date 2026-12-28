/// Ücretsiz sürümün sınırları: günlük soru, haftalık karma deneme, aylık
/// tutanak çıktısı. Pro'da (ve Pro denemesinde) hiçbiri yoktur.
///
/// İçerik kilitlenmez: konu anlatımı, hap bilgi, mevzuat, arama, yanlış
/// defteri tekrarı ve günlük paket sınırsız kalır.
///
/// Sınırlar uygulamada KAPALI gelir. Açmak için `reklamlar` dalındaki
/// surum/sinav.json (kolluk.json) dosyasına yazılır, güncelleme gerekmez:
///   "pro_sinir": {"android": true, "windows": true}
/// Sayılar da oradan değiştirilebilir: "soru": 50, "deneme": 1, "tutanak": 3.
/// Pro'nun satılmadığı cihazda sınır hiçbir zaman çalışmaz.
library;

import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

import 'pro.dart';

enum Kota {
  /// Günde kaç yeni soru.
  soru(50),

  /// Haftada (pazartesiden) kaç karma deneme / sınav provası.
  deneme(1),

  /// Ayda kaç tutanağın Word/PDF çıktısı.
  tutanak(3);

  final int varsayilan;
  const Kota(this.varsayilan);
}

class ProSinir extends ChangeNotifier {
  ProSinir._() {
    SinavPro.instance.addListener(_proDegisti);
  }
  static final instance = ProSinir._();

  /// Sınırlar açılmadan önce uygulamayı kullananlara tanınan geçiş süresi.
  static const gecisSuresi = Duration(days: 30);

  /// Bu cihazda daha önce çalışılmış mı (main doldurur).
  bool Function() calismaVar = () => false;

  bool _uzak = false;
  Map<Kota, int> _uzakSayi = const {};

  /// Sınırların bu cihazda ilk görüldüğü an ve o gün eski kullanıcı mıydı.
  DateTime? _basladi;
  bool _eski = false;
  bool _kartKapali = false;

  final Map<Kota, (String, int)> _sayac = {};
  bool _yuklendi = false;
  DateTime? _debugNow;

  /// Testlerde dosyaya yazılmaz.
  bool persist = !kIsWeb;

  DateTime get _now => _debugNow ?? DateTime.now();

  /// Sürüm dosyasındaki "pro_sinir" alanı (UpdateService doldurur).
  void uzaktan(Object? j, String platform) {
    final acik = j == true || (j is Map && j[platform] == true);
    final sayi = <Kota, int>{
      if (j is Map)
        for (final k in Kota.values)
          if (j[k.name] case final num n when n >= 1) k: n.toInt(),
    };
    if (acik == _uzak && mapEquals(sayi, _uzakSayi)) return;
    _uzak = acik;
    _uzakSayi = sayi;
    _baslat();
    notifyListeners();
  }

  /// Sınırlar bu cihazda geçerli mi (Pro ya da geçiş süresi olsa bile).
  bool get planli => _uzak && SinavPro.instance.salesOpen;

  DateTime? get gecisSonu => planli && _eski ? _basladi?.add(gecisSuresi) : null;
  bool get gecis => gecisSonu != null && _now.isBefore(gecisSonu!);

  /// Sınır şu an bu kullanıcıya uygulanıyor mu. Kayıt okunmadan uygulanmaz.
  bool get etkin => _yuklendi && planli && !gecis && !SinavPro.instance.isPro;

  int sinir(Kota k) => _uzakSayi[k] ?? k.varsayilan;

  String _donem(Kota k) => switch (k) {
        Kota.soru => '${_now.year}-${_now.month}-${_now.day}',
        Kota.deneme => () {
            final p = DateTime(_now.year, _now.month, _now.day - (_now.weekday - 1));
            return '${p.year}-${p.month}-${p.day}';
          }(),
        Kota.tutanak => '${_now.year}-${_now.month}',
      };

  int kullanilan(Kota k) {
    final s = _sayac[k];
    return s != null && s.$1 == _donem(k) ? s.$2 : 0;
  }

  int kalan(Kota k) => etkin ? (sinir(k) - kullanilan(k)).clamp(0, sinir(k)) : 1 << 30;
  bool izinVar(Kota k) => kalan(k) > 0;

  /// Haktan düşer; sınır uygulanmıyorsa sayılmaz.
  void kullan(Kota k, [int n = 1]) {
    if (!etkin || n <= 0) return;
    _sayac[k] = (_donem(k), kullanilan(k) + n);
    notifyListeners();
    _save();
  }

  /// Eski kullanıcıya geçiş süresini bildiren kart gösterilsin mi (Pro denemesi sürerken beklenir).
  bool get gecisKarti => gecis && !_kartKapali && !SinavPro.instance.isPro;
  void gecisKartiniKapat() {
    _kartKapali = true;
    notifyListeners();
    _save();
  }

  void _proDegisti() {
    _baslat();
    notifyListeners();
  }

  void _baslat() {
    if (!_yuklendi || !planli || _basladi != null) return;
    _basladi = _now;
    _eski = calismaVar();
    _save();
  }

  Future<File> _file() async {
    final dir = await getApplicationSupportDirectory();
    return File('${dir.path}${Platform.pathSeparator}netice_sinav_sinir.json');
  }

  Future<void> load() async {
    if (_yuklendi) return;
    if (persist) {
      try {
        final f = await _file();
        if (await f.exists()) {
          final j = jsonDecode(await f.readAsString());
          if (j is Map) {
            _basladi = DateTime.tryParse('${j['basladi'] ?? ''}');
            _eski = j['eski'] == true;
            _kartKapali = j['kartKapali'] == true;
            for (final k in Kota.values) {
              if (j[k.name] case [final String d, final num n]) _sayac[k] = (d, n.toInt());
            }
          }
        }
      } catch (_) {}
    }
    _yuklendi = true;
    _baslat();
    notifyListeners();
  }

  Future<void> _yaz = Future.value();

  /// Yazmalar sıraya girer: hızlı cevaplarda dosya bozulmasın.
  void _save() {
    if (!persist) return;
    final s = jsonEncode({
      'basladi': _basladi?.toIso8601String(),
      'eski': _eski,
      'kartKapali': _kartKapali,
      for (final e in _sayac.entries) e.key.name: [e.value.$1, e.value.$2],
    });
    _yaz = _yaz.then((_) async {
      try {
        await (await _file()).writeAsString(s);
      } catch (_) {}
    });
  }

  @visibleForTesting
  void debugSet({bool acik = false, bool eski = false, DateTime? basladi, DateTime? now, Map<Kota, int> kullanilan = const {}}) {
    persist = false;
    _yuklendi = true;
    _uzak = acik;
    _uzakSayi = const {};
    _debugNow = now;
    _eski = eski;
    _basladi = basladi ?? (acik ? _now : null);
    _kartKapali = false;
    _sayac
      ..clear()
      ..addAll({for (final e in kullanilan.entries) e.key: (_donem(e.key), e.value)});
    notifyListeners();
  }

  @visibleForTesting
  void debugSaat(DateTime t) {
    _debugNow = t;
    notifyListeners();
  }
}
