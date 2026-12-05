import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

/// Resmî mevzuat kaynağı: uygulamanın dayandığı kanunlar ve mevzuat.gov.tr
/// adresleri. Liste tool/mevzuat/kanunlar.json'dan üretilir (tek kaynak);
/// CI'daki "Mevzuat izleme" iş akışı (mevzuat-izle.yml) bu kanunları haftalık
/// denetler ve sonucu surum/mevzuat_izleme.json'a yazar.
class Kanun {
  final String id;
  final String ad;
  final String kisa;
  final int no;

  /// mevzuat.gov.tr mevzuat türü (1 = Kanun).
  final int tur;

  /// Düstur tertibi (1960 sonrası 5, 1920-1960 arası 3).
  final int tertip;

  /// İlgili konu kimlikleri.
  final List<String> konular;

  /// Tertip henüz CI'da doğrulanmadı.
  final bool dogrula;

  const Kanun({
    required this.id,
    required this.ad,
    required this.kisa,
    required this.no,
    required this.tur,
    required this.tertip,
    required this.konular,
    this.dogrula = false,
  });

  Uri get url => mevzuatUrl(no: no, tur: tur, tertip: tertip);
}

Uri mevzuatUrl({required int no, int tur = 1, int tertip = 5}) =>
    Uri.parse('https://www.mevzuat.gov.tr/mevzuat?MevzuatNo=$no&MevzuatTur=$tur&MevzuatTertip=$tertip');

// dart format off
const kanunlar = <Kanun>[
  // BEGIN kanunlar.json (python3 tool/mevzuat/izle.py --dart-yaz ile üretilir; elle düzenlemeyin)
  Kanun(id: 'anayasa', ad: 'Türkiye Cumhuriyeti Anayasası', kisa: 'Anayasa', no: 2709, tur: 1, tertip: 5, konular: ['anayasa_temel', 'temel_haklar', 'yasama', 'yurutme', 'yargi', 'idare', 'huk_anayasa', 'kol_insan_haklari']),
  Kanun(id: 'tck', ad: 'Türk Ceza Kanunu', kisa: 'TCK', no: 5237, tur: 1, tertip: 5, konular: ['huk_ceza_genel', 'kol_yetki_kavram']),
  Kanun(id: 'cmk', ad: 'Ceza Muhakemesi Kanunu', kisa: 'CMK', no: 5271, tur: 1, tertip: 5, konular: ['huk_ceza_muhakemesi', 'kol_yetki_kavram', 'kol_insan_haklari', 'mul_senaryo']),
  Kanun(id: 'tmk', ad: 'Türk Medeni Kanunu', kisa: 'TMK', no: 4721, tur: 1, tertip: 5, konular: ['huk_medeni', 'hukuk_temel']),
  Kanun(id: 'tbk', ad: 'Türk Borçlar Kanunu', kisa: 'TBK', no: 6098, tur: 1, tertip: 5, konular: ['huk_borclar', 'hukuk_temel']),
  Kanun(id: 'hmk', ad: 'Hukuk Muhakemeleri Kanunu', kisa: 'HMK', no: 6100, tur: 1, tertip: 5, konular: ['huk_usul']),
  Kanun(id: 'ttk', ad: 'Türk Ticaret Kanunu', kisa: 'TTK', no: 6102, tur: 1, tertip: 5, konular: ['huk_ticaret']),
  Kanun(id: 'iyuk', ad: 'İdari Yargılama Usulü Kanunu', kisa: 'İYUK', no: 2577, tur: 1, tertip: 5, konular: ['huk_idare', 'idare']),
  Kanun(id: 'dmk', ad: 'Devlet Memurları Kanunu', kisa: 'DMK', no: 657, tur: 1, tertip: 5, konular: ['idare', 'huk_idare', 'mul_senaryo']),
  Kanun(id: 'pvsk', ad: 'Polis Vazife ve Salahiyet Kanunu', kisa: 'PVSK', no: 2559, tur: 1, tertip: 3, dogrula: true, konular: ['kol_yetki_kavram', 'kol_teskilat', 'mul_senaryo']),
  Kanun(id: 'emniyet', ad: 'Emniyet Teşkilatı Kanunu', kisa: 'Emniyet Teşkilatı K.', no: 3201, tur: 1, tertip: 3, dogrula: true, konular: ['kol_teskilat']),
  Kanun(id: 'jandarma', ad: 'Jandarma Teşkilat, Görev ve Yetkileri Kanunu', kisa: 'Jandarma K.', no: 2803, tur: 1, tertip: 5, konular: ['kol_teskilat', 'kol_yetki_kavram', 'ask_teskilat']),
  Kanun(id: 'sahil_guvenlik', ad: 'Sahil Güvenlik Komutanlığı Kanunu', kisa: 'Sahil Güvenlik K.', no: 2692, tur: 1, tertip: 5, konular: ['kol_teskilat', 'ask_teskilat']),
  Kanun(id: 'ozel_guvenlik', ad: 'Özel Güvenlik Hizmetlerine Dair Kanun', kisa: 'Özel Güvenlik K.', no: 5188, tur: 1, tertip: 5, konular: ['kol_teskilat', 'kol_yetki_kavram']),
  Kanun(id: 'infaz', ad: 'Ceza ve Güvenlik Tedbirlerinin İnfazı Hakkında Kanun', kisa: 'İnfaz K.', no: 5275, tur: 1, tertip: 5, konular: ['huk_ceza_genel']),
  Kanun(id: 'kabahatler', ad: 'Kabahatler Kanunu', kisa: 'Kabahatler K.', no: 5326, tur: 1, tertip: 5, konular: ['huk_ceza_genel', 'kol_yetki_kavram']),
  Kanun(id: 'ktk', ad: 'Karayolları Trafik Kanunu', kisa: 'KTK', no: 2918, tur: 1, tertip: 5, konular: ['trafik_kurallari', 'trafik_isaretleri']),
  Kanun(id: 'tsk_personel', ad: 'Türk Silahlı Kuvvetleri Personel Kanunu', kisa: 'TSK Personel K.', no: 926, tur: 1, tertip: 5, konular: ['ask_teskilat', 'ask_rutbe', 'ask_deger']),
  Kanun(id: 'askeri_ceza', ad: 'Askeri Ceza Kanunu', kisa: 'Askeri Ceza K.', no: 1632, tur: 1, tertip: 3, dogrula: true, konular: ['ask_deger']),
  // END kanunlar.json
];
// dart format on

