import '../content/all.g.dart';
import 'models.dart';

/// Sınav kataloğu ve içerik (KPSS GY-GK, YDS/YÖKDİL/YDT: İngilizce, Almanca, Fransızca, Arapça, Rusça).
///
/// Sorular Netice Sınav için özgün yazılmıştır; ÖSYM/MEB soruları kopyalanmaz.
/// Diğer sınavların içeriği sonraki paketlerle gelir; sınav listesinde
/// "İçerik yakında" olarak görünür ama geri sayım, hedef ve odak modu çalışır.
class Content {
  Content._();

  static const exams = <Exam>[
    Exam(id: 'kpss_lisans', name: 'KPSS GY-GK (Lisans)', group: 'Kamu', detail: 'Genel Yetenek + Genel Kültür', questionCount: 120, minutes: 130, usualMonth: 7, subjectIds: _kpss),
    Exam(id: 'kpss_onlisans', name: 'KPSS GY-GK (Ön lisans)', group: 'Kamu', detail: 'Genel Yetenek + Genel Kültür', questionCount: 120, minutes: 130, usualMonth: 10, subjectIds: _kpss),
    Exam(id: 'kpss_ortaogretim', name: 'KPSS GY-GK (Ortaöğretim)', group: 'Kamu', detail: 'Genel Yetenek + Genel Kültür', questionCount: 120, minutes: 130, usualMonth: 10, subjectIds: _kpss),
    Exam(id: 'yds', name: 'YDS İngilizce', group: 'Dil', detail: 'Dil bilgisi, kelime, okuma', questionCount: 80, minutes: 180, usualMonth: 4, subjectIds: _yds),
    Exam(id: 'yokdil', name: 'YÖKDİL İngilizce', group: 'Dil', detail: 'Fen, sağlık, sosyal alanları', questionCount: 80, minutes: 180, usualMonth: 3, subjectIds: _yds),
    Exam(id: 'yds_almanca', name: 'YDS Almanca', group: 'Dil', detail: 'Dil bilgisi, kelime, okuma, çeviri', questionCount: 80, minutes: 180, usualMonth: 4, subjectIds: ['almanca']),
    Exam(id: 'yds_fransizca', name: 'YDS Fransızca', group: 'Dil', detail: 'Dil bilgisi, kelime, okuma, çeviri', questionCount: 80, minutes: 180, usualMonth: 4, subjectIds: ['fransizca']),
    Exam(id: 'yds_arapca', name: 'YDS Arapça', group: 'Dil', detail: 'Dil bilgisi, kelime, okuma, çeviri', questionCount: 80, minutes: 180, usualMonth: 4, subjectIds: ['arapca']),
    Exam(id: 'yds_rusca', name: 'YDS Rusça', group: 'Dil', detail: 'Dil bilgisi, kelime, okuma, çeviri', questionCount: 80, minutes: 180, usualMonth: 4, subjectIds: ['rusca']),
    Exam(id: 'yokdil_almanca', name: 'YÖKDİL Almanca', group: 'Dil', detail: 'Fen, sağlık, sosyal alanları', questionCount: 80, minutes: 180, usualMonth: 3, subjectIds: ['almanca']),
    Exam(id: 'yokdil_fransizca', name: 'YÖKDİL Fransızca', group: 'Dil', detail: 'Fen, sağlık, sosyal alanları', questionCount: 80, minutes: 180, usualMonth: 3, subjectIds: ['fransizca']),
    Exam(id: 'yokdil_arapca', name: 'YÖKDİL Arapça', group: 'Dil', detail: 'Fen, sağlık, sosyal alanları', questionCount: 80, minutes: 180, usualMonth: 3, subjectIds: ['arapca']),
    Exam(id: 'yokdil_rusca', name: 'YÖKDİL Rusça', group: 'Dil', detail: 'Fen, sağlık, sosyal alanları', questionCount: 80, minutes: 180, usualMonth: 3, subjectIds: ['rusca']),
    Exam(id: 'ydt_almanca', name: 'YKS YDT Almanca', group: 'Üniversite', detail: 'Yabancı Dil Testi', questionCount: 80, minutes: 120, usualMonth: 6, subjectIds: ['almanca']),
    Exam(id: 'ydt_fransizca', name: 'YKS YDT Fransızca', group: 'Üniversite', detail: 'Yabancı Dil Testi', questionCount: 80, minutes: 120, usualMonth: 6, subjectIds: ['fransizca']),
    Exam(id: 'ydt_arapca', name: 'YKS YDT Arapça', group: 'Üniversite', detail: 'Yabancı Dil Testi', questionCount: 80, minutes: 120, usualMonth: 6, subjectIds: ['arapca']),
    Exam(id: 'ydt_rusca', name: 'YKS YDT Rusça', group: 'Üniversite', detail: 'Yabancı Dil Testi', questionCount: 80, minutes: 120, usualMonth: 6, subjectIds: ['rusca']),
    Exam(id: 'yds_arnavutca', name: 'YDS Arnavutça', group: 'Dil', detail: 'Çeviri soruları', questionCount: 80, minutes: 180, usualMonth: 4, subjectIds: ['arnavutca']),
    Exam(id: 'yds_bosnakca', name: 'YDS Boşnakça', group: 'Dil', detail: 'Çeviri soruları', questionCount: 80, minutes: 180, usualMonth: 4, subjectIds: ['bosnakca']),
    Exam(id: 'yds_cince', name: 'YDS Çince', group: 'Dil', detail: 'Çeviri soruları', questionCount: 80, minutes: 180, usualMonth: 4, subjectIds: ['cince']),
    Exam(id: 'yds_danimarkaca', name: 'YDS Danimarkaca', group: 'Dil', detail: 'Çeviri soruları', questionCount: 80, minutes: 180, usualMonth: 4, subjectIds: ['danimarkaca']),
    Exam(id: 'yds_ermenice', name: 'YDS Ermenice', group: 'Dil', detail: 'Çeviri soruları', questionCount: 80, minutes: 180, usualMonth: 4, subjectIds: ['ermenice']),
    Exam(id: 'yds_gurcuce', name: 'YDS Gürcüce', group: 'Dil', detail: 'Çeviri soruları', questionCount: 80, minutes: 180, usualMonth: 4, subjectIds: ['gurcuce']),
    Exam(id: 'yds_hollandaca', name: 'YDS Hollandaca', group: 'Dil', detail: 'Çeviri soruları', questionCount: 80, minutes: 180, usualMonth: 4, subjectIds: ['hollandaca']),
    Exam(id: 'yds_japonca', name: 'YDS Japonca', group: 'Dil', detail: 'Çeviri soruları', questionCount: 80, minutes: 180, usualMonth: 4, subjectIds: ['japonca']),
    Exam(id: 'yds_korece', name: 'YDS Korece', group: 'Dil', detail: 'Çeviri soruları', questionCount: 80, minutes: 180, usualMonth: 4, subjectIds: ['korece']),
    Exam(id: 'yds_lehce', name: 'YDS Lehçe', group: 'Dil', detail: 'Çeviri soruları', questionCount: 80, minutes: 180, usualMonth: 4, subjectIds: ['lehce']),
    Exam(id: 'yds_macarca', name: 'YDS Macarca', group: 'Dil', detail: 'Çeviri soruları', questionCount: 80, minutes: 180, usualMonth: 4, subjectIds: ['macarca']),
    Exam(id: 'yds_portekizce', name: 'YDS Portekizce', group: 'Dil', detail: 'Çeviri soruları', questionCount: 80, minutes: 180, usualMonth: 4, subjectIds: ['portekizce']),
    Exam(id: 'yds_rumence', name: 'YDS Rumence', group: 'Dil', detail: 'Çeviri soruları', questionCount: 80, minutes: 180, usualMonth: 4, subjectIds: ['rumence']),
    Exam(id: 'yds_sirpca', name: 'YDS Sırpça', group: 'Dil', detail: 'Çeviri soruları', questionCount: 80, minutes: 180, usualMonth: 4, subjectIds: ['sirpca']),
    Exam(id: 'yds_ukraynaca', name: 'YDS Ukraynaca', group: 'Dil', detail: 'Çeviri soruları', questionCount: 80, minutes: 180, usualMonth: 4, subjectIds: ['ukraynaca']),
    Exam(id: 'yds_farsca', name: 'YDS Farsça', group: 'Dil', detail: 'Çeviri soruları', questionCount: 80, minutes: 180, usualMonth: 4, subjectIds: ['farsca']),
    Exam(id: 'yds_yunanca', name: 'YDS Yunanca', group: 'Dil', detail: 'Çeviri soruları', questionCount: 80, minutes: 180, usualMonth: 4, subjectIds: ['yunanca']),
    Exam(id: 'yds_bulgarca', name: 'YDS Bulgarca', group: 'Dil', detail: 'Çeviri soruları', questionCount: 80, minutes: 180, usualMonth: 4, subjectIds: ['bulgarca']),
    Exam(id: 'ales', name: 'ALES', group: 'Lisansüstü', detail: 'Sayısal + Sözel', questionCount: 100, minutes: 150, usualMonth: 5, subjectIds: ['matematik', 'turkce']),
    Exam(id: 'dgs', name: 'DGS', group: 'Lisansüstü', detail: 'Sayısal + Sözel', questionCount: 100, minutes: 150, usualMonth: 7, subjectIds: ['matematik', 'turkce']),
    Exam(id: 'yks_tyt', name: 'YKS TYT', group: 'Üniversite', detail: 'Temel Yeterlilik Testi', questionCount: 120, minutes: 165, usualMonth: 6, subjectIds: ['turkce', 'matematik', 'tarih', 'cografya', 'fizik', 'kimya', 'biyoloji', 'din']),
    Exam(id: 'yks_ayt', name: 'YKS AYT', group: 'Üniversite', detail: 'Alan Yeterlilik Testleri', questionCount: 160, minutes: 180, usualMonth: 6, subjectIds: ['matematik', 'edebiyat', 'tarih', 'cografya', 'fizik', 'kimya', 'biyoloji']),
    Exam(id: 'yks_ydt', name: 'YKS YDT', group: 'Üniversite', detail: 'Yabancı Dil Testi', questionCount: 80, minutes: 120, usualMonth: 6, subjectIds: _yds),
    Exam(id: 'lgs', name: 'LGS', group: 'Lise', detail: '8. sınıf merkezi sınav', questionCount: 90, minutes: 155, usualMonth: 6, subjectIds: ['turkce', 'matematik', 'fen', 'inkilap', 'din', 'grammar', 'vocabulary']),
    Exam(id: 'ehliyet', name: 'Ehliyet (e-sınav)', group: 'Sürücü', detail: 'Trafik, motor, ilk yardım, adap', questionCount: 50, minutes: 45, usualMonth: 0, subjectIds: ['trafik', 'ilkyardim', 'motor', 'trafik_adabi']),
    Exam(id: 'tus', name: 'TUS', group: 'Sağlık', detail: 'Temel + Klinik Tıp Bilimleri', questionCount: 200, minutes: 300, usualMonth: 3, subjectIds: ['tip_temel', 'biyoloji']),
    Exam(id: 'dus', name: 'DUS', group: 'Sağlık', detail: 'Diş hekimliği uzmanlık', questionCount: 120, minutes: 150, usualMonth: 4, subjectIds: ['tip_temel', 'biyoloji']),
    Exam(id: 'kpss_oabt', name: 'MEB-AGS (Akademi Giriş Sınavı)', group: 'Öğretmenlik', detail: 'Eğitim bilimleri, mevzuat, sözel-sayısal, tarih-coğrafya', questionCount: 80, minutes: 150, usualMonth: 5, subjectIds: ['egitim_bilimleri', 'meb_mevzuat', 'turkce', 'matematik', 'tarih', 'cografya']),
    Exam(id: 'kpss_a', name: 'KPSS A Grubu', group: 'Kamu', detail: 'Hukuk, iktisat, işletme...', questionCount: 80, minutes: 120, usualMonth: 7, subjectIds: ['hukuk', 'vatandaslik', 'turkce', 'matematik', 'tarih', 'cografya']),
    Exam(id: 'hmgs', name: 'HMGS', group: 'Kamu', detail: 'Hâkimlik ve savcılık ön sınavı', questionCount: 120, minutes: 150, usualMonth: 4, subjectIds: ['hukuk', 'vatandaslik', 'turkce', 'matematik', 'tarih', 'cografya']),
    Exam(id: 'ekpss', name: 'EKPSS', group: 'Kamu', detail: 'Engelli kamu personeli seçme', questionCount: 120, minutes: 130, usualMonth: 4, subjectIds: _kpss),

    // Güvenlik ve askerî sınavlar (adaylar, görevdeki personel, emekliler).
    // Bunlar hazırlık girişleridir: resmî soru sayısı, süre ve tarih kurumların
    // güncel kılavuzunda ilan edilir ve burada verilmez. questionCount/minutes
    // uygulamadaki karma deneme boyutudur (50 soru / 60 dk, 40 soru / 45 dk);
    // usualMonth 0: tarihi kullanıcı girer (girmezse 30 günlük tahmini geri sayım).
    // Yeni girişleri listenin SONUNA ekleyin: düello kodu sınavın sırasını kullanır.
    Exam(id: 'guv_polis_akademisi', name: 'Polis Akademisi girişi', group: 'Güvenlik', detail: 'Hazırlık · güncel kılavuzu kontrol edin', questionCount: 50, minutes: 60, usualMonth: 0, subjectIds: [..._kpss, 'kolluk', 'mulakat']),
    Exam(id: 'guv_polis_okullari', name: 'Polis okulları (polis memurluğu)', group: 'Güvenlik', detail: 'Hazırlık · güncel kılavuzu kontrol edin', questionCount: 50, minutes: 60, usualMonth: 0, subjectIds: [..._kpss, 'kolluk', 'mulakat']),
    Exam(id: 'guv_komiser_terfi', name: 'Komiser yardımcılığı ve rütbe terfi', group: 'Güvenlik', detail: 'Hazırlık · güncel kılavuzu kontrol edin', questionCount: 50, minutes: 60, usualMonth: 0, subjectIds: ['kolluk', 'vatandaslik', 'turkce', 'mulakat']),
    Exam(id: 'guv_ozel_harekat', name: 'Özel harekât', group: 'Güvenlik', detail: 'Hazırlık · güncel kılavuzu kontrol edin', questionCount: 40, minutes: 45, usualMonth: 0, subjectIds: ['kolluk', 'ilkyardim', 'vatandaslik', 'mulakat']),
    Exam(id: 'guv_bekci', name: 'Çarşı ve mahalle bekçisi', group: 'Güvenlik', detail: 'Hazırlık · güncel kılavuzu kontrol edin', questionCount: 40, minutes: 45, usualMonth: 0, subjectIds: ['kolluk', 'vatandaslik', 'ilkyardim', 'mulakat']),
    Exam(id: 'guv_jsga', name: 'Jandarma ve Sahil Güvenlik Akademisi', group: 'Güvenlik', detail: 'Hazırlık · güncel kılavuzu kontrol edin', questionCount: 50, minutes: 60, usualMonth: 0, subjectIds: [..._kpss, 'kolluk', 'askeri', 'mulakat']),
    Exam(id: 'guv_jandarma_astsubay', name: 'Jandarma / Sahil Güvenlik astsubay ve uzman erbaş', group: 'Güvenlik', detail: 'Hazırlık · güncel kılavuzu kontrol edin', questionCount: 50, minutes: 60, usualMonth: 0, subjectIds: [..._kpss, 'askeri', 'kolluk', 'mulakat']),
    Exam(id: 'guv_msu', name: 'MSÜ askerî öğrenci', group: 'Güvenlik', detail: 'Hazırlık · güncel kılavuzu kontrol edin', questionCount: 50, minutes: 60, usualMonth: 0, subjectIds: ['turkce', 'matematik', 'fen', 'tarih', 'cografya', 'inkilap', 'askeri', 'mulakat']),
    Exam(id: 'guv_amyo', name: 'Astsubay meslek yüksekokulları', group: 'Güvenlik', detail: 'Hazırlık · güncel kılavuzu kontrol edin', questionCount: 50, minutes: 60, usualMonth: 0, subjectIds: ['turkce', 'matematik', 'fen', 'tarih', 'cografya', 'inkilap', 'askeri', 'mulakat']),
    Exam(id: 'guv_uzman_cavus', name: 'Uzman çavuş / sözleşmeli er', group: 'Güvenlik', detail: 'Hazırlık · güncel kılavuzu kontrol edin', questionCount: 40, minutes: 45, usualMonth: 0, subjectIds: ['turkce', 'matematik', 'inkilap', 'askeri', 'ilkyardim', 'mulakat']),
    Exam(id: 'guv_tsk_terfi', name: 'TSK terfi ve kurs sınavları', group: 'Güvenlik', detail: 'Hazırlık · güncel kılavuzu kontrol edin', questionCount: 50, minutes: 60, usualMonth: 0, subjectIds: ['askeri', 'inkilap', 'vatandaslik', ..._yds]),
    Exam(id: 'guv_korucu', name: 'Güvenlik korucusu', group: 'Güvenlik', detail: 'Hazırlık · güncel kılavuzu kontrol edin', questionCount: 40, minutes: 45, usualMonth: 0, subjectIds: ['askeri', 'vatandaslik', 'ilkyardim', 'mulakat']),
    Exam(id: 'guv_gumruk', name: 'Gümrük muhafaza memurluğu', group: 'Güvenlik', detail: 'Hazırlık · güncel kılavuzu kontrol edin', questionCount: 50, minutes: 60, usualMonth: 0, subjectIds: [..._kpss, 'kolluk', 'mulakat']),
    Exam(id: 'guv_infaz', name: 'İnfaz ve koruma memurluğu', group: 'Güvenlik', detail: 'Hazırlık · güncel kılavuzu kontrol edin', questionCount: 50, minutes: 60, usualMonth: 0, subjectIds: [..._kpss, 'kolluk', 'mulakat']),
    Exam(id: 'guv_ozel_guvenlik', name: 'Özel güvenlik (ÖGG)', group: 'Güvenlik', detail: 'Hazırlık · güncel kılavuzu kontrol edin', questionCount: 40, minutes: 45, usualMonth: 0, subjectIds: ['kolluk', 'ilkyardim', 'vatandaslik']),
    Exam(id: 'guv_itfaiye', name: 'İtfaiye eri', group: 'Güvenlik', detail: 'Hazırlık · güncel kılavuzu kontrol edin', questionCount: 40, minutes: 45, usualMonth: 0, subjectIds: ['turkce', 'matematik', 'ilkyardim', 'trafik', 'mulakat']),
    Exam(id: 'guv_misyon', name: 'Misyon koruma ve yurt dışı görev (BM/NATO)', group: 'Güvenlik', detail: 'Hazırlık · güncel kılavuzu kontrol edin', questionCount: 50, minutes: 60, usualMonth: 0, subjectIds: ['misyon', ..._yds, 'arapca', 'fransizca', 'rusca', 'ilkyardim', 'mulakat']),

    // Öğretmenlik: MEB-AGS kapsamındaki ÖABT branşları (alan bilgisi + alan eğitimi).
    Exam(id: 'oabt_turkce', name: 'ÖABT Türkçe', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 115, usualMonth: 5, subjectIds: ['turkce', 'edebiyat', 'ae_turkce']),
    Exam(id: 'oabt_ilk_matematik', name: 'ÖABT İlköğretim Matematik', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 115, usualMonth: 5, subjectIds: ['matematik', 'ae_ilk_matematik']),
    Exam(id: 'oabt_fen', name: 'ÖABT Fen Bilimleri', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 115, usualMonth: 5, subjectIds: ['fen', 'fizik', 'kimya', 'biyoloji', 'ae_fen']),
    Exam(id: 'oabt_sosyal', name: 'ÖABT Sosyal Bilgiler', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 115, usualMonth: 5, subjectIds: ['tarih', 'inkilap', 'cografya', 'vatandaslik', 'ae_sosyal']),
    Exam(id: 'oabt_edebiyat', name: 'ÖABT Türk Dili ve Edebiyatı', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 115, usualMonth: 5, subjectIds: ['edebiyat', 'turkce', 'ae_edebiyat']),
    Exam(id: 'oabt_tarih', name: 'ÖABT Tarih', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 115, usualMonth: 5, subjectIds: ['tarih', 'inkilap', 'ae_tarih']),
    Exam(id: 'oabt_cografya', name: 'ÖABT Coğrafya', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 115, usualMonth: 5, subjectIds: ['cografya', 'ae_cografya']),
    Exam(id: 'oabt_lise_matematik', name: 'ÖABT Lise Matematik', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 115, usualMonth: 5, subjectIds: ['matematik', 'ileri_matematik', 'ae_lise_matematik']),
    Exam(id: 'oabt_fizik', name: 'ÖABT Fizik', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 115, usualMonth: 5, subjectIds: ['fizik', 'ae_fizik']),
    Exam(id: 'oabt_kimya', name: 'ÖABT Kimya', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 115, usualMonth: 5, subjectIds: ['kimya', 'ae_kimya']),
    Exam(id: 'oabt_biyoloji', name: 'ÖABT Biyoloji', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 115, usualMonth: 5, subjectIds: ['biyoloji', 'ae_biyoloji']),
    Exam(id: 'oabt_din', name: 'ÖABT Din Kültürü ve Ahlak Bilgisi', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 115, usualMonth: 5, subjectIds: ['din', 'ihl_meslek', 'ae_din']),
    Exam(id: 'oabt_imam_hatip', name: 'ÖABT İmam Hatip Lisesi Meslek Dersleri', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 115, usualMonth: 5, subjectIds: ['ihl_meslek', 'din', 'ae_din']),
    Exam(id: 'oabt_ingilizce', name: 'ÖABT İngilizce', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 115, usualMonth: 5, subjectIds: ['ingilizce_alan', 'grammar', 'vocabulary', 'reading']),
    Exam(id: 'oabt_almanca', name: 'ÖABT Almanca', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 115, usualMonth: 5, subjectIds: ['almanca', 'ae_almanca']),
    Exam(id: 'oabt_arapca', name: 'ÖABT Arapça', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 115, usualMonth: 5, subjectIds: ['arapca', 'ae_arapca']),
    Exam(id: 'oabt_rehberlik', name: 'ÖABT Rehberlik ve Psikolojik Danışmanlık', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 115, usualMonth: 5, subjectIds: ['rehberlik']),
    Exam(id: 'oabt_sinif', name: 'ÖABT Sınıf Öğretmenliği', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 115, usualMonth: 5, subjectIds: ['sinif_ogretmenligi', 'turkce', 'matematik', 'fen']),
    Exam(id: 'oabt_okul_oncesi', name: 'ÖABT Okul Öncesi', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 115, usualMonth: 5, subjectIds: ['okul_oncesi']),
    Exam(id: 'oabt_beden', name: 'ÖABT Beden Eğitimi ve Spor', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 115, usualMonth: 5, subjectIds: ['beden_egitimi']),
    Exam(id: 'oabt_bilisim', name: 'ÖABT Bilişim Teknolojileri', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 115, usualMonth: 5, subjectIds: ['bilisim']),
    Exam(id: 'oabt_ozel_egitim', name: 'ÖABT Özel Eğitim', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 115, usualMonth: 5, subjectIds: ['ozel_egitim']),
    Exam(id: 'oabt_muzik', name: 'ÖABT Müzik', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 115, usualMonth: 5, subjectIds: ['muzik']),
    Exam(id: 'oabt_gorsel', name: 'ÖABT Görsel Sanatlar', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 115, usualMonth: 5, subjectIds: ['gorsel_sanatlar']),
    Exam(id: 'oabt_felsefe', name: 'ÖABT Felsefe Grubu', group: 'Öğretmenlik', detail: 'Alan bilgisi ve alan eğitimi', questionCount: 50, minutes: 115, usualMonth: 5, subjectIds: ['felsefe']),
  ];

  static const groups = ['Kamu', 'Öğretmenlik', 'Dil', 'Lisansüstü', 'Üniversite', 'Lise', 'Sürücü', 'Sağlık', 'Güvenlik'];

  /// Yazımı süren dersler: katalogda geçebilir, içerik gelene kadar atlanır.
  static const pendingSubjectIds = <String>{};

  static const _kpss = ['tarih', 'cografya', 'vatandaslik', 'turkce', 'matematik'];
  static const _yds = ['grammar', 'vocabulary', 'reading'];

  static Exam exam(String id) => exams.firstWhere((e) => e.id == id, orElse: () => exams.first);

  /// Sınavın dersleri. Henüz içeriği gelmemiş ders kimlikleri sessizce atlanır.
  static List<Subject> subjectsOf(String examId) => [
        for (final id in exam(examId).subjectIds) ...subjects.where((x) => x.id == id).take(1),
      ];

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
  static const subjects = allSubjects;

}
