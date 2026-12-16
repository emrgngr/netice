:::bilgi Bu konuda neler öğreneceksiniz?
- Dönüşüm, görüntü ve eşlik kavramlarını
- Nokta, doğru parçası ve çokgenlerin ötelenmesini; koordinat düzleminde öteleme kuralını
- x ve y eksenlerine göre yansımayı ve koordinat kurallarını
- Eksenlere paralel doğrulara (x = a, y = b) göre yansımayı ve yansıma eksenini bulmayı
- Ardışık öteleme ve yansımaları; sıranın sonuca etkisini; görüntüden başlangıca geri gitmeyi
- Doğrusal simetriyi ve çokgenlerin simetri eksenlerini
- Öteleme ve yansıma ile oluşan örüntü ve süslemeleri
- LGS'deki kareli zemin, robot, oyun ve tablo bağlamlı dönüşüm sorularını çözme stratejilerini
:::

## 1. Dönüşüm ve Görüntü

Bir şeklin her noktasını kurallı biçimde yeni bir noktaya taşıyan işleme **dönüşüm** denir. Dönüşümden önceki şekle **ilk şekil** (ya da kısaca şekil), dönüşümden sonra elde edilen şekle **görüntü** denir. A noktasının görüntüsü genellikle A' (A üssü) diye gösterilir; ikinci bir dönüşümden sonra A'' yazılır.

8. sınıf programında iki temel dönüşüm vardır: **öteleme** ve **yansıma**. İkisinin ortak bir özelliği vardır: şeklin kenar uzunluklarını ve açılarını değiştirmezler. Bu yüzden öteleme ya da yansıma ile elde edilen görüntü, ilk şekle **eştir**. Alan ve çevre de değişmez. Bu nedenle bu dönüşümlere **eşlik dönüşümleri** (ya da izometri) denir.

Büyütme ve küçültme ise uzunlukları değiştirir; bunlar eşliği bozar, yalnız benzerliği korur. Dönme (bir nokta etrafında çevirme) de bir eşlik dönüşümüdür, ancak 8. sınıf programında koordinat düzleminde ayrıca işlenmez; bu anlatımda yalnız iki yansımanın bileşimi olarak kısaca değinilecektir.

### Koordinat düzlemini hatırlayalım

Koordinat düzlemi yatay x ekseni ve dikey y ekseniyle dört bölgeye ayrılır. Bir noktanın koordinatları (x, y) biçiminde yazılır; x'e **apsis**, y'ye **ordinat** denir.

| Bölge | Apsis | Ordinat |
|---|---|---|
| 1. bölge (sağ üst) | + | + |
| 2. bölge (sol üst) | − | + |
| 3. bölge (sol alt) | − | − |
| 4. bölge (sağ alt) | + | − |

Eksenler üzerindeki noktalar hiçbir bölgeye ait değildir: x ekseni üzerindeki noktaların ordinatı 0, y ekseni üzerindekilerin apsisi 0'dır.

**Sınav ipucu:** Dönüşüm sorularında cevabı bulduktan sonra noktanın hangi bölgeye geçmesi gerektiğini düşünün. Örneğin 1. bölgedeki bir nokta y eksenine göre yansıtılınca mutlaka 2. bölgeye geçer; seçenekteki nokta başka bölgedeyse işaret hatası yapmışsınızdır.

## 2. Öteleme

**Öteleme**, bir şeklin bütün noktalarının aynı yönde ve aynı miktarda kaydırılmasıdır. Ötelenen şekil dönmez, ters çevrilmez, büyümez ya da küçülmez; yalnız yer değiştirir.

### Koordinat kuralı

Koordinat düzleminde öteleme şu kuralla yapılır:

- **a birim sağa:** apsise a eklenir → (x + a, y)
- **a birim sola:** apsisten a çıkarılır → (x − a, y)
- **b birim yukarı:** ordinata b eklenir → (x, y + b)
- **b birim aşağı:** ordinattan b çıkarılır → (x, y − b)

Örneğin A(2, −1) noktası 3 birim sola ve 4 birim yukarı ötelenirse A'(2 − 3, −1 + 4) = A'(−1, 3) olur.

Bir öteleme bazen kural biçiminde verilir: "(x, y) → (x + 5, y − 2)" ifadesi 5 birim sağa ve 2 birim aşağı ötelemedir.

### Doğru parçası ve çokgenin ötelenmesi

Bir doğru parçasını ya da çokgeni ötelemek için **her köşeyi** aynı kuralla taşırız, sonra görüntü köşelerini aynı sırayla birleştiririz. Ötelemede:

