/// Sınav bilgi kartı verisi: her sınavın yasal dayanağı ve konu/soru dağılımı.
///
/// Dağılım tablosu nereden geldiğini [DagilimTuru] ile söyler. Yönetmelikte
/// sayılan oranlar [DagilimTuru.mevzuat]tır (madde [DagilimTablosu.dayanak]ta);
/// resmî belgeden okunmayan sayılar [DagilimTuru.yaklasik] kalır ve ekranda
/// "resmî değil" diye yazılır. Bilinmeyen sayı uydurulmaz: satır sayısız gösterilir.
library;

import 'kolluk_sartlar.dart';

enum DagilimTuru { mevzuat, kilavuz, yaklasik }

/// [DagilimSatiri.sayi] neyin sayısı.
enum Birim { soru, yuzde, puan, gorev, dakika }

class DagilimSatiri {
  final String bolum;

  /// null: sayı ilan edilmemiş ya da her sınavda değişiyor.
  final num? sayi;

  /// Bu bölüme çalışılacak konu ve ders kimlikleri (yoksa satır tıklanmaz).
  final List<String> konular, dersler;
  const DagilimSatiri(this.bolum, this.sayi, {this.konular = const [], this.dersler = const []});
}

class DagilimTablosu {
  final String baslik;
  final DagilimTuru tur;
  final Birim birim;
  final List<DagilimSatiri> satirlar;

  /// Resmî toplam soru ve süre (biliniyorsa).
  final int? soru, dakika;

  /// Tablonun alındığı yer (madde ya da kılavuz adı); yaklaşık tabloda boş.
  final String dayanak;
  const DagilimTablosu(this.satirlar, {this.baslik = '', this.tur = DagilimTuru.yaklasik, this.birim = Birim.soru, this.soru, this.dakika, this.dayanak = ''});
}

/// Yasal dayanak: resmî metin + madde + ne düzenlediği. [kutuphane] doluysa
/// Kolluk kütüphanesinde, değilse [url] resmî sitede açılır.
class SinavDayanak {
  final String ad, madde, konu, url, kutuphane;
  const SinavDayanak(this.ad, this.madde, this.konu, {this.url = '', this.kutuphane = ''});

  String? get maddeNo => RegExp(r'm\. (\d+(?:/[A-ZÇĞİÖŞÜ])?)').firstMatch(madde)?[1];
}

class SinavMevzuat {
  final List<SinavDayanak> dayanaklar;
  final List<DagilimTablosu> tablolar;
  final String not;

  /// Sınavı yapan kurum ve resmî sayfası (kılavuz burada yayımlanır).
  final String kurum, url;
  const SinavMevzuat({this.dayanaklar = const [], this.tablolar = const [], this.not = '', required this.kurum, required this.url});
}

const _mv = 'https://www.mevzuat.gov.tr/mevzuat?MevzuatNo=';
const _osym = 'https://www.osym.gov.tr';
const _meb = 'https://www.meb.gov.tr';

const _osymKanunu = SinavDayanak('6114 sayılı ÖSYM Hizmetleri Hakkında Kanun', 'm. 7', 'Sınavların hazırlanması ve uygulanması', url: '${_mv}6114&MevzuatTur=1&MevzuatTertip=5');
const _yok45 = SinavDayanak('2547 sayılı Yükseköğretim Kanunu', 'm. 45', 'Üniversiteye merkezî sınavla giriş ve ortaöğretim başarı puanı', url: '${_mv}2547&MevzuatTur=1&MevzuatTertip=5');
const _kpssYon = 'Kamu Görevlerine İlk Defa Atanacaklar İçin Yapılacak Sınavlar Hakkında Genel Yönetmelik';
const _kpssUrl = '${_mv}20023975&MevzuatTur=21&MevzuatTertip=5';
const _kpssDayanak = [
  SinavDayanak(_kpssYon, 'm. 6', 'Konular, testler, ağırlıklar ve puan türleri kılavuza bırakılır', url: _kpssUrl),
  SinavDayanak(_kpssYon, 'm. 8', 'KPSS Kılavuzunun içeriği', url: _kpssUrl),
  _osymKanunu,
];

/// Kılavuzlar oranı "yaklaşık ağırlık" diye verir; kartta aynen söylenir.
const _yaklasikNot = 'ÖSYM kılavuzu bu payları "yaklaşık ağırlık" olarak verir; sınavda birkaç soru oynayabilir.';

const _gyGk = [
  DagilimSatiri('Türkçe', 30, dersler: ['turkce']),
  DagilimSatiri('Matematik', 30, dersler: ['matematik']),
  DagilimSatiri('Tarih', 27, dersler: ['tarih']),
  DagilimSatiri('Coğrafya', 18, dersler: ['cografya']),
  DagilimSatiri('Vatandaşlık', 9, dersler: ['vatandaslik']),
  DagilimSatiri('Güncel ve genel kültür', 6, dersler: ['genel_kultur']),
];

const _kpss = SinavMevzuat(
  kurum: 'ÖSYM',
  url: _osym,
  dayanaklar: _kpssDayanak,
  tablolar: [DagilimTablosu(_gyGk, tur: DagilimTuru.kilavuz, soru: 120, dakika: 130, dayanak: '2026-KPSS Kılavuzu, Tablo-1')],
  not: _yaklasikNot,
);

const _dilDayanak = [
  SinavDayanak('Yabancı Dil Bilgisi Seviye Belirleme Yönetmeliği', 'm. 8', 'Sınavın çoktan seçmeli yapılması', url: '${_mv}16997&MevzuatTur=7&MevzuatTertip=5'),
  SinavDayanak('Yabancı Dil Bilgisi Seviye Belirleme Yönetmeliği', 'm. 11', 'A, B, C, D, E seviyelerinin puan aralıkları', url: '${_mv}16997&MevzuatTur=7&MevzuatTertip=5'),
  _osymKanunu,
];

/// YDS soru tipleri; İngilizcede konu bağlantılıdır, öbür dillerde dersin tamamı açılır.
List<DagilimSatiri> _ydsSatirlari(List<String>? ders) => [
  DagilimSatiri('Kelime bilgisi', 6, dersler: ders ?? const ['vocabulary']),
  DagilimSatiri('Dil bilgisi', 10, dersler: ders ?? const ['grammar', 'u_yds_gramer', 'u_yds_gramer2']),
  DagilimSatiri('Boşluk doldurma (cloze test)', 10, dersler: ders ?? const [], konular: ders == null ? const ['uyt_cloze'] : const []),
  DagilimSatiri('Cümle tamamlama', 10, dersler: ders ?? const [], konular: ders == null ? const ['en_sentence'] : const []),
  DagilimSatiri('Çeviri', 6, dersler: ders ?? const ['ceviri_ingilizce'], konular: ders == null ? const ['en_translation'] : const []),
  DagilimSatiri('Okuduğunu anlama', 20, dersler: ders ?? const [], konular: ders == null ? const ['uyt2_reading_passages', 'en_paragraph'] : const []),
  DagilimSatiri('Diyalog tamamlama', 5, dersler: ders ?? const [], konular: ders == null ? const ['uyt_dialogue'] : const []),
  DagilimSatiri('Anlamca en yakın cümle', 4, dersler: ders ?? const [], konular: ders == null ? const ['uyt_restatement'] : const []),
  DagilimSatiri('Paragraf tamamlama', 4, dersler: ders ?? const [], konular: ders == null ? const ['uyt2_paragraph_completion'] : const []),
  DagilimSatiri('Anlamı bozan cümle', 5, dersler: ders ?? const [], konular: ders == null ? const ['uyt2_irrelevant'] : const []),
];

SinavMevzuat _yds(List<String>? ders) => SinavMevzuat(
  kurum: 'ÖSYM',
  url: _osym,
  dayanaklar: _dilDayanak,
  tablolar: [DagilimTablosu(_ydsSatirlari(ders), soru: 80, dakika: 180)],
  not: 'Toplam 80 soru ve 180 dakika 2026-YDS Kılavuzundandır. Soru tiplerinin sayısını kılavuz vermez, tablodaki sayılar geçmiş sınavlara göre yaklaşıktır.',
);

SinavMevzuat _yokdil(List<String> ders) => SinavMevzuat(
  kurum: 'ÖSYM',
  url: _osym,
  dayanaklar: const [_osymKanunu],
  tablolar: [
    DagilimTablosu(
      [
        DagilimSatiri('Kelime ve dil bilgisi', 20, dersler: ders),
        DagilimSatiri('Boşluk doldurma, cümle ve paragraf soruları', null, dersler: ders),
        DagilimSatiri('Çeviri', null, dersler: ders),
        DagilimSatiri('Okuduğunu anlama', 15, dersler: ders),
      ],
      soru: 80,
      dakika: 180,
    ),
  ],
  not: 'Fen, sağlık ve sosyal bilimler alanlarından biri seçilir; metinler o alandandır. Toplam 80 soru ve 180 dakika resmîdir; soru tiplerinin sayısını kılavuz vermez.',
);

SinavMevzuat _ceviriDili(List<String> ders) => SinavMevzuat(
  kurum: 'ÖSYM',
  url: _osym,
  dayanaklar: _dilDayanak,
  tablolar: [
    DagilimTablosu(
      [DagilimSatiri('Yabancı dilden Türkçeye çeviri', 4, dersler: ders), DagilimSatiri('Türkçeden yabancı dile çeviri', 4, dersler: ders)],
      tur: DagilimTuru.kilavuz,
      birim: Birim.gorev,
      dakika: 180,
      dayanak: '2026-YDS Kılavuzu',
    ),
  ],
  not: 'Bu dilde sınav yazılı çeviridir: sekiz metin çevrilir, çoktan seçmeli soru yoktur.',
);

SinavMevzuat _ydt(List<String>? ders) => SinavMevzuat(
  kurum: 'ÖSYM',
  url: _osym,
  dayanaklar: const [_yok45, _osymKanunu],
  tablolar: [
    DagilimTablosu(
      [
        DagilimSatiri('Kelime ve dil bilgisi', null, dersler: ders ?? const ['vocabulary', 'grammar', 'u_yds_gramer', 'u_yds_gramer2']),
        DagilimSatiri('Cümle, diyalog ve paragraf soruları', null, dersler: ders ?? const ['u_yds_tipler', 'u_yds_tipler2']),
        DagilimSatiri('Çeviri', null, dersler: ders ?? const ['ceviri_ingilizce']),
        DagilimSatiri('Okuduğunu anlama', null, dersler: ders ?? const ['reading']),
      ],
      soru: 80,
      dakika: 120,
    ),
  ],
  not: 'Toplam 80 soru ve 120 dakika 2026-YKS Kılavuzundandır. Kılavuz soru tipi başına sayı vermez.',
);

const _agsDayanak = [
  SinavDayanak('7528 sayılı Öğretmenlik Mesleği Kanunu', 'm. 9', 'Hazırlık eğitimine alınmada ÖSYM sınav puanı şartı', url: '${_mv}7528&MevzuatTur=1&MevzuatTertip=5'),
  SinavDayanak('Millî Eğitim Akademisi Başkanlığı Yönetmeliği', '', 'MEB-AGS iş ve işlemlerinin yürütülmesi', url: '${_mv}42333&MevzuatTur=7&MevzuatTertip=5'),
  _osymKanunu,
];

/// 2026-MEB-AGS Kılavuzu Tablo-1'deki branş payları (%), 50 soru üzerinden.
SinavMevzuat _oabt(List<DagilimSatiri> satirlar, int dakika) => SinavMevzuat(
  kurum: 'ÖSYM',
  url: _osym,
  dayanaklar: _agsDayanak,
  tablolar: [DagilimTablosu(satirlar, tur: DagilimTuru.kilavuz, birim: Birim.yuzde, soru: 50, dakika: dakika, dayanak: '2026-MEB-AGS Kılavuzu, Tablo-1')],
  not: _yaklasikNot,
);

/// 2026 kılavuzunda ÖABT testi bulunmayan branşlar.
SinavMevzuat _oabtYok(List<String> alan, List<String> egitim) => SinavMevzuat(
  kurum: 'ÖSYM',
  url: _osym,
  dayanaklar: _agsDayanak,
  tablolar: [
    DagilimTablosu([DagilimSatiri('Alan bilgisi', null, dersler: alan), DagilimSatiri('Alan eğitimi', null, dersler: egitim)], baslik: 'Çalışılacak bölümler'),
  ],
  not: '2026-MEB-AGS Kılavuzunda bu branş için ÖABT testi yoktur. Yabancı dil branşlarında YDS ya da e-YDS puanı kullanılır; ikisinin de olmadığı branşlarda yalnız AGS puanı esas alınır.',
);

SinavMevzuat _iokbs(List<String> d) => SinavMevzuat(
  kurum: 'MEB',
  url: _meb,
  dayanaklar: const [
    SinavDayanak('2684 sayılı Kanun (parasız yatılı ve bursluluk)', 'm. 4', 'Burslu öğrenci okutma ve başarı şartı', url: '${_mv}2684&MevzuatTur=1&MevzuatTertip=5'),
    SinavDayanak('2684 sayılı Kanun (parasız yatılı ve bursluluk)', 'm. 14', 'Seçme sınavı ve kontenjan esasları yönetmeliğe bırakılır', url: '${_mv}2684&MevzuatTur=1&MevzuatTertip=5'),
  ],
  tablolar: [
    DagilimTablosu(
      [
        DagilimSatiri('Türkçe', 20, dersler: [d[0]]),
        DagilimSatiri('Matematik', 20, dersler: [d[1]]),
        DagilimSatiri('Fen bilimleri', 20, dersler: [d[2]]),
        DagilimSatiri('Sosyal bilgiler', 20, dersler: [d[3]]),
      ],
      soru: 80,
      dakika: 100,
    ),
  ],
);

/// ALES ve DGS sözel testi: anlam, paragraf ve sözel mantık. Dil bilgisi sorulmaz.
const _sozelTest = ['sozcukte_anlam', 'cumlede_anlam', 'paragraf', 'tr_paragraf_anlam', 'tr_paragraf_yapi', 'tyt_tr_anlatim_bicimleri', 'sozel_mantik'];

/// Atatürk ilkeleri ve inkılap tarihi: Tarih dersindeki konular.
const _aiit = ['kurtulus_hazirlik', 'kurtulus_savas', 'ataturk_inkilaplari', 'tar_ataturk_ilkeleri', 'ataturk_ic_politika', 'ataturk_dis_politika'];

const _msuTablo = DagilimTablosu(
  [
    DagilimSatiri('Türkçe', 40, dersler: ['turkce']),
    DagilimSatiri('Temel matematik', 40, dersler: ['matematik']),
    DagilimSatiri('Tarih', 5, dersler: ['tarih']),
    DagilimSatiri('Coğrafya', 5, dersler: ['cografya']),
    DagilimSatiri('Felsefe', 5, dersler: ['felsefe']),
    DagilimSatiri('Din kültürü', 5, dersler: ['din_lise']),
    DagilimSatiri('Fizik', 7, dersler: ['fizik']),
    DagilimSatiri('Kimya', 7, dersler: ['kimya']),
    DagilimSatiri('Biyoloji', 6, dersler: ['biyoloji']),
  ],
  baslik: 'Askerî Öğrenci Aday Belirleme Sınavı',
  tur: DagilimTuru.kilavuz,
  soru: 120,
  dakika: 165,
  dayanak: '2026-MSÜ Kılavuzu, 3.1',
);

const _kollukMevzuatDersleri = ['kolluk', 'kmev_teskilat', 'kmev_yonetmelik', 'kmev_kamu', 'kmev_personel', 'kmev_trafik', 'kmev_yabanci'];
const _insanHaklari = ['kol_insan_haklari', 'temel_haklar'];

