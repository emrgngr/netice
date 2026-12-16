:::bilgi Bu konuda neler öğreneceksiniz?
- Birinci dereceden bir bilinmeyenli denklemleri çözme (parantezli ve paydalı denklemler dahil)
- Sözel problemleri denkleme dönüştürme
- Koordinat sistemi: eksenler, orijin, sıralı ikili, apsis ve ordinat
- Doğrusal ilişki: bir değişkenin diğerine bağlı olarak nasıl değiştiğini tablo ve denklemle ifade etme
- Doğrusal denklemlerin grafiğini çizme; eksenleri kestiği noktalar; x = a ve y = b doğruları
- Gerçek yaşam durumları için denklem, tablo ve grafik oluşturma ve yorumlama
- Eğim: dikliğin ölçüsü, iki noktadan eğim hesaplama, eğimin işareti ve denklemle ilişkisi
:::

## 1. Birinci Dereceden Bir Bilinmeyenli Denklemler

### Denklem ve çözüm

İçinde bilinmeyen bulunan ve bilinmeyenin yalnızca bazı değerleri için doğru olan eşitliklere **denklem** denir. Bilinmeyenin üssü 1 ise denklem **birinci derecedendir**: 3x − 7 = 11, 2(x + 1) = x + 9 gibi. Genel biçimi ax + b = 0'dır (a ≠ 0). Denklemi doğru yapan sayıya **denklemin çözümü** ya da **kökü** denir.

Denklemi bir terazi gibi düşünebiliriz: iki kefe dengededir. Dengeyi bozmamak için bir kefeye ne yapıyorsak diğerine de aynısını yaparız.

- İki tarafa aynı sayı eklenebilir ya da iki taraftan aynı sayı çıkarılabilir.
- İki taraf sıfırdan farklı aynı sayıyla çarpılabilir ya da bölünebilir.

Bir terimin eşitliğin diğer tarafına "işaret değiştirerek geçmesi" bu kuralların kısa yoludur: x + 5 = 12 → x = 12 − 5.

### Çözüm adımları

1. Parantez varsa dağılma özelliğiyle açılır.
2. Payda varsa iki taraf paydaların EKOK'u ile çarpılır.
3. Bilinmeyenli terimler bir tarafa, sabit terimler diğer tarafa toplanır.
4. Bilinmeyenin katsayısına bölünür.
5. Bulunan değer denklemde yerine yazılarak kontrol edilir.

Örnek: 4(x − 2) = 2x + 6 → 4x − 8 = 2x + 6 → 2x = 14 → x = 7. Kontrol: 4 · 5 = 20 ve 14 + 6 = 20 ✓

:::ornek Örnek 1 — Paydalı denklem
(2x − 1)/3 − (x − 2)/4 = 1

denkleminin çözümü kaçtır?

A) 2
B) 3
C) 4
D) 5
E) 6
---
**1. adım:** Paydaların EKOK'u 12'dir; her terim (sağ taraf da) 12 ile çarpılır: 4(2x − 1) − 3(x − 2) = 12.

**2. adım:** Parantezler açılır; ikinci parantezin önündeki eksi iki terimi de etkiler: 8x − 4 − 3x + 6 = 12.

**3. adım:** 5x + 2 = 12 → 5x = 10 → x = 2. **Doğru cevap: A.**

**Kontrol:** (2 · 2 − 1)/3 − (2 − 2)/4 = 3/3 − 0 = 1 ✓

En sık hata, −3 · (−2) = +6 yerine −6 yazmaktır: 5x − 10 = 12 → x = 22/5 bulunur ve seçeneklerde yoktur. Bir başka hata, sağ taraftaki 1'i 12 ile çarpmayı unutmaktır: 5x + 2 = 1 → x = −1/5. Cevabınız seçeneklerde yoksa önce bu iki noktayı kontrol edin.
:::

:::ornek Örnek 2 — Paydalı denklem ve kontrol
(x + 1)/2 − (x − 3)/5 = 5

denkleminin çözümü kaçtır?

A) 5
B) 7
C) 9
D) 11
E) 13
---
**1. adım:** EKOK(2, 5) = 10; her terim 10 ile çarpılır: 5(x + 1) − 2(x − 3) = 50.

