import '../content/all.g.dart';
import 'flavor.dart';
import 'models.dart';

/// Sınav kataloğu ve içerik (KPSS GY-GK, YDS/YÖKDİL/YDT: İngilizce, Almanca, Fransızca, Arapça, Rusça).
///
/// Sorular Netice Sınav için özgün yazılmıştır; ÖSYM/MEB soruları kopyalanmaz.
/// Diğer sınavların içeriği sonraki paketlerle gelir; sınav listesinde
/// "İçerik yakında" olarak görünür ama geri sayım, hedef ve odak modu çalışır.
/// Sınav listesinde bir grup (ör. "Kamu", "İngilizce yeterlik", "Almanya").
class ExamGroup {
  final String key;
  final String title; // Türkçe kaynak; tr() ile gösterilir
  final List<Exam> exams;
  final String? region; // ülke grubu ise ülke kodu (bayrak için)
  const ExamGroup(this.key, this.title, this.exams, {this.region});
}

/// Sınav listesinin üç ana bölümünden biri.
class ExamSection {
  final String key; // ulusal, uluslararasi, diger
  final String title;
  final List<ExamGroup> groups;
  const ExamSection(this.key, this.title, this.groups);
}

class Content {
  Content._();

  /// Bu uygulamada gösterilen sınavlar (Netice Kolluk'ta yalnız kolluk sınavları).
  static final List<Exam> exams = AppFlavor.kolluk ? [for (final e in allExams) if (e.group == AppFlavor.kollukGroup) e] : allExams;