const _misyonSatirlari = [
  DagilimSatiri('İnsan hakları', 10, konular: _insanHaklari),
  DagilimSatiri('Anayasa ve idare hukuku', 10, dersler: ['vatandaslik']),
  DagilimSatiri('Kolluğu ilgilendiren mevzuat', 20, dersler: ['kolluk', 'kmev_teskilat']),
  DagilimSatiri('Atatürk ilkeleri ve inkılap tarihi', 10, konular: _aiit),
  DagilimSatiri('Protokol bilgisi', 10, konular: ['mis_protokol']),
  DagilimSatiri('Silah bilgisi', 20, konular: ['gm_silah_bilgisi']),
  DagilimSatiri('Güncel ve kültürel konular', 10, konular: ['mis_kultur_dil', 'kol_genel_kultur'], dersler: ['genel_kultur']),
  DagilimSatiri('Yabancı dil', 10, dersler: ['grammar', 'vocabulary', 'reading']),
];

/// Mülakat ve fiziki yeterlik ağırlıklı sınavlarda gösterilen ortak hazırlık satırları.
const _mulakat = DagilimSatiri('Mülakat (sözlü sınav)', null, konular: ['mul_hazirlik', 'mul_iletisim', 'mul_senaryo']);
const _fiziki = DagilimSatiri('Fiziki yeterlilik', null, konular: ['mul_fiziki']);