**2. adım:** 5x + 5 − 2x + 6 = 50 → 3x + 11 = 50 → 3x = 39 → x = 13. **Doğru cevap: E.**

**Kontrol:** 14/2 − 10/5 = 7 − 2 = 5 ✓

Sık yapılan hata −2 · (−3) = +6 yerine −6 yazmaktır: 3x − 1 = 50 → x = 17 bulunur ve seçeneklerde yoktur. Bulduğunuz değeri her zaman denklemde yerine yazın; kontrol, işaret hatalarını yakalamanın en güvenilir yoludur.
:::

**Sınav ipucu:** LGS'de denklem çoğunlukla tek başına değil, bir problemin içinde gelir. Denklemi kurduktan sonra çözüm genellikle kısa sürer; asıl puan, denklemi doğru kurmakta ve bulunan değeri kontrol etmekte kazanılır.

## 2. Problemleri Denkleme Dönüştürme

Sözel bir durumu denkleme çevirmek için şu sıra izlenir:

1. Bilinmeyen nicelik belirlenir ve x ile gösterilir.
2. Diğer nicelikler x cinsinden yazılır.
3. Soruda verilen eşitlik bilgisi (toplam, fark, eşit olma) denklem olarak kurulur.
4. Denklem çözülür ve soruda **istenen** nicelik bulunur.

| Sözel ifade | Cebirsel karşılık |
|---|---|
| Bir sayının 3 katının 5 fazlası | 3x + 5 |
| Bir sayının 4 eksiğinin yarısı | (x − 4)/2 |
| Ardışık üç tam sayının toplamı | x + (x + 1) + (x + 2) |
| A'nın parası B'nin 2 katından 10 TL az | A = 2B − 10 |

:::ornek Örnek 3 — Tarife karşılaştırma
Bir spor salonunda iki üyelik seçeneği vardır:

- Seçenek 1: Kayıt ücreti 300 TL, her giriş 40 TL.
- Seçenek 2: Kayıt ücreti yok, her giriş 70 TL.

Bir ay içinde kaç girişte iki seçenek için ödenen tutar eşit olur?

A) 6
B) 8
C) 10
D) 12
E) 15
---
x giriş için Seçenek 1: 300 + 40x; Seçenek 2: 70x.

300 + 40x = 70x → 300 = 30x → x = 10. **Doğru cevap: C.**

Kontrol: 300 + 400 = 700 ve 70 · 10 = 700 ✓. 10'dan az girişte Seçenek 2, 10'dan fazla girişte Seçenek 1 daha ucuzdur. Bu yorum LGS'de çoğunlukla ikinci bir soruyla sorulur.
:::

:::ornek Örnek 4 — Kenar uzunluğu problemi
Bir dikdörtgenin uzun kenarı kısa kenarının 2 katından 3 cm azdır. Dikdörtgenin çevresi 54 cm olduğuna göre uzun kenarı kaç cm'dir?

A) 10
B) 13
C) 15
D) 17
E) 20
---
Kısa kenar x olsun; uzun kenar 2x − 3.

Çevre: 2(x + 2x − 3) = 54 → 2(3x − 3) = 54 → 3x − 3 = 27 → x = 10.

Uzun kenar 2 · 10 − 3 = 17 cm. **Doğru cevap: D.**

A seçeneği kısa kenarda durmaktır; soruda uzun kenar istenmektedir. Kontrol: 2(10 + 17) = 54 ✓
:::

:::dikkat Sık yapılan hata: İstenmeyen niceliği cevap vermek
Denklemde bulduğunuz x, çoğu zaman sorunun cevabı değildir. Yaş probleminde x çocuğun yaşı, soru annenin yaşını; kenar probleminde x kısa kenar, soru uzun kenarı istiyor olabilir. Çözümün son satırında soru kökünü yeniden okuyun.
:::

**Sınav ipucu:** Sabit ücret ve birim ücret içeren iki seçenek karşılaştırıldığında eşitlik noktası "farkların oranı"dır: sabit ücret farkı / birim ücret farkı. Örnek 3'te 300 / (70 − 40) = 10.

## 3. Koordinat Sistemi

Aynı düzlemde, başlangıç noktalarında dik kesişen iki sayı doğrusunun oluşturduğu sisteme **koordinat sistemi** denir.

