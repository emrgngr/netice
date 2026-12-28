import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

/// Okulu ve öğretmeni ilgilendiren mevzuat değişiklikleri.
///
/// Liste `reklamlar` dalındaki surum/mevzuat_degisiklik.json dosyasından okunur.
/// Kaynağı sinav/assets/mevzuat_degisiklik/degisiklikler.json'dır; ilk-surum'a
/// girince iş akışı kendiliğinden yayımlar. Netice yalnız "uygulamalar"
/// alanında "netice" yazan kayıtları gösterir. Metinler Türk mevzuatıdır ve
/// Türkçedir; ekran yalnız Türkçe kullanımda çıkar.
class DegisenMadde {
  final String ad, konu, eski, yeni;
  const DegisenMadde(this.ad, this.konu, this.eski, this.yeni);
}

class MevzuatDegisikligi {
  final String id, kanun, baslik, kisa, ozet, kaynak;
  /// Yürürlük günü kesin bilinmiyorsa null; [tarih] o zaman değişikliğin resmî
  /// metinde görüldüğü gündür.
  final DateTime? yururluk;
  final DateTime tarih;
  final List<DegisenMadde> maddeler;
  const MevzuatDegisikligi(this.id, this.yururluk, this.tarih, this.kanun, this.baslik, this.kisa, this.ozet, this.kaynak, this.maddeler);
}

/// Bozuk ya da eksik kayıt atlanır; en yeni değişiklik önce gelir.
List<MevzuatDegisikligi> mevzuatDegisiklikleriCoz(Object? j) {
  if (j is! Map || j['degisiklikler'] is! List) return const [];
  String s(Object? v) => v is String ? v : '';
  final out = <MevzuatDegisikligi>[];
  for (final e in j['degisiklikler'] as List) {
    if (e is! Map || e['uygulamalar'] is! List || !(e['uygulamalar'] as List).contains('netice')) continue;
    final y = DateTime.tryParse(s(e['yururluk'])), t = y ?? DateTime.tryParse(s(e['tespit']));
    if (t == null || s(e['id']).isEmpty || s(e['baslik']).isEmpty) continue;
    out.add(MevzuatDegisikligi(s(e['id']), y, t, s(e['kanun']), s(e['baslik']), s(e['kisa']), s(e['ozet']), s(e['kaynak']).startsWith('https://') ? s(e['kaynak']) : '', [
      for (final m in e['maddeler'] is List ? e['maddeler'] as List : const [])
        if (m is Map && s(m['yeni']).isNotEmpty) DegisenMadde(s(m['ad']), s(m['konu']), s(m['eski']), s(m['yeni'])),
    ]));
  }
  return out..sort((a, b) => b.tarih.compareTo(a.tarih));
}

class MevzuatService extends ChangeNotifier {
  MevzuatService._();
  static final instance = MevzuatService._();
  static const feedUrl = 'https://raw.githubusercontent.com/emrgngr/netice/reklamlar/surum/mevzuat_degisiklik.json';

  List<MevzuatDegisikligi> liste = const [];
  DateTime? _son;

  /// Kart yalnız yürürlüğe girmiş ve yakın tarihli değişiklik için çıkar.
  List<MevzuatDegisikligi> okunmamis(Set<String> gorulen, [DateTime? simdi]) {
    final t = simdi ?? DateTime.now();
    return [
      for (final d in liste)
        if (!gorulen.contains(d.id) && !d.tarih.isAfter(t) && t.difference(d.tarih).inDays <= 180) d,
    ];
  }

  Future<void> check() async {
    if (_son != null && DateTime.now().difference(_son!) < const Duration(hours: 1)) return;
    _son = DateTime.now();
    try {
      final r = await http.get(Uri.parse('$feedUrl?t=${_son!.millisecondsSinceEpoch ~/ 3600000}')).timeout(const Duration(seconds: 8));
      if (r.statusCode != 200) return;
      liste = mevzuatDegisiklikleriCoz(jsonDecode(utf8.decode(r.bodyBytes)));
      notifyListeners();
    } catch (_) {
      // İnternet yok: kart gösterilmez.
    }
  }

  @visibleForTesting
  void debugSet(Object? j) {
    liste = mevzuatDegisiklikleriCoz(j);
    notifyListeners();
  }
}
