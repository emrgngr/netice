:::bilgi Bu konuda neler öğreneceksiniz?
- Çember ile daireyi ayırt etmeyi; merkez, yarıçap, çap, kiriş ve yay kavramlarını
- π sayısının ne anlama geldiğini ve soruda verilen değerle (3 ya da 3,14) hesap yapmayı
- Çemberin uzunluğunu ve dairenin alanını hesaplamayı; birinden diğerine geçmeyi
- Merkez açı ile gördüğü yay arasındaki orantıyı; yay uzunluğunu ve daire diliminin alanını
- Paralelkenar, yamuk ve eşkenar dörtgenin alan bağıntılarını ve bunların nereden geldiğini
- Bileşik şekillerin (halka, pist, kare içinde daire) alanını ve çevresini bulmayı
- Eş küplerle oluşturulan yapıların ve dikdörtgenler prizmasının hacmini hesaplamayı
:::

Bisiklet tekerleği, saat kadranı, pizza, havuz, koşu pisti... Günlük hayatta çember ve daire her yerdedir. Bu konuda önce çember ve dairenin dilini öğreneceğiz, sonra iki temel formülü (çemberin uzunluğu ve dairenin alanı) ve bunların "parça" hâllerini (yay ve daire dilimi) inceleyeceğiz. Ardından dörtgenlerin alanlarını ve küplerle hacmi ele alacağız.

Bu konunun sorularında en büyük tuzak formüllerin karıştırılmasıdır. Her soruda kendinize şunu sorun: **"Benden bir uzunluk mu (cm), bir alan mı (cm²), bir hacim mi (cm³) isteniyor?"** Bu soru, yanlış formülü kullanmanın önündeki en güçlü engeldir.

## 1. Çember, Daire ve Elemanları

Düzlemde sabit bir noktaya **eşit uzaklıkta** bulunan noktaların oluşturduğu kapalı eğriye **çember** denir. Sabit noktaya **merkez** (genellikle O), sabit uzaklığa **yarıçap** (r) denir. Pergelin sivri ucu merkez, iki ucu arasındaki açıklık yarıçaptır.

Çember yalnızca bir **çizgidir**; iç bölgesini kapsamaz. Çember ile iç bölgesinin birleşimine **daire** denir. Bir yüzük çembere, bir madenî para ise daireye modeldir. Bu yüzden:

- "Çemberin uzunluğu (çevresi)" denir; birimi cm, m gibi uzunluk birimidir.
- "Dairenin alanı" denir; birimi cm², m² gibi alan birimidir.

### Elemanlar
| Eleman | Tanım |
|---|---|
| Merkez | Çemberin tüm noktalarına eşit uzaklıktaki nokta |
| Yarıçap | Merkezi çember üzerindeki bir noktaya birleştiren doğru parçası |
| Kiriş | Çember üzerindeki iki noktayı birleştiren doğru parçası |
| Çap | Merkezden geçen kiriş; uzunluğu 2r, en uzun kiriş |
| Yay | Çemberin iki noktası arasında kalan eğri parçası |
| Merkez açı | Köşesi merkezde, kolları yarıçap olan açı |
| Daire dilimi | İki yarıçap ve aralarındaki yayın sınırladığı bölge |

Bir çemberde sonsuz sayıda yarıçap ve çap çizilebilir; hepsinin uzunlukları eşittir. Kirişler ise farklı uzunlukta olabilir; merkeze yaklaştıkça uzar, en uzunu merkezden geçen çaptır.

:::ornek Örnek 1 — Elemanları tanıma
O merkezli bir çemberde A, B ve C noktaları çember üzerindedir; [AB] merkezden geçer, [AC] merkezden geçmez. Buna göre aşağıdakilerden hangisi kesinlikle doğrudur?

A) [AC] bir yarıçaptır.
B) [AB] ile [AC] eşit uzunluktadır.
C) [OC] bir çaptır.
D) [AB] bir çaptır ve [AC]'den uzundur.
E) [AC] bir yaydır.
---
Merkezden geçen kiriş çaptır; [AB] çaptır. Çap en uzun kiriş olduğundan merkezden geçmeyen [AC] kirişinden uzundur. [AC] iki ucu çember üzerinde olan bir doğru parçasıdır, yani kiriştir; yarıçap olması için bir ucu merkezde olmalıydı. [OC] bir yarıçaptır. Yay eğridir, doğru parçası değildir. **Doğru cevap: D.**
:::

