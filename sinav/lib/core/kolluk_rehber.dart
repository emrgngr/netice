/// Kolluk rehberi: polis, jandarma, sahil güvenlik, bekçi, özel güvenlik,
/// askerî personel, gümrük muhafaza ve infaz koruma için tek yerde mevzuat
/// rehberi. İçerik uygulamadaki onaylı konulardan (kmev_* dersleri) gelir;
/// burada yalnız düzen tanımlanır: görevine göre çalışma yolu, saha kartları
/// (konu özetlerinden seçilmiş bölümler) ve süre/sayı listesi.
library;

import 'dart:math';

import 'content.dart';
import 'mevzuat.dart';
import 'mevzuat_kaynak.dart';
import 'models.dart';

/// Kolluk mevzuatı dersleri (gösterim sırası).
const kollukMevzuatDersleri = [
  'kmev_teskilat',
  'kmev_yonetmelik',
  'kmev_ceza',
  'kmev_kamu',
  'kmev_yabanci',
  'kmev_trafik',
  'kmev_personel',
  'kmev_askeri',
];

/// Rehberde mevzuat derslerinin yanında gösterilen meslek dersleri.
const kollukMeslekDersleri = ['kolluk', 'askeri', 'mulakat'];

List<Subject> _subjects(List<String> ids) => [
      for (final id in ids) ...Content.subjects.where((s) => s.id == id).take(1),
    ];

List<Subject> get kollukMevzuat => _subjects(kollukMevzuatDersleri);
List<Subject> get kollukMeslek => _subjects(kollukMeslekDersleri);

/// Rehberin bütün konuları (mevzuat + meslek dersleri).
List<Topic> get kollukKonulari => [
      for (final s in [...kollukMevzuat, ...kollukMeslek]) ...s.topics,
    ];

/// Yalnız mevzuat konuları (km_*).
List<Topic> get kollukMevzuatKonulari => [for (final s in kollukMevzuat) ...s.topics];

/// Kolluk konularına bağlı resmî metinler (kanun, yönetmelik).
List<Kanun> get kollukKanunlari => [for (final k in kanunlar) if (k.konular.any((id) => id.startsWith('km_'))) k];

/// Rehberdeki sayılar (mevzuat dersleri).
class KollukSayilar {
  final int ders, konu, soru, hap, madde;
  const KollukSayilar(this.ders, this.konu, this.soru, this.hap, this.madde);

  /// Özet hap kartları (madde kartları hariç).
  int get ozet => hap - madde;
}

KollukSayilar kollukSayilar() {
  final ders = kollukMevzuat;
  final konular = [for (final s in ders) ...s.topics];
  return KollukSayilar(
    ders.length,
    konular.length,
    konular.fold(0, (a, t) => a + t.questions.length),
    konular.fold(0, (a, t) => a + t.haps.length),
    konular.fold(0, (a, t) => a + t.haps.where((h) => h.madde).length),
  );
}

// ---------------------------------------------------------------------------
// Görevine göre yol
// ---------------------------------------------------------------------------

/// Bir görev ya da aday grubu için sıralı çalışma yolu.
class KollukRol {
  final String id;

  /// Önce bunlar: görevin temel mevzuatı.
  final List<String> temel;

  /// Sonra: sahada sık karşılaşılan konular.
  final List<String> sik;

  /// Tamamlayıcı: personel, disiplin ve diğer.
  final List<String> tamamlayici;

  /// Bu role bağlı sınavlar (ilk açılışta rol buradan seçilir).
  final List<String> sinavlar;

  const KollukRol(this.id, {required this.temel, required this.sik, required this.tamamlayici, this.sinavlar = const []});

  /// Yoldaki konular (uygulamada olmayan kimlikler atlanır).
  List<Topic> konular(List<String> ids) => [for (final id in ids) ?Content.topic(id)];

  List<Topic> get tumKonular => konular([...temel, ...sik, ...tamamlayici]);
}

