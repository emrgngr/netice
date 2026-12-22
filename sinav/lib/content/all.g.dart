// Üretildi: tool/icerik/uret.py
import '../core/models.dart';
import 'tarih.g.dart';
import 'cografya.g.dart';
import 'vatandaslik.g.dart';
import 'turkce.g.dart';
import 'lgs_turkce.g.dart';
import 'matematik.g.dart';
import 'lgs_matematik.g.dart';
import 'matematik_5.g.dart';
import 'fen_5.g.dart';
import 'sosyal_5.g.dart';
import 'turkce_5.g.dart';
import 'matematik_6.g.dart';
import 'turkce_6.g.dart';
import 'fen_6.g.dart';
import 'sosyal_6.g.dart';
import 'turkce_7.g.dart';
import 'matematik_7.g.dart';
import 'fen_7.g.dart';
import 'sosyal_7.g.dart';
import 'iktisat.g.dart';
import 'maliye.g.dart';
import 'isletme.g.dart';
import 'muhasebe.g.dart';
import 'calisma_ekonomisi.g.dart';
import 'istatistik.g.dart';
import 'kamu_yonetimi.g.dart';
import 'uluslararasi_iliskiler.g.dart';
import 'hukuk_alan.g.dart';
import 'matematik_ayt.g.dart';
import 'edebiyat.g.dart';
import 'fizik.g.dart';
import 'fizik_ayt.g.dart';
import 'kimya.g.dart';
import 'kimya_ayt.g.dart';
import 'biyoloji.g.dart';
import 'biyoloji_ayt.g.dart';
import 'tarih_ayt.g.dart';
import 'cografya_ayt.g.dart';
import 'fen.g.dart';
import 'inkilap.g.dart';
import 'din.g.dart';
import 'din_lise.g.dart';
import 'din_ayt.g.dart';
import 'kolluk.g.dart';
import 'kmev_teskilat.g.dart';
import 'kmev_yonetmelik.g.dart';
import 'kmev_ceza.g.dart';
import 'kmev_kamu.g.dart';
import 'kmev_yabanci.g.dart';
import 'kmev_trafik.g.dart';
import 'kmev_personel.g.dart';
import 'kmev_askeri.g.dart';
import 'askeri.g.dart';
import 'misyon.g.dart';
import 'mulakat.g.dart';
import 'hukuk.g.dart';
import 'tip_temel.g.dart';
import 'tus_anatomi.g.dart';
import 'tus_histoloji_embriyoloji.g.dart';
import 'tus_fizyoloji.g.dart';
import 'tus_biyokimya.g.dart';
import 'tus_mikrobiyoloji.g.dart';
import 'tus_patoloji.g.dart';
import 'tus_farmakoloji.g.dart';
import 'tus_dahiliye.g.dart';
import 'tus_pediatri.g.dart';
import 'tus_cerrahi.g.dart';
import 'tus_kucuk_stajlar.g.dart';
import 'tus_kadin_dogum.g.dart';
import 'dus_temel.g.dart';
import 'dus_klinik.g.dart';
import 'grammar.g.dart';
import 'vocabulary.g.dart';
import 'reading.g.dart';
import 'almanca.g.dart';
import 'fransizca.g.dart';
import 'arapca.g.dart';
import 'rusca.g.dart';
import 'japonca.g.dart';
import 'portekizce.g.dart';
import 'farsca.g.dart';
import 'yunanca.g.dart';
import 'bulgarca.g.dart';
import 'cince.g.dart';
import 'korece.g.dart';
import 'hollandaca.g.dart';
import 'trafik.g.dart';
import 'ilkyardim.g.dart';
import 'motor.g.dart';
import 'trafik_adabi.g.dart';
import 'ae_almanca.g.dart';
import 'ae_arapca.g.dart';
import 'ae_biyoloji.g.dart';
import 'ae_cografya.g.dart';
import 'ae_din.g.dart';
import 'ae_edebiyat.g.dart';
import 'ae_fen.g.dart';
import 'ae_fizik.g.dart';
import 'ae_ilk_matematik.g.dart';
import 'ae_kimya.g.dart';
import 'ae_lise_matematik.g.dart';
import 'ae_sosyal.g.dart';
import 'ae_tarih.g.dart';
import 'ae_turkce.g.dart';
import 'arnavutca.g.dart';
import 'beden_egitimi.g.dart';
import 'bilisim.g.dart';
import 'biyoloji_oabt.g.dart';
import 'bosnakca.g.dart';
import 'ceviri_almanca.g.dart';
import 'ceviri_arapca.g.dart';
import 'ceviri_bulgarca.g.dart';
import 'ceviri_cince.g.dart';
import 'ceviri_danimarkaca.g.dart';
import 'ceviri_ermenice.g.dart';
import 'ceviri_farsca.g.dart';
import 'ceviri_fransizca.g.dart';
import 'ceviri_gurcuce.g.dart';
import 'ceviri_hollandaca.g.dart';
import 'ceviri_ingilizce.g.dart';
import 'ceviri_japonca.g.dart';
import 'ceviri_korece.g.dart';
import 'ceviri_lehce.g.dart';
import 'ceviri_macarca.g.dart';
import 'ceviri_portekizce.g.dart';
import 'ceviri_rumence.g.dart';
import 'ceviri_rusca.g.dart';
import 'ceviri_ukraynaca.g.dart';
import 'ceviri_yunanca.g.dart';
import 'cocuk_edebiyati.g.dart';
import 'cografya_oabt.g.dart';
import 'danimarkaca.g.dart';
import 'deutsch.g.dart';
import 'edebiyat_oabt.g.dart';
import 'egitim_bilimleri.g.dart';
import 'ermenice.g.dart';
import 'felsefe.g.dart';
import 'fizik_oabt.g.dart';
import 'genel_kultur.g.dart';
import 'gmat.g.dart';
import 'gorsel_sanatlar.g.dart';
import 'gre_verbal.g.dart';
import 'gsm8k.g.dart';
import 'gurcuce.g.dart';
import 'gutenberg_de.g.dart';
import 'gutenberg_en.g.dart';
import 'gutenberg_es.g.dart';
import 'gutenberg_fr.g.dart';
import 'guvenlik_meslek.g.dart';
import 'ielts.g.dart';
import 'ihl_meslek.g.dart';
import 'ileri_matematik.g.dart';
import 'ingilizce_alan.g.dart';
import 'itfaiye.g.dart';
import 'kimya_oabt.g.dart';
import 'lehce.g.dart';
import 'macarca.g.dart';
import 'meb_mevzuat.g.dart';
import 'muzik.g.dart';
import 'okul_oncesi.g.dart';
import 'ozel_egitim.g.dart';
import 'quant.g.dart';
import 'rehberlik.g.dart';
import 'rumence.g.dart';
import 'sat_math.g.dart';
import 'sat_rw.g.dart';
import 'sinif_alan.g.dart';
import 'sinif_ogretmenligi.g.dart';
import 'sirpca.g.dart';
import 'sosyal_bilimler.g.dart';
import 'tarih_oabt.g.dart';
import 'tatoeba_cmn.g.dart';
import 'tatoeba_deu.g.dart';
import 'tatoeba_fra.g.dart';
import 'tatoeba_ita.g.dart';
import 'tatoeba_jpn.g.dart';
import 'tatoeba_kor.g.dart';
import 'tatoeba_por.g.dart';
import 'tatoeba_rus.g.dart';
import 'tatoeba_spa.g.dart';
import 'toefl.g.dart';
import 'turk_dili.g.dart';
import 'u_ap.g.dart';
import 'u_ar_lugha.g.dart';
import 'u_ar_qudrat.g.dart';
import 'u_ar_sci.g.dart';
import 'u_az.g.dart';
import 'u_br_enem.g.dart';
import 'u_br_oab.g.dart';
import 'u_cambridge.g.dart';
import 'u_de_einb.g.dart';
import 'u_de_fs.g.dart';
import 'u_det.g.dart';
import 'u_es_dil.g.dart';
import 'u_es_exani.g.dart';
import 'u_es_saber.g.dart';
import 'u_fr_brevet.g.dart';
import 'u_fr_code.g.dart';
import 'u_fr_dil.g.dart';
import 'u_id_cpns.g.dart';
import 'u_id_utbk.g.dart';
import 'u_in_biology.g.dart';
import 'u_in_chemistry.g.dart';
import 'u_in_gate.g.dart';
import 'u_in_gs.g.dart';
import 'u_in_math.g.dart';
import 'u_in_physics.g.dart';
import 'u_it.g.dart';
import 'u_it_dil.g.dart';
import 'u_ja.g.dart';
import 'u_ja_dil.g.dart';
import 'u_ko.g.dart';
import 'u_ko_dil.g.dart';
import 'u_lgs_ingilizce.g.dart';
import 'u_lsat.g.dart';
import 'u_mcat.g.dart';
import 'u_pt_dil.g.dart';
import 'u_pte.g.dart';
import 'u_ru.g.dart';
import 'u_ru_dil.g.dart';
import 'u_testas.g.dart';
import 'u_toeic.g.dart';
import 'u_yds_ar.g.dart';
import 'u_yds_bg.g.dart';
import 'u_yds_bs.g.dart';
import 'u_yds_da.g.dart';
import 'u_yds_de.g.dart';
import 'u_yds_el.g.dart';
import 'u_yds_fa.g.dart';
import 'u_yds_fr.g.dart';
import 'u_yds_gramer.g.dart';
import 'u_yds_gramer2.g.dart';
import 'u_yds_hu.g.dart';
import 'u_yds_hy.g.dart';
import 'u_yds_ja.g.dart';
import 'u_yds_ka.g.dart';
import 'u_yds_ko.g.dart';
import 'u_yds_nl.g.dart';
import 'u_yds_pl.g.dart';
import 'u_yds_pt.g.dart';
import 'u_yds_ro.g.dart';
import 'u_yds_ru.g.dart';
import 'u_yds_sq.g.dart';
import 'u_yds_sr.g.dart';
import 'u_yds_tipler.g.dart';
import 'u_yds_tipler2.g.dart';
import 'u_yds_uk.g.dart';
import 'u_yds_zh.g.dart';
import 'u_yokdil_alan.g.dart';
import 'u_zh.g.dart';
import 'u_zh_dil.g.dart';
import 'ukraynaca.g.dart';
import 'us_civics.g.dart';
import 'yer_gok_bilimleri.g.dart';