- Kenar uzunlukları, açılar, alan ve çevre korunur.
- Her kenar, görüntüsüne paraleldir (ya da aynı doğru üzerindedir).
- Köşelerin dolanma yönü korunur: ABC saat yönünde sıralanıyorsa A'B'C' de saat yönünde sıralanır.

### Öteleme miktarını bulma

Bir nokta ve görüntüsü verilmişse öteleme miktarı koordinat farklarından bulunur: A(1, 4) → A'(6, 2) ise yatayda 6 − 1 = 5 (sağa 5), dikeyde 2 − 4 = −2 (aşağı 2). Aynı öteleme şeklin bütün noktalarına uygulanır.

:::ornek Örnek 1 — Öteleme miktarını bulup uygulama
Köşeleri K(−2, 1), L(1, 1) ve M(1, 4) olan KLM üçgeni bir ötelemeyle taşındığında K noktasının görüntüsü K'(3, −2) oluyor. Bu ötelemede M noktasının görüntüsü olan M' noktası hangisidir?

A) (6, 1)
B) (−4, 7)
C) (6, 7)
D) (4, 1)
E) (5, −3)
---
**1. adım (öteleme miktarı):** Yatay: 3 − (−2) = 5 → 5 birim sağa. Dikey: −2 − 1 = −3 → 3 birim aşağı.

**2. adım (M'ye uygula):** M'(1 + 5, 4 − 3) = (6, 1).

**Kontrol:** Üçgende M, K'nin 3 birim sağında ve 3 birim yukarısındadır. Görüntüde de M', K'(3, −2)'nin 3 birim sağında ve 3 birim yukarısında olmalıdır: (6, 1) ✓.

**Çeldiriciler:** (−4, 7) ötelemeyi ters yönde uygulamaktır. (6, 7) dikey hareketi yukarı sanmaktır. (5, −3) ise öteleme miktarını görüntü noktası sanmaktır. **Doğru cevap: A.**
:::

:::ornek Örnek 2 — Geriye doğru çalışma
Bir kelebek figürü kareli bir zeminde önce 4 birim sola, sonra 6 birim yukarı, en son 1 birim sağa öteleniyor. Figürün kanat ucu son durumda (−2, 5) noktasında olduğuna göre başlangıçta hangi noktadaydı?

A) (−5, 11)
B) (1, −1)
C) (−1, −1)
D) (1, 11)
E) (−5, −1)
---
**1. adım (toplam öteleme):** Yatay: −4 + 1 = −3 (3 birim sola). Dikey: +6 (6 birim yukarı).

**2. adım (geri git):** Başlangıca dönmek için ters öteleme uygulanır: 3 birim sağa, 6 birim aşağı. (−2 + 3, 5 − 6) = (1, −1).

**Kontrol:** (1, −1) → 4 sola (−3, −1) → 6 yukarı (−3, 5) → 1 sağa (−2, 5) ✓.

**Çeldirici:** (−5, 11) ötelemeyi son konuma bir kez daha uygulamaktır. Geriye doğru çalışırken her işlemin tersini almak gerekir. **Doğru cevap: B.**
:::

:::dikkat Sık yapılan hata: Kuraldaki işareti yön sanmak
"(x, y) → (x − 3, y + 2)" kuralında "x − 3" ifadesini görüp "3 birim sağa" demek yaygın bir hatadır. Apsisten çıkarmak noktayı **sola**, apsise eklemek **sağa** taşır. Emin olamadığınızda kuralı bir sayı üzerinde deneyin: (5, 0) noktası (2, 0)'a gidiyorsa hareket sola doğrudur.
:::

**Sınav ipucu:** Öteleme sorularında yatay ve dikey hareketi ayrı ayrı düşünün; birini apsise, diğerini ordinata uygulayın. Birden fazla öteleme art arda veriliyorsa yatay ve dikey miktarları ayrı ayrı toplayıp tek bir ötelemeye çevirmek zaman kazandırır.

## 3. Eksenlere Göre Yansıma

**Yansıma**, bir şeklin bir doğruya göre ayna görüntüsünün alınmasıdır. Bu doğruya **yansıma ekseni** (ya da simetri doğrusu) denir. Yansımada her nokta, eksene dik bir doğrultuda eksenin öbür yanına geçer ve eksene olan uzaklığı değişmez.

### x eksenine göre yansıma

x ekseni bir ayna gibi düşünülürse nokta yukarı-aşağı yer değiştirir. Apsis aynı kalır, ordinat işaret değiştirir:

**(x, y) → (x, −y)**

Örnekler: (3, 5) → (3, −5); (−2, −4) → (−2, 4); (6, 0) → (6, 0).

### y eksenine göre yansıma

y ekseni ayna olursa nokta sağ-sol yer değiştirir. Ordinat aynı kalır, apsis işaret değiştirir:

**(x, y) → (−x, y)**

