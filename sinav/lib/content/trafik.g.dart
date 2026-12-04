// Üretildi: tool/icerik/uret.py — elle değiştirme, content/kaynak/trafik.json dosyasını düzenle.
// ignore_for_file: constant_identifier_names
import '../core/models.dart';

const subject_trafik = Subject(id: 'trafik', name: 'Trafik ve çevre', color: 0xFF2563EB, topics: [
  Topic(id: 'trafik_isaretleri', title: 'Trafik işaretleri ve ışıklar', minutes: 5, summary: [
    SummaryPart('İşaret grupları', 'Tehlike uyarı işaretleri kırmızı çerçeveli üçgendir. Trafik tanzim (yasaklama, kısıtlama) işaretleri çoğunlukla kırmızı çerçeveli dairedir; mavi daireler mecburiyet bildirir. Bilgi işaretleri genellikle mavi zeminli kare ya da dikdörtgendir. \'DUR\' sekizgen, \'YOL VER\' ters üçgendir.'),
    SummaryPart('Uyulma sırası', 'Trafik görevlisinin işareti → trafik ışıkları → trafik işaret levhaları → yol çizgileri.'),
    SummaryPart('Işıklar', 'Kırmızı: dur. Sarı: dur, kavşağa girmeye hazırlanma (güvenle durulamıyorsa geç). Yeşil: geç. Kırmızıyla birlikte yanan yeşil ok: diğer trafiğe yol vererek ok yönünde ilerlenebilir.'),
    SummaryPart('Yol çizgileri', 'Kesik çizgi gerektiğinde geçilebilir; sürekli çizginin üzerine basılamaz ve geçilemez.'),
  ], mustKnow: [
    'Üçgen: uyarı. Daire: yasak ya da mecburiyet. Kare: bilgi.',
    'Görevli işareti her şeyden önce gelir.',
    'Sürekli çizgi geçilmez.',
    'Ters üçgen: yol ver.',
  ], haps: [
    Hap('h_trafik_isaretleri_1', 'Trafik işaretlerinde uyulma önceliği?', 'Görevli → ışık → levha → yol çizgisi.', hot: true),
    Hap('h_trafik_isaretleri_2', 'Sekizgen işaret?', 'DUR.', hot: true),
    Hap('h_trafik_isaretleri_3', 'Kırmızı çerçeveli üçgen?', 'Tehlike uyarı işareti.'),
  ], questions: [
    Question('q_trafik_isaretleri_1', 'Kırmızı çerçeveli üçgen biçimindeki trafik işaretleri hangi gruptandır?', ['Duraklama ve park etme işaretleri', 'Trafik tanzim işaretleri', 'Bilgi işaretleri', 'Tehlike uyarı işaretleri', 'Yol çizgileri'], 3, 'Üçgen ve kırmızı çerçeveli işaretler tehlikeyi önceden bildirir.', level: 1),
    Question('q_trafik_isaretleri_2', 'Sekizgen biçimindeki kırmızı zeminli trafik işareti ne anlama gelir?', ['Girişi olmayan yol', 'Yol ver', 'Dur', 'Taşıt giremez', 'Park yasağı'], 2, 'Sekizgen işaret \'DUR\' işaretidir.', level: 1),
    Question('q_trafik_isaretleri_3', 'Ters üçgen biçimindeki trafik işareti ne anlama gelir?', ['Kaygan yol', 'Dur', 'Ana yol', 'Tehlikeli viraj', 'Yol ver'], 4, 'Ters üçgen \'YOL VER\' işaretidir.'),
    Question('q_trafik_isaretleri_4', 'Mavi zeminli kare ya da dikdörtgen trafik işaretleri genellikle hangi amaçla kullanılır?', ['Tehlikeyi önceden bildirmek için', 'Bir hareketi yasaklamak için', 'Hız sınırını belirtmek için', 'Sürücülere bilgi vermek için', 'Sollamayı yasaklamak için'], 3, 'Bilgi işaretleri çoğunlukla mavi zeminli kare ya da dikdörtgendir.'),
    Question('q_trafik_isaretleri_5', 'Trafik ışıklarında sarı ışık tek başına yandığında sürücü ne yapmalıdır?', ['Güvenle durabiliyorsa kavşağa girmeden durmalıdır', 'Hızlanarak kavşaktan geçmelidir', 'Geri gitmelidir', 'Sağ şeride geçip yoluna devam etmelidir', 'Korna çalarak geçmelidir'], 0, 'Sarı ışık durma uyarısıdır; yalnız güvenle duramayacak kadar yaklaşmış araç geçer.'),
    Question('q_trafik_isaretleri_6', 'Yol üzerindeki kesik (aralıklı) çizgiler ne anlama gelir?', ['Yaya geçidi başlıyor', 'Çizgi kesinlikle geçilemez', 'Duraklamak yasaktır', 'Gerektiğinde çizgi geçilebilir, şerit değiştirilebilir', 'Park yapılabilir'], 3, 'Kesik çizgi, kurallara uyarak geçilebileceğini gösterir.', level: 1),
    Question('q_trafik_isaretleri_7', 'Yolun ortasındaki sürekli çizgi ne anlama gelir?', ['Yalnız gece geçilebilir', 'Serbestçe sollama yapılabilir', 'Yaya geçidi vardır', 'Çizginin üzerine basılamaz ve geçilemez', 'Duraklama serbesttir'], 3, 'Sürekli çizgi geçilmez; sollama yapılamaz.'),
    Question('q_trafik_isaretleri_8', 'Trafik görevlisinin işareti ile trafik ışığı farklı bir şey gösteriyorsa sürücü hangisine uymalıdır?', ['Trafik görevlisinin işaretine', 'Yol çizgilerine', 'Trafik işaret levhasına', 'Kendi kararına', 'Trafik ışığına'], 0, 'Uyulma sırasında görevlinin işareti en önce gelir.'),
    Question('q_trafik_isaretleri_9', 'Kırmızı ışıkla birlikte yanan yeşil ok ne anlama gelir?', ['Işık arızalıdır', 'Her yöne serbestçe geçilebilir', 'Diğer trafiğe yol vererek ok yönünde ilerlenebilir', 'Kavşakta beklemeden hızla dönülmelidir', 'Ok yönüne dönmek yasaktır'], 2, 'Yeşil ok, kırmızı yanarken o yöne yol vererek dönüş izni verir.'),
    Question('q_trafik_isaretleri_10', 'Okul geçidi işaretini gören sürücü ne yapmalıdır?', ['Korna çalarak çocukları uyarmalıdır', 'Uzağı gösteren farlarını yakmalıdır', 'Sollama yapmalıdır', 'Hızını azaltmalı ve çocuklara karşı dikkatli olmalıdır', 'Hızını artırarak bölgeyi hemen terk etmelidir'], 3, 'Okul bölgesinde hız düşürülür ve çocuklara karşı dikkatli olunur.', level: 1),
  ]),
  Topic(id: 'trafik_kurallari', title: 'Trafik kuralları', minutes: 6, summary: [
    SummaryPart('Hız ve mesafe', 'Otomobiller için hız sınırı belirtilmemişse: yerleşim yeri içinde 50, şehirlerarası iki yönlü yolda 90, bölünmüş yolda 110, otoyolda 120 km/saat. Takip mesafesi en az hızın yarısı kadar metredir (90 km/saat → 45 m).'),
    SummaryPart('Geçiş hakkı', 'Işık ya da görevli yoksa eşit yolların kavşağında sağdan gelene yol verilir. Dönel kavşakta geçiş önceliği kavşak içindeki araçlarındır. Geçiş üstünlüğü olan araçlara (ambulans, itfaiye, polis) sağa yanaşarak yol verilir.'),
    SummaryPart('Sollama yasağı', 'Kavşaklarda, tepe üstlerinde, dönemeçlerde, yaya ve okul geçitlerinde, demiryolu geçitlerinde, tünellerde ve sürekli çizgi bulunan yerlerde sollama yapılmaz.'),
    SummaryPart('Yaya ve alkol', 'Yaya geçidinde yayaya yol verilir. Hususi otomobil sürücüleri için yasal alkol sınırı 0,50 promildir.'),
  ], mustKnow: [
    'Şehir içi 50, otoyol 120.',
    'Takip mesafesi = hızın yarısı (metre).',
    'Dönel kavşakta öncelik içerdekinindir.',
    'Eşit yollarda sağdan gelen geçer.',
  ], haps: [
    Hap('h_trafik_kurallari_1', 'Takip mesafesi nasıl hesaplanır?', 'Hızın yarısı kadar metre: 100 km/saat → 50 m.', hot: true),
    Hap('h_trafik_kurallari_2', 'Dönel kavşakta geçiş önceliği?', 'Kavşak içindeki araçların.', hot: true),
    Hap('h_trafik_kurallari_3', 'Hususi otomobil alkol sınırı?', '0,50 promil.'),
  ], questions: [
    Question('q_trafik_kurallari_1', 'Hız sınırı belirtilmemiş bir yerleşim yeri içindeki yolda otomobiller için azami hız saatte kaç km\'dir?', ['30', '50', '70', '82', '90'], 0, 'Yerleşim yeri içinde otomobiller için azami hız 50 km/saattir.', level: 1),
    Question('q_trafik_kurallari_2', 'Otoyolda otomobiller için azami hız saatte kaç km\'dir?', ['90', '100', '110', '120', '130'], 0, 'Otoyolda otomobiller için sınır 120 km/saattir.'),
    Question('q_trafik_kurallari_3', 'Saatte 90 km hızla giden bir sürücü önündeki araçla en az kaç metre takip mesafesi bırakmalıdır?', ['30', '45', '60', '90', '100'], 0, 'Takip mesafesi hızın yarısı kadar metredir: 45 m.'),
    Question('q_trafik_kurallari_4', 'Işıksız ve görevlinin bulunmadığı eşit önemdeki yolların kavşağında geçiş hakkı kimindir?', ['Önce korna çalanın', 'Soldan gelen aracın', 'Büyük aracın', 'Hızlı olan aracın', 'Sağdan gelen aracın'], 4, 'Eşit yollarda sağdan gelen araca yol verilir.'),
    Question('q_trafik_kurallari_5', 'Dönel kavşakta geçiş önceliği kime aittir?', ['Hızlı giden araçlara', 'Sağdan gelen araçlara', 'Kavşak içindeki araçlara', 'Kavşağa girmek isteyen araçlara', 'Büyük araçlara'], 2, 'Dönel kavşaklarda öncelik kavşak içindeki araçlarındır.'),
    Question('q_trafik_kurallari_6', 'Aşağıdaki yerlerin hangisinde sollama yapmak yasak değildir?', ['Görüşün yeterli olduğu düz yolda kesik çizgili bölümde', 'Tepe üstlerinde', 'Kavşaklarda', 'Yaya geçitlerinde', 'Dönemeçlerde'], 0, 'Görüşün yeterli olduğu ve kesik çizgi bulunan düz yolda kurallara uyularak sollama yapılabilir.'),
    Question('q_trafik_kurallari_7', 'Geçiş üstünlüğüne sahip bir ambulans sireni çalarak arkadan yaklaşıyorsa sürücü ne yapmalıdır?', ['Sola yanaşmalıdır', 'Hızlanarak önünden kaçmalıdır', 'Ambulansı yakından takip etmelidir', 'Sağa yanaşarak yol vermeli, gerekirse durmalıdır', 'Olduğu yerde aniden durmalıdır'], 3, 'Geçiş üstünlüğü olan araca sağa yanaşarak yol verilir.', level: 1),
    Question('q_trafik_kurallari_8', 'Yaya geçidinde karşıya geçmekte olan yaya varsa sürücü ne yapmalıdır?', ['Yayanın arkasından geçmelidir', 'Durarak yayaya yol vermelidir', 'Hızlanarak geçmelidir', 'Selektör yapmalıdır', 'Korna çalıp yayayı uyarmalıdır'], 1, 'Yaya geçidinde öncelik yayanındır.', level: 1),
    Question('q_trafik_kurallari_9', 'Hususi otomobil sürücüleri için yasal alkol sınırı kaç promildir?', ['0,00', '0,20', '0,50', '0,80', '1,00'], 0, 'Hususi otomobil sürücüleri için sınır 0,50 promildir.'),
    Question('q_trafik_kurallari_10', 'Kavşakta sağa dönecek bir sürücü ne yapmalıdır?', ['Sol şeritten hızla dönmelidir', 'Kavşağın ortasında durmalıdır', 'Sinyal vermeden dönmelidir', 'Önceden sinyal verip sağ şeride geçmeli ve hızını azaltmalıdır', 'Korna çalarak dönmelidir'], 3, 'Dönüşten önce sinyal verilir, uygun şeride geçilir ve hız azaltılır.'),
  ]),
]);
