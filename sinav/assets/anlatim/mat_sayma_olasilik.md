:::bilgi Bu konuda neler öğreneceksiniz?
- Toplama ve çarpma yoluyla sayma ilkeleri; yol, menü, şifre ve rakamlarla sayı yazma problemleri
- Faktöriyel ve sadeleştirme teknikleri
- Permütasyon: sıralı diziliş, kısıtlı konumlar, yan yana olma ve belirli aralık koşulları
- Tekrarlı permütasyon (özdeş nesneler) ve dairesel permütasyon (yuvarlak masa)
- Kombinasyon: ekip ve komisyon seçimi, "en az / en çok" koşulları, görevli ve görevsiz seçimlerin birlikte kullanımı, geometrik sayma
- Olasılığın temel kavramları, tümleyen ve birleşim kuralı
- Bağımsız olaylar, geri koymalı ve geri koymasız çekiliş, tablo verisiyle koşullu olasılık
- KPSS ve ALES sayısal bölümlerinde bu konudan gelen soruların kalıpları
:::

## 1. Sayma İlkeleri

### Toplama ilkesi

Bir iş, birbirinden **ayrık** seçenek gruplarından **yalnız biriyle** yapılacaksa grupların seçenek sayıları toplanır. Bir öğrenci kütüphaneden 6 roman **ya da** 4 deneme kitabından birini ödünç alacaksa 6 + 4 = 10 seçeneği vardır. Soru kökündeki "ya da", "veya", "yalnız biri" ifadeleri toplama ilkesinin işaretidir.

### Çarpma ilkesi

Bir iş **ardışık adımlardan** oluşuyorsa ve her adım mutlaka yapılacaksa adımlardaki seçenek sayıları çarpılır. 3 gömlek, 2 pantolon ve 4 ayakkabıdan oluşan bir kombin 3 · 2 · 4 = 24 biçimde yapılır. "Ve", "hem … hem", "sırasıyla" ifadeleri çarpma ilkesine işaret eder.

Çarpma ilkesinin en sık görülen uygulamaları:

- **Şifre ve plaka:** Her hane bir adımdır. Rakam tekrarı serbestse her haneye 10 seçenek, tekrar yasaksa seçenekler azalarak gider.
- **Dağıtma:** Farklı nesneler farklı kutulara atılıyorsa karar veren **nesnedir**: 3 mektup 4 kutuya 4³ biçimde atılır.
- **Rakamlarla sayı yazma:** Kısıtlı basamak (ilk basamakta 0 olamaması, tek/çift, 5'e bölünme) **önce** doldurulur.

:::ornek Örnek 1 — İki ilke birlikte
Okuldan kütüphaneye 3, kütüphaneden eve 2 farklı yol vardır. Ayrıca okuldan eve kütüphaneye uğramadan giden 4 farklı yol bulunmaktadır. Bir öğrenci okuldan eve gidip, dönüşte gidişte kullandığı güzergâhtan farklı bir güzergâhla okula dönecektir. Bu gidiş-dönüş kaç farklı biçimde yapılabilir?

A) 100
B) 90
C) 45
D) 20
E) 81
---
Okuldan eve güzergâh sayısı: kütüphane üzerinden 3 · 2 = 6, doğrudan 4; ayrık seçenekler olduğundan toplam 6 + 4 = 10.

Gidiş için 10 seçenek vardır. Dönüşte gidişte kullanılan güzergâh hariç tutulur: 9 seçenek.

Gidiş-dönüş: 10 · 9 = 90.

100 seçeneği dönüşte aynı güzergâhın kullanılmasına izin verir. 20 seçeneği gidiş ve dönüşü toplar; iki yolculuk ardışık adımdır, çarpılır. 45 ise güzergâh çiftlerini sırasız sayar; oysa gidişte A, dönüşte B kullanmak, gidişte B, dönüşte A kullanmaktan farklıdır. **Doğru cevap: B.**
:::

:::ornek Örnek 2 — Şifre oluşturma
Bir sistemde şifreler, A, B, C, D, E harflerinden harfleri birbirinden farklı 3 harf ve ardından 0–9 rakamlarından oluşan 2 rakamla oluşturulmaktadır. Rakamlar tekrar edebildiğine göre kaç farklı şifre oluşturulabilir?

A) 6000
B) 12500
C) 600
D) 10000
E) 3000
---
Harf kısmı: Sıra önemlidir (ABC ile CBA farklı şifredir) ve harfler farklıdır: 5 · 4 · 3 = 60.