final Map<String, SinavMevzuat> _turkiye = {
  'kpss_lisans': _kpss,
  'kpss_onlisans': _kpss,
  'kpss_ortaogretim': _kpss,
  'kpss_a': const SinavMevzuat(
    kurum: 'ÖSYM',
    url: _osym,
    dayanaklar: _kpssDayanak,
    tablolar: [
      DagilimTablosu(_gyGk, baslik: 'Genel yetenek ve genel kültür', tur: DagilimTuru.kilavuz, soru: 120, dakika: 130, dayanak: '2026-KPSS Kılavuzu, Tablo-1'),
      DagilimTablosu(
        [
          DagilimSatiri('Anayasa hukuku', 10, konular: ['huk_anayasa', 'huk_anayasa_organlar', 'huk_anayasa_yargisi']),
          DagilimSatiri('İdare hukuku ve idari yargı', 15, konular: ['huk_idare', 'huk_idare_teskilat', 'huk_idare_kamu_gorevlileri', 'huk_iyuk']),
          DagilimSatiri('Ceza hukuku ve ceza muhakemesi', 15, konular: ['huk_ceza_genel', 'huk_ceza_muhakemesi']),
          DagilimSatiri('Medeni hukuk', 15, konular: ['huk_medeni', 'huk_medeni_kisiler', 'huk_medeni_aile', 'huk_medeni_miras', 'huk_medeni_esya']),
          DagilimSatiri('Borçlar hukuku (genel hükümler)', 15, konular: ['huk_borclar']),
          DagilimSatiri('Ticaret hukuku', 15, konular: ['huk_ticaret', 'huk_ticaret_sirketler', 'huk_ticaret_kiymetli_evrak']),
          DagilimSatiri('İcra ve iflas hukuku', 15, konular: ['huk_icra_takip', 'huk_iflas_konkordato']),
        ],
        baslik: 'Alan testi: Hukuk',
        tur: DagilimTuru.kilavuz,
        birim: Birim.yuzde,
        soru: 40,
        dakika: 50,
        dayanak: '2026-KPSS Kılavuzu, Tablo-1',
      ),
      DagilimTablosu(
        [
          DagilimSatiri('İktisadi doktrinler tarihi', 5, konular: ['kpssa_iktisat_dusunce_tarihi']),
          DagilimSatiri('Mikro iktisat', 30, konular: ['kpssa_iktisat_talep_arz', 'kpssa_iktisat_tuketici', 'kpssa_iktisat_uretim_maliyet', 'kpssa_iktisat_piyasalar', 'kpssa_iktisat_refah']),
          DagilimSatiri('Makro iktisat', 25, konular: ['kpssa_iktisat_milli_gelir', 'kpssa_iktisat_islm', 'kpssa_iktisat_enflasyon_issizlik']),
          DagilimSatiri('Para, banka, kredi', 10, konular: ['kpssa_iktisat_para_banka']),
          DagilimSatiri('Uluslararası iktisat', 10, konular: ['kpssa_iktisat_uluslararasi']),
          DagilimSatiri('Kalkınma ve büyüme', 10, konular: ['kpssa_iktisat_buyume_kalkinma']),
          DagilimSatiri('Türkiye ekonomisi', 10, konular: ['kpssa_iktisat_turkiye_ekonomisi']),
        ],
        baslik: 'Alan testi: İktisat',
        tur: DagilimTuru.kilavuz,
        birim: Birim.yuzde,
        soru: 40,
        dakika: 50,
        dayanak: '2026-KPSS Kılavuzu, Tablo-1',
      ),
      DagilimTablosu(
        [
          DagilimSatiri('Temel kavramlar', 10, konular: ['kpssa_isletme_genel']),
          DagilimSatiri('İşletme yönetimi', 25, konular: ['kpssa_isletme_yonetim', 'kpssa_isletme_ik', 'kpssa_isletme_strateji']),
          DagilimSatiri('Üretim yönetimi', 25, konular: ['kpssa_isletme_uretim']),
          DagilimSatiri('Pazarlama yönetimi', 20, konular: ['kpssa_isletme_pazarlama']),
          DagilimSatiri('Finansal yönetim', 20, konular: ['kpssa_isletme_finans']),
        ],
        baslik: 'Alan testi: İşletme',
        tur: DagilimTuru.kilavuz,
        birim: Birim.yuzde,
        soru: 40,
        dakika: 50,
        dayanak: '2026-KPSS Kılavuzu, Tablo-1',
      ),
      DagilimTablosu(
        [
          DagilimSatiri('Maliye teorisi', 10, konular: ['kpssa_maliye_teorisi']),
          DagilimSatiri('Kamu gelirleri', 15, konular: ['kpssa_maliye_gelirler']),
          DagilimSatiri('Kamu giderleri', 15, konular: ['kpssa_maliye_harcamalar']),
          DagilimSatiri('Kamu borçları', 15, konular: ['kpssa_maliye_borc_politika']),
          DagilimSatiri('Bütçe', 15, konular: ['kpssa_maliye_butce']),
          DagilimSatiri('Vergi hukuku', 15, konular: ['kpssa_maliye_turk_vergi', 'huk_vergi_genel']),
          DagilimSatiri('Maliye politikası', 15, konular: ['kpssa_maliye_borc_politika']),
        ],
        baslik: 'Alan testi: Maliye',
        tur: DagilimTuru.kilavuz,
        birim: Birim.yuzde,
        soru: 40,
        dakika: 50,
        dayanak: '2026-KPSS Kılavuzu, Tablo-1',
      ),
      DagilimTablosu(
        [
          DagilimSatiri('Genel muhasebe', 70, konular: ['kpssa_muh_temel', 'kpssa_muh_donen', 'kpssa_muh_duran', 'kpssa_muh_kaynaklar', 'kpssa_muh_donem_sonu']),
          DagilimSatiri('Mali tablolar analizi', 20, konular: ['kpssa_muh_mali_tablolar']),
          DagilimSatiri('İhtisas muhasebesi (maliyet, denetim, standartlar)', 10, konular: ['kpssa_muh_maliyet', 'kpssa_muh_denetim_ticari']),
        ],
        baslik: 'Alan testi: Muhasebe',
        tur: DagilimTuru.kilavuz,
        birim: Birim.yuzde,
        soru: 40,
        dakika: 50,
        dayanak: '2026-KPSS Kılavuzu, Tablo-1',
      ),
      DagilimTablosu(
        [
          DagilimSatiri('İş hukuku ve teorisi', 20, konular: ['huk_is_bireysel', 'huk_is_toplu', 'kpssa_calisma_endustri_iliskileri']),
          DagilimSatiri('Sosyal güvenlik hukuku ve teorisi', 25, konular: ['huk_sosyal_guvenlik']),
          DagilimSatiri('Sosyal politika', 10, konular: ['kpssa_calisma_sosyal_politika']),
          DagilimSatiri('Çalışma ekonomisi', 30, konular: ['kpssa_calisma_emek_piyasasi', 'kpssa_calisma_istihdam']),
          DagilimSatiri('Çalışma psikolojisi ve sosyolojisi', 15, konular: ['kpssa_calisma_psiko_sosyo']),
        ],
        baslik: 'Alan testi: Çalışma ekonomisi ve endüstri ilişkileri',
        tur: DagilimTuru.kilavuz,
        birim: Birim.yuzde,
        soru: 40,
        dakika: 50,
        dayanak: '2026-KPSS Kılavuzu, Tablo-1',
      ),
      DagilimTablosu(
        [
          DagilimSatiri('Olasılık ve stokastik süreçler', 15, konular: ['kpssa_ist_olasilik', 'kpssa_ist_dagilimlar']),
          DagilimSatiri('Matematiksel istatistik', 15, konular: ['kpssa_ist_tahmin', 'kpssa_ist_hipotez']),
          DagilimSatiri('Yöneylem araştırması', 5, konular: ['kpssa_ist_ileri']),
          DagilimSatiri('Çok değişkenli analizler', 10, konular: ['kpssa_ist_ileri']),
          DagilimSatiri('Parametrik olmayan testler', 5, konular: ['kpssa_ist_hipotez', 'kpssa_ist_ileri']),
          DagilimSatiri('Uygulamalı istatistik', 15, konular: ['kpssa_ist_tanimlayici']),
          DagilimSatiri('Zaman serileri', 5, konular: ['kpssa_ist_zaman_indeks']),
          DagilimSatiri('Deney tasarımı ve varyans analizi', 10, konular: ['kpssa_ist_ornekleme_deney']),
          DagilimSatiri('Örnekleme', 10, konular: ['kpssa_ist_ornekleme_deney']),
          DagilimSatiri('Regresyon analizi', 10, konular: ['kpssa_ist_regresyon']),
        ],
        baslik: 'Alan testi: İstatistik',
        tur: DagilimTuru.kilavuz,
        birim: Birim.yuzde,
        soru: 40,
        dakika: 60,
        dayanak: '2026-KPSS Kılavuzu, Tablo-1',
      ),
      DagilimTablosu(
        [
          DagilimSatiri('Siyaset bilimi', 20, konular: ['kpssa_kamu_siyaset_bilimi', 'kpssa_kamu_demokrasi_partiler']),
          DagilimSatiri('Anayasa', 15, konular: ['huk_anayasa', 'huk_anayasa_organlar']),
          DagilimSatiri('Yönetim bilimleri', 20, konular: ['kpssa_kamu_yonetim_bilimi', 'kpssa_kamu_yeni_yonetim']),
          DagilimSatiri('Yönetim hukuku', 20, konular: ['huk_idare', 'huk_idare_teskilat', 'huk_idare_kamu_gorevlileri']),
          DagilimSatiri('Kentleşme ve çevre sorunları', 15, konular: ['kpssa_kamu_kentlesme_cevre']),
          DagilimSatiri('Türk siyasi hayatı', 10, konular: ['kpssa_kamu_turk_siyasal_hayat']),
        ],
        baslik: 'Alan testi: Kamu yönetimi',
        tur: DagilimTuru.kilavuz,
        birim: Birim.yuzde,
        soru: 40,
        dakika: 50,
        dayanak: '2026-KPSS Kılavuzu, Tablo-1',
      ),
      DagilimTablosu(
        [
          DagilimSatiri('Uluslararası ilişkiler teorisi', 20, konular: ['kpssa_ui_teori']),
          DagilimSatiri('Uluslararası hukuk', 25, konular: ['huk_milletlerarasi']),
          DagilimSatiri('Siyasi tarih', 20, konular: ['kpssa_ui_siyasi_tarih_1', 'kpssa_ui_siyasi_tarih_2', 'kpssa_ui_siyasi_tarih_3']),
          DagilimSatiri('Uluslararası güncel sorunlar', 10, konular: ['kpssa_ui_guncel']),
          DagilimSatiri('Uluslararası örgütler', 10, konular: ['kpssa_ui_orgutler']),
          DagilimSatiri('Türk dış politikası', 15, konular: ['kpssa_ui_tdp']),
        ],
        baslik: 'Alan testi: Uluslararası ilişkiler',
        tur: DagilimTuru.kilavuz,
        birim: Birim.yuzde,
        soru: 40,
        dakika: 50,
        dayanak: '2026-KPSS Kılavuzu, Tablo-1',
      ),
    ],
    not: 'Alan testlerinden yalnız hedeflediğin kadronun puan türünde geçenlere girmen yeterlidir. Paylar kılavuzda "yaklaşık ağırlık" olarak verilir.',
  ),
  'ekpss': const SinavMevzuat(
    kurum: 'ÖSYM',
    url: _osym,
    dayanaklar: [
      SinavDayanak('Engelli Kamu Personel Seçme Sınavı Yönetmeliği', 'm. 7', 'Konular, testler, ağırlıklar ve engel grubuna göre süre', url: '${_mv}20145780&MevzuatTur=3&MevzuatTertip=5'),
      SinavDayanak('Engelli Kamu Personel Seçme Sınavı Yönetmeliği', 'm. 9', 'Sonucun dört yıl geçerli olması', url: '${_mv}20145780&MevzuatTur=3&MevzuatTertip=5'),
    ],
    tablolar: [
      DagilimTablosu(
        [
          DagilimSatiri('Türkçe', 15, dersler: ['turkce']),
          DagilimSatiri('Matematik', 15, dersler: ['matematik']),
          DagilimSatiri('Atatürk ilkeleri ve inkılap tarihi', 10, konular: _aiit),
          DagilimSatiri('Temel yurttaşlık bilgisi', 6, dersler: ['vatandaslik']),
          DagilimSatiri('Türk kültür ve medeniyetleri', 3, konular: ['islamiyet_oncesi', 'ilk_turk_islam', 'turkiye_selcuklu', 'osmanli_medeniyet']),
          DagilimSatiri('Türkiye coğrafyası', 5, dersler: ['cografya']),
          DagilimSatiri('Güncel ve sosyoekonomik konular', 6, dersler: ['genel_kultur']),
        ],
        tur: DagilimTuru.kilavuz,
        soru: 60,
        dakika: 60,
        dayanak: '2026-EKPSS Kılavuzu',
      ),
    ],
    not: 'Süreye engel grubuna göre ek süre verilir.',
  ),
  'hmgs': const SinavMevzuat(
    kurum: 'ÖSYM',
    url: _osym,
    dayanaklar: [
      SinavDayanak('Hukuk Mesleklerine Giriş Sınavı Yönetmeliği', 'm. 9', 'Alanlar, soru dağılımı ve en az 70 puan şartı', url: '${_mv}40781&MevzuatTur=7&MevzuatTertip=5'),
      SinavDayanak('2547 sayılı Yükseköğretim Kanunu', 'ek m. 41', 'Sınavın dayanağı ve ölçülecek alanlar', url: '${_mv}2547&MevzuatTur=1&MevzuatTertip=5'),
    ],
    tablolar: [
      DagilimTablosu(
        [
          DagilimSatiri('Medeni hukuk', 12.5, konular: ['huk_medeni', 'huk_medeni_kisiler', 'huk_medeni_aile', 'huk_medeni_miras', 'huk_medeni_esya']),
          DagilimSatiri('Borçlar hukuku', 10, konular: ['huk_borclar', 'huk_borclar_ozel']),
          DagilimSatiri('Ticaret hukuku', 10, konular: ['huk_ticaret', 'huk_ticaret_sirketler', 'huk_ticaret_kiymetli_evrak']),
          DagilimSatiri('Hukuk yargılama usulü', 10, konular: ['huk_usul', 'huk_usul_kanun_yollari']),
          DagilimSatiri('Ceza hukuku', 7.5, konular: ['huk_ceza_genel', 'huk_ceza_ozel']),
          DagilimSatiri('Ceza yargılama usulü', 5, konular: ['huk_ceza_muhakemesi']),
          DagilimSatiri('Anayasa hukuku', 5, konular: ['huk_anayasa_organlar']),
          DagilimSatiri('İdare hukuku', 5, konular: ['huk_idare_teskilat', 'huk_idare_kamu_gorevlileri']),
          DagilimSatiri('İcra ve iflas hukuku', 5, konular: ['huk_icra_takip', 'huk_iflas_konkordato']),
          DagilimSatiri('İş ve sosyal güvenlik hukuku', 5, konular: ['huk_is_bireysel', 'huk_is_toplu', 'huk_sosyal_guvenlik']),
          DagilimSatiri('Anayasa yargısı', 2.5, konular: ['huk_anayasa_yargisi']),
          DagilimSatiri('İdari yargılama usulü', 2.5, konular: ['huk_iyuk']),
          DagilimSatiri('Vergi hukuku', 2.5, konular: ['huk_vergi_genel']),
          DagilimSatiri('Vergi usul hukuku', 2.5, konular: ['huk_vergi_genel']),
          DagilimSatiri('Avukatlık hukuku', 2.5, konular: ['huk_avukatlik']),
          DagilimSatiri('Hukuk felsefesi ve sosyolojisi', 2.5, konular: ['huk_felsefe_sosyoloji']),
          DagilimSatiri('Türk hukuk tarihi', 2.5, konular: ['huk_hukuk_tarihi']),
          DagilimSatiri('Milletlerarası hukuk', 2.5, konular: ['huk_milletlerarasi']),
          DagilimSatiri('Milletlerarası özel hukuk', 2.5, konular: ['huk_mohuk']),
          DagilimSatiri('Genel kamu hukuku', 2.5, konular: ['huk_genel_kamu']),
        ],
        tur: DagilimTuru.mevzuat,
        birim: Birim.yuzde,
        soru: 120,
        dakika: 155,
        dayanak: 'Yönetmelik m. 9 ve 2026-HMGS Kılavuzu',
      ),
    ],
    not: 'Soru karşılıkları 120 soruya göre hesaplandı.',
  ),
  'yds': _yds(null),
  'yokdil': SinavMevzuat(
    kurum: 'ÖSYM',
    url: _osym,
    dayanaklar: const [_osymKanunu],
    tablolar: const [
      DagilimTablosu(
        [
          DagilimSatiri('Kelime ve dil bilgisi', 20, dersler: ['vocabulary', 'grammar', 'u_yds_gramer', 'u_yds_gramer2']),
          DagilimSatiri('Boşluk doldurma, cümle ve paragraf soruları', null, dersler: ['u_yds_tipler', 'u_yds_tipler2']),
          DagilimSatiri('Çeviri', null, dersler: ['ceviri_ingilizce']),
          DagilimSatiri('Okuduğunu anlama', 15, dersler: ['reading', 'u_yokdil_alan']),
        ],
        soru: 80,
        dakika: 180,
      ),
    ],
    not: 'Fen, sağlık ve sosyal bilimler alanlarından biri seçilir; metinler o alandandır. Toplam 80 soru ve 180 dakika resmîdir; soru tiplerinin sayısını kılavuz vermez.',
  ),
  'yds_almanca': _yds(const ['almanca', 'u_yds_de']),
  'yds_fransizca': _yds(const ['fransizca', 'u_yds_fr']),
  'yds_arapca': _yds(const ['arapca', 'u_yds_ar']),
  'yds_rusca': _yds(const ['rusca', 'u_yds_ru']),
  'yokdil_almanca': _yokdil(const ['almanca', 'u_yds_de']),
  'yokdil_fransizca': _yokdil(const ['fransizca', 'u_yds_fr']),
  'yokdil_arapca': _yokdil(const ['arapca', 'u_yds_ar']),
  'yokdil_rusca': _yokdil(const ['rusca', 'u_yds_ru']),
  'yks_ydt': _ydt(null),
  'ydt_almanca': _ydt(const ['almanca']),
  'ydt_fransizca': _ydt(const ['fransizca']),
  'ydt_arapca': _ydt(const ['arapca']),
  'ydt_rusca': _ydt(const ['rusca']),
  for (final d in const ['arnavutca', 'bosnakca', 'cince', 'danimarkaca', 'ermenice', 'gurcuce', 'hollandaca', 'japonca', 'korece', 'lehce', 'macarca', 'portekizce', 'rumence', 'sirpca', 'ukraynaca'])
    'yds_$d': _ceviriDili([d]),
  for (final (d, k) in const [('farsca', 'fa'), ('yunanca', 'el'), ('bulgarca', 'bg')]) 'yds_$d': _yds([d, 'ceviri_$d', 'u_yds_$k']),
  'ales': const SinavMevzuat(
    kurum: 'ÖSYM',
    url: _osym,
    dayanaklar: [
      SinavDayanak('Öğretim Elemanı Kadrolarına Atama Sınavları Yönetmeliği', 'm. 5', 'Puan türünde en az 70 puan ve beş yıl geçerlilik', url: '${_mv}28947&MevzuatTur=7&MevzuatTertip=5'),
      _osymKanunu,
    ],
    tablolar: [
      DagilimTablosu(
        [
          DagilimSatiri('Sayısal test', 50, dersler: ['matematik']),
          DagilimSatiri('Sözel test', 50, konular: _sozelTest),
        ],
        tur: DagilimTuru.kilavuz,
        soru: 100,
        dakika: 150,
        dayanak: '2026-ALES Kılavuzu',
      ),
    ],
  ),
  'dgs': const SinavMevzuat(
    kurum: 'ÖSYM',
    url: _osym,
    dayanaklar: [
      SinavDayanak('Ön Lisans Mezunlarının Lisans Öğrenimine Devamı Yönetmeliği', 'm. 5', 'Dikey geçiş kontenjanı ve yerleştirme', url: '${_mv}8315&MevzuatTur=7&MevzuatTertip=5'),
      _osymKanunu,
    ],
    tablolar: [
      DagilimTablosu(
        [
          DagilimSatiri('Sayısal test', 50, dersler: ['matematik']),
          DagilimSatiri('Sözel test', 50, konular: _sozelTest),
        ],
        tur: DagilimTuru.kilavuz,
        soru: 100,
        dakika: 135,
        dayanak: '2026-DGS Kılavuzu, 3.1',
      ),
    ],
  ),
  'yks_tyt': const SinavMevzuat(
    kurum: 'ÖSYM',
    url: _osym,
    dayanaklar: [_yok45, _osymKanunu],
    tablolar: [
      DagilimTablosu(
        [
          DagilimSatiri('Türkçe', 40, dersler: ['turkce']),
          DagilimSatiri('Temel matematik', 40, dersler: ['matematik']),
          DagilimSatiri('Tarih', 5, dersler: ['tarih']),
          DagilimSatiri('Coğrafya', 5, dersler: ['cografya']),
          DagilimSatiri('Felsefe', 5, dersler: ['felsefe']),
          DagilimSatiri('Din kültürü ve ahlak bilgisi', 5, dersler: ['din_lise']),
          DagilimSatiri('Fizik', 7, dersler: ['fizik']),
          DagilimSatiri('Kimya', 7, dersler: ['kimya']),
          DagilimSatiri('Biyoloji', 6, dersler: ['biyoloji']),
        ],
        tur: DagilimTuru.kilavuz,
        soru: 120,
        dakika: 165,
        dayanak: '2026-YKS Kılavuzu, Tablo 1A',
      ),
    ],
  ),
  'yks_ayt': const SinavMevzuat(
    kurum: 'ÖSYM',
    url: _osym,
    dayanaklar: [_yok45, _osymKanunu],
    tablolar: [
      DagilimTablosu(
        [
          DagilimSatiri('Matematik', 40, dersler: ['matematik', 'matematik_ayt']),
          DagilimSatiri('Türk dili ve edebiyatı', 24, dersler: ['edebiyat']),
          DagilimSatiri('Tarih-1', 10, dersler: ['tarih', 'tarih_ayt']),
          DagilimSatiri('Coğrafya-1', 6, dersler: ['cografya', 'cografya_ayt']),
          DagilimSatiri('Tarih-2', 11, dersler: ['tarih', 'tarih_ayt']),
          DagilimSatiri('Coğrafya-2', 11, dersler: ['cografya', 'cografya_ayt']),
          DagilimSatiri('Felsefe grubu', 12, dersler: ['felsefe']),
          DagilimSatiri('Din kültürü ve ahlak bilgisi', 6, dersler: ['din_lise', 'din_ayt']),
          DagilimSatiri('Fizik', 14, dersler: ['fizik', 'fizik_ayt']),
          DagilimSatiri('Kimya', 13, dersler: ['kimya', 'kimya_ayt']),
          DagilimSatiri('Biyoloji', 13, dersler: ['biyoloji', 'biyoloji_ayt']),
        ],
        tur: DagilimTuru.kilavuz,
        soru: 160,
        dakika: 180,
        dayanak: '2026-YKS Kılavuzu, Tablo 1B',
      ),
    ],
    not: 'Yalnız hedeflediğin puan türündeki testleri çözmen yeterlidir.',
  ),
  'lgs': const SinavMevzuat(
    kurum: 'MEB',
    url: _meb,
    dayanaklar: [SinavDayanak('Ortaöğretim Kurumları Yönetmeliği', 'm. 20', 'Merkezî sınav puanıyla liseye geçiş', url: '${_mv}18812&MevzuatTur=7&MevzuatTertip=5')],
    tablolar: [
      DagilimTablosu(
        [
          DagilimSatiri('Türkçe', 20, dersler: ['lgs_turkce']),
          DagilimSatiri('T.C. inkılap tarihi ve Atatürkçülük', 10, dersler: ['inkilap']),
          DagilimSatiri('Din kültürü ve ahlak bilgisi', 10, dersler: ['din']),
          DagilimSatiri('Yabancı dil', 10, dersler: ['u_lgs_ingilizce']),
        ],
        baslik: 'Sözel bölüm',
        soru: 50,
        dakika: 75,
      ),
      DagilimTablosu(
        [
          DagilimSatiri('Matematik', 20, dersler: ['lgs_matematik']),
          DagilimSatiri('Fen bilimleri', 20, dersler: ['fen']),
        ],
        baslik: 'Sayısal bölüm',
        soru: 40,
        dakika: 80,
      ),
    ],
  ),
  'iokbs_5': _iokbs(const ['turkce_5', 'matematik_5', 'fen_5', 'sosyal_5']),
  'iokbs_6': _iokbs(const ['turkce_6', 'matematik_6', 'fen_6', 'sosyal_6']),
  'iokbs_7': _iokbs(const ['turkce_7', 'matematik_7', 'fen_7', 'sosyal_7']),
  'iokbs_8': _iokbs(const ['lgs_turkce', 'lgs_matematik', 'fen', 'inkilap']),
  'ehliyet': const SinavMevzuat(
    kurum: 'MEB',
    url: _meb,
    dayanaklar: [
      SinavDayanak('Özel Motorlu Taşıt Sürücüleri Kursu Yönetmeliği', 'm. 28', 'Teorik e-sınav ve en az 70 puan şartı', url: '${_mv}18408&MevzuatTur=7&MevzuatTertip=5'),
      SinavDayanak('Özel Motorlu Taşıt Sürücüleri Kursu Yönetmeliği', 'm. 7', 'Ders saatleri: trafik ve çevre 16, ilk yardım 8, araç tekniği 6, trafik adabı 4', url: '${_mv}18408&MevzuatTur=7&MevzuatTertip=5'),
      SinavDayanak('2918 sayılı Karayolları Trafik Kanunu', 'm. 42', 'Sürücü belgesi sınavları', url: '${_mv}2918&MevzuatTur=1&MevzuatTertip=5'),
    ],
    tablolar: [
      DagilimTablosu(
        [
          DagilimSatiri('Trafik ve çevre', 23, dersler: ['trafik']),
          DagilimSatiri('İlk yardım', 12, dersler: ['ilkyardim']),
          DagilimSatiri('Araç tekniği (motor)', 9, dersler: ['motor']),
          DagilimSatiri('Trafik adabı', 6, dersler: ['trafik_adabi']),
        ],
        soru: 50,
        dakika: 45,
      ),
    ],
  ),
  'tus': const SinavMevzuat(
    kurum: 'ÖSYM',
    url: _osym,
    dayanaklar: [
      SinavDayanak('Tıpta ve Diş Hekimliğinde Uzmanlık Eğitimi Yönetmeliği', 'm. 12', 'TUS yılda en az iki kez yapılır; sorular ulusal çekirdek programa uygun olur', url: '${_mv}39700&MevzuatTur=7&MevzuatTertip=5'),
      _osymKanunu,
    ],
    tablolar: [
      DagilimTablosu(
        [
          DagilimSatiri('Anatomi', 13, dersler: ['tus_anatomi']),
          DagilimSatiri('Histoloji ve embriyoloji', 7, dersler: ['tus_histoloji_embriyoloji']),
          DagilimSatiri('Fizyoloji', 8, dersler: ['tus_fizyoloji']),
          DagilimSatiri('Tıbbi biyokimya', 18, dersler: ['tus_biyokimya']),
          DagilimSatiri('Tıbbi mikrobiyoloji', 18, dersler: ['tus_mikrobiyoloji']),
          DagilimSatiri('Tıbbi patoloji', 18, dersler: ['tus_patoloji']),
          DagilimSatiri('Tıbbi farmakoloji', 18, dersler: ['tus_farmakoloji']),
        ],
        baslik: 'Temel Tıp Bilimleri Testi',
        tur: DagilimTuru.kilavuz,
        soru: 100,
        dakika: 135,
        dayanak: '2026-TUS Kılavuzu, Tablo 1B',
      ),
      DagilimTablosu(
        [
          DagilimSatiri('Dâhiliye grubu', 35, konular: ['tus_ks_noroloji', 'tus_ks_psikiyatri', 'tus_ks_derma_goz', 'tus_ks_halk_sagligi'], dersler: ['tus_dahiliye']),
          DagilimSatiri('Çocuk sağlığı ve hastalıkları', 25, dersler: ['tus_pediatri']),
          DagilimSatiri('Cerrahi grubu', 30, konular: ['tus_ks_kbb_uroloji', 'tus_ks_ortopedi_ftr', 'tus_ks_cerrahi_dallar'], dersler: ['tus_cerrahi']),
          DagilimSatiri('Kadın hastalıkları ve doğum', 10, dersler: ['tus_kadin_dogum']),
        ],
        baslik: 'Klinik Tıp Bilimleri Testi',
        tur: DagilimTuru.kilavuz,
        soru: 100,
        dakika: 135,
        dayanak: '2026-TUS Kılavuzu, Tablo 1B',
      ),
    ],
    not: 'Küçük stajların soruları dâhiliye ve cerrahi gruplarının içindedir.',
  ),
  'dus': const SinavMevzuat(
    kurum: 'ÖSYM',
    url: _osym,
    dayanaklar: [
      SinavDayanak('Tıpta ve Diş Hekimliğinde Uzmanlık Eğitimi Yönetmeliği', 'm. 12', 'DUS yılda en az bir kez yapılır; sorular ulusal çekirdek programa uygun olur', url: '${_mv}39700&MevzuatTur=7&MevzuatTertip=5'),
      _osymKanunu,
    ],
    tablolar: [
      DagilimTablosu(
        [
          DagilimSatiri('Temel bilimler', 40, dersler: ['dus_temel', 'tip_temel', 'tus_anatomi', 'tus_fizyoloji', 'tus_biyokimya', 'tus_mikrobiyoloji']),
          DagilimSatiri('Klinik bilimler', 80, dersler: ['dus_klinik']),
        ],
        soru: 120,
        dakika: 150,
      ),
    ],
  ),
  'kpss_oabt': const SinavMevzuat(
    kurum: 'ÖSYM',
    url: _osym,
    dayanaklar: _agsDayanak,
    tablolar: [
      DagilimTablosu(
        [
          DagilimSatiri('Sözel yetenek', 15, dersler: ['turkce']),
          DagilimSatiri('Sayısal yetenek', 15, dersler: ['matematik']),
          DagilimSatiri('Tarih', 6, dersler: ['tarih']),
          DagilimSatiri('Türkiye coğrafyası', 6, dersler: ['cografya']),
          DagilimSatiri('Eğitimin temelleri ve Türk millî eğitim sistemi', 30, dersler: ['egitim_bilimleri']),
          DagilimSatiri('Mevzuat', 8, dersler: ['meb_mevzuat']),
        ],
        tur: DagilimTuru.kilavuz,
        soru: 80,
        dakika: 110,
        dayanak: '2026-MEB-AGS Kılavuzu, Tablo-1',
      ),
    ],
  ),
  'oabt_turkce': _oabt(const [
    DagilimSatiri('Anlama ve anlatma teknikleri', 32, konular: ['aet_beceri', 'aet_yaklasim', 'sozcukte_anlam', 'cumlede_anlam', 'paragraf', 'tdil_metin_dilbilimi', 'tdil_anlatim_turleri']),
    DagilimSatiri('Dil bilgisi ve dil bilimi', 24, konular: ['tdil_ses', 'tdil_bicim', 'tdil_sozdizimi', 'tdil_dilbilim_tarih']),
    DagilimSatiri('Çocuk edebiyatı', 6, dersler: ['cocuk_edebiyati']),
    DagilimSatiri('Türk halk edebiyatı', 10, konular: ['oedb_halk_destan', 'oedb_halk_asik_tekke', 'ayt_edb_halk']),
    DagilimSatiri('Eski Türk edebiyatı', 10, konular: ['oedb_divan_sekil', 'oedb_divan_sair_eser', 'edb_divan']),
    DagilimSatiri('Yeni Türk edebiyatı', 10, konular: ['edb_tanzimat_servet', 'edb_milli_edebiyat', 'edb_cumhuriyet', 'ayt_edb_cumhuriyet_siir', 'ayt_edb_cumhuriyet_nesir']),
    DagilimSatiri('Edebiyat bilgi ve kuramları', 8, konular: ['oedb_kuram', 'edb_turler', 'ayt_edb_soz_sanatlari']),
  ], 70),
  'oabt_ilk_matematik': _oabt(const [
    DagilimSatiri('Analiz', 36, konular: ['imat_dizi_seri', 'imat_limit_turev', 'imat_integral', 'imat_cok_degiskenli', 'imat_analiz', 'imat_diferansiyel']),
    DagilimSatiri('Cebir', 24, konular: ['imat_temel_mat', 'imat_sayilar_teorisi', 'imat_lineer_cebir', 'imat_soyut_cebir']),
    DagilimSatiri('Geometri', 24, konular: ['imat_geometri', 'imat_sentetik']),
    DagilimSatiri('Uygulamalı matematik', 16, konular: ['imat_olasilik_istatistik']),
  ], 90),
  'oabt_lise_matematik': _oabt(const [
    DagilimSatiri('Analiz', 36, konular: ['imat_dizi_seri', 'imat_limit_turev', 'imat_integral', 'imat_cok_degiskenli', 'imat_analiz', 'imat_diferansiyel']),
    DagilimSatiri('Cebir', 24, konular: ['imat_temel_mat', 'imat_sayilar_teorisi', 'imat_lineer_cebir', 'imat_soyut_cebir']),
    DagilimSatiri('Geometri', 20, konular: ['imat_geometri', 'imat_sentetik']),
    DagilimSatiri('Uygulamalı matematik', 20, konular: ['imat_olasilik_istatistik']),
  ], 90),
  'oabt_fen': _oabt(const [
    DagilimSatiri('Fizik', 32, dersler: ['fizik', 'fizik_ayt', 'fizik_oabt']),
    DagilimSatiri('Kimya', 30, dersler: ['kimya', 'kimya_ayt', 'kimya_oabt']),
    DagilimSatiri('Biyoloji', 26, dersler: ['biyoloji', 'biyoloji_ayt', 'biyoloji_oabt']),
    DagilimSatiri('Jeoloji (yer bilimi)', 4, konular: ['oyer_yerbilim']),
    DagilimSatiri('Astronomi', 4, konular: ['oyer_astronomi']),
    DagilimSatiri('Çevre bilimi', 4, konular: ['biy_ekoloji']),
  ], 90),
  'oabt_sosyal': _oabt(const [
    DagilimSatiri('Tarih', 44, dersler: ['tarih', 'tarih_ayt', 'tarih_oabt', 'inkilap']),
    DagilimSatiri('Coğrafya', 24, dersler: ['cografya', 'cografya_ayt', 'cografya_oabt']),
    DagilimSatiri('Siyaset bilimi', 16, konular: ['sbil_insan_haklari'], dersler: ['vatandaslik']),
    DagilimSatiri('Diğer sosyal bilim alanları', 16, konular: ['sbil_temel']),
  ], 70),
  'oabt_edebiyat': _oabt(const [
    DagilimSatiri('Eski ve yeni Türk dili', 30, konular: ['oedb_eski_turk_dili_1', 'oedb_eski_turk_dili_2', 'oedb_osmanlica', 'oedb_cagdas'], dersler: ['turk_dili']),
    DagilimSatiri('Türk halk edebiyatı', 20, konular: ['oedb_halk_destan', 'oedb_halk_asik_tekke', 'edb_islamiyet_oncesi_halk', 'ayt_edb_halk']),
    DagilimSatiri('Eski Türk edebiyatı', 20, konular: ['oedb_divan_sekil', 'oedb_divan_sair_eser', 'edb_divan']),
    DagilimSatiri('Yeni Türk edebiyatı', 30, konular: ['edb_tanzimat_servet', 'edb_milli_edebiyat', 'edb_cumhuriyet', 'ayt_edb_cumhuriyet_siir', 'ayt_edb_cumhuriyet_nesir', 'oedb_kuram']),
  ], 70),
  'oabt_tarih': _oabt(const [
    DagilimSatiri('Tarih metodolojisi', 8, konular: ['otar_ilk_cag', 'ilk_cag']),
    DagilimSatiri('Osmanlı Türkçesi', 6, konular: ['oedb_osmanlica']),
    DagilimSatiri('Eski Çağ tarihi', 4, konular: ['otar_ilk_cag', 'ilk_cag']),
    DagilimSatiri('İlk Türk devletleri tarihi', 10, konular: ['islamiyet_oncesi', 'ilk_turk_islam', 'turkiye_selcuklu']),
    DagilimSatiri('Orta Çağ İslam tarihi', 14, konular: ['islam_tarihi']),
    DagilimSatiri('Osmanlı tarihi', 18, konular: ['osmanli_kurulus', 'osmanli_yukselme', 'osmanli_medeniyet', 'osmanli_17_18', 'osmanli_19', 'yuzyil_20_basi']),
    DagilimSatiri('Türkiye Cumhuriyeti tarihi', 16, konular: _aiit),
    DagilimSatiri('Orta Çağdan 20. yüzyıla dünya tarihi', 14, konular: ['tar_orta_cag_dunya', 'otar_ortacag_avrupa', 'otar_avrupa_yeni', 'ayt_tar_sermaye_emek']),
    DagilimSatiri('20. yüzyıl Türk ve dünya tarihi', 10, konular: ['cagdas_tarih', 'otar_cagdas', 'ayt_tar_ikinci_dunya', 'ayt_tar_soguk_savas', 'ayt_tar_kuresellesme']),
  ], 70),
  'oabt_cografya': _oabt(const [
    DagilimSatiri('Fiziki coğrafya', 40, konular: ['ocog_harita', 'ocog_klimatoloji', 'ocog_jeomorfoloji', 'ocog_hidro_bio', 'yer_sekilleri', 'iklim_bitki', 'su_toprak', 'dogal_sistemler']),
    DagilimSatiri('Beşerî ve ekonomik coğrafya', 40, konular: ['ocog_beseri', 'ocog_ekonomik', 'nufus_yerlesme', 'tarim_hayvancilik', 'maden_enerji_sanayi', 'cog_ulasim_ticaret_turizm']),
    DagilimSatiri('Kıtalar ve ülkeler coğrafyası', 20, konular: ['ocog_kitalar']),
  ], 70),
  'oabt_fizik': _oabt(const [
    DagilimSatiri('Mekanik', 30, konular: ['ofiz_mekanik', 'ofiz_enerji_momentum', 'ofiz_donme_shm', 'ofiz_akiskanlar_analitik']),
    DagilimSatiri('Elektrik ve manyetizma', 24, konular: ['ofiz_elektrostatik', 'ofiz_manyetizma']),
    DagilimSatiri('Maddenin mekanik ve ısıl özellikleri', 10, konular: ['ofiz_termodinamik']),
    DagilimSatiri('Dalgalar ve optik', 16, konular: ['ofiz_dalgalar', 'ofiz_optik']),
    DagilimSatiri('Modern fizik', 20, konular: ['ofiz_kuantum', 'ofiz_atom_cekirdek']),
  ], 90),
  'oabt_kimya': _oabt(const [
    DagilimSatiri('Temel kimya', 32, konular: ['okim_atom_bag', 'kim_atom_periyodik', 'kim_baglar', 'kim_madde_halleri', 'kim_karisimlar', 'kim_tepkimeler_mol']),
    DagilimSatiri('Analitik kimya', 20, konular: ['okim_analitik_denge', 'okim_analiz_yontem']),
    DagilimSatiri('Anorganik kimya', 16, konular: ['okim_anorganik']),
    DagilimSatiri('Organik kimya', 20, konular: ['okim_organik_yapi', 'okim_organik_tepkime']),
    DagilimSatiri('Fizikokimya', 12, konular: ['okim_termodinamik', 'okim_elektrokimya', 'ayt_kim_hiz']),
  ], 90),
  'oabt_biyoloji': _oabt(const [
    DagilimSatiri('Hücre ve metabolizma', 20, konular: ['biy_hucre', 'biy_enerji', 'biy_canlilarin_ortak']),
    DagilimSatiri('Bitki biyolojisi', 12, konular: ['obiy_bitki', 'ayt_biy_bitki']),
    DagilimSatiri(
      'İnsan ve hayvan biyolojisi',
      28,
      konular: ['obiy_fizyoloji_1', 'obiy_fizyoloji_2', 'ayt_biy_sinir', 'ayt_biy_endokrin_duyu', 'ayt_biy_destek_sindirim', 'ayt_biy_dolasim_solunum', 'ayt_biy_uriner_ureme'],
    ),
    DagilimSatiri('Ekoloji', 12, konular: ['biy_ekoloji']),
    DagilimSatiri('Canlıların sınıflandırılması', 8, konular: ['obiy_sistematik', 'biy_siniflandirma']),
    DagilimSatiri('Genetik', 20, konular: ['obiy_genetik', 'obiy_evrim', 'biy_bolunme_kalitim', 'biy_genden_proteine']),
  ], 70),
  'oabt_rehberlik': _oabt(const [
    DagilimSatiri('Temel psikolojik kavramlar', 16, konular: ['reh_sosyal_psikoloji', 'reh_kisilik']),
    DagilimSatiri('Psikolojik danışma kuram, ilke ve teknikleri', 20, konular: ['reh_kuramlar', 'reh_kuramlar_1', 'reh_kuramlar_2', 'reh_teknik_beceri']),
    DagilimSatiri('Davranış ve uyum problemleri', 12, konular: ['reh_psikopatoloji']),
    DagilimSatiri('Bireyi tanıma teknikleri', 14, konular: ['reh_bireyi_tanima']),
    DagilimSatiri('Bireyle ve grupla psikolojik danışma', 14, konular: ['reh_grup', 'reh_teknik_beceri']),
    DagilimSatiri('Mesleki rehberlik ve kariyer danışmanlığı', 12, konular: ['reh_kariyer']),
    DagilimSatiri('Araştırma ve program geliştirme', 8, konular: ['reh_arastirma', 'reh_okul_program']),
    DagilimSatiri('Meslek etiği ve yasal konular', 4, konular: ['reh_etik_kriz', 'reh_psikopatoloji_etik']),
  ], 70),
  'oabt_sinif': _oabt(const [
    DagilimSatiri('Temel matematik', 6, konular: ['sab_mat_sayilar']),
    DagilimSatiri('Temel fen bilimleri', 10, konular: ['sab_fen_dunya_evren']),
    DagilimSatiri('Türk dili', 6, konular: ['ses_bilgisi', 'sozcuk_turleri', 'cumle_ogeleri', 'yazim_noktalama']),
    DagilimSatiri('Türk tarihi ve kültürü', 4, konular: ['islamiyet_oncesi', 'osmanli_medeniyet', 'ataturk_inkilaplari']),
    DagilimSatiri('Türkiye coğrafyası ve jeopolitiği', 4, konular: ['turkiye_konum', 'yer_sekilleri']),
    DagilimSatiri('Çocuk edebiyatı', 4, konular: ['sab_cocuk_edebiyati']),
    DagilimSatiri('Alan eğitimi (derslerin öğretimi)', 66, dersler: ['sinif_ogretmenligi']),
  ], 70),
  'oabt_okul_oncesi': _oabt(const [
    DagilimSatiri('Erken çocukluk eğitimine giriş', 8, konular: ['oo_yaklasimlar']),
    DagilimSatiri('Çocuk sağlığı ve ilk yardım', 4, konular: ['oo_saglik_beslenme', 'oo_ozel_durumlar']),
    DagilimSatiri('Erken çocukluk döneminde gelişim', 12, konular: ['oo_gelisim', 'oo_gelisim_motor_bilissel', 'oo_gelisim_dil_sosyal']),
    DagilimSatiri('Çocuk ruh sağlığı', 8, konular: ['oo_ozel_durumlar']),
    DagilimSatiri('Erken çocukluk dönemi edebiyatı', 6, konular: ['sab_cocuk_edebiyati']),
    DagilimSatiri('Program, yöntem ve yaklaşımlar', 12, konular: ['oo_program', 'oo_yaklasimlar']),
    DagilimSatiri('Anne baba eğitimi', 6, konular: ['oo_degerlendirme_aile']),
    DagilimSatiri('Çocuk hakları', 4, konular: ['oo_ozel_durumlar']),
    DagilimSatiri('Alan eğitimi (fen, matematik, sanat, müzik, oyun, drama)', 40, konular: ['oo_etkinlikler']),
  ], 70),
  'oabt_beden': _oabt(const [
    DagilimSatiri('Beden eğitimi ve sporun temelleri', 16, konular: ['bes_spor_bilimleri']),
    DagilimSatiri('İnsan anatomisi ve kinesiyoloji', 8, konular: ['bes_anatomi', 'bes_biyomekanik', 'bes_anatomi_fizyoloji']),
    DagilimSatiri('Sağlık bilgisi ve ilk yardım', 6, konular: ['bes_spor_bilimleri']),
    DagilimSatiri('Egzersiz fizyolojisi', 8, konular: ['bes_fizyoloji']),
    DagilimSatiri('Antrenman bilgisi', 6, konular: ['bes_antrenman']),
    DagilimSatiri('Fiziksel uygunluk', 6, konular: ['bes_antrenman']),
    DagilimSatiri('Egzersiz ve beslenme', 4, konular: ['bes_spor_bilimleri', 'bes_fizyoloji']),
    DagilimSatiri('Engelliler için beden eğitimi ve spor', 4, konular: ['bes_ogretim']),
    DagilimSatiri('Psikomotor gelişim', 6, konular: ['bes_motor_ogrenme']),
    DagilimSatiri('Beden eğitimi ve spor yönetimi', 4, konular: ['bes_spor_bilimleri']),
    DagilimSatiri('Beceri öğrenimi', 6, konular: ['bes_motor_ogrenme']),
    DagilimSatiri('Atletizm', 4, konular: ['bes_ogretim']),
    DagilimSatiri('Takım sporları', 10, konular: ['bes_ogretim']),
    DagilimSatiri('Ritim eğitimi, dans ve halk oyunları', 4, konular: ['bes_ogretim']),
    DagilimSatiri('Jimnastik', 4, konular: ['bes_ogretim']),
    DagilimSatiri('Eğitsel oyunlar', 4, konular: ['bes_ogretim']),
  ], 70),
  'oabt_ozel_egitim': _oabt(const [
    DagilimSatiri('Zihin yetersizliği ve otizm spektrum bozukluğu', 10, konular: ['oze_zihin_otizm']),
    DagilimSatiri('Öğrenme güçlüğü ve özel yetenek', 6, konular: ['oze_og_ozel_yetenek']),
    DagilimSatiri('İşitme ve görme yetersizliği', 10, konular: ['oze_duyusal_bedensel']),
    DagilimSatiri('Erken çocuklukta özel eğitim', 4, konular: ['oze_temel', 'oze_gruplar']),
    DagilimSatiri('Uygulamalı davranış analizi', 8, konular: ['oze_uygulamali_davranis']),
    DagilimSatiri('Bireyselleştirilmiş eğitim programları', 6, konular: ['oze_bep_degerlendirme']),
    DagilimSatiri('Özel eğitimde değerlendirme', 6, konular: ['oze_bep_degerlendirme']),
    DagilimSatiri('Dil ve iletişim becerilerinin desteklenmesi', 4, konular: ['oze_ogretim_yontemleri']),
    DagilimSatiri('Özel eğitim politikaları ve yasal düzenlemeler', 6, konular: ['oze_temel', 'oze_kaynastirma_aile']),
    DagilimSatiri('Maarif Modeli özel eğitim programları', 4, konular: ['oze_ogretim_yontemleri']),
    DagilimSatiri('Okuma yazma, Türkçe, matematik, fen ve sosyal bilgiler öğretimi', 16, konular: ['oze_akademik_ogretim']),
    DagilimSatiri('Sanat, spor, oyun, müzik, sosyal uyum ve aile eğitimi', 20, konular: ['oze_sanat_oyun_aile', 'oze_kaynastirma_aile']),
  ], 70),
  'oabt_din': _oabt(const [
    DagilimSatiri('Ortak: Kur\'an-ı Kerim ve tecvid', 8, konular: ['isl_kuran_ilimleri', 'isl_kuran_tefsir']),
    DagilimSatiri('Ortak: fıkıh', 4, konular: ['isl_fikih']),
    DagilimSatiri('Ortak: akaid', 2, konular: ['isl_kelam_akaid']),
    DagilimSatiri('Ortak: siyer', 6, konular: ['isl_tarih_kultur']),
    DagilimSatiri('Temel İslam: tefsir', 10, konular: ['isl_kuran_tefsir', 'isl_tefsir_tarihi']),
    DagilimSatiri('Temel İslam: hadis', 10, konular: ['isl_hadis']),
    DagilimSatiri('Temel İslam: fıkıh', 10, konular: ['isl_fikih_usulu', 'isl_fikih_furu']),
    DagilimSatiri('Temel İslam: kelam', 10, konular: ['isl_kelam_akaid']),
    DagilimSatiri('İslam mezhepleri ve akımları', 6, konular: ['isl_kelam_akaid', 'isl_tasavvuf_ahlak']),
    DagilimSatiri('İslam tarihi, kültür ve medeniyeti', 10, konular: ['isl_tarih_kultur']),
    DagilimSatiri('İslam felsefesi', 4, konular: ['isl_dinler_felsefe']),
    DagilimSatiri('Din felsefesi', 4, konular: ['isl_felsefe_din_bilimleri']),
    DagilimSatiri('Din sosyolojisi', 4, konular: ['isl_felsefe_din_bilimleri']),
    DagilimSatiri('Din psikolojisi', 4, konular: ['isl_felsefe_din_bilimleri']),
    DagilimSatiri('Din eğitimi', 4, dersler: ['ae_din']),
    DagilimSatiri('Dinler tarihi', 4, konular: ['isl_dinler_felsefe']),
  ], 70),
  'oabt_imam_hatip': _oabt(const [
    DagilimSatiri('Ortak: Kur\'an-ı Kerim ve tecvid', 8, konular: ['isl_kuran_ilimleri', 'isl_kuran_tefsir']),
    DagilimSatiri('Ortak: fıkıh', 4, konular: ['isl_fikih']),
    DagilimSatiri('Ortak: akaid', 2, konular: ['isl_kelam_akaid']),
    DagilimSatiri('Ortak: siyer', 6, konular: ['isl_tarih_kultur']),
    DagilimSatiri('Temel İslam: tefsir', 10, konular: ['isl_kuran_tefsir', 'isl_tefsir_tarihi']),
    DagilimSatiri('Temel İslam: hadis', 10, konular: ['isl_hadis']),
    DagilimSatiri('Temel İslam: fıkıh', 10, konular: ['isl_fikih_usulu', 'isl_fikih_furu']),
    DagilimSatiri('Temel İslam: kelam', 10, konular: ['isl_kelam_akaid']),
    DagilimSatiri('İslam mezhepleri ve akımları', 6, konular: ['isl_kelam_akaid', 'isl_tasavvuf_ahlak']),
    DagilimSatiri('İslam tarihi, kültür ve medeniyeti', 10, konular: ['isl_tarih_kultur']),
    DagilimSatiri('İslam felsefesi', 4, konular: ['isl_dinler_felsefe']),
    DagilimSatiri('Din felsefesi', 4, konular: ['isl_felsefe_din_bilimleri']),
    DagilimSatiri('Din sosyolojisi', 4, konular: ['isl_felsefe_din_bilimleri']),
    DagilimSatiri('Din psikolojisi', 4, konular: ['isl_felsefe_din_bilimleri']),
    DagilimSatiri('Din eğitimi', 4, dersler: ['ae_din']),
    DagilimSatiri('Dinler tarihi', 4, konular: ['isl_dinler_felsefe']),
  ], 70),
  'oabt_ingilizce': _oabtYok(const ['grammar', 'vocabulary', 'reading'], const ['ingilizce_alan']),
  'oabt_almanca': _oabtYok(const ['almanca', 'ceviri_almanca'], const ['ae_almanca']),
  'oabt_arapca': _oabtYok(const ['arapca', 'ceviri_arapca'], const ['ae_arapca']),
  for (final (id, ders) in const [('oabt_bilisim', 'bilisim'), ('oabt_muzik', 'muzik'), ('oabt_gorsel', 'gorsel_sanatlar'), ('oabt_felsefe', 'felsefe')]) id: _oabtYok([ders], [ders]),
};