  /// Kataloğun tamamı.
  static const allExams = <Exam>[
    Exam(id: 'kpss_lisans', name: 'KPSS GY-GK (Lisans)', group: 'Kamu', detail: 'Genel Yetenek + Genel Kültür', questionCount: 120, minutes: 130, usualMonth: 7, subjectIds: _kpss),
    Exam(id: 'kpss_onlisans', name: 'KPSS GY-GK (Ön lisans)', group: 'Kamu', detail: 'Genel Yetenek + Genel Kültür', questionCount: 120, minutes: 130, usualMonth: 10, subjectIds: _kpss),
    Exam(id: 'kpss_ortaogretim', name: 'KPSS GY-GK (Ortaöğretim)', group: 'Kamu', detail: 'Genel Yetenek + Genel Kültür', questionCount: 120, minutes: 130, usualMonth: 10, subjectIds: _kpss),
    Exam(id: 'yds', name: 'YDS İngilizce', group: 'Dil', detail: 'Dil bilgisi, kelime, okuma', questionCount: 80, minutes: 180, usualMonth: 4, subjectIds: _yds),
    Exam(id: 'yokdil', name: 'YÖKDİL İngilizce', group: 'Dil', detail: 'Fen, sağlık, sosyal alanları', questionCount: 80, minutes: 180, usualMonth: 3, subjectIds: _yokdil),
    Exam(id: 'yds_almanca', name: 'YDS Almanca', group: 'Dil', detail: 'Dil bilgisi, kelime, okuma, çeviri', questionCount: 80, minutes: 180, usualMonth: 4, subjectIds: ['almanca', 'ceviri_almanca', 'gutenberg_de', 'u_yds_de']),
    Exam(id: 'yds_fransizca', name: 'YDS Fransızca', group: 'Dil', detail: 'Dil bilgisi, kelime, okuma, çeviri', questionCount: 80, minutes: 180, usualMonth: 4, subjectIds: ['fransizca', 'ceviri_fransizca', 'gutenberg_fr', 'u_yds_fr']),
    Exam(id: 'yds_arapca', name: 'YDS Arapça', group: 'Dil', detail: 'Dil bilgisi, kelime, okuma, çeviri', questionCount: 80, minutes: 180, usualMonth: 4, subjectIds: ['arapca', 'ceviri_arapca', 'u_yds_ar']),
    Exam(id: 'yds_rusca', name: 'YDS Rusça', group: 'Dil', detail: 'Dil bilgisi, kelime, okuma, çeviri', questionCount: 80, minutes: 180, usualMonth: 4, subjectIds: ['rusca', 'ceviri_rusca', 'u_yds_ru']),
    Exam(id: 'yokdil_almanca', name: 'YÖKDİL Almanca', group: 'Dil', detail: 'Fen, sağlık, sosyal alanları', questionCount: 80, minutes: 180, usualMonth: 3, subjectIds: ['almanca', 'ceviri_almanca', 'gutenberg_de', 'u_yds_de']),
    Exam(id: 'yokdil_fransizca', name: 'YÖKDİL Fransızca', group: 'Dil', detail: 'Fen, sağlık, sosyal alanları', questionCount: 80, minutes: 180, usualMonth: 3, subjectIds: ['fransizca', 'ceviri_fransizca', 'gutenberg_fr', 'u_yds_fr']),
    Exam(id: 'yokdil_arapca', name: 'YÖKDİL Arapça', group: 'Dil', detail: 'Fen, sağlık, sosyal alanları', questionCount: 80, minutes: 180, usualMonth: 3, subjectIds: ['arapca', 'ceviri_arapca', 'u_yds_ar']),
    Exam(id: 'yokdil_rusca', name: 'YÖKDİL Rusça', group: 'Dil', detail: 'Fen, sağlık, sosyal alanları', questionCount: 80, minutes: 180, usualMonth: 3, subjectIds: ['rusca', 'ceviri_rusca', 'u_yds_ru']),
    Exam(id: 'ydt_almanca', name: 'YKS YDT Almanca', group: 'Üniversite', detail: 'Yabancı Dil Testi', questionCount: 80, minutes: 120, usualMonth: 6, subjectIds: ['almanca', 'ceviri_almanca', 'gutenberg_de']),
    Exam(id: 'ydt_fransizca', name: 'YKS YDT Fransızca', group: 'Üniversite', detail: 'Yabancı Dil Testi', questionCount: 80, minutes: 120, usualMonth: 6, subjectIds: ['fransizca', 'ceviri_fransizca', 'gutenberg_fr']),
    Exam(id: 'ydt_arapca', name: 'YKS YDT Arapça', group: 'Üniversite', detail: 'Yabancı Dil Testi', questionCount: 80, minutes: 120, usualMonth: 6, subjectIds: ['arapca', 'ceviri_arapca']),
    Exam(id: 'ydt_rusca', name: 'YKS YDT Rusça', group: 'Üniversite', detail: 'Yabancı Dil Testi', questionCount: 80, minutes: 120, usualMonth: 6, subjectIds: ['rusca', 'ceviri_rusca']),
    Exam(id: 'yds_arnavutca', name: 'YDS Arnavutça', group: 'Dil', detail: 'YDS: yazılı çeviri sınavı (Türkçe ↔ dil)', questionCount: 80, minutes: 180, usualMonth: 4, subjectIds: ['arnavutca', 'u_yds_sq']),
    Exam(id: 'yds_bosnakca', name: 'YDS Boşnakça', group: 'Dil', detail: 'YDS: yazılı çeviri sınavı (Türkçe ↔ dil)', questionCount: 80, minutes: 180, usualMonth: 4, subjectIds: ['bosnakca', 'u_yds_bs']),
    Exam(id: 'yds_cince', name: 'YDS Çince', group: 'Dil', detail: 'YDS: yazılı çeviri sınavı (Türkçe ↔ dil)', questionCount: 80, minutes: 180, usualMonth: 4, subjectIds: ['cince', 'ceviri_cince', 'u_yds_zh']),
    Exam(id: 'yds_danimarkaca', name: 'YDS Danimarkaca', group: 'Dil', detail: 'YDS: yazılı çeviri sınavı (Türkçe ↔ dil)', questionCount: 80, minutes: 180, usualMonth: 4, subjectIds: ['danimarkaca', 'ceviri_danimarkaca', 'u_yds_da']),
    Exam(id: 'yds_ermenice', name: 'YDS Ermenice', group: 'Dil', detail: 'YDS: yazılı çeviri sınavı (Türkçe ↔ dil)', questionCount: 80, minutes: 180, usualMonth: 4, subjectIds: ['ermenice', 'ceviri_ermenice', 'u_yds_hy']),
    Exam(id: 'yds_gurcuce', name: 'YDS Gürcüce', group: 'Dil', detail: 'YDS: yazılı çeviri sınavı (Türkçe ↔ dil)', questionCount: 80, minutes: 180, usualMonth: 4, subjectIds: ['gurcuce', 'ceviri_gurcuce', 'u_yds_ka']),
    Exam(id: 'yds_hollandaca', name: 'YDS Hollandaca', group: 'Dil', detail: 'YDS: yazılı çeviri sınavı (Türkçe ↔ dil)', questionCount: 80, minutes: 180, usualMonth: 4, subjectIds: ['hollandaca', 'ceviri_hollandaca', 'u_yds_nl']),
    Exam(id: 'yds_japonca', name: 'YDS Japonca', group: 'Dil', detail: 'YDS: yazılı çeviri sınavı (Türkçe ↔ dil)', questionCount: 80, minutes: 180, usualMonth: 4, subjectIds: ['japonca', 'ceviri_japonca', 'u_yds_ja']),
    Exam(id: 'yds_korece', name: 'YDS Korece', group: 'Dil', detail: 'YDS: yazılı çeviri sınavı (Türkçe ↔ dil)', questionCount: 80, minutes: 180, usualMonth: 4, subjectIds: ['korece', 'ceviri_korece', 'u_yds_ko']),
    Exam(id: 'yds_lehce', name: 'YDS Lehçe', group: 'Dil', detail: 'YDS: yazılı çeviri sınavı (Türkçe ↔ dil)', questionCount: 80, minutes: 180, usualMonth: 4, subjectIds: ['lehce', 'ceviri_lehce', 'u_yds_pl']),
    Exam(id: 'yds_macarca', name: 'YDS Macarca', group: 'Dil', detail: 'YDS: yazılı çeviri sınavı (Türkçe ↔ dil)', questionCount: 80, minutes: 180, usualMonth: 4, subjectIds: ['macarca', 'ceviri_macarca', 'u_yds_hu']),
    Exam(id: 'yds_portekizce', name: 'YDS Portekizce', group: 'Dil', detail: 'YDS: yazılı çeviri sınavı (Türkçe ↔ dil)', questionCount: 80, minutes: 180, usualMonth: 4, subjectIds: ['portekizce', 'ceviri_portekizce', 'u_yds_pt']),
    Exam(id: 'yds_rumence', name: 'YDS Rumence', group: 'Dil', detail: 'YDS: yazılı çeviri sınavı (Türkçe ↔ dil)', questionCount: 80, minutes: 180, usualMonth: 4, subjectIds: ['rumence', 'ceviri_rumence', 'u_yds_ro']),
    Exam(id: 'yds_sirpca', name: 'YDS Sırpça', group: 'Dil', detail: 'YDS: yazılı çeviri sınavı (Türkçe ↔ dil)', questionCount: 80, minutes: 180, usualMonth: 4, subjectIds: ['sirpca', 'u_yds_sr']),
    Exam(id: 'yds_ukraynaca', name: 'YDS Ukraynaca', group: 'Dil', detail: 'YDS: yazılı çeviri sınavı (Türkçe ↔ dil)', questionCount: 80, minutes: 180, usualMonth: 4, subjectIds: ['ukraynaca', 'ceviri_ukraynaca', 'u_yds_uk']),
    Exam(id: 'yds_farsca', name: 'YDS Farsça', group: 'Dil', detail: 'Çeviri soruları', questionCount: 80, minutes: 180, usualMonth: 4, subjectIds: ['farsca', 'ceviri_farsca', 'u_yds_fa']),
    Exam(id: 'yds_yunanca', name: 'YDS Yunanca', group: 'Dil', detail: 'Çeviri soruları', questionCount: 80, minutes: 180, usualMonth: 4, subjectIds: ['yunanca', 'ceviri_yunanca', 'u_yds_el']),
    Exam(id: 'yds_bulgarca', name: 'YDS Bulgarca', group: 'Dil', detail: 'Çeviri soruları', questionCount: 80, minutes: 180, usualMonth: 4, subjectIds: ['bulgarca', 'ceviri_bulgarca', 'u_yds_bg']),
    Exam(id: 'ales', name: 'ALES', group: 'Lisansüstü', detail: 'Sayısal + Sözel', questionCount: 100, minutes: 150, usualMonth: 5, subjectIds: ['matematik', 'turkce']),
    Exam(id: 'dgs', name: 'DGS', group: 'Lisansüstü', detail: 'Sayısal + Sözel', questionCount: 100, minutes: 135, usualMonth: 7, subjectIds: ['matematik', 'turkce']),
    Exam(id: 'yks_tyt', name: 'YKS TYT', group: 'Üniversite', detail: 'Temel Yeterlilik Testi', questionCount: 120, minutes: 165, usualMonth: 6, subjectIds: ['turkce', 'matematik', 'tarih', 'cografya', 'fizik', 'kimya', 'biyoloji', 'felsefe', 'din_lise']),
    Exam(id: 'yks_ayt', name: 'YKS AYT', group: 'Üniversite', detail: 'Alan Yeterlilik Testleri', questionCount: 160, minutes: 180, usualMonth: 6, subjectIds: ['matematik', 'matematik_ayt', 'edebiyat', 'tarih', 'cografya', 'fizik', 'fizik_ayt', 'kimya', 'kimya_ayt', 'biyoloji', 'biyoloji_ayt', 'felsefe', 'tarih_ayt', 'cografya_ayt', 'din_lise', 'din_ayt']),
    Exam(id: 'yks_ydt', name: 'YKS YDT', group: 'Üniversite', detail: 'Yabancı Dil Testi', questionCount: 80, minutes: 120, usualMonth: 6, subjectIds: _yds),
    Exam(id: 'lgs', name: 'LGS', group: 'Lise', detail: '8. sınıf merkezi sınav', questionCount: 90, minutes: 155, usualMonth: 6, subjectIds: ['lgs_turkce', 'lgs_matematik', 'fen', 'inkilap', 'din', 'u_lgs_ingilizce']),
    Exam(id: 'ehliyet', name: 'Ehliyet (e-sınav)', group: 'Sürücü', detail: 'Trafik, motor, ilk yardım, adap', questionCount: 50, minutes: 45, usualMonth: 0, subjectIds: ['trafik', 'ilkyardim', 'motor', 'trafik_adabi']),
    Exam(id: 'tus', name: 'TUS', group: 'Sağlık', detail: 'Temel + Klinik Tıp Bilimleri', questionCount: 200, minutes: 270, usualMonth: 3, subjectIds: ['tip_temel', 'tus_anatomi', 'tus_histoloji_embriyoloji', 'tus_fizyoloji', 'tus_biyokimya', 'tus_mikrobiyoloji', 'tus_patoloji', 'tus_farmakoloji', 'tus_dahiliye', 'tus_pediatri', 'tus_cerrahi', 'tus_kucuk_stajlar', 'tus_kadin_dogum', 'biyoloji']),
    Exam(id: 'dus', name: 'DUS', group: 'Sağlık', detail: 'Diş hekimliği uzmanlık', questionCount: 120, minutes: 150, usualMonth: 4, subjectIds: ['dus_temel', 'dus_klinik', 'tip_temel', 'tus_anatomi', 'tus_histoloji_embriyoloji', 'tus_fizyoloji', 'tus_biyokimya', 'tus_mikrobiyoloji', 'tus_patoloji', 'tus_farmakoloji', 'biyoloji']),
    Exam(id: 'kpss_oabt', name: 'MEB-AGS (Akademi Giriş Sınavı)', group: 'Öğretmenlik', detail: 'Eğitim bilimleri, mevzuat, sözel-sayısal, tarih-coğrafya', questionCount: 80, minutes: 110, usualMonth: 5, subjectIds: ['egitim_bilimleri', 'meb_mevzuat', 'turkce', 'matematik', 'tarih', 'cografya']),
    Exam(id: 'kpss_a', name: 'KPSS A Grubu', group: 'Kamu', detail: 'Hukuk, iktisat, işletme...', questionCount: 80, minutes: 100, usualMonth: 7, subjectIds: ['hukuk', 'hukuk_alan', 'iktisat', 'maliye', 'isletme', 'muhasebe', 'calisma_ekonomisi', 'istatistik', 'kamu_yonetimi', 'uluslararasi_iliskiler', 'vatandaslik', 'turkce', 'matematik', 'tarih', 'cografya', 'genel_kultur']),
    Exam(id: 'hmgs', name: 'HMGS', group: 'Kamu', detail: 'Hukuk Mesleklerine Giriş Sınavı', questionCount: 120, minutes: 155, usualMonth: 4, subjectIds: ['hukuk', 'hukuk_alan']),
    Exam(id: 'ekpss', name: 'EKPSS', group: 'Kamu', detail: 'Engelli kamu personeli seçme', questionCount: 60, minutes: 60, usualMonth: 4, subjectIds: _kpss),

    // Güvenlik ve askerî sınavlar (adaylar, görevdeki personel, emekliler).
    // Bunlar hazırlık girişleridir: resmî soru sayısı, süre ve tarih kurumların
    // güncel kılavuzunda ilan edilir ve burada verilmez. questionCount/minutes
    // uygulamadaki karma deneme boyutudur (50 soru / 60 dk, 40 soru / 45 dk);
    // usualMonth 0: tarihi kullanıcı girer (girmezse 30 günlük tahmini geri sayım).
    // Yeni girişleri listenin SONUNA ekleyin: düello kodu sınavın sırasını kullanır.
    Exam(id: 'guv_polis_akademisi', name: 'Polis Akademisi girişi', group: 'Güvenlik', detail: 'Hazırlık · güncel kılavuzu kontrol edin', questionCount: 50, minutes: 60, usualMonth: 0, subjectIds: [..._kpss, 'kolluk', 'kmev_teskilat', 'kmev_yonetmelik', 'kmev_ceza', 'kmev_kamu', 'kmev_personel', 'kmev_trafik', 'kmev_yabanci', 'mulakat']),
    Exam(id: 'guv_polis_okullari', name: 'Polis okulları (polis memurluğu)', group: 'Güvenlik', detail: 'Hazırlık · güncel kılavuzu kontrol edin', questionCount: 50, minutes: 60, usualMonth: 0, subjectIds: [..._kpss, 'kolluk', 'kmev_teskilat', 'kmev_yonetmelik', 'kmev_ceza', 'kmev_kamu', 'kmev_personel', 'kmev_trafik', 'kmev_yabanci', 'mulakat']),
    Exam(id: 'guv_komiser_terfi', name: 'Komiser yardımcılığı ve rütbe terfi', group: 'Güvenlik', detail: 'Hazırlık · güncel kılavuzu kontrol edin', questionCount: 50, minutes: 60, usualMonth: 0, subjectIds: ['kolluk', 'kmev_teskilat', 'kmev_yonetmelik', 'kmev_ceza', 'kmev_kamu', 'kmev_personel', 'kmev_trafik', 'kmev_yabanci', 'vatandaslik', 'idari_yargi', 'aiit', 'turkce', 'genel_kultur', 'mulakat']),
    Exam(id: 'guv_ozel_harekat', name: 'Özel harekât', group: 'Güvenlik', detail: 'Hazırlık · güncel kılavuzu kontrol edin', questionCount: 40, minutes: 45, usualMonth: 0, subjectIds: ['kolluk', 'kmev_teskilat', 'kmev_yonetmelik', 'kmev_ceza', 'kmev_kamu', 'kmev_personel', 'kmev_trafik', 'ilkyardim', 'vatandaslik', 'mulakat']),
    Exam(id: 'guv_bekci', name: 'Çarşı ve mahalle bekçisi', group: 'Güvenlik', detail: 'Hazırlık · güncel kılavuzu kontrol edin', questionCount: 40, minutes: 45, usualMonth: 0, subjectIds: ['kolluk', 'kmev_teskilat', 'kmev_yonetmelik', 'kmev_ceza', 'kmev_kamu', 'kmev_personel', 'kmev_trafik', 'vatandaslik', 'ilkyardim', 'mulakat']),
    Exam(id: 'guv_jsga', name: 'Jandarma ve Sahil Güvenlik Akademisi', group: 'Güvenlik', detail: 'Hazırlık · güncel kılavuzu kontrol edin', questionCount: 50, minutes: 60, usualMonth: 0, subjectIds: [..._kpss, 'kolluk', 'kmev_teskilat', 'kmev_yonetmelik', 'kmev_ceza', 'kmev_kamu', 'kmev_personel', 'kmev_trafik', 'kmev_yabanci', 'askeri', 'kmev_askeri', 'mulakat']),
    Exam(id: 'guv_jandarma_astsubay', name: 'Jandarma / Sahil Güvenlik astsubay ve uzman erbaş', group: 'Güvenlik', detail: 'Hazırlık · güncel kılavuzu kontrol edin', questionCount: 50, minutes: 60, usualMonth: 0, subjectIds: [..._kpss, 'askeri', 'kmev_askeri', 'kolluk', 'kmev_teskilat', 'kmev_yonetmelik', 'kmev_ceza', 'kmev_kamu', 'kmev_personel', 'kmev_trafik', 'kmev_yabanci', 'mulakat']),
    Exam(id: 'guv_msu', name: 'MSÜ askerî öğrenci', group: 'Güvenlik', detail: 'Hazırlık · güncel kılavuzu kontrol edin', questionCount: 50, minutes: 60, usualMonth: 0, subjectIds: ['turkce', 'matematik', 'tarih', 'cografya', 'felsefe', 'din_lise', 'fizik', 'kimya', 'biyoloji', 'askeri', 'kmev_askeri', 'mulakat']),
    Exam(id: 'guv_amyo', name: 'Astsubay meslek yüksekokulları', group: 'Güvenlik', detail: 'Hazırlık · güncel kılavuzu kontrol edin', questionCount: 50, minutes: 60, usualMonth: 0, subjectIds: ['turkce', 'matematik', 'tarih', 'cografya', 'felsefe', 'din_lise', 'fizik', 'kimya', 'biyoloji', 'askeri', 'kmev_askeri', 'mulakat']),
    Exam(id: 'guv_uzman_cavus', name: 'Uzman çavuş / sözleşmeli er', group: 'Güvenlik', detail: 'Hazırlık · güncel kılavuzu kontrol edin', questionCount: 40, minutes: 45, usualMonth: 0, subjectIds: ['turkce', 'matematik', 'inkilap', 'askeri', 'kmev_askeri', 'ilkyardim', 'mulakat']),
    Exam(id: 'guv_tsk_terfi', name: 'TSK terfi ve kurs sınavları', group: 'Güvenlik', detail: 'Hazırlık · güncel kılavuzu kontrol edin', questionCount: 50, minutes: 60, usualMonth: 0, subjectIds: ['askeri', 'kmev_askeri', 'inkilap', 'vatandaslik', ..._yds]),
    Exam(id: 'guv_korucu', name: 'Güvenlik korucusu', group: 'Güvenlik', detail: 'Hazırlık · güncel kılavuzu kontrol edin', questionCount: 40, minutes: 45, usualMonth: 0, subjectIds: ['askeri', 'kmev_askeri', 'kmev_teskilat', 'vatandaslik', 'ilkyardim', 'mulakat']),
    Exam(id: 'guv_gumruk', name: 'Gümrük muhafaza memurluğu', group: 'Güvenlik', detail: 'Hazırlık · güncel kılavuzu kontrol edin', questionCount: 50, minutes: 60, usualMonth: 0, subjectIds: [..._kpss, 'kolluk', 'kmev_yonetmelik', 'kmev_ceza', 'kmev_kamu', 'kmev_personel', 'kmev_yabanci', 'mulakat']),
    Exam(id: 'guv_infaz', name: 'İnfaz ve koruma memurluğu', group: 'Güvenlik', detail: 'Hazırlık · güncel kılavuzu kontrol edin', questionCount: 50, minutes: 60, usualMonth: 0, subjectIds: [..._kpss, 'kolluk', 'kmev_yonetmelik', 'kmev_ceza', 'kmev_kamu', 'kmev_personel', 'mulakat']),
    Exam(id: 'guv_ozel_guvenlik', name: 'Özel güvenlik (ÖGG)', group: 'Güvenlik', detail: 'Hazırlık · güncel kılavuzu kontrol edin', questionCount: 40, minutes: 45, usualMonth: 0, subjectIds: ['guvenlik_meslek', 'kolluk', 'kmev_teskilat', 'kmev_yonetmelik', 'kmev_ceza', 'kmev_kamu', 'ilkyardim', 'vatandaslik']),
    Exam(id: 'guv_itfaiye', name: 'İtfaiye eri', group: 'Güvenlik', detail: 'Hazırlık · güncel kılavuzu kontrol edin', questionCount: 40, minutes: 45, usualMonth: 0, subjectIds: ['vatandaslik', 'aiit', 'itfaiye_dmk', 'itfaiye', 'turkce', 'matematik', 'ilkyardim', 'trafik', 'mulakat']),
    Exam(id: 'guv_misyon', name: 'Misyon koruma ve yurt dışı görev (BM/NATO)', group: 'Güvenlik', detail: 'Hazırlık · güncel kılavuzu kontrol edin', questionCount: 50, minutes: 60, usualMonth: 0, subjectIds: ['misyon', 'misyon_mevzuat', 'silah', 'vatandaslik', 'aiit', 'genel_kultur', ..._yds, 'arapca', 'fransizca', 'rusca', 'ilkyardim', 'mulakat']),

    // Öğretmenlik: MEB-AGS kapsamındaki ÖABT branşları (alan bilgisi + alan eğitimi).
    Exam(id: 'oabt_turkce', name: 'ÖABT Türkçe', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 70, usualMonth: 5, subjectIds: ['turkce', 'edebiyat', 'turk_dili', 'edebiyat_oabt', 'cocuk_edebiyati', 'ae_turkce']),
    Exam(id: 'oabt_ilk_matematik', name: 'ÖABT İlköğretim Matematik', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 90, usualMonth: 5, subjectIds: ['matematik', 'matematik_ayt', 'ileri_matematik', 'ae_ilk_matematik']),
    Exam(id: 'oabt_fen', name: 'ÖABT Fen Bilimleri', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 90, usualMonth: 5, subjectIds: ['fen', 'fizik', 'fizik_ayt', 'kimya', 'kimya_ayt', 'biyoloji', 'biyoloji_ayt', 'fizik_oabt', 'kimya_oabt', 'biyoloji_oabt', 'yer_gok_bilimleri', 'ae_fen']),
    Exam(id: 'oabt_sosyal', name: 'ÖABT Sosyal Bilgiler', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 70, usualMonth: 5, subjectIds: ['tarih', 'tarih_ayt', 'tarih_oabt', 'inkilap', 'cografya', 'cografya_ayt', 'cografya_oabt', 'vatandaslik', 'sosyal_bilimler', 'ae_sosyal']),
    Exam(id: 'oabt_edebiyat', name: 'ÖABT Türk Dili ve Edebiyatı', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 70, usualMonth: 5, subjectIds: ['edebiyat', 'edebiyat_oabt', 'turk_dili', 'turkce', 'ae_edebiyat']),
    Exam(id: 'oabt_tarih', name: 'ÖABT Tarih', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 70, usualMonth: 5, subjectIds: ['tarih', 'tarih_ayt', 'tarih_oabt', 'inkilap', 'ae_tarih']),
    Exam(id: 'oabt_cografya', name: 'ÖABT Coğrafya', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 70, usualMonth: 5, subjectIds: ['cografya', 'cografya_ayt', 'cografya_oabt', 'ae_cografya']),
    Exam(id: 'oabt_lise_matematik', name: 'ÖABT Lise Matematik', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 90, usualMonth: 5, subjectIds: ['matematik', 'matematik_ayt', 'ileri_matematik', 'ae_lise_matematik']),
    Exam(id: 'oabt_fizik', name: 'ÖABT Fizik', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 90, usualMonth: 5, subjectIds: ['fizik', 'fizik_ayt', 'fizik_oabt', 'ae_fizik']),
    Exam(id: 'oabt_kimya', name: 'ÖABT Kimya', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 90, usualMonth: 5, subjectIds: ['kimya', 'kimya_ayt', 'kimya_oabt', 'ae_kimya']),
    Exam(id: 'oabt_biyoloji', name: 'ÖABT Biyoloji', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 70, usualMonth: 5, subjectIds: ['biyoloji', 'biyoloji_ayt', 'biyoloji_oabt', 'ae_biyoloji']),
    Exam(id: 'oabt_din', name: 'ÖABT Din Kültürü ve Ahlak Bilgisi', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 70, usualMonth: 5, subjectIds: ['din', 'din_lise', 'din_ayt', 'ihl_meslek', 'ae_din']),
    Exam(id: 'oabt_imam_hatip', name: 'ÖABT İmam Hatip Lisesi Meslek Dersleri', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 70, usualMonth: 5, subjectIds: ['ihl_meslek', 'din', 'ae_din']),
    Exam(id: 'oabt_ingilizce', name: 'ÖABT İngilizce', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 70, usualMonth: 5, subjectIds: ['ingilizce_alan', 'grammar', 'vocabulary', 'reading']),
    Exam(id: 'oabt_almanca', name: 'ÖABT Almanca', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 70, usualMonth: 5, subjectIds: ['almanca', 'ae_almanca', 'ceviri_almanca']),
    Exam(id: 'oabt_arapca', name: 'ÖABT Arapça', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 70, usualMonth: 5, subjectIds: ['arapca', 'ae_arapca', 'ceviri_arapca']),
    Exam(id: 'oabt_rehberlik', name: 'ÖABT Rehberlik ve Psikolojik Danışmanlık', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 70, usualMonth: 5, subjectIds: ['rehberlik']),
    Exam(id: 'oabt_sinif', name: 'ÖABT Sınıf Öğretmenliği', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 70, usualMonth: 5, subjectIds: ['sinif_ogretmenligi', 'sinif_alan', 'cocuk_edebiyati', 'turkce', 'matematik', 'fen']),
    Exam(id: 'oabt_okul_oncesi', name: 'ÖABT Okul Öncesi', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 70, usualMonth: 5, subjectIds: ['okul_oncesi', 'cocuk_edebiyati']),
    Exam(id: 'oabt_beden', name: 'ÖABT Beden Eğitimi ve Spor', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 70, usualMonth: 5, subjectIds: ['beden_egitimi']),
    Exam(id: 'oabt_bilisim', name: 'ÖABT Bilişim Teknolojileri', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 70, usualMonth: 5, subjectIds: ['bilisim']),
    Exam(id: 'oabt_ozel_egitim', name: 'ÖABT Özel Eğitim', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 70, usualMonth: 5, subjectIds: ['ozel_egitim']),
    Exam(id: 'oabt_muzik', name: 'ÖABT Müzik', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 70, usualMonth: 5, subjectIds: ['muzik']),
    Exam(id: 'oabt_gorsel', name: 'ÖABT Görsel Sanatlar', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 70, usualMonth: 5, subjectIds: ['gorsel_sanatlar']),
    Exam(id: 'oabt_felsefe', name: 'ÖABT Felsefe Grubu', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 70, usualMonth: 5, subjectIds: ['felsefe']),

    // Uluslararası ve diğer ülkelerin sınavları (region, langs). Sorular özgündür;
    // resmî biçim ve tarih için sınavın güncel kılavuzu kontrol edilir (prep).
    Exam(id: 'ielts_academic', name: 'IELTS Academic', group: 'İngilizce yeterlik', region: 'intl', langs: ['en'], detail: 'Dinleme, okuma, akademik yazma, konuşma', questionCount: 40, minutes: 60, usualMonth: 0, subjectIds: ['ielts', 'gutenberg_en']),
    Exam(id: 'ielts_general', name: 'IELTS General Training', group: 'İngilizce yeterlik', region: 'intl', langs: ['en'], detail: 'Dinleme, okuma, genel yazma, konuşma', questionCount: 40, minutes: 60, usualMonth: 0, subjectIds: ['ielts', 'gutenberg_en']),
    Exam(id: 'toefl_ibt', name: 'TOEFL iBT', group: 'İngilizce yeterlik', region: 'intl', langs: ['en'], detail: 'Okuma, dinleme, yazma, konuşma', questionCount: 40, minutes: 60, usualMonth: 0, subjectIds: ['toefl', 'gutenberg_en']),
    Exam(id: 'toefl_itp', name: 'TOEFL ITP', group: 'İngilizce yeterlik', region: 'intl', langs: ['en', 'id', 'ja'], detail: 'Dinleme, yapı ve yazılı ifade, okuma', questionCount: 40, minutes: 60, usualMonth: 0, subjectIds: ['toefl', 'gutenberg_en']),
    Exam(id: 'pte_academic', name: 'PTE Academic', group: 'İngilizce yeterlik', region: 'intl', langs: ['en', 'hi'], detail: 'Konuşma ve yazma, okuma, dinleme', questionCount: 40, minutes: 60, usualMonth: 0, subjectIds: ['u_pte', 'gutenberg_en']),
    Exam(id: 'duolingo_det', name: 'Duolingo English Test', group: 'İngilizce yeterlik', region: 'intl', langs: ['en'], detail: 'Uyarlanabilir okuma, yazma, dinleme, konuşma', questionCount: 40, minutes: 60, usualMonth: 0, subjectIds: ['u_det', 'gutenberg_en']),
    Exam(id: 'cambridge_b2', name: 'Cambridge B2 First', group: 'İngilizce yeterlik', region: 'intl', langs: ['en'], detail: 'Okuma ve dil kullanımı, yazma, dinleme, konuşma', questionCount: 40, minutes: 60, usualMonth: 0, subjectIds: ['u_cambridge', 'gutenberg_en']),
    Exam(id: 'cambridge_c1', name: 'Cambridge C1 Advanced', group: 'İngilizce yeterlik', region: 'intl', langs: ['en'], detail: 'Okuma ve dil kullanımı, yazma, dinleme, konuşma', questionCount: 40, minutes: 60, usualMonth: 0, subjectIds: ['u_cambridge', 'gutenberg_en']),
    Exam(id: 'toeic', name: 'TOEIC Listening & Reading', group: 'İngilizce yeterlik', region: 'intl', langs: ['en', 'ja', 'ko'], detail: 'İş İngilizcesi: dinleme ve okuma', questionCount: 50, minutes: 60, usualMonth: 0, subjectIds: ['u_toeic', 'gutenberg_en']),
    Exam(id: 'sat', name: 'SAT', group: 'Yurt dışı üniversite ve lisansüstü', region: 'intl', langs: ['en'], detail: 'Okuma-yazma ve matematik (dijital)', questionCount: 50, minutes: 60, usualMonth: 0, subjectIds: ['sat_rw', 'sat_math', 'gsm8k', 'gutenberg_en']),
    Exam(id: 'act', name: 'ACT', group: 'Yurt dışı üniversite ve lisansüstü', region: 'intl', langs: ['en'], detail: 'İngilizce, matematik, okuma, fen', questionCount: 50, minutes: 60, usualMonth: 0, subjectIds: ['sat_rw', 'sat_math', 'gsm8k', 'gutenberg_en']),
    Exam(id: 'gre', name: 'GRE General Test', group: 'Yurt dışı üniversite ve lisansüstü', region: 'intl', langs: ['en', 'hi'], detail: 'Sözel, sayısal, analitik yazma', questionCount: 40, minutes: 60, usualMonth: 0, subjectIds: ['gre_verbal', 'quant', 'gsm8k', 'gutenberg_en']),
    Exam(id: 'gmat', name: 'GMAT', group: 'Yurt dışı üniversite ve lisansüstü', region: 'intl', langs: ['en', 'hi'], detail: 'Sayısal, sözel, veri yorumlama', questionCount: 40, minutes: 60, usualMonth: 0, subjectIds: ['gmat', 'quant', 'gsm8k']),
    Exam(id: 'lsat', name: 'LSAT', group: 'Yurt dışı üniversite ve lisansüstü', region: 'intl', langs: ['en'], detail: 'Hukuk fakültesi girişi: mantık ve okuma', questionCount: 40, minutes: 60, usualMonth: 0, subjectIds: ['u_lsat']),
    Exam(id: 'mcat', name: 'MCAT', group: 'Yurt dışı üniversite ve lisansüstü', region: 'intl', langs: ['en'], detail: 'Tıp fakültesi girişi: fen ve eleştirel okuma', questionCount: 50, minutes: 60, usualMonth: 0, subjectIds: ['u_mcat']),
    Exam(id: 'testas', name: 'TestAS', group: 'Yurt dışı üniversite ve lisansüstü', region: 'intl', langs: ['de', 'en'], detail: 'Almanya\'da lisans için yetenek sınavı', questionCount: 40, minutes: 60, usualMonth: 0, subjectIds: ['u_testas', 'deutsch']),
    Exam(id: 'goethe_b1', name: 'Goethe-Zertifikat B1', group: 'Almanca yeterlik', region: 'intl', langs: ['de'], detail: 'Lesen, Hören, Schreiben, Sprechen', questionCount: 40, minutes: 60, usualMonth: 0, subjectIds: ['deutsch', 'tatoeba_deu', 'gutenberg_de']),
    Exam(id: 'goethe_b2', name: 'Goethe-Zertifikat B2', group: 'Almanca yeterlik', region: 'intl', langs: ['de'], detail: 'Lesen, Hören, Schreiben, Sprechen', questionCount: 40, minutes: 60, usualMonth: 0, subjectIds: ['deutsch', 'tatoeba_deu', 'gutenberg_de']),
    Exam(id: 'goethe_c1', name: 'Goethe-Zertifikat C1', group: 'Almanca yeterlik', region: 'intl', langs: ['de'], detail: 'Lesen, Hören, Schreiben, Sprechen', questionCount: 40, minutes: 60, usualMonth: 0, subjectIds: ['deutsch', 'tatoeba_deu', 'gutenberg_de']),
    Exam(id: 'testdaf', name: 'TestDaF', group: 'Almanca yeterlik', region: 'intl', langs: ['de'], detail: 'Almanya\'da üniversite için Almanca', questionCount: 40, minutes: 60, usualMonth: 0, subjectIds: ['deutsch', 'tatoeba_deu', 'gutenberg_de']),
    Exam(id: 'telc_b2', name: 'telc Deutsch B2', group: 'Almanca yeterlik', region: 'intl', langs: ['de'], detail: 'Lesen, Sprachbausteine, Hören, Schreiben, Sprechen', questionCount: 40, minutes: 60, usualMonth: 0, subjectIds: ['deutsch', 'tatoeba_deu', 'gutenberg_de']),
    Exam(id: 'dsh', name: 'DSH', group: 'Almanca yeterlik', region: 'intl', langs: ['de'], detail: 'Üniversitelerin Almanca giriş sınavı', questionCount: 40, minutes: 60, usualMonth: 0, subjectIds: ['deutsch', 'tatoeba_deu', 'gutenberg_de']),
    Exam(id: 'osd', name: 'ÖSD', group: 'Almanca yeterlik', region: 'intl', langs: ['de'], detail: 'Avusturya Almanca diploması', questionCount: 40, minutes: 60, usualMonth: 0, subjectIds: ['deutsch', 'tatoeba_deu', 'gutenberg_de']),
    Exam(id: 'delf', name: 'DELF (A1–B2)', group: 'Fransızca yeterlik', region: 'intl', langs: ['fr'], detail: 'Compréhension et production orales et écrites', questionCount: 40, minutes: 60, usualMonth: 0, subjectIds: ['u_fr_dil', 'tatoeba_fra', 'gutenberg_fr']),
    Exam(id: 'dalf', name: 'DALF (C1–C2)', group: 'Fransızca yeterlik', region: 'intl', langs: ['fr'], detail: 'İleri düzey Fransızca diploması', questionCount: 40, minutes: 60, usualMonth: 0, subjectIds: ['u_fr_dil', 'tatoeba_fra', 'gutenberg_fr']),
    Exam(id: 'tcf', name: 'TCF', group: 'Fransızca yeterlik', region: 'intl', langs: ['fr'], detail: 'Fransızca bilgi testi (TCF Canada, TCF IRN...)', questionCount: 40, minutes: 60, usualMonth: 0, subjectIds: ['u_fr_dil', 'tatoeba_fra', 'gutenberg_fr']),
    Exam(id: 'tef', name: 'TEF', group: 'Fransızca yeterlik', region: 'intl', langs: ['fr'], detail: 'Fransızca değerlendirme testi (TEF Canada...)', questionCount: 40, minutes: 60, usualMonth: 0, subjectIds: ['u_fr_dil', 'tatoeba_fra', 'gutenberg_fr']),
    Exam(id: 'dele', name: 'DELE', group: 'İspanyolca yeterlik', region: 'intl', langs: ['es'], detail: 'Instituto Cervantes İspanyolca diploması', questionCount: 40, minutes: 60, usualMonth: 0, subjectIds: ['u_es_dil', 'tatoeba_spa', 'gutenberg_es']),
    Exam(id: 'siele', name: 'SIELE', group: 'İspanyolca yeterlik', region: 'intl', langs: ['es'], detail: 'Çevrim içi İspanyolca sertifikası', questionCount: 40, minutes: 60, usualMonth: 0, subjectIds: ['u_es_dil', 'tatoeba_spa', 'gutenberg_es']),
    Exam(id: 'cils', name: 'CILS', group: 'İtalyanca yeterlik', region: 'intl', langs: ['it'], detail: 'Siena Üniversitesi İtalyanca sertifikası', questionCount: 40, minutes: 60, usualMonth: 0, subjectIds: ['u_it_dil', 'tatoeba_ita']),
    Exam(id: 'celi', name: 'CELI', group: 'İtalyanca yeterlik', region: 'intl', langs: ['it'], detail: 'Perugia Üniversitesi İtalyanca sertifikası', questionCount: 40, minutes: 60, usualMonth: 0, subjectIds: ['u_it_dil', 'tatoeba_ita']),
    Exam(id: 'plida', name: 'PLIDA', group: 'İtalyanca yeterlik', region: 'intl', langs: ['it'], detail: 'Società Dante Alighieri sertifikası', questionCount: 40, minutes: 60, usualMonth: 0, subjectIds: ['u_it_dil', 'tatoeba_ita']),
    Exam(id: 'celpe_bras', name: 'Celpe-Bras', group: 'Portekizce yeterlik', region: 'intl', langs: ['pt'], detail: 'Brezilya Portekizcesi yeterlik sınavı', questionCount: 40, minutes: 60, usualMonth: 0, subjectIds: ['u_pt_dil', 'tatoeba_por']),
    Exam(id: 'caple', name: 'CAPLE', group: 'Portekizce yeterlik', region: 'intl', langs: ['pt'], detail: 'Avrupa Portekizcesi sertifikaları', questionCount: 40, minutes: 60, usualMonth: 0, subjectIds: ['u_pt_dil', 'tatoeba_por']),
    Exam(id: 'torfl', name: 'ТРКИ (TORFL)', group: 'Rusça yeterlik', region: 'intl', langs: ['ru'], detail: 'Yabancılar için Rusça sınavı', questionCount: 40, minutes: 60, usualMonth: 0, subjectIds: ['u_ru_dil', 'tatoeba_rus']),
    Exam(id: 'hsk', name: 'HSK', group: 'Çince yeterlik', region: 'intl', langs: ['zh'], detail: 'Çince yeterlik sınavı (HSK 3.0)', questionCount: 40, minutes: 60, usualMonth: 0, subjectIds: ['u_zh_dil', 'tatoeba_cmn']),
    Exam(id: 'hskk', name: 'HSKK', group: 'Çince yeterlik', region: 'intl', langs: ['zh'], detail: 'Çince konuşma sınavı', questionCount: 40, minutes: 60, usualMonth: 0, subjectIds: ['u_zh_dil', 'tatoeba_cmn']),
    Exam(id: 'jlpt_n1', name: 'JLPT N1', group: 'Japonca yeterlik', region: 'intl', langs: ['ja'], detail: 'Japonca yeterlik, en ileri düzey', questionCount: 40, minutes: 60, usualMonth: 0, subjectIds: ['u_ja_dil', 'tatoeba_jpn']),
    Exam(id: 'jlpt_n2', name: 'JLPT N2', group: 'Japonca yeterlik', region: 'intl', langs: ['ja'], detail: 'Japonca yeterlik', questionCount: 40, minutes: 60, usualMonth: 0, subjectIds: ['u_ja_dil', 'tatoeba_jpn']),
    Exam(id: 'jlpt_n3', name: 'JLPT N3', group: 'Japonca yeterlik', region: 'intl', langs: ['ja'], detail: 'Japonca yeterlik', questionCount: 40, minutes: 60, usualMonth: 0, subjectIds: ['u_ja_dil', 'tatoeba_jpn']),
    Exam(id: 'jlpt_n4', name: 'JLPT N4', group: 'Japonca yeterlik', region: 'intl', langs: ['ja'], detail: 'Japonca yeterlik', questionCount: 40, minutes: 60, usualMonth: 0, subjectIds: ['u_ja_dil', 'tatoeba_jpn']),
    Exam(id: 'jlpt_n5', name: 'JLPT N5', group: 'Japonca yeterlik', region: 'intl', langs: ['ja'], detail: 'Japonca yeterlik, başlangıç', questionCount: 40, minutes: 60, usualMonth: 0, subjectIds: ['u_ja_dil', 'tatoeba_jpn']),
    Exam(id: 'eju', name: 'EJU', group: 'Japonca yeterlik', region: 'intl', langs: ['ja'], detail: 'Japonya\'da üniversite için yabancı öğrenci sınavı', questionCount: 40, minutes: 60, usualMonth: 0, subjectIds: ['u_ja_dil', 'tatoeba_jpn']),
    Exam(id: 'topik_1', name: 'TOPIK I', group: 'Korece yeterlik', region: 'intl', langs: ['ko'], detail: 'Korece yeterlik, 1–2. düzey', questionCount: 40, minutes: 60, usualMonth: 0, subjectIds: ['u_ko_dil', 'tatoeba_kor']),
    Exam(id: 'topik_2', name: 'TOPIK II', group: 'Korece yeterlik', region: 'intl', langs: ['ko'], detail: 'Korece yeterlik, 3–6. düzey', questionCount: 40, minutes: 60, usualMonth: 0, subjectIds: ['u_ko_dil', 'tatoeba_kor']),
    Exam(id: 'us_ap', name: 'AP Exams', group: 'ABD', region: 'us', langs: ['en'], detail: 'Advanced Placement ders sınavları', questionCount: 50, minutes: 60, usualMonth: 5, subjectIds: ['u_ap']),
    Exam(id: 'us_ged', name: 'GED', group: 'ABD', region: 'us', langs: ['en'], detail: 'Lise denklik sınavı', questionCount: 50, minutes: 60, usualMonth: 0, subjectIds: ['gsm8k', 'gutenberg_en']),
    Exam(id: 'uk_gcse', name: 'GCSE', group: 'Birleşik Krallık', region: 'uk', langs: ['en'], detail: 'Ortaöğretim bitirme sınavları', questionCount: 50, minutes: 60, usualMonth: 5, subjectIds: ['gutenberg_en']),
    Exam(id: 'uk_alevel', name: 'A-Level', group: 'Birleşik Krallık', region: 'uk', langs: ['en'], detail: 'Üniversiteye hazırlık sınavları', questionCount: 50, minutes: 60, usualMonth: 5, subjectIds: ['gutenberg_en']),
    Exam(id: 'de_abitur', name: 'Abitur', group: 'Almanya', region: 'de', langs: ['de'], detail: 'Lise bitirme ve üniversite giriş yeterliği', questionCount: 50, minutes: 60, usualMonth: 4, subjectIds: ['gutenberg_de']),
    Exam(id: 'de_einbuergerung', name: 'Einbürgerungstest', group: 'Almanya', region: 'de', langs: ['de'], detail: 'Vatandaşlık testi: Leben in Deutschland', questionCount: 33, minutes: 60, usualMonth: 0, subjectIds: ['u_de_einb']),
    Exam(id: 'de_fuehrerschein', name: 'Führerschein Theorieprüfung', group: 'Almanya', region: 'de', langs: ['de'], detail: 'Sürücü belgesi teori sınavı', questionCount: 30, minutes: 45, usualMonth: 0, subjectIds: ['u_de_fs']),
    Exam(id: 'fr_bac', name: 'Baccalauréat', group: 'Fransa', region: 'fr', langs: ['fr'], detail: 'Lise bitirme sınavı', questionCount: 50, minutes: 60, usualMonth: 6, subjectIds: ['gutenberg_fr']),
    Exam(id: 'fr_brevet', name: 'Diplôme national du brevet', group: 'Fransa', region: 'fr', langs: ['fr'], detail: 'Ortaokul bitirme sınavı', questionCount: 50, minutes: 60, usualMonth: 6, subjectIds: ['u_fr_brevet']),
    Exam(id: 'fr_code', name: 'Code de la route', group: 'Fransa', region: 'fr', langs: ['fr'], detail: 'Sürücü belgesi teori sınavı', questionCount: 40, minutes: 45, usualMonth: 0, subjectIds: ['u_fr_code']),
    Exam(id: 'es_pau', name: 'PAU / EBAU (Selectividad)', group: 'İspanya', region: 'es', langs: ['es'], detail: 'Üniversite giriş sınavı', questionCount: 50, minutes: 60, usualMonth: 6, subjectIds: ['gutenberg_es']),
    Exam(id: 'mx_exani', name: 'EXANI-II', group: 'Meksika', region: 'mx', langs: ['es'], detail: 'Üniversite giriş sınavı (CENEVAL)', questionCount: 50, minutes: 60, usualMonth: 0, subjectIds: ['u_es_exani']),
    Exam(id: 'co_saber11', name: 'Saber 11 (ICFES)', group: 'Kolombiya', region: 'co', langs: ['es'], detail: 'Lise bitirme ve üniversite giriş sınavı', questionCount: 50, minutes: 60, usualMonth: 0, subjectIds: ['u_es_exani', 'u_es_saber']),
    Exam(id: 'it_maturita', name: 'Esame di Maturità', group: 'İtalya', region: 'it', langs: ['it'], detail: 'Lise bitirme sınavı', questionCount: 50, minutes: 60, usualMonth: 6, subjectIds: ['u_it']),
    Exam(id: 'it_tolc', name: 'TOLC (CISIA)', group: 'İtalya', region: 'it', langs: ['it'], detail: 'Üniversite giriş testleri', questionCount: 50, minutes: 60, usualMonth: 0, subjectIds: ['u_it']),
    Exam(id: 'br_enem', name: 'ENEM', group: 'Brezilya', region: 'br', langs: ['pt'], detail: 'Ulusal lise sınavı ve üniversite girişi', questionCount: 50, minutes: 60, usualMonth: 11, subjectIds: ['u_br_enem']),
    Exam(id: 'br_fuvest', name: 'FUVEST', group: 'Brezilya', region: 'br', langs: ['pt'], detail: 'São Paulo Üniversitesi giriş sınavı', questionCount: 50, minutes: 60, usualMonth: 11, subjectIds: ['u_br_enem']),
    Exam(id: 'br_oab', name: 'Exame da OAB', group: 'Brezilya', region: 'br', langs: ['pt'], detail: 'Avukatlık sınavı', questionCount: 50, minutes: 60, usualMonth: 0, subjectIds: ['u_br_oab']),
    Exam(id: 'ru_ege', name: 'ЕГЭ', group: 'Rusya', region: 'ru', langs: ['ru'], detail: 'Birleşik devlet sınavı (üniversite girişi)', questionCount: 50, minutes: 60, usualMonth: 6, subjectIds: ['u_ru']),
    Exam(id: 'ru_oge', name: 'ОГЭ', group: 'Rusya', region: 'ru', langs: ['ru'], detail: '9. sınıf ana devlet sınavı', questionCount: 50, minutes: 60, usualMonth: 6, subjectIds: ['u_ru']),
    Exam(id: 'sa_qudrat', name: 'اختبار القدرات العامة (Qudrat)', group: 'Suudi Arabistan', region: 'sa', langs: ['ar'], detail: 'Genel yetenek: sözel ve sayısal', questionCount: 50, minutes: 60, usualMonth: 0, subjectIds: ['u_ar_qudrat']),
    Exam(id: 'sa_tahsili', name: 'الاختبار التحصيلي (Tahsili)', group: 'Suudi Arabistan', region: 'sa', langs: ['ar'], detail: 'Başarı testi: matematik ve fen', questionCount: 50, minutes: 60, usualMonth: 0, subjectIds: ['u_ar_sci']),
    Exam(id: 'eg_thanaweya', name: 'الثانوية العامة (Thanaweya Amma)', group: 'Mısır', region: 'eg', langs: ['ar'], detail: 'Lise bitirme sınavı', questionCount: 50, minutes: 60, usualMonth: 6, subjectIds: ['u_ar_sci', 'u_ar_lugha']),
    Exam(id: 'jo_tawjihi', name: 'التوجيهي (Tawjihi)', group: 'Ürdün', region: 'jo', langs: ['ar'], detail: 'Lise bitirme sınavı', questionCount: 50, minutes: 60, usualMonth: 6, subjectIds: ['u_ar_sci', 'u_ar_lugha']),
    Exam(id: 'cn_gaokao', name: '高考 (Gaokao)', group: 'Çin', region: 'cn', langs: ['zh'], detail: 'Ulusal üniversite giriş sınavı', questionCount: 50, minutes: 60, usualMonth: 6, subjectIds: ['u_zh']),
    Exam(id: 'cn_kaoyan', name: '考研 (Kaoyan)', group: 'Çin', region: 'cn', langs: ['zh'], detail: 'Lisansüstü giriş sınavı', questionCount: 50, minutes: 60, usualMonth: 12, subjectIds: ['u_zh']),
    Exam(id: 'cn_zhongkao', name: '中考 (Zhongkao)', group: 'Çin', region: 'cn', langs: ['zh'], detail: 'Liseye giriş sınavı', questionCount: 50, minutes: 60, usualMonth: 6, subjectIds: ['u_zh']),
    Exam(id: 'cn_cet4', name: 'CET-4', group: 'Çin', region: 'cn', langs: ['zh'], detail: 'Üniversite İngilizce sınavı, 4. düzey', questionCount: 50, minutes: 60, usualMonth: 6, subjectIds: ['tatoeba_cmn', 'gutenberg_en']),
    Exam(id: 'cn_cet6', name: 'CET-6', group: 'Çin', region: 'cn', langs: ['zh'], detail: 'Üniversite İngilizce sınavı, 6. düzey', questionCount: 50, minutes: 60, usualMonth: 6, subjectIds: ['tatoeba_cmn', 'gutenberg_en']),
    Exam(id: 'jp_kyotsu', name: '大学入学共通テスト', group: 'Japonya', region: 'jp', langs: ['ja'], detail: 'Üniversite giriş ortak testi', questionCount: 50, minutes: 60, usualMonth: 1, subjectIds: ['u_ja']),
    Exam(id: 'jp_eiken', name: '英検 (Eiken)', group: 'Japonya', region: 'jp', langs: ['ja'], detail: 'İngilizce yeterlik sınavı', questionCount: 50, minutes: 60, usualMonth: 0, subjectIds: ['tatoeba_jpn', 'gutenberg_en']),
    Exam(id: 'kr_suneung', name: '수능 (CSAT)', group: 'Güney Kore', region: 'kr', langs: ['ko'], detail: 'Üniversite giriş sınavı', questionCount: 50, minutes: 60, usualMonth: 11, subjectIds: ['u_ko']),
    Exam(id: 'in_jee_main', name: 'JEE Main', group: 'Hindistan', region: 'in', langs: ['hi', 'en'], detail: 'Mühendislik girişi: fizik, kimya, matematik', questionCount: 50, minutes: 60, usualMonth: 1, subjectIds: ['u_in_physics', 'u_in_chemistry', 'u_in_math']),
    Exam(id: 'in_jee_adv', name: 'JEE Advanced', group: 'Hindistan', region: 'in', langs: ['hi', 'en'], detail: 'IIT girişi: fizik, kimya, matematik', questionCount: 50, minutes: 60, usualMonth: 5, subjectIds: ['u_in_physics', 'u_in_chemistry', 'u_in_math']),
    Exam(id: 'in_neet', name: 'NEET-UG', group: 'Hindistan', region: 'in', langs: ['hi', 'en'], detail: 'Tıp girişi: fizik, kimya, biyoloji', questionCount: 50, minutes: 60, usualMonth: 5, subjectIds: ['u_in_physics', 'u_in_chemistry', 'u_in_biology']),
    Exam(id: 'in_cuet', name: 'CUET-UG', group: 'Hindistan', region: 'in', langs: ['hi', 'en'], detail: 'Merkezî üniversiteler giriş sınavı', questionCount: 50, minutes: 60, usualMonth: 5, subjectIds: ['u_in_gs', 'gsm8k', 'sat_rw']),
    Exam(id: 'in_cat', name: 'CAT', group: 'Hindistan', region: 'in', langs: ['hi', 'en'], detail: 'IIM işletme yüksek lisans girişi', questionCount: 50, minutes: 60, usualMonth: 11, subjectIds: ['gsm8k']),
    Exam(id: 'in_upsc', name: 'UPSC Civil Services (Prelims)', group: 'Hindistan', region: 'in', langs: ['hi', 'en'], detail: 'Devlet memurluğu ön sınavı', questionCount: 50, minutes: 60, usualMonth: 5, subjectIds: ['u_in_gs', 'gsm8k']),
    Exam(id: 'in_gate', name: 'GATE', group: 'Hindistan', region: 'in', langs: ['hi', 'en'], detail: 'Mühendislik lisansüstü girişi', questionCount: 50, minutes: 60, usualMonth: 2, subjectIds: ['u_in_gate', 'u_in_math']),
    Exam(id: 'id_utbk', name: 'UTBK-SNBT', group: 'Endonezya', region: 'id', langs: ['id'], detail: 'Üniversite giriş sınavı: TPS ve okuryazarlık', questionCount: 50, minutes: 60, usualMonth: 4, subjectIds: ['u_id_utbk']),
    Exam(id: 'id_cpns', name: 'CPNS (SKD)', group: 'Endonezya', region: 'id', langs: ['id'], detail: 'Devlet memurluğu temel yeterlik testi', questionCount: 50, minutes: 60, usualMonth: 0, subjectIds: ['u_id_cpns']),
    Exam(id: 'az_qebul', name: 'DİM qəbul imtahanı', group: 'Azerbaycan', region: 'az', langs: ['az'], detail: 'Üniversite giriş sınavı', questionCount: 50, minutes: 60, usualMonth: 6, subjectIds: ['u_az']),
    Exam(id: 'az_buraxilis', name: 'Buraxılış imtahanı', group: 'Azerbaycan', region: 'az', langs: ['az'], detail: '9. ve 11. sınıf bitirme sınavı', questionCount: 50, minutes: 60, usualMonth: 0, subjectIds: ['u_az']),
    Exam(id: 'az_dovlet', name: 'Dövlət qulluğu imtahanı', group: 'Azerbaycan', region: 'az', langs: ['az'], detail: 'Devlet memurluğu sınavı', questionCount: 50, minutes: 60, usualMonth: 0, subjectIds: ['u_az']),
    Exam(id: 'az_magistr', name: 'Magistratura imtahanı', group: 'Azerbaycan', region: 'az', langs: ['az'], detail: 'Yüksek lisans giriş sınavı', questionCount: 50, minutes: 60, usualMonth: 0, subjectIds: ['u_az']),
    Exam(id: 'us_citizenship', name: 'U.S. Citizenship Test (Civics)', group: 'ABD', region: 'us', langs: ['en'], detail: 'Vatandaşlık mülakatı: 128 resmî USCIS sorusu', questionCount: 20, minutes: 30, usualMonth: 0, subjectIds: ['us_civics']),
    // Bursluluk (İOKBS): öğrencinin okuduğu sınıfın programından 80 soru (Türkçe, Matematik, Fen, Sosyal 20'şer), 100 dk.
    Exam(id: 'iokbs_5', name: 'Bursluluk (İOKBS) 5. sınıf', group: 'Lise', detail: 'Türkçe, Matematik, Fen Bilimleri, Sosyal Bilgiler', questionCount: 80, minutes: 100, usualMonth: 4, subjectIds: ['turkce_5', 'matematik_5', 'fen_5', 'sosyal_5']),
    Exam(id: 'iokbs_6', name: 'Bursluluk (İOKBS) 6. sınıf', group: 'Lise', detail: 'Türkçe, Matematik, Fen Bilimleri, Sosyal Bilgiler', questionCount: 80, minutes: 100, usualMonth: 4, subjectIds: ['turkce_6', 'matematik_6', 'fen_6', 'sosyal_6']),
    Exam(id: 'iokbs_7', name: 'Bursluluk (İOKBS) 7. sınıf', group: 'Lise', detail: 'Türkçe, Matematik, Fen Bilimleri, Sosyal Bilgiler', questionCount: 80, minutes: 100, usualMonth: 4, subjectIds: ['turkce_7', 'matematik_7', 'fen_7', 'sosyal_7']),
    Exam(id: 'iokbs_8', name: 'Bursluluk (İOKBS) 8. sınıf', group: 'Lise', detail: 'Türkçe, Matematik, Fen, İnkılap Tarihi', questionCount: 80, minutes: 100, usualMonth: 4, subjectIds: ['lgs_turkce', 'lgs_matematik', 'fen', 'inkilap']),
  ];