**Sınav ipucu:** Bir doğru parçasının adını belirlerken uçlarına bakın: bir ucu merkezde ise yarıçap, iki ucu çemberde ise kiriş, iki ucu çemberde ve merkezden geçiyorsa çap.

## 2. π Sayısı ve Çemberin Uzunluğu

### π nereden geliyor?
Farklı büyüklükteki dairesel nesnelerin (bardak ağzı, tabak, tekerlek) çevresini iple ölçüp çaplarına bölerseniz hep yaklaşık **3,14** bulursunuz. Bu oran çemberin büyüklüğüne bağlı değildir; her çemberde aynıdır. Bu sabit sayıya **π (pi)** denir.

π = çemberin uzunluğu ÷ çap ≈ 3,14

π'nin ondalık basamakları sonsuza kadar düzensiz devam eder (3,14159...). Bu yüzden hesaplarda yaklaşık değer kullanılır. **Sınav soruları π için hangi değerin alınacağını belirtir: 3 ya da 3,14.** Soruda ne yazıyorsa onu kullanmalısınız; 3 denmişken 3,14 almak sizi seçeneklerde olmayan bir sonuca götürür.

### Çemberin uzunluğu
π'nin tanımından doğrudan:

**Ç = π · çap = 2 · π · r**

| Yarıçap | π = 3 ile uzunluk | π = 3,14 ile uzunluk |
|---|---|---|
| 1 cm | 6 cm | 6,28 cm |
| 5 cm | 30 cm | 31,4 cm |
| 10 cm | 60 cm | 62,8 cm |

### Uzunluktan yarıçapa
Çemberin uzunluğu verilmişse r = Ç ÷ (2π). π = 3 için uzunluğu 48 cm olan çemberin yarıçapı 48 ÷ 6 = 8 cm'dir.

:::ornek Örnek 2 — Tekerlek kaç tur döner?
Yarıçapı 30 cm olan bir el arabası tekerleği kaymadan 36 m yol alıyor. Tekerlek kaç tam tur dönmüştür? (π yerine 3 alınız.)

A) 10
B) 40
C) 20
D) 2
E) 200
---
Tekerlek bir turda çevresi kadar yol alır: 2 · 3 · 30 = 180 cm. Yol 36 m = 3600 cm. Tur sayısı 3600 ÷ 180 = 20. B seçeneği bir turu π · r = 90 cm sanan öğrencinin cevabıdır. D ve E seçenekleri metreyi santimetreye çevirmeyen ya da basamak hatası yapan öğrenciden gelir. **Doğru cevap: C.**
:::

:::ornek Örnek 3 — Bileşik şeklin çevresi
Bir koşu pisti, karşılıklı iki kenarı 80 m olan bir dikdörtgen ile bu dikdörtgenin kısa kenarlarına dışarıdan eklenmiş iki yarım çemberden oluşuyor. Yarım çemberlerin çapı 40 m'dir. Pistin bir turu kaç metredir? (π yerine 3 alınız.)

A) 280
B) 400
C) 360
D) 200
E) 320
---
Düz kısımlar: 2 · 80 = 160 m. İki yarım çember birleşince çapı 40 m olan tam bir çember eder: 3 · 40 = 120 m. Toplam 160 + 120 = 280 m. B seçeneği her yarım çemberi tam çember sayan (160 + 240) öğrencinin cevabıdır. C seçeneği dikdörtgenin kısa kenarlarını (2 · 40) da ekleyen öğrenciden gelir; o kenarlar pistin içinde kalır, tur atan koşucu onların üzerinden geçmez. **Doğru cevap: A.**
:::

**Sınav ipucu:** "Kaç tur" sorularında önce birimleri eşitleyin (m → cm), sonra yolu çevreye bölün. "Bileşik çevre" sorularında yalnız şeklin **dış sınırını** toplayın; içte kalan çizgiler çevreye girmez.

