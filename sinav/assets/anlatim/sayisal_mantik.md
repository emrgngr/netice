:::bilgi Bu konuda neler öğreneceksiniz?
- Sayısal mantık sorularının ne ölçtüğü ve KPSS ile TYT'de hangi biçimlerde karşımıza çıktığı
- Sayı örüntüleri: sabit farklı (aritmetik), sabit oranlı (geometrik), ikinci farkı sabit, karma işlemli, iç içe ve döngüsel diziler
- Aritmetik dizide genel terim, terim sayısı ve terimler toplamı; geometrik dizide genel terim
- Şekil örüntüleri: kibrit çöpü, nokta, kare ve üçgensel sayı modelleri; adım sayısından genel kurala geçiş
- Şekil içindeki sayılar arasında kural bulma (üçgen, daire, kare içindeki sayılar)
- Koşullara göre yerleştirme ve sıralama; "kesinlikle doğru" ile "olabilir" ayrımı; en az–en çok (güvercin yuvası) soruları
- Tablo okuma: satır-sütun toplamları, eksik hücre, pay ve değişim oranı hesabı
- Grafik türleri (sütun, çizgi, daire, çoklu sütun, yığılmış sütun, resimli grafik) ve doğru yorumlama
- Grafik sorularında gerekli istatistik bilgisi: aritmetik ortalama, ortanca (medyan), tepe değer (mod), açıklık
- Sınavda en sık düşülen tuzaklar ve zaman kazandıran stratejiler
:::

## 1. Sayısal Mantık Nedir?

**Sayısal mantık**, verilen sayılar, şekiller, tablolar ya da koşullar arasındaki düzeni (kuralı) keşfetme ve bu kuralı yeni bir duruma uygulama becerisidir. Bu sorular ileri düzey formül bilgisinden çok **gözlem, sistemli deneme ve dikkat** ister. Bir dizide sonraki terimi bulmak, bir tabloda verilen bilgilerden yeni bir sonuç çıkarmak ya da birkaç koşulu aynı anda sağlayan tek yerleşimi belirlemek bu becerinin tipik örnekleridir.

KPSS Genel Yetenek testinin sayısal bölümünde temel matematik sorularının yanında **sayısal mantık** başlığı altında soru grupları yer alır; bu gruplarda çoğunlukla bir tablo, grafik ya da koşul listesi verilir ve aynı veriye dayanan birkaç soru sorulur. TYT Temel Matematik testinde de grafik-tablo yorumlama, örüntü ve "sayı-şekil ilişkisi" soruları düzenli olarak görülür. Soru sayısı yıldan yıla değişebildiği için kesin bir sayı vermek doğru olmaz; ancak bu soru tiplerinin hemen her sınavda bulunduğu söylenebilir.

Sayısal mantık sorularını çözerken izlenecek genel yol dört adımdan oluşur:

1. **Veriyi düzenle:** Dizi ise terimleri alt alta yaz, koşul varsa tablo kur, grafik varsa değerleri sayıya dök.
2. **Kuralı ara:** Farka, orana, kare-küp ilişkisine, basamaklara ve tek-çift sıraya bak.
3. **Kuralı sına:** Bulduğun kuralın verilen **bütün** terimlerde ya da şekillerde geçerli olduğunu kontrol et. Yalnız ilk iki terimde işleyen bir kural çoğu zaman yanlıştır.
4. **Uygula ve sağla:** Kuralı istenen terime uygula, sonucu seçeneklerle ve mümkünse ikinci bir yolla doğrula.

## 2. Sayı Örüntüleri

Belirli bir kurala göre sıralanmış sayılara **sayı örüntüsü** ya da **dizi** denir. Dizinin n. sırasındaki terim aₙ ile gösterilir; a₁ birinci terim, a₂ ikinci terimdir.

### 2.1. Sabit farklı örüntü (aritmetik dizi)

Ardışık iki terim arasındaki fark hep aynıysa dizi **aritmetik dizidir**. Bu sabit farka **ortak fark** denir ve d ile gösterilir.

Örnek: 7, 11, 15, 19, … dizisinde d = 4'tür.

Aritmetik dizinin temel bağıntıları şunlardır:

- **Genel terim:** aₙ = a₁ + (n − 1) · d
- **İki terim arasındaki ilişki:** aₙ = aₖ + (n − k) · d
- **Terim sayısı:** (son terim − ilk terim) / d + 1
- **Terimler toplamı:** Sₙ = (ilk terim + son terim) · n / 2
- **Ortadaki terim:** Terim sayısı tekse ortadaki terim, ilk ve son terimin aritmetik ortalamasıdır.

Uygulama: 7, 11, 15, …, 199 dizisinde terim sayısı (199 − 7)/4 + 1 = 48 + 1 = 49'dur. Toplam (7 + 199) · 49 / 2 = 206 · 49 / 2 = 103 · 49 = 5.047 olur.

Terim sayısı formülündeki "+ 1" çok önemlidir. 1'den 10'a kadar olan sayılar 10 tanedir ama 10 − 1 = 9'dur. Bu hata "çit direği hatası" olarak da bilinir: 10 metrelik bir çite 1 metre arayla direk dikildiğinde 10 değil 11 direk gerekir.

### 2.2. Sabit oranlı örüntü (geometrik dizi)

Her terim bir öncekinin aynı sayıyla çarpılmasıyla elde ediliyorsa dizi **geometrik dizidir**. Bu sabit çarpana **ortak çarpan** denir ve r ile gösterilir.

Örnek: 3, 6, 12, 24, … (r = 2); 81, 27, 9, 3, … (r = 1/3).