  /// Türkiye'deki sınavların grupları (sıra listede görünen sıradır).
  static const groups = ['Kamu', 'Öğretmenlik', 'Dil', 'Lisansüstü', 'Üniversite', 'Lise', 'Sürücü', 'Sağlık', 'Güvenlik'];

  /// Uluslararası sınavların grupları (varsayılan sıra; seçilen dile ait olanlar öne alınır).
  static const intlGroups = [
    'İngilizce yeterlik', 'Yurt dışı üniversite ve lisansüstü', 'Almanca yeterlik', 'Fransızca yeterlik', 'İspanyolca yeterlik',
    'İtalyanca yeterlik', 'Portekizce yeterlik', 'Rusça yeterlik', 'Çince yeterlik', 'Japonca yeterlik', 'Korece yeterlik',
  ];

  /// Yeterlik grubunun dili (o dil seçilince grup en üste gelir).
  static const intlGroupLang = <String, String>{
    'İngilizce yeterlik': 'en', 'Almanca yeterlik': 'de', 'Fransızca yeterlik': 'fr', 'İspanyolca yeterlik': 'es', 'İtalyanca yeterlik': 'it',
    'Portekizce yeterlik': 'pt', 'Rusça yeterlik': 'ru', 'Çince yeterlik': 'zh', 'Japonca yeterlik': 'ja', 'Korece yeterlik': 'ko',
  };

