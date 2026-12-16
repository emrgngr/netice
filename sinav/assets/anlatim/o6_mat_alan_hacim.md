:::bilgi Bu konuda neler öğreneceksiniz?
- Uzunluk ve alan ölçü birimleri arasındaki ilişkiyi ve birim dönüştürmeyi (mm², cm², dm², m², km²)
- Arazi ölçülerini (ar, dekar, hektar) günlük hayat problemlerinde kullanmayı
- Dikdörtgenin alanından yola çıkarak paralelkenarın ve üçgenin alanını bulmayı
- Yamuk ve bileşik şekillerin alanını parçalara ayırarak hesaplamayı
- Çember ve daireyi, yarıçap, çap, kiriş ve yay kavramlarını ayırt etmeyi
- Çemberin uzunluğu ile çapı arasındaki ilişkiyi (π sayısı) ve çember uzunluğu problemlerini
- Merkez açı ile gördüğü yayın uzunluğu arasındaki ilişkiyi
- Dikdörtgenler prizmasının hacmini, hacim ve sıvı ölçü birimlerini
:::

"Odamıza kaç fayans gerekir?", "Bisikletin tekerleği bir turda ne kadar yol alır?", "Bu akvaryum kaç litre su alır?" Bu soruların hepsi Geometrik Nicelikler konusunun sorularıdır. Bursluluk sınavında bu konunun soruları neredeyse her zaman bir **günlük hayat bağlamıyla** gelir: bahçe, tarla, oda, pist, saat, tekerlek, akvaryum, şişe... Formülü bilmek işin yarısıdır; diğer yarısı, metindeki durumu doğru şekle ve doğru birime çevirmektir.

Bu konuda üç büyüklükle çalışacağız: **uzunluk** (bir boyut: cm), **alan** (iki boyut: cm²) ve **hacim** (üç boyut: cm³). Bu ayrımı iyi kavrayan öğrenci, birim dönüşümünde de, "2 katına çıkarsa ne olur?" sorularında da hata yapmaz.

## 1. Uzunluk ve Alan Ölçü Birimleri

### Uzunluk birimleri
Uzunluk birimleri **onar onar** büyür:

km → hm → dam → m → dm → cm → mm

Her adımda 10 ile çarpılır (büyükten küçüğe) ya da 10'a bölünür (küçükten büyüğe). 1 m = 10 dm = 100 cm = 1 000 mm; 1 km = 1 000 m.

### Alan birimleri
Alan, bir yüzeyin büyüklüğüdür ve **birim karelerle** ölçülür. 1 cm², kenarı 1 cm olan karenin alanıdır. Alan birimleri **yüzer yüzer** büyür:

km² → hm² → dam² → m² → dm² → cm² → mm²

Neden 100? Kenarı 1 dm olan bir kare çizelim. 1 dm = 10 cm olduğundan bu karenin her kenarına 10 tane 1 cm'lik parça düşer ve kare 10 · 10 = 100 küçük kareye bölünür. Yani 1 dm² = 100 cm². Aynı akıl yürütmeyle:

| Dönüşüm | Değer |
|---|---|
| 1 cm² | 100 mm² |
| 1 dm² | 100 cm² |
| 1 m² | 100 dm² = 10 000 cm² |
| 1 km² | 1 000 000 m² |

### Arazi ölçüleri
Tarla, bahçe ve arsalar için özel adlar kullanılır:

| Arazi ölçüsü | m² karşılığı |
|---|---|
| 1 ar | 100 m² (1 dam²) |
| 1 dekar (dönüm) | 1 000 m² |
| 1 hektar | 10 000 m² (1 hm²) = 10 dekar |

Dikkat: Dekar, alan birimleri merdiveninde bir basamak değildir; 10 ar'a eşittir. Bu yüzden "100'er katlanma" kuralı arazi ölçülerinde dekar için doğrudan çalışmaz.

:::ornek Örnek 1 — Farklı birimleri toplama
0,6 m² + 1 500 cm² toplamı kaç dm²'dir?

A) 61,5
B) 7,5
C) 150
D) 75
E) 750
---
İki ölçüyü de dm²'ye çevirelim. 1 m² = 100 dm² olduğundan 0,6 m² = 60 dm². 1 dm² = 100 cm² olduğundan 1 500 cm² = 15 dm². Toplam 60 + 15 = 75 dm²'dir.

A seçeneği 1 500 cm²'yi 1,5 dm² sanan, yani 1 000'e bölen öğrencinin cevabıdır. E seçeneği ise uzunluk birimi gibi 10 ile işlem yapmaktır. **Doğru cevap: D.**
:::

