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

  /// Adalet Bakanlığı mevzuat servisindeki belge kimliği (izleme metni buradan alır).
  final String? mid;

  /// Konu anlatımı ve soruların dayandığı resmî metnin indirildiği gün (yyyy-aa-gg).
  /// Konunun dersi ve soruları değişen metne göre düzeltilince bu tarih de
  /// ilerletilir; ilerletilmezse "değişti" uyarısı düzeltilmiş sürümde de kalır.
  final String? metinTarihi;

  /// Resmî Gazete yayım tarihi (yyyy-aa-gg).
  final String? rg;

  const Kanun({
    required this.id,
    required this.ad,
    required this.kisa,
    required this.no,
    required this.tur,
    required this.tertip,
    required this.konular,
    this.dogrula = false,
    this.mid,
    this.metinTarihi,
    this.rg,
  });

  /// Mevzuat türü adı (mevzuat.gov.tr türüne göre).
  String get turAdi => switch (tur) {
        1 => 'Kanun',
        3 || 7 || 21 => 'Yönetmelik',
        _ => 'Mevzuat',
      };

  DateTime? get metinGunu => metinTarihi == null ? null : DateTime.tryParse(metinTarihi!);

  Uri get url => mevzuatUrl(no: no, tur: tur, tertip: tertip);
}

Uri mevzuatUrl({required int no, int tur = 1, int tertip = 5}) =>
    Uri.parse('https://www.mevzuat.gov.tr/mevzuat?MevzuatNo=$no&MevzuatTur=$tur&MevzuatTertip=$tertip');