## 3. Dairenin Alanı

### Formül nereden geliyor?
Bir daireyi pizza gibi çok sayıda ince dilime ayırıp dilimleri bir aşağı bir yukarı bakacak biçimde yan yana dizdiğimizi düşünelim. Dilimler inceldikçe ortaya bir **dikdörtgene** benzeyen şekil çıkar:

- Dikdörtgenin uzun kenarı, çemberin yarısıdır: π · r.
- Kısa kenarı, yarıçaptır: r.

Dikdörtgenin alanı uzun kenar · kısa kenar olduğundan dairenin alanı:

**A = π · r · r = π · r²**

Dikdörtgenin ve paralelkenarın alanı ile çemberin uzunluğu bilgilerini birleştirerek dairenin alanına ulaştık; bu, matematikte eski bir bilgiden yeni bir bilgiye geçmenin güzel bir örneğidir.

### Alan hesabında sıra
Önce yarıçapın karesi alınır, sonra π ile çarpılır. r = 5 için: 5² = 25, 3 · 25 = 75 (π = 3). Sık yapılan hata (3 · 5)² = 225 hesaplamaktır; π kareye alınmaz.

### Yarıçap değişince ne olur?
| Yarıçap | Çevre (π = 3) | Alan (π = 3) |
|---|---|---|
| 1 | 6 | 3 |
| 2 | 12 | 12 |
| 3 | 18 | 27 |
| 4 | 24 | 48 |

Yarıçap 2 katına çıkınca çevre 2 katına, **alan 4 katına** çıkar. Yarıçap 3 katına çıkınca alan 9 katına çıkar. Kısaca yarıçap k katına çıkarsa çevre k, alan k² katına çıkar.

:::ornek Örnek 4 — Çevreden alana
Çevresi 30 cm olan bir dairenin alanı kaç santimetrekaredir? (π yerine 3 alınız.)

A) 25
B) 150
C) 75
D) 225
E) 45
---
Önce yarıçap: 2 · 3 · r = 30, r = 5 cm. Alan 3 · 5² = 75 cm². A seçeneği r² bulup π ile çarpmayı unutan öğrencinin cevabıdır. D seçeneği çevreyi doğrudan kareye alıp 30² ÷ 4 hesaplayan ya da (3 · 5)² yapan öğrenciden gelir. B seçeneği r yerine çapı (10) kullanıp 3 · 10 · 5 gibi karışık bir işlem yapan öğrenciye aittir. **Doğru cevap: C.**
:::

:::ornek Örnek 5 — Pizza karşılaştırması
Çapı 30 cm olan bir pizza ile çapı 15 cm olan iki pizzadan hangisi daha fazla yiyecek sunar ve fark kaç cm²'dir? (π yerine 3 alınız.)

A) Eşittir, fark 0
B) Büyük pizza, fark 337,5 cm²
C) İki küçük pizza, fark 337,5 cm²
D) Büyük pizza, fark 675 cm²
E) Büyük pizza, fark 168,75 cm²
---
Büyük pizza: r = 15, alan 3 · 225 = 675 cm². Küçük pizza: r = 7,5, alan 3 · 56,25 = 168,75 cm²; iki tanesi 337,5 cm². Fark 675 − 337,5 = 337,5 cm²; büyük pizza daha fazladır. A seçeneği "iki yarım çap bir tam çap eder" diye düşünen öğrencinin yanılgısıdır; alan çapla doğru orantılı değil, karesiyle orantılı büyür. **Doğru cevap: B.**
:::

:::dikkat Çevre ile alanı karıştırmak
2 · π · r ve π · r² formülleri birbirine çok benzer. Ayırt etmenin yolu birimdir: çevre bir uzunluktur ve formülünde r tek başına (birinci kuvvet) bulunur; alan bir yüzeydir ve formülünde r² (iki uzunluğun çarpımı) bulunur. r = 2 için iki formül aynı sayıyı (π = 3 ile 12) verir; bu tesadüf sizi yanıltmasın.
:::