:::ornek Örnek 2 — Arsa paylaştırma
1,2 hektarlık bir arazinin 400 m²'lik kısmı park yapılıyor, kalan kısım 8 eşit parsele ayrılıyor. Her parsel kaç dekardır?

A) 1,2
B) 1,45
C) 1,5
D) 14,5
E) 145
---
1,2 hektar = 1,2 · 10 000 = 12 000 m². Parktan sonra 12 000 − 400 = 11 600 m² kalır. Her parsel 11 600 ÷ 8 = 1 450 m²'dir. 1 dekar = 1 000 m² olduğundan 1 450 m² = 1,45 dekardır.

C seçeneği parkı hesaba katmayan öğrencinin cevabıdır (12 000 ÷ 8 = 1 500 m²). D seçeneği dekarı 100 m² sanmaktır; o ar'dır. **Doğru cevap: B.**
:::

:::dikkat Birim dönüşümünde 10 – 100 – 1 000
Uzunlukta bir basamak 10, alanda 100, hacimde 1 000 kattır. Sınavın en sevdiği çeldirici, alan sorusunda uzunluk katsayısını (10) ya da hacim katsayısını (1 000) kullanan seçenektir. Dönüşümden önce kendinize sorun: "Bu birim kaç boyutlu?" Kare (²) varsa iki boyut, her basamak 100; küp (³) varsa üç boyut, her basamak 1 000.
:::

**Sınav ipucu:** Soruda farklı birimler varsa işlem yapmadan önce hepsini **cevap seçeneklerindeki birime** çevirin. Bu, hem dönüşüm sayısını azaltır hem de sonucu seçeneklerle doğrudan karşılaştırmanızı sağlar.

## 2. Dikdörtgen, Kare ve Paralelkenarın Alanı

### Dikdörtgen ve kare
Dikdörtgenin alanı, içine sığan birim karelerin sayısıdır. 5 cm × 3 cm'lik bir dikdörtgende 3 sıra ve her sırada 5 kare vardır: 15 cm².

- Dikdörtgen alanı = uzun kenar · kısa kenar
- Kare alanı = kenar · kenar

### Paralelkenarın alanı
Bir paralelkenar düşünün. Bir köşesinden karşı tabana dik bir çizgi indirip ortaya çıkan dik üçgeni makasla kesin ve paralelkenarın öbür ucuna taşıyın. Elde ettiğiniz şekil bir dikdörtgendir; tabanı paralelkenarın tabanına, kısa kenarı paralelkenarın **yüksekliğine** eşittir. Hiçbir parça kaybolmadığı için alan değişmemiştir:

**Paralelkenarın alanı = taban · o tabana ait yükseklik**

**Yükseklik**, karşı kenardan tabana **dik** olarak çizilen doğru parçasıdır. Paralelkenarın eğik duran yan kenarı yükseklik değildir; yükseklikten her zaman daha uzundur.

Bir paralelkenarın iki farklı tabanı ve bu tabanlara ait iki farklı yüksekliği vardır. Alan aynı olduğu için:

uzun taban · kısa yükseklik = kısa taban · uzun yükseklik

:::ornek Örnek 3 — İkinci yüksekliği bulma
Bir paralelkenarın kenar uzunlukları 15 cm ve 10 cm'dir. 15 cm'lik kenara ait yükseklik 8 cm ise 10 cm'lik kenara ait yükseklik kaç cm'dir?

A) 5,3
B) 8
C) 12
D) 15
E) 18
---
Alan = 15 · 8 = 120 cm²'dir. 10 cm'lik taban için 10 · h = 120, h = 12 cm.

Kontrol: Kısa taban daha uzun yükseklikle eşleşmeli; 12 > 8 olduğundan mantıklıdır. A seçeneği orantıyı ters kuran (10 · 8 ÷ 15) öğrencinin cevabıdır. B seçeneği yüksekliğin değişmediğini sanmaktır. **Doğru cevap: C.**
:::

:::ornek Örnek 4 — Kartondan paralelkenar kesmek
10 cm × 6 cm'lik dikdörtgen biçimli bir kartonun alt kenarının sol ucundan 3 cm ve üst kenarının sağ ucundan 3 cm ölçülerek iki köşeden birer dik üçgen kesilip atılıyor. Geriye bir paralelkenar kalıyor. Bu paralelkenarın alanı kaç cm²'dir?

A) 42
B) 45
C) 51
D) 54
E) 60
---
Kalan paralelkenarın alt tabanı 10 − 3 = 7 cm ve yüksekliği kartonun kısa kenarı olan 6 cm'dir: 7 · 6 = 42 cm².