// dart format off
const kanunlar = <Kanun>[
  // BEGIN kanunlar.json (python3 tool/mevzuat/izle.py --dart-yaz ile üretilir; elle düzenlemeyin)
  Kanun(id: 'anayasa', ad: 'Türkiye Cumhuriyeti Anayasası', kisa: 'Anayasa', no: 2709, tur: 1, tertip: 5, konular: ['anayasa_temel', 'temel_haklar', 'yasama', 'yurutme', 'yargi', 'idare', 'huk_anayasa', 'kol_insan_haklari']),
  Kanun(id: 'tck', ad: 'Türk Ceza Kanunu', kisa: 'TCK', no: 5237, tur: 1, tertip: 5, mid: '103228', metinTarihi: '2026-12-12', konular: ['huk_ceza_genel', 'kol_yetki_kavram', 'km_tck']),
  Kanun(id: 'cmk', ad: 'Ceza Muhakemesi Kanunu', kisa: 'CMK', no: 5271, tur: 1, tertip: 5, mid: '102946', metinTarihi: '2026-12-12', konular: ['huk_ceza_muhakemesi', 'kol_yetki_kavram', 'kol_insan_haklari', 'mul_senaryo', 'km_cmk']),
  Kanun(id: 'tmk', ad: 'Türk Medeni Kanunu', kisa: 'TMK', no: 4721, tur: 1, tertip: 5, konular: ['huk_medeni', 'hukuk_temel']),
  Kanun(id: 'tbk', ad: 'Türk Borçlar Kanunu', kisa: 'TBK', no: 6098, tur: 1, tertip: 5, mid: '103273', konular: ['huk_borclar', 'hukuk_temel']),
  Kanun(id: 'hmk', ad: 'Hukuk Muhakemeleri Kanunu', kisa: 'HMK', no: 6100, tur: 1, tertip: 5, mid: '103103', konular: ['huk_usul']),
  Kanun(id: 'ttk', ad: 'Türk Ticaret Kanunu', kisa: 'TTK', no: 6102, tur: 1, tertip: 5, mid: '103039', konular: ['huk_ticaret']),
  Kanun(id: 'iyuk', ad: 'İdari Yargılama Usulü Kanunu', kisa: 'İYUK', no: 2577, tur: 1, tertip: 5, konular: ['huk_idare', 'idare']),
  Kanun(id: 'dmk', ad: 'Devlet Memurları Kanunu', kisa: 'DMK', no: 657, tur: 1, tertip: 5, mid: '102924', metinTarihi: '2026-12-12', konular: ['idare', 'huk_idare', 'mul_senaryo', 'km_dmk']),
  Kanun(id: 'pvsk', ad: 'Polis Vazife ve Salahiyet Kanunu', kisa: 'PVSK', no: 2559, tur: 1, tertip: 3, mid: '104573', metinTarihi: '2026-12-12', rg: '1934-07-14', konular: ['kol_yetki_kavram', 'kol_teskilat', 'mul_senaryo', 'km_pvsk']),
  Kanun(id: 'emniyet', ad: 'Emniyet Teşkilatı Kanunu', kisa: 'Emniyet Teşkilatı K.', no: 3201, tur: 1, tertip: 3, mid: '103124', metinTarihi: '2026-12-12', konular: ['kol_teskilat', 'km_emniyet_teskilat']),
  Kanun(id: 'jandarma', ad: 'Jandarma Teşkilat, Görev ve Yetkileri Kanunu', kisa: 'Jandarma K.', no: 2803, tur: 1, tertip: 5, mid: '102989', metinTarihi: '2026-12-12', konular: ['kol_teskilat', 'kol_yetki_kavram', 'ask_teskilat', 'km_jandarma']),
  Kanun(id: 'sahil_guvenlik', ad: 'Sahil Güvenlik Komutanlığı Kanunu', kisa: 'Sahil Güvenlik K.', no: 2692, tur: 1, tertip: 5, mid: '102985', metinTarihi: '2026-12-12', konular: ['kol_teskilat', 'ask_teskilat', 'km_sahil_guvenlik']),
  Kanun(id: 'ozel_guvenlik', ad: 'Özel Güvenlik Hizmetlerine Dair Kanun', kisa: 'Özel Güvenlik K.', no: 5188, tur: 1, tertip: 5, mid: '103487', metinTarihi: '2026-12-12', konular: ['kol_teskilat', 'kol_yetki_kavram', 'km_ozel_guvenlik']),
  Kanun(id: 'infaz', ad: 'Ceza ve Güvenlik Tedbirlerinin İnfazı Hakkında Kanun', kisa: 'İnfaz K.', no: 5275, tur: 1, tertip: 5, mid: '102944', metinTarihi: '2026-12-12', konular: ['huk_ceza_genel', 'km_infaz']),
  Kanun(id: 'kabahatler', ad: 'Kabahatler Kanunu', kisa: 'Kabahatler K.', no: 5326, tur: 1, tertip: 5, mid: '103475', metinTarihi: '2026-12-12', konular: ['huk_ceza_genel', 'kol_yetki_kavram', 'km_kabahatler']),
  Kanun(id: 'ktk', ad: 'Karayolları Trafik Kanunu', kisa: 'KTK', no: 2918, tur: 1, tertip: 5, mid: '102918', metinTarihi: '2026-12-12', konular: ['trafik_kurallari', 'trafik_isaretleri', 'km_ktk']),
  Kanun(id: 'tsk_personel', ad: 'Türk Silahlı Kuvvetleri Personel Kanunu', kisa: 'TSK Personel K.', no: 926, tur: 1, tertip: 5, mid: '102954', metinTarihi: '2026-12-12', konular: ['ask_teskilat', 'ask_rutbe', 'ask_deger', 'km_tsk_personel']),
  Kanun(id: 'askeri_ceza', ad: 'Askeri Ceza Kanunu', kisa: 'Askeri Ceza K.', no: 1632, tur: 1, tertip: 3, mid: '103426', metinTarihi: '2026-12-12', rg: '1930-06-15', konular: ['ask_deger', 'km_askeri_ceza']),
  Kanun(id: 'bekci', ad: 'Çarşı ve Mahalle Bekçileri Kanunu', kisa: 'Bekçi K.', no: 7245, tur: 1, tertip: 5, mid: '104178', metinTarihi: '2026-12-12', rg: '2020-06-18', konular: ['km_bekci']),
  Kanun(id: 'il_idaresi', ad: 'İl İdaresi Kanunu', kisa: 'İl İdaresi K.', no: 5442, tur: 1, tertip: 3, mid: '104572', metinTarihi: '2026-12-12', rg: '1949-06-18', konular: ['km_il_idaresi']),
  Kanun(id: 'kolluk_gozetim', ad: 'Kolluk Gözetim Komisyonu Kurulması Hakkında Kanun', kisa: 'Kolluk Gözetim K.', no: 6713, tur: 1, tertip: 5, mid: '104411', metinTarihi: '2026-12-12', rg: '2016-05-20', konular: ['km_kolluk_gozetim']),
  Kanun(id: 'polis_akademisi', ad: 'Polis Yüksek Öğretim Kanunu', kisa: 'Polis Yüksek Öğretim K.', no: 4652, tur: 1, tertip: 5, mid: '103117', metinTarihi: '2026-12-12', konular: ['km_polis_akademisi']),
  Kanun(id: 'jsga', ad: 'Jandarma ve Sahil Güvenlik Akademisi Lisans ve Ön Lisans Eğitim-Öğretim Yönetmeliği', kisa: 'JSGA Eğitim Yön.', no: 23993, tur: 7, tertip: 5, mid: '106292', metinTarihi: '2026-12-31', rg: '2017-10-18', konular: ['km_jsga']),
  Kanun(id: 'koy_kanunu', ad: 'Köy Kanunu', kisa: 'Köy K.', no: 442, tur: 1, tertip: 3, mid: '103115', metinTarihi: '2026-12-12', rg: '1924-04-07', konular: ['km_koy_kanunu']),
  Kanun(id: 'cocuk_koruma', ad: 'Çocuk Koruma Kanunu', kisa: 'Çocuk Koruma K.', no: 5395, tur: 1, tertip: 5, mid: '103904', metinTarihi: '2026-12-12', konular: ['km_cocuk_koruma']),
  Kanun(id: '6284', ad: 'Ailenin Korunması ve Kadına Karşı Şiddetin Önlenmesine Dair Kanun', kisa: '6284 s. K.', no: 6284, tur: 1, tertip: 5, mid: '104228', metinTarihi: '2026-12-12', rg: '2012-03-20', konular: ['km_6284']),
  Kanun(id: 'memur_yargilama', ad: 'Memurlar ve Diğer Kamu Görevlilerinin Yargılanması Hakkında Kanun', kisa: 'Memur Yargılama K.', no: 4483, tur: 1, tertip: 5, mid: '103459', metinTarihi: '2026-12-12', konular: ['km_memur_yargilama']),
  Kanun(id: 'kacakcilik', ad: 'Kaçakçılıkla Mücadele Kanunu', kisa: 'Kaçakçılık K.', no: 5607, tur: 1, tertip: 5, mid: '103106', metinTarihi: '2026-12-12', rg: '2007-03-31', konular: ['km_kacakcilik']),
  Kanun(id: 'uyusturucu', ad: 'Uyuşturucu Maddelerin Murakabesi Hakkında Kanun', kisa: 'Uyuşturucu K.', no: 2313, tur: 1, tertip: 3, mid: '103320', metinTarihi: '2026-12-12', konular: ['km_uyusturucu']),
  Kanun(id: 'internet', ad: 'İnternet Ortamında Yapılan Yayınların Düzenlenmesi ve Bu Yayınlar Yoluyla İşlenen Suçlarla Mücadele Edilmesi Hakkında Kanun', kisa: '5651 s. K.', no: 5651, tur: 1, tertip: 5, mid: '103224', metinTarihi: '2026-12-12', konular: ['km_internet']),
  Kanun(id: 'aklama', ad: 'Suç Gelirlerinin Aklanmasının Önlenmesi Hakkında Kanun', kisa: 'Aklama K.', no: 5549, tur: 1, tertip: 5, mid: '103949', metinTarihi: '2026-12-12', rg: '2006-10-18', konular: ['km_aklama']),
  Kanun(id: 'kvkk', ad: 'Kişisel Verilerin Korunması Kanunu', kisa: 'KVKK', no: 6698, tur: 1, tertip: 5, mid: '104383', metinTarihi: '2026-12-12', rg: '2016-04-07', konular: ['km_kvkk']),
  Kanun(id: 'tanik_koruma', ad: 'Tanık Koruma Kanunu', kisa: 'Tanık Koruma K.', no: 5726, tur: 1, tertip: 5, mid: '104041', metinTarihi: '2026-12-12', rg: '2007-01-05', konular: ['km_tanik_koruma']),
  Kanun(id: 'adli_sicil', ad: 'Adli Sicil Kanunu', kisa: 'Adli Sicil K.', no: 5352, tur: 1, tertip: 5, mid: '103868', metinTarihi: '2026-12-12', rg: '2005-06-01', konular: ['km_adli_sicil']),
  Kanun(id: 'toplanti_gosteri', ad: 'Toplantı ve Gösteri Yürüyüşleri Kanunu', kisa: '2911 s. K.', no: 2911, tur: 1, tertip: 5, mid: '102968', metinTarihi: '2026-12-12', rg: '1983-10-08', konular: ['km_toplanti_gosteri']),
  Kanun(id: 'terorle_mucadele', ad: 'Terörle Mücadele Kanunu', kisa: 'TMK (Terör)', no: 3713, tur: 1, tertip: 5, mid: '102981', metinTarihi: '2026-12-12', rg: '1991-04-12', konular: ['km_terorle_mucadele']),
  Kanun(id: 'teror_finansman', ad: 'Terörizmin Finansmanının Önlenmesi Hakkında Kanun', kisa: 'Terör Finansmanı K.', no: 6415, tur: 1, tertip: 5, mid: '104356', metinTarihi: '2026-12-12', rg: '2013-02-16', konular: ['km_teror_finansman']),
  Kanun(id: 'silah', ad: 'Ateşli Silahlar ve Bıçaklar ile Diğer Aletler Hakkında Kanun', kisa: '6136 s. K.', no: 6136, tur: 1, tertip: 3, mid: '103126', metinTarihi: '2026-12-12', konular: ['km_silah']),
  Kanun(id: 'ohal', ad: 'Olağanüstü Hal Kanunu', kisa: 'OHAL K.', no: 2935, tur: 1, tertip: 5, mid: '102919', metinTarihi: '2026-12-12', rg: '1983-10-27', konular: ['km_ohal']),
  Kanun(id: 'sporda_siddet', ad: 'Sporda Şiddet ve Düzensizliğin Önlenmesine Dair Kanun', kisa: '6222 s. K.', no: 6222, tur: 1, tertip: 5, mid: '103798', metinTarihi: '2026-12-12', rg: '2011-04-14', konular: ['km_sporda_siddet']),
  Kanun(id: 'zilyetlik', ad: 'Taşınmaz Mal Zilyedliğine Yapılan Tecavüzlerin Önlenmesi Hakkında Kanun', kisa: '3091 s. K.', no: 3091, tur: 1, tertip: 5, mid: '104801', metinTarihi: '2026-12-12', rg: '1984-12-15', konular: ['km_zilyetlik']),
  Kanun(id: 'kimlik_bildirme', ad: 'Kimlik Bildirme Kanunu', kisa: 'Kimlik Bildirme K.', no: 1774, tur: 1, tertip: 5, mid: '104580', metinTarihi: '2026-12-12', konular: ['km_kimlik_bildirme']),
  Kanun(id: 'nufus', ad: 'Nüfus Hizmetleri Kanunu', kisa: 'Nüfus Hizmetleri K.', no: 5490, tur: 1, tertip: 5, mid: '103829', metinTarihi: '2026-12-12', rg: '2006-04-29', konular: ['km_nufus']),
  Kanun(id: 'dernekler', ad: 'Dernekler Kanunu', kisa: 'Dernekler K.', no: 5253, tur: 1, tertip: 5, mid: '103163', metinTarihi: '2026-12-12', konular: ['km_dernekler']),
  Kanun(id: 'tutun', ad: 'Tütün Ürünlerinin Zararlarının Önlenmesi ve Kontrolü Hakkında Kanun', kisa: '4207 s. K.', no: 4207, tur: 1, tertip: 5, mid: '103366', metinTarihi: '2026-12-12', rg: '1996-11-26', konular: ['km_tutun']),
  Kanun(id: 'afet', ad: 'Afet ve Acil Durum Yönetimi Başkanlığı ile İlgili Bazı Düzenlemeler Hakkında Kanun', kisa: 'AFAD K.', no: 5902, tur: 1, tertip: 5, mid: '103122', metinTarihi: '2026-12-12', rg: '2009-06-17', konular: ['km_sivil_savunma']),
  Kanun(id: 'sivil_savunma', ad: 'Sivil Savunma Kanunu', kisa: 'Sivil Savunma K.', no: 7126, tur: 1, tertip: 3, mid: '105097', metinTarihi: '2026-12-12', rg: '1958-06-13', konular: ['km_sivil_savunma']),
  Kanun(id: 'pasaport', ad: 'Pasaport Kanunu', kisa: 'Pasaport K.', no: 5682, tur: 1, tertip: 3, mid: '103414', metinTarihi: '2026-12-12', rg: '1950-07-24', konular: ['km_pasaport']),
  Kanun(id: 'yukk', ad: 'Yabancılar ve Uluslararası Koruma Kanunu', kisa: 'YUKK', no: 6458, tur: 1, tertip: 5, mid: '103119', metinTarihi: '2026-12-12', konular: ['km_yukk']),
  Kanun(id: 'insan_ticareti', ad: 'İnsan Ticaretiyle Mücadele ve Mağdurların Korunması Hakkında Yönetmelik', kisa: 'İnsan Ticareti Yön.', no: 21459, tur: 7, tertip: 5, mid: '106984', metinTarihi: '2026-12-12', rg: '2016-03-17', konular: ['km_insan_ticareti']),
  Kanun(id: 'askeri_yasak', ad: 'Askeri Yasak Bölgeler ve Güvenlik Bölgeleri Kanunu', kisa: 'Askerî Yasak Bölgeler K.', no: 2565, tur: 1, tertip: 5, mid: '104184', metinTarihi: '2026-12-12', rg: '1981-12-22', konular: ['km_askeri_yasak']),
  Kanun(id: 'trafik_yonetmelik', ad: 'Karayolları Trafik Yönetmeliği', kisa: 'Trafik Yön.', no: 8182, tur: 7, tertip: 5, mid: '112999', metinTarihi: '2026-12-12', rg: '1997-07-18', konular: ['km_trafik_yonetmelik']),
  Kanun(id: 'karayolu_tasima', ad: 'Karayolu Taşıma Kanunu', kisa: 'Karayolu Taşıma K.', no: 4925, tur: 1, tertip: 5, mid: '103656', metinTarihi: '2026-12-12', konular: ['km_karayolu_tasima']),
  Kanun(id: 'kolluk_disiplin', ad: 'Genel Kolluk Disiplin Hükümleri Hakkında Kanun', kisa: '7068 s. K.', no: 7068, tur: 1, tertip: 5, mid: '103907', metinTarihi: '2026-12-12', konular: ['km_kolluk_disiplin']),
  Kanun(id: 'tsk_disiplin', ad: 'Türk Silahlı Kuvvetleri Disiplin Kanunu', kisa: 'TSK Disiplin K.', no: 6413, tur: 1, tertip: 5, mid: '102935', metinTarihi: '2026-12-12', rg: '2013-02-16', konular: ['km_tsk_disiplin']),
  Kanun(id: 'bilgi_edinme', ad: 'Bilgi Edinme Hakkı Kanunu', kisa: 'Bilgi Edinme K.', no: 4982, tur: 1, tertip: 5, mid: '103705', metinTarihi: '2026-12-12', rg: '2003-10-24', konular: ['km_bilgi_edinme']),
  Kanun(id: 'dilekce', ad: 'Dilekçe Hakkının Kullanılmasına Dair Kanun', kisa: 'Dilekçe K.', no: 3071, tur: 1, tertip: 5, mid: '104809', metinTarihi: '2026-12-12', rg: '1984-11-10', konular: ['km_dilekce']),
  Kanun(id: 'etik', ad: 'Kamu Görevlileri Etik Davranış İlkeleri ile Başvuru Usul ve Esasları Hakkında Yönetmelik', kisa: 'Etik Yön.', no: 8044, tur: 7, tertip: 5, mid: '113086', metinTarihi: '2026-12-12', rg: '2005-04-13', konular: ['km_etik']),
  Kanun(id: 'resmi_yazisma', ad: 'Resmî Yazışmalarda Uygulanacak Usul ve Esaslar Hakkında Yönetmelik', kisa: 'Resmî Yazışma Yön.', no: 2646, tur: 21, tertip: 5, mid: '116932', metinTarihi: '2026-12-12', rg: '2020-06-10', konular: ['km_resmi_yazisma']),
  Kanun(id: 'emniyet_rutbe', ad: 'Emniyet Hizmetleri Sınıfı Personeli Rütbe Terfileri ve Değerlendirme Kurullarının Çalışma Usul ve Esaslarına İlişkin Yönetmelik', kisa: 'Rütbe Terfi Yön.', no: 20157685, tur: 3, tertip: 5, mid: '103018', metinTarihi: '2026-12-12', rg: '2015-05-10', konular: ['km_emniyet_rutbe']),
  Kanun(id: 'mal_bildirimi', ad: 'Mal Bildiriminde Bulunulması, Rüşvet ve Yolsuzluklarla Mücadele Kanunu', kisa: '3628 s. K.', no: 3628, tur: 1, tertip: 5, mid: '103467', metinTarihi: '2026-12-12', rg: '1990-05-04', konular: ['km_mal_bildirimi']),
  Kanun(id: 'ic_hizmet', ad: 'Türk Silahlı Kuvvetleri İç Hizmet Kanunu', kisa: 'İç Hizmet K.', no: 211, tur: 1, tertip: 4, mid: '102987', metinTarihi: '2026-12-12', konular: ['km_ic_hizmet']),
  Kanun(id: 'askeralma', ad: 'Askeralma Kanunu', kisa: 'Askeralma K.', no: 7179, tur: 1, tertip: 5, mid: '103424', metinTarihi: '2026-12-12', konular: ['km_askeralma']),
  Kanun(id: 'uzman_erbas', ad: 'Uzman Erbaş Kanunu', kisa: 'Uzman Erbaş K.', no: 3269, tur: 1, tertip: 5, mid: '102952', metinTarihi: '2026-12-12', konular: ['km_uzman_erbas']),
  Kanun(id: 'ic_hizmet_yonetmelik', ad: 'Türk Silahlı Kuvvetleri İç Hizmet Yönetmeliği', kisa: 'İç Hizmet Yön.', no: 5905, tur: 7, tertip: 5, mid: '113515', metinTarihi: '2026-12-12', rg: '1961-09-06', konular: ['km_ic_hizmet_yonetmelik']),
  Kanun(id: 'sozlesmeli_er', ad: 'Sözleşmeli Erbaş ve Erler Kanunu', kisa: 'Sözleşmeli Er K.', no: 6191, tur: 1, tertip: 5, mid: '103348', metinTarihi: '2026-12-12', konular: ['km_sozlesmeli_er']),
  Kanun(id: 'adli_kolluk', ad: 'Adli Kolluk Yönetmeliği', kisa: 'Adli Kolluk Yön.', no: 8201, tur: 7, tertip: 5, mid: '112992', metinTarihi: '2026-12-12', rg: '2005-06-01', konular: ['km_adli_kolluk']),
  Kanun(id: 'gozalti', ad: 'Yakalama, Gözaltına Alma ve İfade Alma Yönetmeliği', kisa: 'Gözaltı Yön.', no: 8197, tur: 7, tertip: 5, mid: '112994', metinTarihi: '2026-12-12', rg: '2005-06-01', konular: ['km_gozalti']),
  Kanun(id: 'arama', ad: 'Adlî ve Önleme Aramaları Yönetmeliği', kisa: 'Arama Yön.', no: 8203, tur: 7, tertip: 5, mid: '112987', metinTarihi: '2026-12-31', konular: ['km_arama']),
  Kanun(id: 'tgy_yonetmelik', ad: 'Toplantı ve Gösteri Yürüyüşleri Kanununun Uygulanmasına Dair Yönetmelik', kisa: '2911 Uygulama Yön.', no: 14500, tur: 7, tertip: 5, mid: '110231', metinTarihi: '2026-12-12', rg: '1985-08-08', konular: ['km_tgy_yonetmelik']),
  Kanun(id: 'silah_yonetmelik', ad: 'Ateşli Silahlar ve Bıçaklar ile Diğer Aletler Hakkında Yönetmelik', kisa: 'Silah Yön.', no: 911779, tur: 21, tertip: 5, mid: '116820', metinTarihi: '2026-12-31', konular: ['km_silah_yonetmelik']),
  Kanun(id: 'bekci_yonetmelik', ad: 'Çarşı ve Mahalle Bekçilerinin Çalışma Usul ve Esasları ile Kıyafetlerine Dair Yönetmelik', kisa: 'Bekçi Yön.', no: 40130, tur: 7, tertip: 5, mid: '120171', metinTarihi: '2026-12-31', rg: '2023-04-05', konular: ['km_bekci_yonetmelik']),
  Kanun(id: 'ozel_guvenlik_yonetmelik', ad: 'Özel Güvenlik Hizmetlerine Dair Kanunun Uygulanmasına İlişkin Yönetmelik', kisa: 'Özel Güvenlik Yön.', no: 7190, tur: 7, tertip: 5, mid: '113194', metinTarihi: '2026-12-31', rg: '2004-10-07', konular: ['km_ozel_guvenlik_yonetmelik']),
  Kanun(id: 'yukk_yonetmelik', ad: 'Yabancılar ve Uluslararası Koruma Kanununun Uygulanmasına İlişkin Yönetmelik', kisa: 'YUKK Yön.', no: 21460, tur: 7, tertip: 5, mid: '106981', metinTarihi: '2026-12-12', konular: ['km_yukk_yonetmelik']),
  Kanun(id: 'jandarma_yonetmelik', ad: 'Jandarma Teşkilat, Görev ve Yetkileri Yönetmeliği', kisa: 'Jandarma Yön.', no: 20169741, tur: 21, tertip: 5, mid: '117072', metinTarihi: '2026-12-12', rg: '2017-01-21', konular: ['km_jandarma_yonetmelik']),
  Kanun(id: '6284_yonetmelik', ad: '6284 Sayılı Ailenin Korunması ve Kadına Karşı Şiddetin Önlenmesine Dair Kanuna İlişkin Uygulama Yönetmeliği', kisa: '6284 Uygulama Yön.', no: 17030, tur: 7, tertip: 5, mid: '108912', metinTarihi: '2026-12-12', rg: '2013-01-18', konular: ['km_6284_yonetmelik']),
  Kanun(id: 'cocuk_yonetmelik', ad: 'Çocuk Koruma Kanununa Göre Verilen Koruyucu ve Destekleyici Tedbir Kararlarının Uygulanması Hakkında Yönetmelik', kisa: 'Çocuk Tedbir Yön.', no: 10884, tur: 7, tertip: 5, mid: '111860', metinTarihi: '2026-12-12', rg: '2006-12-24', konular: ['km_cocuk_yonetmelik']),
  Kanun(id: 'kolluk_gozetim_yonetmelik', ad: '6713 Sayılı Kolluk Gözetim Komisyonu Kurulması Hakkında Kanunun Uygulanmasına Dair Yönetmelik', kisa: 'Kolluk Gözetim Yön.', no: 1401, tur: 21, tertip: 5, mid: '116894', metinTarihi: '2026-12-12', rg: '2019-08-07', konular: ['km_kolluk_gozetim_yonetmelik']),
  Kanun(id: 'kimlik_yonetmelik', ad: 'Kimlik Bildirme Kanununun Uygulanması ile İlgili Yönetmelik', kisa: 'Kimlik Bildirme Yön.', no: 9484, tur: 7, tertip: 5, mid: '112589', metinTarihi: '2026-12-12', rg: '1974-07-13', konular: ['km_kimlik_yonetmelik']),
  Kanun(id: 'sporda_siddet_yonetmelik', ad: 'Sporda Şiddet ve Düzensizliğin Önlenmesine Dair Kanunun Uygulanmasına İlişkin Yönetmelik', kisa: '6222 Uygulama Yön.', no: 20124018, tur: 3, tertip: 5, mid: '103015', metinTarihi: '2026-12-12', rg: '2012-12-22', konular: ['km_sporda_siddet_yonetmelik']),
  Kanun(id: 'pa_guvenlik_fakultesi', ad: 'Polis Akademisi Başkanlığı İç Güvenlik Fakültesi Giriş ve Eğitim-Öğretim Yönetmeliği', kisa: 'İç Güvenlik Fakültesi Yön.', no: 40804, tur: 7, tertip: 5, mid: '227120', metinTarihi: '2026-12-12', rg: '2024-05-22', konular: ['km_pa_guvenlik_fakultesi']),
  Kanun(id: 'pa_amirler', ad: 'Polis Akademisi Başkanlığı Polis Amirleri Eğitimi Merkezi Giriş ve Eğitim-Öğretim Yönetmeliği', kisa: 'Polis Amirleri Eğitimi Yön.', no: 40805, tur: 7, tertip: 5, mid: '227119', metinTarihi: '2026-12-31', rg: '2024-05-22', konular: ['km_pa_amirler']),
  Kanun(id: 'guvenlik_sorusturmasi', ad: 'Güvenlik Soruşturması ve Arşiv Araştırması Kanunu', kisa: '7315 s. K.', no: 7315, tur: 1, tertip: 5, mid: '104125', metinTarihi: '2026-12-14', rg: '2021-04-17', konular: ['km_guvenlik_sorusturmasi']),
  Kanun(id: 'guvenlik_sorusturmasi_yon', ad: 'Güvenlik Soruşturması ve Arşiv Araştırması Yapılmasına Dair Yönetmelik', kisa: 'Güvenlik Soruşturması Yön.', no: 5649, tur: 21, tertip: 5, mid: '116851', metinTarihi: '2026-12-14', rg: '2022-06-03', konular: ['km_guvenlik_sorusturmasi']),
  Kanun(id: 'saglik_sartlari', ad: 'Emniyet Teşkilatı Sağlık Şartları Yönetmeliği', kisa: 'Sağlık Şartları Yön.', no: 24288, tur: 7, tertip: 5, mid: '106133', metinTarihi: '2026-12-14', rg: '2018-01-03', konular: ['km_saglik_sartlari']),
  Kanun(id: 'polis_sinav', ad: 'Polis Memuru veya Komiser Yardımcısı Rütbelerine Aday Memur Olarak Atanacaklara Uygulanacak Sınav Yönetmeliği', kisa: 'Polis Aday Memur Sınav Yön.', no: 42733, tur: 7, tertip: 5, mid: '349971', metinTarihi: '2026-12-14', rg: '2025-12-02', konular: ['km_polis_sinav']),
  Kanun(id: 'cik_yonetmelik', ad: 'Ceza İnfaz Kurumlarının Yönetimi ile Ceza ve Güvenlik Tedbirlerinin İnfazı Hakkında Yönetmelik', kisa: 'CİK Yönetim Yön.', no: 2324, tur: 21, tertip: 5, mid: '116920', metinTarihi: '2026-12-14', konular: ['km_cik_yonetmelik']),
  Kanun(id: 'yardim_toplama', ad: 'Yardım Toplama Kanunu', kisa: '2860 s. K.', no: 2860, tur: 1, tertip: 5, mid: '104548', metinTarihi: '2026-12-14', konular: ['km_yardim_toplama']),
  Kanun(id: 'yardim_toplama_yon', ad: 'Yardım Toplama Esas ve Usulleri Hakkında Yönetmelik', kisa: 'Yardım Toplama Yön.', no: 12088, tur: 7, tertip: 5, mid: '111282', metinTarihi: '2026-12-14', rg: '1999-12-27', konular: ['km_yardim_toplama']),
  Kanun(id: 'teror_zarar', ad: 'Terör ve Terörle Mücadeleden Doğan Zararların Karşılanması Hakkında Kanun', kisa: '5233 s. K.', no: 5233, tur: 1, tertip: 5, mid: '103787', metinTarihi: '2026-12-14', konular: ['km_teror_zarar']),
  Kanun(id: 'teror_zarar_yon', ad: 'Terör ve Terörle Mücadeleden Doğan Zararların Karşılanması Hakkında Yönetmelik', kisa: '5233 Yön.', no: 20047955, tur: 3, tertip: 5, mid: '103151', metinTarihi: '2026-12-14', rg: '2004-10-20', konular: ['km_teror_zarar']),
  Kanun(id: 'bahis_kumar', ad: 'Futbol ve Diğer Spor Müsabakalarında Bahis ve Şans Oyunları Düzenlenmesi Hakkında Kanun', kisa: '7258 s. K.', no: 7258, tur: 1, tertip: 3, mid: '103801', metinTarihi: '2026-12-14', konular: ['km_bahis_kumar']),
  Kanun(id: 'rulet', ad: 'Rulet, Tilt, Langırt ve Benzeri Oyun Alet ve Makinaları Hakkında Kanun', kisa: '1072 s. K.', no: 1072, tur: 1, tertip: 5, mid: '105017', metinTarihi: '2026-12-14', rg: '1968-12-27', konular: ['km_bahis_kumar']),
  Kanun(id: 'mit', ad: 'Devlet İstihbarat Hizmetleri ve Millî İstihbarat Teşkilatı Kanunu', kisa: '2937 s. K.', no: 2937, tur: 1, tertip: 5, mid: '102920', metinTarihi: '2026-12-14', rg: '1983-11-03', konular: ['km_mit']),
  Kanun(id: 'vatandaslik', ad: 'Türk Vatandaşlığı Kanunu', kisa: '5901 s. K.', no: 5901, tur: 1, tertip: 5, mid: '104076', metinTarihi: '2026-12-14', rg: '2009-06-12', konular: ['km_vatandaslik']),
  Kanun(id: 'vatandaslik_yon', ad: 'Türk Vatandaşlığı Kanununun Uygulanmasına İlişkin Yönetmelik', kisa: 'Vatandaşlık Yön.', no: 2010139, tur: 21, tertip: 5, mid: '116845', metinTarihi: '2026-12-14', rg: '2010-04-06', konular: ['km_vatandaslik']),
  Kanun(id: 'sinir', ad: 'Kara Sınırlarının Korunması ve Güvenliği Hakkında Kanun', kisa: '3497 s. K.', no: 3497, tur: 1, tertip: 5, mid: '104712', metinTarihi: '2026-12-14', rg: '1988-11-22', konular: ['km_sinir']),
  Kanun(id: 'sinir_yon', ad: 'Kara Sınırlarının Korunması ve Güvenliği Hakkında Yönetmelik', kisa: 'Kara Sınırları Yön.', no: 9007, tur: 7, tertip: 5, mid: '112864', metinTarihi: '2026-12-14', rg: '1991-03-21', konular: ['km_sinir']),
  Kanun(id: 'sinir_yonetimi', ad: 'Sınır Yönetimi Alanında Kurumlararası İşbirliği ve Koordinasyon Hakkında Yönetmelik', kisa: 'Sınır Yönetimi Yön.', no: 20168520, tur: 21, tertip: 5, mid: '117083', metinTarihi: '2026-12-14', rg: '2016-03-17', konular: ['km_sinir']),
  Kanun(id: 'hava_liman', ad: 'Sivil Hava Meydanları, Limanlar ve Sınır Kapılarında Güvenliğin Sağlanması, Görev ve Hizmetlerin Yürütülmesi Hakkında Yönetmelik', kisa: 'Hava Meydanları Güvenlik Yön.', no: 979707, tur: 21, tertip: 5, mid: '117084', metinTarihi: '2026-12-14', rg: '1997-08-17', konular: ['km_sinir']),
  Kanun(id: 'seferberlik', ad: 'Seferberlik ve Savaş Hali Kanunu', kisa: '2941 s. K.', no: 2941, tur: 1, tertip: 5, mid: '102983', metinTarihi: '2026-12-14', rg: '1983-11-08', konular: ['km_seferberlik']),
  Kanun(id: 'seferberlik_yon', ad: 'Seferberlik ve Savaş Hâli Yönetmeliği', kisa: 'Seferberlik Yön.', no: 8510, tur: 21, tertip: 5, mid: '227160', metinTarihi: '2026-12-14', rg: '2024-05-22', konular: ['km_seferberlik']),
  Kanun(id: 'harp_okullari', ad: 'Harp Okulları Kanunu', kisa: '4566 s. K.', no: 4566, tur: 1, tertip: 5, mid: '103485', metinTarihi: '2026-12-14', rg: '2000-05-17', konular: ['km_harp_okullari']),
  Kanun(id: 'msu_harp_yon', ad: 'Millî Savunma Üniversitesi Harp Okulları Yönetmeliği', kisa: 'MSÜ Harp Okulları Yön.', no: 38435, tur: 7, tertip: 5, mid: '104721', metinTarihi: '2026-12-31', rg: '2021-03-23', konular: ['km_harp_okullari']),
  Kanun(id: 'secim', ad: 'Seçimlerin Temel Hükümleri ve Seçmen Kütükleri Hakkında Kanun', kisa: '298 s. K.', no: 298, tur: 1, tertip: 4, mid: '103246', metinTarihi: '2026-12-14', rg: '1961-05-02', konular: ['km_secim']),
  Kanun(id: 'nakdi_tazminat', ad: 'Nakdi Tazminat ve Aylık Bağlanması Hakkında Kanun', kisa: '2330 s. K.', no: 2330, tur: 1, tertip: 5, mid: '104578', metinTarihi: '2026-12-14', rg: '1980-11-06', konular: ['km_nakdi_tazminat']),
  Kanun(id: 'muzir', ad: 'Küçükleri Muzır Neşriyattan Koruma Kanunu', kisa: '1117 s. K.', no: 1117, tur: 1, tertip: 3, mid: '105382', metinTarihi: '2026-12-14', rg: '1927-07-07', konular: ['km_muzir']),
  Kanun(id: 'ek_atama_yer', ad: 'Emniyet Hizmetleri Sınıfı Mensupları Atama ve Yer Değiştirme Yönetmeliği', kisa: 'Atama ve Yer Değiştirme Yön.', no: 923393, tur: 21, tertip: 5, mid: '117013', metinTarihi: '2026-12-14', konular: ['km_emniyet_rutbe']),
  Kanun(id: 'ek_baspolis', ad: 'Emniyet Hizmetleri Sınıfı Başpolis Memuru ve Kıdemli Başpolis Memuru Rütbelerine Yükselme Esaslarına Dair Yönetmelik', kisa: 'Başpolis Yön.', no: 14392, tur: 7, tertip: 5, mid: '110302', metinTarihi: '2026-12-14', rg: '2010-10-28', konular: ['km_emniyet_rutbe']),
  Kanun(id: 'ek_brans', ad: 'Emniyet Hizmetleri Sınıfı Branş Yönetmeliği', kisa: 'Branş Yön.', no: 15222, tur: 7, tertip: 5, mid: '109916', metinTarihi: '2026-12-14', konular: ['km_emniyet_teskilat']),
  Kanun(id: 'ek_cevik', ad: 'Polis Çevik Kuvvet Yönetmeliği', kisa: 'Çevik Kuvvet Yön.', no: 9225, tur: 7, tertip: 5, mid: '112756', metinTarihi: '2026-12-14', rg: '1982-12-30', konular: ['km_emniyet_teskilat']),
  Kanun(id: 'ek_kimlik_kart', ad: 'Emniyet Teşkilatı Personeli Kimlik Kartları Yönetmeliği', kisa: 'Kimlik Kartları Yön.', no: 21320, tur: 7, tertip: 5, mid: '107066', metinTarihi: '2026-12-14', rg: '2015-12-26', konular: ['km_emniyet_teskilat']),
  Kanun(id: 'ek_disiplin_kurul', ad: 'Emniyet Teşkilatı Disiplin Kurullarının Çalışma Esas ve Yöntemlerine İlişkin Yönetmelik', kisa: 'Disiplin Kurulları Yön.', no: 9194, tur: 7, tertip: 5, mid: '112782', metinTarihi: '2026-12-14', rg: '1980-04-05', konular: ['km_kolluk_disiplin']),
  Kanun(id: 'ek_zati_tabanca', ad: 'Emniyet Hizmetleri Sınıfı Zati Demirbaş Tabanca Yönetmeliği', kisa: 'Zati Tabanca Yön.', no: 42673, tur: 7, tertip: 5, mid: '348165', metinTarihi: '2026-12-14', rg: '2025-10-25', konular: ['km_silah_yonetmelik']),
  Kanun(id: 'ek_jgk_atama', ad: 'Jandarma Genel Komutanlığı Subay, Astsubay ve Uzman Jandarma Atama Yönetmeliği', kisa: 'JGK Atama Yön.', no: 39028, tur: 7, tertip: 5, mid: '104405', metinTarihi: '2026-12-14', rg: '2021-05-10', konular: ['km_jandarma_yonetmelik']),
  Kanun(id: 'ek_jgk_izin', ad: 'Jandarma Genel Komutanlığı İzin Yönetmeliği', kisa: 'JGK İzin Yön.', no: 39871, tur: 7, tertip: 5, mid: '103608', metinTarihi: '2026-12-14', rg: '2022-12-09', konular: ['km_jandarma_yonetmelik']),
  Kanun(id: 'ek_jgk_madalya', ad: 'Jandarma Genel Komutanlığı Madalya ve Nakdi Ödül Yönetmeliği', kisa: 'JGK Madalya Yön.', no: 38394, tur: 7, tertip: 5, mid: '104756', metinTarihi: '2026-12-14', rg: '2021-03-10', konular: ['km_jandarma_yonetmelik']),
  Kanun(id: 'ek_sgk_atama', ad: 'Sahil Güvenlik Komutanlığı Subay ve Astsubay Atama Yönetmeliği', kisa: 'SGK Atama Yön.', no: 34329, tur: 7, tertip: 5, mid: '105196', metinTarihi: '2026-12-14', rg: '2020-03-04', konular: ['km_sahil_guvenlik']),
  Kanun(id: 'ek_sgk_odul', ad: 'Sahil Güvenlik Komutanlığı Ödül Yönetmeliği', kisa: 'SGK Ödül Yön.', no: 38271, tur: 7, tertip: 5, mid: '104820', metinTarihi: '2026-12-14', rg: '2021-01-28', konular: ['km_sahil_guvenlik']),
  Kanun(id: 'ek_jsga_yeterlilik', ad: 'Jandarma ve Sahil Güvenlik Akademisi Yeterlilik Sınavı Hakkında Yönetmelik', kisa: 'JSGA Yeterlilik Yön.', no: 46171, tur: 7, tertip: 5, mid: '352588', metinTarihi: '2026-12-14', rg: '2026-06-09', konular: ['km_jsga']),
  Kanun(id: 'ek_jsga_egitim_merkezi', ad: 'Jandarma ve Sahil Güvenlik Akademisi Eğitim Merkezi Komutanlığı Eğitim-Öğretim Yönetmeliği', kisa: 'JSGA Eğitim Merkezi Yön.', no: 34475, tur: 7, tertip: 5, mid: '105164', metinTarihi: '2026-12-31', rg: '2020-04-30', konular: ['km_jsga']),
  Kanun(id: 'ek_og_saglik', ad: 'Özel Güvenlik Görevlileri Sağlık Şartları Yönetmeliği', kisa: 'ÖG Sağlık Şartları Yön.', no: 38750, tur: 7, tertip: 5, mid: '104529', metinTarihi: '2026-12-14', rg: '2021-06-26', konular: ['km_ozel_guvenlik_yonetmelik']),
  Kanun(id: 'ek_infaz_saglik', ad: 'Ceza ve Tevkifevleri Genel Müdürlüğü İnfaz ve Koruma Memuru Unvanına Atanacaklarda Aranan Sağlık Şartları Yönetmeliği', kisa: 'İnfaz Koruma Sağlık Yön.', no: 38931, tur: 7, tertip: 5, mid: '104470', metinTarihi: '2026-12-14', rg: '2021-09-14', konular: ['km_cik_yonetmelik']),
  Kanun(id: 'ek_cik_esya', ad: 'Ceza İnfaz Kurumlarında Bulundurulabilecek Eşya ve Maddeler Hakkında Yönetmelik', kisa: 'CİK Eşya Yön.', no: 8344, tur: 7, tertip: 5, mid: '112937', metinTarihi: '2026-12-14', rg: '2005-06-17', konular: ['km_cik_yonetmelik']),
  Kanun(id: 'ek_acik_cik', ad: 'Açık Ceza İnfaz Kurumlarına Ayrılma Yönetmeliği', kisa: 'Açık CİK Yön.', no: 16564, tur: 7, tertip: 5, mid: '109103', metinTarihi: '2026-12-31', rg: '2012-09-02', konular: ['km_cik_yonetmelik']),
  Kanun(id: 'ek_izleme_kurul', ad: 'Ceza İnfaz Kurumları ve Tutukevleri İzleme Kurulları Yönetmeliği', kisa: 'İzleme Kurulları Yön.', no: 5027, tur: 7, tertip: 5, mid: '114119', metinTarihi: '2026-12-14', rg: '2001-08-07', konular: ['km_cik_yonetmelik']),
  Kanun(id: 'ek_surucu_saglik', ad: 'Sürücü Adayları ve Sürücülerde Aranacak Sağlık Şartları ile Muayenelerine Dair Yönetmelik', kisa: 'Sürücü Sağlık Yön.', no: 10664, tur: 7, tertip: 5, mid: '112000', metinTarihi: '2026-12-14', rg: '2006-09-26', konular: ['km_ktk']),
  // END kanunlar.json
];
// dart format on

