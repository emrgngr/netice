import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../l10n/l10n.dart';
import 'kolluk_tutanak.dart';
import 'tutanak_belge.dart';

/// Bir tutanağın kurgusal, doldurulmuş örneği (okumak ve öğrenmek için).
class KollukTutanakOrnek {
  final String baslik;

  /// Örneğin neden böyle yazıldığını anlatan kısa ders notu.
  final String not;

  /// Olayın kısa hikâyesi: tutanağı okumadan önce ne olduğunu anlatır.
  final String olay;
  final String kurum;
  final String birim;

  /// Alan değerleri; anahtarlar şablonun Türkçe alan adlarıdır, sırası
  /// [KollukTutanakSablon.alanlar] ile aynıdır.
  final Map<String, String> degerler;

  const KollukTutanakOrnek({required this.baslik, required this.not, this.olay = '', required this.kurum, required this.birim, required this.degerler});

  Map<String, String> get kimlik => {'kurum': kurum, 'birim': birim};

  /// Word/PDF çıktısı: belgenin altına "kurgusal örnek" notu düşülür.
  TutanakBelge belge(KollukTutanakSablon t) =>
      t.belge(sablonaGore(t), kimlik: kimlik, ekDipnot: [tr('ÖRNEKTİR: Bu tutanak eğitim amaçlı kurgusal bir örnektir; kişiler, kurumlar, numaralar ve olaylar gerçek değildir.')]);

  /// Değerleri şablonun (o anki dildeki) alan adlarına sırayla eşler.
  Map<String, String> sablonaGore(KollukTutanakSablon t) {
    final d = degerler.values.toList();
    return {for (var i = 0; i < t.alanlar.length && i < d.length; i++) t.alanlar[i]: d[i]};
  }

  factory KollukTutanakOrnek.fromJson(Map<String, dynamic> j) => KollukTutanakOrnek(
        baslik: j['baslik'] as String,
        not: j['not'] as String? ?? '',
        olay: j['olay'] as String? ?? '',
        kurum: j['kurum'] as String? ?? '',
        birim: j['birim'] as String? ?? '',
        degerler: {for (final e in (j['degerler'] as Map<String, dynamic>).entries) e.key: e.value as String},
      );
}

/// assets/kolluk_tutanak/ornekler.json → tutanak kimliğine göre örnekler.
Map<String, List<KollukTutanakOrnek>> kollukTutanakOrnekleriCoz(String json) {
  final m = jsonDecode(json) as Map<String, dynamic>;
  return {
    for (final e in m.entries) e.key: [for (final o in e.value as List) KollukTutanakOrnek.fromJson(o as Map<String, dynamic>)],
  };
}

Future<Map<String, List<KollukTutanakOrnek>>>? _yuk;

/// Yüklendiyse örnekler (ekran ilk karede bunları kullanır).
Map<String, List<KollukTutanakOrnek>>? kollukTutanakOrnekleriHazir;

/// Örnekleri bir kez yükler.
Future<Map<String, List<KollukTutanakOrnek>>> kollukTutanakOrnekleri() =>
    _yuk ??= rootBundle
        .load('assets/kolluk_tutanak/ornekler.json')
        // loadString büyük dosyada ayrı isolate kullanır; burada gerek yok (~300 KB).
        .then((b) => kollukTutanakOrnekleriHazir = kollukTutanakOrnekleriCoz(utf8.decode(b.buffer.asUint8List(b.offsetInBytes, b.lengthInBytes))));