Örnekler: (3, 5) → (−3, 5); (−2, −4) → (2, −4); (0, 7) → (0, 7).

### Yansımanın özellikleri

- Görüntü ilk şekle **eştir**: uzunluklar, açılar, alan ve çevre korunur.
- Eksen üzerindeki noktalar **yer değiştirmez**; kendi görüntüleridir.
- Nokta ile görüntüsünü birleştiren doğru parçası eksene **diktir** ve eksen bu parçayı **ortadan ikiye böler**.
- Yansıma şeklin yönünü **ters çevirir**: köşeler saat yönünde sıralanıyorsa görüntüde saat yönünün tersine sıralanır. Sağ elinizin aynadaki görüntüsünün sol el gibi görünmesinin nedeni budur.

:::ornek Örnek 3 — Eksene göre yansıma ve bölge
Köşeleri A(2, 1), B(5, 1) ve C(5, 4) olan ABC üçgeni y eksenine göre yansıtılarak A'B'C' üçgeni elde ediliyor. Aşağıdaki ifadelerden hangisi yanlıştır?

A) A'B'C' üçgeni 2. bölgededir.
B) C' noktasının koordinatları (−5, 4)'tür.
C) A'B'C' üçgeninin alanı 4,5 birimkaredir.
D) |B'C'| = 3 birimdir.
E) A'B'C' üçgeninin köşeleri, ABC ile aynı dolanma yönünde sıralanır.
---
**Görüntü:** A'(−2, 1), B'(−5, 1), C'(−5, 4). Bütün apsisler negatif, ordinatlar pozitif: 2. bölge ✓ (A doğru).

**B:** C'(−5, 4) ✓.

**C:** ABC'nin dik kenarları |AB| = 3 ve |BC| = 3; alan 3 · 3 / 2 = 4,5. Yansıma alanı korur ✓.

**D:** |B'C'| = 4 − 1 = 3 ✓.

**E:** Yansıma dolanma yönünü **tersine çevirir**; bu ifade yanlıştır.

**Doğru cevap: E.** Olumsuz köklü sorularda her seçeneği tek tek doğrulamak gerekir.
:::

:::ornek Örnek 4 — Tablodan dönüşümü belirleme
Bir dönüşümde bazı noktalar ve görüntüleri aşağıdaki tabloda verilmiştir.

| Nokta | Görüntü |
|---|---|
| (4, 2) | (−4, 2) |
| (−1, −3) | (1, −3) |
| (0, 6) | (0, 6) |

Bu dönüşüm aşağıdakilerden hangisidir?

A) x eksenine göre yansıma
B) y eksenine göre yansıma
C) 8 birim sola öteleme
D) Önce x, sonra y eksenine göre yansıma
E) x = 2 doğrusuna göre yansıma
---
Üç satırda da ordinat değişmemiş, apsis işaret değiştirmiştir: (x, y) → (−x, y). Bu kural y eksenine göre yansımadır. (0, 6) noktasının yerinde kalması da bunu doğrular; çünkü bu nokta y ekseni üzerindedir.

**Çeldiriciler:** 8 birim sola öteleme ilk satıra uyar ama ikinci satırda (−1, −3) noktasını (−9, −3)'e götürürdü. x = 2 doğrusuna göre yansıma (0, 6)'yı (4, 6)'ya taşırdı. Tablodaki bir satıra uyan seçenek, diğer satırlarla mutlaka kontrol edilmelidir. **Doğru cevap: B.**
:::

**Sınav ipucu:** Hangi koordinatın değişeceğini karıştırıyorsanız şunu düşünün: x eksenine göre yansımada nokta x ekseninin üstünden altına geçer; yükseklik (y) değişir, yatay konum (x) aynı kalır. y eksenine göre yansımada tersi olur.

## 4. Eksenlere Paralel Doğrulara Göre Yansıma

Yansıma ekseni her zaman koordinat eksenlerinden biri olmak zorunda değildir. Kareli zeminde çizilen dikey ya da yatay bir doğruya göre de yansıma yapılabilir.

### Dikey doğruya göre: x = a

x = a doğrusu, apsisi a olan bütün noktalardan geçen dikey doğrudur. Bu doğruya göre yansımada ordinat değişmez. Nokta doğrunun öbür yanına, doğruya aynı uzaklıkta geçer:

**(x, y) → (2a − x, y)**

Formülü ezberlemek zorunda değilsiniz; uzaklık yöntemiyle de bulunur. Örneğin (7, 2) noktasını x = 3 doğrusuna göre yansıtalım: noktanın doğruya uzaklığı 7 − 3 = 4 birimdir. Görüntü doğrunun 4 birim solunda olur: x = 3 − 4 = −1. Görüntü (−1, 2). Formülle kontrol: 2 · 3 − 7 = −1 ✓.