- **Genel terim:** aₙ = a₁ · rⁿ⁻¹
- Ardışık üç terimde ortadaki terimin karesi, kenardakilerin çarpımına eşittir: b² = a · c.

Uygulama: 5, 10, 20, … dizisinin 8. terimi 5 · 2⁷ = 5 · 128 = 640'tır.

### 2.3. İkinci farkı sabit olan örüntüler

Ardışık terimlerin farkları sabit değilse **farkların farkına** bakılır. Bu "ikinci fark" sabitse terimler genellikle n²'li bir kurala uyar.

Örnek: 2, 5, 10, 17, 26, …
- Birinci farklar: 3, 5, 7, 9 (her seferinde 2 artıyor)
- İkinci farklar: 2, 2, 2 (sabit)

Sonraki birinci fark 11 olacağından sıradaki terim 26 + 11 = 37'dir. Kurala dikkat edilirse terimler n² + 1 biçimindedir: 1 + 1, 4 + 1, 9 + 1, …

İkinci fark sabit ve 2 ise kural çoğunlukla **n² + (bir şey)** biçimindedir; ikinci fark 2a ise baştaki katsayı a'dır. Bu bilgi, genel terimi hızla tahmin etmeyi sağlar.

### 2.4. Bilinen özel sayılardan oluşan örüntüler

Bazı diziler doğrudan tanınabilir; bunları görünce hemen fark etmek büyük zaman kazandırır:

| Dizi | İlk terimler | Genel terim |
|---|---|---|
| Kare sayılar | 1, 4, 9, 16, 25, … | n² |
| Küp sayılar | 1, 8, 27, 64, 125, … | n³ |
| Üçgensel sayılar | 1, 3, 6, 10, 15, … | n(n + 1)/2 |
| Dikdörtgensel sayılar | 2, 6, 12, 20, 30, … | n(n + 1) |
| Tek sayılar | 1, 3, 5, 7, … | 2n − 1 |
| Asal sayılar | 2, 3, 5, 7, 11, 13, … | Genel formülü yoktur |
| Fibonacci türü | 1, 1, 2, 3, 5, 8, 13, … | Her terim önceki ikisinin toplamı |
| 2'nin kuvvetleri | 1, 2, 4, 8, 16, … | 2ⁿ⁻¹ |

Bu temel dizilere bir sayı eklenmiş, bir sayıyla çarpılmış ya da işaretleri değiştirilmiş hâlleri de sık görülür: 0, 3, 8, 15, 24, … dizisi n² − 1'dir; 2, 9, 28, 65, … dizisi n³ + 1'dir.

### 2.5. Karma işlemli örüntüler

Her adımda birden fazla işlem uygulanabilir. En yaygın kalıplar şunlardır:

- **"× k + m" kalıbı:** 3, 7, 15, 31, … (× 2 + 1). Terimler hızlı büyüyor ama tam katlar değilse bu kalıptan şüphelenin.
- **Değişen işlem:** 2, 4, 3, 6, 5, 10, 9, … (× 2, − 1 sırayla).
- **Artan çarpan ya da artan ekleme:** 1, 2, 6, 24, 120, … (× 2, × 3, × 4, × 5; faktöriyel dizisi); 1, 2, 4, 7, 11, … (+ 1, + 2, + 3, + 4).

### 2.6. İç içe (iki katmanlı) örüntüler

Tek ve çift sıradaki terimler **iki ayrı dizi** oluşturabilir. Ardışık terimler arasında anlamlı bir bağ kurulamıyorsa birer atlayarak bakın.

Örnek: 1, 20, 3, 17, 5, 14, 7, …
- Tek sıradakiler: 1, 3, 5, 7 (+ 2)
- Çift sıradakiler: 20, 17, 14 (− 3)

Sıradaki terim çift sıraya (8. terim) düşer: 14 − 3 = 11.

### 2.7. Döngüsel (periyodik) örüntüler

Belirli sayıda terimden sonra kendini tekrarlayan dizilere **döngüsel** ya da **periyodik** dizi denir. Tekrarlanan bloğun uzunluğuna **periyot** (dönem) denir. n. terimi bulmak için n, periyoda bölünür ve **kalana** bakılır:

- Kalan r (r ≠ 0) ise n. terim, bloğun r. terimidir.
- Kalan 0 ise n. terim, bloğun **son** terimidir.

Haftanın günleri (periyot 7), saat (periyot 12 ya da 24), dönen çark ya da ok yönleri (periyot 4 ya da 8) bu mantıkla çözülür. Örneğin bugün salı ise 100 gün sonra hangi gün olduğunu bulmak için 100'ün 7'ye bölümünden kalan (2) bulunur; salıdan 2 gün sonra **perşembe** gelir.

:::ornek Örnek 1 — Karma işlemli dizi
3, 7, 15, 31, 63, … dizisinin bir sonraki terimi kaçtır?

A) 95
B) 125
C) 126
D) 127
E) 129
---
**1. adım (farklara bakış):** Farklar 4, 8, 16, 32'dir; farklar her seferinde ikiye katlanmaktadır. Sonraki fark 64 olmalıdır.

**2. adım (kuralı genelleştirme):** 3 · 2 + 1 = 7, 7 · 2 + 1 = 15, 15 · 2 + 1 = 31, 31 · 2 + 1 = 63. Kural "× 2 + 1"dir.

**3. adım:** 63 · 2 + 1 = 127. Farklarla da 63 + 64 = 127 bulunur.