Rakam kısmı: Tekrar serbest olduğundan her haneye 10 seçenek: 10 · 10 = 100.

Şifre sayısı: 60 · 100 = 6000.

12500 seçeneği harflerde de tekrara izin verir (5³ · 100). 600 seçeneği rakam kısmında yalnız tek bir haneyi (10 seçenek) hesaba katar. Rakamlarda tekrar yasak olsaydı rakam kısmı 10 · 9 = 90 olurdu; her kısmın kuralını ayrı ayrı okumak gerekir. **Doğru cevap: A.**
:::

:::dikkat Sık yapılan hata: "ve" ile "veya"yı karıştırmak
Toplama ilkesi yalnızca seçenekler **ayrık** ve **yalnız biri** kullanılacaksa geçerlidir. "Okuldan eve kütüphane üzerinden ya da doğrudan" demek toplama, "okuldan kütüphaneye, oradan eve" demek çarpmadır. Bir soruda ikisi birlikte görülebilir: önce her güzergâhı çarpma ile bulun, sonra ayrık güzergâhları toplayın.
:::

**Sınav ipucu:** Her sayma sorusuna "Bu iş kaç adımda yapılıyor ve hangi adım en kısıtlı?" sorusuyla başlayın. En kısıtlı adımı ilk sıraya koymak, sonradan durum ayrımı yapma ihtiyacını çoğu zaman ortadan kaldırır.

## 2. Faktöriyel ve Permütasyon

### Faktöriyel

1'den n'ye kadar pozitif tam sayıların çarpımına **n faktöriyel** denir: n! = n · (n − 1) · … · 2 · 1. Tanım gereği **0! = 1** ve **1! = 1**'dir.

Faktöriyelli ifadelerde temel teknik, büyük faktöriyeli küçüğe kadar açmaktır:

- n! = n · (n − 1)! = n · (n − 1) · (n − 2)!
- 7!/5! = 7 · 6 = 42
- (n + 1)!/(n − 1)! = (n + 1) · n

Toplam ya da fark içeren ifadelerde ortak faktöriyel paranteze alınır: 5! + 6! = 5!(1 + 6) = 7 · 5!.

:::ornek Örnek 3 — Ortak çarpan parantezi
10!/(8! + 9!) işleminin sonucu kaçtır?

A) 10
B) 45
C) 9
D) 90
E) 1/9
---
Payda: 8! + 9! = 8! + 9 · 8! = 8!(1 + 9) = 10 · 8!.

Pay: 10! = 10 · 9 · 8!.

Oran: (10 · 9 · 8!)/(10 · 8!) = 9.

Paydayı 17! sanan ya da faktöriyelleri toplayıp "8! + 9! = 17!" yazan öğrenci tamamen yanlış bir yola girer; faktöriyeller toplanmaz, ortak çarpanla paranteze alınır. Yalnız 10!/9! hesaplayan öğrenci 10 bulur. **Doğru cevap: C.**
:::

### Permütasyon (sıralama)

n farklı nesnenin bir sıraya dizilişlerinin sayısı **n!**'dir. n farklı nesneden r tanesinin seçilip sıralanmasına **r'li permütasyon** denir:

**P(n, r) = n!/(n − r)! = n · (n − 1) · … · (n − r + 1)**

Sıra ne zaman önemlidir?

- Seçilen kişilere **farklı görevler** veriliyorsa (başkan, yardımcı, sekreter)
- Bir **sıralama** söz konusuysa (yarışma dereceleri, koltuk, raf, park yeri)
- **Sayı, kelime ya da şifre** oluşturuluyorsa

### Koşullu dizilişler

1. **Belirli konumlar:** Uçlarda, başta, ortada olması istenen kişiler önce yerleştirilir; kalanlar boş yerlere dizilir.
2. **Yan yana olma:** Birlikte olacaklar tek **blok** yapılır; (birim sayısı)! · (blok içi diziliş)!.
3. **Yan yana olmama:** Tüm dizilişlerden yan yana olanlar çıkarılır.
4. **Sol–sağ koşulu:** "A, B'nin solunda" koşulunda simetri nedeniyle tüm dizilişlerin yarısı alınır.
5. **Belirli aralık:** "A ile B arasında tam k kişi" koşulunda önce A–B çiftinin yerleşebileceği konum çiftleri sayılır.

