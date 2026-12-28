/// Tutanaklarda delil ve eşyanın ayrıntılı tasnifi: cins, adet, marka, model,
/// seri no / IMEI, renk, ölçü, ayırt edici özellik, bulunduğu yer, mühür no.
///
/// Kayıtlar tutanak alanında okunur, numaralı satırlar olarak durur
/// ("1) Tornavida; adet: 1 adet; marka: Usta; …"); Word ve PDF çıktısında aynı
/// satırlardan çizelge kurulur.
library;

import '../l10n/l10n.dart';

/// Bir delilin sorulan bilgileri (cins dışındakiler), sırasıyla.
enum DelilAlani { adet, marka, model, seri, renk, olcu, ozellik, yer, muhur }

extension DelilAlaniAdi on DelilAlani {
  /// Metindeki etiket (arayüz dilinde).
  String get etiket => switch (this) {
        DelilAlani.adet => tr('adet'),
        DelilAlani.marka => tr('marka'),
        DelilAlani.model => tr('model'),
        DelilAlani.seri => tr('seri no'),
        DelilAlani.renk => tr('renk'),
        DelilAlani.olcu => tr('ölçü'),
        DelilAlani.ozellik => tr('özellik'),
        DelilAlani.yer => tr('bulunduğu yer'),
        DelilAlani.muhur => tr('mühür no'),
      };

  /// Hazır örneklerdeki Türkçe etiket.
  String get _trEtiket => switch (this) {
        DelilAlani.adet => 'adet',
        DelilAlani.marka => 'marka',
        DelilAlani.model => 'model',
        DelilAlani.seri => 'seri no',
        DelilAlani.renk => 'renk',
        DelilAlani.olcu => 'ölçü',
        DelilAlani.ozellik => 'özellik',
        DelilAlani.yer => 'bulunduğu yer',
        DelilAlani.muhur => 'mühür no',
      };
}

class DelilKaydi {
  final String cins;
  final Map<DelilAlani, String> bilgi;
  const DelilKaydi(this.cins, this.bilgi);

  String operator [](DelilAlani a) => bilgi[a] ?? '';

  /// Tek satır: "Tornavida; adet: 1 adet; marka: Usta".
  String get satir => [
        _temiz(cins),
        for (final a in DelilAlani.values)
          if (_temiz(this[a]).isNotEmpty) '${a.etiket}: ${_temiz(this[a])}',
      ].join('; ');

  // Ayraç ve satır sonu değerin içinde kalırsa kayıt bölünürdü.
  static String _temiz(String s) => s.replaceAll(RegExp(r'\s*\n\s*'), ' ').replaceAll(';', ',').trim();

  static DelilKaydi? _coz(String satir) {
    final m = RegExp(r'^\d+\)\s+(.+)$').firstMatch(satir.trim());
    if (m == null) return null;
    final p = m[1]!.split('; ');
    final bilgi = <DelilAlani, String>{};
    for (final x in p.skip(1)) {
      final i = x.indexOf(': ');
      if (i < 0) return null;
      final ad = x.substring(0, i);
      final a = DelilAlani.values.where((a) => a.etiket == ad || a._trEtiket == ad).firstOrNull;
      if (a == null) return null;
      bilgi[a] = x.substring(i + 2).trim();
    }
    return bilgi.isEmpty ? null : DelilKaydi(p.first.trim(), bilgi);
  }
}

/// Bir alanın metni: serbest yazı ([on], [son]) ve arasındaki delil dökümü.
class DelilMetni {
  final String on;
  final List<DelilKaydi> kayitlar;
  final String son;
  const DelilMetni(this.on, this.kayitlar, this.son);

  factory DelilMetni.coz(String metin) {
    final on = <String>[], son = <String>[], kayit = <DelilKaydi>[];
    for (final s in metin.split('\n')) {
      final d = DelilKaydi._coz(s);
      if (d != null) {
        kayit.add(d);
      } else {
        (kayit.isEmpty ? on : son).add(s);
      }
    }
    return DelilMetni(on.join('\n').trim(), kayit, son.join('\n').trim());
  }

  DelilMetni kayitlarla(List<DelilKaydi> k) => DelilMetni(on, k, son);

  String get metin => [
        if (on.isNotEmpty) on,
        for (final (i, d) in kayitlar.indexed) '${i + 1}) ${d.satir}',
        if (son.isNotEmpty) son,
      ].join('\n');

  /// Çıktı çizelgesi: ilk satır başlık. Hiçbir kayıtta dolmayan sütun yazılmaz.
  List<List<String>> get cizelge {
    String birlesik(DelilKaydi d, List<DelilAlani> al) => [for (final a in al) if (d[a].isNotEmpty) d[a]].join('\n');
    final sutunlar = <(String, String Function(DelilKaydi))>[
      (tr('Cinsi ve adedi'), (d) => [d.cins, if (d[DelilAlani.adet].isNotEmpty) d[DelilAlani.adet]].join('\n')),
      (tr('Marka ve model'), (d) => d[DelilAlani.marka] == d[DelilAlani.model] ? d[DelilAlani.marka] : birlesik(d, [DelilAlani.marka, DelilAlani.model])),
      (tr('Seri no / IMEI'), (d) => d[DelilAlani.seri]),
      (tr('Renk ve ölçü'), (d) => birlesik(d, [DelilAlani.renk, DelilAlani.olcu])),
      (tr('Durumu, ayırt edici özelliği'), (d) => d[DelilAlani.ozellik]),
      (tr('Bulunduğu yer'), (d) => d[DelilAlani.yer]),
      (tr('Mühür no'), (d) => d[DelilAlani.muhur]),
    ].where((s) => kayitlar.any((d) => s.$2(d).isNotEmpty)).toList();
    return [
      [tr('No'), for (final s in sutunlar) s.$1],
      for (final (i, d) in kayitlar.indexed) ['${i + 1}', for (final s in sutunlar) s.$2(d).isEmpty ? '–' : s.$2(d)],
    ];
  }
}
