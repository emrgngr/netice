/// Kolluk sınavlarına başvuru şartları, sınav süreci, uygunluk kontrolü ve
/// resmî ilan eşleştirmesi.
///
/// Her bilgi resmî metinden alınır ve dayanağını taşır (Kolluk kütüphanesi
/// kimliği + madde/fıkra/bent); dayanak satırına dokununca kütüphanede o madde
/// açılır. Her ilanda değişen bilgiler (KPSS/YKS taban puanı, kontenjan, boy-kilo,
/// sınav tarihi) ilana bırakılır; ekranda kurumun son alım ilanı gösterilir.
/// Resmî metinde açıkça sayılmayan bir şart yazılmaz (tahmin yok).
library;

import 'kolluk_duyuru.dart';

class SartMadde {
  final String metin;

  /// Dayanak: Kolluk kütüphanesi kimliği (km_* / ek_*) ve madde.
  final String kanun, madde;
  const SartMadde(this.metin, this.kanun, this.madde);

  /// Kütüphanede açılacak madde numarası ("m. 15/A-ç" → "15/A", "m. 8/1-b" → "8").
  String? get maddeNo {
    final m = RegExp(r'm\. (\d+(?:/[A-ZÇĞİÖŞÜ])?)').firstMatch(madde);
    return m?[1];
  }

  String get dayanak => '${kaynakKisa(kanun)} $madde';
}

class SartGrubu {
  final String baslik;
  final List<SartMadde> maddeler;
  const SartGrubu(this.baslik, this.maddeler);
}

/// "Bir bakışta" satırı: Yaş, Öğrenim, Sınav, Eğitim… (dayanak isteğe bağlı).
class SinavBilgi {
  final String etiket, deger, kanun, madde;
  const SinavBilgi(this.etiket, this.deger, [this.kanun = '', this.madde = '']);
  SartMadde? get dayanak => kanun.isEmpty ? null : SartMadde(deger, kanun, madde);
}

/// Süreç adımı (başvurudan atamaya).
class SinavAsama {
  final String baslik, metin, kanun, madde;
  const SinavAsama(this.baslik, this.metin, [this.kanun = '', this.madde = '']);
  SartMadde? get dayanak => kanun.isEmpty ? null : SartMadde(metin, kanun, madde);
}

enum Ogrenim { ilkogretim, lise, onlisans, lisans, lisansustu }

const ogrenimAdlari = {
  Ogrenim.ilkogretim: 'İlköğretim / ortaokul',
  Ogrenim.lise: 'Lise ve dengi',
  Ogrenim.onlisans: 'Ön lisans (2 yıllık)',
  Ogrenim.lisans: 'Lisans (4 yıllık)',
  Ogrenim.lisansustu: 'Yüksek lisans / doktora',
};

/// Yaş sınırı. Referans tarih: başvuru/sınav yılının [ay]/[gun]'ü
/// (ör. 1 Ocak); [bugun] ise kontrol tarihinin kendisi (ör. "18 yaşını doldurmuş").
///
/// [ust]: o tarihte bu yaştan gün almamış / bu yaşını bitirmemiş olmak; resmî
/// ilanlarda "X yaşından gün almamış" ve "X yaşını bitirmemiş" ikisi de
/// "(yıl − X) yılının 1 Ocak'ı ve sonrası doğanlar" diye uygulanır.
/// [alt]: o tarihte bu yaşı tamamlamış olmak ([altGunAlmis]: bu yaştan gün almış).
class YasSiniri {
  final int? alt, ust;
  final int altAy, altGun, ustAy, ustGun;
  final bool bugun, altGunAlmis;
  final String metin; // ekranda gösterilen resmî ifade
  const YasSiniri({
    this.alt,
    this.ust,
    this.altAy = 1,
    this.altGun = 1,
    this.ustAy = 1,
    this.ustGun = 1,
    this.bugun = false,
    this.altGunAlmis = false,
    required this.metin,
  });

  /// [yil] yılı başvurusu için en erken doğum tarihi (dahil).
  DateTime? enErken(int yil, DateTime bugunTarih) {
    if (ust == null) return null;
    if (bugun) return DateTime(bugunTarih.year - ust!, bugunTarih.month, bugunTarih.day).add(const Duration(days: 1));
    return DateTime(yil - ust!, ustAy, ustGun);
  }

  /// [yil] yılı başvurusu için en geç doğum tarihi (dahil).
  DateTime? enGec(int yil, DateTime bugunTarih) {
    if (alt == null) return null;
    final d = bugun ? DateTime(bugunTarih.year - alt!, bugunTarih.month, bugunTarih.day) : DateTime(yil - alt!, altAy, altGun);
    return altGunAlmis ? d.subtract(const Duration(days: 1)) : d;
  }
}

/// Bir sınavda dışarıdan başvurulabilen yol (ör. PAEM sivil, İç Güvenlik Fakültesi).
/// Uygunluk kontrolü bu yollar üzerinden yapılır.
class SinavYolu {
  final String ad;
  final YasSiniri? yas;
  final Ogrenim? ogrenim; // en az
  final bool bekar; // evli, çocuklu olmamak (askerî öğrenci)
  final bool askerlik; // erkek adaylarda askerliğini yapmış olmak (ya da muvazzaflık şartı)
  final String not;
  final String kanun, madde; // yaş/öğrenim dayanağı
  const SinavYolu({
    required this.ad,
    this.yas,
    this.ogrenim,
    this.bekar = false,
    this.askerlik = false,
    this.not = '',
    this.kanun = '',
    this.madde = '',
  });
}

class SinavSartlari {
  final String sinav; // Content.exams kimliği
  final List<String> kurumlar; // duyuru kaynaklarındaki kurum kimlikleri

  /// İlan başlığında aranacak ifadeler (Türkçe küçük harf, düzenli ifade).
  final String anahtar;
  final String basvuruAd, basvuruUrl;

  /// Kısa tanım: bu sınav/yol nedir, kim başvurur.
  final String ozet;

  /// Meslek içi (yalnız kurum personeli) sınav mı?
  final bool meslekIci;
  final List<SinavBilgi> bilgiler;
  final List<SinavYolu> yollar;
  final List<SinavAsama> asamalar;
  final List<SartGrubu> gruplar;

  /// Sık gözden kaçan, eleyen ayrıntılar (dayanaklı).
  final List<SartMadde> dikkat;

  /// İlgili resmî metinler (kütüphane kimlikleri).
  final List<String> mevzuat;

  /// Kısa not (ör. "yaş ve puan sınırı her ilanda ayrıca belirlenir").
  final String not;
  const SinavSartlari({
    required this.sinav,
    required this.kurumlar,
    required this.anahtar,
    required this.basvuruAd,
    required this.basvuruUrl,
    this.ozet = '',
    this.meslekIci = false,
    this.bilgiler = const [],
    this.yollar = const [],
    this.asamalar = const [],
    this.gruplar = const [],
    this.dikkat = const [],
    this.mevzuat = const [],
    this.not = '',
  });

  bool ilgili(Duyuru d) => (kurumlar.isEmpty || kurumlar.contains(d.kurum)) && RegExp(anahtar).hasMatch(trKucuk(d.baslik));

  int get maddeSayisi => gruplar.fold<int>(0, (a, g) => a + g.maddeler.length);

  /// Karşılaştırma tablosu için etiketli bilgi.
  String bilgi(String etiket) => bilgiler.where((b) => b.etiket == etiket).firstOrNull?.deger ?? '';
}

/// Sınavın resmî ilan/duyuru listesi (yeniden eskiye).
List<Duyuru> sinavDuyurulari(String sinav, Iterable<Duyuru> liste) {
  final s = sinavSartlari(sinav);
  if (s == null) return const [];
  return [for (final d in liste) if (s.ilgili(d)) d];
}

/// Duyurunun ilgili olduğu kolluk sınavları.
List<String> duyurununSinavlari(Duyuru d) => [for (final s in kollukSartlari) if (s.ilgili(d)) s.sinav];

SinavSartlari? sinavSartlari(String sinav) => kollukSartlari.where((s) => s.sinav == sinav).firstOrNull;

/// Kolluk kütüphanesindeki resmî metinlerin kısa adları (dayanak satırı için).
const kaynakAdlari = <String, String>{
  'km_polis_akademisi': '4652 s. Polis Yüksek Öğretim K.',
  'km_pa_amirler': 'PAEM Giriş Yön.',
  'km_pa_guvenlik_fakultesi': 'İç Güvenlik Fakültesi Yön.',
  'km_polis_sinav': 'Polis Aday Memur Sınav Yön.',
  'km_emniyet_teskilat': '3201 s. Emniyet Teşkilatı K.',
  'km_emniyet_rutbe': 'Rütbe Terfi Yön.',
  'ek_baspolis': 'Başpolis Memurluğu Yön.',
  'ek_brans': 'Branş Yön.',
  'km_saglik_sartlari': 'Emniyet Sağlık Şartları Yön.',
  'km_bekci': '7245 s. Bekçi K.',
  'ek_jsga_temin': 'JSGA Fakülte/MYO Temin Yön.',
  'ek_jsga_em_temin': 'JSGA Eğitim Merkezi Temin Yön.',
  'ek_uzman_jandarma': '3466 s. Uzman Jandarma K.',
  'km_msu_harp_yon': 'MSÜ Harp Okulları Yön.',
  'ek_amyo_yon': 'MSÜ Astsubay MYO Yön.',
  'ek_uzman_erbas_yon': 'Uzman Erbaş Yön.',
  'km_sozlesmeli_er': '6191 s. Sözleşmeli Er K.',
  'km_tsk_personel': '926 s. TSK Personel K.',
  'km_koy_kanunu': '442 s. Köy K.',
  'km_dmk': '657 s. DMK',
  'ek_infaz_egitim': '4769 s. K.',
  'ek_infaz_saglik': 'İnfaz Koruma Sağlık Yön.',
  'km_ozel_guvenlik': '5188 s. Özel Güvenlik K.',
  'km_ozel_guvenlik_yonetmelik': 'Özel Güvenlik Yön.',
  'ek_og_saglik': 'Özel Güvenlik Sağlık Yön.',
  'ek_itfaiye': 'Belediye İtfaiye Yön.',
  'km_guvenlik_sorusturmasi': '7315 s. K.',
  'km_jsga': 'JSGA Eğitim-Öğretim Yön.',
  'km_harp_okullari': '3496 s. Harp Okulları K.',
  'km_uzman_erbas': '3269 s. Uzman Erbaş K.',
  'km_jandarma': '2803 s. Jandarma K.',
  'km_sahil_guvenlik': '2692 s. Sahil Güvenlik K.',
  'km_cik_yonetmelik': 'Ceza İnfaz Kurumları Yön.',
  'km_kacakcilik': '5607 s. Kaçakçılık K.',
  'km_pasaport': '5682 s. Pasaport K.',
  'km_yukk': '6458 s. YUKK',
  'km_kolluk_disiplin': '7068 s. Kolluk Disiplin K.',
  'km_bekci_yonetmelik': 'Bekçi Yön.',
  'ek_jgk_atama': 'JGK Atama Yön.',
  'ek_jsga_yeterlilik': 'JSGA Yeterlilik Sınavı Yön.',
  'km_nakdi_tazminat': '2330 s. Nakdi Tazminat K.',
  'km_askeralma': '7179 s. Askeralma K.',
  'km_ic_hizmet': '211 s. TSK İç Hizmet K.',
  'km_infaz': '5275 s. İnfaz K.',
  'km_sivil_savunma': '7126 s. Sivil Savunma K.',
  'km_x107551': 'Dış Temsilcilik Koruma (Emniyet) Yön.',
  'km_x106172': 'Dış Temsilcilik Koruma (Jandarma) Yön.',
  'km_afet': '5902 s. K.',
  'km_tsk_disiplin': '6413 s. TSK Disiplin K.',
};

String kaynakKisa(String id) => kaynakAdlari[id] ?? id;

/// Doğum tarihi ve öğrenime göre bir yolun uygunluk sonucu.
class UygunlukSonucu {
  final SinavSartlari sinav;
  final SinavYolu yol;
  final bool yasUygun, ogrenimUygun, bekarUygun;
  final bool? askerlikUygun;
  final DateTime? enErken, enGec;
  const UygunlukSonucu(this.sinav, this.yol, this.yasUygun, this.ogrenimUygun, this.bekarUygun, this.askerlikUygun, this.enErken, this.enGec);
  bool get uygun => yasUygun && ogrenimUygun && bekarUygun && askerlikUygun != false;
}

/// [dogum]: doğum tarihi; [yil]: başvuru/sınav yılı; [bekar]: evli/çocuklu değil;
/// [askerlik]: null → bilinmiyor/kadın (kontrol edilmez).
List<UygunlukSonucu> uygunluk({
  required DateTime dogum,
  required Ogrenim ogrenim,
  required int yil,
  required bool bekar,
  bool? askerlik,
  DateTime? bugun,
}) {
  final t = bugun ?? DateTime.now();
  final out = <UygunlukSonucu>[];
  final dg = DateTime(dogum.year, dogum.month, dogum.day);
  for (final s in kollukSartlari) {
    for (final y in s.yollar) {
      final erken = y.yas?.enErken(yil, t), gec = y.yas?.enGec(yil, t);
      final yasOk = (erken == null || !dg.isBefore(erken)) && (gec == null || !dg.isAfter(gec));
      final ogrOk = y.ogrenim == null || ogrenim.index >= y.ogrenim!.index;
      final bekOk = !y.bekar || bekar;
      final askOk = !y.askerlik || askerlik == null ? null : askerlik;
      out.add(UygunlukSonucu(s, y, yasOk, ogrOk, bekOk, askOk, erken, gec));
    }
  }
  return out;
}

const _ahlak = 'Affa uğramış olsa bile devletin güvenliğine, anayasal düzene karşı suçlar ile zimmet, irtikâp, rüşvet, hırsızlık, dolandırıcılık, sahtecilik, güveni kötüye kullanma, hileli iflas, ihaleye fesat karıştırma, suç gelirlerini aklama, kaçakçılık veya cinsel dokunulmazlığa karşı suçlardan mahkûm olmamak (HAGB kararı da engeldir)';

const _ps = 'km_polis_akademisi';

