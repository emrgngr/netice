:::bilgi Bu konuda neler öğreneceksiniz?
- Toplama ve çarpma yoluyla sayma ilkeleri; basamak, şifre ve yol problemleri
- Faktöriyel kavramı ve faktöriyelli ifadelerin sadeleştirilmesi
- Permütasyon: sıralı diziliş, yan yana olma/olmama, tekrarlı ve dairesel permütasyon
- Kombinasyon: seçme, "en az/en çok" koşulları, geometrik sayma (üçgen, doğru), özdeş nesnelerin dağıtımı
- Pascal üçgeni ve kombinasyonun özellikleri
- Binom açılımı, genel terim, belirli terimin katsayısı, sabit terim, katsayılar toplamı
- Olasılığın temel kavramları: deney, örnek uzay, olay, deneysel ve teorik olasılık
- Tümleyen, birleşim, ayrık ve bağımsız olaylar
- Koşullu olasılık, çok aşamalı deneyler ve ters koşullu olasılık (Bayes yaklaşımı)
:::

## 1. Sayma İlkeleri ve Faktöriyel

### Toplama yoluyla sayma

Bir iş, **birbirinden ayrık** seçeneklerden yalnızca biriyle yapılacaksa seçenek sayıları **toplanır.** Bir kafede 4 çeşit çay, 3 çeşit kahve varsa bir sıcak içecek 4 + 3 = 7 biçimde seçilir. Anahtar kelime **"veya"**dır.

### Çarpma yoluyla sayma

Bir iş **ardışık adımlardan** oluşuyorsa ve her adım yapılacaksa adımların seçenek sayıları **çarpılır.** 4 gömlek ve 3 pantolondan 4 · 3 = 12 kombin yapılır. Anahtar kelime **"ve"**dir.

İki ilke çoğu zaman birlikte kullanılır: A'dan B'ye 3, B'den C'ye 4 yol ve A'dan C'ye doğrudan 2 yol varsa A'dan C'ye 3 · 4 + 2 = 14 yol vardır.

### Basamak ve şifre soruları

Rakamlarla sayı oluşturma sorularında **kısıtlı basamaklar önce** doldurulur:

- Yüzler basamağına 0 gelemez.
- Çift sayı için birler basamağı çift, 5'e bölünme için 0 ya da 5 olmalıdır.
- "Rakamları farklı" ifadesi, her kullanılan rakamın sonraki basamaklar için seçeneği bir azalttığını gösterir.

0 rakamı hem ilk basamağı hem son basamağı etkiliyorsa **durum ayrımı** yapılır.

:::ornek Örnek 1 — Basamak ve durum ayrımı
{0, 1, 2, 3, 4, 5} kümesinin elemanları kullanılarak rakamları birbirinden farklı, 5 ile tam bölünebilen kaç tane üç basamaklı sayı yazılabilir?

A) 32
B) 36
C) 40
D) 20
E) 16
---
5 ile bölünebilme için birler basamağı 0 ya da 5 olmalıdır.

**Birler 0:** Yüzler için 5 seçenek (1–5), onlar için kalan 4 seçenek: 5 · 4 = 20.

**Birler 5:** Yüzler için 0 ve 5 dışında 4 seçenek, onlar için kalan 4 seçenek (0 artık kullanılabilir): 4 · 4 = 16.

Toplam 20 + 16 = 36.

Durum ayırmadan "birler 2 seçenek, yüzler 4, onlar 4" diye çarpan öğrenci 32 bulur; bu, 0'ın iki konumu farklı etkilediğini gözden kaçırmaktır. **Doğru cevap: B.**
:::

### Faktöriyel

1'den n'ye kadar pozitif tam sayıların çarpımına **n faktöriyel** denir: n! = n · (n − 1) · ... · 2 · 1. Tanım gereği **0! = 1**'dir.

Sadeleştirmede n! = n · (n − 1)! bağıntısı kullanılır: 10!/8! = 10 · 9 = 90; (n + 1)!/(n − 1)! = (n + 1) · n.

:::ornek Örnek 2 — Faktöriyelli denklem
(n + 2)!/n! = 42 olduğuna göre n kaçtır?

A) 4
B) 5
C) 6
D) 7
E) 40
---
(n + 2)! = (n + 2)(n + 1) · n! olduğundan ifade (n + 2)(n + 1) = 42'ye eşittir.