- Yatay sayı doğrusu **x ekseni** (apsisler ekseni), düşey sayı doğrusu **y ekseni** (ordinatlar ekseni)dir.
- İki eksenin kesiştiği nokta **orijin**dir ve O(0, 0) ile gösterilir.
- Düzlemdeki her nokta (x, y) **sıralı ikilisiyle** gösterilir. İlk bileşen **apsis** (yatay konum), ikinci bileşen **ordinat** (düşey konum)dur.

A(3, −2) noktasını bulmak için orijinden sağa 3 birim, sonra aşağı 2 birim gidilir. Sıralama önemlidir: (3, −2) ile (−2, 3) farklı noktalardır.

### Eksenler üzerindeki noktalar

| Nokta nerede? | Biçimi | Örnek |
|---|---|---|
| x ekseni üzerinde | (a, 0) | (5, 0), (−2, 0) |
| y ekseni üzerinde | (0, b) | (0, 4), (0, −7) |
| Orijinde | (0, 0) | — |

Eksenler düzlemi dört bölgeye ayırır. Sağ üst bölgede iki bileşen de pozitif, sol üst bölgede apsis negatif ve ordinat pozitif, sol alt bölgede ikisi de negatif, sağ alt bölgede apsis pozitif ve ordinat negatiftir. Eksenler üzerindeki noktalar hiçbir bölgeye ait değildir.

:::ornek Örnek 5 — Koordinat düzleminde şekil
Koordinat düzleminde bir dikdörtgenin üç köşesi A(−3, 2), B(5, 2) ve C(5, −4) noktalarıdır.

Bu dikdörtgenin dördüncü köşesinin koordinatları ve alanı sırasıyla aşağıdakilerden hangisidir?

A) (−3, −4) ve 48
B) (−4, −3) ve 48
C) (−3, −4) ve 28
D) (3, −4) ve 48
E) (−3, 4) ve 14
---
A ile B'nin ordinatı aynı (2) olduğundan AB yataydır: uzunluğu 5 − (−3) = 8 birim.

B ile C'nin apsisi aynı (5) olduğundan BC düşeydir: uzunluğu 2 − (−4) = 6 birim.

Dördüncü köşe D, A'nın altında ve C'nin solunda olmalıdır: apsisi A'nınki (−3), ordinatı C'ninki (−4). D(−3, −4).

Alan = 8 · 6 = 48 birimkare. **Doğru cevap: A.**

B seçeneği sıralı ikilide bileşenlerin yer değiştirmesidir; C seçeneği alan yerine çevrenin (2 · (8 + 6) = 28) yazılmasıdır.
:::

**Sınav ipucu:** Koordinat düzleminde aynı apsise sahip iki nokta arasındaki uzaklık ordinatların farkı, aynı ordinata sahip iki nokta arasındaki uzaklık apsislerin farkıdır. Negatif sayılarda farkı alırken "büyükten küçüğü" çıkarın: 2 − (−4) = 6.

## 4. Doğrusal İlişkiler: Tablo ve Denklem

İki değişkenden biri düzenli olarak arttığında diğeri de **hep aynı miktarda** artıyor ya da azalıyorsa aralarında **doğrusal ilişki** vardır.

Örnek: Bir bitkinin boyu başlangıçta 5 cm ve her hafta 2 cm uzuyor.

| Hafta (x) | 0 | 1 | 2 | 3 | 4 |
|---|---|---|---|---|---|
| Boy (y) | 5 | 7 | 9 | 11 | 13 |

x her 1 arttığında y 2 artıyor. Bu ilişki **y = 2x + 5** denklemiyle yazılır. Denklemde:

- **2**, x 1 arttığında y'nin değişim miktarıdır (birim başına değişim, ileride eğim diyeceğiz).
- **5**, x = 0 iken y'nin değeridir (başlangıç değeri).

### Tablodan denklem kurma

1. x'in 1 artışına karşılık y'nin değişim miktarını bulun: m.
2. x = 0 iken y'nin değerini bulun: n. Tabloda x = 0 yoksa, bilinen bir noktadan geriye hesaplayın.
3. Denklem: y = mx + n.

Tabloda x düzenli 1'er artmıyorsa (örneğin 2, 5, 8) önce y'deki değişimi x'teki değişime bölün.

### Doğrusal olmayan ilişkiler