const _kolluk = <String, SinavMevzuat>{
  'guv_polis_akademisi': SinavMevzuat(
    kurum: 'Polis Akademisi',
    url: 'https://www.pa.edu.tr',
    dayanaklar: [
      SinavDayanak('PAEM Giriş Yönetmeliği', 'm. 16', 'Emniyet mensubu adayların yazılı sınavı', kutuphane: 'km_pa_amirler'),
      SinavDayanak('PAEM Giriş Yönetmeliği', 'm. 14', 'Dışarıdan başvuran adayların fiziki yeterlilik ve mülakatı', kutuphane: 'km_pa_amirler'),
      SinavDayanak('PAEM Giriş Yönetmeliği', 'm. 19', 'Mülakatın puanlanması', kutuphane: 'km_pa_amirler'),
    ],
    tablolar: [
      DagilimTablosu(
        [
          DagilimSatiri('Genel kültür ve analitik düşünme', 30, dersler: ['genel_kultur', 'turkce', 'matematik'], konular: ['kol_genel_kultur']),
          DagilimSatiri('Polis meslek mevzuatı', 10, dersler: ['kolluk', 'kmev_teskilat', 'kmev_yonetmelik']),
          DagilimSatiri('Ceza muhakemesi hukuku', 10, konular: ['km_cmk']),
          DagilimSatiri('Ceza hukuku', 10, konular: ['km_tck']),
          DagilimSatiri('Anayasa hukuku', 10, dersler: ['vatandaslik']),
          DagilimSatiri('İdare hukuku', 10, konular: ['idare', 'km_dmk', 'km_il_idaresi']),
          DagilimSatiri('Atatürk ilkeleri ve inkılap tarihi', 10, konular: _aiit),
          DagilimSatiri('İnsan hakları', 10, konular: _insanHaklari),
        ],
        baslik: 'Emniyet mensubu adayların yazılı sınavı',
        tur: DagilimTuru.mevzuat,
        birim: Birim.yuzde,
        soru: 100,
        dayanak: 'PAEM Giriş Yönetmeliği m. 16',
      ),
      DagilimTablosu([_fiziki, _mulakat], baslik: 'Dışarıdan başvuran adaylar', tur: DagilimTuru.mevzuat, dayanak: 'PAEM Giriş Yönetmeliği m. 14'),
    ],
    not: 'Yazılı sınavda geçme notu 70. Mülakatta beş ölçütün her biri 20 puandır.',
  ),
  'guv_polis_okullari': SinavMevzuat(
    kurum: 'Polis Akademisi',
    url: 'https://www.pa.edu.tr',
    dayanaklar: [
      SinavDayanak('Polis Aday Memur Sınav Yönetmeliği', 'm. 8', 'Eğitim sonundaki sözlü sınavın puanları', kutuphane: 'km_polis_sinav'),
      SinavDayanak('4652 sayılı Polis Yüksek Öğretim Kanunu', '', 'Polis meslek eğitimi ve öğrenci alımı', kutuphane: 'km_polis_akademisi'),
    ],
    tablolar: [
      DagilimTablosu([
        DagilimSatiri('Ön koşul: KPSS ya da YKS puanı', null, dersler: ['turkce', 'matematik', 'tarih', 'cografya', 'vatandaslik']),
        _fiziki,
        _mulakat,
      ], baslik: 'Giriş aşamaları'),
      DagilimTablosu(
        [
          DagilimSatiri('Mesleki bilgi düzeyi', 40, dersler: _kollukMevzuatDersleri),
          DagilimSatiri('Kavrama, özetleme, ifade ve muhakeme', 20, konular: ['mul_iletisim']),
          DagilimSatiri('Özgüven, ikna ve inandırıcılık', 20, konular: ['mul_iletisim', 'mul_senaryo']),
          DagilimSatiri('Temsil kabiliyeti ve mesleğe uygunluk', 20, konular: ['mul_senaryo']),
        ],
        baslik: 'Eğitim sonundaki sözlü sınav',
        tur: DagilimTuru.mevzuat,
        birim: Birim.puan,
        dayanak: 'Polis Aday Memur Sınav Yönetmeliği m. 8',
      ),
      DagilimTablosu(
        [
          DagilimSatiri('Türkçe', 36, dersler: ['turkce']),
          DagilimSatiri('Matematik', 36, dersler: ['matematik']),
          DagilimSatiri('Atatürk ilkeleri ve inkılap tarihi', 12, konular: _aiit),
          DagilimSatiri('Türkiye ve dünya coğrafyası', 12, dersler: ['cografya']),
          DagilimSatiri('Temel yurttaşlık bilgisi', 12, dersler: ['vatandaslik']),
          DagilimSatiri('Güncel ve kültürel konular', 12, dersler: ['genel_kultur'], konular: ['kol_genel_kultur']),
        ],
        baslik: 'Polis meslek yüksekokulu (2011-2013 sınav düzeni)',
        soru: 120,
        dakika: 120,
      ),
    ],
    not: 'Girişte ayrı bir yazılı bilgi sınavı yoktur; taban puan her alım ilanında açıklanır.',
  ),
  'guv_komiser_terfi': SinavMevzuat(
    kurum: 'Emniyet Genel Müdürlüğü',
    url: 'https://www.egm.gov.tr',
    dayanaklar: [
      SinavDayanak('Rütbe Terfi Yönetmeliği', 'm. 27', 'Yazılı sınavın konuları ve ağırlıkları', kutuphane: 'km_emniyet_rutbe'),
      SinavDayanak('Rütbe Terfi Yönetmeliği', 'm. 28', 'Sözlü sınav', kutuphane: 'km_emniyet_rutbe'),
      SinavDayanak('Başpolis Memurluğu Yönetmeliği', 'm. 13', 'Başpolis ve kıdemli başpolis sınavının ağırlıkları', kutuphane: 'ek_baspolis'),
    ],
    tablolar: [
      DagilimTablosu(
        [
          DagilimSatiri('Polis meslek mevzuatı', 40, dersler: _kollukMevzuatDersleri),
          DagilimSatiri('Ceza hukuku ve ceza muhakemesi', 10, konular: ['km_tck', 'km_cmk']),
          DagilimSatiri('Anayasa hukuku', 10, dersler: ['vatandaslik']),
          DagilimSatiri('İdare hukuku ve idari yargı', 10, konular: ['idare', 'km_dmk', 'huk_iyuk']),
          DagilimSatiri('Atatürk ilkeleri ve inkılap tarihi', 10, konular: _aiit),
          DagilimSatiri('İnsan hakları', 10, konular: _insanHaklari),
          DagilimSatiri('Genel kültür', 10, konular: ['kol_genel_kultur'], dersler: ['genel_kultur']),
        ],
        baslik: 'Rütbe terfi yazılı sınavı',
        tur: DagilimTuru.mevzuat,
        birim: Birim.yuzde,
        dayanak: 'Rütbe Terfi Yönetmeliği m. 27',
      ),
      DagilimTablosu(
        [
          DagilimSatiri('Polisi ilgilendiren mevzuat ve uygulamaları', 70, dersler: [..._kollukMevzuatDersleri, 'kmev_ceza']),
          DagilimSatiri('Genel yetenek ve genel kültür', 20, dersler: ['turkce', 'genel_kultur']),
          DagilimSatiri('Atatürk ilkeleri ve inkılap tarihi', 10, konular: _aiit),
        ],
        baslik: 'Başpolis ve kıdemli başpolis sınavı',
        tur: DagilimTuru.mevzuat,
        birim: Birim.yuzde,
        dayanak: 'Başpolis Memurluğu Yönetmeliği m. 13',
      ),
    ],
  ),
  'guv_ozel_harekat': SinavMevzuat(
    kurum: 'Emniyet Genel Müdürlüğü',
    url: 'https://www.egm.gov.tr',
    dayanaklar: [SinavDayanak('Branş Yönetmeliği', 'm. 9', 'Branşa geçişte yazılı, sözlü ya da elektronik sınav yapılabilmesi', kutuphane: 'ek_brans')],
    tablolar: [
      DagilimTablosu([
        _fiziki,
        _mulakat,
        DagilimSatiri('Meslek bilgisi', null, dersler: ['kolluk', 'kmev_teskilat']),
      ], baslik: 'Çalışılacak bölümler'),
    ],
    not: 'Mevzuatta konu bazında soru sayısı yok; ölçütler alım duyurusunda açıklanır.',
  ),
  'guv_bekci': SinavMevzuat(
    kurum: 'Emniyet Genel Müdürlüğü',
    url: 'https://www.egm.gov.tr',
    dayanaklar: [SinavDayanak('7245 sayılı Çarşı ve Mahalle Bekçileri Kanunu', '', 'Bekçilerin görevi ve mesleğe alınması', kutuphane: 'km_bekci')],
    tablolar: [
      DagilimTablosu([
        _fiziki,
        _mulakat,
        DagilimSatiri('Bekçilik mevzuatı', null, konular: ['km_bekci', 'km_bekci_yonetmelik', 'km_pvsk']),
      ], baslik: 'Çalışılacak bölümler'),
    ],
    not: 'Mevzuatta konu bazında soru sayısı yok; aşamalar alım ilanında açıklanır.',
  ),
  'guv_jsga': SinavMevzuat(
    kurum: 'Jandarma ve Sahil Güvenlik Akademisi',
    url: 'https://www.jsga.edu.tr',
    dayanaklar: [SinavDayanak('JSGA Temin Yönetmeliği', 'm. 12', 'Fiziki yeterlilik ve mülakat', kutuphane: 'ek_jsga_temin')],
    tablolar: [
      DagilimTablosu(
        [
          DagilimSatiri('Ön koşul: YKS puanı', null, dersler: ['turkce', 'matematik', 'tarih', 'cografya']),
          _fiziki,
          _mulakat,
        ],
        baslik: 'Giriş aşamaları',
        tur: DagilimTuru.mevzuat,
        dayanak: 'JSGA Temin Yönetmeliği m. 12',
      ),
    ],
    not: 'Akademi ayrı bir yazılı bilgi sınavı yapmaz; taban puan alım ilanında açıklanır.',
  ),
  'guv_jandarma_astsubay': SinavMevzuat(
    kurum: 'Jandarma ve Sahil Güvenlik Akademisi',
    url: 'https://www.jsga.edu.tr',
    dayanaklar: [
      SinavDayanak('JSGA Eğitim Merkezi Temin Yönetmeliği', 'm. 32', 'Astsubaylığa geçen uzman jandarma ve uzman erbaşların genel yetenek sınavı', kutuphane: 'ek_jsga_em_temin'),
      SinavDayanak('JSGA Eğitim Merkezi Temin Yönetmeliği', 'm. 34', 'Girişin fiziki yeterlilik ve mülakat aşamaları', kutuphane: 'ek_jsga_em_temin'),
      SinavDayanak('JSGA Yeterlilik Sınavı Yönetmeliği', 'm. 7', 'Görevdeki personelin sözlü, atış ve spor sınavı', kutuphane: 'ek_jsga_yeterlilik'),
    ],
    tablolar: [
      DagilimTablosu([
        DagilimSatiri('Genel yetenek ve genel kültür', null, dersler: ['turkce', 'matematik', 'tarih', 'cografya', 'vatandaslik']),
        DagilimSatiri('Jandarma mevzuatı', null, konular: ['km_jandarma', 'km_jandarma_yonetmelik', 'km_sahil_guvenlik']),
        _fiziki,
        _mulakat,
      ], baslik: 'Çalışılacak bölümler'),
    ],
    not: 'Mevzuatta konu bazında soru sayısı yok; sınavın biçimi alım ilanında açıklanır.',
  ),
  'guv_msu': SinavMevzuat(
    kurum: 'ÖSYM ve Millî Savunma Üniversitesi',
    url: 'https://www.msu.edu.tr',
    dayanaklar: [SinavDayanak('MSÜ Harp Okulları Yönetmeliği', '', 'Harp okullarına öğrenci alımı', kutuphane: 'km_msu_harp_yon')],
    tablolar: [
      _msuTablo,
      DagilimTablosu([_fiziki, _mulakat], baslik: 'İkinci aşama'),
    ],
  ),
  'guv_amyo': SinavMevzuat(
    kurum: 'ÖSYM ve Millî Savunma Üniversitesi',
    url: 'https://www.msu.edu.tr',
    dayanaklar: [SinavDayanak('MSÜ Astsubay Meslek Yüksekokulları Yönetmeliği', '', 'Astsubay okullarına öğrenci alımı', kutuphane: 'ek_amyo_yon')],
    tablolar: [
      _msuTablo,
      DagilimTablosu([_fiziki, _mulakat], baslik: 'İkinci aşama'),
    ],
  ),
  'guv_uzman_cavus': SinavMevzuat(
    kurum: 'Millî Savunma Bakanlığı',
    url: 'https://personeltemin.msb.gov.tr',
    dayanaklar: [
      SinavDayanak('Uzman Erbaş Yönetmeliği', '', 'Uzman erbaş alımı ve seçme aşamaları', kutuphane: 'ek_uzman_erbas_yon'),
      SinavDayanak('6191 sayılı Sözleşmeli Er Kanunu', '', 'Sözleşmeli er alımı', kutuphane: 'km_sozlesmeli_er'),
    ],
    tablolar: [
      DagilimTablosu([
        _fiziki,
        _mulakat,
        DagilimSatiri('Askerlik bilgisi', null, dersler: ['askeri'], konular: ['km_uzman_erbas', 'km_sozlesmeli_er']),
      ], baslik: 'Çalışılacak bölümler'),
    ],
    not: 'Mevzuatta konu bazında soru sayısı yok; aşamalar temin ilanında açıklanır.',
  ),
  'guv_tsk_terfi': SinavMevzuat(
    kurum: 'Millî Savunma Bakanlığı',
    url: 'https://www.msb.gov.tr',
    dayanaklar: [SinavDayanak('926 sayılı TSK Personel Kanunu', '', 'Terfi ve kurs esasları', kutuphane: 'km_tsk_personel')],
    tablolar: [
      DagilimTablosu([
        DagilimSatiri('Askerî mevzuat ve bilgi', null, dersler: ['askeri', 'kmev_askeri']),
        DagilimSatiri('Atatürk ilkeleri ve inkılap tarihi', null, dersler: ['inkilap']),
        DagilimSatiri('Yabancı dil', null, dersler: ['grammar', 'vocabulary', 'reading']),
      ], baslik: 'Çalışılacak bölümler'),
    ],
    not: 'Sınav konuları ve soru sayısı kuvvet komutanlığının iç duyurusunda belirtilir.',
  ),
  'guv_korucu': SinavMevzuat(
    kurum: 'İçişleri Bakanlığı',
    url: 'https://www.icisleri.gov.tr',
    dayanaklar: [SinavDayanak('442 sayılı Köy Kanunu', 'm. 74', 'Güvenlik korucularının görevlendirilmesi', kutuphane: 'km_koy_kanunu')],
    tablolar: [
      DagilimTablosu([
        _fiziki,
        _mulakat,
        DagilimSatiri('Köy Kanunu ve görev bilgisi', null, konular: ['km_koy_kanunu', 'ask_arazi']),
      ], baslik: 'Çalışılacak bölümler'),
    ],
    not: 'Yazılı sınav konusu mevzuatta sayılmaz; koşullar valilik duyurusunda açıklanır.',
  ),
  'guv_gumruk': SinavMevzuat(
    kurum: 'Ticaret Bakanlığı',
    url: 'https://www.ticaret.gov.tr',
    dayanaklar: [
      SinavDayanak(_kpssYon, 'm. 6', 'Ön koşul olan KPSS puanı', url: _kpssUrl),
      SinavDayanak('5607 sayılı Kaçakçılıkla Mücadele Kanunu', '', 'Görevin temel mevzuatı', kutuphane: 'km_kacakcilik'),
    ],
    tablolar: [
      DagilimTablosu(_gyGk, baslik: 'Ön koşul: KPSS genel yetenek ve genel kültür', tur: DagilimTuru.kilavuz, soru: 120, dakika: 130, dayanak: '2026-KPSS Kılavuzu, Tablo-1'),
      DagilimTablosu([
        _fiziki,
        _mulakat,
        DagilimSatiri('Gümrük ve kaçakçılık mevzuatı', null, konular: ['km_kacakcilik', 'km_pasaport']),
      ], baslik: 'Kurumun yaptığı aşama'),
    ],
  ),
  'guv_infaz': SinavMevzuat(
    kurum: 'Adalet Bakanlığı',
    url: 'https://cte.adalet.gov.tr',
    dayanaklar: [
      SinavDayanak('Adalet Bakanlığı Memur Sınav, Atama ve Nakil Yönetmeliği', 'm. 9', 'Merkezî sınavda en az 70 puan, ardından sözlü sınav', url: '${_mv}5015&MevzuatTur=7&MevzuatTertip=5'),
      SinavDayanak(_kpssYon, 'm. 6', 'Merkezî sınavın konuları kılavuza bırakılır', url: _kpssUrl),
    ],
    tablolar: [
      DagilimTablosu(_gyGk, baslik: 'Merkezî sınav: KPSS genel yetenek ve genel kültür', tur: DagilimTuru.kilavuz, soru: 120, dakika: 130, dayanak: '2026-KPSS Kılavuzu, Tablo-1'),
      DagilimTablosu([
        _mulakat,
        DagilimSatiri('İnfaz mevzuatı', null, konular: ['km_infaz', 'km_cik_yonetmelik']),
      ], baslik: 'Sözlü sınav'),
    ],
  ),
  'guv_ozel_guvenlik': SinavMevzuat(
    kurum: 'Emniyet Genel Müdürlüğü',
    url: 'https://www.egm.gov.tr/ozelguvenlik',
    dayanaklar: [
      SinavDayanak('Özel Güvenlik Yönetmeliği', 'm. 37', 'Yazılı sınavın iki kısmı ve soru sayıları', kutuphane: 'km_ozel_guvenlik_yonetmelik'),
      SinavDayanak('Özel Güvenlik Yönetmeliği', 'm. 39', 'Puanlama ve geçme notu', kutuphane: 'km_ozel_guvenlik_yonetmelik'),
      SinavDayanak('Özel Güvenlik Yönetmeliği', 'm. 33', 'En az 120 saatlik eğitim programı', kutuphane: 'km_ozel_guvenlik_yonetmelik'),
    ],
    tablolar: [
      DagilimTablosu(
        [
          DagilimSatiri('Birinci kısım: genel konular', 100, dersler: ['guvenlik_meslek', 'ilkyardim'], konular: ['km_ozel_guvenlik', 'km_ozel_guvenlik_yonetmelik', 'kol_iletisim', 'kol_insan_haklari', 'kol_afet_kriz']),
          DagilimSatiri('İkinci kısım: silah bilgisi (yalnız silahlı)', 25, konular: ['gm_silah_bilgisi', 'km_silah']),
        ],
        tur: DagilimTuru.mevzuat,
        soru: 125,
        dayanak: 'Özel Güvenlik Yönetmeliği m. 37',
      ),
    ],
    not: 'Silahlıda iki kısmın ortalaması en az 60, her kısım en az 50; silahsızda birinci kısımdan en az 60 gerekir. Birinci kısmın derslere göre sayısı yönetmelikte yazılı değildir, "eğitim konularının ağırlığına göre" denir.',
  ),
  'guv_itfaiye': SinavMevzuat(
    kurum: 'Belediyeler',
    url: 'https://www.csb.gov.tr',
    dayanaklar: [
      SinavDayanak('Belediye İtfaiye Yönetmeliği', 'm. 15/D', 'Yazılı veya sözlü sınavın dört konusu', kutuphane: 'ek_itfaiye'),
      SinavDayanak('Belediye İtfaiye Yönetmeliği', 'm. 15/F', 'Konu başına 25 puan ve değerlendirme', kutuphane: 'ek_itfaiye'),
      SinavDayanak('657 sayılı Devlet Memurları Kanunu', 'm. 48', 'Memurluğa alınma şartları', kutuphane: 'km_dmk'),
    ],
    tablolar: [
      DagilimTablosu(
        [
          DagilimSatiri('Türkiye Cumhuriyeti Anayasası', 25, dersler: ['vatandaslik']),
          DagilimSatiri('Atatürk ilkeleri ve inkılap tarihi', 25, konular: _aiit),
          DagilimSatiri('657 sayılı Devlet Memurları Kanunu', 25, konular: ['km_dmk']),
          DagilimSatiri('Mahalli idareler temel mevzuatı', 25, konular: ['itf_mahalli_idareler', 'itf_itfaiye_mevzuati']),
        ],
        baslik: 'Yazılı ya da sözlü bölüm',
        tur: DagilimTuru.mevzuat,
        birim: Birim.puan,
        dayanak: 'Belediye İtfaiye Yönetmeliği m. 15/F',
      ),
    ],
    not: 'Sınav puanının %40\'ı yazılı ya da sözlü, %60\'ı uygulamalı bölümden gelir; geçme notu 60.',
  ),
  'guv_misyon': SinavMevzuat(
    kurum: 'Emniyet ve Jandarma Genel Komutanlığı',
    url: 'https://www.egm.gov.tr',
    dayanaklar: [
      SinavDayanak('Dış Temsilcilik Koruma (Emniyet) Yönetmeliği', 'm. 10', 'Yazılı sınavın konuları ve ağırlıkları', kutuphane: 'km_x107551'),
      SinavDayanak('Dış Temsilcilik Koruma (Jandarma) Yönetmeliği', 'm. 10', 'Yazılı sınavın konuları ve ağırlıkları', kutuphane: 'km_x106172'),
    ],
    tablolar: [DagilimTablosu(_misyonSatirlari, tur: DagilimTuru.mevzuat, birim: Birim.yuzde, dayanak: 'Dış Temsilcilik Koruma Yönetmelikleri m. 10')],
    not: 'Bu dağılım yurt dışı temsilcilik koruma sınavı içindir. BM ve NATO görevlerinin seçme ölçütleri kurum duyurusunda açıklanır.',
  ),
};