İkinci yol: Her dik üçgenin alanı 3 · 6 ÷ 2 = 9 cm²; iki üçgen 18 cm². Karton 60 cm² olduğundan 60 − 18 = 42 cm². Aynı sonucu iki yoldan bulmak güçlü bir kontroldür.

C seçeneği yalnız bir üçgeni çıkaran öğrencinin cevabıdır (60 − 9). D seçeneği üçgenlerin alanında ikiye bölmeyi unutup 60 − 6 yapmak gibi işlemlerden doğar. **Doğru cevap: A.**
:::

:::dikkat Eğik kenar yükseklik değildir
Paralelkenarın alanını "iki kenarın çarpımı" diye hesaplamak en yaygın hatadır. Bu yalnız dikdörtgende doğrudur, çünkü dikdörtgende kenarlar birbirine diktir. Paralelkenar yatırıldıkça yan kenar aynı kalır ama yükseklik küçülür ve alan azalır. Soruda üç uzunluk verilmişse hangisinin tabana dik olduğunu bulun; diğerini kullanmayın.
:::

**Sınav ipucu:** Paralelkenar sorusunda verilen uzunluklardan biri genellikle "tuzak"tır. Kendinize "Bu uzunluk tabana dik mi?" diye sorun; dik değilse alan hesabında kullanmayın, belki çevre sorulduğunda işe yarar.

## 3. Üçgenin Alanı

Bir üçgenin kopyasını alıp ters çevirerek yanına yapıştırırsanız bir paralelkenar elde edersiniz. Paralelkenarın tabanı ve yüksekliği üçgeninkiyle aynıdır. Üçgen bu paralelkenarın yarısı olduğundan:

**Üçgenin alanı = taban · o tabana ait yükseklik ÷ 2**

Özel durumlar:
- **Dik üçgende** dik kenarlar birbirine dik olduğu için biri taban, diğeri yüksekliktir. Alan = dik kenarların çarpımı ÷ 2. En uzun kenar (dik açının karşısındaki kenar) bu hesapta kullanılmaz.
- **Geniş açılı üçgende** bazı yükseklikler üçgenin dışına düşer: Tabanın uzantısına dik inilir. Formül değişmez.
- **Paralel doğrular arasında** aynı tabana sahip bütün üçgenlerin yükseklikleri eşittir (paraleller arası uzaklık). Bu yüzden alanları da eşittir; üçgenin tepe noktası paralel doğru üzerinde kayarken alan değişmez.

Bir üçgenin üç tabanı ve üç yüksekliği vardır; hangi çift seçilirse seçilsin alan aynı çıkar.

:::ornek Örnek 5 — Dışarı düşen yükseklik
ABC geniş açılı üçgeninde BC = 6 cm'dir. A köşesinden BC kenarının uzantısına çizilen dikmenin uzunluğu 5 cm, AB kenarının uzunluğu 7 cm'dir. ABC üçgeninin alanı kaç cm²'dir?

A) 11
B) 15
C) 18
D) 21
E) 30
---
A'dan BC'nin uzantısına inen dikme, BC tabanına ait yüksekliktir; üçgenin dışına düşmesi formülü değiştirmez. Alan = 6 · 5 ÷ 2 = 15 cm².

D seçeneği 6 · 7 ÷ 2 işlemiyle eğik kenarı yükseklik sanan öğrencinin cevabıdır. E seçeneği ikiye bölmeyi unutmaktır. A ise sayıları toplamaktır. **Doğru cevap: B.**
:::

:::ornek Örnek 6 — Paraleller arasındaki üçgenler
d₁ ve d₂ birbirine paralel ve aralarındaki uzaklık 8 cm olan iki doğrudur. d₂ üzerinde AB = 9 cm'lik bir doğru parçası vardır. d₁ üzerinde birbirinden farklı K, L ve M noktaları alınarak ABK, ABL ve ABM üçgenleri çiziliyor. Buna göre:

I. Üç üçgenin alanları eşittir.
II. Her birinin alanı 36 cm²'dir.
III. Üç üçgenin çevreleri eşittir.

ifadelerinden hangileri kesinlikle doğrudur?

A) Yalnız I
B) Yalnız III
C) I ve II
D) II ve III
E) I, II ve III
---
Üç üçgenin tabanı da AB = 9 cm'dir. Tepe noktaları d₁ üzerinde olduğundan AB'ye uzaklıkları paraleller arası uzaklık olan 8 cm'dir. Alanlar 9 · 8 ÷ 2 = 36 cm² ve eşittir; I ve II doğrudur. Tepe noktası kaydıkça kenarlar değişir; çevreler eşit olmak zorunda değildir, III kesin değildir. **Doğru cevap: C.**
:::