const kollukSartlari = <SinavSartlari>[
  // ───────────────────────── Polis Akademisi (PAEM + İç Güvenlik Fakültesi)
  SinavSartlari(
    sinav: 'guv_polis_akademisi',
    kurumlar: ['pa', 'egm', 'osym'],
    anahtar: r'polis amirleri|paem|komiser yardımcı|iç güvenlik fakültesi|polis akademisi.*(alım|başvuru|giriş|kılavuz|aday)|öğrenci alım',
    basvuruAd: 'Polis Akademisi duyuruları',
    basvuruUrl: 'https://www.pa.edu.tr/duyurular',
    ozet: 'Polis amiri (komiser yardımcısı) olmanın iki yolu: lisans mezunları Polis Amirleri Eğitimi Merkezine (PAEM), lise mezunları İç Güvenlik Fakültesine girer.',
    bilgiler: [
      SinavBilgi('Yaş', 'PAEM: 28 yaşından gün almamış · Fakülte: 22 yaşından gün almamış (sınav yılının 1 Ocak\'ı)', 'km_pa_amirler', 'm. 8/1-b-4'),
      SinavBilgi('Öğrenim', 'PAEM: en az 4 yıllık fakülte · Fakülte: lise ve dengi', 'km_pa_amirler', 'm. 8/1-b-2'),
      SinavBilgi('Sınav / puan', 'PAEM: KPSS (puan türü ve taban ilanda) · Fakülte: YKS (taban Bakanlıkça)', _ps, 'm. 15/A-g'),
      SinavBilgi('Aşamalar', 'Ön sağlık kontrolü → fiziki yeterlilik (en az 70) → mülakat (en az 70)', 'km_pa_amirler', 'm. 18, 19'),
      SinavBilgi('Sıralama', 'PAEM sivil: KPSS %25 + fiziki %25 + mülakat %50 · Fakülte: YKS %30 + fiziki %30 + mülakat %40', 'km_pa_amirler', 'm. 20/1-b'),
      SinavBilgi('Sonuç', 'Eğitim sonunda Polis Akademisi sınavı; başarılı olan komiser yardımcısı olarak atanır', 'km_polis_sinav', 'm. 5'),
    ],
    yollar: [
      SinavYolu(
        ad: 'PAEM (sivil kaynaklı, lisans mezunu)',
        yas: YasSiniri(ust: 28, metin: 'Sınav yılının 1 Ocak tarihi itibarıyla 28 yaşından gün almamış'),
        ogrenim: Ogrenim.lisans,
        kanun: 'km_pa_amirler',
        madde: 'm. 8/1-b-4',
      ),
      SinavYolu(
        ad: 'İç Güvenlik Fakültesi (lise mezunu)',
        yas: YasSiniri(ust: 22, metin: 'Sınav yılının 1 Ocak tarihi itibarıyla 22 yaşından gün almamış'),
        ogrenim: Ogrenim.lise,
        kanun: _ps,
        madde: 'm. 15/A-ç',
      ),
    ],
    asamalar: [
      SinavAsama('İlan ve ön başvuru', 'Duyuru Resmî Gazete ve Polis Akademisi sitesinde yayımlanır; ön başvuru elektronik ortamda alınır.', 'km_pa_amirler', 'm. 7/1-2'),
      SinavAsama('Şahsen başvuruya çağrı', 'PAEM\'de KPSS puanına göre kontenjanın 8 katına kadar aday çağrılır (erkek ve kadın ayrı sıralanır). Fakültede en fazla 5 katı aday iki aşamalı sınava alınır.', 'km_pa_amirler', 'm. 7/3'),
      SinavAsama('Ön sağlık kontrolü', 'Emniyet Teşkilatı Sağlık Şartları Yönetmeliğine göre yapılır; "olamaz" kararı verilen aday sınava giremez.', 'km_pa_guvenlik_fakultesi', 'm. 12'),
      SinavAsama('Fiziki yeterlilik sınavı', 'Parkurda uygulamalı yapılır; erkek ve kadın adaylar ayrı değerlendirilir. Başarı için 100 üzerinden en az 70.', 'km_pa_amirler', 'm. 18/2'),
      SinavAsama('Mülakat', 'Kart çekilir, konu sunulur. Bilgi, kavrama, özgüven, ifade, beden dili: her biri 20 puan. Ortalama en az 70.', 'km_pa_amirler', 'm. 19/2'),
      SinavAsama('Sonuç ve yedek liste', 'Asıl adayların %30\'u kadar yedek belirlenir; sonra güvenlik soruşturması ve sağlık raporu.', 'km_pa_amirler', 'm. 20/2'),
      SinavAsama('Eğitim ve atama', 'Eğitimi bitirip Polis Akademisinin yaptığı sınavı geçen, komiser yardımcısı rütbesine aday memur olarak atanır.', 'km_polis_sinav', 'm. 5'),
    ],
    gruplar: [
      SartGrubu('Polis Amirleri Eğitimi Merkezi (sivil kaynaklı, lisans mezunu)', [
        SartMadde('Türk vatandaşı olmak', 'km_pa_amirler', 'm. 8/1-b-1'),
        SartMadde('Genel Müdürlükçe belirlenen en az dört yıllık fakültelerden mezun olmak', 'km_pa_amirler', 'm. 8/1-b-2'),
        SartMadde('Bakanlıkça belirlenen KPSS puan türünden taban puan veya üzerinde almak', 'km_pa_amirler', 'm. 8/1-b-3'),
        SartMadde('Sınavın yapıldığı yılın 1 Ocak tarihi itibarıyla 28 yaşından gün almamış olmak (18 yaşından sonraki yaş düzeltmesi dikkate alınmaz)', 'km_pa_amirler', 'm. 8/1-b-4'),
        SartMadde('Silah taşımaya veya silahlı görev yapmaya hukuki engeli olmamak', 'km_pa_amirler', 'm. 8/1-b-5'),
        SartMadde('Emniyet Teşkilatı Sağlık Şartları Yönetmeliğindeki şartları taşımak', 'km_pa_amirler', 'm. 8/1-b-6'),
        SartMadde('Genel ahlaka karşı suçlar, kumar, uyuşturucu veya uyarıcı madde nedeniyle soruşturma, yaptırım veya hüküm olmamak', 'km_pa_amirler', 'm. 8/1-b-7, 8'),
        SartMadde('Kasten işlenen bir suçtan bir yıl veya daha fazla hapis cezası almamış olmak (HAGB kararı verilmiş olsa bile)', 'km_pa_amirler', 'm. 8/1-b-9'),
        SartMadde(_ahlak, 'km_pa_amirler', 'm. 8/1-b-10'),
        SartMadde('Alkol, uyuşturucu veya uyarıcı madde nedeniyle tedavi görmemiş ve görmüyor olmak', 'km_pa_amirler', 'm. 8/1-b-11'),
        SartMadde('Kamu haklarından yasaklı olmamak; sağlık dışı bir nedenle polis eğitim kurumlarından çıkarılmamış olmak', 'km_pa_amirler', 'm. 8/1-b-12, 13'),
        SartMadde('Terör örgütleriyle ilişkisi olmamak; başvuru tarihinde siyasi parti üyesi olmamak', 'km_pa_amirler', 'm. 8/1-b-14, 15'),
        SartMadde('Güvenlik soruşturması ve arşiv araştırması olumlu olmak', 'km_pa_amirler', 'm. 8/1-b-16'),
      ]),
      SartGrubu('Polis Amirleri Eğitimi Merkezi (emniyet mensubu adaylar)', [
        SartMadde('En az dört yıllık lisans programından mezun olmak', 'km_pa_amirler', 'm. 8/1-a-1'),
        SartMadde('Başvuru tarihinden itibaren meslekte fiilen iki yılı doldurmuş olmak', 'km_pa_amirler', 'm. 8/1-a-2'),
        SartMadde('Son iki performans değerlendirme puanı iyi veya çok iyi olmak', 'km_pa_amirler', 'm. 8/1-a-3'),
        SartMadde('Süresi devam eden durdurma cezası olmamak; meslekten çıkarmayı gerektiren bir suçtan soruşturma veya kovuşturma olmamak', 'km_pa_amirler', 'm. 8/1-a-4, 5'),
        SartMadde('Yazılı test sınavı + fiziki yeterlilik + mülakat; sıralama yazılı %25, fiziki %25, mülakat %50', 'km_pa_amirler', 'm. 14/1, 20/1-a'),
      ]),
      SartGrubu('İç Güvenlik Fakültesi (lise mezunu) — kanundaki şartlar', [
        SartMadde('Türk vatandaşı olmak', _ps, 'm. 15/A-a'),
        SartMadde('Lise ve dengi okullardan mezun olmak', _ps, 'm. 15/A-b'),
        SartMadde('Silah taşımaya veya silahlı görev yapmaya engeli bulunmamak', _ps, 'm. 15/A-c'),
        SartMadde('Sınav yılının 1 Ocak tarihi itibarıyla 22 yaşından gün almamış olmak (18 yaşından sonraki yaş düzeltmesi dikkate alınmaz)', _ps, 'm. 15/A-ç'),
        SartMadde('İlgili mevzuattaki sağlık şartlarını taşımak', _ps, 'm. 15/A-e'),
        SartMadde('Sağlık dışı bir nedenle polis eğitim kurumlarından çıkarılmamış olmak', _ps, 'm. 15/A-f'),
        SartMadde('YKS\'den Bakanlıkça belirlenen taban puan veya üzerinde almak', _ps, 'm. 15/A-g'),
        SartMadde('Alkol, uyuşturucu veya uyarıcı madde nedeniyle tedavi görmemiş olmak', _ps, 'm. 15/A-h'),
        SartMadde('Genel ahlaka karşı suçlar ve uyuşturucu suçlarından kovuşturma, mahkûmiyet veya HAGB olmamak; kumardan idari yaptırım almamış olmak', _ps, 'm. 15/A-ı, i'),
        SartMadde('Terör örgütlerinin eylem, toplantı ve yürüyüşlerine karışmamış, desteklememiş olmak', _ps, 'm. 15/A-j'),
        SartMadde('Kasten işlenen suçtan 1 yıl veya fazla hapis almamış; sayılan suçlardan mahkûm olmamak (TCK 53 süreleri geçmiş olsa bile)', _ps, 'm. 15/A-k'),
        SartMadde('Kamu haklarından yoksun bırakılmamış olmak; başvuru tarihinde siyasi parti üyesi olmamak', _ps, 'm. 15/A-l, m'),
      ]),
      SartGrubu('İç Güvenlik Fakültesine dikey geçiş (polis meslek yüksekokulu mezunları)', [
        SartMadde('Dikey geçiş sınavı yılının 1 Ocak tarihi itibarıyla 24 yaşından gün almamış olmak', _ps, 'm. 15/A dikey-a'),
        SartMadde('Çıkarma veya uzaklaştırma cezası gerektiren fiilden soruşturması olmamak, bu cezaları almamış olmak', _ps, 'm. 15/A dikey-b'),
        SartMadde('Genel mezuniyet sıralamasında ilk %30\'a girmek ve en az 75 not ortalamasıyla mezun olmak', _ps, 'm. 15/A dikey-c'),
        SartMadde('Kontenjanın iki katı aday mülakata çağrılır; mülakatta en az 70 alan, mezuniyet notuna göre sıralanır', _ps, 'm. 15/A'),
      ]),
    ],
    dikkat: [
      SartMadde('Yaş hesabında 18 yaşından sonra yaptırılan yaş düzeltmesi dikkate alınmaz; düzeltmeden önceki yaş esastır.', _ps, 'm. 15/A-ç'),
      SartMadde('Kumardan idari para cezası (idari yaptırım) almış olmak tek başına başvuruyu engeller.', _ps, 'm. 15/A-i'),
      SartMadde('Başvuru tarihinde bir siyasi partiye üye olmak engeldir; üyeliği başvurudan önce sonlandırın.', _ps, 'm. 15/A-m'),
      SartMadde('Sağlık dışı bir nedenle (disiplin, başarısızlık, istifa vb.) polis okulundan ayrılmış olmak engeldir.', _ps, 'm. 15/A-f'),
      SartMadde('Kanun (2026) fakültede en fazla 5 katı adayın iki aşamalı sınava alınacağını söyler; yönetmelikte eski "10 katı" ifadesi durmaktadır, kanun üstündür.', _ps, 'm. 15/A'),
    ],
    mevzuat: [_ps, 'km_pa_amirler', 'km_pa_guvenlik_fakultesi', 'km_polis_sinav', 'km_saglik_sartlari', 'km_guvenlik_sorusturmasi'],
    not: 'KPSS/YKS puan türü ve taban puanı, kontenjan, boy-kilo ve fiziki yeterlilik parkuru her yıl ilanda ve kılavuzda açıklanır.',
  ),
  // ───────────────────────── Polis meslek yüksekokulları (polis memuru)
  SinavSartlari(
    sinav: 'guv_polis_okullari',
    kurumlar: ['pa', 'egm', 'osym'],
    anahtar: r'polis meslek|polis memur|meslek eğitim merkez|öğrenci alım|polis akademisi.*(alım|aday)',
    basvuruAd: 'Polis Akademisi duyuruları',
    basvuruUrl: 'https://www.pa.edu.tr/duyurular',
    ozet: 'Polis memuru olmanın yolu: lise mezunları YKS puanı ve özel yetenek sınavıyla polis meslek yüksekokullarına girer, iki yıllık eğitimden sonra polis memuru olur.',
    bilgiler: [
      SinavBilgi('Yaş', 'Sınav yılının 1 Ekim\'inde 18 yaşını tamamlamış, 1 Ocak\'ında 26 yaşından gün almamış', _ps, 'm. 10/A-d'),
      SinavBilgi('Öğrenim', 'Lise ve dengi okul mezunu', _ps, 'm. 10/A-b'),
      SinavBilgi('Sınav / puan', 'YKS\'den Bakanlıkça belirlenen taban puan; ardından özel yetenek sınavı', _ps, 'm. 10/A-g'),
      SinavBilgi('Eğitim', 'İki yıl, parasız yatılı ve üniformalı', _ps, 'm. 10'),
      SinavBilgi('Sonuç', 'Eğitim sonu sınavını geçen aday polis memuru olarak atanır', 'km_polis_sinav', 'm. 5, 11'),
    ],
    yollar: [
      SinavYolu(
        ad: 'Polis meslek yüksekokulu (lise mezunu)',
        yas: YasSiniri(alt: 18, altAy: 10, ust: 26, metin: '1 Ekim\'de 18 yaşını tamamlamış, 1 Ocak\'ta 26 yaşından gün almamış'),
        ogrenim: Ogrenim.lise,
        kanun: _ps,
        madde: 'm. 10/A-d',
      ),
    ],
    asamalar: [
      SinavAsama('YKS', 'ÖSYM\'nin Yükseköğretim Kurumları Sınavına girin; Bakanlıkça belirlenen taban puanı geçin.', _ps, 'm. 10/A-g'),
      SinavAsama('Başvuru', 'Polis Akademisinin ilanındaki tarihlerde başvurun; şartlar son başvuru tarihine göre aranır.'),
      SinavAsama('Özel yetenek sınavı', 'Lise ve dengi okul mezunları arasından yapılan özel yetenek sınavında başarılı olanlar alınır.', _ps, 'm. 10'),
      SinavAsama('İki yıllık eğitim', 'Eğitimi başarıyla bitiremeyenler ile sağlık veya disiplin yönünden polis olamayacağına karar verilenlerin ilişiği kesilir.', _ps, 'm. 10'),
      SinavAsama('Mesleki sınav', 'Öğrenimini bitiren öğrenci, atanmadan önce Polis Akademisinin sınavına girer.', 'km_polis_sinav', 'm. 5'),
      SinavAsama('Atama', 'Başarılı olan aday polis memuru olarak atanır (Atama ve Yer Değiştirme Yönetmeliğine göre).', 'km_polis_sinav', 'm. 11'),
    ],
    gruplar: [
      SartGrubu('Polis meslek yüksekokullarına başvuru (kanundaki şartlar)', [
        SartMadde('Türk vatandaşı olmak', _ps, 'm. 10/A-a'),
        SartMadde('Lise ve dengi okullardan mezun olmak', _ps, 'm. 10/A-b'),
        SartMadde('Silah taşımaya veya silahlı görev yapmaya engeli bulunmamak', _ps, 'm. 10/A-c'),
        SartMadde('Sınav yılının 1 Ekim\'i itibarıyla 18 yaşını tamamlamış ve 1 Ocak\'ı itibarıyla 26 yaşından gün almamış olmak (18 yaşından sonraki yaş düzeltmesi dikkate alınmaz)', _ps, 'm. 10/A-d'),
        SartMadde('İlgili mevzuatta belirtilen sağlık şartlarını taşımak', _ps, 'm. 10/A-e'),
        SartMadde('Sağlık sebepleri hariç, herhangi bir nedenle polis eğitim kurumlarından çıkarılmamış olmak', _ps, 'm. 10/A-f'),
        SartMadde('YKS\'den Bakanlıkça belirlenen taban puan veya üzerinde almak', _ps, 'm. 10/A-g'),
        SartMadde('Alkol, uyuşturucu veya uyarıcı madde nedeniyle tedavi görmemiş ve görmüyor olmak', _ps, 'm. 10/A-h'),
        SartMadde('Genel ahlaka karşı suçlar ve uyuşturucu suçlarından kovuşturma, mahkûmiyet veya HAGB kararı olmamak', _ps, 'm. 10/A-ı'),
        SartMadde('Kumar oynamaktan dolayı idari yaptırım uygulanmamış olmak', _ps, 'm. 10/A-i'),
        SartMadde('Terör örgütleri ve bağlantılı yapıların eylem, toplantı, yürüyüş ve mitinglerine karışmamış, desteklememiş, katılmamış olmak', _ps, 'm. 10/A-j'),
        SartMadde('Kasten işlenen bir suçtan 1 yıl veya fazla hapis cezası almamış olmak (TCK 53 süreleri geçmiş olsa bile)', _ps, 'm. 10/A-k-1'),
        SartMadde(_ahlak, _ps, 'm. 10/A-k-2'),
        SartMadde('Kamu haklarını kullanmaktan yoksun bırakılmamış olmak', _ps, 'm. 10/A-l'),
        SartMadde('Başvuru tarihinde bir siyasi partiye veya yan kuruluşuna üye olmamak', _ps, 'm. 10/A-m'),
      ]),
    ],
    dikkat: [
      SartMadde('Alt yaş sınırı 1 Ekim\'e, üst yaş sınırı 1 Ocak\'a göre hesaplanır; iki tarih farklıdır.', _ps, 'm. 10/A-d'),
      SartMadde('Bu şartlar 3/12/2026 tarihli 7599 sayılı Kanunla kanuna yazıldı; eski kılavuzlarla karıştırmayın.', _ps, 'm. 10/A'),
      SartMadde('Eğitim sırasında sağlık veya disiplin yönünden "polis olamaz" kararı verilirse okulla ilişik kesilir.', _ps, 'm. 10'),
    ],
    mevzuat: [_ps, 'km_polis_sinav', 'km_saglik_sartlari', 'km_guvenlik_sorusturmasi', 'km_emniyet_teskilat'],
    not: 'Polis meslek yüksekokullarının taban puanı, kontenjanı, boy-kilo ve özel yetenek sınavının ayrıntıları her dönem ilanda ve kılavuzda açıklanır.',
  ),
  // ───────────────────────── Rütbe terfi / görevde yükselme
  SinavSartlari(
    sinav: 'guv_komiser_terfi',
    kurumlar: ['egm', 'pa', 'icisleri'],
    anahtar: r'komiser|rütbe terfi|terfi sınav|görevde yükselme|unvan değişikliği|başpolis',
    basvuruAd: 'EGM duyuruları',
    basvuruUrl: 'https://www.egm.gov.tr/duyurular',
    meslekIci: true,
    ozet: 'Emniyet mensuplarının rütbe ilerlemesi: polis amirleri bekleme süresi ve performansla kurulda terfi eder; 4. Sınıf Emniyet Müdürlüğü için yazılı ve sözlü sınav vardır. Polis memurları başpolis memurluğu sınavına girer.',
    bilgiler: [
      SinavBilgi('Bekleme', 'Komiser yardımcısı 4 yıl · Komiser 4 · Başkomiser 3 · Emniyet amiri 3 · 4. ve 3. Sınıf Em. Md. 2\'şer yıl', 'km_emniyet_rutbe', 'm. 9'),
      SinavBilgi('Sınav', '4. Sınıf Emniyet Müdürlüğüne terfide yazılı + sözlü sınav ve yöneticilik eğitimi', 'km_emniyet_rutbe', 'm. 12/1-c, ç'),
      SinavBilgi('Yazılı konular', 'Polis meslek mevzuatı %40; ceza/CMK, anayasa, idare hukuku, Atatürk ilkeleri, insan hakları, genel kültür %10\'ar', 'km_emniyet_rutbe', 'm. 27/2'),
      SinavBilgi('Başarı', 'Sözlüye çağrı için yazılıdan en az 50; sözlüde en az 50', 'km_emniyet_rutbe', 'm. 28'),
      SinavBilgi('Hak', 'Bir personel bu sınava en fazla 5 kez girebilir', 'km_emniyet_rutbe', 'm. 23/2'),
      SinavBilgi('Terfi zamanı', 'Her yıl Haziran ayında topluca', 'km_emniyet_rutbe', 'm. 15/1'),
    ],
    asamalar: [
      SinavAsama('Bekleme süresini doldur', 'Bulunduğun rütbedeki zorunlu en az bekleme süresi tamamlanmalı.', 'km_emniyet_rutbe', 'm. 12/1-a'),
      SinavAsama('Performans', 'Bekleme süresi kadar yıl "iyi" veya "çok iyi" performans puanı gerekir.', 'km_emniyet_rutbe', 'm. 12/1-b'),
      SinavAsama('Sınav listesi', '4. Sınıf Emniyet Müdürlüğü sınavına girecekler her yıl Personel Dairesince listelenip tebliğ edilir.', 'km_emniyet_rutbe', 'm. 23/1'),
      SinavAsama('Yazılı ve sözlü sınav', 'Yazılıdan en az 50 alan sözlüye çağrılır; sözlü 100 üzerinden 6 başlıkta değerlendirilir.', 'km_emniyet_rutbe', 'm. 28'),
      SinavAsama('Yöneticilik eğitimi', 'Polis Akademisinin yöneticilik eğitiminde başarılı olmak gerekir.', 'km_emniyet_rutbe', 'm. 12/1-ç'),
      SinavAsama('Kurul ve terfi', 'Merkez veya Yüksek Değerlendirme Kurulu karar verir; terfiler Haziran\'da yapılır.', 'km_emniyet_rutbe', 'm. 15'),
    ],
    gruplar: [
      SartGrubu('Polis amirlerinin kurul gündemine alınması', [
        SartMadde('Bulunulan rütbe için öngörülen bekleme süresini tamamlamış olmak', 'km_emniyet_rutbe', 'm. 12/1-a'),
        SartMadde('Bulunulan rütbede, bekleme süresi kadar iyi veya çok iyi performans puanı almış olmak', 'km_emniyet_rutbe', 'm. 12/1-b'),
        SartMadde('4. Sınıf Emniyet Müdürlüğü için yazılı ve sözlü sınavda başarılı olmak', 'km_emniyet_rutbe', 'm. 12/1-c'),
        SartMadde('4. Sınıf Emniyet Müdürlüğü için Polis Akademisinin yöneticilik eğitiminde başarılı olmak', 'km_emniyet_rutbe', 'm. 12/1-ç'),
        SartMadde('3. ve 2. Sınıf Emniyet Müdürlüğüne terfi için zorunlu ikinci bölge hizmetini en az bir kez yapmış olmak', 'km_emniyet_rutbe', 'm. 12/1-d'),
      ]),
      SartGrubu('Başpolis memurluğuna yükselme başvurusu', [
        SartMadde('En az 10 yıl fiilen görev yapmış (askerlik dahil) veya 35 yaşından gün almış olmak', 'ek_baspolis', 'm. 7/1-a'),
        SartMadde('Son üç performans puanı ortalaması iyi derecede olmak', 'ek_baspolis', 'm. 7/1-b'),
        SartMadde('Son üç yılda kademe ilerlemesinin durdurulması veya birden fazla aylıktan kesme cezası almamış olmak', 'ek_baspolis', 'm. 7/1-c'),
        SartMadde('Son üç yılda taksirli suçlar hariç kesinleşmiş hapis cezası almamış olmak', 'ek_baspolis', 'm. 7/1-ç'),
        SartMadde('Amirin yöneticilik özelliği değerlendirmesi olumlu olmak', 'ek_baspolis', 'm. 7/1-d'),
        SartMadde('Yazılı sınav: Atatürk ilkeleri %10, genel yetenek ve genel kültür %20, polisi ilgilendiren mevzuat %70', 'ek_baspolis', 'm. 13'),
      ]),
    ],
    dikkat: [
      SartMadde('Sınav sonuçları yalnız sınava girilen yılın terfi değerlendirmesi için geçerlidir; ertesi yıla taşınmaz.', 'km_emniyet_rutbe', 'm. 38'),
      SartMadde('Devlet memurluğunu sona erdirecek veya meslekten çıkarmayı gerektiren bir suçtan soruşturma varsa terfi işlemleri durdurulur.', 'km_emniyet_rutbe', 'm. 22'),
    ],
    mevzuat: ['km_emniyet_rutbe', 'ek_baspolis', 'km_emniyet_teskilat', 'km_kolluk_disiplin'],
    not: 'Rütbe terfi ve görevde yükselme sınavlarının tarihleri ve kontenjanları kurum duyurusuyla açıklanır.',
  ),
  // ───────────────────────── Özel harekât
  SinavSartlari(
    sinav: 'guv_ozel_harekat',
    kurumlar: ['egm', 'pa'],
    anahtar: r'özel harek[aâ]t',
    basvuruAd: 'EGM duyuruları',
    basvuruUrl: 'https://www.egm.gov.tr/duyurular',
    meslekIci: true,
    ozet: 'Özel harekât, Emniyet Genel Müdürlüğünde bir branştır. Polis olarak göreve başladıktan sonra branşa aktarma şartlarını taşıyıp kursu bitirenler bu branşa alınır.',
    bilgiler: [
      SinavBilgi('Kimler', 'Emniyet hizmetleri sınıfı personeli (branşa aktarma)', 'ek_brans', 'm. 9'),
      SinavBilgi('Sınav', 'Gerekirse branşın bilgi, beceri, yetenek ve motivasyonunu ölçen yazılı/sözlü sınav', 'ek_brans', 'm. 9/1-ç'),
      SinavBilgi('Kurs', 'Branşla ilgili kursu başarıyla bitirmek', 'ek_brans', 'm. 9/1-d'),
    ],
    asamalar: [
      SinavAsama('Polis olarak göreve başla', 'Özel harekât sivillere açık bir okul değil, emniyet içinde bir branştır.'),
      SinavAsama('Başvuru ve amir görüşü', 'En az iki amirin liyakat, ehliyet ve işe uygunluk yönünden olumlu görüşü alınır.', 'ek_brans', 'm. 9/1-b'),
      SinavAsama('Seçme sınavı', 'Gerekli görülürse bilgi, beceri, yetenek ve motivasyonu ölçen sınav yapılır; fiziki ölçütler ilanda.', 'ek_brans', 'm. 9/1-ç'),
      SinavAsama('Branş kursu', 'Kursu başarıyla bitirmek gerekir.', 'ek_brans', 'm. 9/1-d'),
      SinavAsama('Branşa aktarma', 'Branş komisyonu belirler; Genel Müdür onayıyla aktarılır.', 'ek_brans', 'm. 9/2'),
    ],
    gruplar: [
      SartGrubu('Branşa aktarılacak personelde aranan şartlar', [
        SartMadde('Son üç yıl içinde kademe ilerlemesinin durdurulması veya ikiden fazla aylıktan kesme cezası almamış olmak', 'ek_brans', 'm. 9/1-a'),
        SartMadde('Çalıştığı en az iki amirinin liyakat, mesleki ehliyet, başarı ve işe uygunluk yönünden olumlu görüşünü almak', 'ek_brans', 'm. 9/1-b'),
        SartMadde('Gerekli görülürse branşa özgü yazılı, sözlü veya elektronik sınavda başarılı olmak', 'ek_brans', 'm. 9/1-ç'),
        SartMadde('Aktarılacak branşla ilgili kursu başarıyla bitirmek', 'ek_brans', 'm. 9/1-d'),
      ]),
    ],
    dikkat: [
      SartMadde('Branştan çıkarılan personel bir daha aynı branşa aktarılamaz (bazı istisnalar dışında).', 'ek_brans', 'm. 13/1'),
    ],
    mevzuat: ['ek_brans', 'km_emniyet_teskilat', 'km_polis_akademisi'],
    not: 'Özel harekât alımlarında fiziki yeterlilik ölçütleri ve kurs tarihleri duyuruda açıklanır.',
  ),
  // ───────────────────────── Bekçi
  SinavSartlari(
    sinav: 'guv_bekci',
    kurumlar: ['egm', 'icisleri'],
    anahtar: r'bekçi',
    basvuruAd: 'EGM duyuruları',
    basvuruUrl: 'https://www.egm.gov.tr/duyurular',
    ozet: 'Çarşı ve mahalle bekçileri, Emniyet Genel Müdürlüğünün ilanıyla alınır; lise mezunu, 18–31 yaş arası adaylar başvurabilir.',
    bilgiler: [
      SinavBilgi('Yaş', 'Sınav yılının 1 Ocak\'ında 18 yaşını tamamlamış, 31 yaşından gün almamış', 'km_bekci', 'm. 3/1-ç'),
      SinavBilgi('Öğrenim', 'En az lise veya dengi okul (son başvuru tarihi itibarıyla)', 'km_bekci', 'm. 3/1-b'),
      SinavBilgi('Askerlik', 'Erkek adaylar son başvuru tarihi itibarıyla askerliğini yapmış olmalı', 'km_bekci', 'm. 3/1-c'),
      SinavBilgi('Silah', 'Silah taşımaya veya silahlı görev yapmaya engeli olmamak', 'km_bekci', 'm. 3/1-f'),
    ],
    yollar: [
      SinavYolu(
        ad: 'Çarşı ve mahalle bekçisi',
        yas: YasSiniri(alt: 18, ust: 31, metin: '1 Ocak\'ta 18 yaşını tamamlamış, 31 yaşından gün almamış'),
        ogrenim: Ogrenim.lise,
        askerlik: true,
        kanun: 'km_bekci',
        madde: 'm. 3/1-ç',
      ),
    ],
    asamalar: [
      SinavAsama('İlan', 'Kadro sayısı, il dağılımı, KPSS puanı, boy-kilo ve fiziki ölçütler EGM ilanında açıklanır.'),
      SinavAsama('Başvuru', 'Şartlar son başvuru tarihine göre aranır (öğrenim, askerlik).', 'km_bekci', 'm. 3/1-b, c'),
      SinavAsama('Sınavlar ve sağlık', 'İlandaki fiziki yeterlilik ve mülakat; ilgili mevzuattaki sağlık şartları.', 'km_bekci', 'm. 3/1-g'),
      SinavAsama('Eğitim ve göreve başlama', 'Eğitimden sonra bekçi olarak atanır; çalışma usulü Bekçi Yönetmeliğindedir.'),
    ],
    gruplar: [
      SartGrubu('Çarşı ve mahalle bekçisi adayları', [
        SartMadde('Türk vatandaşı olmak', 'km_bekci', 'm. 3/1-a'),
        SartMadde('Son başvuru tarihi itibarıyla en az lise veya dengi okul mezunu olmak', 'km_bekci', 'm. 3/1-b'),
        SartMadde('Erkek adaylar için son başvuru tarihi itibarıyla askerliğini bitirmiş olmak', 'km_bekci', 'm. 3/1-c'),
        SartMadde('Sınav yılının 1 Ocak tarihi itibarıyla 18 yaşını tamamlamış ve 31 yaşından gün almamış olmak', 'km_bekci', 'm. 3/1-ç'),
        SartMadde('Kasten işlenen bir suçtan bir yıl veya daha fazla hapis cezası almamış olmak; sayılan suçlardan mahkûm olmamak (TCK 53 süreleri geçmiş olsa bile)', 'km_bekci', 'm. 3/1-d'),
        SartMadde('Kamu haklarından yasaklı olmamak', 'km_bekci', 'm. 3/1-e'),
        SartMadde('Silah taşımaya veya silahlı görev yapmaya engeli olmamak', 'km_bekci', 'm. 3/1-f'),
        SartMadde('İlgili mevzuattaki sağlık şartlarını taşımak', 'km_bekci', 'm. 3/1-g'),
      ]),
    ],
    dikkat: [
      SartMadde('Askerlik şartı son başvuru tarihine göre aranır; tecilli veya henüz yapmamış erkek aday başvuramaz.', 'km_bekci', 'm. 3/1-c'),
    ],
    mevzuat: ['km_bekci', 'km_bekci_yonetmelik', 'km_guvenlik_sorusturmasi'],
    not: 'Kadro sayısı, il dağılımı, boy-kilo ve fiziki yeterlilik ölçütleri alım ilanında açıklanır.',
  ),
  // ───────────────────────── JSGA (fakülte, MYO, subay eğitim merkezi)
  SinavSartlari(
    sinav: 'guv_jsga',
    kurumlar: ['jsga', 'jandarma', 'sg', 'osym'],
    anahtar: r'subay|jsga.*(alım|aday|temin)|güvenlik bilimleri fakültesi.*(alım|aday)|öğrenci (alım|temin)',
    basvuruAd: 'Jandarma ve Sahil Güvenlik personel temin',
    basvuruUrl: 'https://personeltemin.jandarma.gov.tr/',
    ozet: 'Jandarma ve Sahil Güvenlik Akademisi: lise mezunları fakülteye (subay) veya meslek yüksekokuluna (astsubay), lisans mezunları Subay Eğitim Merkezine (SUEM) başvurur.',
    bilgiler: [
      SinavBilgi('Yaş', 'Fakülte/MYO: başvuru yılı 1 Ocak\'ında 21 yaşını bitirmemiş · Lisans mezunu subay adayı: 27 (tabip 32, uzman tabip 35)', 'km_jandarma', 'm. 13/A'),
      SinavBilgi('Öğrenim', 'Fakülte/MYO: Senatonun belirlediği lise ve bölümler · SUEM: en az 4 yıllık lisans', 'ek_jsga_temin', 'm. 8/1-b'),
      SinavBilgi('Medeni hâl', 'Fakülte/MYO: evli, hamile, çocuklu olmamak', 'ek_jsga_temin', 'm. 8/1-c'),
      SinavBilgi('Sınav / puan', 'Fakülte/MYO: YKS puanı · Lisans mezunu subay adayı: KPSS %60 + ALES %40 (öğretmen yabancı dil: KPSS %40 + YDS %40 + ALES %20)', 'km_jandarma', 'm. 13/A'),
      SinavBilgi('Aşamalar', 'Fiziki kontrol (boy-kilo-VKİ) → fiziki yeterlilik (100\'de en az 60) → mülakat (100\'de en az 60)', 'km_jandarma', 'm. 13/A'),
      SinavBilgi('Sıralama', 'Başvuru puanı %50 + fiziki yeterlilik %25 + mülakat %25 (tabip, diş tabibi, güverte ve makine branşlarında %50 + %50)', 'km_jandarma', 'm. 13/A'),
    ],
    yollar: [
      SinavYolu(
        ad: 'JSGA fakülte veya meslek yüksekokulu',
        yas: YasSiniri(ust: 21, metin: 'Başvuru yılının 1 Ocak\'ında 21 yaşını bitirmemiş'),
        ogrenim: Ogrenim.lise,
        bekar: true,
        kanun: 'km_jandarma',
        madde: 'm. 13/A',
      ),
      SinavYolu(
        ad: 'Subay Eğitim Merkezi (sivil, lisans)',
        yas: YasSiniri(ust: 27, metin: 'Başvuru yılının 1 Ocak\'ında 27 yaşını bitirmemiş (tabip 32, uzman tabip 35)'),
        ogrenim: Ogrenim.lisans,
        not: 'Tabiplerde üst sınır 32, uzmanlığını tamamlamış tabiplerde 35 yaştır.',
        kanun: 'km_jandarma',
        madde: 'm. 13/A',
      ),
    ],
    asamalar: [
      SinavAsama('Duyuru ve ön başvuru', 'Duyuru JSGA, Jandarma ve Sahil Güvenlik sitelerinde yapılır; ön başvuru elektronik ortamda.', 'ek_jsga_temin', 'm. 7/1-2'),
      SinavAsama('Şahsen başvuruya çağrı', 'Başvuru puanına göre eğitime alınacak sayının en fazla 10 katı aday seçme sınavına çağrılır. Tabip, diş tabibi, güverte ve makine branşlarında başvurusu kabul edilen herkes çağrılır.', 'km_jandarma', 'm. 13/A'),
      SinavAsama('Fiziki kontrol', 'İlandaki boy, kilo ve vücut kitle indeksine uygunluk aranır.', 'ek_jsga_temin', 'm. 11/3'),
      SinavAsama('Fiziki yeterlilik', 'Parkurda; erkek ve kadın ayrı ölçütler. 100 üzerinden en az 60 gerekir.', 'km_jandarma', 'm. 13/A'),
      SinavAsama('Mülakat', 'Fiziki yeterliliği geçenler mülakata alınır. 100 üzerinden en az 60 gerekir.', 'km_jandarma', 'm. 13/A'),
      SinavAsama('Sonuç', 'Asıl adayların bir katı kadar yedek; güvenlik soruşturması ve sağlık raporu süreci başlar.', 'ek_jsga_temin', 'm. 16/4-5'),
    ],
    gruplar: [
      SartGrubu('JSGA fakülte ve meslek yüksekokullarına başvuru', [
        SartMadde('Türkiye Cumhuriyeti vatandaşı olmak', 'ek_jsga_temin', 'm. 8/1-a'),
        SartMadde('Senatonun her yıl belirlediği kaynak okul ve bölümlerden mezun olmak', 'ek_jsga_temin', 'm. 8/1-b'),
        SartMadde('Evli, hamile, çocuklu olmamak; nikâhsız birlikte yaşamamak', 'ek_jsga_temin', 'm. 8/1-c'),
        SartMadde('Düzeltilmemiş nüfus kaydına göre başvuru yılının 1 Ocak\'ında 21 yaşını bitirmemiş olmak', 'km_jandarma', 'm. 13/A'),
        SartMadde('Kumar oynamaktan dolayı idari yaptırım uygulanmamış olmak', 'km_jandarma', 'm. 13/A'),
        SartMadde('Asker, polis, jandarma veya sahil güvenlik okullarından çıkarılmamış; bu kurumlarda subay, astsubay, uzman veya sözleşmeli iken ayrılmamış olmak (sağlık nedeni hariç); kamu görevinden çıkarılmamış olmak', 'km_jandarma', 'm. 13/A'),
        SartMadde('Güvenlik soruşturması ve arşiv araştırması olumlu olmak', 'ek_jsga_temin', 'm. 8/1-d'),
        SartMadde('Yükseköğretime giriş sınavında (YKS) Bakanlıkça belirlenen taban puanı almak (şehit ve vazife malulü yakınlarında tabanın %80\'i)', 'ek_jsga_temin', 'm. 8/1-e'),
        SartMadde('Silah taşımaya veya silahlı görev yapmaya hukuki engeli olmamak', 'ek_jsga_temin', 'm. 8/1-f'),
        SartMadde('Sağlık Yeteneği Yönetmeliğindeki şartları taşımak', 'ek_jsga_temin', 'm. 8/1-g'),
        SartMadde('Genel ahlaka karşı suçlardan soruşturma, yaptırım veya hüküm olmamak', 'ek_jsga_temin', 'm. 8/1-ğ'),
        SartMadde('Kasten işlenen suçtan 1 yıl veya fazla hapis almamış olmak (HAGB olsa bile)', 'ek_jsga_temin', 'm. 8/1-h'),
        SartMadde(_ahlak, 'ek_jsga_temin', 'm. 8/1-ı'),
        SartMadde('Alkol, uyuşturucu veya uyarıcı madde nedeniyle tedavi görmemiş olmak; kamu haklarından yoksun olmamak', 'ek_jsga_temin', 'm. 8/1-i, j'),
        SartMadde('Sağlık dışı bir nedenle askerî okul, emniyet okulu veya Jandarma/Sahil Güvenlik eğitim kurumlarından ayrılmamış veya çıkarılmamış olmak', 'ek_jsga_temin', 'm. 8/1-k'),
        SartMadde('Terör örgütleriyle irtibatı ve iltisakı olmamak; eylem ve mitinglerine katılmamış olmak', 'ek_jsga_temin', 'm. 8/1-l, m'),
        SartMadde('Başvuru tarihinde siyasi parti üyesi olmadığına dair yazılı beyan vermek', 'ek_jsga_temin', 'm. 8/1-n'),
      ]),
      SartGrubu('Subay Eğitim Merkezi (sivil kaynaklı, lisans mezunu)', [
        SartMadde('En az dört yıllık lisans mezunu olmak (kesin kayıt tarihine kadar mezun olabilecekler de başvurabilir)', 'ek_jsga_em_temin', 'm. 5/1-a'),
        SartMadde('Başvuru yılının 1 Ocak\'ında 27 yaşını, tabipler için 32, uzman tabipler için 35 yaşını bitirmemiş olmak', 'km_jandarma', 'm. 13/A'),
        SartMadde('KPSS ve ALES\'ten Bakanlıkça belirlenen taban puanı almak', 'ek_jsga_em_temin', 'm. 9/1-b-3'),
        SartMadde('Türkiye Cumhuriyeti vatandaşı olmak; silah taşımaya engeli olmamak; Sağlık Yönetmeliğindeki şartları taşımak', 'ek_jsga_em_temin', 'm. 9/1-b-1, 5, 6'),
        SartMadde('Sahil Güvenlik gemilerinde güverte/makine için Sahil Güvenliğin belirlediği bölümlerden mezun olmak ve "Gemiadamı Olur" raporu almak', 'ek_jsga_em_temin', 'm. 5/1-c'),
        SartMadde('Kendisi ve evliyse eşi için sayılan ahlaki ve cezai engellerin bulunmaması', 'ek_jsga_em_temin', 'm. 9/1-b-7, 8'),
      ]),
      SartGrubu('Subay Eğitim Merkezi (astsubay kaynaklı)', [
        SartMadde('Lisans mezunu, en az kıdemli çavuş, astsubaylıkta 4. hizmet yılını tamamlamış ve 7. yılını bitirmemiş olmak', 'ek_jsga_em_temin', 'm. 5/1-b'),
        SartMadde('Değerlendirme notu ortalaması tam notun %85\'i veya üzeri olmak', 'ek_jsga_em_temin', 'm. 9/1-a-1'),
        SartMadde('Birlik komutanı kanaat raporu olumlu; güvenlik soruşturması olumlu; ALES taban puanı', 'ek_jsga_em_temin', 'm. 9/1-a-3, 5, 6'),
      ]),
    ],
    dikkat: [
      SartMadde('Kanun 10.12.2026\'da değişti (7599 sayılı Kanun): şartlar, puan oranları ve 60 baraj puanı artık kanunda yazıyor. Yönetmelikteki eski oranlar kanuna aykırıysa kanun uygulanır.', 'km_jandarma', 'm. 13/A'),
      SartMadde('Yaş, düzeltilmemiş nüfus kaydına göre hesaplanır; mahkeme kararıyla yaş düzeltmesi sonucu değiştirmez.', 'ek_jsga_temin', 'm. 8/1-ç'),
      SartMadde('Şartlardan biri sonradan eksik çıkarsa, sınav sonucuna bakılmadan adaylık veya öğrencilik sona erer.', 'ek_jsga_temin', 'm. 8/2'),
      SartMadde('Eksik belgeyle, postayla veya süre geçtikten sonra yapılan başvurular kabul edilmez.', 'ek_jsga_temin', 'm. 7/4'),
    ],
    mevzuat: ['ek_jsga_temin', 'ek_jsga_em_temin', 'km_jsga', 'ek_jsga_yeterlilik', 'km_jandarma', 'km_sahil_guvenlik'],
    not: 'Puan türü, taban puan, kontenjan ve boy-kilo-VKİ değerleri her temin döneminde ilanla açıklanır.',
  ),
  // ───────────────────────── Jandarma astsubay / uzman jandarma
  SinavSartlari(
    sinav: 'guv_jandarma_astsubay',
    kurumlar: ['jandarma', 'jsga', 'sg', 'osym'],
    anahtar: r'astsubay|uzman erbaş|uzman jandarma|sözleşmeli er',
    basvuruAd: 'Jandarma ve Sahil Güvenlik personel temin',
    basvuruUrl: 'https://personeltemin.jandarma.gov.tr/',
    ozet: 'Jandarma ve Sahil Güvenlikte astsubay olmanın yolları: ön lisans ve üzeri mezunlar Astsubay Eğitim Merkezine (ASEM), lise mezunları JSGA meslek yüksekokuluna başvurur; uzman jandarma ve uzman erbaşlar da sınavla astsubay olabilir.',
    bilgiler: [
      SinavBilgi('Yaş', 'Ön lisans mezunu: başvuru yılı 1 Ocak\'ında 24 yaşını bitirmemiş · 4 yıllık ve üzeri mezun: 27', 'km_jandarma', 'm. 13/A'),
      SinavBilgi('Öğrenim', 'ASEM: fakülte, yüksekokul veya meslek yüksekokulu (ön lisans) mezunu', 'ek_jsga_em_temin', 'm. 25/1-a'),
      SinavBilgi('Sınav / puan', 'Sivil: KPSS puanı %50 + fiziki yeterlilik %25 + mülakat %25 · Uzman jandarma/erbaş: AGYS', 'km_jandarma', 'm. 13/A'),
      SinavBilgi('Aşamalar', 'Fiziki kontrol (boy-kilo-VKİ) → fiziki yeterlilik (en az 60) → mülakat (en az 60)', 'km_jandarma', 'm. 13/A'),
      SinavBilgi('Uzman jandarma', '18 yaşını bitirmiş, 24\'ü geçmeyen, en az lise mezunu', 'ek_uzman_jandarma', 'm. 4'),
    ],
    yollar: [
      SinavYolu(
        ad: 'Astsubay Eğitim Merkezi (sivil, ön lisans mezunu)',
        yas: YasSiniri(ust: 24, metin: 'Başvuru yılının 1 Ocak\'ında 24 yaşını bitirmemiş'),
        ogrenim: Ogrenim.onlisans,
        not: 'Dört yıllık bölüm mezunu isen alttaki yola bak: üst sınır 27 yaştır.',
        kanun: 'km_jandarma',
        madde: 'm. 13/A',
      ),
      SinavYolu(
        ad: 'Astsubay Eğitim Merkezi (sivil, 4 yıllık ve üzeri mezun)',
        yas: YasSiniri(ust: 27, metin: 'Başvuru yılının 1 Ocak\'ında 27 yaşını bitirmemiş'),
        ogrenim: Ogrenim.lisans,
        kanun: 'km_jandarma',
        madde: 'm. 13/A',
      ),
      SinavYolu(
        ad: 'Uzman jandarma',
        yas: YasSiniri(alt: 18, ust: 25, bugun: true, metin: '18 yaşını bitirmiş ve 24 yaşını geçmeyen'),
        ogrenim: Ogrenim.lise,
        not: 'Kanunda kaynak erkek adaylardır; kadın adaylar yalnız bando komutanlıkları için alınır.',
        kanun: 'ek_uzman_jandarma',
        madde: 'm. 4',
      ),
    ],
    asamalar: [
      SinavAsama('Başvuru', 'Sivil adaylar KPSS, uzman jandarma ve uzman erbaşlar AGYS taban puanıyla başvurur.', 'ek_jsga_em_temin', 'm. 29'),
      SinavAsama('Birlik değerlendirmesi', 'Kurum içi adaylarda değerlendirme notu en az %80 ve olumlu kanaat raporu aranır.', 'ek_jsga_em_temin', 'm. 29/1-a, c'),
      SinavAsama('Fiziki kontrol', 'İlandaki boy, kilo ve VKİ değerlerine uygunluk; VKİ çizelgesine göre not verilir.', 'ek_jsga_em_temin', 'm. 33/3'),
      SinavAsama('Fiziki yeterlilik ve mülakat', 'Fiziki kontrolde "olur" kararı alanlar sınav aşamalarına geçer.', 'ek_jsga_em_temin', 'm. 33/4-5'),
      SinavAsama('Eğitim', 'Astsubay Eğitim Merkezinde intibak ve temel eğitim; sonunda astsubay nasbı.'),
    ],
    gruplar: [
      SartGrubu('Astsubay Eğitim Merkezi — öğrenci kaynakları', [
        SartMadde('Sivil: fakülte, yüksekokul veya meslek yüksekokulu mezunu (kesin kayda kadar mezun olabilecek) ve 1 Ocak\'ta 24 yaşını, dört yıl ve üzeri öğrenimde 27 yaşını bitirmemiş olmak', 'km_jandarma', 'm. 13/A'),
        SartMadde('Uzman jandarma: yükseköğretim mezunu, en az 3 yıl görev yapmış ve 1 Ocak\'ta 27 yaşını bitirmemiş olmak', 'ek_jsga_em_temin', 'm. 25/1-b'),
        SartMadde('Uzman erbaş: yükseköğretim mezunu, 4. hizmet yılını tamamlamış ve 8. hizmet yılını bitirmemiş olmak', 'ek_jsga_em_temin', 'm. 25/1-c'),
        SartMadde('Sahil Güvenlik gemileri (güverte/makine) için belirlenen bölümlerden mezun olmak', 'ek_jsga_em_temin', 'm. 25/1-ç'),
      ]),
      SartGrubu('Sivil kaynaklı adaylarda aranan şartlar', [
        SartMadde('Türkiye Cumhuriyeti vatandaşı olmak', 'ek_jsga_em_temin', 'm. 29/2-a'),
        SartMadde('KPSS\'de Bakanlıkça belirlenen puan türünden taban puanı almak (şehit/gazi yakınlarında %80)', 'ek_jsga_em_temin', 'm. 29/2-c, ç'),
        SartMadde('Silah taşımaya veya silahlı görev yapmaya hukuki engeli bulunmamak', 'ek_jsga_em_temin', 'm. 29/2-d'),
        SartMadde('Sağlık Yeteneği Yönetmeliğindeki şartları taşımak', 'ek_jsga_em_temin', 'm. 29/2-e'),
      ]),
      SartGrubu('Uzman jandarma ve uzman erbaş kaynaklı adaylar', [
        SartMadde('Değerlendirme notu ortalaması tam notun %80\'i veya üzeri olmak', 'ek_jsga_em_temin', 'm. 29/1-a'),
        SartMadde('Birlik komutanı kanaat raporu olumlu olmak', 'ek_jsga_em_temin', 'm. 29/1-c'),
        SartMadde('Meslekten veya memuriyetten çıkarmayı gerektiren suçtan soruşturma olmamak; güvenlik soruşturması olumlu', 'ek_jsga_em_temin', 'm. 29/1-ç, d'),
        SartMadde('AGYS\'de Bakanlıkça belirlenen taban puanı almak', 'ek_jsga_em_temin', 'm. 29/1-e'),
      ]),
      SartGrubu('Uzman jandarma kaynağı (kanun)', [
        SartMadde('18 yaşını bitirmiş, 24 yaşını geçmeyen, en az lise veya dengi okul mezunu erkekler (askerliğini yapmışlarda terhisten sonra 2 yıl içinde başvuru)', 'ek_uzman_jandarma', 'm. 4'),
        SartMadde('Kadın adaylar yalnız jandarma bando komutanlıkları için alınır', 'ek_uzman_jandarma', 'm. 4'),
      ]),
    ],
    dikkat: [
      SartMadde('Başvuru belgelerinde gerçeğe aykırı beyanı tespit edilenin başvurusu geçersiz sayılır.', 'ek_jsga_em_temin', 'm. 28/3'),
    ],
    mevzuat: ['ek_jsga_em_temin', 'ek_jsga_temin', 'ek_uzman_jandarma', 'km_jandarma', 'km_sahil_guvenlik', 'ek_jgk_atama'],
    not: 'Astsubay, uzman jandarma ve uzman erbaş temininde dönem, kontenjan, puan türü ve boy-kilo değerleri ilanda açıklanır.',
  ),
  // ───────────────────────── MSÜ harp okulları
  SinavSartlari(
    sinav: 'guv_msu',
    kurumlar: ['msb', 'osym'],
    anahtar: r'msü|harp okul|askerî öğrenci|askeri öğrenci|milli savunma üniversitesi|millî savunma üniversitesi',
    basvuruAd: 'MSB Personel Temin',
    basvuruUrl: 'https://personeltemin.msb.gov.tr/',
    ozet: 'Kara, Deniz ve Hava Harp Okulları: lise mezunları ÖSYM\'nin MSÜ sınavına girer; değerlendirme testi, fiziki yeterlilik ve mülakatla seçilenler subay olmak üzere okula alınır.',
    bilgiler: [
      SinavBilgi('Öğrenim', 'Lise ve dengi okullardan diploma almaya hak kazanmış', 'km_msu_harp_yon', 'm. 30/1-b'),
      SinavBilgi('Medeni hâl', 'Evli, hamile, çocuklu olmamak ve daha önce evlenmemiş olmak', 'km_msu_harp_yon', 'm. 30/1-i'),
      SinavBilgi('Sağlık', 'Yetkili hastaneden "Askerî Öğrenci Olur" raporu (Hava Harp için uçuculuk raporu)', 'km_msu_harp_yon', 'm. 30/1-l'),
      SinavBilgi('Aşamalar', 'Yazılı sınav → değerlendirme testi → fiziki yeterlilik → mülakat → kontenjan', 'km_msu_harp_yon', 'm. 30/1-m, n'),
      SinavBilgi('Yaş', 'Yaş sınırı her yıl MSB ilanında ve ÖSYM kılavuzunda açıklanır'),
    ],
    yollar: [
      SinavYolu(ad: 'Harp okulları (lise mezunu)', ogrenim: Ogrenim.lise, bekar: true, not: 'Yaş sınırı her yıl ilanda belirlenir.', kanun: 'km_msu_harp_yon', madde: 'm. 30/1-b'),
    ],
    asamalar: [
      SinavAsama('MSÜ sınavı', 'ÖSYM\'nin Millî Savunma Üniversitesi Askerî Öğrenci Aday Belirleme Sınavına girin.'),
      SinavAsama('Tercih ve başvuru', 'MSB Personel Temin sayfasından başvurun.'),
      SinavAsama('Seçme', 'Yazılı sınav, değerlendirme testi, fiziki yeterlilik testi ve mülakatta başarılı olmak.', 'km_msu_harp_yon', 'm. 30/1-m'),
      SinavAsama('Sıralama', 'Bakanlığın yayımladığı sıralamada ilan edilen kontenjan içinde olmak.', 'km_msu_harp_yon', 'm. 30/1-n'),
      SinavAsama('Sağlık raporu ve kayıt', '"Askerî Öğrenci Olur" raporu; güvenlik soruşturması ve arşiv araştırması.', 'km_msu_harp_yon', 'm. 30/1-l, s'),
    ],
    gruplar: [
      SartGrubu('Harp okullarına giriş', [
        SartMadde('Türk vatandaşı olmak', 'km_msu_harp_yon', 'm. 30/1-a'),
        SartMadde('Lise ve dengi okullardan diploma almaya hak kazanmış olmak', 'km_msu_harp_yon', 'm. 30/1-b'),
        SartMadde('Askerî okullardan çıkmamış veya çıkarılmamış, diğer okullardan disiplinsizlik nedeniyle çıkarılmamış olmak', 'km_msu_harp_yon', 'm. 30/1-c'),
        SartMadde('Daha önce subay, astsubay, uzman jandarma, uzman erbaş veya bunların adayı olarak istihdam edilmemiş olmak', 'km_msu_harp_yon', 'm. 30/1-ç'),
        SartMadde('Sözleşmeli er/erbaş iken sözleşmesi idarece feshedilmemiş olmak', 'km_msu_harp_yon', 'm. 30/1-d'),
        SartMadde('Devlet memurluğundan veya kamu görevinden çıkarılmamış olmak', 'km_msu_harp_yon', 'm. 30/1-e'),
        SartMadde('Taksirli suçlar dışında bir suçtan hükümlü olmamak, hakkında HAGB kararı verilmemiş olmak', 'km_msu_harp_yon', 'm. 30/1-f, g'),
        SartMadde('Evli, hamile, çocuklu olmamak ve daha önce evlenmemiş olmak', 'km_msu_harp_yon', 'm. 30/1-i'),
        SartMadde('Yetkili hastaneden "Askerî Öğrenci Olur" raporu almak (Hava Harp Okulu için "Uçucu Yetiştirmeye Elverişlidir" de)', 'km_msu_harp_yon', 'm. 30/1-l'),
        SartMadde('Yazılı sınav, değerlendirme testi, fiziki yeterlilik testi ve mülakatta başarılı olmak; ilan edilen kontenjan içinde olmak', 'km_msu_harp_yon', 'm. 30/1-m, n'),
        SartMadde('Silah taşımaya engeli olmamak; alkol veya uyuşturucu nedeniyle tedavi görmemiş olmak', 'km_msu_harp_yon', 'm. 30/1-ö, p'),
        SartMadde('Terör örgütleriyle ilişkisi olmamak; güvenlik soruşturması ve arşiv araştırması olumlu olmak', 'km_msu_harp_yon', 'm. 30/1-r, s'),
      ]),
    ],
    dikkat: [
      SartMadde('Daha önce hiç evlenmemiş olmak gerekir; boşanmış olmak da engeldir.', 'km_msu_harp_yon', 'm. 30/1-i'),
      SartMadde('Okulda evlenmek veya bu durumların sonradan anlaşılması okuldan çıkarılma sebebidir.', 'km_msu_harp_yon', 'm. 53/1-b-2'),
      SartMadde('Şartlardan biri sonradan eksik çıkarsa adaylık veya öğrencilik sona erer.', 'ek_amyo_yon', 'm. 30/2'),
    ],
    mevzuat: ['km_msu_harp_yon', 'km_harp_okullari', 'km_tsk_personel', 'km_guvenlik_sorusturmasi'],
    not: 'Yaş sınırı, MSÜ sınavı taban puanı ve kontenjan her yıl ÖSYM kılavuzunda ve MSB ilanında açıklanır.',
  ),
  // ───────────────────────── Astsubay meslek yüksekokulları
  SinavSartlari(
    sinav: 'guv_amyo',
    kurumlar: ['msb', 'osym'],
    anahtar: r'astsubay meslek|msü|astsubay.*(aday|temin)',
    basvuruAd: 'MSB Personel Temin',
    basvuruUrl: 'https://personeltemin.msb.gov.tr/',
    ozet: 'Kara, Deniz ve Hava astsubay meslek yüksekokulları: lise mezunları MSÜ sınavıyla başvurur, ön lisans eğitiminden sonra astsubay olur.',
    bilgiler: [
      SinavBilgi('Öğrenim', 'Lise ve dengi okullardan diploma almaya hak kazanmış', 'ek_amyo_yon', 'm. 30/1-b'),
      SinavBilgi('Medeni hâl', 'Evli, hamile, çocuklu olmamak; daha önce evlenmemiş olmak', 'ek_amyo_yon', 'm. 30/1-i'),
      SinavBilgi('Sağlık', 'Tam teşekküllü hastaneden "Askerî Öğrenci Olur" raporu', 'ek_amyo_yon', 'm. 30/1-l'),
      SinavBilgi('Aşamalar', 'Yazılı sınav → değerlendirme testi → fiziki yeterlik → mülakat → kontenjan', 'ek_amyo_yon', 'm. 30/1-m, n'),
      SinavBilgi('Diğer', 'Diğer özellikler her yıl kuvvetin ihtiyacına göre Bakanlıkça belirlenir', 'ek_amyo_yon', 'm. 29'),
    ],
    yollar: [
      SinavYolu(ad: 'Astsubay meslek yüksekokulu (lise mezunu)', ogrenim: Ogrenim.lise, bekar: true, not: 'Yaş sınırı her yıl ilanda belirlenir.', kanun: 'ek_amyo_yon', madde: 'm. 30/1-b'),
    ],
    asamalar: [
      SinavAsama('MSÜ sınavı', 'ÖSYM\'nin MSÜ sınavına girin; puan türü ve taban MSB ilanında.'),
      SinavAsama('Başvuru', 'MSB Personel Temin sayfasından; ek şartlar her yıl Bakanlıkça yayımlanır.', 'ek_amyo_yon', 'm. 29'),
      SinavAsama('Seçme', 'Yazılı sınav, değerlendirme testi, fiziki yeterlik testi ve mülakat.', 'ek_amyo_yon', 'm. 30/1-m'),
      SinavAsama('Kayıt', 'Kontenjan içinde olmak; yüklenme ve kefalet senedi; sağlık raporu ve güvenlik soruşturması.', 'ek_amyo_yon', 'm. 30/1-n, o, s'),
    ],
    gruplar: [
      SartGrubu('Astsubay meslek yüksekokullarına giriş', [
        SartMadde('Türk vatandaşı olmak', 'ek_amyo_yon', 'm. 30/1-a'),
        SartMadde('Lise ve dengi okullardan diploma almaya hak kazanmış olmak', 'ek_amyo_yon', 'm. 30/1-b'),
        SartMadde('Askerî okullardan çıkmamış/çıkarılmamış; diğer okullardan disiplinsizlikten çıkarılmamış; örgün öğretim dışına çıkarma cezası almamış olmak', 'ek_amyo_yon', 'm. 30/1-c'),
        SartMadde('Daha önce subay, astsubay, uzman jandarma, uzman erbaş veya bunların adayı olarak istihdam edilmemiş olmak', 'ek_amyo_yon', 'm. 30/1-ç'),
        SartMadde('Sözleşmeli er/erbaş iken sözleşmesi idarece feshedilmemiş olmak; kamu görevinden çıkarılmamış olmak', 'ek_amyo_yon', 'm. 30/1-d, e'),
        SartMadde('Taksirli suçlar dışında bir suçtan hükümlü olmamak, HAGB kararı verilmemiş olmak', 'ek_amyo_yon', 'm. 30/1-f'),
        SartMadde('Sayılan suçlardan (devlet güvenliği, yüz kızartıcı suçlar, uyuşturucu, kaçakçılık vb.) ceza veya süren soruşturma olmamak', 'ek_amyo_yon', 'm. 30/1-g'),
        SartMadde('Evli, hamile, çocuklu olmamak, daha önce evlenmemiş olmak; nikâhsız birlikte yaşamamak', 'ek_amyo_yon', 'm. 30/1-i, j'),
        SartMadde('18 yaşından küçükse kanuni temsilci gösterebilmek', 'ek_amyo_yon', 'm. 30/1-k'),
        SartMadde('Tam teşekküllü hastaneden "Askerî Öğrenci Olur" raporu almak', 'ek_amyo_yon', 'm. 30/1-l'),
        SartMadde('Yazılı sınav, değerlendirme testi, fiziki yeterlik testi ve mülakatta başarılı; ilan edilen kontenjan içinde olmak', 'ek_amyo_yon', 'm. 30/1-m, n'),
        SartMadde('Yüklenme ve kefalet senetlerini (18 yaşından küçükse kanuni temsilcisiyle) kabul etmek', 'ek_amyo_yon', 'm. 30/1-o'),
        SartMadde('Silah taşımaya engeli olmamak; alkol/uyuşturucu tedavisi görmemiş olmak; terör örgütleriyle irtibatı olmamak', 'ek_amyo_yon', 'm. 30/1-ö, p, r'),
        SartMadde('Güvenlik soruşturması ve arşiv araştırması olumlu olmak; Bakanlığın belirleyeceği diğer özel şartları taşımak', 'ek_amyo_yon', 'm. 30/1-s, ş'),
      ]),
    ],
    dikkat: [
      SartMadde('Şartlardan birini taşımadığı sonradan anlaşılanın adaylığı veya öğrenciliği sona erer.', 'ek_amyo_yon', 'm. 30/2'),
      SartMadde('Okuldan ayrılan öğrenciye yapılan masraflar yüklenme senedine göre ödettirilebilir.', 'ek_amyo_yon', 'm. 58'),
    ],
    mevzuat: ['ek_amyo_yon', 'km_tsk_personel', 'km_guvenlik_sorusturmasi'],
    not: 'Astsubay meslek yüksekokullarına giriş MSÜ sınavı ve MSB ilanıyla yapılır; yaş sınırı ve kontenjan ilanda açıklanır.',
  ),
  // ───────────────────────── Uzman erbaş / sözleşmeli er
  SinavSartlari(
    sinav: 'guv_uzman_cavus',
    kurumlar: ['msb', 'jandarma', 'sg', 'kkk'],
    anahtar: r'uzman erbaş|sözleşmeli er|uzman çavuş',
    basvuruAd: 'MSB Personel Temin',
    basvuruUrl: 'https://personeltemin.msb.gov.tr/',
    ozet: 'Uzman erbaş (uzman onbaşı/çavuş) ve sözleşmeli er alımları MSB, Jandarma ve Sahil Güvenlik ilanlarıyla yapılır; askerlik durumu ve yaş en önemli şartlardır.',
    bilgiler: [
      SinavBilgi('Yaş', 'Uzman erbaş: başvuru yılı 1 Ocak\'ında 27 yaşını bitirmemiş · Sözleşmeli er: 25 yaşını bitirmemiş', 'ek_uzman_erbas_yon', 'm. 6/e'),
      SinavBilgi('Öğrenim', 'Uzman onbaşı: en az ilköğretim · Uzman çavuş: en az lise (çavuş olarak askerlik)', 'ek_uzman_erbas_yon', 'm. 6/b'),
      SinavBilgi('Askerlik', 'Uzman erbaş: muvazzaflık sırasında veya terhisten sonra 5 yıl içinde başvuru', 'ek_uzman_erbas_yon', 'm. 6/e'),
      SinavBilgi('Sağlık', 'Sağlık Yeteneği Yönetmeliğine göre tam teşekküllü hastaneden rapor', 'ek_uzman_erbas_yon', 'm. 6/ç'),
      SinavBilgi('Seçme', 'Sözleşmeli erde fiziki kabiliyet testi ve mülakat', 'km_sozlesmeli_er', 'm. 3/3-g'),
    ],
    yollar: [
      SinavYolu(
        ad: 'Uzman erbaş (uzman onbaşı)',
        yas: YasSiniri(ust: 27, metin: 'Başvuru yılının 1 Ocak\'ında 27 yaşını bitirmemiş'),
        ogrenim: Ogrenim.ilkogretim,
        askerlik: true,
        not: 'Muvazzaf askerlik sırasında veya terhisten itibaren 5 yıl içinde başvurulur.',
        kanun: 'ek_uzman_erbas_yon',
        madde: 'm. 6/e',
      ),
      SinavYolu(
        ad: 'Uzman erbaş (uzman çavuş)',
        yas: YasSiniri(ust: 27, metin: 'Başvuru yılının 1 Ocak\'ında 27 yaşını bitirmemiş'),
        ogrenim: Ogrenim.lise,
        askerlik: true,
        not: 'Lise mezunu olup askerliğini çavuş olarak yapmış veya yapıyor olmak gerekir.',
        kanun: 'ek_uzman_erbas_yon',
        madde: 'm. 6/b-2',
      ),
      SinavYolu(
        ad: 'Sözleşmeli er (askerliğini yapmış)',
        yas: YasSiniri(ust: 25, metin: 'Başvuru yılının 1 Ocak\'ında 25 yaşını bitirmemiş'),
        ogrenim: Ogrenim.ilkogretim,
        askerlik: true,
        kanun: 'km_sozlesmeli_er',
        madde: 'm. 3/1-a',
      ),
      SinavYolu(
        ad: 'Sözleşmeli er (askerliğini yapmamış, ortaöğretim mezunu)',
        yas: YasSiniri(alt: 20, altGunAlmis: true, ust: 25, metin: 'Başvuru yılının 1 Ocak\'ında 20 yaşından gün almış, 25 yaşını bitirmemiş'),
        ogrenim: Ogrenim.lise,
        kanun: 'km_sozlesmeli_er',
        madde: 'm. 3/1-b',
      ),
    ],
    asamalar: [
      SinavAsama('İlan', 'Alım yapılacak dönem, kuvvet ve kontenjanlar MSB, Jandarma veya Sahil Güvenlik ilanında duyurulur.', 'ek_uzman_erbas_yon', 'm. 5'),
      SinavAsama('Müracaat', 'Görevlendirilen alım birimlerine, askerdeyken nitelik belgesiyle veya terhisten sonra başvurulur.', 'ek_uzman_erbas_yon', 'm. 6/d, e'),
      SinavAsama('Değerlendirme', 'Sağlık raporu, fiziki kabiliyet testi ve mülakat.', 'km_sozlesmeli_er', 'm. 3/3-c, g'),
      SinavAsama('Temel askerlik eğitimi ve sözleşme', 'Eğitimi başarıyla tamamlayanlar için güvenlik soruşturması yapılır, sözleşme imzalanır.', 'ek_uzman_erbas_yon', 'm. 6/g'),
    ],
    gruplar: [
      SartGrubu('Uzman erbaş olarak alınacaklar', [
        SartMadde('Türk vatandaşı olmak', 'ek_uzman_erbas_yon', 'm. 6/a'),
        SartMadde('Uzman onbaşı için en az ilköğretim; uzman çavuş için en az lise mezunu olup çavuş olarak askerlik yapmış/yapıyor olmak (ya da ilköğretim mezunu olup muvazzaflığı çavuş rütbesiyle tamamlamış olmak)', 'ek_uzman_erbas_yon', 'm. 6/b'),
        SartMadde('Tespit edilen görev yerinde ihtisas sahibi olmak', 'ek_uzman_erbas_yon', 'm. 6/c'),
        SartMadde('Sağlık Yeteneği Yönetmeliğine uygun rapor almak', 'ek_uzman_erbas_yon', 'm. 6/ç'),
        SartMadde('Askerdeyken başvuranlar için uygun nitelik belgesi almış olmak', 'ek_uzman_erbas_yon', 'm. 6/d'),
        SartMadde('Muvazzaflık sırasında veya terhisten itibaren 5 yıl içinde ve başvuru yılının 1 Ocak\'ında 27 yaşını bitirmemiş olarak başvurmak', 'ek_uzman_erbas_yon', 'm. 6/e'),
        SartMadde('İstekli olmak; temel eğitimden sonra güvenlik soruşturması ve arşiv araştırması yapılmış olmak', 'ek_uzman_erbas_yon', 'm. 6/f, g'),
        SartMadde('Askerî okullar, JSGA ve eğitim komutanlıklarından çıkmamış/çıkarılmamış olmak', 'ek_uzman_erbas_yon', 'm. 6/ğ'),
        SartMadde('Daha önce subay, astsubay, uzman jandarma, uzman erbaş veya adayı iken ayrılmamış/çıkarılmamış olmak', 'ek_uzman_erbas_yon', 'm. 6/h'),
        SartMadde('Sözleşmeli er iken sözleşmesi kendi kusuruyla feshedilmemiş; kamu görevinden çıkarılmamış olmak', 'ek_uzman_erbas_yon', 'm. 6/ı, i'),
      ]),
      SartGrubu('Sözleşmeli er olarak alınacaklar', [
        SartMadde('En az ilköğretim mezunu, askerliğini er/erbaş olarak tamamlamış ve 1 Ocak\'ta 25 yaşını bitirmemiş olmak; ya da ortaöğretim mezunu, askerliğini yapmamış, 20 yaşından gün almış ve 25 yaşını bitirmemiş olmak', 'km_sozlesmeli_er', 'm. 3/1'),
        SartMadde('Askerî okullardan ve TSK\'dan herhangi bir sebeple ilişiği kesilmemiş olmak', 'km_sozlesmeli_er', 'm. 3/2'),
        SartMadde('Türk vatandaşı olmak; Sağlık Yeteneği Yönetmeliğindeki şartları taşımak; kamu haklarından yoksun olmamak', 'km_sozlesmeli_er', 'm. 3/3-a, c, ç'),
        SartMadde('Sayılan suçlardan (yüz kızartıcı suçlar, firar, üste fiilen taarruz vb.) mahkûm olmamak; taksirli suçlar dışında 1 ay veya fazla hapis almamış olmak', 'km_sozlesmeli_er', 'm. 3/3-d, e'),
        SartMadde('Güvenlik soruşturması (gelmemişse arşiv araştırması) olumlu olmak', 'km_sozlesmeli_er', 'm. 3/3-f'),
        SartMadde('Fiziki kabiliyet testi ve mülakatta başarılı olmak', 'km_sozlesmeli_er', 'm. 3/3-g'),
      ]),
    ],
    dikkat: [
      SartMadde('Uzman erbaşlıkta 5 yıllık süre terhis tarihinden başlar; süre geçerse yaş uygun olsa da başvurulamaz.', 'ek_uzman_erbas_yon', 'm. 6/e'),
      SartMadde('Sözleşmeli erde ceza ertelenmiş, HAGB verilmiş veya affa uğramış olsa bile sayılan suçlardan mahkûmiyet engeldir.', 'km_sozlesmeli_er', 'm. 3/3-d'),
      SartMadde('Birlik komutanından "sözleşmeli erbaş ve er olur" belgesi alanların başvurusu öncelikle kabul edilir.', 'km_sozlesmeli_er', 'm. 3/4'),
    ],
    mevzuat: ['ek_uzman_erbas_yon', 'km_uzman_erbas', 'km_sozlesmeli_er', 'km_askeralma', 'km_tsk_disiplin'],
    not: 'Dönem, kuvvet, kontenjan ve mülakat tarihleri her temin ilanında açıklanır.',
  ),
  // ───────────────────────── TSK terfi ve kurs / muvazzaf subaylık
  SinavSartlari(
    sinav: 'guv_tsk_terfi',
    kurumlar: ['msb', 'kkk'],
    anahtar: r'yedek astsubay|muvazzaf.*(subay|geçiş)|terfi|kurs|sınıf değişikliği|subay temin',
    basvuruAd: 'MSB Personel Temin',
    basvuruUrl: 'https://personeltemin.msb.gov.tr/',
    ozet: 'TSK\'da meslek içi geçiş ve terfi sınavları ile fakülte mezunlarından muvazzaf subay temini. Kurum içi kurs ve terfi şartları ilgili kuvvetin duyurusunda açıklanır.',
    bilgiler: [
      SinavBilgi('Muvazzaf subay', '4 yıllık fakülte mezunu; başvuru yılı 1 Ocak\'ında 27 yaşını (lisansüstü 32, uzman tabip 35) bitirmemiş', 'km_tsk_personel', 'm. 14'),
      SinavBilgi('Şart', 'Yedek subay olma koşullarını taşımak, sınavlar ve temel askerlik eğitiminde başarılı olmak', 'km_tsk_personel', 'm. 14'),
      SinavBilgi('Uzman erbaştan astsubaylığa', 'Jandarma ve Sahil Güvenlikte ASEM yoluyla (4–8. hizmet yılı)', 'ek_jsga_em_temin', 'm. 25/1-c'),
    ],
    yollar: [
      SinavYolu(
        ad: 'Muvazzaf subay (fakülte mezunu)',
        yas: YasSiniri(ust: 27, metin: 'Başvuru yılının 1 Ocak\'ında 27 yaşını bitirmemiş (lisansüstü 32, uzman tabip 35)'),
        ogrenim: Ogrenim.lisans,
        kanun: 'km_tsk_personel',
        madde: 'm. 14',
      ),
    ],
    asamalar: [
      SinavAsama('İlan', 'Muvazzaf subay ve astsubay temin ilanları MSB Personel Temin sayfasında yayımlanır.'),
      SinavAsama('Sınavlar', 'Yönetmelikte öngörülen sınavlar (yazılı, fiziki, mülakat).', 'km_tsk_personel', 'm. 14'),
      SinavAsama('Temel askerlik eğitimi', 'Eğitimde başarılı olanlar muvazzaf subaylığa nasbedilir.', 'km_tsk_personel', 'm. 14'),
    ],
    gruplar: [
      SartGrubu('Fakülte mezunlarından muvazzaf subaylık', [
        SartMadde('En az dört yıllık fakülte veya yüksekokul mezunu olmak (kadın veya erkek)', 'km_tsk_personel', 'm. 14'),
        SartMadde('Düzeltilmemiş nüfus kaydına göre başvuru yılının 1 Ocak\'ında 27 yaşını (lisansüstü 32, uzmanlığını tamamlamış tabip 35) bitirmemiş olmak', 'km_tsk_personel', 'm. 14'),
        SartMadde('Yedek subay olma koşullarını taşımak; sınavlar ve temel askerlik eğitiminde başarılı olmak', 'km_tsk_personel', 'm. 14'),
      ]),
    ],
    mevzuat: ['km_tsk_personel', 'ek_jsga_em_temin', 'km_tsk_disiplin', 'km_ic_hizmet'],
    not: 'Meslek içi terfi ve kurs sınavlarının şartları, tarihleri ve kontenjanları ilgili kuvvet komutanlığının duyurusunda açıklanır.',
  ),
  // ───────────────────────── Güvenlik korucusu
  SinavSartlari(
    sinav: 'guv_korucu',
    kurumlar: ['jandarma', 'icisleri'],
    anahtar: r'korucu',
    basvuruAd: 'Jandarma duyuruları',
    basvuruUrl: 'https://www.jandarma.gov.tr/duyurular',
    ozet: 'Güvenlik korucuları, Cumhurbaşkanınca belirlenen illerde valinin teklifi ve İçişleri Bakanının onayıyla görevlendirilir; alım ilçe jandarma ve kaymakamlık eliyle yürütülür.',
    bilgiler: [
      SinavBilgi('Görevlendirme', 'Valinin teklifi ve İçişleri Bakanının onayıyla; toplam sayı 40.000\'i geçemez', 'km_koy_kanunu', 'm. 74'),
      SinavBilgi('Yaş', '55 yaşını dolduranların görevle ilişiği kesilir', 'km_koy_kanunu', 'm. 74'),
      SinavBilgi('Görev alanı', 'Görevli olduğu köyün sınırları; gerekirse vali/kaymakam onayıyla geçici genişletilir', 'km_koy_kanunu', 'm. 74'),
      SinavBilgi('Ücret', '11.500 gösterge × memur aylık katsayısı, peşin ve vergisiz', 'km_koy_kanunu', 'm. 74'),
    ],
    asamalar: [
      SinavAsama('İhtiyaç kararı', 'Köyde veya çevrede şiddet olayları ya da can ve mala saldırılar artınca valinin teklifiyle görevlendirme kararı.', 'km_koy_kanunu', 'm. 74'),
      SinavAsama('Başvuru', 'İlçe jandarma komutanlığı ve kaymakamlık eliyle; ayrıntılar yerel duyuruda.'),
      SinavAsama('Göreve başlama', 'İçişleri Bakanının onayıyla görevlendirme.', 'km_koy_kanunu', 'm. 74'),
    ],
    gruplar: [
      SartGrubu('Kanunda yer alan esaslar', [
        SartMadde('Görevlendirme valinin teklifi ve İçişleri Bakanının onayıyla yapılır; ihtiyaç kalkınca aynı usulle sona erdirilebilir', 'km_koy_kanunu', 'm. 74'),
        SartMadde('Güvenlik korucularından 55 yaşını dolduranların görevle ilişiği kesilir', 'km_koy_kanunu', 'm. 74'),
        SartMadde('Görev sırasında yaralanma, engellilik veya ölümde 2330 sayılı Nakdi Tazminat Kanunu uygulanır', 'km_koy_kanunu', 'm. 74'),
        SartMadde('İş Kanunu ve İşsizlik Sigortası Kanunu hükümleri uygulanmaz', 'km_koy_kanunu', 'm. 74'),
        SartMadde('Köy korucuları (köyün kendi korucuları) 22 yaşından küçük, 60 yaşından büyük olmamalı; bir suçtan ceza almamış ve iyi huylu tanınmış olmalı', 'km_koy_kanunu', 'm. 71'),
      ]),
    ],
    mevzuat: ['km_koy_kanunu', 'km_jandarma', 'km_nakdi_tazminat'],
    not: 'Güvenlik korucusu alımının ayrıntılı şartları resmî mevzuat veritabanında yayımlanmış bir yönetmelikte yer almadığı için burada yazılmadı; ilçe jandarma komutanlığına danışın.',
  ),
  // ───────────────────────── Gümrük muhafaza
  SinavSartlari(
    sinav: 'guv_gumruk',
    kurumlar: ['osym', 'icisleri'],
    anahtar: r'gümrük|muhafaza',
    basvuruAd: 'ÖSYM duyuruları',
    basvuruUrl: 'https://www.osym.gov.tr/',
    ozet: 'Gümrük muhafaza memurları Ticaret Bakanlığının ilanıyla, KPSS puanı ve kurum sınavlarıyla alınır. Devlet memurluğunun genel şartları herkes için aynıdır.',
    bilgiler: [
      SinavBilgi('Genel şartlar', 'Devlet memurluğuna alınmanın genel şartları (657 s. DMK m. 48 A)', 'km_dmk', 'm. 48 A'),
      SinavBilgi('Özel şartlar', 'Kurumun kendi mevzuatındaki şartlar (yaş, boy-kilo, fiziki yeterlilik) ilanda', 'km_dmk', 'm. 48 B-2'),
      SinavBilgi('Puan', 'KPSS puan türü ve taban puan ilanda'),
    ],
    asamalar: [
      SinavAsama('KPSS', 'İlanda belirtilen puan türünden geçerli KPSS puanı.'),
      SinavAsama('Başvuru', 'Ticaret Bakanlığının ilanındaki tarih ve yöntemle.'),
      SinavAsama('Kurum sınavları', 'Fiziki yeterlilik, sözlü/uygulamalı sınav (ilanda).'),
      SinavAsama('Atama', 'Güvenlik soruşturması ve sağlık şartlarından sonra.'),
    ],
    gruplar: [
      SartGrubu('Devlet memurluğuna alınmanın genel şartları', [
        SartMadde('Türk vatandaşı olmak', 'km_dmk', 'm. 48 A-1'),
        SartMadde('Kanundaki yaş ve öğrenim şartlarını taşımak', 'km_dmk', 'm. 48 A-2, 3'),
        SartMadde('Kamu haklarından mahrum bulunmamak', 'km_dmk', 'm. 48 A-4'),
        SartMadde('Kasten işlenen suçtan 1 yıl veya fazla hapis cezası almamış; sayılan suçlardan mahkûm olmamak (TCK 53 süreleri geçmiş olsa bile)', 'km_dmk', 'm. 48 A-5'),
        SartMadde('Askerlikle ilgisi bulunmamak, askerlik çağına gelmemiş olmak ya da askerliğini yapmış, ertelemiş veya yedeğe geçmiş olmak', 'km_dmk', 'm. 48 A-6'),
        SartMadde('Görevini devamlı yapmasına engel olabilecek akıl hastalığı bulunmamak', 'km_dmk', 'm. 48 A-7'),
        SartMadde('Kurumun özel mevzuatındaki şartları taşımak', 'km_dmk', 'm. 48 B-2'),
      ]),
    ],
    mevzuat: ['km_dmk', 'km_kacakcilik', 'km_guvenlik_sorusturmasi'],
    not: 'Gümrük muhafaza memuru alımlarının özel şartları (yaş, boy-kilo, fiziki yeterlilik) Ticaret Bakanlığı ilanında açıklanır.',
  ),
  // ───────────────────────── İnfaz ve koruma memuru
  SinavSartlari(
    sinav: 'guv_infaz',
    kurumlar: ['cte', 'osym'],
    anahtar: r'infaz|koruma memur',
    basvuruAd: 'Ceza ve Tevkifevleri Genel Müdürlüğü duyuruları',
    basvuruUrl: 'https://cte.adalet.gov.tr/Home/TumHaberler/1',
    ozet: 'İnfaz ve koruma memurları, KPSS\'de başarılı adaylar arasından adalet komisyonlarının sözlü sınav ve mülakatıyla seçilir; en az 5 aylık hizmet öncesi eğitimden sonra atanır.',
    bilgiler: [
      SinavBilgi('Seçme', 'KPSS\'de başarılı adaylardan adlî yargı adalet komisyonlarınca sözlü sınav ve mülakat', 'ek_infaz_egitim', 'm. 10'),
      SinavBilgi('Eğitim', 'Hizmet öncesi eğitim en az 5 ay; eğitim süresince aylık harçlık', 'ek_infaz_egitim', 'm. 11'),
      SinavBilgi('Mecburi hizmet', 'Her öğretim yılı karşılığında 2 yıl', 'ek_infaz_egitim', 'm. 15'),
      SinavBilgi('Sağlık', 'Ayrı sağlık şartları yönetmeliği; tam teşekküllü hastaneden sağlık kurulu raporu', 'ek_infaz_saglik', 'm. 6'),
    ],
    asamalar: [
      SinavAsama('KPSS', 'Devlet memurluğu sınavında (KPSS) başarılı olmak.', 'ek_infaz_egitim', 'm. 10'),
      SinavAsama('Sözlü sınav ve mülakat', 'Adlî yargı adalet komisyonlarınca yapılır.', 'ek_infaz_egitim', 'm. 10'),
      SinavAsama('Sağlık kurulu raporu', 'Sağlık Şartları Yönetmeliğine göre tam teşekküllü hastaneden.', 'ek_infaz_saglik', 'm. 6'),
      SinavAsama('Hizmet öncesi eğitim', 'En az 5 ay; sonunda yazılı, sözlü veya uygulamalı sınav. Başarılı olan atanır, başarısız olanın ilişiği kesilir.', 'ek_infaz_egitim', 'm. 11'),
    ],
    gruplar: [
      SartGrubu('Devlet memurluğuna alınmanın genel şartları', [
        SartMadde('Türk vatandaşı olmak; kamu haklarından mahrum olmamak', 'km_dmk', 'm. 48 A-1, 4'),
        SartMadde('Kasten işlenen suçtan 1 yıl veya fazla hapis cezası almamış; sayılan suçlardan mahkûm olmamak', 'km_dmk', 'm. 48 A-5'),
        SartMadde('Askerlik durumu itibarıyla engeli olmamak', 'km_dmk', 'm. 48 A-6'),
        SartMadde('Kurumun özel mevzuatındaki şartları (sağlık, yaş, boy-kilo) taşımak', 'km_dmk', 'm. 48 B-2'),
      ]),
      SartGrubu('Eğitim ve atama', [
        SartMadde('Hizmet öncesi eğitimi tamamlamadan çekilen veya ilişiği kesilen, giderleri iki katıyla öder', 'ek_infaz_egitim', 'm. 15'),
        SartMadde('Mecburi hizmet dolmadan görevden ayrılan, giderleri görev yapmadığı süreyle orantılı öder (sağlık hariç)', 'ek_infaz_egitim', 'm. 15'),
      ]),
    ],
    mevzuat: ['ek_infaz_egitim', 'ek_infaz_saglik', 'km_dmk', 'km_cik_yonetmelik', 'km_infaz'],
    not: 'İnfaz ve koruma memuru alımlarında yaş, boy-kilo ve KPSS şartları ilanda açıklanır.',
  ),
  // ───────────────────────── Özel güvenlik
  SinavSartlari(
    sinav: 'guv_ozel_guvenlik',
    kurumlar: ['egm', 'icisleri'],
    anahtar: r'özel güvenlik',
    basvuruAd: 'EGM Özel Güvenlik Denetleme Başkanlığı',
    basvuruUrl: 'https://www.egm.gov.tr/ozelguvenlik',
    ozet: 'Özel güvenlik görevlisi olmak için 120 ders saatlik temel eğitimi alıp sınavı geçmek, sonra valilikten kimlik kartı almak gerekir. Sınavlar yılda birkaç kez yapılır.',
    bilgiler: [
      SinavBilgi('Yaş', '18 yaşını doldurmuş', 'km_ozel_guvenlik', 'm. 10/c'),
      SinavBilgi('Öğrenim', 'Silahsız: en az 8 yıllık ilköğretim/ortaokul · Silahlı: en az lise', 'km_ozel_guvenlik', 'm. 10/b'),
      SinavBilgi('Eğitim', 'Temel eğitim en az 120 ders saati; yenileme eğitimi en az 60 ders saati', 'km_ozel_guvenlik', 'm. 14'),
      SinavBilgi('Sınav', 'Genel konular 80 soru + silah bilgisi 20 soru + atış; silahlı aday her bölümden en az 60, silahsız aday genel kısımdan en az 60', 'km_ozel_guvenlik_yonetmelik', 'm. 39'),
      SinavBilgi('Geçerlilik', 'Sertifika ve kimlik kartı 5 yıl; her 5 yılda yenileme eğitimi ve güvenlik soruşturması', 'km_ozel_guvenlik_yonetmelik', 'm. 21, 41'),
    ],
    yollar: [
      SinavYolu(ad: 'Silahsız özel güvenlik görevlisi', yas: YasSiniri(alt: 18, bugun: true, metin: '18 yaşını doldurmuş'), ogrenim: Ogrenim.ilkogretim, kanun: 'km_ozel_guvenlik', madde: 'm. 10/b, c'),
      SinavYolu(ad: 'Silahlı özel güvenlik görevlisi', yas: YasSiniri(alt: 18, bugun: true, metin: '18 yaşını doldurmuş'), ogrenim: Ogrenim.lise, kanun: 'km_ozel_guvenlik', madde: 'm. 10/b, c'),
    ],
    asamalar: [
      SinavAsama('Temel eğitim', 'İzinli özel eğitim kurumunda en az 120 ders saati (silah eğitimi dahil).', 'km_ozel_guvenlik', 'm. 14'),
      SinavAsama('Sınav', 'Yazılı (genel 80 soru, silah 20 soru) ve atış; silahlı aday her bölümden ayrı ayrı en az 60 almalıdır.', 'km_ozel_guvenlik_yonetmelik', 'm. 39'),
      SinavAsama('Tekrar hakkı', 'Başarısız olan, kursa yeniden gitmeden bir yıl içinde beş sınava daha girebilir.', 'km_ozel_guvenlik_yonetmelik', 'm. 39'),
      SinavAsama('Sertifika', 'Başarılı olana valilikçe onaylı Özel Güvenlik Eğitim Sertifikası verilir (5 yıl geçerli).', 'km_ozel_guvenlik_yonetmelik', 'm. 41'),
      SinavAsama('Kimlik kartı', 'Güvenlik soruşturması olumlu çıkıp harç yatırılınca kimlik kartı verilir.', 'km_ozel_guvenlik_yonetmelik', 'm. 17'),
    ],
    gruplar: [
      SartGrubu('Özel güvenlik görevlisi olmak için', [
        SartMadde('Türkiye Cumhuriyeti vatandaşı olmak', 'km_ozel_guvenlik', 'm. 10/a'),
        SartMadde('Silahsız görev için en az sekiz yıllık ilköğretim veya ortaokul, silahlı görev için en az lise mezunu olmak', 'km_ozel_guvenlik', 'm. 10/b'),
        SartMadde('18 yaşını doldurmuş olmak', 'km_ozel_guvenlik', 'm. 10/c'),
        SartMadde('Kasten işlenen bir suçtan bir yıl veya daha fazla hapis cezası almamış, sayılan suçlardan mahkûm olmamak ve kovuşturma sürmüyor olmak', 'km_ozel_guvenlik', 'm. 10/d'),
        SartMadde('Görevin yapılmasına engel olabilecek vücut ve akıl hastalığı ile engelli bulunmamak', 'km_ozel_guvenlik', 'm. 10/f'),
        SartMadde('Özel güvenlik temel eğitimini başarıyla tamamlamış olmak', 'km_ozel_guvenlik', 'm. 10/g'),
        SartMadde('Güvenlik soruşturması olumlu olmak', 'km_ozel_guvenlik', 'm. 10/h'),
      ]),
      SartGrubu('Temel eğitimden muafiyet', [
        SartMadde('Güvenlikle ilgili fakülte ve meslek yüksekokulu mezunlarında silah eğitimi dışında temel eğitim aranmaz', 'km_ozel_guvenlik', 'm. 14'),
        SartMadde('Genel kolluk ve MİT\'ten emekli olanlar ile bu görevlerde en az 5 yıl çalışıp kendi isteğiyle ayrılanlarda temel eğitim ve öğrenim şartı aranmaz', 'km_ozel_guvenlik', 'm. 14'),
      ]),
    ],
    dikkat: [
      SartMadde('Silahlı görev için lise şartı vardır; ortaokul mezunu yalnız silahsız çalışabilir.', 'km_ozel_guvenlik', 'm. 10/b'),
      SartMadde('Kimlik kartının yenilenmesi için her 5 yılda yenileme eğitimi ve olumlu güvenlik soruşturması gerekir.', 'km_ozel_guvenlik_yonetmelik', 'm. 21'),
    ],
    mevzuat: ['km_ozel_guvenlik', 'km_ozel_guvenlik_yonetmelik', 'ek_og_saglik', 'km_guvenlik_sorusturmasi'],
  ),
  // ───────────────────────── İtfaiye eri
  SinavSartlari(
    sinav: 'guv_itfaiye',
    kurumlar: ['osym', 'icisleri'],
    anahtar: r'itfaiye',
    basvuruAd: 'ÖSYM duyuruları',
    basvuruUrl: 'https://www.osym.gov.tr/',
    ozet: 'İtfaiye erlerini belediyeler alır. İlan Resmî Gazete\'de ve belediyenin sitesinde yayımlanır; KPSS puanına göre çağrılan adaylar yazılı/sözlü ve uygulamalı sınava girer.',
    bilgiler: [
      SinavBilgi('Yaş', 'Sınav tarihinde 30 yaşını doldurmamış', 'ek_itfaiye', 'm. 15/A-ç'),
      SinavBilgi('Öğrenim', 'En az lise veya dengi', 'ek_itfaiye', 'm. 15/A-b'),
      SinavBilgi('Boy-kilo', 'Erkek en az 1,67 m, kadın en az 1,60 m; boyun 1 metreden fazlası ile kilo arasında ±10 kg\'dan fazla fark olmaması', 'ek_itfaiye', 'm. 15/A-c'),
      SinavBilgi('Ehliyet', 'İtfaiyenin ihtiyacına göre belirlenen sınıf sürücü belgesi', 'ek_itfaiye', 'm. 15/A-f'),
      SinavBilgi('Sınav', 'KPSS sırasıyla kadronun 5 katı çağrılır; yazılı/sözlü + uygulamalı', 'ek_itfaiye', 'm. 15/C, 15/E'),
    ],
    yollar: [
      SinavYolu(
        ad: 'Belediye itfaiye eri',
        yas: YasSiniri(ust: 30, bugun: true, metin: 'Sınav tarihinde 30 yaşını doldurmamış'),
        ogrenim: Ogrenim.lise,
        not: 'Boy, kilo ve sürücü belgesi şartı da vardır.',
        kanun: 'ek_itfaiye',
        madde: 'm. 15/A',
      ),
    ],
    asamalar: [
      SinavAsama('İlan', 'Belediye; kadro, KPSS puan türü ve asgari puan, başvuru ve sınav bilgilerini son başvurudan en az 30 gün önce Resmî Gazete\'de ve sitesinde duyurur.', 'ek_itfaiye', 'm. 15/2'),
      SinavAsama('Şahsen başvuru', 'Başvuru formu, kimlik, diploma, KPSS sonuç belgesi ve sürücü belgesiyle şahsen.', 'ek_itfaiye', 'm. 15/B'),
      SinavAsama('Sınava çağrı', 'KPSS puanına göre kadro sayısının 5 katı aday çağrılır (son sıradakiyle eşit puanlılar da).', 'ek_itfaiye', 'm. 15/C'),
      SinavAsama('Yazılı/sözlü sınav', 'Anayasa, Atatürk ilkeleri ve inkılap tarihi, 657 s. DMK, mahalli idareler mevzuatı.', 'ek_itfaiye', 'm. 15/D-1'),
      SinavAsama('Uygulamalı sınav', 'Mesleki bilgi-yetenek, araç kullanımı ve fiziksel dayanıklılık.', 'ek_itfaiye', 'm. 15/D-2'),
      SinavAsama('Atama', 'Belgeler incelenir; güvenlik soruşturması olumsuz olanın ataması yapılmaz.', 'ek_itfaiye', 'm. 16'),
    ],
    gruplar: [
      SartGrubu('Sınava kabul için ön şartlar (son başvuru tarihi itibarıyla)', [
        SartMadde('657 sayılı Kanunun 48. maddesindeki genel şartları taşımak', 'ek_itfaiye', 'm. 15/A-a'),
        SartMadde('En az lise veya dengi okul mezunu olmak', 'ek_itfaiye', 'm. 15/A-b'),
        SartMadde('Aç karnına, soyunuk ve çıplak ayakla ölçülmek üzere erkeklerde en az 1,67 m, kadınlarda en az 1,60 m boyunda olmak; boyun 1 metreden fazlası ile kilo arasında ±10 kg\'dan fazla fark olmamak', 'ek_itfaiye', 'm. 15/A-c'),
        SartMadde('Sınavın yapıldığı tarihte 30 yaşını doldurmamış olmak', 'ek_itfaiye', 'm. 15/A-ç'),
        SartMadde('Geçerli KPSS puan türünden duyurudaki asgari puanı almış olmak', 'ek_itfaiye', 'm. 15/A-d'),
        SartMadde('Kapalı mekân, dar alan ve yükseklik fobisi olmamak; itfaiyenin çalışma şartlarına sağlık açısından uygun olmak', 'ek_itfaiye', 'm. 15/A-e'),
        SartMadde('İtfaiyenin ihtiyacına göre belirlenen sınıf sürücü belgesine sahip olmak', 'ek_itfaiye', 'm. 15/A-f'),
      ]),
      SartGrubu('Belediyede memur olarak çalışanlar için itfaiye erliğine geçiş', [
        SartMadde('35 yaşını aşmamak; lise mezunu olmak, boy-kilo, sağlık ve ehliyet şartlarını taşımak ve sınavda başarılı olmak', 'ek_itfaiye', 'm. 18'),
      ]),
    ],
    dikkat: [
      SartMadde('Belediye, başvuruları kısıtlayan veya belirli bir kişiyi tarif eden özel şart koyamaz.', 'ek_itfaiye', 'm. 15/B-4'),
      SartMadde('Atanmış olsa bile şartları taşımadığı sonradan anlaşılanın ataması iptal edilir.', 'ek_itfaiye', 'm. 16/3'),
    ],
    mevzuat: ['ek_itfaiye', 'km_dmk', 'km_sivil_savunma', 'km_afet'],
    not: 'İtfaiye eri alımlarını belediyeler kendi ilanlarıyla yapar; ilanlar Resmî Gazete\'de ve Cumhurbaşkanlığının belirlediği sitede de yayımlanır.',
  ),
  // ───────────────────────── Misyon koruma / yurt dışı görev
  SinavSartlari(
    sinav: 'guv_misyon',
    kurumlar: ['egm', 'jandarma'],
    anahtar: r'misyon|birleşmiş milletler|nato|barış gücü|yurt dışı görev',
    basvuruAd: 'EGM duyuruları',
    basvuruUrl: 'https://www.egm.gov.tr/duyurular',
    meslekIci: true,
    ozet: 'Yurt dışı misyon koruma ve uluslararası barış görevleri (BM, NATO, AGİT) yalnız görevdeki kolluk personeline açılır; dil şartı ve seçme ölçütleri kurum duyurusunda belirtilir.',
    bilgiler: [
      SinavBilgi('Kimler', 'Görevdeki emniyet ve jandarma personeli'),
      SinavBilgi('Dil', 'Görev bölgesine göre İngilizce, Fransızca, Arapça veya Rusça (duyuruda)'),
      SinavBilgi('Rütbe sınavı', 'Misyon koruma nedeniyle terfi sınavına giremeyen, mazereti bitince açılan ilk sınava alınır', 'km_emniyet_rutbe', 'm. 33/1'),
    ],
    mevzuat: ['km_x107551', 'km_x106172', 'km_emniyet_rutbe', 'km_emniyet_teskilat', 'km_pasaport'],
    not: 'Yurt dışı temsilcilik koruma görevinin seçme esasları iki yönetmelikte (Emniyet ve Jandarma) yazılıdır. BM ve NATO barış gücü görevleri için yayımlanmış yönetmelik bulunamadı; kurumun iç duyurusunu esas alın.',
  ),
];