  /// Arayüz dilinin "ulusal" sayılan ülkeleri. Sıra: [AppLanguage.all].
  static const regionsOfLang = <String, List<String>>{
    'tr': ['tr'], 'en': ['us', 'uk'], 'az': ['az'], 'de': ['de'], 'ar': ['sa', 'eg', 'jo'], 'es': ['es', 'mx', 'co'],
    'ru': ['ru'], 'it': ['it'], 'fr': ['fr'], 'zh': ['cn'], 'ja': ['jp'], 'pt': ['br'], 'hi': ['in'], 'id': ['id'], 'ko': ['kr'],
  };

  /// Ülke adları (Türkçe kaynak; arayüzde tr() ile çevrilir) ve bayrakları.
  static const regionNames = <String, String>{
    'tr': 'Türkiye', 'us': 'ABD', 'uk': 'Birleşik Krallık', 'az': 'Azerbaycan', 'de': 'Almanya', 'sa': 'Suudi Arabistan', 'eg': 'Mısır',
    'jo': 'Ürdün', 'es': 'İspanya', 'mx': 'Meksika', 'co': 'Kolombiya', 'ru': 'Rusya', 'it': 'İtalya', 'fr': 'Fransa', 'cn': 'Çin',
    'jp': 'Japonya', 'br': 'Brezilya', 'in': 'Hindistan', 'id': 'Endonezya', 'kr': 'Güney Kore',
  };
  static const regionFlags = <String, String>{
    'tr': '🇹🇷', 'us': '🇺🇸', 'uk': '🇬🇧', 'az': '🇦🇿', 'de': '🇩🇪', 'sa': '🇸🇦', 'eg': '🇪🇬', 'jo': '🇯🇴', 'es': '🇪🇸', 'mx': '🇲🇽',
    'co': '🇨🇴', 'ru': '🇷🇺', 'it': '🇮🇹', 'fr': '🇫🇷', 'cn': '🇨🇳', 'jp': '🇯🇵', 'br': '🇧🇷', 'in': '🇮🇳', 'id': '🇮🇩', 'kr': '🇰🇷',
  };

