import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../l10n/l10n.dart';

/// Hata ekranında gösterilecek kısa ve anlaşılır metin. Telefonun iç
/// bileşenlerinden gelen ham hata kodları ve uzun teknik dökümler
/// (yığın izi) kullanıcıya gösterilmez; ayrıntı yalnız günlüğe yazılır.
String errorText(Object e) {
  debugPrint('Netice hata: $e');
  if (e is PlatformException) return tr('Telefonun bir bileşeni yanıt vermedi. Uygulamayı kapatıp yeniden açın; sorun sürerse bize yazın.');
  if (e is MissingPluginException) return tr('Bu özellik bu cihazda kullanılamıyor.');
  if (e is OutOfMemoryError) return tr('Belge çok büyük, cihazın belleği yetmedi. Daha az not ya da sayfa seçip yeniden deneyin.');
  var t = e.toString().replaceFirst(RegExp(r'^(Exception|Bad state|FormatException|FileSystemException): ?'), '');
  final nl = t.indexOf('\n');
  if (nl >= 0) t = t.substring(0, nl);
  if (t.length > 160) t = '${t.substring(0, 157)}…';
  return t.trim().isEmpty ? tr('Beklenmeyen bir sorun oluştu.') : t;
}