Kanun? kanun(String id) => kanunlar.where((k) => k.id == id).firstOrNull;

/// Bir konuyla ilgili kanunlar (konu ekranındaki "Resmî metin" bağlantısı).
List<Kanun> kanunlarOf(String topicId) => [for (final k in kanunlar) if (k.konular.contains(topicId)) k];

/// surum/mevzuat_izleme.json'daki bir kanunun durumu.
class KanunDurumu {
  final String? hash;
  final DateTime? sonKontrol;
  final DateTime? sonDegisim;
  final bool urlOk;
  const KanunDurumu({this.hash, this.sonKontrol, this.sonDegisim, this.urlOk = true});

  /// Son [gun] gün içinde değişti mi ("değişti" rozeti).
  bool yeniDegisti(DateTime now, {int gun = 30}) {
    final d = sonDegisim;
    return d != null && !d.isAfter(now.add(const Duration(days: 1))) && now.difference(d).inDays <= gun;
  }
}

DateTime? _date(Object? v) => v is String && v.isNotEmpty ? DateTime.tryParse(v) : null;

/// {kimlik: {hash, son_kontrol, son_degisim, url_ok}}. Bozuk girişler atlanır.
Map<String, KanunDurumu> parseIzleme(Object? json) {
  if (json is! Map) return const {};
  return {
    for (final e in json.entries)
      if (e.key is String && e.value is Map)
        e.key as String: KanunDurumu(
          hash: (e.value as Map)['hash'] is String ? (e.value as Map)['hash'] as String : null,
          sonKontrol: _date((e.value as Map)['son_kontrol']),
          sonDegisim: _date((e.value as Map)['son_degisim']),
          urlOk: (e.value as Map)['url_ok'] != false,
        ),
  };
}

/// İzleme sonucunu okur: önce cihazdaki son kopya, sonra internetten yenisi
/// (kısa zaman aşımı; internet yoksa sessizce eski kopya kalır).
class MevzuatIzleme extends ChangeNotifier {
  MevzuatIzleme._();
  static final instance = MevzuatIzleme._();

  static const feedUrl = 'https://raw.githubusercontent.com/emrgngr/netice/reklamlar/surum/mevzuat_izleme.json';

  Map<String, KanunDurumu> durum = const {};

  KanunDurumu? of(String id) => durum[id];

  /// En son denetim tarihi (tüm kanunlar içinde).
  DateTime? get sonKontrol {
    DateTime? best;
    for (final d in durum.values) {
      final t = d.sonKontrol;
      if (t != null && (best == null || t.isAfter(best))) best = t;
    }
    return best;
  }

  void _apply(Object? json) {
    durum = parseIzleme(json);
    notifyListeners();
  }

  /// Testler ve önizleme için.
  void debugSet(Object? json) => _apply(json);

  Future<File> _file() async {
    final dir = await getApplicationSupportDirectory();
    return File('${dir.path}${Platform.pathSeparator}netice_sinav_mevzuat_izleme.json');
  }

  bool _started = false;

  Future<void> load() async {
    if (_started) return;
    _started = true;
    try {
      final f = await _file();
      if (await f.exists()) _apply(jsonDecode(await f.readAsString()));
    } catch (_) {}
    await refresh();
  }

  Future<void> refresh() async {
    try {
      final r = await http
          .get(Uri.parse('$feedUrl?t=${DateTime.now().millisecondsSinceEpoch ~/ 3600000}'))
          .timeout(const Duration(seconds: 6));
      if (r.statusCode != 200) return;
      final body = utf8.decode(r.bodyBytes);
      final j = jsonDecode(body);
      if (j is! Map) return;
      _apply(j);
      await (await _file()).writeAsString(body, flush: true);
    } catch (_) {
      // İnternet yok: son kopya geçerli kalır.
    }
  }
}