### Yatay doğruya göre: y = b

y = b doğrusu yatay bir doğrudur. Bu doğruya göre yansımada apsis değişmez:

**(x, y) → (x, 2b − y)**

Örneğin (1, 6) noktasını y = 2 doğrusuna göre yansıtalım: uzaklık 6 − 2 = 4; görüntü doğrunun 4 birim altında, y = −2. Görüntü (1, −2).

### Yansıma eksenini bulma

Bir nokta ve yansıması verilmişse eksen, bu iki noktayı birleştiren doğru parçasının **orta noktasından geçen dik doğrudur**.

- Ordinatlar aynıysa (nokta ile görüntü yatay hizada) eksen dikeydir: x = (x₁ + x₂) / 2.
- Apsisler aynıysa (dikey hizada) eksen yataydır: y = (y₁ + y₂) / 2.

:::ornek Örnek 5 — x = a doğrusuna göre yansıma
Kareli zeminde x = −1 doğrusu boyunca bir ayna durmaktadır. Bir oyuncak araba P(3, 2) noktasındadır. Arabanın aynadaki görüntüsünün koordinatları nedir?

A) (−3, 2)
B) (−5, 2)
C) (−4, 2)
D) (3, −4)
E) (1, 2)
---
**1. adım (uzaklık):** P'nin x = −1 doğrusuna uzaklığı 3 − (−1) = 4 birimdir.

**2. adım (öbür yan):** Görüntü doğrunun 4 birim solundadır: x = −1 − 4 = −5. Ordinat değişmez: P'(−5, 2).

**Formülle kontrol:** 2a − x = 2 · (−1) − 3 = −5 ✓.

**Çeldiriciler:** (−3, 2) y eksenine göre yansımadır (ekseni x = 0 sanmak). (−4, 2) uzaklığı doğru bulup doğrunun yerinden değil orijinden saymaktır. **Doğru cevap: B.**
:::

:::ornek Örnek 6 — Ekseni bulma
Bir park planında çeşme F(−4, 3) noktasında, çeşmenin bir doğruya göre simetriği olan ikinci çeşme ise F'(−4, −7) noktasındadır. Parkın simetri doğrusu üzerinde bulunan bir bank aşağıdaki noktalardan hangisinde olabilir?

A) (−4, 0)
B) (0, −4)
C) (6, −2)
D) (−2, 5)
E) (3, −5)
---
**1. adım:** F ve F''nün apsisleri aynıdır; iki çeşme dikey hizadadır. Simetri doğrusu yataydır.

**2. adım (orta nokta):** y = (3 + (−7)) / 2 = −4 / 2 = −2. Simetri doğrusu y = −2'dir.

**3. adım:** Bu doğru üzerindeki noktaların ordinatı −2'dir. Seçeneklerde ordinatı −2 olan tek nokta (6, −2)'dir.

**Çeldirici:** (−4, 0) ya da (0, −4) noktaları, eksenin y = −4 veya x = −4 olduğunu sanmaktan doğar. **Doğru cevap: C.**
:::

**Sınav ipucu:** x = a ve y = b doğrularıyla çalışırken önce doğrunun dikey mi yatay mı olduğunu belirleyin. Dikey doğruya göre yansımada yalnız x, yatay doğruya göre yansımada yalnız y değişir.

## 5. Ardışık Dönüşümler

Bir şekle birden fazla dönüşüm art arda uygulanabilir. Bu durumda dönüşümler **verilen sırayla** uygulanır; her adımın sonucu bir sonraki adımın başlangıcıdır. A noktasının birinci dönüşümden sonraki görüntüsü A', ikinciden sonraki A'' olarak yazılır.

### Sıra önemli mi?

Bazı durumlarda sıra sonucu değiştirir, bazılarında değiştirmez:

- **İki öteleme:** Sıra önemsizdir; etkiler toplanır.
- **İki eksen yansıması (x ve y eksenleri):** Sıra önemsizdir; sonuç (−x, −y) olur.
- **Yatay öteleme + x eksenine göre yansıma:** Sıra önemsizdir; çünkü öteleme yalnız x'i, yansıma yalnız y'yi etkiler.
- **Yatay öteleme + y eksenine göre yansıma:** Sıra **önemlidir**.
- **Dikey öteleme + x eksenine göre yansıma:** Sıra **önemlidir**.

Bir örnekle görelim: P(1, 2) noktası için

| Sıra | 1. adım | 2. adım |
|---|---|---|
| Önce 3 birim sağa, sonra y eksenine göre yansıma | (4, 2) | (−4, 2) |
| Önce y eksenine göre yansıma, sonra 3 birim sağa | (−1, 2) | (2, 2) |