**Kontrol:** Terimler 2ⁿ⁺¹ − 1 biçimindedir (n = 1 için 3, n = 6 için 127). 95 seçeneği farkın sabit 32 kaldığını varsayar; 126 seçeneği yalnız "× 2" uygular; 125 ve 129 ise kuralın yanlış yorumlanmasından doğar. **Doğru cevap: D.**
:::

:::ornek Örnek 2 — İkinci fark
2, 5, 10, 17, 26, x, 50, … dizisinde x kaçtır?

A) 35
B) 36
C) 37
D) 38
E) 40
---
**1. adım:** Birinci farklar 3, 5, 7, 9'dur; bu farklar ardışık tek sayılardır.

**2. adım:** Sonraki fark 11 olduğundan x = 26 + 11 = 37.

**3. adım (sağlama):** x'ten sonraki fark 13 olmalıdır: 37 + 13 = 50 ✓. Dizide verilen 50 terimi kuralı doğrular.

**Kontrol:** Terimler n² + 1'dir: 6² + 1 = 37. 35 seçeneği farkı 9 sanır; 36 yalnız n² alır. **Doğru cevap: C.**
:::

:::ornek Örnek 3 — Döngüsel dizi ve toplam
2, 5, 8, 4, 2, 5, 8, 4, 2, … biçiminde kendini tekrarlayan dizinin ilk 50 teriminin toplamı kaçtır?

A) 228
B) 230
C) 233
D) 235
E) 237
---
**1. adım:** Tekrarlanan blok (2, 5, 8, 4) dört terimlidir; periyot 4'tür. Bir bloğun toplamı 2 + 5 + 8 + 4 = 19'dur.

**2. adım:** 50 = 4 · 12 + 2. İlk 48 terim 12 tam bloktur: 12 · 19 = 228.

**3. adım:** Kalan 2 terim, bloğun ilk iki terimidir: 2 + 5 = 7.

**4. adım:** Toplam = 228 + 7 = 235.

**Kontrol:** 228 seçeneği artan terimleri unutur; 230 yalnız 49. terimi (2) ekler; 237 ve 233 kalan terimlerin yanlış seçilmesinden doğar. **Doğru cevap: D.**
:::

## 3. Şekil Örüntüleri

Şekil örüntülerinde her adımda bir şekil verilir ve şekli oluşturan çubuk, nokta, kare ya da üçgen sayısının nasıl değiştiği sorulur. Bu soruların sırrı, şekli **sayı dizisine çevirmektir**. Adım numarası n, nesne sayısı aₙ olarak bir tablo kurulur ve 2. bölümdeki dizi bilgisiyle genel kural bulunur.

### 3.1. Kibrit çöpü modelleri

**Yan yana kareler:** Tek bir kare 4 çöple yapılır. Sağına ikinci kare eklendiğinde ortak kenar paylaşıldığı için yalnız 3 çöp eklenir. Bu nedenle n kare için gereken çöp sayısı **3n + 1**'dir (1 kare: 4, 2 kare: 7, 3 kare: 10, …).

**Yan yana üçgenler (tek sıra, aynı yönde):** İlk üçgen 3 çöp, her yeni üçgen bir kenarı paylaştığı için 2 çöp ister: **2n + 1**.

**Kare ızgara:** n × n'lik bir kare ızgara (n satır, n sütun küçük kare) için yatay çöpler (n + 1) sıra hâlinde, her sırada n tanedir; dikeyler de aynı sayıdadır. Toplam **2n(n + 1)** çöp gerekir. 2 × 2'lik ızgara 12, 3 × 3'lük ızgara 24 çöptür.

### 3.2. Nokta ve kare modelleri

- **Üçgensel dizilim:** En üst sırada 1, altında 2, altında 3 nokta… n. adımda toplam nokta sayısı 1 + 2 + … + n = **n(n + 1)/2**.
- **Kare dizilim:** n. adımda n satır ve n sütundan oluşan bir kare: **n²** nokta.
- **Çerçeve (kenar) noktaları:** n × n'lik kare dizilimin yalnız kenarındaki noktalar 4n − 4 tanedir (köşeler iki kez sayılmasın diye 4 çıkarılır).
- **Merdiven modeli:** 1., 2., 3., … sütunlarda sırasıyla 1, 2, 3, … kare üst üste dizilirse n. adımda yine n(n + 1)/2 kare bulunur.

### 3.3. Şekil içindeki sayılar arasında kural bulma

Bu soru tipinde birkaç şekil (üçgen, daire, kare) verilir; her şeklin köşelerinde ya da dilimlerinde sayılar, ortasında bir sonuç sayısı vardır. Son şekildeki bilinmeyen sayı sorulur. Kural araştırılırken şu sıra izlenebilir:

1. Kenardaki sayıların **toplamı** ve **çarpımı** ortadaki sayıya eşit mi?
2. İki sayının çarpımına üçüncüsü eklenmiş ya da çıkarılmış mı?
3. Bir sayı, diğer ikisinin toplamıyla mı çarpılmış?
4. Kareler, farklar ya da basamak birleştirme (ör. 3 ile 4'ten 34 oluşturma) var mı?

Bulunan kural **bütün** şekillerde denenmelidir; çünkü yalnız bir şekilde tutan birden çok kural kurulabilir. Sınav kitapçığında şekil görmeden de bu soru tipi sözle şöyle tarif edilebilir: "Her üçgenin üst köşesinde, sol alt köşesinde ve sağ alt köşesinde birer sayı, içinde de bir sayı yazılıdır."

:::ornek Örnek 4 — Kibrit çöpü modeli
Bir öğrenci, kibrit çöpleriyle tek sıra hâlinde, yan yana birbirine bitişik eş kareler oluşturuyor. Bitişik iki kare ortak kenarlarını tek çöple paylaşıyor. 1 kare için 4, 2 kare için 7, 3 kare için 10 çöp kullanılıyor. Bu öğrenci 25 kare oluşturmak için kaç çöp kullanır?

A) 72
B) 75
C) 76
D) 78
E) 100
---
**1. adım (tablo):** Kare sayısı 1, 2, 3 için çöp sayısı 4, 7, 10'dur; fark sabit 3'tür.