:::dikkat İkiye bölmeyi unutmayın
Üçgen alanında "÷ 2" unutulursa bulunan değer aynı taban ve yükseklikteki paralelkenarın alanıdır. Sınav seçeneklerinde bu değer hemen hemen her zaman bulunur. İşlemi bitirince "Bu sonuç, üçgeni içine alan dikdörtgenin yarısı mı?" diye kontrol edin.
:::

**Sınav ipucu:** Alanı verilen bir üçgende eksik yüksekliği bulurken önce alanı 2 ile çarpın, sonra tabana bölün. "Alan ÷ taban" işlemi yarım sonuç verir.

## 4. Yamuk ve Bileşik Şekillerin Alanı

### Yamuk
Yamuğun bir köşegeni onu iki üçgene ayırır. Bu iki üçgenin tabanları yamuğun alt ve üst tabanıdır; yükseklikleri ise yamuğun yüksekliğidir, çünkü tabanlar paraleldir. İki üçgenin alanları toplanırsa:

**Yamuğun alanı = (alt taban + üst taban) · yükseklik ÷ 2**

Bu formülü ezberlemek zorunda değilsiniz; yamuğu iki üçgene ya da bir dikdörtgen ile üçgenlere ayırarak her zaman bulabilirsiniz.

### Bileşik şekiller
L biçimli bir oda, köşesi kesilmiş bir bahçe, içinden yol geçen bir park... Bu tür şekillerde iki yol vardır:
1. **Parçalara ayır:** Şekli dikdörtgen, üçgen ve paralelkenarlara bölüp alanları topla.
2. **Büyükten çıkar:** Şekli içine alan büyük dikdörtgenin alanından eksik parçaların alanlarını çıkar.

:::ornek Örnek 7 — Bahçeden geçen eğik yol
Kenarları 20 m ve 12 m olan dikdörtgen biçimli bir bahçenin içinden, iki uzun kenarı birleştiren paralelkenar biçiminde eğik bir yol geçiyor. Yolun, bahçenin her iki uzun kenarı üzerindeki genişliği 3 m'dir. Bahçenin yol dışında kalan çimenlik kısmının alanı kaç m²'dir?

A) 36
B) 180
C) 204
D) 216
E) 240
---
Yol bir paralelkenardır: Tabanı uzun kenar üzerindeki 3 m, yüksekliği iki uzun kenar arasındaki uzaklık olan 12 m'dir. Yolun alanı 3 · 12 = 36 m². Bahçe 20 · 12 = 240 m² olduğundan çimenlik 240 − 36 = 204 m²'dir.

A seçeneği yolun alanıdır. B seçeneği yolun alanını 3 · 20 = 60 m² sanıp bahçenin uzun kenarını yükseklik gibi kullanan öğrencinin cevabıdır (240 − 60). Yolun alanı eğiklikten etkilenmez; yalnız taban ve yükseklik önemlidir. **Doğru cevap: C.**
:::

:::ornek Örnek 8 — Yamuk biçimli tarla
Paralel kenarları 18 m ve 12 m, yüksekliği 10 m olan yamuk biçimli bir bahçeye, her metrekaresine 4 fide olacak biçimde domates dikilecektir. Kaç fide gerekir?

A) 300
B) 540
C) 720
D) 1 200
E) 600
---
Yamuğun alanı (18 + 12) · 10 ÷ 2 = 30 · 10 ÷ 2 = 150 m²'dir. Fide sayısı 150 · 4 = 600'dür.

D seçeneği ikiye bölmeyi unutan öğrencinin cevabıdır (300 m² · 4). C seçeneği bahçeyi 18 m × 10 m'lik dikdörtgen sanmaktır (180 · 4). A seçeneği alanı bulduktan sonra 4 yerine 2 ile çarpan öğrencinin cevabıdır. **Doğru cevap: E.**
:::

**Sınav ipucu:** Bileşik şekillerde parçaları bulduktan sonra, kenar uzunluklarının birbirini tuttuğunu kontrol edin: L biçimli bir odada karşılıklı kenarların toplamları eşit olmalıdır.

## 5. Çember ve Daire

**Çember**, düzlemde sabit bir noktaya (merkez) eşit uzaklıktaki noktaların oluşturduğu kapalı eğridir. **Daire** ise çember ile iç bölgesinin birleşimidir. Yüzük, hulahop ve bileziğin kenarı çembere; madenî paranın yüzü, pizza ve saat kadranı daireye modeldir.