:::ornek Örnek 4 — İki kişi arasında tam bir kişi
A ve B'nin de bulunduğu 6 kişi düz bir sıraya, A ile B arasında tam olarak 1 kişi olacak biçimde kaç farklı şekilde dizilebilir?

A) 96
B) 144
C) 240
D) 192
E) 288
---
Konumlar 1'den 6'ya numaralansın. A ile B arasında tam bir kişi varsa konumları (1, 3), (2, 4), (3, 5), (4, 6) çiftlerinden biridir: 4 konum çifti.

Her çiftte A ile B yer değiştirebilir: 4 · 2 = 8.

Kalan 4 kişi kalan 4 yere 4! = 24 biçimde dizilir.

Toplam: 8 · 24 = 192.

Alternatif: A_B bloğu (araya giren kişi dahil 3 kişilik blok) bir birim sayılır. Aradaki kişi 4 kişiden seçilir (4), A ile B yer değiştirir (2), blok ve kalan 3 kişi 4! biçimde dizilir: 4 · 2 · 24 = 192. Yer değiştirmeyi unutan öğrenci 96 bulur. **Doğru cevap: D.**
:::

:::ornek Örnek 5 — Dönüşümlü diziliş
3 kız ve 3 erkek öğrenci, düz bir sırada kız ve erkekler dönüşümlü (aynı cinsiyetten iki kişi yan yana gelmeyecek) biçimde kaç farklı şekilde dizilebilir?

A) 36
B) 72
C) 144
D) 720
E) 18
---
Dönüşümlü dizilişte iki kalıp vardır: KEKEKE ya da EKEKEK → 2 seçenek.

Her kalıpta kızlar kendi yerlerine 3! = 6, erkekler kendi yerlerine 3! = 6 biçimde dizilir.

Toplam: 2 · 6 · 6 = 72.

36 seçeneği kalıbın kızla da erkekle de başlayabileceğini unutur. Sayılar eşit olmasaydı (örneğin 4 kız, 3 erkek) tek kalıp olurdu: KEKEKEK; bu durumda 2 ile çarpılmaz. **Doğru cevap: B.**
:::

**Sınav ipucu:** Diziliş sorusunda ilk iş koşulun türünü belirlemektir: konum mu, komşuluk mu, sıra ilişkisi mi? Her türün kendine özgü bir kısa yolu vardır; türü yanlış belirlemek, doğru formülü yanlış yerde kullanmak demektir.

## 3. Tekrarlı ve Dairesel Permütasyon

### Tekrarlı permütasyon

Dizilen nesnelerin bazıları birbirinin aynısıysa (özdeşse), özdeş nesnelerin kendi aralarında yer değiştirmesi yeni bir diziliş oluşturmaz. n nesneden n₁ tanesi bir türden, n₂ tanesi başka bir türden özdeşse:

**Diziliş sayısı = n!/(n₁! · n₂! · …)**

- KİTAP (5 farklı harf): 5! = 120
- ADANA (A üç kez): 5!/3! = 20
- BAKKAL (A iki, K iki kez): 6!/(2! · 2!) = 180

Türkçe kelimelerde **İ ile I farklı harflerdir**; harf sayım tablosunda ikisi ayrı satıra yazılır. Örneğin "KIRIK" kelimesinde K ve I ikişer kez geçer: 5!/(2! · 2!) = 30.

Tekrarlı permütasyon yalnız kelimelerde değil; özdeş bayraklar, aynı renkte boncuklar ve ızgarada sağ–yukarı adımlarla gidilen en kısa yollar gibi problemlerde de kullanılır.

:::ornek Örnek 6 — Koşullu tekrarlı diziliş
KAYAK kelimesinin harfleri kullanılarak yazılan 5 harfli kelimelerden kaç tanesinde Y harfi tam ortadadır?

A) 12
B) 24
C) 30
D) 4
E) 6
---
Y ortaya (3. konuma) sabitlenir. Kalan 4 konuma K, K, A, A harfleri dizilir; K iki, A iki kez tekrar eder:

4!/(2! · 2!) = 24/4 = 6.

Koşulsuz kelime sayısı 5!/(2! · 2!) = 30'dur; Y'nin 5 konumdan birinde eşit sıklıkla bulunacağı düşünülürse 30/5 = 6 ile de kontrol edilir. 24 seçeneği kalan harflerin tekrarını yok sayar. **Doğru cevap: E.**
:::

### Dairesel permütasyon