**2. adım (genel kural):** aₙ = 4 + (n − 1) · 3 = 3n + 1.

**3. adım:** n = 25 için 3 · 25 + 1 = 76.

**Kontrol:** 100 seçeneği her kareyi ayrı 4 çöple yapar ve ortak kenarları unutur; 75 seçeneği ilk karedeki fazladan çöpü (+1) atlar. **Doğru cevap: C.**
:::

:::ornek Örnek 5 — Üçgensel sayılar
Birinci adımda 1 nokta, ikinci adımda alt alta 1 ve 2 noktalık iki sıra (toplam 3 nokta), üçüncü adımda 1, 2 ve 3 noktalık üç sıra (toplam 6 nokta) olacak biçimde üçgen şeklinde nokta dizilimleri oluşturuluyor. Buna göre 12. adımdaki dizilimde kaç nokta vardır?

A) 66
B) 72
C) 78
D) 84
E) 144
---
**1. adım:** n. adımda 1'den n'ye kadar sıralar vardır; nokta sayısı 1 + 2 + … + n'dir.

**2. adım:** 1 + 2 + … + n = n(n + 1)/2 → 12 · 13 / 2 = 78.

**Kontrol:** 66 seçeneği 11. adımın değeridir; 144 seçeneği kare dizilimin (n²) sonucudur. **Doğru cevap: C.**
:::

:::ornek Örnek 6 — Şekil-sayı ilişkisi
Üç ayrı üçgenin her birinin üst köşesine, sol alt köşesine ve sağ alt köşesine birer sayı; üçgenin içine de bir sayı yazılmıştır. Hepsinde aynı kural geçerlidir:
- 1. üçgen: üst 2, sol alt 3, sağ alt 4; iç 14
- 2. üçgen: üst 3, sol alt 1, sağ alt 5; iç 18
- 3. üçgen: üst 4, sol alt 2, sağ alt 6; iç ?

Buna göre soru işareti yerine hangi sayı gelmelidir?

A) 12
B) 14
C) 16
D) 32
E) 48
---
**1. adım (toplam ve çarpım denemesi):** 1. üçgende 2 + 3 + 4 = 9 ≠ 14; 2 · 3 · 4 = 24 ≠ 14. Basit toplam ve çarpım çalışmaz.

**2. adım (karma kural denemesi):** "sol · sağ + üst": 3 · 4 + 2 = 14 ✓, fakat 2. üçgende 1 · 5 + 3 = 8 ≠ 18 ✗. Bu kural elenir.

**3. adım:** "üst · (sol + sağ)": 2 · (3 + 4) = 14 ✓; 3 · (1 + 5) = 18 ✓. Kural her iki şekilde tutar.

**4. adım:** 3. üçgende 4 · (2 + 6) = 32.

**Kontrol:** 12 seçeneği toplam, 48 seçeneği çarpım kuralının sonucudur; 16, yalnız ilk üçgende tutan "sol · sağ + üst" kuralından gelir; 14 ise ilk üçgenin iç sayısının tekrarıdır. Bu örnek, kuralı tek şekilde değil bütün şekillerde sınamanın neden gerekli olduğunu gösterir. **Doğru cevap: D.**
:::

## 4. Koşullu Yerleştirme, Sıralama ve En Az–En Çok Soruları

KPSS sayısal mantık gruplarının önemli bir bölümü, birkaç kişi ya da nesne hakkında verilen **sayısal koşullardan** tek bir düzen çıkarmaya dayanır: kimin kaç kitap okuduğu, hangi rafta kaç ürün olduğu, kimin kaçıncı sırada oturduğu gibi.

### 4.1. Çözüm tekniği

1. **Tablo kur:** Kişiler satırlara, olası değerler sütunlara yazılır.
2. **Kesin bilgiden başla:** "A, 3. sıradadır" gibi doğrudan bilgiler önce yerleştirilir.
3. **Seçenekleri sınırlayan koşulları değerlendir:** "Bir sayı diğerinin 2 katıdır" ya da "ikisinin farkı 3'tür" gibi koşullar az sayıda olası çift üretir; bu çiftler tek tek listelenir.
4. **Durumlara ayır:** Her olası çift için ayrı bir satır açılır; çelişki çıkan durum silinir.
5. **Soru köküne dön:** Tek durum kaldıysa her şey kesindir; birden çok durum kaldıysa sorunun "kesinlikle" mi yoksa "olabilir" mi dediğine bakılır.

### 4.2. "Kesinlikle doğru", "olabilir" ve "kesinlikle yanlış"

- **Kesinlikle doğru:** Geriye kalan **bütün** durumlarda doğru olan ifade.
- **Olabilir (doğru olabilir):** **En az bir** durumda doğru olan ifade.
- **Kesinlikle yanlış:** Hiçbir durumda doğru olmayan ifade.

Bu ayrımı gözden kaçırmak, yerleşimi doğru bulduğu hâlde soruyu yanlış cevaplamanın en yaygın nedenidir.