| Kavram | Tanım |
|---|---|
| Merkez (O) | Çemberin bütün noktalarına eşit uzaklıktaki nokta |
| Yarıçap (r) | Merkezi çember üzerindeki bir noktaya birleştiren parça |
| Kiriş | Uçları çember üzerinde olan herhangi bir doğru parçası |
| Çap (d) | Merkezden geçen kiriş; d = 2 · r; en uzun kiriş |
| Yay | Çemberin iki noktası arasında kalan parçası |
| Merkez açı | Köşesi merkezde, kolları yarıçap olan açı |

Bir çemberin sonsuz sayıda yarıçapı ve çapı vardır ve bunların hepsi birbirine eşittir. Her çap bir kiriştir; ama her kiriş çap değildir.

:::ornek Örnek 9 — Kavram yanılgısı yakalama
Çemberle ilgili aşağıdaki ifadelerden hangisi yanlıştır?

A) Bir çemberin sonsuz sayıda yarıçapı vardır.
B) Çapın uzunluğu yarıçapın uzunluğunun 2 katıdır.
C) Bir çemberin en uzun kirişi çaptır.
D) Bir çemberin her kirişi aynı zamanda çaptır.
E) Çemberin merkezi çemberin üzerinde değildir.
---
Kirişin iki ucunun çember üzerinde olması yeterlidir; merkezden geçmesi gerekmez. Yalnız merkezden geçen kiriş çaptır. Bu yüzden "her kiriş çaptır" yanlıştır; doğrusu "her çap bir kiriştir".

E seçeneği yanlış sanılabilir; ama merkez, çemberin iç bölgesindedir, çember çizgisinin üzerinde değildir. **Doğru cevap: D.**
:::

**Sınav ipucu:** Çember sorusunda verilen uzunluğun yarıçap mı çap mı olduğunu, okur okumaz sorunun yanına "r = ..." ya da "d = ..." diye not edin. "En uzun kiriş", "merkezden geçen kiriş" ve "çember içindeki en uzun doğru parçası" çap demektir.

## 6. Çemberin Uzunluğu ve π Sayısı

Bir ipi bardağın çevresine sarıp uzunluğunu, sonra bardağın ağız çapını ölçün. Çevreyi çapa bölün. Aynı işlemi bir tabak, bir saat ya da bir tekerlek için yapın. Bölümün her seferinde **3'ten biraz büyük**, yaklaşık 3,14 çıktığını göreceksiniz. Bu sabit sayıya **π (pi)** denir.

çemberin uzunluğu ÷ çap = π ≈ 3,14

Buradan:

**Ç = π · d = 2 · π · r**

π'nin ondalık basamakları sonsuza kadar düzensiz biçimde devam eder; bu yüzden hesaplarda yaklaşık değer kullanılır: 3,14 ya da sorunun izin verdiği durumlarda 3. Sınav soruları hangi değerin kullanılacağını parantez içinde belirtir; o değeri kullanmak zorunludur.

Önemli sonuçlar:
- Yarıçap (ya da çap) kaç katına çıkarsa çemberin uzunluğu da **o kadar** katına çıkar.
- Bir tekerlek kaymadan bir tur döndüğünde, çemberinin uzunluğu kadar yol alır. n turda alınan yol = n · Ç.
- Yarım çemberin uzunluğu π · d ÷ 2'dir; yarım daire biçimli bir şeklin çevresi istenirse **çap da eklenir**.

:::ornek Örnek 10 — Çevreden çapa
Silindir biçimli bir kalemliğin ağzının çevresi 47,1 cm ölçülüyor. Kalemliğin ağız çapı kaç cm'dir? (π = 3,14 alınız.)

A) 7,5
B) 15
C) 30
D) 44
E) 150
---
Ç = π · d olduğundan d = Ç ÷ π = 47,1 ÷ 3,14 = 15 cm.

Kontrol: 3,14 · 15 = 47,1. A seçeneği yarıçaptır; soru çapı istiyor. C seçeneği yarıçapı 15 bulup çapa geçerken 2 ile çarpan, yani formülü 2πr ile karıştıran öğrencinin cevabıdır. **Doğru cevap: B.**
:::

:::ornek Örnek 11 — Yarım daire biçimli pencere
Bir kapının üstündeki pencere yarım daire biçimindedir ve düz kenarının uzunluğu 80 cm'dir. Pencerenin tüm kenarlarına (eğri kenar ve düz kenar) şerit yapıştırılacaktır. Kaç cm şerit gerekir? (π = 3 alınız.)