/// Uygulamadaki tüm dersler.
const allSubjects = <Subject>[
  subject_tarih,
  subject_cografya,
  subject_vatandaslik,
  subject_turkce,
  subject_lgs_turkce,
  subject_matematik,
  subject_lgs_matematik,
  subject_matematik_5,
  subject_fen_5,
  subject_sosyal_5,
  subject_turkce_5,
  subject_matematik_6,
  subject_turkce_6,
  subject_fen_6,
  subject_sosyal_6,
  subject_turkce_7,
  subject_matematik_7,
  subject_fen_7,
  subject_sosyal_7,
  subject_iktisat,
  subject_maliye,
  subject_isletme,
  subject_muhasebe,
  subject_calisma_ekonomisi,
  subject_istatistik,
  subject_kamu_yonetimi,
  subject_uluslararasi_iliskiler,
  subject_hukuk_alan,
  subject_matematik_ayt,
  subject_edebiyat,
  subject_fizik,
  subject_fizik_ayt,
  subject_kimya,
  subject_kimya_ayt,
  subject_biyoloji,
  subject_biyoloji_ayt,
  subject_tarih_ayt,
  subject_cografya_ayt,
  subject_fen,
  subject_inkilap,
  subject_din,
  subject_din_lise,
  subject_din_ayt,
  subject_kolluk,
  subject_kmev_teskilat,
  subject_kmev_yonetmelik,
  subject_kmev_ceza,
  subject_kmev_kamu,
  subject_kmev_yabanci,
  subject_kmev_trafik,
  subject_kmev_personel,
  subject_kmev_askeri,
  subject_askeri,
  subject_misyon,
  subject_mulakat,
  subject_hukuk,
  subject_tip_temel,
  subject_tus_anatomi,
  subject_tus_histoloji_embriyoloji,
  subject_tus_fizyoloji,
  subject_tus_biyokimya,
  subject_tus_mikrobiyoloji,
  subject_tus_patoloji,
  subject_tus_farmakoloji,
  subject_tus_dahiliye,
  subject_tus_pediatri,
  subject_tus_cerrahi,
  subject_tus_kucuk_stajlar,
  subject_tus_kadin_dogum,
  subject_dus_temel,
  subject_dus_klinik,
  subject_grammar,
  subject_vocabulary,
  subject_reading,
  subject_almanca,
  subject_fransizca,
  subject_arapca,
  subject_rusca,
  subject_japonca,
  subject_portekizce,
  subject_farsca,
  subject_yunanca,
  subject_bulgarca,
  subject_cince,
  subject_korece,
  subject_hollandaca,
  subject_trafik,
  subject_ilkyardim,
  subject_motor,
  subject_trafik_adabi,
  subject_ae_almanca,
  subject_ae_arapca,
  subject_ae_biyoloji,
  subject_ae_cografya,
  subject_ae_din,
  subject_ae_edebiyat,
  subject_ae_fen,
  subject_ae_fizik,
  subject_ae_ilk_matematik,
  subject_ae_kimya,
  subject_ae_lise_matematik,
  subject_ae_sosyal,
  subject_ae_tarih,
  subject_ae_turkce,
  subject_arnavutca,
  subject_beden_egitimi,
  subject_bilisim,
  subject_biyoloji_oabt,
  subject_bosnakca,
  subject_ceviri_almanca,
  subject_ceviri_arapca,
  subject_ceviri_bulgarca,
  subject_ceviri_cince,
  subject_ceviri_danimarkaca,
  subject_ceviri_ermenice,
  subject_ceviri_farsca,
  subject_ceviri_fransizca,
  subject_ceviri_gurcuce,
  subject_ceviri_hollandaca,
  subject_ceviri_ingilizce,
  subject_ceviri_japonca,
  subject_ceviri_korece,
  subject_ceviri_lehce,
  subject_ceviri_macarca,
  subject_ceviri_portekizce,
  subject_ceviri_rumence,
  subject_ceviri_rusca,
  subject_ceviri_ukraynaca,
  subject_ceviri_yunanca,
  subject_cocuk_edebiyati,
  subject_cografya_oabt,
  subject_danimarkaca,
  subject_deutsch,
  subject_edebiyat_oabt,
  subject_egitim_bilimleri,
  subject_ermenice,
  subject_felsefe,
  subject_fizik_oabt,
  subject_genel_kultur,
  subject_gmat,
  subject_gorsel_sanatlar,
  subject_gre_verbal,
  subject_gsm8k,
  subject_gurcuce,
  subject_gutenberg_de,
  subject_gutenberg_en,
  subject_gutenberg_es,
  subject_gutenberg_fr,
  subject_guvenlik_meslek,
  subject_ielts,
  subject_ihl_meslek,
  subject_ileri_matematik,
  subject_ingilizce_alan,
  subject_itfaiye,
  subject_kimya_oabt,
  subject_lehce,
  subject_macarca,
  subject_meb_mevzuat,
  subject_muzik,
  subject_okul_oncesi,
  subject_ozel_egitim,
  subject_quant,
  subject_rehberlik,
  subject_rumence,
  subject_sat_math,
  subject_sat_rw,
  subject_sinif_alan,
  subject_sinif_ogretmenligi,
  subject_sirpca,
  subject_sosyal_bilimler,
  subject_tarih_oabt,
  subject_tatoeba_cmn,
  subject_tatoeba_deu,
  subject_tatoeba_fra,
  subject_tatoeba_ita,
  subject_tatoeba_jpn,
  subject_tatoeba_kor,
  subject_tatoeba_por,
  subject_tatoeba_rus,
  subject_tatoeba_spa,
  subject_toefl,
  subject_turk_dili,
  subject_u_ap,
  subject_u_ar_lugha,
  subject_u_ar_qudrat,
  subject_u_ar_sci,
  subject_u_az,
  subject_u_br_enem,
  subject_u_br_oab,
  subject_u_cambridge,
  subject_u_de_einb,
  subject_u_de_fs,
  subject_u_det,
  subject_u_es_dil,
  subject_u_es_exani,
  subject_u_es_saber,
  subject_u_fr_brevet,
  subject_u_fr_code,
  subject_u_fr_dil,
  subject_u_id_cpns,
  subject_u_id_utbk,
  subject_u_in_biology,
  subject_u_in_chemistry,
  subject_u_in_gate,
  subject_u_in_gs,
  subject_u_in_math,
  subject_u_in_physics,
  subject_u_it,
  subject_u_it_dil,
  subject_u_ja,
  subject_u_ja_dil,
  subject_u_ko,
  subject_u_ko_dil,
  subject_u_lgs_ingilizce,
  subject_u_lsat,
  subject_u_mcat,
  subject_u_pt_dil,
  subject_u_pte,
  subject_u_ru,
  subject_u_ru_dil,
  subject_u_testas,
  subject_u_toeic,
  subject_u_yds_ar,
  subject_u_yds_bg,
  subject_u_yds_bs,
  subject_u_yds_da,
  subject_u_yds_de,
  subject_u_yds_el,
  subject_u_yds_fa,
  subject_u_yds_fr,
  subject_u_yds_gramer,
  subject_u_yds_gramer2,
  subject_u_yds_hu,
  subject_u_yds_hy,
  subject_u_yds_ja,
  subject_u_yds_ka,
  subject_u_yds_ko,
  subject_u_yds_nl,
  subject_u_yds_pl,
  subject_u_yds_pt,
  subject_u_yds_ro,
  subject_u_yds_ru,
  subject_u_yds_sq,
  subject_u_yds_sr,
  subject_u_yds_tipler,
  subject_u_yds_tipler2,
  subject_u_yds_uk,
  subject_u_yds_zh,
  subject_u_yokdil_alan,
  subject_u_zh,
  subject_u_zh_dil,
  subject_ukraynaca,
  subject_us_civics,
  subject_yer_gok_bilimleri,
];