n farklı kişi yuvarlak bir masa etrafına **(n − 1)!** biçimde oturur. Yuvarlak masada başlangıç noktası yoktur; herkesin aynı yöne birer sandalye kayması yeni bir düzen oluşturmaz. Bu nedenle bir kişi sabitlenir ve diğerleri ona göre dizilir.

- Yan yana olması istenenler yine blok yapılır: k birimlik dairesel dizilişte (k − 1)!, blok içinde kendi dizilişi.
- Yan yana olmama: tümü − yan yana olanlar.
- **Anahtarlık, kolye, bilezik** gibi ters çevrilebilen nesnelerde sağ–sol simetrisi de aynı sayılır: (n − 1)!/2. Masa etrafında oturan kişilerde bu yarıya bölme yapılmaz.

:::ornek Örnek 7 — Yuvarlak masada yan yana olmama
A ve B'nin de bulunduğu 7 kişi yuvarlak bir masa etrafına, A ile B yan yana gelmeyecek biçimde kaç farklı şekilde oturabilir?

A) 240
B) 480
C) 600
D) 720
E) 360
---
Tüm oturuşlar: (7 − 1)! = 720.

A ile B yan yana: AB bloğu ve diğer 5 kişi, yani 6 birim yuvarlak masaya (6 − 1)! = 120 biçimde oturur; blok içinde A ile B yer değiştirir: 120 · 2 = 240.

Yan yana olmayanlar: 720 − 240 = 480.

Doğrudan yol: A sabitlensin. B, A'nın iki komşu sandalyesine oturamaz; kalan 6 sandalyeden 4'üne oturabilir. Diğer 5 kişi kalan 5 yere 5! biçimde oturur: 4 · 120 = 480. Yan yana olanları cevap sanan öğrenci 240'ı işaretler. **Doğru cevap: B.**
:::

:::dikkat Sık yapılan hata: özdeş nesneleri farklı saymak
"Birbirinin aynı 3 kırmızı bilye" ifadesi tekrarlı permütasyon gerektirir; bilyelere 1, 2, 3 diye numara verip n! hesaplamak sonucu 3! kat büyütür. Tersine, "birbirinden farklı" ifadesi varsa n! doğrudan kullanılır. Soru kökündeki "özdeş", "aynı", "birbirinden farklı" sözcüklerinin altını çizin. Benzer biçimde yuvarlak masa için (n − 1)! kullanırken bloğun içini 2! ile çarpmayı unutmayın.
:::

**Sınav ipucu:** Tekrarlı permütasyonda önce harf/nesne sayım tablosu yapın (örneğin B:1, A:2, K:2, L:1); paydaya yalnız tekrar edenlerin faktöriyelleri girer. Dairesel sorularda ilk hamle her zaman bir kişiyi sabitlemektir.

## 4. Kombinasyon

### Tanım

n farklı nesneden **sırası önemsiz** olarak r tanesinin seçilmesine **r'li kombinasyon** denir:

**C(n, r) = n!/(r! · (n − r)!)**

Permütasyon ile ilişkisi: P(n, r) = C(n, r) · r!. Yani önce r nesne seçilir, sonra bu nesneler r! biçimde sıralanır.

### Özellikler

- C(n, 0) = C(n, n) = 1; C(n, 1) = n; C(n, 2) = n(n − 1)/2
- C(n, r) = C(n, n − r): 10 kişiden 3 kişi seçmek, ekip dışında kalacak 7 kişiyi seçmekle aynıdır.
- C(n, r) = C(m, r) ise n = m; C(n, a) = C(n, b) ise a = b ya da a + b = n.

### Kombinasyonun tipik kullanım alanları

| Durum | Hesap |
|---|---|
| n kişiden r kişilik ekip | C(n, r) |
| Belirli kişi ekipte | C(n − 1, r − 1) |
| Belirli kişi ekipte değil | C(n − 1, r) |
| Gruplardan ayrı ayrı seçim | C(a, x) · C(b, y) |
| n kişi arasında tokalaşma | C(n, 2) |
| n-genin köşegenleri | C(n, 2) − n |
| Çember üzerindeki n noktadan üçgen | C(n, 3) |
| Çember üzerindeki n noktadan dörtgen | C(n, 4) |

### "En az" ve "en çok" koşulları

"En az 2 öğretmen" gibi koşullarda iki yol vardır:

1. **Durum ayrımı:** Her uygun durum (2 öğretmen, 3 öğretmen, …) ayrı ayrı sayılıp toplanır.
2. **Tümleyen:** Tüm seçimlerden koşulu sağlamayanlar çıkarılır.

Durum sayısı azsa birinci yol, uygun durumlar çok ama uygunsuz durumlar azsa ikinci yol daha kısadır. İki yolu birlikte kullanmak güçlü bir sağlama yöntemidir.

:::ornek Örnek 8 — En az koşulu
5 öğretmen ve 6 öğrenci arasından en az 2 öğretmenin bulunduğu 4 kişilik bir komisyon kaç farklı biçimde oluşturulabilir?

A) 150
B) 265
C) 330
D) 215
E) 210
---
Uygun durumlar:

- 2 öğretmen + 2 öğrenci: C(5, 2) · C(6, 2) = 10 · 15 = 150
- 3 öğretmen + 1 öğrenci: C(5, 3) · C(6, 1) = 10 · 6 = 60
- 4 öğretmen: C(5, 4) = 5

Toplam: 150 + 60 + 5 = 215.

Tümleyenle sağlama: Tüm seçimler C(11, 4) = 330. Hiç öğretmen yok: C(6, 4) = 15; 1 öğretmen: 5 · C(6, 3) = 100. 330 − 15 − 100 = 215.

Yalnız "tam 2 öğretmen" durumunu sayan öğrenci 150'de kalır; 330 ise koşulsuz seçimdir. **Doğru cevap: D.**
:::

:::ornek Örnek 9 — Görevli ve görevsiz seçim birlikte
8 kişilik bir öğrenci kulübünden bir başkan, bir sekreter ve aralarında görev ayrımı olmayan 2 yönetim kurulu üyesi seçilecektir. Bir kişi yalnız bir görev alabildiğine göre bu seçim kaç farklı biçimde yapılabilir?

A) 840
B) 1680
C) 420
D) 70
E) 336
---
Başkan ve sekreter farklı görevler olduğundan sıralı seçilir: 8 · 7 = 56.

Kalan 6 kişiden görevsiz 2 üye sırasız seçilir: C(6, 2) = 15.

Toplam: 56 · 15 = 840.

1680 seçeneği dört kişinin hepsine farklı görev vermiş gibi P(8, 4) hesaplar; iki üye arasında görev farkı olmadığından 2! kadar fazla sayılmıştır. 70 seçeneği C(8, 4) ile görev farklarını tamamen yok sayar; 336 ise yalnız P(8, 3) değeridir. **Doğru cevap: A.**
:::

:::ornek Örnek 10 — Çember üzerindeki noktalar
Bir çember üzerinde birbirinden farklı 7 nokta işaretlenmiştir. Köşeleri bu noktalardan seçilen kaç farklı dörtgen çizilebilir?

A) 21
B) 28
C) 35
D) 70
E) 840
---
Çember üzerindeki noktaların hiçbir üçü doğrusal değildir; seçilen her 4 nokta, çember üzerindeki sırasıyla birleştirildiğinde tek bir dışbükey dörtgen oluşturur. Sıra önemsizdir:

C(7, 4) = 7!/(4! · 3!) = 35.

840 seçeneği P(7, 4) ile köşeleri sıralı seçer; aynı dört nokta 4! = 24 farklı sırada seçildiğinden her dörtgen 24 kez sayılmış olur (840/24 = 35). 21 seçeneği C(7, 2) ile doğru parçası sayısıdır. C(7, 4) = C(7, 3) olduğundan üçgen sayısı da 35'tir. **Doğru cevap: C.**
:::

:::dikkat Sık yapılan hata: görevsiz seçimde sıra kullanmak
"Komisyon", "ekip", "grup", "kurul üyeleri" gibi görev farkı olmayan seçimlerde kombinasyon kullanılır; P(n, r) kullanmak sonucu r! kat büyütür. Buna karşılık "başkan ve yardımcısı", "birinci, ikinci, üçüncü" gibi görev farkı varsa permütasyon gerekir. Karma sorularda görevli kısmı permütasyonla, görevsiz kısmı kombinasyonla seçip çarpın.
:::

**Sınav ipucu:** Kombinasyon sorusunda üç kontrol yapın: Sıra önemsiz mi? Belirli kişiler için sabitleme ya da çıkarma gerekiyor mu? "En az/en çok" durumları tam sayıldı mı? Seçeneklerde hem C hem P değeri varsa ilk kontrol hayati önem taşır.