**Sınav ipucu:** Alandan yarıçapa geçerken önce π'ye bölün, sonra karekök alın: A = 108, π = 3 → r² = 36 → r = 6. Karekök almayı unutmak, seçeneklerdeki en yaygın çeldiricidir.

## 4. Merkez Açı, Yay ve Daire Dilimi

### Orantı fikri
Merkez açı büyüdükçe gördüğü yay da, oluşturduğu daire dilimi de aynı oranda büyür. 360°'lik merkez açı çemberin tamamını görür. Bu yüzden:

**Yay uzunluğu ÷ çemberin uzunluğu = Dilim alanı ÷ dairenin alanı = Merkez açı ÷ 360°**

- Yay uzunluğu = (α ÷ 360°) · 2 · π · r
- Daire dilimi alanı = (α ÷ 360°) · π · r²

| Merkez açı | Çemberin/dairenin kesri |
|---|---|
| 30° | 1/12 |
| 45° | 1/8 |
| 60° | 1/6 |
| 90° | 1/4 |
| 120° | 1/3 |
| 180° | 1/2 |
| 270° | 3/4 |

### Saat ve yay
Saat kadranı bu konunun en sevilen bağlamıdır. Yelkovan 60 dakikada 360° döner; 1 dakikada 6°, 5 dakikada 30°, 15 dakikada 90° döner. Yelkovanın ucu yarıçapı yelkovan uzunluğu kadar olan bir çember çizer.

:::ornek Örnek 6 — Yay uzunluğu
Yarıçapı 12 cm olan bir çemberde 60°'lik merkez açının gördüğü yayın uzunluğu kaç santimetredir? (π yerine 3 alınız.)

A) 72
B) 12
C) 6
D) 24
E) 36
---
Çemberin tamamı 2 · 3 · 12 = 72 cm. 60°, 360°'nin 1/6'sıdır; yay 72 ÷ 6 = 12 cm. A seçeneği tam çemberi, E seçeneği yarım çemberi veren öğrencinin cevabıdır. D seçeneği yayı 120° (1/3) sanan öğrenciden gelir. Daire diliminin alanı ise 3 · 144 ÷ 6 = 72 cm² olurdu; yay ile dilim alanını karıştırmayın. **Doğru cevap: B.**
:::

:::ornek Örnek 7 — Yelkovanın taradığı alan
Uzunluğu 8 cm olan bir yelkovan 45 dakikada döndüğünde taradığı daire diliminin alanı kaç santimetrekaredir? (π yerine 3 alınız.)

A) 48
B) 192
C) 36
D) 144
E) 96
---
45 dakika, 60 dakikanın 3/4'üdür; merkez açı 270°. Dairenin alanı 3 · 8² = 192 cm². Taranan alan 192 · 3/4 = 144 cm². A seçeneği 15 dakikayı (1/4) hesaplayan, B seçeneği tam turu veren öğrencinin cevabıdır. C seçeneği yay uzunluğunu (2 · 3 · 8 · 3/4 = 36 cm) bulan öğrenciden gelir; soruda taranan alan istenmektedir. **Doğru cevap: D.**
:::

:::ornek Örnek 8 — Dilimden merkez açıya
Yarıçapı 10 cm olan bir dairenin bir diliminin alanı 50 cm²'dir. Bu dilimin merkez açısı kaç derecedir? (π yerine 3 alınız.)

A) 30°
B) 50°
C) 60°
D) 90°
E) 120°
---
Dairenin alanı 3 · 10² = 300 cm². Dilim dairenin 50/300 = 1/6'sı olduğundan merkez açı 360° ÷ 6 = 60°. B seçeneği alanı açı sanan öğrencinin cevabıdır. A seçeneği dairenin alanını 600 sanan (2 · π · r² hatası) öğrenciden gelir. **Doğru cevap: C.**
:::

**Sınav ipucu:** Merkez açı sorularında önce "tamamın kaçta kaçı?" sorusunu cevaplayın; çoğu zaman 1/4, 1/6, 1/3 gibi basit bir kesir çıkar. Sonra bu kesri tam çembere (yay için) ya da tam daireye (dilim için) uygulayın.