### 4.3. En az–en çok (güvercin yuvası) mantığı

"Kesinlikle", "garanti" ya da "en az kaç tane alınmalı ki" ifadeleri, **en kötü senaryonun** düşünülmesini ister. İlke şudur: n kutuya n + 1 nesne konursa en az bir kutuda 2 nesne bulunur. Genel hâliyle k sınıf varken her sınıftan en az m tane garanti etmek değil, **bir sınıftan m tane garanti etmek** için en kötü durumda her sınıftan (m − 1) tane alındığı varsayılır ve 1 eklenir: **k · (m − 1) + 1**.

Belirli **bir** renkten (ör. yalnız maviden) m tane garanti edilmek isteniyorsa, en kötü durumda önce **öteki renklerin tamamı**, sonra istenen renkten m tane çekilir.

:::dikkat Sık yapılan hata
"Kesinlikle 3 aynı renk" ile "kesinlikle 3 mavi" farklı sorulardır. Birincisinde her renkten 2'şer çekildiği düşünülür ve 1 eklenir; ikincisinde ise mavi dışındaki **bütün** toplar çekilmiş sayılır. Bir başka tuzak da sınıfta yeterli eleman olmamasıdır: 2 kırmızı topun bulunduğu bir torbada "her renkten 3 tane" en kötü durum hesabına kırmızıdan 2 tane girebilir, 3 değil. Kutu içindeki gerçek sayıları her zaman kontrol edin.
:::

:::ornek Örnek 7 — Koşullu yerleştirme
Ali, Berk, Can, Deniz ve Ece'nin her biri 1, 2, 3, 4 ve 5 sayılarından farklı birine eşit sayıda kitap okumuştur. Şunlar bilinmektedir:
- Ali'nin okuduğu kitap sayısı, Can'ınkinin 2 katıdır.
- Ece, Deniz'den 2 kitap fazla okumuştur.
- Deniz, Berk'ten daha fazla kitap okumuştur.

Buna göre Berk kaç kitap okumuştur?

A) 1
B) 2
C) 3
D) 4
E) 5
---
**1. adım (olası çiftler):** Ali = 2 · Can için (Ali, Can) = (2, 1) ya da (4, 2). Ece = Deniz + 2 için (Ece, Deniz) = (3, 1), (4, 2) ya da (5, 3).

**2. adım — Durum I: Ali 2, Can 1.** (Ece, Deniz) = (3, 1) olamaz, çünkü 1 Can'ındır. (4, 2) olamaz, çünkü 2 Ali'nindir. (5, 3) seçilirse Berk'e 4 kalır; fakat Deniz (3) Berk'ten (4) fazla olmalıdır ✗. Durum I tümüyle elenir.

**3. adım — Durum II: Ali 4, Can 2.** (3, 1) seçilirse Berk'e 5 kalır; Deniz (1) Berk'ten fazla değildir ✗. (4, 2) çakışır ✗. (5, 3) seçilirse Berk'e 1 kalır; Deniz (3) > Berk (1) ✓.

**4. adım:** Tek geçerli dağılım: Ali 4, Berk 1, Can 2, Deniz 3, Ece 5.

**Kontrol:** 4 = 2 · 2 ✓; 5 = 3 + 2 ✓; 3 > 1 ✓; sayılar farklı ✓. **Doğru cevap: A.**
:::

:::ornek Örnek 8 — En kötü durum
Bir torbada 5 kırmızı, 7 mavi ve 9 yeşil top vardır. Torbaya bakmadan en az kaç top çekilmelidir ki çekilen toplar arasında kesinlikle 4 mavi top bulunsun?

A) 4
B) 12
C) 16
D) 18
E) 19
---
**1. adım (en kötü senaryo):** Şans en kötü yönde işler: önce mavi olmayan bütün toplar çekilir. Bunlar 5 kırmızı + 9 yeşil = 14 toptur.

**2. adım:** Torbada artık yalnız mavi toplar kalmıştır; 4 mavi için 4 top daha çekilir.

**3. adım:** 14 + 4 = 18.

**Kontrol:** 17 top çekilirse 14 kırmızı-yeşil ve 3 mavi gelmiş olabilir; 4 mavi garanti değildir. 18 topla garanti sağlanır. 4 seçeneği en iyi senaryodur; 16 yalnız yeşilleri hesaba katar ve hatalıdır. **Doğru cevap: D.**
:::

## 5. Tablo Okuma ve Yorumlama

Tablo, verilerin satır ve sütunlara düzenlendiği en temel gösterim biçimidir. Tablo sorularında asıl zorluk hesap değil, **doğru hücreyi seçmek** ve sorunun neyi istediğini doğru anlamaktır.

### 5.1. Tabloyu okumadan önce

- **Başlığı ve birimi okuyun:** Değerler "kişi" mi, "bin kişi" mi, "ton" mu, "yüzde" mi? Birim "bin TL" ise 45 değeri 45.000 TL'dir.
- **Satır ve sütun neyi temsil ediyor?** Satırlar aylar, sütunlar ürünler olabilir; ya da tersi.
- **Toplam satırı/sütunu var mı?** Eksik hücreler çoğunlukla toplamlardan bulunur.

### 5.2. Tabloyla yapılan temel hesaplar

- **Eksik hücre:** Satır ya da sütun toplamından bilinen hücreler çıkarılır.
- **Pay (oran):** Bir hücrenin toplam içindeki payı = hücre değeri / toplam. Yüzde olarak isteniyorsa 100 ile çarpılır.
- **Değişim miktarı:** yeni − eski.
- **Değişim oranı (yüzdesi):** (yeni − eski) / eski · 100. Payda her zaman **eski (başlangıç) değerdir**.
- **Karşılaştırma:** "En çok artış" sorusunda miktar mı yoksa oran mı istendiğine bakılır; bu iki sorunun cevabı çoğu zaman farklıdır.