Kanun? kanun(String id) => kanunlar.where((k) => k.id == id).firstOrNull;

/// Konunun güncellik durumu: dayandığı resmî metnin tarihi, haftalık son
/// kontrol ve metin indirildikten sonra mevzuatın değişip değişmediği.
class KonuGuncellik {
  final DateTime? metinTarihi;
  final DateTime? sonKontrol;

  /// Metin tarihinden sonra değişen mevzuat (konu gözden geçirilmeli).
  final List<Kanun> degisenler;
  const KonuGuncellik({this.metinTarihi, this.sonKontrol, this.degisenler = const []});

  bool get guncellenmeli => degisenler.isNotEmpty;
}

/// [topicId] için güncellik; konu hiçbir mevzuata bağlı değilse ya da
/// bağlı mevzuatın metin tarihi yoksa null.
KonuGuncellik? konuGuncellik(String topicId, Map<String, KanunDurumu> durum) {
  final ks = [for (final k in kanunlarOf(topicId)) if (k.metinGunu != null) k];
  if (ks.isEmpty) return null;
  DateTime? metin, kontrol;
  final degisen = <Kanun>[];
  for (final k in ks) {
    final m = k.metinGunu!;
    if (metin == null || m.isBefore(metin)) metin = m;
    final d = durum[k.id];
    final sk = d?.sonKontrol;
    if (sk != null && (kontrol == null || sk.isBefore(kontrol))) kontrol = sk;
    final sd = d?.sonDegisim;
    if (sd != null && sd.isAfter(m)) degisen.add(k);
  }
  return KonuGuncellik(metinTarihi: metin, sonKontrol: kontrol, degisenler: degisen);
}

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