DagilimSatiri _s(String b, num? n, [List<String> k = const [], List<String> d = const []]) => DagilimSatiri(b, n, konular: k, dersler: d);

SinavMevzuat _dunya(
  String kurum,
  String url,
  List<DagilimSatiri> satirlar, {
  int? soru,
  int? dakika,
  Birim birim = Birim.soru,
  DagilimTuru tur = DagilimTuru.yaklasik,
  String dayanak = '',
  List<SinavDayanak> yasa = const [],
}) => SinavMevzuat(
  kurum: kurum,
  url: url,
  dayanaklar: yasa,
  tablolar: [DagilimTablosu(satirlar, soru: soru, dakika: dakika, birim: birim, tur: tur, dayanak: dayanak)],
);

/// Dil sınavlarında dört beceri; konular okuma, dinleme, yazma, konuşma sırasıyla.
List<DagilimSatiri> _beceri(List<String> ad, List<List<String>> konu, [List<num?> n = const [null, null, null, null]]) => [for (var i = 0; i < ad.length; i++) _s(ad[i], n[i], konu[i])];

const _de = [
  ['dt_lesen'],
  ['dt_hoeren'],
  ['dt_schreiben'],
  ['dt_sprechen'],
];
const _deAd = ['Lesen', 'Hören', 'Schreiben', 'Sprechen'];
const _fr = [
  ['ufrd_co'],
  ['ufrd_ce'],
  ['ufrd_pe'],
  ['ufrd_po'],
];
const _frAd = ['Compréhension orale', 'Compréhension écrite', 'Production écrite', 'Production orale'];
const _es = [
  ['uesd_lectura'],
  ['uesd_auditiva'],
  ['uesd_escrita'],
  ['uesd_oral'],
];
const _esAd = ['Comprensión de lectura', 'Comprensión auditiva', 'Expresión escrita', 'Expresión oral'];
const _it = [
  ['uitd_ascolto'],
  ['uitd_lettura'],
  ['uitd_strutture'],
  ['uitd_produzione'],
  ['uitd_produzione'],
];
const _itAd = ['Ascolto', 'Lettura', 'Strutture di comunicazione', 'Produzione scritta', 'Produzione orale'];