A) 120
B) 160
C) 200
D) 240
E) 320
---
Düz kenar yarım dairenin çapıdır: d = 80 cm. Eğri kenar yarım çemberdir: π · d ÷ 2 = 3 · 80 ÷ 2 = 120 cm. Toplam şerit 120 + 80 = 200 cm.

A seçeneği düz kenarı eklemeyi unutan öğrencinin cevabıdır. D seçeneği tam çemberin uzunluğudur. E seçeneği 80'i yarıçap sanıp tam çember almaktan doğabilir (2 · 3 · 80 ÷ 2 + 80). **Doğru cevap: C.**
:::

:::dikkat Çap mı, yarıçap mı?
Formülde 2 · π · r yazıyorsa r yarıçaptır; π · d yazıyorsa d çaptır. Çapı r yerine koyan öğrenci sonucu iki katı bulur. Tersine, yarıçapı d yerine koyan öğrenci sonucu yarı bulur. Sınavdaki çeldiricilerin büyük çoğunluğu doğru cevabın tam 2 katı ya da tam yarısıdır; bunu bilirseniz kontrol etmek kolaylaşır.
:::

**Sınav ipucu:** Tekerlek ve tur sorularında "bir tur = çemberin uzunluğu" eşitliğini yazın, sonra birimleri eşitleyin. Yol metreyle, yarıçap santimetreyle verilmişse sonuçta 100 kat hata yapmamak için birimi en başta çevirin.

## 7. Merkez Açı ve Gördüğü Yay

Köşesi çemberin merkezinde olan açıya **merkez açı** denir. Merkez açının kolları çemberi iki noktada keser; bu iki nokta arasında, açının içinde kalan çember parçası açının **gördüğü yaydır**.

Tam açı 360° olduğundan bütün çember 360°'lik merkez açının gördüğü yaydır. Bir merkez açı tam açının hangi kesri ise, gördüğü yay da çemberin o kesridir:

**yay uzunluğu = Ç · merkez açı ÷ 360°**

| Merkez açı | Çemberin kesri |
|---|---|
| 30° | 1/12 |
| 45° | 1/8 |
| 60° | 1/6 |
| 90° | 1/4 (çeyrek çember) |
| 120° | 1/3 |
| 180° | 1/2 (yarım çember) |

Saat kadranı bu ilişkinin hazır bir modelidir: Yelkovan 60 dakikada 360° döner; her dakikada 6°, 5 dakikada 30°, 15 dakikada 90°, 20 dakikada 120°'lik merkez açı tarar.

:::ornek Örnek 12 — Pasta dilimi
Yarıçapı 16 cm olan daire biçimli bir pasta, merkez açısı 45° olan dilimlere bölünüyor. Bir dilimin kenarındaki kremalı yayın uzunluğu kaç cm'dir? (π = 3 alınız.)

A) 12
B) 6
C) 8
D) 16
E) 24
---
Pastanın çevresi 2 · 3 · 16 = 96 cm'dir. 45°, 360°'nin 1/8'idir; dilimin yayı 96 ÷ 8 = 12 cm'dir.