const kollukRolleri = <KollukRol>[
  KollukRol('polis',
      temel: ['km_pvsk', 'km_emniyet_teskilat', 'km_gozalti', 'km_arama', 'km_adli_kolluk', 'km_cmk', 'km_tck'],
      sik: ['km_toplanti_gosteri', 'km_tgy_yonetmelik', 'km_silah', 'km_6284', 'km_cocuk_koruma', 'km_kimlik_bildirme', 'km_ktk', 'km_terorle_mucadele', 'km_uyusturucu', 'km_kabahatler'],
      tamamlayici: ['km_kolluk_disiplin', 'km_dmk', 'km_etik', 'km_emniyet_rutbe', 'km_kolluk_gozetim', 'km_yukk', 'km_pasaport', 'km_sporda_siddet'],
      sinavlar: ['guv_ozel_harekat']),
  KollukRol('pa_aday',
      temel: ['km_polis_akademisi', 'km_pa_guvenlik_fakultesi', 'km_pvsk', 'km_emniyet_teskilat', 'km_gozalti', 'km_arama'],
      sik: ['km_cmk', 'km_tck', 'km_adli_kolluk', 'km_toplanti_gosteri', 'km_silah', 'km_6284', 'km_kimlik_bildirme'],
      tamamlayici: ['km_pa_amirler', 'km_kolluk_disiplin', 'km_etik', 'km_dmk', 'km_ktk', 'km_terorle_mucadele'],
      sinavlar: ['guv_polis_akademisi']),
  KollukRol('po_aday',
      temel: ['km_polis_sinav', 'km_polis_akademisi', 'km_pvsk', 'km_emniyet_teskilat', 'km_gozalti', 'km_arama'],
      sik: ['km_cmk', 'km_tck', 'km_adli_kolluk', 'km_toplanti_gosteri', 'km_silah', 'km_6284', 'km_kimlik_bildirme', 'km_ktk'],
      tamamlayici: ['km_kolluk_disiplin', 'km_etik', 'km_dmk', 'km_terorle_mucadele'],
      sinavlar: ['guv_polis_okullari']),
  KollukRol('pomem_aday',
      temel: ['km_polis_sinav', 'km_polis_akademisi', 'km_pvsk', 'km_emniyet_teskilat', 'km_gozalti', 'km_arama'],
      sik: ['km_cmk', 'km_tck', 'km_adli_kolluk', 'km_toplanti_gosteri', 'km_silah', 'km_6284', 'km_kimlik_bildirme'],
      tamamlayici: ['km_kolluk_disiplin', 'km_etik', 'km_dmk', 'km_ktk', 'km_terorle_mucadele']),
  KollukRol('jandarma',
      temel: ['km_jandarma', 'km_jandarma_yonetmelik', 'km_gozalti', 'km_arama', 'km_adli_kolluk', 'km_cmk'],
      sik: ['km_koy_kanunu', 'km_il_idaresi', 'km_silah', 'km_6284', 'km_kacakcilik', 'km_terorle_mucadele', 'km_ktk', 'km_tck', 'km_zilyetlik'],
      tamamlayici: ['km_jsga', 'km_tsk_disiplin', 'km_askeri_ceza', 'km_ic_hizmet', 'km_askeri_yasak', 'km_kolluk_disiplin', 'km_kolluk_gozetim'],
      sinavlar: ['guv_jsga', 'guv_jandarma_astsubay']),
  KollukRol('sahil',
      temel: ['km_sahil_guvenlik', 'km_gozalti', 'km_arama', 'km_adli_kolluk', 'km_cmk'],
      sik: ['km_kacakcilik', 'km_yukk', 'km_yukk_yonetmelik', 'km_insan_ticareti', 'km_pasaport', 'km_uyusturucu', 'km_askeri_yasak', 'km_tck'],
      tamamlayici: ['km_jsga', 'km_jandarma', 'km_tsk_disiplin', 'km_askeri_ceza', 'km_kolluk_gozetim']),
  KollukRol('bekci',
      temel: ['km_bekci', 'km_bekci_yonetmelik', 'km_pvsk', 'km_gozalti', 'km_arama'],
      sik: ['km_kimlik_bildirme', 'km_kabahatler', 'km_6284', 'km_cocuk_koruma', 'km_toplanti_gosteri', 'km_silah'],
      tamamlayici: ['km_emniyet_teskilat', 'km_kolluk_disiplin', 'km_etik', 'km_dmk', 'km_tck'],
      sinavlar: ['guv_bekci']),
  KollukRol('ozel_guvenlik',
      temel: ['km_ozel_guvenlik', 'km_ozel_guvenlik_yonetmelik', 'km_arama', 'km_silah', 'km_silah_yonetmelik'],
      sik: ['km_tck', 'km_cmk', 'km_kabahatler', 'km_sporda_siddet', 'km_sporda_siddet_yonetmelik', 'km_kvkk'],
      tamamlayici: ['km_6284', 'km_etik', 'km_kimlik_bildirme', 'km_sivil_savunma'],
      sinavlar: ['guv_ozel_guvenlik']),
  KollukRol('tsk',
      temel: ['km_tsk_disiplin', 'km_tsk_personel', 'km_ic_hizmet', 'km_ic_hizmet_yonetmelik', 'km_askeri_ceza'],
      sik: ['km_askeralma', 'km_uzman_erbas', 'km_sozlesmeli_er', 'km_askeri_yasak'],
      tamamlayici: ['km_jandarma', 'km_terorle_mucadele', 'km_ohal', 'km_sivil_savunma', 'km_dmk'],
      sinavlar: ['guv_msu', 'guv_amyo', 'guv_uzman_cavus', 'guv_tsk_terfi', 'guv_korucu']),
  KollukRol('gumruk',
      temel: ['km_kacakcilik', 'km_uyusturucu', 'km_aklama', 'km_cmk', 'km_arama'],
      sik: ['km_teror_finansman', 'km_pasaport', 'km_yukk', 'km_insan_ticareti', 'km_tck', 'km_silah'],
      tamamlayici: ['km_dmk', 'km_mal_bildirimi', 'km_etik', 'km_memur_yargilama'],
      sinavlar: ['guv_gumruk']),
  KollukRol('infaz',
      temel: ['km_infaz', 'km_cmk', 'km_tck', 'km_gozalti'],
      sik: ['km_cocuk_koruma', 'km_terorle_mucadele', 'km_uyusturucu', 'km_6284', 'km_tanik_koruma'],
      tamamlayici: ['km_dmk', 'km_etik', 'km_mal_bildirimi', 'km_bilgi_edinme', 'km_dilekce', 'km_memur_yargilama'],
      sinavlar: ['guv_infaz']),
  KollukRol('terfi',
      temel: ['km_emniyet_rutbe', 'km_emniyet_teskilat', 'km_kolluk_disiplin', 'km_dmk', 'km_resmi_yazisma', 'km_pa_amirler'],
      sik: ['km_cmk', 'km_tck', 'km_pvsk', 'km_gozalti', 'km_bilgi_edinme', 'km_dilekce', 'km_etik', 'km_mal_bildirimi'],
      tamamlayici: ['km_kolluk_gozetim', 'km_memur_yargilama', 'km_kvkk', 'km_terorle_mucadele'],
      sinavlar: ['guv_komiser_terfi']),
];