İki sonuç farklıdır. Bu yüzden LGS'de "önce", "sonra" kelimelerinin altını çizmek iyi bir alışkanlıktır.

### İki yansımanın özel sonuçları

- **x eksenine, sonra y eksenine göre yansıma:** (x, y) → (x, −y) → (−x, −y). Sonuç, noktanın **orijine göre simetriğidir**. Bu, şeklin orijin etrafında yarım tur (180°) döndürülmesiyle aynı sonucu verir.
- **Paralel iki doğruya göre art arda yansıma:** Örneğin x = 1 ve x = 4 doğrularına göre art arda yansıma, doğrular arasındaki uzaklığın (3) iki katı kadar, yani 6 birimlik bir ötelemeye denktir. Şekil, iki yansımadan sonra yeniden "düz" hâline döner.

:::ornek Örnek 7 — Ardışık dönüşüm
Köşeleri A(−3, 1), B(−1, 1) ve C(−1, 4) olan ABC üçgeni önce x eksenine göre yansıtılıyor, sonra elde edilen üçgen 5 birim sağa öteleniyor. Son üçgen A''B''C'' için aşağıdakilerden hangisi doğrudur?

A) C'' noktası (4, 4)'tür.
B) A''B''C'' üçgeni 4. bölgededir.
C) A''B''C'' üçgeninin alanı ABC'nin alanının 2 katıdır.
D) B'' noktası (−6, −1)'dir.
E) A'' noktası (−2, 1)'dir.
---
**1. adım (x eksenine göre):** A'(−3, −1), B'(−1, −1), C'(−1, −4).

**2. adım (5 birim sağa):** A''(2, −1), B''(4, −1), C''(4, −4).

**Kontrol:** Bütün apsisler pozitif, ordinatlar negatif: üçgen 4. bölgededir ✓.

**Çeldiriciler:** C''(4, 4) yansımayı atlamaktır. Alan dönüşümlerde değişmez, 2 kat olamaz. B''(−6, −1) sola ötelemektir. A''(−2, 1) yansımayı atlayıp yanlış yöne ötelemektir. **Doğru cevap: B.**
:::

:::ornek Örnek 8 — Sıranın etkisi (öncüllü)
T(−2, 3) noktasına aşağıdaki işlemler ayrı ayrı uygulanıyor:

I. Önce y eksenine göre yansıma, sonra 4 birim sola öteleme
II. Önce 4 birim sola öteleme, sonra y eksenine göre yansıma
III. Önce x eksenine göre yansıma, sonra y eksenine göre yansıma

Hangilerinin sonucunda T noktasının son görüntüsü y ekseninin sağında kalır?

A) Yalnız I
B) Yalnız II
C) I ve III
D) II ve III
E) I, II ve III
---
**I:** (2, 3) → (−2, 3): y ekseninin solunda ✗.

**II:** (−6, 3) → (6, 3): sağında ✓.

**III:** (−2, −3) → (2, −3): sağında ✓.

**Yorum:** I ile II aynı iki dönüşümü farklı sırayla içerir ve farklı sonuçlar verir. **Doğru cevap: D.**
:::

:::ornek Örnek 9 — Paralel iki doğruya göre yansıma
Bir oyun ekranında x = 2 ve x = 7 doğruları boyunca iki ayna vardır. Ekrandaki Q(0, 5) noktasında bulunan bir figür önce x = 2'deki aynaya, sonra elde edilen görüntü x = 7'deki aynaya göre yansıtılıyor. Figürün son konumu nedir?

A) (14, 5)
B) (10, 5)
C) (4, 5)
D) (5, 5)
E) (−10, 5)
---
**1. yansıma (x = 2):** Q'nun uzaklığı 2 − 0 = 2; görüntü doğrunun 2 birim sağında: Q'(4, 5).

**2. yansıma (x = 7):** Q''nün uzaklığı 7 − 4 = 3; görüntü doğrunun 3 birim sağında: Q''(10, 5).

**Genel sonuç:** Q(0, 5) noktası 10 birim sağa kaymıştır; bu, iki ayna arasındaki uzaklığın (5) iki katıdır. Paralel iki doğruya göre art arda yansıma bir ötelemedir.

**Çeldirici:** (4, 5) yalnız birinci yansımanın sonucudur. (5, 5) ise ötelemeyi ayna arasındaki uzaklık kadar sanmaktır. **Doğru cevap: B.**
:::