### 5.3. Çapraz tablo (iki yönlü tablo)

İki özelliğin birlikte sınıflandırıldığı tablolardır: örneğin bir okuldaki öğrencilerin cinsiyete ve tercih ettikleri spora göre dağılımı. Bu tablolarda "kızların yüzde kaçı voleybol seçmiştir" sorusu ile "voleybol seçenlerin yüzde kaçı kızdır" sorusu **farklı paydalar** kullanır. Birincisinde payda kızların toplamı, ikincisinde voleybol seçenlerin toplamıdır.

:::ornek Örnek 9 — Tabloda pay karşılaştırma
Bir kırtasiyenin dört aylık defter ve kalem satış adetleri aşağıdaki tabloda verilmiştir.

| Ay | Defter | Kalem |
|---|---|---|
| Ocak | 120 | 200 |
| Şubat | 150 | 180 |
| Mart | 90 | 240 |
| Nisan | 140 | 260 |

Buna göre hangi ayda satılan defter sayısının o ay satılan toplam ürün sayısına oranı en büyüktür?

A) Ocak
B) Şubat
C) Mart
D) Nisan
E) Ocak ve Nisan'da eşit ve en büyüktür
---
**1. adım (her ayın toplamı):** Ocak 320, Şubat 330, Mart 330, Nisan 400.

**2. adım (oranlar):** Ocak 120/320 = 0,375; Şubat 150/330 ≈ 0,455; Mart 90/330 ≈ 0,273; Nisan 140/400 = 0,35.

**3. adım:** En büyük oran Şubat'tadır.

**Kontrol:** En çok defterin satıldığı ay da Şubat'tır, ancak bu her zaman böyle olmak zorunda değildir: Nisan'da 140 defter satılmasına rağmen toplam büyük olduğu için oran düşüktür. Oranı miktarla karıştırmamak gerekir. Ocak ve Nisan oranları eşit değildir (0,375 ≠ 0,35). **Doğru cevap: B.**
:::

## 6. Grafik Türleri ve Yorumlama

Grafik, sayısal verinin görsel hâlidir. Her grafik türü belli bir amaca uygundur ve her türün kendine özgü okuma tuzakları vardır.

### 6.1. Sütun (çubuk) grafiği

Kategoriler yatay eksende, değerler dikey eksende gösterilir; her kategori için yüksekliği değere eşit bir sütun çizilir. **Kategoriler arası karşılaştırma** için idealdir.

- **Eksen ölçeğine bakın:** Dikey eksen 0'dan değil de örneğin 50'den başlıyorsa sütun boyları arasındaki görsel fark, gerçek farkı abartır. Değeri her zaman eksen üzerindeki sayıdan okuyun.
- **Çoklu (gruplanmış) sütun grafiği:** Her kategoride iki ya da daha fazla sütun yan yana durur (ör. her yıl için kadın ve erkek sayısı). Açıklama kutusundan (lejant) hangi sütunun neyi gösterdiği okunmalıdır.
- **Yığılmış sütun grafiği:** Bir sütun, üst üste konmuş parçalardan oluşur. Bir parçanın değeri, **üst sınırı ile alt sınırı arasındaki fark** kadardır; parçanın üst ucundaki eksen değeri değildir.

### 6.2. Çizgi grafiği

Genellikle zaman içindeki değişimi gösterir; noktalar bir çizgiyle birleştirilir. **Eğilim (artış-azalış)** okumaya uygundur.

- Çizginin dikliği **miktar değişimini** gösterir. Aynı miktar artış, küçük bir başlangıç değerinde büyük oransal artış anlamına gelir.
- İki ya da daha fazla çizgi aynı grafikteyse çizgilerin **kesiştiği** yer, iki değerin eşit olduğu andır.
- Çizginin yatay olduğu aralık, değişim olmadığını gösterir; aşağı inen çizgi azalıştır ama değerin hâlâ pozitif olduğunu unutmayın.

### 6.3. Daire (pasta) grafiği

Bir bütünün parçalara dağılımını gösterir. Dairenin tamamı **360°** ya da **%100** demektir.

- **Dilim açısı = (parça / toplam) · 360°**
- **Parça = toplam · (dilim açısı / 360°)**
- %1, 3,6°'ye karşılık gelir; 90° bütünün dörtte biri, 120° üçte biri, 60° altıda biri, 30° on ikide biridir.

Daire grafiğinde **toplam bilinmiyorsa** yalnız oranlar karşılaştırılabilir. İki farklı daire grafiğindeki dilimler doğrudan karşılaştırılamaz: A okulundaki 90°'lik dilim ile B okulundaki 90°'lik dilim, okulların mevcutları farklıysa farklı sayıda kişiyi gösterir.

### 6.4. Resimli grafik (piktogram) ve histogram

**Resimli grafikte** her simge belirli bir sayıyı temsil eder (ör. bir kitap simgesi 20 kitap). Yarım simge, o sayının yarısıdır. Önce açıklamadaki simge değerini okuyun.

**Histogramda** veriler aralıklara (sınıflara) ayrılır ve her aralıktaki eleman sayısı (frekans) bitişik sütunlarla gösterilir. Örneğin "40–49 puan alan öğrenci sayısı" bir sütunla verilir. Histogramdan bireysel değerler değil, yalnız aralık bilgisi okunabilir.