## 5. Dörtgenlerin Alanı

Dikdörtgenin alanının uzun kenar · kısa kenar, karenin alanının kenar² olduğunu biliyoruz. Diğer dörtgenlerin alanlarını bu bilgiden türetiriz.

### Paralelkenar
Paralelkenarın bir ucundan dik bir üçgen kesip diğer ucuna eklersek aynı taban ve yükseklikte bir dikdörtgen elde ederiz. Bu yüzden:

**Paralelkenarın alanı = taban · yükseklik**

**Yükseklik**, tabana dik olarak ölçülen ve karşı kenara kadar uzanan uzaklıktır; eğik kenar değildir. Kenarları 10 cm ve 6 cm olan bir paralelkenarın alanı, açısına bağlı olarak değişir; 60 cm² ancak dikdörtgen olduğunda elde edilir.

### Yamuk
İki eş yamuktan biri ters çevrilip diğerinin yanına konursa tabanı (a + c), yüksekliği h olan bir paralelkenar oluşur. Yamuk bunun yarısıdır:

**Yamuğun alanı = (a + c) ÷ 2 · h**

Burada a ve c paralel kenarlar (tabanlar), h tabanlar arasındaki dik uzaklıktır. (a + c) ÷ 2 ifadesine **orta taban** denir.

### Eşkenar dörtgen
Eşkenar dörtgenin köşegenleri birbirini dik ortalar. Köşegenleri e ve f ise eşkenar dörtgen, kenarları e ve f olan dikdörtgenin tam yarısını kaplar:

**Eşkenar dörtgenin alanı = e · f ÷ 2**

Eşkenar dörtgen aynı zamanda bir paralelkenar olduğundan alanı taban · yükseklik ile de bulunabilir. Kare de bir eşkenar dörtgendir; köşegeni d olan karenin alanı d · d ÷ 2'dir.

:::ornek Örnek 9 — Paralelkenarda doğru yükseklik
Bir paralelkenarın kenarları 9 cm ve 6 cm'dir. 9 cm'lik kenara ait yükseklik 4 cm'dir. 6 cm'lik kenara ait yükseklik kaç santimetredir?

A) 4
B) 6
C) 9
D) 2,67
E) 36
---
Alan her iki taban için de aynıdır: 9 · 4 = 36 cm². Diğer tabanla: 6 · h = 36, h = 6 cm. A seçeneği iki yüksekliğin eşit olduğunu sanan öğrencinin cevabıdır. E seçeneği alanı yükseklik sanmaktır. D seçeneği 4 · 6 ÷ 9 gibi ters bir orantı kuran öğrenciden gelir. **Doğru cevap: B.**
:::

:::ornek Örnek 10 — Kareli düzlemde yamuk
Koordinat düzleminde köşeleri A(−2, 0), B(6, 0), C(4, 5) ve D(0, 5) olan ABCD yamuğunun alanı kaç birimkaredir?

A) 60
B) 40
C) 30
D) 24
E) 20
---
AB ve DC yataydır, yani paraleldir. AB = 6 − (−2) = 8, DC = 4 − 0 = 4. Yükseklik iki yatay kenar arasındaki dikey uzaklıktır: 5 − 0 = 5. Alan (8 + 4) ÷ 2 · 5 = 6 · 5 = 30 birimkare. A seçeneği ikiye bölmeyi unutan öğrencinin cevabıdır. B seçeneği uzun tabanı yükseklikle çarpıp (8 · 5) duran öğrenciden gelir. **Doğru cevap: C.**
:::

:::ornek Örnek 11 — Uçurtma kâğıdı
Eşkenar dörtgen biçiminde bir uçurtmanın köşegenleri 60 cm ve 40 cm'dir. Uçurtmayı kaplamak için kaç santimetrekare kâğıt gerekir? (Kâğıt payı yoktur.)

A) 2400
B) 1200
C) 100
D) 600
E) 4800
---
Alan = köşegenler çarpımı ÷ 2 = 60 · 40 ÷ 2 = 1200 cm². A seçeneği ikiye bölmeyi unutan öğrencinin cevabıdır; bu, köşegenlerin oluşturduğu dikdörtgenin alanıdır. D seçeneği iki kez ikiye bölen, C ise köşegenleri toplayan öğrenciden gelir. **Doğru cevap: B.**
:::

