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