:::dikkat Sık yapılan hata: Geriye doğru çalışırken sırayı korumak
Görüntüden başlangıca dönülürken işlemler **ters sırayla** ve **ters yönde** geri alınır. "Önce yansıma, sonra 5 birim sağa öteleme" ile oluşan görüntüden başlangıca dönmek için önce 5 birim sola ötelenir, sonra aynı eksene göre yansıtılır. Yansımanın tersi yine kendisidir; ötelemenin tersi ise ters yönde aynı miktardaki ötelemedir. Sırayı ters çevirmeyi unutmak yanlış sonuç verir.
:::

**Sınav ipucu:** Ardışık dönüşüm sorularında küçük bir tablo yapın: her satıra bir adım, yanına o adımdan sonraki koordinatı yazın. Bu tablo hem işlemleri düzenler hem de soru "hangi adımdan sonra" diye sorarsa cevabı hazır tutar.

## 6. Doğrusal Simetri

Bir şekil bir doğru boyunca katlandığında iki parçası birbirinin üzerine tam olarak oturuyorsa şekil o doğruya göre **simetriktir**; bu doğruya **simetri ekseni** denir. Simetri ekseni şekli iki eş parçaya ayırır ve her parça diğerinin yansımasıdır.

Alanı ikiye bölen her doğru simetri ekseni değildir. Paralelkenarın köşegeni paralelkenarı alanı eşit iki üçgene ayırır ama paralelkenar köşegeni boyunca katlanınca parçalar çakışmaz.

### Çokgenlerin simetri eksenleri

| Şekil | Simetri ekseni sayısı |
|---|---|
| Kare | 4 |
| Kare olmayan dikdörtgen | 2 |
| Kare olmayan eşkenar dörtgen | 2 (köşegenler) |
| Eşkenar üçgen | 3 |
| İkizkenar (eşkenar olmayan) üçgen | 1 |
| Çeşitkenar üçgen | 0 |
| İkizkenar yamuk | 1 |
| Dikdörtgen olmayan paralelkenar | 0 |
| Düzgün n-gen | n |
| Çember | Sonsuz |

Dikdörtgen ile eşkenar dörtgenin eksen sayıları aynıdır (2) ama eksenleri farklıdır: dikdörtgende kenarların orta noktalarından geçen doğrular, eşkenar dörtgende köşegenler simetri eksenidir.

### Harflerde ve rakamlarda simetri

LGS ve bursluluk sınavlarında harf, rakam, logo ve trafik işaretlerinin simetrisi sık sorulur. Standart düz yazı biçiminde:

- Dikey eksenli harfler: A, H, I, M, O, T, U, V, W, X, Y
- Yatay eksenli harfler: B, C, D, E, H, I, K, O, X
- Hem yatay hem dikey eksenli: H, I, O, X
- Ekseni olmayan: F, G, J, L, N, P, R, S, Z

Harflerin yazı biçimi (font) eksenleri değiştirebilir; sorularda harfler genellikle kareli zeminde çizgilerle verilir.

:::ornek Örnek 10 — Simetri ekseni sayısı
Bir tasarımcı, logosunda şu şekilleri kullanacaktır: bir düzgün altıgen, kare olmayan bir eşkenar dörtgen ve bir ikizkenar yamuk. Bu üç şeklin simetri eksenlerinin sayıları toplamı kaçtır?

A) 7
B) 8
C) 9
D) 10
E) 11
---
**Düzgün altıgen:** 6 eksen (3 tanesi karşılıklı köşelerden, 3 tanesi karşılıklı kenarların orta noktalarından geçer).

**Kare olmayan eşkenar dörtgen:** 2 eksen (iki köşegen).

**İkizkenar yamuk:** 1 eksen (paralel kenarların orta noktalarını birleştiren doğru).

**Toplam:** 6 + 2 + 1 = 9.

**Çeldirici:** Eşkenar dörtgene kare gibi 4 eksen veren öğrenci 11 bulur. **Doğru cevap: C.**
:::

**Sınav ipucu:** Simetri ekseni sorularında şekli zihninizde katlayın: köşeler ve kenarlar birebir çakışıyor mu? Özellikle dikdörtgenin köşegeninin simetri ekseni olmadığını unutmayın.

## 7. Dönüşümlerle Örüntü ve Süslemeler

Duvar kâğıtları, kilimler, çini desenleri, parke ve kaldırım taşları bir temel motifin öteleme ve yansımalarla tekrar tekrar kullanılmasıyla oluşur. LGS'de bu tür sorular çoğunlukla bir örüntünün belirli bir adımını bulmaya ya da desenin hangi dönüşümlerle oluşturulduğunu belirlemeye dayanır.

### Öteleme örüntüleri

Bir motif her adımda aynı miktarda ötelenirse motiflerin konumları düzenli bir sayı örüntüsü oluşturur. 1. motif başlangıç noktasındaysa **n. motif (n − 1) öteleme** sonucunda oluşur. Örneğin her adımda 4 birim sağa ötelenen bir motifin 1. örneği x = 0'da ise n. örneği x = 4(n − 1)'dedir.

