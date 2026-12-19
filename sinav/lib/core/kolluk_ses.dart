/// Netice Kolluk sesle tutanak: konuşmayı yazıya çevirme (cihazdaki konuşma
/// tanıma; Android, iPhone, Mac, Windows) ve sesle anlatılan olayı tutanak
/// alanlarına yerleştirme (yapay zekâ, Pro).
///
/// * Ses kaydedilmez; yalnız yazıya çevrilmiş metin kullanılır.
/// * Uzun anlatımda tanıma kendiliğinden durursa (sessizlik, süre) görevli
///   "Bitir"e basana kadar yeniden başlatılır; metin kaybolmaz.
/// * Yapay zekâya gönderilmeden önce T.C. kimlik ve telefon numaraları
///   [TC1], [TEL1] gibi işaretlerle gizlenir, cevap gelince geri konur.
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:speech_to_text/speech_to_text.dart';

import 'ai.dart';
import 'progress.dart';

/// Konuşmadaki söylenen noktalama işaretlerini yazıya çevirir:
/// "virgül" → ",", "nokta" → ".", "iki nokta" → ":", "yeni satır" → satır sonu.
String sesNoktalama(String s) {
  var t = ' ${s.trim()} ';
  final kurallar = <(RegExp, String)>[
    (RegExp(r'[ \t]+(yeni satır|alt satır|yeni paragraf)[ \t]+', caseSensitive: false), '\n'),
    (RegExp(r'[ \t]+iki nokta( üst üste)?[ \t]+', caseSensitive: false), ': '),
    (RegExp(r'[ \t]+noktalı virgül[ \t]+', caseSensitive: false), '; '),
    (RegExp(r'[ \t]+virgül[ \t]+', caseSensitive: false), ', '),
    (RegExp(r'[ \t]+soru işareti[ \t]+', caseSensitive: false), '? '),
    (RegExp(r'[ \t]+nokta[ \t]+', caseSensitive: false), '. '),
    (RegExp(r'[ \t]+(eğik çizgi|taksim)[ \t]+', caseSensitive: false), '/'),
  ];
  // Aynı işaret art arda gelirse (virgül virgül) her biri ayrı işlenir.
  for (final (r, y) in kurallar) {
    String once;
    do {
      once = t;
      t = t.replaceAll(r, ' $y ');
    } while (t != once);
  }
  t = t
      .replaceAllMapped(RegExp(r'[ \t]+([,.:;?/])'), (m) => m[1]!)
      .replaceAll(RegExp(r'/ +'), '/')
      .replaceAll(RegExp(r'[ \t]{2,}'), ' ')
      .replaceAll(RegExp(r'[ \t]*\n[ \t]*'), '\n');
  return t.trim();
}

/// Sürekli dikte: [metin] = onaylanmış + o an konuşulan.
class SesliYazim extends ChangeNotifier {
  SesliYazim._();
  static final instance = SesliYazim._();

  /// Testlerde sahte tanıyıcı yerine geçmek için.
  @visibleForTesting
  static SpeechToText? test;

  SpeechToText get _stt => test ?? (_gercek ??= SpeechToText());
  SpeechToText? _gercek;

  bool? _hazir;
  String? _yerel;
  bool _aktif = false;
  String _onayli = '';
  String _anlik = '';
  String? hata;

  /// Şu an kimin için dinleniyor (alan adı ya da "tum").
  String? hedef;
  double seviye = 0;

  bool get aktif => _aktif;
  String get metin => sesNoktalama([_onayli, _anlik].where((x) => x.trim().isNotEmpty).join(' '));

  /// Tanıma hizmetini ve mikrofon iznini hazırlar; Türkçe yerel ayarı seçer.
  Future<bool> hazirla() async {
    if (_hazir == true) return true;
    try {
      _hazir = await _stt.initialize(
        onError: (e) {
          // Sessizlik ve "eşleşme yok" kalıcı hata değildir; yeniden başlatılır.
          if (e.errorMsg.contains('no_match') || e.errorMsg.contains('speech_timeout')) return;
          if (e.permanent) {
            hata = e.errorMsg;
            _aktif = false;
            notifyListeners();
          }
        },
        onStatus: (s) {
          if ((s == SpeechToText.doneStatus || s == SpeechToText.notListeningStatus) && _aktif) {
            if (_anlik.trim().isNotEmpty) {
              _onayli = [_onayli, _anlik].where((x) => x.trim().isNotEmpty).join(' ');
              _anlik = '';
            }
            Timer(const Duration(milliseconds: 250), () {
              if (_aktif && !_stt.isListening) _baslat();
            });
          }
        },
      );
      if (_hazir == true) {
        final l = await _stt.locales();
        _yerel = l.where((x) => x.localeId.toLowerCase().replaceAll('-', '_').startsWith('tr')).map((x) => x.localeId).firstOrNull;
        _yerel ??= (await _stt.systemLocale())?.localeId;
      }
    } catch (e) {
      debugPrint('Konuşma tanıma açılamadı: $e');
      _hazir = false;
    }
    return _hazir == true;
  }