Ardışık iki sayının çarpımı 42 = 7 · 6 → n + 2 = 7 → n = 5.

n + 1 = 7 sanan öğrenci n = 6 bulur; hangi çarpanın büyük olduğunu dikkatle eşleştirin. **Doğru cevap: B.**
:::

**Sınav ipucu:** Her sayma sorusunda önce "ve mi, veya mı?" sorusunu sorun; ardından en kısıtlı konumu ilk sıraya koyun. Sıfır rakamı gördüğünüzde durum ayrımına hazırlıklı olun.

## 2. Permütasyon (Sıralama)

### Tanım

n farklı nesneden r tanesinin **sıralı** dizilişlerine **r'li permütasyon** denir:

**P(n, r) = n!/(n − r)! = n · (n − 1) · ... · (n − r + 1)**

P(6, 2) = 30: 6 kişilik kulüpten başkan ve yardımcı seçimi. P(n, n) = n!.

**Sıra ne zaman önemlidir?** Görevler farklıysa (başkan, sekreter), sıralama/dizilme varsa (yarış dereceleri, sıra, raf), sayı ya da şifre oluşturuluyorsa.

### Yan yana olma ve olmama

- **Yan yana olma:** Birlikte olması istenen nesneler tek bir **blok** kabul edilir; bloklar ve kalan nesneler dizilir, sonra blok **kendi içinde** dizilir. 5 kişiden A ve B yan yana: 4! · 2! = 48.
- **Yan yana olmama:** Tümleyen ile (tüm dizilişler − yan yana olanlar) ya da **boşluk yöntemiyle** bulunur: Diğerleri dizilir, aralarındaki ve uçlardaki boşluklara istenmeyenler yerleştirilir.
- **Belirli kişiler uçlarda / belirli yerlerde:** Önce o kişiler yerleştirilir, kalanlar dizilir.

:::ornek Örnek 3 — Boşluk yöntemi
4 kız ve 3 erkek öğrenci, hiçbir iki erkek yan yana gelmeyecek biçimde düz bir sıraya kaç farklı şekilde dizilebilir?

A) 240
B) 288
C) 720
D) 1440
E) 5040
---
Önce kızlar dizilir: 4! = 24.

Kızlar arasında ve uçlarda (□K□K□K□K□ biçiminde) olmak üzere 5 boşluk oluşur. 3 erkek bu boşluklardan 3'üne, her boşluğa en çok bir erkek olacak biçimde sıralı yerleşir: P(5, 3) = 5 · 4 · 3 = 60.

Toplam: 24 · 60 = 1440.

Tümleyen yöntemi burada zordur (ikili ve üçlü yan yana durumları ayrı ayrı çıkarılmalıdır). Erkeklerin boşluklara yerleşmesinde sırayı unutup C(5, 3) = 10 kullanan öğrenci 24 · 10 = 240 bulur; erkekler farklı kişiler olduğundan kendi aralarındaki 3! dizilişi de sayılmalıdır. **Doğru cevap: D.**
:::

### Tekrarlı permütasyon

n nesnenin n₁ tanesi bir türden, n₂ tanesi başka bir türden özdeş ise farklı dizilişlerin sayısı:

**n!/(n₁! · n₂! · ... · n_k!)**

ANKARA kelimesinde 6 harf ve 3 A vardır: 6!/3! = 120. MATEMATİK'te M, A, T ikişer kez geçer: 9!/(2!·2!·2!) = 45360.

Tekrarlı permütasyon, **ızgarada en kısa yol** sorularının da modelidir: 4 sağ (S) ve 3 yukarı (Y) adımla gidilen en kısa yolların sayısı SSSSYYY dizilişlerinin sayısıdır: 7!/(4!·3!) = 35.

:::ornek Örnek 4 — Izgarada en kısa yol
Kareli bir ızgarada A noktasından B noktasına yalnızca sağa ve yukarı birer birim hareket ederek gidilmektedir. B, A'nın 5 birim sağında ve 3 birim yukarısındadır. A'dan B'ye, A'nın 2 birim sağında ve 1 birim yukarısında bulunan C noktasından geçmek koşuluyla kaç farklı en kısa yol vardır?

