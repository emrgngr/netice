// Üretildi: tool/icerik/uret.py — elle değiştirme, content/kaynak/ilkyardim.json dosyasını düzenle.
// ignore_for_file: constant_identifier_names
import '../core/models.dart';

const subject_ilkyardim = Subject(id: 'ilkyardim', name: 'İlk yardım', color: 0xFFDC2626, topics: [
  Topic(id: 'ilkyardim_temel', title: 'İlk yardımın temelleri ve temel yaşam desteği', minutes: 6, summary: [
    SummaryPart('KBK', 'İlk yardımın temel uygulamaları: Koruma (olay yeri ve kendi güvenliği), Bildirme (112), Kurtarma (yerinde müdahale).'),
    SummaryPart('Değerlendirme', 'Bilinç: omuzlara hafifçe dokunup \'İyi misiniz?\' diye seslenilir. Solunum: hava yolu açılır, 10 saniye boyunca bak-dinle-hisset.'),
    SummaryPart('Temel yaşam desteği', 'Yetişkinde 30 kalp masajı + 2 suni solunum. Bası göğüs kemiğinin alt yarısına, 5–6 cm derinlikte, dakikada 100–120 hızla yapılır.'),
    SummaryPart('Pozisyonlar', 'Bilinci kapalı, solunumu olan ve omurga yaralanması şüphesi olmayan kişi koma (derlenme, yan yatış) pozisyonuna alınır.'),
    SummaryPart('Hava yolu tıkanması', 'Bilinci açık yetişkinde tam tıkanmada sırta vurma ve karına bası (Heimlich) uygulanır.'),
  ], mustKnow: [
    'Önce kendi güvenliğin.',
    'Acil çağrı: 112.',
    '30 : 2.',
    'Bak-dinle-hisset 10 saniye.',
  ], haps: [
    Hap('h_ilkyardim_temel_1', 'KBK nedir?', 'Koruma, Bildirme, Kurtarma.', hot: true),
    Hap('h_ilkyardim_temel_2', 'Yetişkinde kalp masajı/solunum oranı?', '30 : 2.', hot: true),
    Hap('h_ilkyardim_temel_3', 'Koma pozisyonu kime verilir?', 'Bilinci kapalı ama solunumu olan kişiye.'),
  ], questions: [
    Question('q_ilkyardim_temel_1', 'İlk yardımın temel uygulamaları (KBK) hangi seçenekte doğru sırayla verilmiştir?', ['Kurtarma, Koruma, Bildirme', 'Koruma, Kurtarma, Bildirme', 'Bildirme, Koruma, Kurtarma', 'Kurtarma, Bildirme, Koruma', 'Koruma, Bildirme, Kurtarma'], 4, 'Önce olay yeri korunur, sonra 112\'ye bildirilir, ardından kurtarma yapılır.', level: 1),
    Question('q_ilkyardim_temel_2', 'Türkiye\'de acil yardım için aranması gereken telefon numarası hangisidir?', ['110', '112', '155', '156', '177'], 1, 'Acil çağrı numarası 112\'dir.', level: 1),
    Question('q_ilkyardim_temel_3', 'İlk yardımcı bilinç kontrolünü nasıl yapar?', ['Yüzüne su döker', 'Omuzlarına hafifçe dokunup "İyi misiniz?" diye seslenir', 'Kişiyi ayağa kaldırmaya çalışır', 'Kişiyi sert biçimde sarsar', 'Ağzından su içirir'], 1, 'Bilinç, hafif dokunma ve sesli uyarıyla değerlendirilir.'),
    Question('q_ilkyardim_temel_4', 'Yetişkinde temel yaşam desteğinde kalp masajı ve suni solunum hangi oranda uygulanır?', ['5 kalp masajı, 1 solunum', '10 kalp masajı, 1 solunum', '15 kalp masajı, 2 solunum', '30 kalp masajı, 2 solunum', '30 kalp masajı, 5 solunum'], 3, 'Yetişkinde oran 30 : 2\'dir.'),
    Question('q_ilkyardim_temel_5', 'Yetişkinde kalp masajı göğsün neresine uygulanır?', ['Göğüs kemiğinin alt yarısına', 'Boynun altına', 'Göğüs kemiğinin en üst ucuna', 'Sol omuza', 'Karın bölgesine'], 0, 'Bası göğüs kemiğinin alt yarısına yapılır.'),
    Question('q_ilkyardim_temel_6', 'Solunum değerlendirilirken \'bak-dinle-hisset\' yöntemi kaç saniye uygulanır?', ['5', '10', '20', '30', '60'], 1, 'Bak-dinle-hisset 10 saniye uygulanır.'),
    Question('q_ilkyardim_temel_7', 'Bilinci kapalı ama solunumu olan, omurga yaralanması şüphesi olmayan kişiye hangi pozisyon verilir?', ['Yüzüstü yatış', 'Koma (derlenme, yan yatış) pozisyonu', 'Sırtüstü düz yatış', 'Ayakta tutma', 'Yarı oturuş'], 1, 'Koma pozisyonu dilin geriye düşmesini ve kusmukla boğulmayı önler.'),
    Question('q_ilkyardim_temel_8', 'Yetişkinde kalp masajında göğüs ne kadar bastırılmalıdır?', ['Hiç bastırılmaz', '5–6 cm', '10–12 cm', '1–2 cm', '15 cm'], 3, 'Yetişkinde bası derinliği 5–6 cm\'dir.'),
    Question('q_ilkyardim_temel_9', 'Hava yolu tamamen tıkanan, bilinci yerinde bir yetişkine ne uygulanır?', ['Sırta vurma ve karına bası (Heimlich)', 'Su içirilir', 'Hemen kalp masajına başlanır', 'Ayakları yukarı kaldırılır', 'Sırtüstü yatırılıp beklenir'], 0, 'Bilinci açık kişide sırta vurma ve karına bası ile cisim çıkarılmaya çalışılır.'),
    Question('q_ilkyardim_temel_10', 'İlk yardımcının olay yerindeki ilk önceliği nedir?', ['Yaralıyı hemen araçtan çıkarmak', 'Yaralıya su vermek', 'Fotoğraf çekmek', 'Kırıkları düzeltmek', 'Kendi güvenliğini ve olay yerinin güvenliğini sağlamak'], 4, 'İlk adım korumadır: önce ilk yardımcının ve olay yerinin güvenliği sağlanır.', level: 1),
  ]),
  Topic(id: 'ilkyardim_durumlar', title: 'Kanama, yanık, kırık ve diğer durumlar', minutes: 6, summary: [
    SummaryPart('Kanama', 'Dış kanamada önce temiz bezle doğrudan baskı yapılır. Turnike yalnız uzuv kopmalarında ya da başka yolla durdurulamayan kanamada son çaredir. Burun kanamasında baş öne eğilir, burun kanatları yaklaşık 5 dakika sıkılır.'),
    SummaryPart('Yanık', 'Yanık bölge en az 10–20 dakika serin (çeşme) suyla soğutulur; buz, yağ, diş macunu sürülmez, kabarcıklar patlatılmaz.'),
    SummaryPart('Kırık ve omurga', 'Kırık bölge hareket ettirilmeden, altındaki ve üstündeki eklemleri içine alacak biçimde tespit edilir. Omurga yaralanması şüphesinde baş-boyun-gövde ekseni korunur.'),
    SummaryPart('Şok, zehirlenme, sıcak çarpması', 'Şokta kişi sırtüstü yatırılıp bacakları yaklaşık 30 cm kaldırılır. Bilinçsiz zehirlenmede kusturulmaz. Sıcak çarpmasında kişi serin yere alınıp ıslak bezlerle soğutulur.'),
  ], mustKnow: [
    'Kanamada önce doğrudan baskı.',
    'Yanığa buz değil serin su.',
    'Kırıkta üst ve alt eklem tespit edilir.',
    'Bilinçsiz kişi kusturulmaz.',
  ], haps: [
    Hap('h_ilkyardim_durumlar_1', 'Burun kanamasında baş nasıl tutulur?', 'Hafifçe öne eğik; geriye atılmaz.', hot: true),
    Hap('h_ilkyardim_durumlar_2', 'Yanığa ne uygulanır?', '10–20 dakika serin su.', hot: true),
    Hap('h_ilkyardim_durumlar_3', 'Turnike ne zaman?', 'Uzuv kopması ya da durdurulamayan kanamada son çare olarak.'),
  ], questions: [
    Question('q_ilkyardim_durumlar_1', 'Dış kanamada ilk uygulanacak yöntem hangisidir?', ['Kanayan yere temiz bir bezle doğrudan baskı yapmak', 'Yarayı sıcak suyla yıkamak', 'Yaralıyı yürütmek', 'Hemen turnike uygulamak', 'Yaraya toz ya da kahve basmak'], 0, 'Kanamayı durdurmada ilk yöntem doğrudan baskıdır.', level: 1),
    Question('q_ilkyardim_durumlar_2', 'Burun kanamasında ne yapılmalıdır?', ['Buruna pamuk tıkanıp baş geriye atılır', 'Kişi koşturulur', 'Baş geriye yatırılır', 'Baş hafifçe öne eğilip burun kanatları yaklaşık 5 dakika sıkılır', 'Kişi sırtüstü yatırılır'], 3, 'Baş geriye atılırsa kan yutulur; öne eğilip burun sıkılır.'),
    Question('q_ilkyardim_durumlar_3', 'Yanık bölgeye ilk olarak ne yapılmalıdır?', ['Yağ sürülmelidir', 'Diş macunu sürülmelidir', 'En az 10–20 dakika serin suyla soğutulmalıdır', 'Buz konmalıdır', 'Su kabarcıkları patlatılmalıdır'], 2, 'Yanık serin suyla soğutulur; buz ve yağ dokuya zarar verir.'),
    Question('q_ilkyardim_durumlar_4', 'Kırık şüphesi olan bir uzuv nasıl tespit edilir?', ['Kırığın altındaki ve üstündeki eklemleri içine alacak şekilde', 'Kırık düzeltilerek', 'Uzuv hareket ettirilerek', 'Bölgeye sıcak uygulanarak', 'Yalnız kırık bölge sarılarak'], 0, 'Atel, kırığın altındaki ve üstündeki eklemleri içine almalıdır.'),
    Question('q_ilkyardim_durumlar_5', 'Şok belirtileri gösteren, bilinci açık bir kişiye (uygunsa) hangi pozisyon verilir?', ['Baş aşağı sarkıtılır', 'Oturtulur', 'Sırtüstü yatırılıp bacakları yaklaşık 30 cm kaldırılır', 'Yüzüstü yatırılır', 'Ayağa kaldırılıp yürütülür'], 2, 'Bacakların kaldırılması kanın hayati organlara yönelmesine yardım eder.'),
    Question('q_ilkyardim_durumlar_6', 'Trafik kazasında omurga yaralanması şüphesi varsa ne yapılmalıdır?', ['Yaralı tek kişiyle sürüklenir', 'Başı öne eğilir', 'Yaralı hemen oturtulur', 'Baş-boyun-gövde ekseni korunarak yaralı hareket ettirilmez', 'Boynu çevrilerek kontrol edilir'], 3, 'Omurga yaralanmasında yanlış hareket kalıcı felce yol açabilir.'),
    Question('q_ilkyardim_durumlar_7', 'Zehirlenen bilinçsiz bir kişiye aşağıdakilerden hangisi yapılmamalıdır?', ['Koma pozisyonu verilmelidir', 'Kusturmaya çalışılmamalıdır', 'Zehrin kaynağı öğrenilmeye çalışılmalıdır', '112 aranmalıdır', 'Solunumu kontrol edilmelidir'], 1, 'Bilinçsiz kişi kusturulursa kusmuk solunum yoluna kaçabilir.'),
    Question('q_ilkyardim_durumlar_8', 'Turnike hangi durumda uygulanır?', ['Her küçük yarada', 'Bayılmada', 'Burun kanamasında', 'Yanıklarda', 'Uzuv kopmalarında ya da başka yolla durdurulamayan kanamalarda son çare olarak'], 4, 'Turnike dokulara zarar verebileceği için son çaredir.'),
    Question('q_ilkyardim_durumlar_9', 'Sıcak çarpmasına uğrayan kişiye ne yapılmalıdır?', ['Alkollü içecek verilmelidir', 'Koşturulmalıdır', 'Serin bir yere alınıp vücudu ıslak bezlerle soğutulmalıdır', 'Güneşe çıkarılmalıdır', 'Battaniyeye sarılmalıdır'], 2, 'Vücut ısısı serin ortam ve ıslak bezlerle düşürülür.', level: 1),
    Question('q_ilkyardim_durumlar_10', 'Gözüne yabancı cisim kaçan kişiye ne yapılmalıdır?', ['Göze yağ damlatılmalıdır', 'Göz güneşe baktırılmalıdır', 'Cisim cımbızla çıkarılmalıdır', 'Göz sert biçimde ovuşturulmalıdır', 'Göz ovuşturulmamalı, bol temiz suyla yıkanmalı; cisim batmışsa çıkarılmadan iki göz kapatılmalıdır'], 4, 'Batan cisim çıkarılmaz; göz hareketini azaltmak için iki göz de kapatılır.'),
  ]),
]);