  /// Türkçe tanıma yoksa (Windows'ta dil paketi kurulu değilse) false.
  bool get turkceVar => (_yerel ?? '').toLowerCase().startsWith('tr');

  Future<bool> basla(String hedefAdi, {String baslangic = ''}) async {
    if (_aktif) await bitir();
    hata = null;
    if (!await hazirla()) {
      hata = 'izin';
      notifyListeners();
      return false;
    }
    hedef = hedefAdi;
    _onayli = baslangic;
    _anlik = '';
    _aktif = true;
    notifyListeners();
    await _baslat();
    return true;
  }

  Future<void> _baslat() async {
    try {
      await _stt.listen(
        onResult: (r) {
          if (!_aktif) return;
          if (r.finalResult) {
            _onayli = [_onayli, r.recognizedWords].where((x) => x.trim().isNotEmpty).join(' ');
            _anlik = '';
          } else {
            _anlik = r.recognizedWords;
          }
          notifyListeners();
        },
        onSoundLevelChange: (l) {
          seviye = l;
          notifyListeners();
        },
        listenOptions: SpeechListenOptions(
          localeId: _yerel,
          listenMode: ListenMode.dictation,
          partialResults: true,
          cancelOnError: false,
          autoPunctuation: true,
          listenFor: const Duration(minutes: 5),
          pauseFor: const Duration(seconds: 8),
        ),
      );
    } catch (e) {
      debugPrint('Dinleme başlatılamadı: $e');
      hata = '$e';
      _aktif = false;
      notifyListeners();
    }
  }

  /// Dinlemeyi bitirir; son metni döndürür.
  Future<String> bitir() async {
    final son = metin;
    _aktif = false;
    try {
      await _stt.stop();
    } catch (_) {}
    if (_anlik.trim().isNotEmpty) _onayli = [_onayli, _anlik].join(' ');
    _anlik = '';
    hedef = null;
    seviye = 0;
    notifyListeners();
    return son.isEmpty ? metin : son;
  }
}

// ---------------------------------------------------------------------------
// Yapay zekâ ile alanlara yerleştirme (Pro)
// ---------------------------------------------------------------------------

/// Kişisel numaraları gizler: T.C. kimlik (11 hane) ve telefon numaraları.
/// Aynı [harita] ile birden çok metin gizlenebilir (aynı numara aynı işareti alır).
String tutanakGizle(String s, Map<String, String> harita) {
  String isaret(String tur, String deger) {
    for (final e in harita.entries) {
      if (e.value == deger) return e.key;
    }
    final k = '[$tur${harita.keys.where((x) => x.startsWith('[$tur')).length + 1}]';
    harita[k] = deger;
    return k;
  }

  var t = s.replaceAllMapped(RegExp(r'(?<!\d)[1-9]\d{10}(?!\d)'), (m) => isaret('TC', m[0]!));
  t = t.replaceAllMapped(RegExp(r'(?<![\d\[])(?:\+?90[\s-]?)?0?5\d{2}[\s-]?\d{3}[\s-]?\d{2}[\s-]?\d{2}(?!\d)'), (m) => isaret('TEL', m[0]!));
  return t;
}

String tutanakGeriKoy(String s, Map<String, String> harita) {
  var t = s;
  for (final e in harita.entries) {
    t = t.replaceAll(e.key, e.value);
  }
  return t;
}

/// Yapay zekânın döndürdüğü yerleştirme.
class TutanakYerlestirme {
  final Map<String, String> alanlar;
  final List<String> eksik;
  final String not;
  const TutanakYerlestirme(this.alanlar, this.eksik, this.not);
}

/// Sesle anlatılan metni tutanağın alanlarına yerleştirir (sunucu, Pro).
Future<TutanakYerlestirme> tutanakYerlestir(
  Progress p, {
  required String baslik,
  required String metin,
  required List<String> alanlar,
  Set<String> uzun = const {},
  Map<String, String> dolu = const {},
}) async {
  final harita = <String, String>{};
  final gizli = tutanakGizle(metin, harita);
  final doluGizli = {for (final e in dolu.entries) if (e.value.trim().isNotEmpty) e.key: tutanakGizle(e.value, harita)};
  final r = await SinavAi.send(p, {
    'kind': 'tutanak',
    'title': baslik,
    'text': gizli,
    'fields': alanlar,
    'long': [for (final a in alanlar) if (uzun.contains(a)) a],
    'current': doluGizli,
  });
  final sonuc = <String, String>{};
  for (final f in (r.data['fields'] as List?) ?? const []) {
    if (f is! Map) continue;
    final ad = '${f['name'] ?? ''}'.trim(), deger = '${f['value'] ?? ''}'.trim();
    if (alanlar.contains(ad) && deger.isNotEmpty) sonuc[ad] = tutanakGeriKoy(deger, harita);
  }
  return TutanakYerlestirme(sonuc, [for (final x in r.list('missing')) if (alanlar.contains(x)) x], tutanakGeriKoy(r.s('note'), harita));
}