Karenin kenarı ile alanı (1, 4, 9, 16…), her gün ikiye katlanan bakteri sayısı (2, 4, 8, 16…) doğrusal değildir; çünkü artışlar sabit değildir.

:::ornek Örnek 6 — Tablodan denklem
Bir otoparkın ücret tablosunda araç kalış süresi ve ödenen ücret şöyle verilmiştir: 2 saat için 50 TL, 4 saat için 80 TL, 6 saat için 110 TL, 8 saat için 140 TL.

Süre x saat, ücret y TL olduğuna göre bu ilişkiyi gösteren denklem aşağıdakilerden hangisidir?

A) y = 15x + 20
B) y = 30x + 20
C) y = 25x
D) y = 15x + 50
E) y = 20x + 15
---
Süre 2 saat arttığında ücret 30 TL artıyor; 1 saatlik artış 30/2 = 15 TL'dir: m = 15.

x = 2 için y = 50 → 50 = 15 · 2 + n → n = 20.

Denklem y = 15x + 20. Kontrol: x = 8 için 120 + 20 = 140 ✓. **Doğru cevap: A.**

B seçeneği x'teki artışın 2 olduğunun gözden kaçırılmasıdır. C seçeneği ilişkinin orantılı sanılmasıdır: 50/2 = 25 ama 80/4 = 20; oran sabit değil, ilişki orantılı değildir.
:::

**Sınav ipucu:** "Doğru orantı" ile "doğrusal ilişki" farklıdır. Doğru orantıda grafik orijinden geçer (y = mx). Sabit bir başlangıç ücreti varsa ilişki doğrusaldır ama orantılı değildir; bu ayrım LGS'de sık yoklanır.

## 5. Doğrusal Denklemlerin Grafiği

y = mx + n biçimindeki her denklemin grafiği bir **doğrudur**. Bir doğruyu çizmek için iki nokta yeterlidir; üçüncü bir nokta kontrol için kullanılır.

### Eksenleri kestiği noktalar

En pratik iki nokta, doğrunun eksenleri kestiği noktalardır:

- **y eksenini kestiği nokta:** x = 0 yazılır. y = 2x − 6 için y = −6 → (0, −6).
- **x eksenini kestiği nokta:** y = 0 yazılır. 0 = 2x − 6 → x = 3 → (3, 0).

Bu iki nokta işaretlenip birleştirilerek doğru çizilir.

### Özel doğrular

| Denklem | Doğru | Özellik |
|---|---|---|
| y = b | x eksenine paralel (yatay) | (0, b)'den geçer; eğimi 0 |
| x = a | y eksenine paralel (düşey) | (a, 0)'dan geçer; eğimi tanımsız |
| y = mx | Orijinden geçer | Doğru orantı |
| y = 0 | x ekseninin kendisi | — |
| x = 0 | y ekseninin kendisi | — |

### Bir noktanın doğru üzerinde olması

Bir nokta bir doğrunun üzerindeyse koordinatları doğrunun denklemini sağlar. (2, 1) noktası y = 3x − 5 doğrusu üzerindedir; çünkü 3 · 2 − 5 = 1'dir.

:::ornek Örnek 7 — Eksenlerle oluşan üçgen
3x + 4y = 24 doğrusu ile koordinat eksenleri arasında kalan üçgensel bölgenin alanı kaç birimkaredir?

A) 12
B) 24
C) 36
D) 48
E) 72
---
**x = 0 için:** 4y = 24 → y = 6 → (0, 6).

**y = 0 için:** 3x = 24 → x = 8 → (8, 0).

Doğru, eksenlerle dik kenarları 8 ve 6 birim olan bir dik üçgen oluşturur. Alan = (8 · 6)/2 = 24 birimkare. **Doğru cevap: B.**

D seçeneği dik üçgenin alanında 2'ye bölmenin unutulmasıdır. Denklem y = mx + n biçiminde verilmese de eksenleri kestiği noktalar aynı yolla bulunur.
:::

:::dikkat Sık yapılan hata: x = a ile y = b doğrularını karıştırmak
x = 3 doğrusu "x'i 3 olan bütün noktalar"dır: (3, 0), (3, 5), (3, −2)… Bu noktalar alt alta dizilir; doğru düşeydir, y eksenine paraleldir. y = 3 doğrusu ise yatay, x eksenine paraleldir. Ezber yerine iki nokta yazıp konumlarını düşünün.
:::