A) 18
B) 24
C) 30
D) 56
E) 15
---
A'dan C'ye: 2 sağ, 1 yukarı → 3!/(2!·1!) = 3 yol.

C'den B'ye: 3 sağ, 2 yukarı → 5!/(3!·2!) = 10 yol.

C'den geçen yollar: 3 · 10 = 30.

56 seçeneği koşulsuz tüm yolların sayısıdır: 8!/(5!·3!) = 56. Ara noktadan geçme koşulu, yolu iki ardışık parçaya ayırır ve çarpma ilkesi uygulanır. **Doğru cevap: C.**
:::

### Dairesel permütasyon

n farklı nesne bir daire etrafına dizildiğinde dönmeler aynı dizilişi verir; bir nesne sabitlenir ve kalanlar dizilir: **(n − 1)!**. Kolye, bilezik gibi **ters çevrilebilen** dizilişlerde ayna görüntüleri de aynı sayıldığından **(n − 1)!/2** alınır.

:::dikkat Sık yapılan hata
Yuvarlak masada blok oluşturulduğunda **birim sayısı** azalır: 6 kişiden 2'si yan yana ise masada 5 birim vardır ve diziliş (5 − 1)! · 2! = 48'dir. Bloklamadan sonra yine (n − 1)! kuralını yeni birim sayısına uygulamayı unutup 5! · 2 = 240 yazmak, düz sıra ile daireyi karıştırmaktır.
:::

**Sınav ipucu:** "Yan yana" → blok; "yan yana olmasın" → tek kişi ise tümleyen, üç ve daha fazla kişi ise boşluk yöntemi; "yuvarlak masa" → (n − 1)!; "aynı harfler" → faktöriyele böl.

## 3. Kombinasyon (Seçme)

### Tanım ve özellikler

n farklı nesneden **sıra gözetmeksizin** r tanesinin seçilmesine **r'li kombinasyon** denir:

**C(n, r) = n!/(r! · (n − r)!)**

Permütasyonla ilişkisi: P(n, r) = C(n, r) · r!. Her seçilen grup r! farklı biçimde sıralanabildiği için sıralı sayım, sırasız sayımın r! katıdır.

Özellikler:

- C(n, 0) = C(n, n) = 1, C(n, 1) = n
- **C(n, r) = C(n, n − r)** (r kişiyi seçmek, kalan n − r kişiyi dışarıda bırakmaktır)
- C(n, a) = C(n, b) ise a = b ya da **a + b = n**
- C(n, 2) = n(n − 1)/2: n kişinin tokalaşma sayısı, n kenarlı çokgende köşeleri birleştiren doğru parçası sayısı

### "En az" ve "en çok" koşulları

"En az bir" içeren sorularda **tümleyen** kullanılır: tüm seçimler − hiç olmayan seçimler. "En az iki" gibi koşullarda ise durumlar ayrı ayrı sayılıp toplanabilir. Asla "önce birini seç, kalanları serbest seç" yapılmaz; bu yöntem aynı grubu birden çok kez sayar.

:::ornek Örnek 5 — Koşullu seçim
6 matematik ve 4 fizik öğretmeni arasından 4 kişilik bir kurul seçilecektir. Kurulda en az 2 fizik öğretmeni bulunması gerektiğine göre kaç farklı kurul oluşturulabilir?

A) 90
B) 115
C) 120
D) 210
E) 185
---
Durumlar ayrılır:

- 2 fizik, 2 matematik: C(4, 2) · C(6, 2) = 6 · 15 = 90
- 3 fizik, 1 matematik: C(4, 3) · C(6, 1) = 4 · 6 = 24
- 4 fizik: C(4, 4) = 1

Toplam: 90 + 24 + 1 = 115.

Tümleyenle kontrol: Tüm kurullar C(10, 4) = 210; 0 fizik C(6, 4) = 15; 1 fizik 4 · C(6, 3) = 80. 210 − 15 − 80 = 115 ✓. Yalnız ilk durumu sayan öğrenci 90'ı seçer. **Doğru cevap: B.**
:::

### Geometrik sayma