B seçeneği çapı yarıçap yerine 8 alan (16'yı çap sanan) öğrencinin cevabıdır: 2 · 3 · 8 ÷ 8 = 6. E seçeneği ise 1/4 almak gibi yanlış bir kesirle hesaplamaktan doğar. **Doğru cevap: A.**
:::

**Sınav ipucu:** Merkez açı sorusunda önce açının 360°'nin kaçta kaçı olduğunu sadeleştirerek bulun (45° → 1/8). Sonra çember uzunluğunu bu kesirle çarpın. Önce kesir, sonra çarpım; büyük sayılarla uğraşmazsınız.

## 8. Dikdörtgenler Prizmasının Hacmi, Hacim ve Sıvı Ölçüleri

**Hacim**, bir cismin uzayda kapladığı yerin büyüklüğüdür ve **birim küplerle** ölçülür. 1 cm³, ayrıtı 1 cm olan küpün hacmidir.

Dikdörtgenler prizmasını birim küplerle dolduralım: Taban katına en · boy kadar küp sığar (bu, taban alanıdır). Yükseklik kadar kat olduğundan:

**Dikdörtgenler prizmasının hacmi = en · boy · yükseklik = taban alanı · yükseklik**

**Küpün hacmi = ayrıt · ayrıt · ayrıt**

### Hacim birimleri
Hacim birimleri **biner biner** büyür, çünkü üç boyut vardır (10 · 10 · 10 = 1 000):

| Dönüşüm | Değer |
|---|---|
| 1 dm³ | 1 000 cm³ |
| 1 m³ | 1 000 dm³ = 1 000 000 cm³ |

### Sıvı ölçüleri
Sıvıların hacmi genellikle litre (L) ve mililitre (mL) ile ölçülür.

| Sıvı ölçüsü | Hacim karşılığı |
|---|---|
| 1 L | 1 dm³ = 1 000 cm³ |
| 1 mL | 1 cm³ |
| 1 000 L | 1 m³ |

Bu tablo, "akvaryum kaç litre?" ve "depo kaç günde boşalır?" sorularının anahtarıdır.

Not: Dikdörtgenler prizmasının hacmi, ortaokul matematik programlarında yer alan bir konudur; güncel Maarif programında hangi sınıf ve temada işlendiği kaynaklara göre farklılık gösterebilir. Okulunuzda bu konunun Bursluluk sınavı tarihinden önce işlenip işlenmediğini öğretmeninize sorun; işlenmişse sorular bu bölümdeki tiplerde gelir.

:::ornek Örnek 13 — Kutuya küp yerleştirme
İç ölçüleri 12 cm × 8 cm × 6 cm olan dikdörtgenler prizması biçimindeki bir kutu, ayrıtı 2 cm olan küp biçimli şekerlerle boşluk kalmadan doldurulacaktır. Kutuya kaç şeker sığar?

A) 24
B) 48
C) 144
D) 72
E) 576
---
Her ayrıt boyunca kaç şeker sığdığını bulalım: 12 ÷ 2 = 6, 8 ÷ 2 = 4, 6 ÷ 2 = 3. Toplam 6 · 4 · 3 = 72 şeker. Hacimle kontrol: Kutu 576 cm³, bir şeker 2 · 2 · 2 = 8 cm³; 576 ÷ 8 = 72.

E seçeneği kutunun hacmidir. C seçeneği şekerin hacmini 4 cm³ sanmaktır (2 · 2); şeker bir küptür ve hacmi 8 cm³'tür. **Doğru cevap: D.**
:::

:::ornek Örnek 14 — Metreküpten litreye
Bir su deposunun hacmi 0,75 m³'tür. Depo kaç litre su alır?

A) 7,5
B) 75
C) 7 500
D) 75 000
E) 750
---
1 m³ = 1 000 dm³ ve 1 dm³ = 1 L olduğundan 1 m³ = 1 000 L'dir. 0,75 m³ = 0,75 · 1 000 = 750 L.

B seçeneği alan birimi gibi 100 ile çarpmaktır. C seçeneği 10 000 ile çarpmaktır. **Doğru cevap: E.**
:::

:::ornek Örnek 15 — Depo kaç günde biter?
İç ölçüleri 2 m × 1,5 m × 1 m olan dikdörtgenler prizması biçimindeki bir su deposunun yarısı doludur. Bu depodan her gün 150 L su kullanılırsa depodaki su kaç günde biter?

A) 5
B) 10
C) 20
D) 15
E) 100
---
Deponun hacmi 2 · 1,5 · 1 = 3 m³ = 3 000 L'dir. Yarısı 1 500 L'dir. 1 500 ÷ 150 = 10 gün.

C seçeneği deponun tamamen dolu olduğunu düşünen öğrencinin cevabıdır (3 000 ÷ 150). A seçeneği yarıyı iki kez almaktır. **Doğru cevap: B.**
:::

**Sınav ipucu:** Hacim sorularında ölçüler cm ise sonucu cm³ olarak bulup en sonda 1 000'e bölerek litreye çevirin; ölçüler m ise m³'ü 1 000 ile çarparak litreye geçin. Su yüksekliği sorularında ise "eklenen hacim ÷ taban alanı = yükseklik artışı" ilişkisini kullanın.

## 9. Özet Tablo

| Konu | Formül / Kural |
|---|---|
| Alan birimleri | Her basamak 100 kat; 1 m² = 10 000 cm² |
| Arazi ölçüleri | 1 ar = 100 m²; 1 dekar = 1 000 m²; 1 hektar = 10 000 m² |
| Dikdörtgen | a · b |
| Paralelkenar | taban · yükseklik |
| Üçgen | taban · yükseklik ÷ 2 |
| Yamuk | (alt taban + üst taban) · yükseklik ÷ 2 |
| Çember uzunluğu | Ç = 2 · π · r = π · d; π ≈ 3,14 |
| Yay uzunluğu | Ç · merkez açı ÷ 360° |
| Prizma hacmi | en · boy · yükseklik |
| Hacim birimleri | Her basamak 1 000 kat; 1 L = 1 dm³; 1 mL = 1 cm³ |
| Büyüme | Uzunluk 2 kat → çevre 2 kat, alan 4 kat, hacim 8 kat |