  /// Sınav listesi (Sınavlarım, ilk açılış, menü) için üç bölüm:
  /// 1. Ulusal sınavlar: arayüz dilinin ülke(ler)i (Türkçe → ÖSYM/MEB grupları).
  /// 2. Uluslararası sınavlar: bu dille ilgili gruplar ve sınavlar önce.
  /// 3. Diğer ülkelerin sınavları: ülke ülke (Türkçe dışındaki dillerde Türkiye de burada).
  static List<ExamSection> sectionsFor(String lang) {
    // Netice Kolluk: tek bölüm, tek grup (kolluk sınavları), her dilde.
    if (AppFlavor.kolluk) {
      return [ExamSection('ulusal', 'Kolluk sınavları', [ExamGroup('tr:${AppFlavor.kollukGroup}', AppFlavor.kollukGroup, exams, region: 'tr')])];
    }
    final home = regionsOfLang[lang] ?? const <String>[];
    List<ExamGroup> regionGroups(String r) => r == 'tr'
        ? [
            for (final g in groups)
              if (exams.any((e) => e.region == 'tr' && e.group == g)) ExamGroup('tr:$g', g, exams.where((e) => e.region == 'tr' && e.group == g).toList(), region: 'tr'),
          ]
        : [ExamGroup(r, regionNames[r] ?? r, exams.where((e) => e.region == r).toList(), region: r)];

    final national = [for (final r in home) ...regionGroups(r)];

    int rank(Exam e) => e.langs.contains(lang) ? 0 : 1;
    final intl = <ExamGroup>[
      for (final g in intlGroups)
        if (exams.any((e) => e.international && e.group == g))
          ExamGroup('intl:$g', g, [...exams.where((e) => e.international && e.group == g)]..sort((a, b) => rank(a) - rank(b))),
    ];
    // Kararlı sıralama: önce bu dilin yeterlik grubu (Almanca → Almanca yeterlik),
    // sonra bu dile ait sınavı olan gruplar, sonra kalanlar.
    int grank(ExamGroup g) => intlGroupLang[g.title] == lang ? 0 : g.exams.any((e) => e.langs.contains(lang)) ? 1 : 2;
    final ordered = [for (final r in [0, 1, 2]) ...intl.where((g) => grank(g) == r)];

    final others = <ExamGroup>[];
    final seen = <String>{...home};
    for (final l in regionsOfLang.keys) {
      for (final r in regionsOfLang[l]!) {
        if (seen.add(r)) others.addAll(regionGroups(r));
      }
    }
    return [
      ExamSection('ulusal', 'Ulusal sınavlar', national),
      ExamSection('uluslararasi', 'Uluslararası sınavlar', ordered),
      ExamSection('diger', 'Diğer ülkelerin sınavları', others),
    ];
  }