- n noktadan (herhangi üçü doğrusal değilse) C(n, 2) doğru, C(n, 3) üçgen oluşur.
- k nokta doğrusal ise: doğru sayısı C(n, 2) − C(k, 2) + 1; üçgen sayısı C(n, 3) − C(k, 3).
- n kenarlı çokgende köşegen sayısı C(n, 2) − n = n(n − 3)/2.
- Paralel doğru demetleri: m paralel doğru ile k paralel doğrunun oluşturduğu paralelkenar sayısı C(m, 2) · C(k, 2).

:::ornek Örnek 6 — İki doğru üzerindeki noktalar
Paralel iki doğrudan birinin üzerinde 5, diğerinin üzerinde 4 farklı nokta işaretlenmiştir. Köşeleri bu noktalardan seçilen kaç farklı üçgen çizilebilir?

A) 70
B) 84
C) 80
D) 40
E) 30
---
Bir üçgen, bir doğrudan 2, diğerinden 1 nokta seçilerek oluşur:

- 1. doğrudan 2, 2. doğrudan 1: C(5, 2) · 4 = 10 · 4 = 40
- 1. doğrudan 1, 2. doğrudan 2: 5 · C(4, 2) = 5 · 6 = 30

Toplam 70.

Tümleyenle kontrol: C(9, 3) − C(5, 3) − C(4, 3) = 84 − 10 − 4 = 70 ✓. 84 seçeneği aynı doğru üzerindeki üçlüleri çıkarmayan öğrencinin cevabıdır. **Doğru cevap: A.**
:::

### Özdeş nesnelerin dağıtımı

n özdeş nesnenin k farklı kişiye dağıtılması, x₁ + x₂ + ... + x_k = n denkleminin çözüm sayısıdır:

- Her kişi en az 0 alabiliyorsa: **C(n + k − 1, k − 1)**
- Her kişi en az 1 alacaksa: **C(n − 1, k − 1)**

7 özdeş kalem 3 öğrenciye, herkese en az bir: C(6, 2) = 15.

**Sınav ipucu:** "Seçme" fiili kombinasyon, "dizme/sıralama/görev verme" permütasyon demektir; seçip sonra dizme gerekiyorsa önce C ile seçin, sonra r! ile dizin.

## 4. Pascal Üçgeni ve Binom Açılımı

### Pascal üçgeni

C(n, r) sayıları üçgen biçiminde yazıldığında **Pascal üçgeni** elde edilir:

| n | Satır |
|---|---|
| 0 | 1 |
| 1 | 1 1 |
| 2 | 1 2 1 |
| 3 | 1 3 3 1 |
| 4 | 1 4 6 4 1 |
| 5 | 1 5 10 10 5 1 |
| 6 | 1 6 15 20 15 6 1 |

Özellikler:

- Her satır simetriktir: C(n, r) = C(n, n − r).
- **Pascal özdeşliği:** C(n, r) + C(n, r + 1) = C(n + 1, r + 1); her sayı üstündeki iki sayının toplamıdır.
- n. satırın toplamı **2ⁿ**'dir.
- n. satırdaki tek sıradaki terimlerin toplamı çift sıradakilerin toplamına eşittir: 2ⁿ⁻¹.

### Binom açılımı

**(x + y)ⁿ = C(n, 0)xⁿ + C(n, 1)xⁿ⁻¹y + ... + C(n, r)xⁿ⁻ʳyʳ + ... + C(n, n)yⁿ**

- Açılımda **n + 1** terim vardır.
- Her terimde x ve y'nin üsleri toplamı n'dir.
- Baştan **(r + 1). terim: C(n, r) · xⁿ⁻ʳ · yʳ** (genel terim).
- Sondan (r + 1). terim, y'nin azalan kuvvetlerine göre yazılan açılımda baştan (r + 1). terimdir.
- **Katsayılar toplamı:** Değişkenlerin hepsi yerine 1 yazılır.
- **Sabit terim:** Genel terimde x'in üssü sıfıra eşitlenir; ya da tek değişkenli polinomlarda x = 0 yazılır.

:::ornek Örnek 7 — Belirli terimin katsayısı
(3x − 2)⁵ açılımında x²'li terimin katsayısı kaçtır?

A) 720
B) −720
C) 1080
D) −1080
E) 240
---
Genel terim: C(5, r)·(3x)⁵⁻ʳ·(−2)ʳ. x² için 5 − r = 2 → r = 3.

C(5, 3)·3²·(−2)³ = 10 · 9 · (−8) = −720.

