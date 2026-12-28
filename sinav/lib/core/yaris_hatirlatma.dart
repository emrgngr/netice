import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../l10n/l10n.dart';
import 'bilgi_yarisi.dart';
import 'progress.dart';

/// "Günün yarışı seni bekliyor" hatırlatması (Android ve iPhone). İnternet ve
/// sunucu gerekmez; bildirimi telefon kendisi kurar. Kullanıcı açmadıkça
/// kapalıdır, o gün yarışıldıysa gelmez.
class YarisHatirlatma {
  YarisHatirlatma._();
  static const _ch = MethodChannel('netice_sinav/hatirlatma');
  static const varsayilan = 20 * 60;
  static const saatler = [8 * 60, 12 * 60, 17 * 60, 18 * 60, 19 * 60, 20 * 60, 21 * 60, 22 * 60];

  /// Testlerde platformdan bağımsız açılır.
  @visibleForTesting
  static bool? destekliTest;
  static bool get destekli => destekliTest ?? (!kIsWeb && (Platform.isAndroid || Platform.isIOS));

  static String saat(int dakika) => '${(dakika ~/ 60).toString().padLeft(2, '0')}:${(dakika % 60).toString().padLeft(2, '0')}';

  /// Bildirim izni ister (gerekiyorsa) ve hatırlatmayı kurar. İzin verilmediyse false.
  static Future<bool> ac(Progress p, int dakika) async {
    try {
      if (await _ch.invokeMethod<bool>('izin') != true) return false;
    } catch (_) {
      return false;
    }
    p.setYarisHatirlat(dakika);
    await guncelle(p);
    return true;
  }

  static Future<void> kapat(Progress p) async {
    p.setYarisHatirlat(-1);
    await guncelle(p);
  }

  static String? _son;

  @visibleForTesting
  static Map<String, Object?> veri(Progress p, DateTime simdi) {
    final alan = BilgiYarisi.alan(p);
    final bitti = p.gununYarisi(alan, simdi) != null;
    final seri = p.yarisSerisi(alan, simdi);
    return {
      'dakika': p.yarisHatirlat,
      'kanalAdi': tr('Yarış hatırlatması'),
      'baslik': tr('Günün yarışı seni bekliyor'),
      'metin': tr('{0} soru, birkaç dakika. Bugün herkes aynı sorularda yarışıyor.', [BilgiYarisi.gunlukSoru]),
      // Seri yazısı yalnız sıradaki yarış gününde doğrudur; sonraki günlerde genel yazı çıkar.
      'seriMetin': seri == 0 ? '' : tr('{0} günlük yarış serini koru. Bugünün soruları hazır.', [seri]),
      'seriGun': dayKey(bitti ? DateTime(simdi.year, simdi.month, simdi.day + 1) : simdi),
      'bittiGun': bitti ? dayKey(simdi) : '',
      'gun': dayKey(simdi),
    };
  }

  /// Uygulama açılınca ve yarış bitince çağrılır; değişiklik yoksa iş yapmaz.
  static Future<void> guncelle(Progress p) async {
    if (!destekli) return;
    // Hiç açılmadıysa telefona dokunma.
    if (p.yarisHatirlat < 0 && !p.yarisSoruldu) return;
    final v = veri(p, DateTime.now());
    if ('$v' == _son) return;
    _son = '$v';
    try {
      await _ch.invokeMethod('kur', v);
    } catch (_) {}
  }

  /// Bildirime dokunulunca açılacak ekran ("yaris", "mevzuat:kimlik"; iPhone).
  /// Android'de widget kanalı kullanılır.
  static void dinle(void Function(String hedef) ac) {
    if (kIsWeb || !Platform.isIOS) return;
    _ch.setMethodCallHandler((c) async {
      if (c.method == 'ac' && c.arguments is String) ac(c.arguments as String);
      return null;
    });
    _ch.invokeMethod<String>('acilis').then((v) {
      if (v != null && v.isNotEmpty) ac(v);
    }).catchError((_) {});
  }
}
