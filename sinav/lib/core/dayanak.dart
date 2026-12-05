/// Soru dayanağı: sorunun (ya da konusunun) dayandığı kaynak ve resmî metin
/// bağlantısı. Dayanaklar tool/icerik/uret.py'de üretilir (tool/icerik/dayanak.py).
library;

import 'content.dart';
import 'mevzuat_kaynak.dart';
import 'models.dart';

/// Sorunun dayanağı: önce sorunun kendi dayanağı (ör. "Anayasa m. 104"),
/// yoksa konunun dayanağı (ör. "5237 sayılı Türk Ceza Kanunu").
String? sourceOf(Question q) {
  final s = q.source?.trim();
  if (s != null && s.isNotEmpty) return s;
  final t = Content.topicOfQuestion(q.id)?.source?.trim();
  return t == null || t.isEmpty ? null : t;
}

/// Resmî metnin ana sayfası (kanun kayıtta yoksa).
final mevzuatHome = Uri.parse('https://www.mevzuat.gov.tr/');

final _sayili = RegExp(r'(\d{3,4})\s+sayılı');
final _eskiAnayasa = RegExp(r'(1876|1921|1924|1961)\s+(Anayasa|Teşkilat|Kanun-?[ıi] Esasi)', caseSensitive: false);

/// Dayanak bir kanunu numarasıyla ya da kısa adıyla (Anayasa, TCK, CMK...)
/// anıyorsa mevzuat.gov.tr bağlantısı; anmıyorsa null (dokunulamaz).
Uri? dayanakUrl(String source) {
  final m = _sayili.firstMatch(source);
  if (m != null) {
    final no = int.parse(m.group(1)!);
    for (final k in kanunlar) {
      if (k.no == no) return k.url;
    }
    return mevzuatHome;
  }
  if (_eskiAnayasa.hasMatch(source)) return null;
  for (final k in kanunlar) {
    final kisa = k.kisa;
    // Kısa adı tek sözcük olan kanunlar (Anayasa, TCK, CMK, İYUK...).
    if (kisa.contains(' ') || kisa.contains('.')) continue;
    if (RegExp('(^|[^A-Za-zÇĞİÖŞÜçğıöşü])${RegExp.escape(kisa)}').hasMatch(source)) return k.url;
  }
  return null;
}