(−2)³'ün işaretini pozitif alan öğrenci 720'yi, r = 2 alan öğrenci C(5, 2)·27·4 = 1080'i (x³'ün katsayısı) bulur. **Doğru cevap: B.**
:::

:::ornek Örnek 8 — Sabit terim
(2x + 1/x²)⁶ açılımında sabit terim kaçtır?

A) 60
B) 120
C) 160
D) 240
E) 15
---
Genel terim: C(6, r)·(2x)⁶⁻ʳ·(x⁻²)ʳ = C(6, r)·2⁶⁻ʳ·x⁶⁻ʳ⁻²ʳ = C(6, r)·2⁶⁻ʳ·x⁶⁻³ʳ.

Sabit terim için 6 − 3r = 0 → r = 2: C(6, 2)·2⁴ = 15 · 16 = 240.

2'nin kuvvetini unutan öğrenci 15'i, 2⁶⁻ʳ yerine 2ʳ yazan öğrenci 15 · 4 = 60'ı bulur. **Doğru cevap: D.**
:::

:::dikkat Terim sırası ile r karışıklığı
"Baştan 4. terim" r = 3'e karşılık gelir; çünkü ilk terim r = 0'dır. Sıra numarasını doğrudan r'ye yazmak, C(n, 4) gibi bir sonraki terimin katsayısını verir. Ayrıca açılım (x − y)ⁿ ise terimlerin işaretleri sırayla değişir; (−y)ʳ çarpanı unutulmamalıdır.
:::

**Sınav ipucu:** Binom sorularında genel terimi x'in tek bir üssüyle yazın (x⁶⁻³ʳ gibi); istenen üssü eşitleyip r'yi bulduktan sonra katsayıya sabitlerin kuvvetlerini ve işaretleri eklemeyi unutmayın.

## 5. Olasılığın Temel Kavramları

### Tanımlar

- **Deney:** Sonucu önceden kesin bilinmeyen ama olası sonuçları bilinen işlem (zar atma, kart çekme).
- **Örnek uzay (E):** Deneyin tüm olası çıktılarının kümesi. İki zar atıldığında s(E) = 36.
- **Olay:** Örnek uzayın herhangi bir alt kümesi. E kesin olay, Ø imkânsız olaydır.
- **Eş olasılıklı örnek uzay:** Her çıktının olasılığı eşittir; o zaman **P(A) = s(A)/s(E)**.

### Olasılık aksiyomları ve sonuçları

- 0 ≤ P(A) ≤ 1
- P(E) = 1, P(Ø) = 0
- **P(A') = 1 − P(A)** (tümleyen)
- P(A ∪ B) = P(A) + P(B) − P(A ∩ B)

### Deneysel ve teorik olasılık

**Teorik olasılık**, eş olasılıklı örnek uzaya dayanarak hesaplanan değerdir (hilesiz parada tura 1/2). **Deneysel olasılık**, bir deney tekrarlandığında olayın gözlenme oranıdır (200 atışta 112 tura → 0,56). Deneme sayısı arttıkça deneysel olasılığın teorik olasılığa yaklaşması beklenir (büyük sayılar yasası). Küçük deneylerde fark olması, hesaplardan birinin yanlış olduğunu göstermez.

:::ornek Örnek 9 — Tablo verisi metinle
Bir okulda 400 öğrenciye "En çok hangi sporu yapıyorsunuz?" sorusu yöneltilmiş; 160'ı futbol, 100'ü basketbol, 80'i voleybol, 60'ı yüzme cevabını vermiştir. Bu verilere göre aynı okuldan rastgele seçilen bir öğrencinin futbol ya da voleybol cevabını verme olasılığına ilişkin en uygun tahmin kaçtır?

A) 0,4
B) 0,5
C) 0,6
D) 0,7
E) 0,2
---
Deneysel olasılık gözlem oranıdır. Futbol ve voleybol cevapları ayrık olaylardır; olasılıklar toplanır:

160/400 + 80/400 = 240/400 = 0,6.

Yalnız futbolu alan öğrenci 0,4'ü, yalnız voleybolu alan 0,2'yi işaretler. "Ya da" ifadesi ayrık olaylarda toplamaya karşılık gelir. **Doğru cevap: C.**
:::

### Ayrık ve bağımsız olaylar