## 5. Olasılık

### Temel kavramlar

- **Deney:** Sonucu önceden kesin bilinemeyen işlem (zar atma, top çekme).
- **Örnek uzay (E):** Deneyin tüm olası sonuçlarının kümesi. Bir zar: 6; iki zar: 36; üç para: 8 sonuç.
- **Olay:** Örnek uzayın herhangi bir alt kümesi.
- **Eş olası sonuçlar** varsa: **P(A) = s(A)/s(E)**

Olasılığın özellikleri:

- 0 ≤ P(A) ≤ 1; kesin olay 1, imkânsız olay 0 olasılıklıdır.
- **Tümleyen:** P(A′) = 1 − P(A)
- **Birleşim:** P(A ∪ B) = P(A) + P(B) − P(A ∩ B)
- **Ayrık olaylar** (aynı anda gerçekleşemeyen): P(A ∩ B) = 0 → P(A ∪ B) = P(A) + P(B)

İki zar sorularında **zarlar ayırt edilebilir kabul edilir**: (2, 5) ile (5, 2) farklı sonuçlardır. Toplamları 2'den 12'ye kadar olan durum sayıları 1, 2, 3, 4, 5, 6, 5, 4, 3, 2, 1 biçimindedir; toplam 7 en olası sonuçtur.

:::ornek Örnek 11 — En az birinin 6 gelmesi
Hilesiz iki zar birlikte atılıyor. Zarlardan en az birinin 6 gelme olasılığı kaçtır?

A) 1/6
B) 1/3
C) 25/36
D) 5/18
E) 11/36
---
Tümleyen yolu: Hiçbirinin 6 gelmemesi 5 · 5 = 25 durumdur. En az biri 6: 36 − 25 = 11 durum → 11/36.

Doğrudan sayım: Birinci zar 6 (6 durum) + ikinci zar 6 (6 durum) − ikisi de 6 (1 durum) = 11.

1/3 = 12/36 seçeneği (6, 6) durumunu iki kez sayar. 5/18 = 10/36 ise "tam olarak biri 6" olayıdır. 25/36 tümleyendir. **Doğru cevap: E.**
:::

### Kombinasyonla olasılık

Torba ya da gruptan **aynı anda** (ya da geri koymadan) birden çok nesne çekildiğinde örnek uzay ve olay kombinasyonla sayılır:

**P = (istenen seçim sayısı)/(tüm seçim sayısı)**

Pay ve payda aynı yöntemle (ikisi de kombinasyon ya da ikisi de sıralı) sayılmalıdır.

:::ornek Örnek 12 — Her renkten bir top
Bir torbada 4 kırmızı, 3 mavi ve 2 yeşil top vardır. Torbadan aynı anda rastgele 3 top çekiliyor. Çekilen topların her birinin farklı renkte olma olasılığı kaçtır?

A) 2/7
B) 1/3
C) 24/729
D) 1/84
E) 3/14
---
Tüm seçimler: 9 toptan 3 top → C(9, 3) = 84.

Her renkten bir top: 4 · 3 · 2 = 24.

Olasılık: 24/84 = 2/7.

Ardışık çekilişle kontrol: Belirli bir renk sırası (K, M, Y) için 4/9 · 3/8 · 2/7 = 24/504 = 1/21; renkler 3! = 6 farklı sırada gelebileceğinden 6/21 = 2/7. 24/729 seçeneği payı doğru alıp paydayı geri koymalı çekiliş gibi 9³ alır. **Doğru cevap: A.**
:::

### Bağımsız olaylar

Bir olayın gerçekleşmesi diğerinin olasılığını değiştirmiyorsa olaylar **bağımsızdır**:

**P(A ∩ B) = P(A) · P(B)**

- Farklı kişilerin birbirinden habersiz atışları, ayrı zar ve para atışları, **geri koymalı** çekilişler bağımsızdır.
- **Geri koymasız** çekilişlerde ikinci çekilişin olasılığı birincinin sonucuna bağlıdır; olaylar bağımlıdır.
- "En az biri" olasılığı: 1 − P(hiçbiri) = 1 − (olmama olasılıklarının çarpımı).

:::ornek Örnek 13 — Üç bağımsız atıcı
Üç okçunun bir hedefi vurma olasılıkları sırasıyla 1/2, 2/3 ve 3/4'tür. Üçü birbirinden bağımsız olarak birer atış yaptığına göre hedefin en az bir kez vurulma olasılığı kaçtır?