:::akilda Akılda kalsın
- Uzunluk 10, alan 100, hacim 1 000: Boyut sayısı kadar 10 çarpılır.
- Yükseklik daima tabana diktir; eğik kenar yükseklik değildir.
- Üçgen, paralelkenarın yarısıdır: ÷ 2'yi unutmayın.
- Çember ÷ çap = π; Ç = π · d.
- Yay = çemberin "açı ÷ 360" kadarı.
- Prizma = taban alanı · yükseklik; 1 L = 1 dm³.
:::

**Sınav ipucu:** Sınavdan önce bu tabloyu kendi el yazınızla bir kez daha yazın; özellikle birim dönüşümlerini yazarak öğrenmek, ezberlemekten çok daha kalıcıdır.

## 10. Sınava Hazırlık: Soru Tipleri ve Stratejiler

Bu konudan gelen sorular genellikle şu tiplerdedir:

1. **Birim dönüşümü:** m² ↔ cm², hektar ↔ dekar, m³ ↔ L. Seçeneklerde 10, 100 ve 1 000 katı hatalı değerler bulunur.
2. **Uygun birim seçimi:** Bir yüzeyin ya da hacmin hangi birimle ölçülmesinin uygun olduğu.
3. **Paralelkenar ve üçgen alanı:** Doğru yüksekliği seçme, eksik yüksekliği bulma, aynı alanlı şekiller.
4. **Bileşik şekil ve maliyet:** L biçimli oda, bahçe yolu, fayans ve halı problemleri.
5. **Çember kavramları:** Yarıçap, çap, kiriş, yay; çember ile daire ayrımı.
6. **Çember uzunluğu:** Tekerlek turları, pist, yarım daire biçimli şekillerin çevresi.
7. **Merkez açı ve yay:** Pasta dilimi, saat yelkovanı, salıncak hareketi.
8. **Hacim ve sıvı:** Akvaryum, depo, kutuya küp yerleştirme, su yüksekliği.
9. **"Kaç katına çıkar?" soruları:** Uzunluk, alan ve hacmin büyüme oranlarının karşılaştırılması.

### Strateji önerileri
- **Şekli çizin ve ölçüleri yazın:** Sözle anlatılan oda, bahçe ya da pist için kaba bir taslak, hangi uzunluğun neye karşılık geldiğini netleştirir.
- **Birimleri en başta eşitleyin:** Hesaplamaya başlamadan önce bütün ölçüleri aynı birime çevirin.
- **Yükseklik kontrolü:** Kullandığınız uzunluk tabana dik mi?
- **Yarı mı, iki katı mı?** Üçgen ve çember sorularında çeldiriciler çoğu zaman doğru cevabın yarısı ya da iki katıdır; sonucunuzu bu gözle kontrol edin.
- **Ne soruluyor?** Toplam mı, kalan mı, artış mı, yeni değer mi? Su yüksekliği sorularında "artış" ile "yeni yükseklik" farklıdır.

**Sınav ipucu:** Bu konunun soruları uzun metinli olsa da işlem sayısı azdır. Metni okurken verilen her sayının yanına ne olduğunu (r, d, taban, yükseklik, L, m²) not edin; doğru etiketlenmiş sayılar sizi doğru formüle götürür.

:::dayanak Kaynak ve dayanak
Bu anlatım, Millî Eğitim Bakanlığı Türkiye Yüzyılı Maarif Modeli Ortaokul Matematik Dersi Öğretim Programı'nın (2024) 6. sınıf "Geometrik Nicelikler" teması (uzunluk ve alan ölçme birimleri arasındaki ilişki; dikdörtgenin alanından yola çıkarak paralelkenar ve üçgenin alanı; alan problemleri; çemberin uzunluğu ile çap uzunluğu arasındaki ilişki ve π; çemberde merkez açı ve gördüğü yay) esas alınarak özgün olarak hazırlanmıştır. Yamuğun alanı, alan problemleri kapsamında şeklin üçgenlere ayrılmasıyla ele alınmıştır. Dikdörtgenler prizmasının hacmi, hacim ve sıvı ölçü birimleri ortaokul matematik programlarında yer alan konulardır; güncel programdaki sınıf ve tema yerleşimi kaynaklara göre farklılık gösterebileceğinden ilgili bölümde not düşülmüştür. Bursluluk sınavında (İOKBS) soruların öğrencinin okuduğu sınıfın programından, sınav tarihine kadar işlenen konulardan geldiği dikkate alınmıştır. Öğrenme çıktılarının resmî metni ve sınırları için MEB'in güncel öğretim programı esas alınmalıdır.
:::