KollukRol kollukRol(String id) => kollukRolleri.firstWhere((r) => r.id == id, orElse: () => kollukRolleri.first);

/// Kayıtlı rol yoksa etkin sınava göre seçilir (yoksa polis).
String varsayilanRol(String activeExam) {
  for (final r in kollukRolleri) {
    if (r.sinavlar.contains(activeExam)) return r.id;
  }
  return kollukRolleri.first.id;
}

// ---------------------------------------------------------------------------
// Saha kartları
// ---------------------------------------------------------------------------

/// Konu özetinden bir bölüm: konu kimliği + bölüm başlığının başı.
class SahaRef {
  final String topicId;
  final String baslik;
  const SahaRef(this.topicId, this.baslik);
}

/// Görevde en çok başvurulan durumlar; her biri konu özetlerinden seçilmiş bölümlerdir.
class SahaKarti {
  final String id;
  final List<SahaRef> refs;
  const SahaKarti(this.id, this.refs);

  /// Çözülen bölümler (konu, özet bölümü); bulunamayan atlanır.
  List<(Topic, SummaryPart)> get bolumler => [
        for (final r in refs)
          if (Content.topic(r.topicId) case final t?)
            if (t.summary.where((s) => s.heading.startsWith(r.baslik)).firstOrNull case final s?) (t, s),
      ];