**Sınav ipucu:** Grafiği sözle verilen sorularda (LGS'de şekil yerine metinle de anlatılabilir) eksenlerin hangi niceliği gösterdiğini ve birimlerini önce not edin. Sonra doğrunun geçtiği iki noktayı sıralı ikili olarak yazın.

## 6. Eğim: Dikliğin Ölçüsü

Günlük yaşamda yokuşların, rampaların, çatıların ne kadar dik olduğundan söz ederiz. Matematikte dikliği **eğim** ile ölçeriz:

**Eğim = dikey değişim / yatay değişim**

Bir rampa yatayda 10 m ilerlerken 2 m yükseliyorsa eğimi 2/10 = 1/5'tir. Başka bir rampa yatayda 10 m ilerlerken 3 m yükseliyorsa eğimi 3/10'dur ve birinciden daha diktir.

### İki noktadan geçen doğrunun eğimi

A(x₁, y₁) ve B(x₂, y₂) noktalarından geçen doğrunun eğimi:

m = (y₂ − y₁) / (x₂ − x₁)

Örnek: A(2, 3) ve B(6, 11) → m = (11 − 3)/(6 − 2) = 8/4 = 2.

Hangi noktanın "birinci" alındığı sonucu değiştirmez; ama pay ve paydada aynı sıra korunmalıdır: (3 − 11)/(2 − 6) = −8/−4 = 2.

### Eğim ve doğrunun denklemi

y = mx + n denkleminde **m eğimdir**. Çünkü x 1 arttığında y tam olarak m kadar değişir. n ise doğrunun y eksenini kestiği noktanın ordinatıdır.

- y = 3x − 1 → eğim 3
- y = −2x + 5 → eğim −2
- y = 7 → eğim 0
- 2y = 6x + 4 → önce y yalnız bırakılır: y = 3x + 2 → eğim 3

### Eğimin işareti

| Eğim | Doğrunun görünümü (soldan sağa) | Örnek |
|---|---|---|
| Pozitif | Yükselir | y = 2x |
| Negatif | Alçalır | y = −x + 4 |
| Sıfır | Yatay | y = 5 |
| Tanımsız | Düşey | x = 3 |

Eğimin **mutlak değeri** büyüdükçe doğru dikleşir: y = −4x doğrusu y = x doğrusundan daha diktir (ama alçalan yönde).

:::ornek Örnek 8 — İki noktadan eğim
Koordinat düzleminde A(−2, 7) ve B(4, −5) noktalarından geçen doğrunun eğimi kaçtır?

A) −3
B) −2
C) −1/2
D) 1/2
E) 2
---
m = (−5 − 7)/(4 − (−2)) = −12/6 = −2. **Doğru cevap: B.**

Doğru A'dan B'ye giderken (soldan sağa) alçaldığı için eğim negatif olmalıdır; bu ön tahmin D ve E'yi hemen eler. C seçeneği pay ile paydanın yer değiştirmesidir.
:::

:::ornek Örnek 9 — Gerçek yaşamda eğim karşılaştırma
Üç farklı rampanın ölçüleri şöyledir:

- K rampası: yatayda 8 m ilerleyip 1 m yükseliyor.
- L rampası: yatayda 15 m ilerleyip 2 m yükseliyor.
- M rampası: yatayda 20 m ilerleyip 3 m yükseliyor.

Rampaların dikliklerinin büyükten küçüğe sıralanışı aşağıdakilerden hangisidir?

A) K, L, M
B) M, L, K
C) M, K, L
D) L, M, K
E) K, M, L
---
Eğimler: K: 1/8 = 0,125; L: 2/15 ≈ 0,133; M: 3/20 = 0,15.

Büyükten küçüğe: M (0,15) > L (0,133) > K (0,125). **Doğru cevap: B.**

Kesirleri karşılaştırmak için ondalık yazılabilir ya da paydalar eşitlenebilir (EKOK 120: 15/120, 16/120, 18/120). A seçeneği yalnızca yatay uzunluklara bakıp "kısa rampa daha diktir" diye düşünmekten doğar.
:::