### 6.5. Grafik yorumlamada gereken istatistik kavramları

- **Aritmetik ortalama:** Değerler toplamı / değer sayısı. Frekans tablosunda her değer kendi frekansıyla çarpılıp toplanır, toplam frekansa bölünür.
- **Ortanca (medyan):** Değerler küçükten büyüğe sıralandığında ortadaki değer. Değer sayısı çiftse ortadaki iki değerin ortalamasıdır. n değer için ortanca (n + 1)/2. sıradadır.
- **Tepe değer (mod):** En çok tekrar eden değer. Birden fazla olabilir ya da hiç olmayabilir.
- **Açıklık (ranj):** En büyük değer − en küçük değer.

Uç değerler ortalamayı çok, ortancayı az etkiler. Bu nedenle "gelir" gibi uç değer içeren verilerde ortanca daha temsilî kabul edilir.

:::dikkat Sık yapılan hata
"En fazla artış" sorusunda **miktar** ile **oran** karıştırılır. 40'tan 50'ye çıkış 10 birimlik, %25'lik bir artıştır; 60'tan 75'e çıkış 15 birimlik ama yine %25'lik bir artıştır. Soru "kaç birim" diyorsa farka, "yüzde kaç" ya da "en hızlı oranla" diyorsa (fark / eski değer) oranına bakılır. Ayrıca "yüzde puan" ile "yüzde" de farklıdır: payın %20'den %25'e çıkması 5 yüzde puanlık, fakat %25'lik bir artıştır.
:::

:::ornek Örnek 10 — Daire grafiği
Bir okuldaki 720 öğrencinin en sevdiği spor dalı daire grafiğiyle gösterilmiştir. Grafikte futbol dilimi 120°, basketbol dilimi 90°, yüzme dilimi 60°, diğer sporlar dilimi 30°'dir; kalan dilim voleybola aittir. Her öğrenci yalnız bir dal seçmiştir. Buna göre basketbolu seçen öğrenci sayısı, voleybolu seçen öğrenci sayısından kaç fazladır?

A) 30
B) 40
C) 60
D) 90
E) 120
---
**1. adım (eksik dilim):** 360° − (120° + 90° + 60° + 30°) = 360° − 300° = 60°. Voleybol dilimi 60°'dir.

**2. adım (açı farkı):** 90° − 60° = 30°.

**3. adım (kişiye çevirme):** 1° = 720 / 360 = 2 öğrenci. 30° = 60 öğrenci.

**Kontrol:** Basketbol 180, voleybol 120 öğrencidir; fark 60'tır. 30 seçeneği açı farkını kişi sayısı sanır; 120 seçeneği voleybolun kendi sayısıdır. **Doğru cevap: C.**
:::

:::ornek Örnek 11 — Çizgi grafiği: miktar ve oran
Bir fabrikanın 2019–2023 yıllarındaki üretimi bir çizgi grafiğiyle verilmiştir. Grafiğe göre üretim (bin adet) 2019'da 40, 2020'de 50, 2021'de 45, 2022'de 60 ve 2023'te 75'tir. Buna göre üretimin bir önceki yıla göre **yüzde olarak** en çok arttığı yıl hangisidir?

A) 2020
B) 2021
C) 2022
D) 2023
E) 2020 ve 2023
---
**1. adım (değişim oranları):**
- 2020: (50 − 40)/40 = %25
- 2021: (45 − 50)/50 = −%10 (azalış)
- 2022: (60 − 45)/45 ≈ %33,3
- 2023: (75 − 60)/60 = %25

**2. adım:** En büyük oransal artış 2022'dedir.

**Kontrol:** 2022 ve 2023'te miktar artışı aynıdır (15 bin), ama 2022'deki başlangıç değeri daha küçük olduğu için oran daha büyüktür. 2020 ve 2023'teki artış oranları eşittir (%25) fakat en büyük değildir. 2021'de üretim azalmıştır. **Doğru cevap: C.**
:::

:::ornek Örnek 12 — Frekans tablosunda ortalama ve ortanca
Bir sınıftaki 20 öğrencinin sınav puanlarının dağılımı şöyledir: 4 öğrenci 50, 6 öğrenci 60, 7 öğrenci 70, 3 öğrenci 90 puan almıştır. Buna göre puanların aritmetik ortalaması ile ortancası arasındaki fark kaçtır?

A) 0
B) 1
C) 2
D) 4
E) 5
---
**1. adım (toplam puan):** 4 · 50 + 6 · 60 + 7 · 70 + 3 · 90 = 200 + 360 + 490 + 270 = 1.320.

**2. adım (ortalama):** 1.320 / 20 = 66.

**3. adım (ortanca):** 20 değer olduğundan ortanca 10. ve 11. değerin ortalamasıdır. Sıralı listede 1–4. değerler 50, 5–10. değerler 60, 11–17. değerler 70'tir. 10. değer 60, 11. değer 70; ortanca (60 + 70)/2 = 65.

**4. adım:** 66 − 65 = 1.

**Kontrol:** Ortancayı yalnız 10. değer (60) sananlar 6, frekansları unutup (50 + 60 + 70 + 90)/4 = 67,5'i ortalama sananlar başka sonuçlara ulaşır. **Doğru cevap: B.**
:::

## 7. Özet Tablo