A) 1/4
B) 23/24
C) 1/24
D) 3/4
E) 17/12
---
Iskalama olasılıkları: 1/2, 1/3, 1/4. Hiçbirinin vurmaması: 1/2 · 1/3 · 1/4 = 1/24.

En az bir vuruş: 1 − 1/24 = 23/24.

1/4 seçeneği üçünün birlikte vurma olasılığıdır (1/2 · 2/3 · 3/4). 17/12 seçeneği olasılıkları toplar; 1'den büyük olduğu için olasılık olamaz. 1/24 ise tümleyende kalmıştır. **Doğru cevap: B.**
:::

### Tablo verisiyle koşullu olasılık

"… olduğu bilindiğine göre" ifadesi **örnek uzayı daraltır**: P(A | B) = s(A ∩ B)/s(B). KPSS ve ALES'te bu sorular genellikle bir grup tablosunun metinle verilmesi biçiminde gelir.

:::ornek Örnek 14 — Metinle verilen tablo
Bir toplantıya katılan 25 kadının 15'i çay, 10'u kahve; 15 erkeğin 9'u çay, 6'sı kahve tercih etmiştir. Her katılımcı yalnız bir içecek seçmiştir. Rastgele seçilen bir katılımcının çay tercih ettiği bilindiğine göre bu kişinin erkek olma olasılığı kaçtır?

A) 9/40
B) 3/5
C) 5/8
D) 1/4
E) 3/8
---
Koşul "çay tercih etti" olduğundan örnek uzay çay içenlere daralır: 15 + 9 = 24 kişi.

Bunlardan erkek olanlar 9 kişidir: P = 9/24 = 3/8.

9/40 seçeneği koşulu yok sayıp tüm katılımcılar üzerinden "hem erkek hem çay" olasılığını verir. 3/5 = 9/15 ise ters koşullu olasılıktır: "erkek olduğu bilindiğine göre çay içme" olasılığı. Hangi bilginin verildiğini, hangisinin sorulduğunu ayırmak bu sorunun özüdür. 5/8 tümleyendir (çay içenlerin kadın olma olasılığı). **Doğru cevap: E.**
:::

:::dikkat Sık yapılan hata: ayrık ile bağımsızı karıştırmak
Ayrık olaylar **aynı anda gerçekleşemez** (P(A ∩ B) = 0); bağımsız olaylar ise aynı anda gerçekleşebilir ve kesişimleri olasılıkların çarpımıdır. Olasılıkları sıfırdan farklı iki ayrık olay bağımsız olamaz: biri gerçekleşince diğerinin olasılığı sıfıra düşer. "Bir zar atışında 2 gelmesi ile 5 gelmesi" ayrıktır; "iki ayrı zarda birincinin 2, ikincinin 5 gelmesi" bağımsızdır.
:::

**Sınav ipucu:** Olasılık sorusunda önce örnek uzayı yazın (36, 8, C(n, r) …), sonra "en az bir" ya da "hiç" ifadesi varsa tümleyene geçin. Bulduğunuz sonuç 1'den büyük ya da negatifse işlem hatası vardır; bu tür seçenekleri en başta eleyin.

## 6. Özet Tablo

| Durum | Kural |
|---|---|
| Ardışık adımlar | Çarp |
| Ayrık seçenekler (yalnız biri) | Topla |
| n farklı nesne sıra | n! |
| Sıralı seçim | P(n, r) = n!/(n − r)! |
| Sırasız seçim | C(n, r) = n!/(r!(n − r)!) |
| Özdeş nesneler | n!/(n₁! · n₂! · …) |
| Yuvarlak masa | (n − 1)! |
| Yan yana olma | (birim)! · (blok içi)! |
| A, B'nin solunda | n!/2 |
| Eş olası olasılık | s(A)/s(E) |
| Tümleyen | 1 − P(A) |
| Birleşim | P(A) + P(B) − P(A ∩ B) |
| Bağımsız kesişim | P(A) · P(B) |
| Koşullu (tablo) | s(A ∩ B)/s(B) |

:::akilda Akılda kalsın
Her soruda iki soru sorun: "Sıra önemli mi?" ve "Ve mi, veya mı?". Kısıtlı yeri önce doldurun, yan yana olanları blok yapın, özdeşleri paydada faktöriyelle bölün, yuvarlak masada bir kişiyi sabitleyin. Seçimde görev varsa permütasyon, yoksa kombinasyon. Olasılıkta "en az bir" gördüğünüzde tümleyene, "bilindiğine göre" gördüğünüzde örnek uzayı daraltmaya geçin.
:::