:::ornek Örnek 10 — Denklemden eğim ve yorum
Aşağıdaki doğrulardan hangisi diğerlerine göre farklı yönde eğimlidir?

A) y = 2x − 3
B) 3y = x + 6
C) y − 4x = 1
D) 2y + 6x = 10
E) y = (1/3)x
---
Her denklemi y = mx + n biçimine getirelim:

- A: m = 2
- B: y = (1/3)x + 2 → m = 1/3
- C: y = 4x + 1 → m = 4
- D: 2y = −6x + 10 → y = −3x + 5 → m = −3
- E: m = 1/3

Yalnızca D'nin eğimi negatiftir; diğerleri pozitif eğimlidir. **Doğru cevap: D.**

Denklem y yalnız bırakılmadan okunursa D'deki 6x terimi pozitif sanılabilir; terim eşitliğin diğer tarafına geçince işaret değiştirir.
:::

:::dikkat Sık yapılan hata: Eğimi ters hesaplamak ya da sabit terimle karıştırmak
Eğim "dikey bölü yatay"dır; yatay bölü dikey değil. y = 2x + 7 doğrusunda eğim 7 değil 2'dir; 7, doğrunun y eksenini kestiği yeri gösterir ve dikliği etkilemez. y = 2x + 7 ile y = 2x − 100 aynı diklikte, paralel doğrulardır.
:::

**Sınav ipucu:** Eğim hesaplamadan önce doğrunun yükselip yükselmediğini düşünün; işareti önceden tahmin etmek, işaret hatalarını sıfıra indirir. Rampa, yokuş, merdiven sorularında eğim her zaman "yükseklik / yatay uzunluk"tur.

## 7. Gerçek Yaşamda Doğrusal İlişkiler: Denklem, Tablo ve Grafik

LGS'nin en sevdiği bağlam, bir durumun tablo, denklem ve grafik arasında taşınmasıdır. Gerçek yaşam grafiklerinde:

- **Eğim** birim başına değişimdir: km başına ücret, saatteki hız, dakikada boşalan su miktarı, haftalık büyüme.
- **y eksenini kestiği nokta** başlangıç değeridir: açılış ücreti, depodaki ilk su, fidanın ilk boyu.
- **x eksenini kestiği nokta** çoğu zaman "bitme" anıdır: deponun boşalması, mumun tükenmesi.
- **İki doğrunun kesiştiği nokta**, iki durumun eşitlendiği andır: iki tarifenin aynı ücreti verdiği kullanım, iki aracın yan yana geldiği zaman.

:::ornek Örnek 11 — Grafik metinle verilmiş
Bir su deposundan su boşaltılmaktadır. Depodaki su miktarının zamana göre değişimini gösteren doğrusal grafik, düşey ekseni (0, 480) noktasında, yatay ekseni (32, 0) noktasında kesmektedir. Yatay eksen dakikayı, düşey eksen litreyi göstermektedir.

Buna göre aşağıdakilerden hangisi **yanlıştır**?

A) Depoda başlangıçta 480 litre su vardır.
B) Depodan her dakika 15 litre su boşalmaktadır.
C) Depo 32 dakikada boşalır.
D) 12. dakikanın sonunda depoda 300 litre su kalır.
E) Grafiğin eğimi 15'tir.
---
Eğim = (0 − 480)/(32 − 0) = −15. Denklem: y = −15x + 480.

- A: x = 0 için y = 480 ✓
- B: Eğimin mutlak değeri 15; her dakika 15 L azalır ✓
- C: y = 0 için x = 32 ✓
- D: y = −15 · 12 + 480 = 300 ✓
- E: Eğim 15 değil **−15**'tir; su azaldığı için eğim negatiftir. ✗

**Doğru cevap: E.**

Günlük dilde "dakikada 15 litre boşalıyor" denir ama grafiğin eğimi azalmayı gösterdiği için negatiftir. Olumsuz kökte her seçeneği tek tek kontrol etmek gerekir.
:::

:::ornek Örnek 12 — İki doğrunun kesişimi
Ece ile Can aynı noktadan aynı yöne doğru yürümeye başlıyor. Ece 10 dakika önce yola çıkmıştır ve dakikada 60 m yürümektedir. Can, Ece'den 10 dakika sonra yola çıkıyor ve dakikada 80 m yürüyor.