  /// İlgili konular (tekrarsız).
  List<Topic> get konular {
    final seen = <String>{};
    return [for (final (t, _) in bolumler) if (seen.add(t.id)) t];
  }
}

const sahaKartlari = <SahaKarti>[
  SahaKarti('durdurma', [
    SahaRef('km_pvsk', 'Durdurma ve kimlik sorma'),
    SahaRef('km_arama', 'Durdurma ve kontrol'),
    SahaRef('km_bekci', 'Durdurma, kimlik sorma'),
    SahaRef('km_pvsk', 'Parmak izi'),
  ]),
  SahaKarti('yakalama', [
    SahaRef('km_gozalti', 'Kavramlar'),
    SahaRef('km_gozalti', 'Yakalama yetkisi'),
    SahaRef('km_pvsk', 'Yakalama'),
    SahaRef('km_gozalti', 'Haber verme ve sağlık'),
    SahaRef('km_gozalti', 'Gözaltı süresi'),
    SahaRef('km_gozalti', 'Nezarethane'),
    SahaRef('km_gozalti', 'Çocuklar'),
  ]),
  SahaKarti('ifade', [
    SahaRef('km_gozalti', 'Müdafi ve ifade'),
    SahaRef('km_cmk', 'İfade alma ve müdafi'),
    SahaRef('km_cmk', 'Soruşturma ve adli kolluk'),
    SahaRef('km_adli_kolluk', 'Görev ve yetkiler'),
  ]),
  SahaKarti('arama', [
    SahaRef('km_arama', 'Kavramlar'),
    SahaRef('km_arama', 'Adlî arama kararı'),
    SahaRef('km_arama', 'Önleme araması'),
    SahaRef('km_pvsk', 'Önleme araması'),
    SahaRef('km_arama', 'Özel aramalar'),
    SahaRef('km_arama', 'Arama usulü ve zamanı'),
    SahaRef('km_cmk', 'El koyma ve gizli tedbirler'),
  ]),
  SahaKarti('zor', [
    SahaRef('km_pvsk', 'Zor ve silah'),
    SahaRef('km_bekci', 'Adli görev, zor ve silah'),
    SahaRef('km_ozel_guvenlik', 'Yetkiler ve görev alanı'),
  ]),
  SahaKarti('aile', [
    SahaRef('km_6284', 'Mülki amirin koruyucu tedbirleri'),
    SahaRef('km_6284', 'Hâkimin tedbirleri'),
    SahaRef('km_6284', 'Kolluk, takip ve zorlama hapsi'),
    SahaRef('km_cocuk_koruma', 'Soruşturma ve kolluk işlemleri'),
    SahaRef('km_cocuk_koruma', 'Koruyucu ve destekleyici tedbirler'),
  ]),
  SahaKarti('toplanti', [
    SahaRef('km_toplanti_gosteri', 'Düzenleme kurulu ve bildirim'),
    SahaRef('km_toplanti_gosteri', 'Yasak yerler'),
    SahaRef('km_toplanti_gosteri', 'Dağıtma ve cezalar'),
  ]),
  SahaKarti('silah', [
    SahaRef('km_silah', 'Ruhsat ve izin'),
    SahaRef('km_silah', 'Ruhsat sahibinin yükümlülükleri'),
    SahaRef('km_silah', 'Silah taşınamayacak yerler'),
    SahaRef('km_silah', 'Bıçak suçları'),
  ]),
  SahaKarti('trafik', [
    SahaRef('km_ktk', 'Görevli kuruluşlar'),
    SahaRef('km_ktk', 'Kurallara uyma sırası'),
    SahaRef('km_ktk', 'Geçiş üstünlüğü ve kazalar'),
    SahaRef('km_ktk', 'Yaptırımların uygulanması'),
  ]),
  SahaKarti('yabanci', [
    SahaRef('km_yukk', 'Giriş, belge kontrolü'),
    SahaRef('km_yukk', 'Sınır dışı etme'),
    SahaRef('km_yukk', 'İdari gözetim'),
    SahaRef('km_yukk', 'Amaç, tanımlar ve geri gönderme yasağı'),
  ]),
  SahaKarti('kimlik', [
    SahaRef('km_kimlik_bildirme', 'İşletici ve çalışan bildirimi'),
    SahaRef('km_kimlik_bildirme', 'Diğer iş yerleri'),
    SahaRef('km_kimlik_bildirme', 'Elektronik bildirim'),
    SahaRef('km_pvsk', 'Umuma açık yerler'),
  ]),
];

