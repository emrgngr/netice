import 'models.dart';

/// Sınav kataloğu ve ilk sürümle gelen içerik (KPSS GY-GK + YDS İngilizce).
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
    Exam(id: 'ales', name: 'ALES', group: 'Lisansüstü', detail: 'Sayısal + Sözel', questionCount: 100, minutes: 150, usualMonth: 5),
    Exam(id: 'dgs', name: 'DGS', group: 'Lisansüstü', detail: 'Sayısal + Sözel', questionCount: 100, minutes: 150, usualMonth: 7),
    Exam(id: 'yks_tyt', name: 'YKS TYT', group: 'Üniversite', detail: 'Temel Yeterlilik Testi', questionCount: 120, minutes: 165, usualMonth: 6),
    Exam(id: 'yks_ayt', name: 'YKS AYT', group: 'Üniversite', detail: 'Alan Yeterlilik Testleri', questionCount: 160, minutes: 180, usualMonth: 6),
    Exam(id: 'yks_ydt', name: 'YKS YDT', group: 'Üniversite', detail: 'Yabancı Dil Testi', questionCount: 80, minutes: 120, usualMonth: 6, subjectIds: _yds),
    Exam(id: 'lgs', name: 'LGS', group: 'Lise', detail: '8. sınıf merkezi sınav', questionCount: 90, minutes: 155, usualMonth: 6),
    Exam(id: 'ehliyet', name: 'Ehliyet (e-sınav)', group: 'Sürücü', detail: 'Trafik, motor, ilk yardım, adap', questionCount: 50, minutes: 45, usualMonth: 0),
    Exam(id: 'tus', name: 'TUS', group: 'Sağlık', detail: 'Temel + Klinik Tıp Bilimleri', questionCount: 200, minutes: 300, usualMonth: 3),
    Exam(id: 'dus', name: 'DUS', group: 'Sağlık', detail: 'Diş hekimliği uzmanlık', questionCount: 120, minutes: 150, usualMonth: 4),
    Exam(id: 'kpss_oabt', name: 'KPSS ÖABT', group: 'Kamu', detail: 'Öğretmenlik alan bilgisi', questionCount: 75, minutes: 150, usualMonth: 7),
    Exam(id: 'kpss_a', name: 'KPSS A Grubu', group: 'Kamu', detail: 'Hukuk, iktisat, işletme...', questionCount: 80, minutes: 120, usualMonth: 7),
    Exam(id: 'hmgs', name: 'HMGS', group: 'Kamu', detail: 'Hâkimlik ve savcılık ön sınavı', questionCount: 120, minutes: 150, usualMonth: 4),
    Exam(id: 'ekpss', name: 'EKPSS', group: 'Kamu', detail: 'Engelli kamu personeli seçme', questionCount: 120, minutes: 130, usualMonth: 4),
  ];

  static const groups = ['Kamu', 'Dil', 'Lisansüstü', 'Üniversite', 'Lise', 'Sürücü', 'Sağlık'];

  static const _kpss = ['tarih', 'cografya', 'vatandaslik', 'turkce', 'matematik'];
  static const _yds = ['grammar', 'vocabulary'];

  static Exam exam(String id) => exams.firstWhere((e) => e.id == id, orElse: () => exams.first);

  static List<Subject> subjectsOf(String examId) =>
      exam(examId).subjectIds.map((s) => subjects.firstWhere((x) => x.id == s)).toList();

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

  static const subjects = <Subject>[
    Subject(id: 'tarih', name: 'Tarih', color: 0xFFE8467C, topics: [
      Topic(
        id: 'osmanli_kurulus',
        title: 'Osmanlı Kuruluş Dönemi',
        minutes: 5,
        summary: [
          SummaryPart('Osman Bey', 'Söğüt ve Domaniç çevresinde kurulan beylik, Bizans sınırında olduğu için gaza (sınır savaşları) yoluyla hızla büyüdü. Kuruluş geleneksel olarak 1299 kabul edilir. Osman Bey döneminde Koyunhisar (Bafeus) Savaşı ile Bizans\'a karşı ilk önemli zafer kazanıldı.'),
          SummaryPart('Orhan Bey', 'Bursa alındı ve başkent yapıldı (1326). İlk Osmanlı parası (akçe) basıldı (1327). İzmit ve İznik alındı; İznik\'te ilk medrese açıldı (1331). Yaya ve müsellem adıyla ilk düzenli ordu kuruldu. Karesioğulları beyliği alınarak ilk kez bir Türk beyliği topraklara katıldı. Çimpe Kalesi ile Rumeli\'ye geçildi.'),
          SummaryPart('I. Murat', 'Edirne alınıp başkent yapıldı. Pençik sistemi ve devşirme ile Kapıkulu ocakları kuruldu. Sırpsındığı (1364) ve I. Kosova (1389) savaşları kazanıldı; I. Kosova\'da Murat Hüdavendigâr şehit oldu.'),
          SummaryPart('Yıldırım Bayezid', 'İstanbul ilk kez kuşatıldı, Anadolu Hisarı (Güzelce Hisar) yapıldı. Niğbolu Savaşı (1396) ile Haçlılar yenildi. Ankara Savaşı\'nda (1402) Timur\'a yenilince Fetret Devri (1402–1413) başladı; Çelebi Mehmet devleti yeniden birleştirdi.'),
        ],
        mustKnow: [
          'İlk para: Orhan Bey, 1327 (akçe).',
          'İlk medrese: İznik, 1331.',
          'İlk düzenli ordu: yaya ve müsellem (Orhan Bey).',
          'Fetret Devri: Ankara Savaşı (1402) sonrası, 1413\'te Çelebi Mehmet ile biter.',
        ],
        haps: [
          Hap('h_osm_1', 'İlk Osmanlı parası hangi padişah döneminde basıldı?', 'Orhan Bey döneminde, 1327\'de (akçe).', hot: true),
          Hap('h_osm_2', 'İlk Osmanlı medresesi nerede açıldı?', 'İznik\'te, 1331\'de.', hot: true),
          Hap('h_osm_3', 'Devşirme sistemi hangi padişah döneminde başladı?', 'I. Murat döneminde.'),
          Hap('h_osm_4', 'Fetret Devri\'ni başlatan savaş hangisidir?', 'Ankara Savaşı (1402), Timur\'a karşı.', hot: true),
          Hap('h_osm_5', 'Osmanlı\'ya katılan ilk Türk beyliği hangisidir?', 'Karesioğulları (Orhan Bey döneminde).'),
        ],
        questions: [
          Question('q_osm_1', 'Aşağıdakilerden hangisi Orhan Bey döneminde gerçekleşen gelişmelerden biri değildir?', ['İlk Osmanlı parasının basılması', 'İznik\'te ilk medresenin açılması', 'Yaya ve müsellem ordusunun kurulması', 'Devşirme sisteminin uygulanmaya başlanması', 'Bursa\'nın başkent yapılması'], 3, 'Devşirme sistemi I. Murat döneminde başlamıştır. Diğerlerinin hepsi Orhan Bey dönemine aittir.'),
          Question('q_osm_2', 'Osmanlı Devleti\'nde Fetret Devri\'nin başlamasına yol açan olay aşağıdakilerden hangisidir?', ['Niğbolu Savaşı', 'Ankara Savaşı', 'I. Kosova Savaşı', 'Varna Savaşı', 'Sırpsındığı Savaşı'], 1, '1402 Ankara Savaşı\'nda Yıldırım Bayezid\'in Timur\'a yenilmesi taht kavgalarını ve Fetret Devri\'ni başlatmıştır.', level: 1),
          Question('q_osm_3', 'Karesioğulları Beyliği\'nin Osmanlı topraklarına katılmasının en önemli sonucu aşağıdakilerden hangisidir?', ['İlk kez deniz kuvvetine sahip olunması ve Rumeli\'ye geçişin kolaylaşması', 'Anadolu Türk birliğinin tamamen sağlanması', 'İstanbul\'un ilk kez kuşatılması', 'Kapıkulu ocaklarının kurulması', 'Bizans\'ın vergiye bağlanması'], 0, 'Karesioğulları\'nın donanma birikimi Osmanlı\'ya geçti; bu da Çanakkale üzerinden Rumeli\'ye geçişi kolaylaştırdı.', level: 3),
          Question('q_osm_4', 'Pençik sistemi ve Kapıkulu ocaklarının kuruluşu hangi padişah dönemine aittir?', ['Osman Bey', 'Orhan Bey', 'I. Murat', 'Yıldırım Bayezid', 'Çelebi Mehmet'], 2, 'Pençik (savaş esirlerinin beşte biri) ve devşirme sistemleri I. Murat döneminde Kapıkulu ocaklarını oluşturmuştur.', level: 1),
          Question('q_osm_5', 'Anadolu Hisarı\'nı (Güzelce Hisar) yaptıran padişah aşağıdakilerden hangisidir?', ['Orhan Bey', 'I. Murat', 'Yıldırım Bayezid', 'II. Murat', 'II. Mehmet'], 2, 'Yıldırım Bayezid, İstanbul kuşatması hazırlığı için Anadolu Hisarı\'nı yaptırmıştır. Rumeli Hisarı ise II. Mehmet döneminde yapılmıştır.'),
        ],
      ),
      Topic(
        id: 'kurtulus_hazirlik',
        title: 'Kurtuluş Savaşı Hazırlık Dönemi',
        minutes: 5,
        summary: [
          SummaryPart('Mondros ve işgaller', 'Mondros Ateşkes Antlaşması (30 Ekim 1918) ile Osmanlı Devleti fiilen sona erdi. 7. madde ile İtilaf Devletleri güvenliklerini tehdit eden her yeri işgal etme hakkı aldı; 24. madde Doğu Anadolu\'daki altı vilayette (Vilayet-i Sitte) karışıklık çıkarsa işgal imkânı veriyordu.'),
          SummaryPart('Samsun\'dan Sivas\'a', 'Mustafa Kemal 19 Mayıs 1919\'da Samsun\'a çıktı. Havza Genelgesi ile mitingler düzenlenmesi istendi. Amasya Genelgesi (22 Haziran 1919) Kurtuluş Savaşı\'nın amacını, gerekçesini ve yöntemini ilk kez ortaya koydu: "Milletin bağımsızlığını yine milletin azim ve kararı kurtaracaktır."'),
          SummaryPart('Kongreler', 'Erzurum Kongresi (23 Temmuz–7 Ağustos 1919) toplanış bakımından bölgesel, alınan kararlar bakımından ulusaldır; manda ve himaye ilk kez reddedildi. Sivas Kongresi (4–11 Eylül 1919) toplanış ve kararlar bakımından ulusaldır; cemiyetler Anadolu ve Rumeli Müdafaa-i Hukuk Cemiyeti adıyla birleştirildi.'),
          SummaryPart('Misak-ı Millî ve TBMM', 'Son Osmanlı Mebusan Meclisi Misak-ı Millî\'yi kabul etti (28 Ocak 1920). İstanbul\'un resmen işgali (16 Mart 1920) ve Meclis\'in dağıtılması üzerine TBMM 23 Nisan 1920\'de Ankara\'da açıldı.'),
        ],
        mustKnow: [
          'Amaç, gerekçe ve yöntem ilk kez: Amasya Genelgesi.',
          'Manda ve himaye ilk kez reddedildi: Erzurum Kongresi.',
          'Tüm cemiyetler birleşti: Sivas Kongresi.',
          'Misak-ı Millî: son Osmanlı Mebusan Meclisi, 28 Ocak 1920.',
        ],
        haps: [
          Hap('h_kur_1', '"Milletin bağımsızlığını yine milletin azim ve kararı kurtaracaktır." ifadesi hangi belgededir?', 'Amasya Genelgesi (22 Haziran 1919).', hot: true),
          Hap('h_kur_2', 'Toplanış bakımından bölgesel, kararları bakımından ulusal olan kongre hangisidir?', 'Erzurum Kongresi.', hot: true),
          Hap('h_kur_3', 'Mondros\'un hangi maddesi Doğu Anadolu\'daki altı vilayetle ilgilidir?', '24. madde.'),
          Hap('h_kur_4', 'TBMM ne zaman açıldı?', '23 Nisan 1920, Ankara.'),
        ],
        questions: [
          Question('q_kur_1', 'Kurtuluş Savaşı\'nın amacı, gerekçesi ve yöntemi ilk kez aşağıdakilerden hangisinde belirtilmiştir?', ['Havza Genelgesi', 'Amasya Genelgesi', 'Erzurum Kongresi', 'Sivas Kongresi', 'Misak-ı Millî'], 1, 'Amasya Genelgesi; vatanın bütünlüğü ve milletin bağımsızlığının tehlikede olduğunu (gerekçe), bunun milletin azim ve kararıyla kurtarılacağını (yöntem) belirtir.', level: 1),
          Question('q_kur_2', 'Manda ve himayenin ilk kez reddedildiği toplantı aşağıdakilerden hangisidir?', ['Sivas Kongresi', 'Amasya Görüşmeleri', 'Erzurum Kongresi', 'Balıkesir Kongresi', 'Alaşehir Kongresi'], 2, 'Erzurum Kongresi\'nde "Manda ve himaye kabul olunamaz." kararı alınmıştır.'),
          Question('q_kur_3', 'Mondros Ateşkes Antlaşması\'nın hangi maddesi İtilaf Devletleri\'ne istedikleri yeri işgal etme hakkı vermiştir?', ['5. madde', '7. madde', '10. madde', '16. madde', '24. madde'], 1, '7. madde, güvenliklerini tehdit eden bir durum olursa İtilaf Devletleri\'ne herhangi bir stratejik noktayı işgal hakkı tanır.'),
          Question('q_kur_4', 'Aşağıdakilerden hangisi Sivas Kongresi\'nin ulusal nitelikte olduğunu gösterir?', ['Doğu illerinden delegelerin katılması', 'Yurdun her yerinden delegelerin katılması ve cemiyetlerin birleştirilmesi', 'Manda ve himayenin reddedilmesi', 'Kuva-yı Milliye\'nin etkin kılınması', 'Temsil Heyeti\'nin seçilmesi'], 1, 'Sivas Kongresi\'ne yurdun farklı bölgelerinden delegeler katılmış, tüm cemiyetler tek çatı altında birleştirilmiştir.', level: 3),
        ],
      ),
    ]),
    Subject(id: 'cografya', name: 'Coğrafya', color: 0xFF0EA5E9, topics: [
      Topic(
        id: 'turkiye_konum',
        title: 'Türkiye\'nin Coğrafi Konumu',
        minutes: 4,
        summary: [
          SummaryPart('Matematik (mutlak) konum', 'Türkiye 36°–42° kuzey enlemleri ile 26°–45° doğu boylamları arasındadır. Kuzey yarım kürede ve orta kuşaktadır; dört mevsim belirgin yaşanır. Güneşten gelen ışınlar yıl boyunca öğle vakti güneyden gelir, bu yüzden dağların güney yamaçları daha sıcaktır.'),
          SummaryPart('Boylam farkı ve saat', 'En batı ile en doğu arasında 19 boylam fark vardır. Her boylam 4 dakikalık yerel saat farkı yarattığından iki uç arasında 76 dakika fark oluşur. Güneş Türkiye\'de önce doğuda doğar. Ülke genelinde tek ortak saat (UTC+3) kullanılır.'),
          SummaryPart('Göreceli (özel) konum', 'Asya ile Avrupa arasında köprüdür; üç tarafı denizlerle çevrilidir. Boğazlar sayesinde Karadeniz ile Akdeniz arasında geçiş noktasıdır. Enerji koridorları ve ticaret yolları üzerinde olması jeopolitik önemini artırır.'),
        ],
        mustKnow: [
          'Enlem: 36°–42° K. Boylam: 26°–45° D.',
          'Yerel saat farkı: 19 boylam × 4 dk = 76 dk.',
          'Güney yamaçlar daha sıcak: ışınlar güneyden gelir (matematik konum).',
        ],
        haps: [
          Hap('h_cog_1', 'Türkiye\'nin en doğusu ile en batısı arasında kaç dakika yerel saat farkı vardır?', '76 dakika (19 boylam × 4 dakika).', hot: true),
          Hap('h_cog_2', 'Türkiye hangi enlemler arasındadır?', '36° ve 42° kuzey enlemleri.'),
          Hap('h_cog_3', 'Dağların güney yamaçlarının daha sıcak olmasının nedeni hangi konum özelliğidir?', 'Matematik konum: Türkiye Yengeç Dönencesi\'nin kuzeyindedir, ışınlar güneyden gelir.'),
        ],
        questions: [
          Question('q_cog_1', 'Türkiye\'nin en doğusu ile en batısı arasındaki yerel saat farkı kaç dakikadır?', ['60', '64', '72', '76', '80'], 3, '45 − 26 = 19 boylam farkı vardır. 19 × 4 = 76 dakika.', level: 1),
          Question('q_cog_2', 'Türkiye\'de dağların güney yamaçlarının kuzey yamaçlarına göre daha sıcak olması aşağıdakilerden hangisiyle açıklanır?', ['Üç tarafının denizlerle çevrili olmasıyla', 'Kuzey yarım kürede ve Yengeç Dönencesi\'nin kuzeyinde olmasıyla', 'Ortalama yükseltinin fazla olmasıyla', 'Doğu yarım kürede olmasıyla', 'Asya ile Avrupa arasında olmasıyla'], 1, 'Türkiye Yengeç Dönencesi\'nin kuzeyinde olduğundan öğle güneşi yıl boyunca güneyden gelir; güney yamaçlar daha çok ışık alır.'),
          Question('q_cog_3', 'Aşağıdakilerden hangisi Türkiye\'nin göreceli (özel) konumunun bir sonucudur?', ['Dört mevsimin belirgin yaşanması', 'Doğu ile batı arasında saat farkı olması', 'Boğazlar sayesinde stratejik öneme sahip olması', 'Gölge boyunun kuzeye doğru uzaması', 'Kuzeye gidildikçe sıcaklığın azalması'], 2, 'Boğazlar ve kıtalar arası köprü olma özel konumla ilgilidir; diğer seçenekler matematik konumun sonuçlarıdır.', level: 2),
        ],
      ),
    ]),
    Subject(id: 'vatandaslik', name: 'Vatandaşlık', color: 0xFF8B5CF6, topics: [
      Topic(
        id: 'anayasa_temel',
        title: '1982 Anayasası Temel İlkeler',
        minutes: 4,
        summary: [
          SummaryPart('Değiştirilemez maddeler', 'Anayasanın ilk üç maddesi değiştirilemez ve değiştirilmesi teklif edilemez (4. madde). 1. madde: Türkiye Devleti bir Cumhuriyettir. 2. madde: Cumhuriyetin nitelikleri. 3. madde: Devletin bütünlüğü, resmî dili (Türkçe), bayrağı, millî marşı (İstiklal Marşı) ve başkenti (Ankara).'),
          SummaryPart('Cumhuriyetin nitelikleri', '2. maddeye göre Türkiye Cumhuriyeti; toplumun huzuru, millî dayanışma ve adalet anlayışı içinde, insan haklarına saygılı, Atatürk milliyetçiliğine bağlı, başlangıçta belirtilen temel ilkelere dayanan, demokratik, laik ve sosyal bir hukuk Devletidir.'),
          SummaryPart('Yasama', 'TBMM 600 milletvekilinden oluşur. Seçimler beş yılda bir yapılır. 18 yaşını dolduran her Türk milletvekili seçilebilir (diğer şartlar saklıdır).'),
        ],
        mustKnow: [
          'Değiştirilemez: 1, 2 ve 3. maddeler (4. madde güvencesiyle).',
          'TBMM: 600 milletvekili, seçim 5 yılda bir.',
          'Milletvekili seçilme yaşı: 18.',
        ],
        haps: [
          Hap('h_vat_1', 'Anayasanın hangi maddeleri değiştirilemez?', 'İlk üç madde; güvencesi 4. maddededir.', hot: true),
          Hap('h_vat_2', 'TBMM kaç milletvekilinden oluşur?', '600.'),
          Hap('h_vat_3', 'Başkent, bayrak ve millî marş Anayasanın hangi maddesindedir?', '3. madde.'),
        ],
        questions: [
          Question('q_vat_1', '1982 Anayasası\'na göre aşağıdakilerden hangisi değiştirilemez hükümler arasında yer almaz?', ['Devletin şeklinin Cumhuriyet olması', 'Cumhuriyetin nitelikleri', 'Başkentin Ankara olması', 'Resmî dilin Türkçe olması', 'Seçimlerin beş yılda bir yapılması'], 4, 'Seçimlerin süresi değiştirilemez hükümler arasında değildir; nitekim 2017\'de 4 yıldan 5 yıla çıkarılmıştır.', level: 1),
          Question('q_vat_2', 'Türkiye Büyük Millet Meclisi kaç milletvekilinden oluşur?', ['450', '500', '550', '600', '650'], 3, '2017 Anayasa değişikliği ile milletvekili sayısı 550\'den 600\'e çıkarılmıştır.', level: 1),
          Question('q_vat_3', 'İlk üç maddenin değiştirilemeyeceğini ve değiştirilmesinin teklif edilemeyeceğini düzenleyen madde hangisidir?', ['2. madde', '4. madde', '5. madde', '6. madde', '10. madde'], 1, 'Anayasanın 4. maddesi ilk üç maddeyi güvence altına alır.'),
        ],
      ),
    ]),
    Subject(id: 'turkce', name: 'Türkçe', color: 0xFFF59E0B, topics: [
      Topic(
        id: 'sozcukte_anlam',
        title: 'Sözcükte Anlam',
        minutes: 4,
        summary: [
          SummaryPart('Gerçek anlam', 'Sözcüğün akla gelen ilk ve temel anlamıdır. "Ağacın dalı kırıldı." cümlesinde "dal" gerçek anlamdadır.'),
          SummaryPart('Yan anlam', 'Gerçek anlamla ilgisi koparılmadan kazanılan yeni anlamdır. "Masanın ayağı", "kapının kolu" yan anlama örnektir.'),
          SummaryPart('Mecaz anlam', 'Gerçek anlamından tamamen uzaklaşan kullanımdır. "Bu konuda çok kırıldım." cümlesinde "kırılmak" üzülmek anlamında mecazdır.'),
          SummaryPart('Terim anlam', 'Bir bilim, sanat ya da meslek alanına özgü anlamdır. "Açı" geometride terimdir; "Konuya farklı bir açıdan bak." cümlesinde ise terim değildir.'),
        ],
        mustKnow: [
          'Yan anlamda gerçek anlamla bağ kopmaz; mecazda kopar.',
          'Terim, yalnız o alanın bağlamında kullanılınca terimdir.',
        ],
        haps: [
          Hap('h_tur_1', '"Masanın ayağı" hangi anlama örnektir?', 'Yan anlam (benzetme yoluyla, bağ kopmadan).', hot: true),
          Hap('h_tur_2', 'Yan anlam ile mecaz anlamı ayıran temel fark nedir?', 'Yan anlamda gerçek anlamla ilgi sürer; mecazda tamamen kopar.'),
        ],
        questions: [
          Question('q_tur_1', 'Aşağıdaki cümlelerin hangisinde altı çizili sözcük yan anlamda kullanılmıştır? (altı çizili sözcükler tırnak içindedir)', ['Bahçedeki "ağaç" çok yaşlıydı.', 'Bu "soğuk" tavrına anlam veremedim.', 'Dolabın "kapağı" yine açık kalmış.', 'Çocuk "tatlı" sözlerle herkesi güldürdü.', 'Toplantıda "ağır" bir dil kullandı.'], 2, '"Kapak" dolaba benzetme yoluyla aktarılmıştır, temel anlamla bağı sürer: yan anlam. B, D ve E mecazdır; A gerçek anlamdır.'),
          Question('q_tur_2', 'Aşağıdaki cümlelerin hangisinde "açı" sözcüğü terim anlamıyla kullanılmıştır?', ['Olaya onun açısından bakmalısın.', 'Dik üçgende iki dar açının toplamı 90 derecedir.', 'Bu konuda farklı açılar ortaya kondu.', 'Fotoğrafı güzel bir açıdan çekmiş.', 'Bu bakış açısını paylaşmıyorum.'], 1, 'Geometri bağlamında "açı" terimdir; diğerlerinde bakış yönü anlamındadır.', level: 1),
        ],
      ),
    ]),
    Subject(id: 'matematik', name: 'Matematik', color: 0xFF10B981, topics: [
      Topic(
        id: 'temel_kavramlar',
        title: 'Temel Kavramlar',
        minutes: 5,
        summary: [
          SummaryPart('Sayı kümeleri', 'Doğal sayılar 0, 1, 2, ... Tam sayılar negatifleri de içerir. Rasyonel sayılar a/b (b ≠ 0) biçiminde yazılabilir.'),
          SummaryPart('Asal sayılar', 'Yalnız 1\'e ve kendisine bölünebilen 1\'den büyük doğal sayılardır. En küçük asal sayı 2\'dir ve çift olan tek asal sayıdır. 1 asal değildir.'),
          SummaryPart('Tek ve çift', 'Tek + tek = çift, tek × tek = tek; çarpanlardan biri çiftse çarpım çifttir. Sıfır çift sayıdır.'),
          SummaryPart('Ardışık sayılar', 'n\'den başlayan ardışık k terimin toplamı: k × (ilk + son) / 2. 1\'den n\'ye kadar toplam n(n+1)/2\'dir.'),
        ],
        mustKnow: [
          '1 asal değildir; 2 tek çift asaldır.',
          '0 çift sayıdır.',
          '1 + 2 + ... + n = n(n+1)/2.',
        ],
        haps: [
          Hap('h_mat_1', '1\'den 20\'ye kadar doğal sayıların toplamı kaçtır?', '20 × 21 / 2 = 210.', hot: true),
          Hap('h_mat_2', 'Çift olan tek asal sayı hangisidir?', '2.'),
          Hap('h_mat_3', '0 tek mi çift mi?', 'Çift.'),
        ],
        questions: [
          Question('q_mat_1', '1\'den 30\'a kadar olan doğal sayıların toplamı kaçtır?', ['435', '450', '465', '480', '496'], 2, '30 × 31 / 2 = 465.', level: 1),
          Question('q_mat_2', 'a, b ve c birer tam sayı olmak üzere a × b tek ve b + c çift ise aşağıdakilerden hangisi kesinlikle tektir?', ['a + c', 'a × c', 'a + b', 'b × c + 1', 'a + b + c + 1'], 1, 'a × b tek ise a ve b tektir. b + c çift ve b tek olduğundan c de tektir. Tek × tek = tek, dolayısıyla a × c tektir.', level: 3),
          Question('q_mat_3', '10 ile 30 arasında kaç tane asal sayı vardır?', ['4', '5', '6', '7', '8'], 2, '11, 13, 17, 19, 23, 29: toplam 6 asal sayı.'),
        ],
      ),
    ]),
    Subject(id: 'grammar', name: 'Grammar', color: 0xFF2563EB, topics: [
      Topic(
        id: 'tenses_perfect',
        title: 'Present Perfect vs Past Simple',
        minutes: 4,
        summary: [
          SummaryPart('Past Simple', 'Geçmişte belli bir zamanda bitmiş eylem: "I visited Rome in 2019." Zaman ifadeleri: yesterday, last year, in 2019, ago.'),
          SummaryPart('Present Perfect', 'Zamanı belirtilmeyen ya da etkisi bugüne uzanan eylem: "I have visited Rome twice." Zaman ifadeleri: since, for, already, yet, so far, recently, up to now.'),
          SummaryPart('YDS ipucu', 'Cümlede "since 2010", "so far", "over the last decade" varsa Present Perfect; "in 2010", "two years ago" varsa Past Simple seçilir.'),
        ],
        mustKnow: [
          'since / for / so far / over the past … → Present Perfect.',
          'ago / last … / in + yıl → Past Simple.',
        ],
        haps: [
          Hap('h_gr_1', '"Over the last two decades" ifadesi hangi zamanla kullanılır?', 'Present Perfect (ya da Present Perfect Continuous).', hot: true),
          Hap('h_gr_2', '"… ago" hangi zamanla kullanılır?', 'Past Simple.'),
        ],
        questions: [
          Question('q_gr_1', 'Scientists ---- significant progress in battery technology over the last decade.', ['made', 'have made', 'had made', 'make', 'were making'], 1, '"Over the last decade" bugüne uzanan süreyi anlatır: Present Perfect "have made".', level: 1),
          Question('q_gr_2', 'The ancient library ---- by fire nearly two thousand years ago.', ['has been destroyed', 'is destroyed', 'was destroyed', 'had destroyed', 'has destroyed'], 2, '"Ago" geçmişte belirli zamanı gösterir; edilgen Past Simple "was destroyed".'),
          Question('q_gr_3', 'Since the new policy ----, the number of applications ---- steadily.', ['was introduced / has risen', 'has introduced / rose', 'is introduced / had risen', 'had been introduced / rises', 'introduced / has been risen'], 0, '"Since" yan cümlesi geçmişte başlangıç noktası verir (Past Simple), ana cümle bugüne uzanır (Present Perfect).', level: 3),
        ],
      ),
    ]),
    Subject(id: 'vocabulary', name: 'Vocabulary', color: 0xFF14B8A6, topics: [
      Topic(
        id: 'academic_verbs',
        title: 'Akademik Fiiller 1',
        minutes: 3,
        summary: [
          SummaryPart('Neden önemli?', 'YDS ve YÖKDİL kelime sorularında akademik fiiller sık çıkar. Anlamı yakın fiilleri bağlamdan ayırt etmek gerekir.'),
          SummaryPart('Sık çıkanlar', 'enhance (geliştirmek, artırmak), undermine (zayıflatmak), derive (elde etmek, türemek), comprise (oluşmak), mitigate (hafifletmek), sustain (sürdürmek), allocate (tahsis etmek), assess (değerlendirmek).'),
        ],
        mustKnow: [
          'mitigate = alleviate = hafifletmek.',
          'undermine ≈ weaken (zayıflatmak); enhance ≈ improve.',
        ],
        haps: [
          Hap('h_voc_1', 'mitigate', 'hafifletmek (≈ alleviate, ease)', hot: true),
          Hap('h_voc_2', 'undermine', 'zayıflatmak, baltalamak (≈ weaken)', hot: true),
          Hap('h_voc_3', 'allocate', 'tahsis etmek, ayırmak (≈ assign)'),
          Hap('h_voc_4', 'comprise', 'oluşmak, içermek (≈ consist of)'),
        ],
        questions: [
          Question('q_voc_1', 'Planting trees along the river is expected to ---- the effects of seasonal flooding.', ['mitigate', 'comprise', 'derive', 'allocate', 'assess'], 0, '"Etkilerini hafifletmek" anlamı: mitigate.', level: 1),
          Question('q_voc_2', 'Repeated budget cuts may seriously ---- the quality of public education.', ['enhance', 'undermine', 'sustain', 'allocate', 'derive'], 1, 'Bütçe kesintileri kaliteyi zayıflatır: undermine.'),
          Question('q_voc_3', 'The committee will ---- additional funds to projects that support rural schools.', ['allocate', 'undermine', 'mitigate', 'comprise', 'resemble'], 0, 'Kaynak ayırmak: allocate.', level: 1),
        ],
      ),
    ]),
  ];
}