  /// Yazımı süren dersler: katalogda geçebilir, içerik gelene kadar atlanır.
  static const pendingSubjectIds = <String>{};

  static const _kpss = ['tarih', 'cografya', 'vatandaslik', 'turkce', 'matematik', 'genel_kultur'];
  static const _yds = ['grammar', 'u_yds_gramer', 'u_yds_gramer2', 'vocabulary', 'reading', 'u_yds_tipler', 'u_yds_tipler2', 'ceviri_ingilizce', 'gutenberg_en'];
  static const _yokdil = [..._yds, 'u_yokdil_alan'];

  static Exam exam(String id) => exams.firstWhere((e) => e.id == id, orElse: () => exams.first);

  /// Sınavın dersleri. Henüz içeriği gelmemiş ders kimlikleri sessizce atlanır.
  static List<Subject> subjectsOf(String examId) => [
        for (final id in exam(examId).subjectIds)
          if (_secmeler[id] case final s?) s else ...subjects.where((x) => x.id == id).take(1),
      ];

  /// Seçme dersler: mevzuatta tek başlık olan, konuları başka derslerde duran
  /// bölümler (ör. itfaiye sınavındaki "AİİT"). Konular kopyalanmaz, aynı
  /// [Topic] nesnesi gösterilir; ilerleme her yerde ortaktır.
  static const secmeDersler = <String, (String, int, List<String>)>{
    'aiit': ('Atatürk İlkeleri ve İnkılap Tarihi', 0xFF9F1239, ['yuzyil_20_basi', 'kurtulus_hazirlik', 'kurtulus_savas', 'ataturk_inkilaplari', 'tar_ataturk_ilkeleri', 'ataturk_ic_politika', 'ataturk_dis_politika']),
    'itfaiye_dmk': ('Devlet Memurları Kanunu (657)', 0xFF374151, ['km_dmk']),
    'misyon_mevzuat': ('Kolluk Mevzuatı ve İnsan Hakları', 0xFF1E3A8A, ['kol_insan_haklari', 'kol_yetki_kavram', 'kol_genel_kultur', 'km_pvsk', 'km_emniyet_teskilat', 'km_jandarma', 'km_silah', 'km_dmk', 'km_kolluk_disiplin', 'km_pasaport']),
    'idari_yargi': ('İdari Yargı', 0xFF374151, ['huk_iyuk']),
    'silah': ('Silah Bilgisi', 0xFF7C2D12, ['gm_silah_bilgisi']),
  };
  static final Map<String, Subject> _secmeler = {for (final id in secmeDersler.keys) id: _secme(id, allSubjects)};