:::dikkat Eğik kenarı yükseklik sanmak
Paralelkenar ve yamuk sorularında verilen eğik kenar uzunluğu çoğu zaman bir tuzaktır. Alan formüllerine **dik uzaklık** (yükseklik) girer. Kareli düzlemde yükseklik, paralel kenarlar yatay ise ordinatların farkıdır. Eğik kenarı yükseklik yerine koyan öğrenci her zaman olması gerekenden büyük bir alan bulur.
:::

**Sınav ipucu:** Dörtgen alan sorularında önce şeklin adını koyun, sonra o şeklin formülüne gerekli uzunlukları yerleştirin. Bir uzunluk fazlaysa (ör. eğik kenar), büyük ihtimalle çeldirici olarak verilmiştir.

## 6. Bileşik Şekillerin Alanı

Gerçek hayattaki şekiller çoğu zaman birkaç temel şeklin birleşimi ya da farkıdır. İki temel strateji vardır:

1. **Parçala ve topla:** Şekli bildiğimiz parçalara ayırıp alanları toplarız (ör. dikdörtgen + iki yarım daire).
2. **Büyükten çıkar:** Şekli büyük bir şeklin içinden bir parçanın çıkarılması olarak görürüz (ör. kare − daire, büyük daire − küçük daire).

### Halka
Aynı merkezli iki çember arasındaki bölgeye halka denir. Alanı: π · R² − π · r². Sık yapılan hata π · (R − r)² hesaplamaktır; 5² − 3² = 16 iken (5 − 3)² = 4'tür.

:::ornek Örnek 12 — Kare içinde daire
Kenarı 8 cm olan bir kare peçetenin ortasına, kenarlarına değen en büyük daire biçiminde desen basılıyor. Desen dışında kalan alan kaç santimetrekaredir? (π yerine 3,14 alınız.)

A) 50,24
B) 13,76
C) 38,88
D) 14,76
E) 25,12
---
En büyük dairenin çapı karenin kenarına eşittir: r = 4 cm. Kare alanı 64 cm², daire alanı 3,14 · 16 = 50,24 cm². Dışarıda kalan 64 − 50,24 = 13,76 cm². A seçeneği dairenin kendi alanıdır. C seçeneği daire alanı yerine çemberin uzunluğunu (2 · 3,14 · 4 = 25,12) 64'ten çıkaran öğrencinin cevabıdır. D seçeneği ondalık çıkarmada basamak hatası yapan öğrenciden gelir. **Doğru cevap: B.**
:::

:::ornek Örnek 13 — Halka biçiminde yol
Yarıçapı 10 m olan dairesel bir çiçek tarhının çevresine 2 m genişliğinde taş döşeli bir yol yapılıyor. Yolun alanı kaç metrekaredir? (π yerine 3 alınız.)

A) 12
B) 132
C) 432
D) 300
E) 72
---
Yolun dış sınırı yarıçapı 10 + 2 = 12 m olan bir çemberdir. Yol = büyük daire − tarh = 3 · 12² − 3 · 10² = 432 − 300 = 132 m². A seçeneği 3 · 2² hesaplayıp π · (R − r)² hatası yapan öğrencinin cevabıdır. C seçeneği büyük dairenin tamamını, D seçeneği tarhın alanını veren öğrenciden gelir. **Doğru cevap: B.**
:::

**Sınav ipucu:** Bileşik şekil sorularında önce "bu şekil hangi şekillerin toplamı ya da farkı?" diye düşünün ve bunu bir satırda yazın (ör. "kare − daire"). Sonra her parçayı ayrı hesaplayın. Bu sıralama hem hızlandırır hem hata payını düşürür.

## 7. Eş Küplerle Yapılar ve Hacim

**Hacim**, bir cismin uzayda kapladığı yerin ölçüsüdür. Hacmi ölçmek için birim küpler kullanırız: kenarı 1 cm olan küpün hacmi 1 cm³, kenarı 1 m olan küpün hacmi 1 m³'tür.

