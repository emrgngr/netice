import 'dart:convert';
import 'dart:isolate';

/// Büyük JSON metnini ayrı bir iş parçacığında çözer; ekran (ör. açılış
/// animasyonu) bu sırada takılmaz. Küçük metinler doğrudan çözülür.
Future<Object?> decodeJsonOffMain(String text) async {
  if (text.length < 200000) return jsonDecode(text);
  try {
    return await Isolate.run(() => jsonDecode(text));
  } catch (_) {
    return jsonDecode(text);
  }
}

/// Büyük veriyi ayrı iş parçacığında JSON metnine çevirir (kaydederken ekran
/// takılmasın). Küçük veri doğrudan çevrilir.
Future<String> encodeJsonOffMain(Object? value, {bool large = false}) async {
  if (!large) return jsonEncode(value);
  try {
    return await Isolate.run(() => jsonEncode(value));
  } catch (_) {
    return jsonEncode(value);
  }
}