- **Ayrık (bağdaşmaz) olaylar:** Aynı anda gerçekleşemezler; A ∩ B = Ø ve P(A ∪ B) = P(A) + P(B).
- **Bağımsız olaylar:** Birinin gerçekleşmesi diğerinin olasılığını etkilemez; **P(A ∩ B) = P(A) · P(B).**

Bir zar iki kez atıldığında "birincide 6" ile "ikincide 6" bağımsızdır. Bir zar bir kez atıldığında "çift gelir" ile "tek gelir" ayrıktır.

:::dikkat Ayrık ≠ bağımsız
Olasılıkları sıfırdan büyük iki ayrık olay **bağımsız olamaz:** A gerçekleşirse B kesinlikle gerçekleşmez, yani A'nın bilgisi B'nin olasılığını 0'a düşürür. "Ayrık" verildiğinde kesişimi 0, "bağımsız" verildiğinde kesişimi çarpım alın. İkisini karıştırmak, "hiçbirinin gerçekleşmemesi" sorularında en sık yapılan hatadır.
:::

### Torbadan çekiliş ve kombinasyonla olasılık

Torba, kart ve grup seçme sorularında olasılık, **istenen seçimlerin sayısı / tüm seçimlerin sayısı** olarak kombinasyonla hesaplanır. Geri koymadan çekilişlerde ardışık çarpım da kullanılabilir; ikinci çekilişte torbadaki sayıların değiştiği unutulmamalıdır.

:::ornek Örnek 10 — Kombinasyonla olasılık
Bir torbada 3 beyaz, 4 siyah ve 5 kırmızı bilye vardır. Torbadan rastgele aynı anda 3 bilye çekiliyor. Çekilen bilyelerin üçünün de farklı renkte olma olasılığı kaçtır?

A) 3/11
B) 1/11
C) 3/22
D) 15/44
E) 5/22
---
Tüm seçimler: C(12, 3) = 220.

Üç farklı renk: her renkten bir bilye → 3 · 4 · 5 = 60.

Olasılık: 60/220 = 3/11.

Sıralı düşünen öğrenci pay için 3 · 4 · 5 · 3! = 360 alıp paydayı C(12, 3) bırakırsa 1'den büyük bir sonuç bulur; pay ile payda aynı türde (ikisi de sırasız ya da ikisi de sıralı) sayılmalıdır. **Doğru cevap: A.**
:::

**Sınav ipucu:** Olasılık sorusunda önce örnek uzayı sayın ve "sıralı mı, sırasız mı?" kararını verin; pay ve paydayı aynı yöntemle sayarsanız hata yapma olasılığınız çok azalır.

## 6. Koşullu Olasılık ve Çok Aşamalı Deneyler

### Koşullu olasılık

B olayının gerçekleştiği bilindiğinde A olayının olasılığı:

**P(A | B) = P(A ∩ B)/P(B)**, P(B) > 0

Eş olasılıklı örnek uzayda bu, **s(A ∩ B)/s(B)** demektir: Örnek uzay B'ye daralır. Bağımsız olaylarda P(A | B) = P(A)'dır.

Çarpma kuralı: **P(A ∩ B) = P(B) · P(A | B) = P(A) · P(B | A).** Torbadan geri koymadan iki çekilişte P(1. kırmızı ve 2. kırmızı) = P(1. kırmızı) · P(2. kırmızı | 1. kırmızı).

:::ornek Örnek 11 — Koşullu olasılık (iki zar)
Hilesiz iki zar atılıyor. Zarların üst yüzlerindeki sayıların toplamının 8 olduğu bilindiğine göre zarlardan birinin 6 gelmiş olma olasılığı kaçtır?

A) 1/5
B) 2/5
C) 1/3
D) 2/9
E) 1/18
---
Koşul (toplam 8): (2,6), (3,5), (4,4), (5,3), (6,2) → 5 eş olasılıklı çıktı.

Bunlardan bir zarı 6 olanlar: (2,6), (6,2) → 2 çıktı.

P = 2/5.

Örnek uzayı daraltmayıp 2/36 = 1/18 yazan öğrenci E'yi, yalnız (2,6)'yı sayan öğrenci 1/5'i seçer. "Bilindiğine göre" ifadesi örnek uzayın daraldığının işaretidir. **Doğru cevap: B.**
:::