### Eş küplerle yapılar
Eş küplerle oluşturulan bir yapının hacmi, **küp sayısı · bir küpün hacmi** ile bulunur. Yapının içinde boşluk yoksa küpler kat kat sayılır: tabandaki küp sayısı · kat sayısı. Yapılar farklı yönlerden (önden, yandan, üstten) bakılarak da incelenir; önden görünüm her sütundaki en yüksek küp sayısını gösterir. Görünümden yapıyı tahmin ederken gizli küpler olabileceğini unutmayın.

### Dikdörtgenler prizması
Ayrıtları a, b, c olan dikdörtgenler prizmasının hacmi (6. sınıftan):

**V = a · b · c = taban alanı · yükseklik**

Sıvı ölçüleri: 1 L = 1 dm³ = 1000 cm³; 1 m³ = 1000 L.

:::ornek Örnek 14 — Küp yapı
Kenarı 3 cm olan eş küplerle, tabanı 3 küp × 2 küp ve yüksekliği 3 kat olan, içi tamamen dolu bir yapı oluşturuluyor. Yapının hacmi kaç santimetreküptür?

A) 18
B) 54
C) 162
D) 486
E) 243
---
Küp sayısı 3 · 2 · 3 = 18. Bir küpün hacmi 3 · 3 · 3 = 27 cm³. Yapının hacmi 18 · 27 = 486 cm³. Kontrol: yapı 9 cm × 6 cm × 9 cm'lik bir prizmadır; 9 · 6 · 9 = 486. A seçeneği küp sayısını hacim sanan, B seçeneği bir küpün hacmini 3 cm³ alan, C seçeneği bir küpün hacmini 9 cm³ (yüzey alanı gibi) alan öğrencinin cevabıdır. **Doğru cevap: D.**
:::

:::dikkat Birim karışıklığı
Uzunluk (cm), alan (cm²) ve hacim (cm³) farklı niceliklerdir ve birbirine eklenemez. Birim dönüştürürken uzunlukta 1 m = 100 cm, alanda 1 m² = 10 000 cm², hacimde 1 m³ = 1 000 000 cm³ olduğuna dikkat edin. Litre sorularında 1000 cm³ = 1 L ilişkisini kullanın.
:::

**Sınav ipucu:** Hacim sorularında yapıyı katlara ayırın: "bir katta kaç küp var, kaç kat var?" Bu sayım, karmaşık görünen yapıları bile hızla çözer.

## 8. Özet Tablo

| Nicelik | Formül |
|---|---|
| Çap | 2r |
| π | Çemberin uzunluğu ÷ çap ≈ 3,14 |
| Çemberin uzunluğu | 2 · π · r |
| Dairenin alanı | π · r² |
| Yay uzunluğu | (α ÷ 360°) · 2 · π · r |
| Daire dilimi alanı | (α ÷ 360°) · π · r² |
| Halka alanı | π · R² − π · r² |
| Paralelkenar alanı | taban · yükseklik |
| Yamuk alanı | (a + c) ÷ 2 · h |
| Eşkenar dörtgen alanı | e · f ÷ 2 |
| Dikdörtgenler prizması hacmi | a · b · c |
| Küp yapı hacmi | küp sayısı · bir küpün hacmi |

:::akilda Akılda kalsın
- Çember çizgi, daire bölge: çembere uzunluk, daireye alan.
- Çevrede r, alanda r²; π'yi kareye alma.
- Yarıçap k katı → çevre k katı, alan k² katı.
- Merkez açı / 360° = yay / çevre = dilim / daire.
- Soruda verilen π değerini kullan.
- Yükseklik eğik kenar değil, dik uzaklıktır.
- Bileşik şekil: parçala-topla ya da büyükten çıkar.
:::

**Sınav ipucu:** Formül tablosunu ezberlemekle kalmayın; her formülün nereden geldiğini (dilimleme, kesip yapıştırma, iki yamuğu birleştirme) bir kez kendiniz çizin. Nedenini bilen öğrenci formülü sınavda unutsa bile yeniden kurabilir.