### Yansıma ve öteleme birlikte

Bazı desenlerde motif önce bir doğruya göre yansıtılır, sonra motif ve yansıması birlikte ötelenir. Bu tür desenlerde tekrar eden birim "motif + yansıması"dır. Örneğin bir kilim kenarında "◣◢" ikilisi tekrar ediyorsa bu ikilinin kendisi bir motif ve dikey bir doğruya göre yansımasıdır.

:::ornek Örnek 11 — Öteleme örüntüsü
Bir kaldırımda kare taşlar şu kurala göre döşenmiştir: 1. taşın sol alt köşesi (0, 0), her yeni taş bir öncekinin 2 birim sağa ve 1 birim yukarı ötelenmiş hâlidir. Sol alt köşesi (30, 15) noktasında olan taş kaçıncı taştır?

A) 14
B) 15
C) 16
D) 17
E) 30
---
**1. adım (genel kural):** n. taşın sol alt köşesi (2(n − 1), n − 1).

**2. adım:** 2(n − 1) = 30 → n − 1 = 15 → n = 16. Ordinat kontrolü: n − 1 = 15 ✓.

**Çeldirici:** 15, öteleme sayısını taş sırası sanmaktır. 1. taş hiç ötelenmemiş olduğu için taş sırası, öteleme sayısından 1 fazladır. **Doğru cevap: C.**
:::

:::ornek Örnek 12 — Robot komutları (uzun soru kökü)
Bir robotik kodlama etkinliğinde robot, kareli bir zemindeki A(1, 2) noktasından yola çıkıyor. Robotun bildiği komutlar şunlardır:

- İLERİ(n): n birim sağa gider.
- YUKARI(n): n birim yukarı gider.
- AYNA-Y: bulunduğu noktanın y eksenine göre yansımasına geçer.
- AYNA-X: bulunduğu noktanın x eksenine göre yansımasına geçer.

Robot sırasıyla İLERİ(3), AYNA-Y, YUKARI(2), AYNA-X komutlarını uyguluyor. Robotun son konumu ile başlangıç noktası arasındaki yatay uzaklık ve son konumun bulunduğu bölge hangisidir?

A) 5 birim, 3. bölge
B) 3 birim, 4. bölge
C) 5 birim, 2. bölge
D) 4 birim, 3. bölge
E) 5 birim, 4. bölge
---
**Adım adım:**

| Komut | Konum |
|---|---|
| Başlangıç | (1, 2) |
| İLERİ(3) | (4, 2) |
| AYNA-Y | (−4, 2) |
| YUKARI(2) | (−4, 4) |
| AYNA-X | (−4, −4) |

**Yatay uzaklık:** Başlangıç apsisi 1, son apsis −4: 1 − (−4) = 5 birim.

**Bölge:** (−4, −4): apsis ve ordinat negatif → 3. bölge.

**Çeldiriciler:** 3 birim, yatay uzaklığı İLERİ komutundaki sayı sanmaktır. 4. bölge AYNA-Y komutunu atlamaktan doğar. **Doğru cevap: A.**
:::

:::dikkat Sık yapılan hata: Örüntüde bir fazla saymak
"12. motif" ifadesinde 12 öteleme yapıldığını sanmak çok yaygındır. 1. motif hiç ötelenmemiş başlangıç motifidir. Kuralı yazdıktan sonra n = 1 ve n = 2 için deneyin: n = 1'de başlangıç noktasını, n = 2'de bir öteleme sonrasını vermelidir.
:::

**Sınav ipucu:** Uzun komutlu robot ve oyun sorularında komutları bir tabloya dökün. Soru sonucu "uzaklık", "bölge" ya da "hangi komut atlanırsa" gibi farklı biçimlerde sorabilir; tablo bunların hepsine hızlı cevap verir.

## 8. Özet Tablo

| Dönüşüm | Koordinat kuralı | Eşlik | Dolanma yönü |
|---|---|---|---|
| a sağa, b yukarı öteleme | (x + a, y + b) | Korunur | Korunur |
| x eksenine göre yansıma | (x, −y) | Korunur | Ters döner |
| y eksenine göre yansıma | (−x, y) | Korunur | Ters döner |
| x = a doğrusuna göre yansıma | (2a − x, y) | Korunur | Ters döner |
| y = b doğrusuna göre yansıma | (x, 2b − y) | Korunur | Ters döner |
| İki eksene göre art arda yansıma | (−x, −y) | Korunur | Korunur |
| Paralel iki doğruya göre art arda yansıma | Bir ötelemeye denk | Korunur | Korunur |