### Ağaç diyagramı ve toplam olasılık

Bir sonuç farklı yollarla gerçekleşebiliyorsa her yolun olasılığı (dalların çarpımı) bulunup toplanır. Ters soru ("sonuç biliniyor, hangi yoldan geldi?") koşullu olasılık formülüyle çözülür:

P(Yol₁ | Sonuç) = P(Yol₁ ∩ Sonuç)/P(Sonuç)

:::ornek Örnek 12 — Tanı testi (Bayes yaklaşımı)
Bir hastalık toplumdaki kişilerin %10'unda görülmektedir. Bu hastalık için yapılan bir test, hasta olanların %90'ında pozitif sonuç vermekte; hasta olmayanların ise %20'sinde hatalı olarak pozitif sonuç vermektedir. Testi pozitif çıkan bir kişinin gerçekten hasta olma olasılığı kaçtır?

A) 1/3
B) 9/10
C) 1/2
D) 1/10
E) 1/9
---
Ağaç: Hasta (0,1) → pozitif (0,9): 0,09. Sağlıklı (0,9) → pozitif (0,2): 0,18.

P(pozitif) = 0,09 + 0,18 = 0,27.

P(hasta | pozitif) = 0,09/0,27 = 1/3.

Testin doğruluk oranını (%90) cevap sanan öğrenci B'yi seçer; oysa hastalık seyrek olduğu için pozitif sonuçların çoğu (0,18'lik pay) sağlıklı kişilerden gelir. Hastalığın toplumdaki oranını (%10) cevap sanan öğrenci ise D'ye yönelir. **Doğru cevap: A.**
:::

### Bağımsız tekrarlı denemeler

Bir deney bağımsız olarak n kez tekrarlanıyor ve her denemede başarı olasılığı p ise **tam k başarı** olasılığı:

**P = C(n, k) · pᵏ · (1 − p)ⁿ⁻ᵏ**

Bu, binom açılımının olasılıktaki karşılığıdır. "En az bir başarı" olasılığı 1 − (1 − p)ⁿ'dir.

:::ornek Örnek 13 — En az bir ve tam k (açık uçlu)
Bir basketbolcunun serbest atışta isabet olasılığı 0,8'dir ve atışlar birbirinden bağımsızdır. Oyuncu 3 atış yaptığında (a) en az bir isabet, (b) tam iki isabet olasılığı kaçtır?
---
**(a)** Hiç isabet olmaması: 0,2³ = 0,008. En az bir isabet: 1 − 0,008 = **0,992**.

**(b)** Tam iki isabet: C(3, 2) · 0,8² · 0,2 = 3 · 0,64 · 0,2 = **0,384**.

C(3, 2) çarpanını unutan öğrenci 0,128 bulur; bu yalnız "isabet, isabet, kaçış" sırasının olasılığıdır. Iskalanan atış üç farklı sırada olabileceği için 3 ile çarpılır.
:::

**Sınav ipucu:** "Bilindiğine göre / olduğu bilindiğine göre" gördüğünüzde örnek uzayı daraltın; çok aşamalı deneylerde ağaç çizip dalları çarpın, aynı sonuca giden dalları toplayın.

## 7. Özet Tablo

| Durum | Formül |
|---|---|
| Ardışık adımlar / ayrık seçenekler | Çarp / topla |
| n farklı nesne sıra | n! |
| Sıralı seçim | P(n, r) = n!/(n − r)! |
| Sırasız seçim | C(n, r) = n!/(r!(n − r)!) |
| Özdeş nesneler | n!/(n₁!·n₂!·...) |
| Yuvarlak masa | (n − 1)! |
| Özdeş nesne dağıtımı (en az 1) | C(n − 1, k − 1) |
| Binom genel terim | C(n, r)xⁿ⁻ʳyʳ |
| Eş olasılık | P(A) = s(A)/s(E) |
| Birleşim | P(A) + P(B) − P(A ∩ B) |
| Bağımsız | P(A ∩ B) = P(A)·P(B) |
| Koşullu (B bilindiğinde A) | P(A ∩ B)/P(B) |
| Tam k başarı | C(n, k)pᵏ(1 − p)ⁿ⁻ᵏ |