## 9. Sınava Hazırlık: Soru Tipleri ve Stratejiler

Bu konudan gelen sorular genellikle şu tiplerdedir:

1. **Kavram:** Çember-daire farkı, kiriş, çap, yay, merkez açı tanımları; öncüllü doğru-yanlış.
2. **Doğrudan hesap:** Yarıçaptan çevre ve alan; π = 3 ya da 3,14 ile.
3. **Ters hesap:** Çevreden ya da alandan yarıçap, oradan diğer nicelik.
4. **Tekerlek ve tur:** Alınan yol, tur sayısı; birim dönüşümü.
5. **Merkez açı:** Yay uzunluğu, daire dilimi alanı; yaydan ya da dilimden merkez açı.
6. **Saat bağlamı:** Yelkovanın ucunun aldığı yol, taradığı alan.
7. **Ölçek değişimi:** Yarıçap 2-3 katına çıkınca çevre ve alanın değişimi.
8. **Dörtgen alanı:** Paralelkenar, yamuk, eşkenar dörtgen; eksik uzunluğu bulma; kareli düzlemde alan.
9. **Bileşik şekil:** Kare − daire, halka, pist, çeyrek daire.
10. **Hata bulma:** Çevre formülüyle alan hesaplayan öğrencinin hatası.
11. **Hacim:** Küp yapılar, akvaryum, litre dönüşümü.

### Strateji önerileri
- **Birimi sor:** cm mi, cm² mi, cm³ mü isteniyor? Formül seçimini buna göre yapın.
- **Yarıçapı bul:** Çember-daire sorularının neredeyse hepsi yarıçaptan geçer; çap verilmişse hemen ikiye bölün.
- **Kesre çevir:** Merkez açıyı 360°'nin kesri olarak yazın (90° → 1/4).
- **Çizimle düşün:** Bileşik şekillerde parçaları kenara çizin.
- **Mantık kontrolü:** Daire dilimi tüm daireden, halka büyük daireden büyük olamaz; π = 3 ile bulduğunuz sonuç π = 3,14 ile bulunandan biraz küçük olmalıdır.

**Sınav ipucu:** Bu konunun soruları formül bilgisi ve dikkatli okuma ister. π değerini, istenen niceliği ve birimi soru kökünde işaretleyerek başlayan öğrenci, çeldiricilerin büyük bölümünü daha baştan eler.

:::dayanak Kaynak ve dayanak
Bu anlatım, Millî Eğitim Bakanlığı Türkiye Yüzyılı Maarif Modeli Ortaokul Matematik Dersi Öğretim Programı (2024) çerçevesinde 7. sınıf Geometrik Nicelikler temaları esas alınarak özgün olarak hazırlanmıştır: çember ve dairenin elemanları, çemberin uzunluğu ve π sayısı, dairenin alanı, merkez açı ile gördüğü yay ve daire diliminin alanı arasındaki ilişki, yamuk, paralelkenar ve eşkenar dörtgenin alanı. İkincil kaynaklardaki program özetlerinde dairenin alan bağıntısının dikdörtgen, paralelkenar alanı ve çemberin uzunluğu deneyimlerinden türetilmesi ve merkez açı-yay ilişkisinden daire diliminin alanına analojik akıl yürütme vurgulanmaktadır; anlatım bu yaklaşımı izler. Eş küplerle oluşturulan yapılar bir ikincil kaynakta 7. sınıf Geometrik Nicelikler kapsamında listelenmiştir; dikdörtgenler prizmasının hacmi 6. sınıftan ön bilgi olarak ele alınmıştır ve 7. sınıf programındaki hacim kapsamı resmî metinle doğrulanamamıştır. Programın resmî sayfası (tymm.meb.gov.tr) bu çalışma ortamında açılamadığından öğrenme çıktısı kodları yazılmamıştır. Bursluluk sınavında (İOKBS) soruların öğrencinin okuduğu sınıfın programından, sınav tarihine kadar işlenen konulardan geldiği dikkate alınmıştır. Öğrenme çıktılarının resmî metni ve sınırları için MEB'in güncel öğretim programı esas alınmalıdır.
:::