Can yola çıktıktan kaç dakika sonra Ece'ye yetişir?

A) 20
B) 25
C) 30
D) 35
E) 40
---
Can'ın yola çıktığı andan itibaren geçen süre t dakika olsun.

- Ece'nin yolu: 60(t + 10) = 60t + 600
- Can'ın yolu: 80t

Yetiştiği anda yollar eşittir: 80t = 60t + 600 → 20t = 600 → t = 30. **Doğru cevap: C.**

Grafik yorumu: Ece'nin doğrusu y eksenini 600'de keser, eğimi 60; Can'ın doğrusu orijinden geçer, eğimi 80. Daha dik olan doğru, 30. dakikada diğerini keser. Kontrol: 80 · 30 = 2 400 ve 60 · 40 = 2 400 ✓
:::

:::ornek Örnek 13 — Tablo, grafik ve denklem eşleştirme
Bir kırtasiye, fotokopi için sabit bir hizmet ücreti ve sayfa başına ücret almaktadır. 20 sayfa için 34 TL, 50 sayfa için 70 TL ödenmiştir.

Buna göre aşağıdakilerden hangisi doğrudur?

A) Sayfa başına ücret 1,5 TL'dir.
B) Sabit hizmet ücreti 10 TL'dir.
C) 100 sayfa için 140 TL ödenir.
D) Grafik orijinden geçer.
E) 0 sayfa için ödenen ücret 34 TL'dir.
---
Sayfa başına ücret (eğim): (70 − 34)/(50 − 20) = 36/30 = 1,2 TL. A yanlıştır.

Sabit ücret: 34 − 20 · 1,2 = 34 − 24 = 10 TL. B doğrudur.

Denklem: y = 1,2x + 10. 100 sayfa için 120 + 10 = 130 TL; C yanlıştır. Sabit ücret olduğundan grafik orijinden geçmez; D yanlıştır. E'deki 34 TL 20 sayfanın ücretidir.

**Doğru cevap: B.**
:::

**Sınav ipucu:** Gerçek yaşam sorularında "eğim" kelimesi geçmeyebilir; "dakikada", "kilometre başına", "her hafta" gibi ifadeler eğimi, "başlangıçta", "sabit ücret", "açılış ücreti" gibi ifadeler y eksenini kestiği noktayı anlatır.

## 8. Özet Tablo

| Kavram | Kural / Biçim | Örnek |
|---|---|---|
| Denklem çözme | Parantez aç, EKOK ile çarp, topla, böl, kontrol et | 2(x − 1) = 8 → x = 5 |
| Sıralı ikili | (apsis, ordinat) | (3, −2) |
| x ekseni üzerinde | (a, 0) | (−4, 0) |
| y ekseni üzerinde | (0, b) | (0, 6) |
| Doğrusal ilişki | y = mx + n | y = 3x + 5 |
| Eksenleri kesme | x = 0 → y ekseni; y = 0 → x ekseni | y = 2x − 6: (0, −6), (3, 0) |
| Eğim (iki nokta) | (y₂ − y₁)/(x₂ − x₁) | (1, 2), (3, 8) → 3 |
| Eğim (denklem) | y = mx + n'de m | y = −2x + 1 → −2 |
| Yatay doğru | y = b, eğim 0 | y = 4 |
| Düşey doğru | x = a, eğim tanımsız | x = −1 |

:::akilda Akılda kalsın
- Denklem çözümünü mutlaka yerine yazarak kontrol et.
- Sıralı ikilide önce x, sonra y.
- x ekseni üzerinde y = 0; y ekseni üzerinde x = 0.
- Eğim = dikey / yatay; y = mx + n'de eğim m'dir, n değil.
- Yükselen doğru +, alçalan doğru −, yatay doğru 0 eğimlidir.
- Gerçek yaşamda eğim "birim başına değişim", n "başlangıç değeri"dir.
- Sabit ücret varsa ilişki doğrusaldır ama doğru orantı değildir.
:::

**Sınav ipucu:** Tabloyu bir kez kendi kâğıdınızda kurun; sonraki her soruda yalnızca hangi satırın gerektiğini bulmanız yeterli olacaktır.

## 9. Sınava Hazırlık: Soru Tipleri ve Stratejiler

LGS ve 8. sınıf Bursluluk sınavında bu konudan gelen soru tipleri:

1. **Problem → denklem:** Tarife, yaş, kenar, otopark ücreti, alışveriş. Strateji: bilinmeyeni yazın, diğer nicelikleri ona bağlayın, son adımda istenen niceliği kontrol edin.
2. **Tablo → denklem:** Sabit artış (eğim) ve başlangıç değeri bulunur. Strateji: x düzenli 1'er artmıyorsa değişimleri bölün.
3. **Grafik → yorum:** Grafiğin eksenleri kestiği noktalar ve eğimi gerçek yaşam anlamıyla eşleştirilir. Strateji: her eksenin birimini yazın; "başlangıç", "bitiş", "birim başına değişim" etiketlerini koyun.
4. **İki noktadan eğim:** Koordinatlar ya da gerçek yaşam ölçüleri verilir. Strateji: işareti önceden tahmin edin.
5. **Diklik karşılaştırma:** Rampalar, yokuşlar, farklı denklemler. Strateji: hepsini y = mx + n biçimine ya da ondalık eğim değerine çevirin.
6. **Öncüllü yorum:** "I, II, III ifadelerinden hangileri doğrudur?" Strateji: her öncülü bağımsız olarak kontrol edin; bir öncülün yanlışlığı bile seçenekleri hızla eler.
7. **Hata bulma:** Bir öğrencinin çözüm adımlarındaki hatayı bulma. Strateji: her adımı bir önceki adımla karşılaştırın, parantez ve işaret değişimlerine odaklanın.

### Zaman kazandıran yöntemler

- **Seçenekten deneme:** Denklem sorularında seçenekleri denkleme yazmak bazen kurup çözmekten hızlıdır.
- **İşaret tahmini:** Eğimin işaretini ve doğrunun eksenleri kestiği yerlerin işaretini grafikten önceden tahmin edin.
- **Kesişim = eşitlik:** "Ne zaman eşit olur?", "Ne zaman yetişir?" sorularında iki ifadeyi eşitleyin.

### Çalışma önerisi

Her gün bir gerçek yaşam durumu seçip (fatura, taksi, mum, fidan) onun tablosunu, denklemini ve grafiğini kendiniz oluşturun. Bu üç gösterim arasında rahatça geçiş yapabilmek, LGS'nin bu konudaki sorularının tamamına hazır olmak demektir. Bu konu, bir sonraki "Doğrusal Eşitsizlikler" konusunun da temelidir.

:::dikkat Sık yapılan hata: Doğrusal ilişkiyi doğru orantı sanmak
20 sayfa için 34 TL ödendiyse 40 sayfa için 68 TL ödeneceğini düşünmek, sabit ücretin varlığını göz ardı etmektir. Önce sabit ücret olup olmadığını (grafiğin orijinden geçip geçmediğini) kontrol edin; varsa iki kat sayfa iki kat ücret anlamına gelmez.
:::

**Sınav ipucu:** Bu konudaki sorular uzun köklü olsa da işlem yükü azdır; acele etmeden durumu tabloya dökmek hem hızı hem doğruluğu artırır.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Matematik Dersi Öğretim Programı'nın (İlkokul ve Ortaokul 1–8. Sınıflar) 8. sınıf Cebir öğrenme alanındaki "Doğrusal Denklemler" kazanımları (birinci dereceden bir bilinmeyenli denklemleri çözme, koordinat sistemini tanıma ve sıralı ikilileri gösterme, doğrusal ilişkileri tablo ve denklemle ifade etme, doğrusal denklemlerin grafiğini çizme, gerçek yaşam durumlarına ait denklem-tablo-grafik oluşturma ve yorumlama, eğimi modellerle açıklama ve denklemle ilişkilendirme) ile MEB'in LGS ve İOKBS (Bursluluk) 8. sınıf matematik kapsamı esas alınarak özgün olarak hazırlanmıştır. 2026–2027 öğretim yılında 8. sınıfta hâlihazırda uygulanan program devam etmektedir; Türkiye Yüzyılı Maarif Modeli'ne geçişle kapsam güncellenebileceğinden MEB'in güncel duyuruları takip edilmelidir. Rampa örneklerindeki eğim sınırları kurgusaldır, herhangi bir yönetmeliğe dayanmaz. Örnek soruların tamamı özgündür.
:::