:::akilda Akılda kalsın
Sayma sorularının yarısı "sıra önemli mi?" sorusunun doğru cevabıyla çözülür. "En az bir" gördüğünüz anda tümleyeni düşünün. Blok yaptığınızda bloğun içini, daireye geçtiğinizde birim sayısını unutmayın. Binomda baştan k. terim r = k − 1'dir. Olasılıkta ayrık "kesişim yok", bağımsız "kesişim çarpım" demektir; "bilindiğine göre" ise örnek uzayı daraltır.
:::

**Sınav ipucu:** Tablodaki her satıra bir örnek soru eşleyebiliyorsanız konu hazırdır; eşleyemediğiniz satırın bölümüne geri dönün.

## 8. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### En sık karşılaşılan soru tipleri

1. **Sayma ilkeleri:** Yol, kombin, menü soruları; "ve/veya" ayrımı.
2. **Rakamlarla sayı yazma:** 0 kısıtı, çift/tek, 5'e bölünme, rakamları farklı; durum ayrımı.
3. **Dizilişler:** Yan yana olma/olmama, belirli kişiler uçta, kızlar-erkekler sıralı.
4. **Tekrarlı ve dairesel permütasyon:** Kelime dizilişleri, ızgarada en kısa yol, yuvarlak masa.
5. **Kombinasyonla seçim:** "En az/en çok" koşulları, belirli kişinin seçilmesi ya da seçilmemesi.
6. **Geometrik sayma:** Doğru, üçgen, köşegen, paralelkenar sayısı.
7. **Binom açılımı:** Katsayı, sabit terim, terim sırası, katsayılar toplamı.
8. **Temel olasılık:** Zar, para, kart, torba; tümleyen.
9. **Ayrık/bağımsız olaylar:** Birleşim ve "hiçbiri" hesapları; öncüllü sorular.
10. **Koşullu olasılık:** İki yönlü tablo (metinle), tanı testi, kusurlu ürün, iki zar.
11. **Deneysel olasılık:** Anket ve gözlem verisinden tahmin.

### Zaman kazandıran stratejiler

- **Küçük örnekle doğrulama:** Formülünüzü 3 nesneyle elle sayarak kontrol edin.
- **Tümleyen kontrolü:** Durum ayrımıyla bulduğunuz sonucu tümleyenle yeniden hesaplayın (Örnek 5 ve 6'daki gibi).
- **Olasılık sınırı:** 1'den büyük ya da negatif çıkan her sonuç hatalıdır; seçeneklerde hızla eleme yapın.
- **Pay-payda tutarlılığı:** Olasılıkta ikisini de sıralı ya da ikisini de sırasız sayın.

### Çalışma önerisi

Bu konu formül ezberinden çok **modelleme** becerisi ister. Her gün farklı türden (diziliş, seçim, olasılık) karışık soru çözüp her soruda "hangi model?" kararını ilk 15 saniyede vermeyi hedefleyin. Binom açılımını cebir, olasılığı istatistik ile ilişkilendirin. ÖABT adayları için rastgele değişken, beklenen değer ve binom dağılımı bu konunun doğal devamıdır.

**Sınav ipucu:** AYT'de bu konudan gelen soruların çoğu birkaç satırlık hesapla çözülür, ancak tek bir modelleme hatası tüm sonucu bozar; bu yüzden çözümünüzü bitirdikten sonra mutlaka bir kontrol yöntemi (tümleyen, küçük örnek, olasılık sınırı) uygulayın.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Ortaöğretim Matematik Dersi Öğretim Programı'nın sayma ve olasılık ünitelerindeki sıralama ve seçme, binom açılımı, basit olayların olasılıkları, koşullu olasılık ile deneysel ve teorik olasılık kazanımları ve ÖSYM'nin YKS AYT Matematik testi kapsamı esas alınarak, yerleşik matematik bilgisi doğrultusunda özgün olarak hazırlanmıştır. Bayes yaklaşımı, özdeş nesnelerin dağıtımı ve bağımsız tekrarlı denemeler, AYT'de karşılaşılan problem türleri ve ÖABT Matematik kapsamı göz önünde bulundurularak genişletilmiştir. Program ve sınav kapsamları zaman içinde güncellenebileceğinden güncel kılavuzların takip edilmesi önerilir. Örneklerin tamamı özgündür.
:::
