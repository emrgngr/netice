import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:path_provider/path_provider.dart';

/// Telefonsuz dağıtım için kişisel sonuç kodları (ör. `7K4M-92QX`).
///
/// Kod yalnız bu cihazda kullanılır: Sonuç köşesi, akıllı tahta ve kapalı
/// fişte öğrenci sonucunu bu kodla açar; kodlu ilan listesinde yalnız son 4
/// karakteri görünür. Kodlar sınav başına sabittir (fiş yeniden basılsa da
/// aynı kalır) ve uygulamanın klasöründeki `sonuc_kodlari.json` dosyasında
/// saklanır; hiçbir yere gönderilmez.
class ResultCodes {
  ResultCodes._();
  static final instance = ResultCodes._();

  /// Testlerde başka klasör kullanmak için.
  static Directory? dirOverride;

  /// Karıştırılan harfler yok: I, O, 0, 1, L, U.
  static const alphabet = 'ABCDEFGHJKMNPQRSTVWXYZ23456789';

  /// sınav kimliği → öğrenci kimliği → kod (tiresiz, 8 karakter)
  final Map<String, Map<String, String>> _codes = {};
  bool _loaded = false;

  Future<File> _file() async {
    final dir = dirOverride ?? await getApplicationSupportDirectory();
    return File('${dir.path}${Platform.pathSeparator}sonuc_kodlari.json');
  }

  Future<void> load() async {
    if (_loaded) return;
    _loaded = true;
    try {
      final f = await _file();
      if (!await f.exists()) return;
      final j = jsonDecode(await f.readAsString());
      if (j is Map) {
        for (final e in j.entries) {
          if (e.value is Map) _codes['${e.key}'] = (e.value as Map).map((k, v) => MapEntry('$k', '$v'));
        }
      }
    } catch (_) {
      // Bozuk dosya: kodlar yeniden üretilir.
    }
  }

  Future<void> _save() async {
    final f = await _file();
    await f.parent.create(recursive: true);
    await f.writeAsString(jsonEncode(_codes));
  }

  static String random([math.Random? r]) {
    final rnd = r ?? math.Random.secure();
    return List.generate(8, (_) => alphabet[rnd.nextInt(alphabet.length)]).join();
  }

  /// Okunaklı biçim: `7K4M-92QX`.
  static String pretty(String code) => code.length == 8 ? '${code.substring(0, 4)}-${code.substring(4)}' : code;

  /// Kodun ilan listesinde görünen son 4 karakteri.
  static String tail(String code) => code.length >= 4 ? code.substring(code.length - 4) : code;

  /// Yazılanı karşılaştırılabilir biçime getirir (tire, boşluk atılır; küçük
  /// harf büyür; O→0 değil, karıştırılan harfler zaten yok).
  static String normalize(String s) => s.toUpperCase().replaceAll(RegExp(r'[^A-Z0-9]'), '');

  /// Bu sınavın öğrenci kodları; eksik olanlar üretilip kaydedilir. Aynı
  /// sınavda iki öğrenci aynı kodu, aynı son 4 karakteri almaz.
  Future<Map<String, String>> codesFor(String examId, Iterable<String> studentIds) async {
    await load();
    final m = _codes.putIfAbsent(examId, () => {});
    var changed = false;
    final tails = {for (final c in m.values) tail(c)};
    for (final id in studentIds) {
      if (m.containsKey(id)) continue;
      String c;
      do {
        c = random();
      } while (tails.contains(tail(c)));
      tails.add(tail(c));
      m[id] = c;
      changed = true;
    }
    if (changed) await _save();
    return {for (final id in studentIds) id: m[id]!};
  }

  /// Bu sınavın kodlarını yeniler (kodlar dağıldıysa ya da kaybolduysa).
  Future<void> reset(String examId) async {
    await load();
    _codes.remove(examId);
    await _save();
  }
}