  static Subject _secme(String id, List<Subject> kaynak) {
    final (ad, renk, konular) = secmeDersler[id]!;
    final hepsi = {for (final s in kaynak) for (final t in s.topics) if (konular.contains(t.id)) t.id: t};
    return Subject(id: id, name: ad, color: renk, topics: [for (final k in konular) ?hepsi[k]]);
  }

  /// Kimliği verilen ders (seçme dersler dahil); yoksa null.
  static Subject? ders(String id) => _secmeler[id] ?? subjects.where((s) => s.id == id).firstOrNull;

  static Subject? subjectOfTopic(String topicId) {
    for (final s in subjects) {
      if (s.topics.any((t) => t.id == topicId)) return s;
    }
    return null;
  }

  static Topic? topic(String id) {
    for (final s in subjects) {
      for (final t in s.topics) {
        if (t.id == id) return t;
      }
    }
    return null;
  }

  static List<Topic> topicsOf(String examId) => [for (final s in subjectsOf(examId)) ...s.topics];

  static List<Question> questionsOf(String examId) => [for (final t in topicsOf(examId)) ...t.questions];

  static final Map<String, int> _counts = {};

  /// Sınavın soru bankasındaki soru sayısı (tüm derslerin tüm konuları).
  static int questionCount(String examId) => _counts[examId] ??= questionsOf(examId).length;