:::akilda Akılda kalsın
Öteleme kaydırır, yansıma ters çevirir; ikisi de eşliği korur. x eksenine göre yansımada y, y eksenine göre yansımada x işaret değiştirir. Eksen, nokta ile görüntüsünün tam ortasındadır. Ardışık dönüşümleri sırayla uygulayın; görüntüden geri dönerken sırayı ve yönü ters çevirin. n. motif (n − 1) ötelemenin sonucudur.
:::

**Sınav ipucu:** Tablodaki "dolanma yönü" sütunu, "hangi dönüşümle elde edilmiş olabilir?" sorularında çok işe yarar: görüntü ilk şeklin ters çevrilmiş hâliyse tek bir öteleme bu görüntüyü veremez.

## 9. Sınava Hazırlık: Soru Tipleri ve Stratejiler

Dönüşüm geometrisi LGS'de genellikle kareli zemin ya da koordinat düzlemi üzerinde, bazen de bir oyun, robot, desen veya harita bağlamında sorulur. Bursluluk sınavında (İOKBS) daha kısa, doğrudan koordinat bulmaya dayalı sorular görülebilir.

### Soru tipleri

- **Görüntü bulma:** Bir noktanın ya da köşenin öteleme veya yansıma sonrası koordinatı.
- **Dönüşümü belirleme:** Nokta ve görüntüsü (bazen tabloyla) verilir, hangi dönüşüm olduğu sorulur.
- **Eksen bulma:** Nokta ve yansıması verilir, yansıma doğrusu sorulur.
- **Ardışık dönüşüm:** Sıranın etkisi; "önce-sonra" ifadeleri; öncüllü karşılaştırmalar.
- **Geriye doğru çalışma:** Son konum verilir, başlangıç sorulur.
- **Simetri:** Şekil, harf, logo ve trafik işaretlerinin simetri eksenleri.
- **Örüntü:** Ötelemeyle oluşan desenlerde n. adımın konumu ya da belirli bir konumun kaçıncı adım olduğu.
- **Ölçü korunumu:** Görüntünün alanı, çevresi, kenar uzunluğu.

### Çözüm stratejileri

- **Kaba çizim:** Kâğıda küçük bir koordinat sistemi çizip noktaları işaretleyin; bölge ve yön hataları hemen görünür.
- **Tek koordinat kuralı:** Eksenlere ve eksenlere paralel doğrulara göre yansımada yalnız bir koordinat değişir; hangisinin değiştiğini önce belirleyin.
- **Adım tablosu:** Birden fazla dönüşüm varsa her adımı tabloya yazın.
- **Tüm verileri kontrol:** Tabloyla verilen dönüşüm sorularında seçeneği bütün satırlarda deneyin.
- **Çeldirici tanıma:** Seçeneklerde genellikle diğer eksene göre yansıma, ters yönde öteleme ve ters sırayla uygulanmış dönüşüm sonuçları bulunur. Cevabınız bunlardan biriyle karışmış olabilir mi, kontrol edin.

**Sınav ipucu:** Dönüşüm soruları LGS'de çoğunlukla hızlı çözülebilen sorulardır; adım tablosuyla 1–2 dakikada bitirip zamanı daha uzun bağlamlı sorulara ayırın.

:::bilgi Biliyor muydunuz?
Selçuklu ve Osmanlı dönemlerine ait çini ve taş süslemelerinde, bir temel motifin öteleme, yansıma ve dönme ile tekrarlanmasından oluşan karmaşık desenler bulunur. Matematikçiler, düzlemi kaplayan tekrarlı desenlerin yalnız sınırlı sayıda farklı simetri türüne ayrılabildiğini göstermiştir. Bu desenler hem sanat hem de geometri tarihinin önemli örnekleri arasında sayılır.
:::

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Matematik Dersi Öğretim Programı'nın (2018) 8. sınıf Geometri ve Ölçme öğrenme alanındaki Dönüşüm Geometrisi kazanımları (nokta, doğru parçası ve diğer şekillerin öteleme ve yansıma sonucundaki görüntüleri, çokgenlere ardışık öteleme ve yansıma dönüşümleri uygulama) ile önceki sınıflarda işlenen doğrusal simetri kazanımları esas alınarak hazırlanmıştır. Eksenlere paralel doğrulara göre yansıma, iki yansımanın bileşimi ve örüntü uygulamaları LGS'nin kareli zemin ve koordinat düzlemi üzerine kurulu beceri temelli sorularına hazırlık amacıyla eklenmiştir. Dönme, 8. sınıf programında ayrıca işlenmediğinden yalnız iki yansımanın sonucu olarak anılmıştır. Örnek soruların tamamı özgündür ve sonuçları adım adım kontrol edilmiştir.
:::
