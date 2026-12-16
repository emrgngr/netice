import 'dart:convert';
import 'dart:ui' show Locale, PlatformDispatcher, TextDirection;

import 'package:flutter/services.dart' show rootBundle;

import '../core/flavor.dart';

/// Uygulamanın arayüz dilleri. Kaynak dil Türkçedir: çeviri tabloları
/// (`assets/l10n/<dil>.json`) Türkçe metni anahtar olarak kullanır. Çevirisi
/// olmayan metin İngilizce, o da yoksa Türkçe gösterilir. Ders içerikleri
/// (konu özeti, hap bilgi, soru) Türkiye'deki sınavlara ait olduğu için Türkçe kalır.
class AppLanguage {
  final String code;
  final String name; // kendi dilinde
  final String flag;
  const AppLanguage(this.code, this.name, this.flag);

  static const all = [
    AppLanguage('tr', 'Türkçe', '🇹🇷'),
    AppLanguage('en', 'English', '🇬🇧'),
    AppLanguage('az', 'Azərbaycan', '🇦🇿'),
    AppLanguage('de', 'Deutsch', '🇩🇪'),
    AppLanguage('ar', 'العربية', '🇸🇦'),
    AppLanguage('es', 'Español', '🇪🇸'),
    AppLanguage('ru', 'Русский', '🇷🇺'),
    AppLanguage('it', 'Italiano', '🇮🇹'),
    AppLanguage('fr', 'Français', '🇫🇷'),
    AppLanguage('zh', '中文', '🇨🇳'),
    AppLanguage('ja', '日本語', '🇯🇵'),
    AppLanguage('pt', 'Português (Brasil)', '🇧🇷'),
    AppLanguage('hi', 'हिन्दी', '🇮🇳'),
    AppLanguage('id', 'Bahasa Indonesia', '🇮🇩'),
    AppLanguage('ko', '한국어', '🇰🇷'),
  ];

  static AppLanguage byCode(String c) => all.firstWhere((l) => l.code == c, orElse: () => all.first);
}

class L10n {
  static String _code = 'tr';
  static Map<String, String> _map = const {};

  /// Etkin dil kodu.
  static String get code => _code;
  static Locale get locale => Locale(_code);
  static bool get rtl => _code == 'ar';
  static TextDirection get direction => rtl ? TextDirection.rtl : TextDirection.ltr;

  /// Testlerde: tabloyu doğrudan verir.
  static void debugSet(String code, Map<String, String> map) {
    _code = code;
    _map = map;
  }

  static Future<Map<String, String>> _table(String c) async {
    try {
      final j = jsonDecode(await rootBundle.loadString('assets/l10n/$c.json'));
      return {for (final e in (j as Map).entries) '${e.key}': '${e.value}'};
    } catch (_) {
      return const {};
    }
  }

  /// [code] boşsa cihazın dili (desteklenmiyorsa İngilizce).
  static Future<void> use(String? code) async {
    final c = (code == null || code.isEmpty) ? deviceLanguage() : code;
    final next = AppLanguage.all.any((l) => l.code == c) ? c : 'en';
    if (next == 'tr') {
      _map = const {};
    } else {
      final own = await _table(next);
      _map = next == 'en' ? own : {...await _table('en'), ...own};
    }
    _code = next;
  }

  static String deviceLanguage() {
    final c = PlatformDispatcher.instance.locale.languageCode;
    return AppLanguage.all.any((l) => l.code == c) ? c : 'en';
  }

  static String lookup(String source) => _map[source] ?? source;

  /// Yüzde: Türkçe ve Azericede "%20", Almanca, Fransızca, Rusça ve İspanyolcada "20 %", diğerlerinde "20%".
  static String percent(Object n) => switch (_code) {
        'tr' || 'az' => '%$n',
        'de' || 'fr' || 'ru' || 'es' => '$n %',
        _ => '$n%',
      };
}

/// Metni etkin dile çevirir. Yer tutucular {0}, {1}… [args] ile doldurulur.
String tr(String source, [List<Object?> args = const []]) {
  var s = AppFlavor.brand(L10n.lookup(source));
  for (var i = 0; i < args.length; i++) {
    s = s.replaceAll('{$i}', '${args[i]}');
  }
  return s;
}