  static List<Hap> hapsOf(String examId) => [for (final t in topicsOf(examId)) ...t.haps];

  static Question? question(String id) {
    for (final s in subjects) {
      for (final t in s.topics) {
        for (final q in t.questions) {
          if (q.id == id) return q;
        }
      }
    }
    return null;
  }

  static Topic? topicOfQuestion(String qid) {
    for (final s in subjects) {
      for (final t in s.topics) {
        if (t.questions.any((q) => q.id == qid)) return t;
      }
    }
    return null;
  }

  // ---------------------------------------------------------------------------
  // İçerik
  // ---------------------------------------------------------------------------

  /// Dersler: content/kaynak/*.json → tool/icerik/uret.py → lib/content/*.g.dart.
  static final List<Subject> subjects = AppFlavor.kolluk ? _kollukSubjects() : allSubjects;

  /// Netice Kolluk: yalnız kolluk sınavlarının dersleri (arama, soru bankası, menü).
  static List<Subject> _kollukSubjects() {
    final ids = {for (final e in exams) ...e.subjectIds};
    final dersler = [for (final s in allSubjects) if (ids.contains(s.id)) s];
    // Dersi hiçbir kolluk sınavında olmayan seçme konular (ör. İYUK) da aranabilsin.
    final var_ = {for (final s in dersler) for (final t in s.topics) t.id};
    return [
      ...dersler,
      for (final id in ids)
        if (secmeDersler.containsKey(id))
          if (_secme(id, allSubjects) case final s when s.topics.isNotEmpty && !s.topics.any((t) => var_.contains(t.id))) s,
    ];
  }

}