SinavMevzuat _jlpt(int bilgi, int okuma, int dinleme) => _dunya(
  'JLPT',
  'https://www.jlpt.jp',
  [
    _s(okuma == 0 ? '言語知識・読解' : '言語知識（文字・語彙）', bilgi, const ['ujad_moji_goi']),
    if (okuma > 0) _s('言語知識（文法）・読解', okuma, const ['ujad_bunpou', 'ujad_dokkai']),
    _s('聴解', dinleme, const ['ujad_choukai']),
  ],
  birim: Birim.dakika,
  dakika: bilgi + okuma + dinleme,
);

final Map<String, SinavMevzuat> _dunyaSinavlari = {
  for (final id in const ['ielts_academic', 'ielts_general'])
    id: _dunya('IELTS', 'https://ielts.org', [
      _s('Listening', 40, const ['ielts_listening']),
      _s('Reading', 40, const ['ielts_reading']),
      _s('Writing (2 tasks)', null, const ['ielts_writing_task1', 'ielts_writing_task2']),
      _s('Speaking (3 parts)', null, const ['ielts_speaking']),
    ]),
  'toefl_ibt': _dunya('ETS', 'https://www.ets.org/toefl', [
    _s('Reading', 50, const ['toefl_reading']),
    _s('Listening', 47, const ['toefl_listening']),
    _s('Writing', 12, const ['toefl_writing']),
    _s('Speaking', 11, const ['toefl_speaking']),
  ]),
  'toefl_itp': _dunya('ETS', 'https://www.ets.org/toefl/itp', [
    _s('Listening Comprehension', 50, const ['toefl_listening']),
    _s('Structure and Written Expression', 40, const ['toefl_structure']),
    _s('Reading Comprehension', 50, const ['toefl_reading']),
  ], soru: 140),
  'pte_academic': _dunya('Pearson', 'https://www.pearsonpte.com', [
    _s('Speaking & Writing', null, const ['upte_speaking_writing']),
    _s('Reading', null, const ['upte_reading']),
    _s('Listening', null, const ['upte_listening']),
  ]),
  'duolingo_det': _dunya('Duolingo', 'https://englishtest.duolingo.com', [
    _s('Literacy', null, const ['udet_literacy']),
    _s('Comprehension', null, const ['udet_comprehension']),
    _s('Production', null, const ['udet_production']),
  ]),
  'cambridge_b2': _dunya('Cambridge English', 'https://www.cambridgeenglish.org', [
    _s('Reading and Use of English', 52, const ['ucam_use_of_english', 'ucam_reading']),
    _s('Writing (2 tasks)', null, const ['ucam_writing']),
    _s('Listening', 30, const ['ucam_listening_speaking']),
    _s('Speaking (4 parts)', null, const ['ucam_listening_speaking']),
  ]),
  'cambridge_c1': _dunya('Cambridge English', 'https://www.cambridgeenglish.org', [
    _s('Reading and Use of English', 56, const ['ucam_use_of_english', 'ucam_reading']),
    _s('Writing (2 tasks)', null, const ['ucam_writing']),
    _s('Listening', 30, const ['ucam_listening_speaking']),
    _s('Speaking (4 parts)', null, const ['ucam_listening_speaking']),
  ]),
  'toeic': _dunya(
    'ETS',
    'https://www.ets.org/toeic',
    [
      _s('Listening', 100, const ['utoeic_listening']),
      _s('Reading: Part 5', 30, const ['utoeic_part5']),
      _s('Reading: Part 6', 16, const ['utoeic_part6']),
      _s('Reading: Part 7', 54, const ['utoeic_part7']),
    ],
    soru: 200,
    dakika: 120,
  ),
  'sat': _dunya(
    'College Board',
    'https://satsuite.collegeboard.org',
    [
      _s('Reading and Writing', 54, const [], const ['sat_rw']),
      _s('Math', 44, const [], const ['sat_math']),
    ],
    soru: 98,
    dakika: 134,
  ),
  'act': _dunya(
    'ACT',
    'https://www.act.org',
    [
      _s('English', 50, const ['satrw_conventions', 'satrw_expression']),
      _s('Mathematics', 45, const [], const ['sat_math']),
      _s('Reading', 36, const ['satrw_craft', 'satrw_info']),
      _s('Science (optional)', 40),
    ],
    tur: DagilimTuru.kilavuz,
    dayanak: 'act.org',
  ),
  'gre': _dunya('ETS', 'https://www.ets.org/gre', [
    _s('Verbal Reasoning', 27, const ['grev_text_completion', 'grev_sentence_equiv', 'grev_reading']),
    _s('Quantitative Reasoning', 27, const [], const ['quant']),
    _s('Analytical Writing (1 task)', null, const ['grev_writing']),
  ]),
  'gmat': _dunya(
    'GMAC',
    'https://www.mba.com',
    [
      _s('Quantitative Reasoning', 21, const [], const ['quant']),
      _s('Verbal Reasoning', 23, const ['gmat_critical_reasoning', 'gmat_reading']),
      _s('Data Insights', 20, const ['gmat_data_insights', 'gmat_data_sufficiency']),
    ],
    soru: 64,
    dakika: 135,
  ),
  'lsat': _dunya('LSAC', 'https://www.lsac.org', [
    _s('Logical Reasoning (2 × 35 min)', 70, const ['ulsat_lr_arguments', 'ulsat_lr_formal', 'ulsat_lr_advanced']),
    _s('Reading Comprehension', 35, const ['ulsat_rc']),
  ], birim: Birim.dakika),
  'mcat': _dunya('AAMC', 'https://students-residents.aamc.org', [
    _s('Chemical and Physical Foundations', 59, const ['umcat_chemphys']),
    _s('Critical Analysis and Reasoning (CARS)', 53, const ['umcat_cars']),
    _s('Biological and Biochemical Foundations', 59, const ['umcat_biobiochem', 'umcat_biochem_metabolism']),
    _s('Psychological, Social and Biological Foundations', 59, const ['umcat_psychsoc']),
  ], soru: 230),
  'testas': _dunya('TestAS', 'https://www.testas.de', [
    _s('Kerntest', null, const ['utestas_quant', 'utestas_figuren_zahlenreihen', 'utestas_relationen']),
    _s('Fachmodul', null, const ['utestas_module', 'utestas_mathe_naturwiss', 'utestas_wirtschaft_ingenieur']),
  ]),
  'goethe_b1': _dunya('Goethe-Institut', 'https://www.goethe.de', _beceri(const ['Lesen', 'Hören', 'Schreiben (3 Aufgaben)', 'Sprechen (3 Teile)'], _de, const [30, 30, null, null])),
  'goethe_b2': _dunya('Goethe-Institut', 'https://www.goethe.de', _beceri(const ['Lesen', 'Hören', 'Schreiben (2 Aufgaben)', 'Sprechen (2 Teile)'], _de, const [30, 30, null, null])),
  'goethe_c1': _dunya('Goethe-Institut', 'https://www.goethe.de', _beceri(_deAd, _de)),
  'testdaf': _dunya('TestDaF-Institut', 'https://www.testdaf.de', _beceri(_deAd, _de)),
  'telc_b2': _dunya('telc', 'https://www.telc.net', [
    _s('Lesen', 20, const ['dt_lesen']),
    _s('Sprachbausteine', 20, const ['dt_grammatik', 'dt_wortschatz']),
    _s('Hören', 20, const ['dt_hoeren']),
    _s('Schreiben', null, const ['dt_schreiben']),
    _s('Sprechen', null, const ['dt_sprechen']),
  ]),
  'dsh': _dunya(
    'HRK / Hochschulen',
    'https://www.hrk.de',
    _beceri(const ['Leseverstehen und wissenschaftssprachliche Strukturen', 'Hörverstehen', 'Textproduktion', 'Mündliche Prüfung'], _de),
    yasa: const [SinavDayanak('Rahmenordnung über Deutsche Sprachprüfungen (RO-DT)', '', 'HRK/KMK', url: 'https://www.hrk.de')],
  ),
  'osd': _dunya('ÖSD', 'https://www.osd.at', _beceri(_deAd, _de)),
  for (final id in const ['delf', 'dalf']) id: _dunya('France Éducation international', 'https://www.france-education-international.fr', _beceri(_frAd, _fr, const [25, 25, 25, 25]), birim: Birim.puan),
  'tcf': _dunya('France Éducation international', 'https://www.france-education-international.fr', [
    _s('Compréhension orale', 29, const ['ufrd_co']),
    _s('Maîtrise des structures de la langue', 18, const ['ufrd_langue']),
    _s('Compréhension écrite', 29, const ['ufrd_ce']),
    _s('Expression écrite', null, const ['ufrd_pe']),
    _s('Expression orale', null, const ['ufrd_po']),
  ]),
  'tef': _dunya('CCI Paris Île-de-France', 'https://www.lefrancaisdesaffaires.fr', _beceri(_frAd, _fr)),
  'dele': _dunya('Instituto Cervantes', 'https://examenes.cervantes.es', _beceri(_esAd, _es)),
  'siele': _dunya('SIELE', 'https://siele.org', _beceri(_esAd, _es)),
  'cils': _dunya('Università per Stranieri di Siena', 'https://cils.unistrasi.it', _beceri(_itAd, _it, const [20, 20, 20, 20, 20]), birim: Birim.puan),
  'celi': _dunya('Università per Stranieri di Perugia', 'https://www.cvcl.it', _beceri(_itAd, _it, const [null, null, null, null, null])),
  'plida': _dunya(
    'Società Dante Alighieri',
    'https://plida.it',
    _beceri(
      const ['Ascoltare', 'Leggere', 'Scrivere', 'Parlare'],
      const [
        ['uitd_ascolto'],
        ['uitd_lettura'],
        ['uitd_produzione'],
        ['uitd_produzione'],
      ],
    ),
  ),
  'celpe_bras': _dunya('Inep', 'https://www.gov.br/inep', [
    _s('Parte Escrita (4 tarefas)', null, const ['uptd_escrita', 'uptd_leitura']),
    _s('Parte Oral', null, const ['uptd_oral']),
  ]),
  'caple': _dunya('CAPLE, Universidade de Lisboa', 'https://caple.letras.ulisboa.pt', [
    _s('Compreensão da Leitura', null, const ['uptd_leitura']),
    _s('Produção Escrita', null, const ['uptd_escrita']),
    _s('Compreensão do Oral', null, const ['uptd_oral']),
    _s('Produção Oral', null, const ['uptd_oral']),
  ]),
  'torfl': _dunya('ТРКИ', 'https://testingcenter.spbu.ru', [
    _s('Лексика. Грамматика', null, const ['urud_leksika']),
    _s('Чтение', null, const ['urud_chtenie']),
    _s('Аудирование', null, const ['urud_audirovanie']),
    _s('Письмо', null, const ['urud_pismo_rech']),
    _s('Говорение', null, const ['urud_pismo_rech']),
  ]),
  'hsk': _dunya('HSK', 'https://www.chinesetest.cn', [
    _s('听力', null, const ['uzhd_tingli']),
    _s('阅读', null, const ['uzhd_yuedu', 'uzhd_cihui_yufa']),
    _s('书写', null, const ['uzhd_shuxie_kouyu']),
  ]),
  'hskk': _dunya('HSK', 'https://www.chinesetest.cn', [
    _s('口语', null, const ['uzhd_shuxie_kouyu', 'uzhd_tingli']),
  ]),
  'jlpt_n1': _jlpt(110, 0, 55),
  'jlpt_n2': _jlpt(105, 0, 50),
  'jlpt_n3': _jlpt(30, 70, 40),
  'jlpt_n4': _jlpt(25, 55, 35),
  'jlpt_n5': _jlpt(20, 40, 30),
  'eju': _dunya('JASSO', 'https://www.jasso.go.jp', [
    _s('日本語', 125, const [], const ['u_ja_dil']),
    _s('理科', 80),
    _s('総合科目', 80),
    _s('数学', 80),
  ], birim: Birim.dakika),
  'topik_1': _dunya(
    'TOPIK',
    'https://www.topik.go.kr',
    [
      _s('듣기', 30, const ['ukod_deutgi']),
      _s('읽기', 40, const ['ukod_ilgi', 'ukod_eohwi_munbeop']),
    ],
    soru: 70,
    dakika: 100,
  ),
  'topik_2': _dunya(
    'TOPIK',
    'https://www.topik.go.kr',
    [
      _s('듣기', 50, const ['ukod_deutgi']),
      _s('쓰기', 4, const ['ukod_sseugi']),
      _s('읽기', 50, const ['ukod_ilgi', 'ukod_eohwi_munbeop']),
    ],
    soru: 104,
    dakika: 180,
  ),
  'us_ap': _dunya('College Board', 'https://apcentral.collegeboard.org', [
    _s('Multiple choice', null, const [], const ['u_ap']),
    _s('Free response', null, const [], const ['u_ap']),
  ]),
  'us_ged': _dunya('GED Testing Service', 'https://www.ged.com', [
    _s('Mathematical Reasoning', 115, const [], const ['gsm8k']),
    _s('Reasoning Through Language Arts', 150, const [], const ['gutenberg_en']),
    _s('Science', 90),
    _s('Social Studies', 70),
  ], birim: Birim.dakika),
  'us_citizenship': _dunya(
    'USCIS',
    'https://www.uscis.gov/citizenship',
    [
      _s('Civics (128-question list, 12 correct to pass)', 20, const ['civics_government', 'civics_history']),
      _s('English: reading, writing, speaking', null),
    ],
    tur: DagilimTuru.kilavuz,
    dayanak: 'uscis.gov (2025 Civics Test)',
    yasa: const [SinavDayanak('Immigration and Nationality Act', '§ 312', 'English and civics requirement', url: 'https://www.uscis.gov/citizenship')],
  ),
  'uk_gcse': _dunya('Ofqual', 'https://www.gov.uk/government/organisations/ofqual', [
    _s('Exam board specification (AQA, OCR, Pearson, WJEC)', null, const [], const ['gutenberg_en']),
  ]),
  'uk_alevel': _dunya('Ofqual', 'https://www.gov.uk/government/organisations/ofqual', [
    _s('Exam board specification (AQA, OCR, Pearson, WJEC)', null, const [], const ['gutenberg_en']),
  ]),
  'de_abitur': _dunya('KMK', 'https://www.kmk.org', [
    _s('Schriftliche Prüfungen', null, const [], const ['gutenberg_de']),
    _s('Mündliche Prüfungen', null),
  ]),
  'de_einbuergerung': _dunya(
    'BAMF',
    'https://www.bamf.de',
    [
      _s('Allgemeine Fragen: Politik, Geschichte, Gesellschaft', 30, const [], const ['u_de_einb']),
      _s('Fragen zum Bundesland', 3),
    ],
    soru: 33,
    dakika: 60,
    yasa: const [SinavDayanak('Staatsangehörigkeitsgesetz (StAG)', '§ 10', 'Einbürgerungstest', url: 'https://www.gesetze-im-internet.de/stag/')],
  ),
  'de_fuehrerschein': _dunya(
    'TÜV / DEKRA',
    'https://www.bmv.de',
    [
      _s('Grundstoff', 20, const ['ude_fs_regeln', 'ude_fs_zeichen', 'ude_fs_gefahren']),
      _s('Zusatzstoff (Klasse B)', 10, const ['ude_fs_vorfahrt_technik', 'ude_fs_umwelt_recht']),
    ],
    soru: 30,
    yasa: const [SinavDayanak('Fahrerlaubnis-Verordnung (FeV)', '§ 16, Anlage 7', 'Theoretische Prüfung', url: 'https://www.gesetze-im-internet.de/fev_2010/')],
  ),
  'fr_bac': _dunya('Ministère de l\'Éducation nationale', 'https://www.education.gouv.fr', [
    _s('Contrôle continu', 40),
    _s('Épreuves terminales', 60, const [], const ['gutenberg_fr']),
  ], birim: Birim.yuzde),
  'fr_brevet': _dunya('Ministère de l\'Éducation nationale', 'https://www.education.gouv.fr', [
    _s('Français', null, const ['ufr_brevet_francais']),
    _s('Mathématiques', null, const ['ufr_brevet_maths']),
    _s('Histoire-géographie et EMC', null, const ['ufr_brevet_histgeo']),
    _s('Sciences', null, const ['ufr_brevet_sciences']),
    _s('Oral', null),
  ]),
  'fr_code': _dunya(
    'Sécurité routière',
    'https://www.securite-routiere.gouv.fr',
    [
      _s('Épreuve théorique générale', 40, const [], const ['u_fr_code']),
    ],
    soru: 40,
    yasa: const [SinavDayanak('Code de la route', '', 'Permis de conduire', url: 'https://www.legifrance.gouv.fr')],
  ),
  'es_pau': _dunya(
    'Ministerio de Educación',
    'https://www.educacionfpydeportes.gob.es',
    [
      _s('Lengua Castellana y Literatura II', null, const [], const ['gutenberg_es']),
      _s('Historia de España / Historia de la Filosofía', null),
      _s('Lengua Extranjera II', null),
      _s('Materia de modalidad', null),
    ],
    yasa: const [SinavDayanak('Real Decreto 534/2024', '', 'Prueba de acceso a la Universidad', url: 'https://www.boe.es')],
  ),
  'mx_exani': _dunya('Ceneval', 'https://ceneval.edu.mx', [
    _s('Pensamiento matemático', null, const ['ues_matematico', 'ues_matematico_avanzado']),
    _s('Comprensión lectora', null, const ['ues_lectora']),
    _s('Redacción indirecta', null, const ['ues_redaccion']),
    _s('Módulos específicos', null, const ['ues_ciencias_modulos']),
  ]),
  'co_saber11': _dunya(
    'Icfes',
    'https://www.icfes.gov.co',
    [
      _s('Lectura Crítica', null, const ['usab_lectura_matematicas']),
      _s('Matemáticas', null, const ['usab_lectura_matematicas', 'ues_matematico']),
      _s('Sociales y Ciudadanas', null, const ['usab_sociales']),
      _s('Ciencias Naturales', null, const ['usab_naturales']),
      _s('Inglés', null, const ['usab_ingles']),
    ],
    yasa: const [SinavDayanak('Ley 1324 de 2009', '', 'Exámenes de Estado', url: 'https://www.icfes.gov.co')],
  ),
  'it_maturita': _dunya(
    'Ministero dell\'Istruzione e del Merito',
    'https://www.mim.gov.it',
    [
      _s('Credito scolastico', 40),
      _s('Prima prova scritta', 20, const ['uit_italiano']),
      _s('Seconda prova scritta', 20, const ['uit_matematica', 'uit_scienze_fisica']),
      _s('Colloquio', 20, const ['uit_storia']),
    ],
    birim: Birim.puan,
    yasa: const [SinavDayanak('D.Lgs. 62/2017', '', 'Esame di Stato', url: 'https://www.normattiva.it')],
  ),
  'it_tolc': _dunya('CISIA', 'https://www.cisiaonline.it', [
    _s('Matematica (TOLC-I)', 20, const ['uit_matematica']),
    _s('Logica (TOLC-I)', 10, const ['uit_logica']),
    _s('Scienze (TOLC-I)', 10, const ['uit_scienze_fisica']),
    _s('Comprensione verbale (TOLC-I)', 10, const ['uit_italiano']),
  ], soru: 50),
  'br_enem': _dunya('Inep', 'https://www.gov.br/inep', [
    _s('Linguagens e Códigos', 45, const ['ubr_linguagens']),
    _s('Ciências Humanas', 45, const ['ubr_humanas', 'ubr_redacao_historia']),
    _s('Ciências da Natureza', 45, const ['ubr_natureza', 'ubr_quimica_biologia']),
    _s('Matemática', 45, const ['ubr_matematica']),
    _s('Redação', null, const ['ubr_redacao_historia']),
  ], soru: 180),
  'br_fuvest': _dunya('FUVEST', 'https://www.fuvest.br', [
    _s('1ª fase', 90, const [], const ['u_br_enem']),
    _s('2ª fase (dissertativa)', null, const [], const ['u_br_enem']),
  ]),
  'br_oab': _dunya(
    'OAB / FGV',
    'https://www.oab.org.br',
    [
      _s('1ª fase: prova objetiva', 80, const [], const ['u_br_oab']),
      _s('2ª fase: prova prático-profissional', null, const [], const ['u_br_oab']),
    ],
    yasa: const [SinavDayanak('Lei 8.906/1994 (Estatuto da Advocacia)', 'art. 8º', 'Exame de Ordem', url: 'https://www.planalto.gov.br')],
  ),
  'ru_ege': _dunya(
    'ФИПИ',
    'https://fipi.ru',
    [
      _s('Русский язык', 27, const ['uru_russkiy']),
      _s('Математика (профиль)', 19, const ['uru_matematika_profil']),
      _s('Математика (база)', 21, const ['uru_matematika']),
      _s('Предметы по выбору', null, const ['uru_fizika', 'uru_khimiya_biologiya', 'uru_obshchestvo', 'uru_istoriya']),
    ],
    yasa: const [SinavDayanak('Федеральный закон № 273-ФЗ', 'ст. 59', 'Итоговая аттестация', url: 'https://fipi.ru')],
  ),
  'ru_oge': _dunya(
    'ФИПИ',
    'https://fipi.ru',
    [
      _s('Русский язык', null, const ['uru_russkiy']),
      _s('Математика', null, const ['uru_matematika']),
      _s('Предметы по выбору', null, const ['uru_fizika', 'uru_khimiya_biologiya', 'uru_obshchestvo', 'uru_istoriya']),
    ],
    yasa: const [SinavDayanak('Федеральный закон № 273-ФЗ', 'ст. 59', 'Итоговая аттестация', url: 'https://fipi.ru')],
  ),
  'sa_qudrat': _dunya('قياس', 'https://www.etec.gov.sa', [
    _s('القسم اللفظي', null, const ['uar_qudrat_lafzi', 'uar_qudrat_istiab']),
    _s('القسم الكمي', null, const ['uar_qudrat_kammi', 'uar_qudrat_hindasa']),
  ]),
  'sa_tahsili': _dunya('قياس', 'https://www.etec.gov.sa', [
    _s('الرياضيات', null, const ['uar_sci_riyadiyat']),
    _s('الفيزياء', null, const ['uar_sci_fizyaa']),
    _s('الكيمياء', null, const ['uar_sci_kimyaa']),
    _s('الأحياء', null, const ['uar_sci_ahyaa']),
  ]),
  for (final (id, kurum, url) in const [('eg_thanaweya', 'وزارة التربية والتعليم', 'https://moe.gov.eg'), ('jo_tawjihi', 'وزارة التربية والتعليم', 'https://moe.gov.jo')])
    id: _dunya(kurum, url, [
      _s('اللغة العربية', null, const [], const ['u_ar_lugha']),
      _s('الرياضيات', null, const ['uar_sci_riyadiyat']),
      _s('العلوم', null, const ['uar_sci_fizyaa', 'uar_sci_kimyaa', 'uar_sci_ahyaa']),
    ]),
  'cn_gaokao': _dunya('教育部教育考试院', 'https://www.neea.edu.cn', [
    _s('语文', 150, const ['uzh_yuwen']),
    _s('数学', 150, const ['uzh_shuxue', 'uzh_shuxue_daoshu']),
    _s('外语', 150),
    _s('选择性考试（三科）', 300, const ['uzh_wuli', 'uzh_huaxue', 'uzh_shengwu', 'uzh_zhengzhi']),
  ], birim: Birim.puan),
  'cn_kaoyan': _dunya('教育部教育考试院', 'https://yz.chsi.com.cn', [
    _s('思想政治理论', 100, const ['uzh_zhengzhi']),
    _s('外国语', 100),
    _s('业务课一', 150, const ['uzh_shuxue', 'uzh_shuxue_daoshu']),
    _s('业务课二', 150),
  ], birim: Birim.puan),
  'cn_zhongkao': _dunya('教育部', 'https://www.moe.gov.cn', [
    _s('语文', null, const ['uzh_yuwen']),
    _s('数学', null, const ['uzh_shuxue']),
    _s('物理、化学、生物', null, const ['uzh_wuli', 'uzh_huaxue', 'uzh_shengwu']),
    _s('外语', null),
  ]),
  for (final id in const ['cn_cet4', 'cn_cet6'])
    id: _dunya('全国大学英语四、六级考试委员会', 'https://cet.neea.edu.cn', [
      _s('写作', 15),
      _s('听力理解', 35),
      _s('阅读理解', 35, const [], const ['gutenberg_en']),
      _s('翻译', 15, const [], const ['tatoeba_cmn']),
    ], birim: Birim.yuzde),
  'jp_kyotsu': _dunya('大学入試センター', 'https://www.dnc.ac.jp', [
    _s('国語', 200, const ['uja_kokugo']),
    _s('数学', 200, const ['uja_suugaku']),
    _s('外国語（英語）', 200),
    _s('理科', null, const ['uja_butsuri', 'uja_kagaku_seibutsu']),
    _s('地理歴史・公民', null, const ['uja_nihonshi', 'uja_sekaishi_rekishisogo']),
    _s('情報', 100),
  ], birim: Birim.puan),
  'jp_eiken': _dunya('日本英語検定協会', 'https://www.eiken.or.jp', [
    _s('リーディング', null, const [], const ['gutenberg_en']),
    _s('ライティング', null, const [], const ['tatoeba_jpn']),
    _s('リスニング', null),
    _s('スピーキング', null),
  ]),
  'kr_suneung': _dunya(
    '한국교육과정평가원',
    'https://www.suneung.re.kr',
    [
      _s('국어', 45, const ['uko_gukeo']),
      _s('수학', 30, const ['uko_suhak']),
      _s('영어', 45),
      _s('한국사', 20, const ['uko_hanguksa']),
      _s('탐구 (2과목)', 40, const ['uko_gwahak']),
    ],
    yasa: const [SinavDayanak('고등교육법', '제34조', '대학수학능력시험', url: 'https://www.law.go.kr')],
  ),
  'in_jee_main': _dunya(
    'NTA',
    'https://jeemain.nta.nic.in',
    [
      _s('Physics', 25, const [], const ['u_in_physics']),
      _s('Chemistry', 25, const [], const ['u_in_chemistry']),
      _s('Mathematics', 25, const [], const ['u_in_math']),
    ],
    soru: 75,
    dakika: 180,
  ),
  'in_jee_adv': _dunya('IIT', 'https://jeeadv.ac.in', [
    _s('Physics', null, const [], const ['u_in_physics']),
    _s('Chemistry', null, const [], const ['u_in_chemistry']),
    _s('Mathematics', null, const [], const ['u_in_math']),
  ]),
  'in_neet': _dunya(
    'NTA',
    'https://neet.nta.nic.in',
    [
      _s('Biology', 90, const [], const ['u_in_biology']),
      _s('Physics', 45, const [], const ['u_in_physics']),
      _s('Chemistry', 45, const [], const ['u_in_chemistry']),
    ],
    soru: 180,
    dakika: 180,
    yasa: const [SinavDayanak('National Medical Commission Act, 2019', 's. 14', 'NEET', url: 'https://www.indiacode.nic.in')],
  ),
  'in_cuet': _dunya('NTA', 'https://cuet.nta.nic.in', [
    _s('Languages', null, const [], const ['sat_rw']),
    _s('Domain subjects', null),
    _s('General Aptitude Test', null, const [], const ['u_in_gs', 'gsm8k']),
  ]),
  'in_cat': _dunya(
    'IIMs',
    'https://iimcat.ac.in',
    [
      _s('Verbal Ability and Reading Comprehension', 24),
      _s('Data Interpretation and Logical Reasoning', 22),
      _s('Quantitative Ability', 22, const [], const ['gsm8k']),
    ],
    soru: 68,
    dakika: 120,
  ),
  'in_upsc': _dunya('UPSC', 'https://upsc.gov.in', [
    _s('General Studies Paper I', 100, const [], const ['u_in_gs']),
    _s('CSAT (Paper II, qualifying)', 80, const [], const ['gsm8k']),
  ]),
  'in_gate': _dunya(
    'IITs / IISc',
    'https://gate2026.iitg.ac.in',
    [
      _s('General Aptitude', 10, const ['uin_gate_aptitude']),
      _s('Engineering Mathematics and core subject', 55, const ['uin_gate_engmath', 'uin_gate_cs']),
    ],
    soru: 65,
    dakika: 180,
  ),
  'id_utbk': _dunya(
    'SNPMB',
    'https://snpmb.id',
    [
      _s('Penalaran Umum', 30, const ['uid_utbk_penalaran']),
      _s('Pengetahuan dan Pemahaman Umum', 20, const ['uid_utbk_ppu_pbm']),
      _s('Pemahaman Bacaan dan Menulis', 20, const ['uid_utbk_ppu_pbm']),
      _s('Pengetahuan Kuantitatif', 20, const ['uid_utbk_kuantitatif']),
      _s('Literasi dalam Bahasa Indonesia', 30, const ['uid_utbk_literasi']),
      _s('Literasi dalam Bahasa Inggris', 20, const ['uid_utbk_literasi']),
      _s('Penalaran Matematika', 20, const ['uid_utbk_pm']),
    ],
    soru: 160,
    dakika: 195,
  ),
  'id_cpns': _dunya(
    'BKN',
    'https://sscasn.bkn.go.id',
    [
      _s('Tes Wawasan Kebangsaan (TWK)', 30, const ['uid_cpns_twk', 'uid_cpns_twk_pancasila']),
      _s('Tes Intelegensia Umum (TIU)', 35, const ['uid_cpns_tiu']),
      _s('Tes Karakteristik Pribadi (TKP)', 45, const ['uid_cpns_tkp']),
    ],
    soru: 110,
    dakika: 100,
    yasa: const [SinavDayanak('UU No. 20 Tahun 2023 (ASN)', '', 'Aparatur Sipil Negara', url: 'https://peraturan.bpk.go.id')],
  ),
  'az_buraxilis': _dunya('DİM', 'https://www.dim.gov.az', [
    _s('Azərbaycan dili', 30, const ['uaz_dil', 'uaz_edebiyyat']),
    _s('Riyaziyyat', 25, const ['uaz_riyaziyyat']),
    _s('Xarici dil', 30),
  ], soru: 85),
  'az_qebul': _dunya('DİM', 'https://www.dim.gov.az', [
    _s('İxtisas qrupunun üç fənni (hər biri 30)', 90, const [], const ['u_az']),
  ], soru: 90),
  'az_dovlet': _dunya('DİM', 'https://www.dim.gov.az', [
    _s('Məntiqi təfəkkür', null, const ['uaz_mentiq']),
    _s('Qanunvericilik və dövlət qulluğu', null),
  ]),
  'az_magistr': _dunya('DİM', 'https://www.dim.gov.az', [
    _s('Məntiqi təfəkkür', null, const ['uaz_mentiq']),
    _s('İnformatika', null),
    _s('Xarici dil', null),
  ]),
};

/// Sınavın bilgi kartı; katalogdaki her sınavın kaydı vardır (sinav_mevzuat_test).
SinavMevzuat? sinavMevzuati(String examId) => _kolluk[examId] ?? _turkiye[examId] ?? _dunyaSinavlari[examId];

/// Kolluk sınavlarında başvuru şartlarından gelen, kartta ayrıca sayılmamış resmî metinler.
List<SinavDayanak> ilgiliMetinler(String examId) {
  final var_ = {for (final d in sinavMevzuati(examId)?.dayanaklar ?? const <SinavDayanak>[]) d.kutuphane};
  return [
    for (final k in sinavSartlari(examId)?.mevzuat ?? const <String>[])
      if (!var_.contains(k)) SinavDayanak(kaynakKisa(k), '', '', kutuphane: k),
  ];
}