**Sınav ipucu:** Tablodaki her satır KPSS ve ALES'te en az bir soru kalıbına karşılık gelir; her satır için bir örnek soru kurup çözebiliyorsanız konuya hâkimsiniz demektir.

## 7. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### KPSS ve ALES'te sık görülen soru tipleri

1. **Menü, kombin, güzergâh:** Toplama ve çarpma ilkesinin birlikte kullanımı; gidiş-dönüş koşulları.
2. **Şifre, plaka, rakamlarla sayı:** Tekrar serbest/yasak ayrımı, 0 kısıtı, tek-çift ve bölünebilme koşulları.
3. **Sıralama:** Belirli kişiler uçta, yan yana, arada k kişi, dönüşümlü diziliş, sol–sağ ilişkisi.
4. **Kelime ve özdeş nesne dizilişleri:** Tekrarlı permütasyon ve ek koşullar.
5. **Yuvarlak masa:** Dairesel permütasyon, çiftlerin yan yana oturması.
6. **Ekip ve komisyon seçimi:** Belirli kişinin dahil/hariç olması, "en az/en çok", grup bazlı seçim, görevli ve görevsiz seçim.
7. **Geometrik sayma:** Tokalaşma, köşegen, çember üzerindeki noktalardan çokgen.
8. **Temel olasılık:** Zar, para, numaralı kart, torba; tümleyen ve birleşim.
9. **Bağımsız olaylar:** Atıcılar, sınav geçme, makine arızası; "en az biri", "yalnız biri".
10. **Tablo verisiyle koşullu olasılık:** Metinle verilen iki yönlü tablolar.

### Zaman kazandıran stratejiler

- **Sağlama yöntemi seçin:** Durum ayrımıyla bulduğunuz sonucu tümleyenle, permütasyonla bulduğunuzu küçük bir örnekle kontrol edin.
- **Seçenek okuması:** Seçeneklerde C ve P değerleri (örneğin 56 ve 336) birlikte varsa soru sizi sıra konusunda sınıyordur.
- **Olasılık sınırı:** 0–1 dışındaki seçenekleri hemen eleyin; payda örnek uzayın eleman sayısını aşamaz.
- **Kesirleri sadeleştirin:** Seçenekler sadeleştirilmiş verilir; 24/84 gibi bir sonucu sadeleştirmeden aramak zaman kaybettirir.
- **Uzun sözel sorularda tablo:** Grup ve tercih bilgilerini iki sütunlu bir tabloya dökün; koşullu olasılık sorusu tablo üzerinde tek satırlık işleme iner.

### Çalışma önerisi

Bu konu ezberden çok **modelleme** ister: aynı formül farklı bir hikâyeyle sorulduğunda tanıyabilmek gerekir. Her çalışma oturumunda karışık türde (sayma, seçme, olasılık) 10–15 soru çözüp her soruda modeli ilk 15 saniyede belirlemeyi hedefleyin. Kümeler konusundaki birleşim bağıntısının olasılıktaki karşılığını ve alt küme sayısının kombinasyonla ilişkisini görmek, iki konuyu birbirini destekleyecek biçimde pekiştirir.

**Sınav ipucu:** KPSS'de bu konudan gelen sorular genellikle kısa işlemlidir ama modelleme hatasına açıktır; çözümü bitirdikten sonra "sıra" ve "tekrar" kararlarınızı bir kez daha okuyarak doğrulamak, sınavda en çok puan kazandıran alışkanlıktır.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Ortaöğretim Matematik Dersi Öğretim Programı'nın sayma ve olasılık içerikleri (sıralama ve seçme, basit olayların olasılıkları) ile ÖSYM'nin KPSS Genel Yetenek matematik bölümü ve ALES sayısal bölümünde karşılaşılan problem türleri esas alınarak hazırlanmıştır. Binom açılımı, Pascal üçgeni ve ileri koşullu olasılık konuları AYT düzeyinde ayrı bir başlıkta ele alındığından burada yalnız temel düzeyde yer almıştır. Sınav kapsamları dönemsel olarak güncellenebileceğinden güncel ÖSYM kılavuzlarının takip edilmesi önerilir. Örneklerin ve soruların tamamı özgündür.
:::