// ---------------------------------------------------------------------------
// Süreler ve sayılar
// ---------------------------------------------------------------------------

final _sureRe = RegExp(
  r'(\d+|\(\d+\)|\b(?:bir|iki|üç|dört|beş|altı|yedi|sekiz|dokuz|on|yirmi|otuz|kırk|elli|altmış|yetmiş|seksen|doksan|yüz)) ?(?:iş )?(saat|gün|hafta|ay|yıl|dakika)(?![a-zçğıöşü]{3,})',
  caseSensitive: false,
);

/// Madde kartı metnini cümlelere böler (fıkra numaraları ve kaynak notu çıkarılır).
List<String> _cumleler(String s) => [
      for (final c in s.replaceAll(RegExp(r'\s*\([^()]*m\. [^()]*\)\s*$'), '').split(RegExp(r'(?<=[.;:])\s+(?=\(\d+\)|[A-ZÇĞİÖŞÜ])')))
        if (c.replaceFirst(RegExp(r'^\(\d+\)\s*'), '').trim() case final t when t.length > 20) t,
    ];

/// İçinde süre geçen bilgi (hap kartı ya da "Sınavda çıkar" maddesi).
class SureBilgi {
  final Topic topic;
  final String baslik; // hap ön yüzü; madde ise boş
  final String metin;
  const SureBilgi(this.topic, this.baslik, this.metin);
}

/// Mevzuat konularındaki süre içeren hap kartları ve "Sınavda çıkar" maddeleri.
List<SureBilgi> kollukSureleri() => [
      for (final t in kollukMevzuatKonulari) ...[
        for (final h in t.haps)
          if (!h.madde && (_sureRe.hasMatch(h.back) || _sureRe.hasMatch(h.front))) SureBilgi(t, h.front, h.back),
        for (final h in t.haps)
          if (h.madde)
            for (final c in _cumleler(h.back))
              if (_sureRe.hasMatch(c)) SureBilgi(t, h.front, c),
        for (final m in t.mustKnow)
          if (_sureRe.hasMatch(m)) SureBilgi(t, '', m),
      ],
    ];

// ---------------------------------------------------------------------------
// Testler
// ---------------------------------------------------------------------------

/// Konulardan karışık sorular (mevzuat değişikliğiyle geçersiz olanlar hariç).
/// [seed] verilirse sıra sabittir (testler).
List<Question> kollukKarma(Iterable<Topic> topics, int count, {int? seed}) {
  final all = validQuestions([for (final t in topics) ...t.questions]);
  all.shuffle(seed == null ? null : Random(seed));
  return all.take(count).toList();
}