| Konu | Temel kural |
|---|---|
| Aritmetik dizi | aₙ = a₁ + (n − 1)d |
| Terim sayısı | (son − ilk)/d + 1 |
| Aritmetik toplam | (ilk + son) · n / 2 |
| Geometrik dizi | aₙ = a₁ · rⁿ⁻¹ |
| İkinci fark sabit | Kural n²'lidir |
| İç içe dizi | Tek ve çift sıraları ayır |
| Döngüsel dizi | n'yi periyoda böl, kalana bak (kalan 0 → son terim) |
| Yan yana kareler | 3n + 1 çöp |
| Üçgensel sayı | n(n + 1)/2 |
| n × n ızgara çöpü | 2n(n + 1) |
| Şekil-sayı kuralı | Tüm şekillerde sına |
| Belirli renkten m tane garanti | Öteki renklerin tamamı + m |
| Herhangi bir renkten m tane garanti | k · (m − 1) + 1 |
| Değişim oranı | (yeni − eski)/eski |
| Daire grafiği | Parça = toplam · açı / 360° |
| Yığılmış sütun | Parça = üst sınır − alt sınır |
| Ortanca | Sıralı verinin ortası |
| Açıklık | En büyük − en küçük |

:::akilda Akılda kalsın
**Diziyi farkla, şekli tabloyla, koşulu durumla, grafiği sayıyla çöz.** Fark sabitse aritmetik, oran sabitse geometrik, ikinci fark sabitse n²'li kural vardır. Atlamalı bakmayı ve döngüde kalanı unutma. Kuralı **bütün** terimlerde sına. "Kesinlikle" gördüğünde en kötü senaryoyu düşün. Grafikte değeri sütunun boyundan değil **eksenden** oku; oran sorularında payda **eski değerdir**; daire grafiğinde 360° = bütün.
:::

## 8. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### En sık karşılaşılan soru tipleri

1. **Sıradaki terimi bulma:** Farka, ikinci farka, orana, kare-küpe ve tek-çift sıralara sırasıyla bakın. Bu sıralama, soruların büyük bölümünü bir dakikanın altında çözer.
2. **n. terim ve terim sayısı:** Aritmetik dizide formül kullanın; "kaç tane" sorusunda "+ 1"i unutmayın.
3. **Döngüsel dizi ve takvim:** Periyodu bulun, kalanı hesaplayın. Kalan 0 ise bloğun son terimini seçin.
4. **Şekil örüntüsü:** İlk üç adımı tabloya dökün; kuralı bulup 4. adımda sınayın, sonra istenen adıma uygulayın.
5. **Şekil-sayı ilişkisi:** Toplam, çarpım, "iki sayının çarpımı ± üçüncü", "bir sayı · diğerlerinin toplamı" kalıplarını sırayla deneyin.
6. **Koşullu yerleştirme:** Olası çiftleri listeleyip durumlara ayırın; çelişen durumu silin.
7. **En az–en çok:** En kötü senaryoyu kurun.
8. **Tablo ve grafik grupları:** Aynı veriye bağlı 3–5 soru gelebilir. Veriyi bir kez sayıya dökmek, sonraki soruları hızlandırır.

### Zaman kazandıran stratejiler

- **Verinin kenarına yazın:** Grafikteki değerleri sütunların üstüne, daire grafiğindeki açıları kişi sayısına çevirerek not edin. Sonraki sorularda grafiğe yeniden bakmak zorunda kalmazsınız.
- **Seçeneklerden geriye çalışın:** Örüntü sorularında seçenekleri kurala koymak, kuralı kendiniz kurmaktan bazen daha hızlıdır.
- **Yaklaşık hesap:** "Hangisi en büyük" türü oran karşılaştırmalarında tam bölme yapmak gerekmez; kesirleri yaklaşık ondalık değerlere çevirmek ya da çapraz çarpmak yeterlidir.
- **Soru kökündeki olumsuzluğa dikkat:** "Hangisi söylenemez", "hangisi yanlıştır" ifadeleri altı çizilerek okunmalıdır.

:::bilgi Biliyor muydunuz?
Grafik okuma becerisi yalnız sınavlar için değil, haber ve raporlardaki verileri eleştirel değerlendirmek için de önemlidir. Dikey ekseni sıfırdan başlatılmamış bir sütun grafiği, küçük farkları çok büyük gösterebilir. İstatistik eğitiminde bu durum, verinin yanlış izlenim yaratacak biçimde sunulmasının en bilinen örneklerinden biri olarak anlatılır.
:::

### Çalışma önerisi

- Kare (1–20), küp (1–10) ve 2'nin kuvvetleri (2¹⁰'a kadar) tablolarını ezberleyin; örüntüleri tanımanın en hızlı yolu budur.
- Her gün kısa bir grafik-tablo seti çözün ve her soruda "miktar mı, oran mı?" sorusunu kendinize sorun.
- Bu konuyu "Oran-orantı ve yüzde" ve "Problemler" konularıyla birlikte tekrar edin; tablo-grafik sorularındaki hesapların neredeyse tamamı yüzde ve oran bilgisine dayanır.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Ortaöğretim Matematik Dersi Öğretim Programı'nın diziler, veri ve istatistik (merkezî eğilim ve yayılım ölçüleri, grafik türleri) kazanımları ile ÖSYM'nin KPSS Genel Yetenek sayısal bölümü ve TYT Temel Matematik kapsamındaki sayısal mantık, tablo ve grafik yorumlama soru türleri esas alınarak yerleşik matematik bilgisi doğrultusunda özgün olarak hazırlanmıştır. Sınavlardaki soru sayıları yıldan yıla değişebildiğinden kesin sayı verilmemiştir. Örnek soruların tamamı özgündür ve sonuçları ayrıca hesaplanarak doğrulanmıştır.
:::
