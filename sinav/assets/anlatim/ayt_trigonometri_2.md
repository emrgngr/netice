:::bilgi Bu konuda neler öğreneceksiniz?
- Sinüs, kosinüs ve tanjant için toplam-fark formülleri; formülleri tersten tanıma
- İki kat açı formülleri ve sin x ± cos x biçimindeki ifadelerle çalışma
- Yarım açı ve kuvvet indirgeme formülleri
- Toplamı çarpıma ve çarpımı toplama dönüştürme formülleri
- a·sin x + b·cos x ifadesinin tek fonksiyona dönüştürülmesi, en büyük ve en küçük değer
- Ters trigonometrik fonksiyonlar: arcsin, arccos, arctan; tanım ve görüntü kümeleri, bileşke ifadeler
- Temel trigonometrik denklemlerin genel çözümü
- İkinci dereceden, çarpanlara ayrılan ve a·sin x + b·cos x = c biçimindeki denklemler
- Verilen aralıkta kök bulma, kök sayma ve köklerin toplamı
:::

## 1. Toplam ve Fark Formülleri

### Formüller

Trigonometrik fonksiyonlar toplama üzerine **dağılmaz**: sin(a + b) ≠ sin a + sin b. Doğru açılımlar şunlardır:

- **sin(a + b) = sin a·cos b + cos a·sin b**
- **sin(a − b) = sin a·cos b − cos a·sin b**
- **cos(a + b) = cos a·cos b − sin a·sin b**
- **cos(a − b) = cos a·cos b + sin a·sin b**
- **tan(a + b) = (tan a + tan b)/(1 − tan a·tan b)**
- **tan(a − b) = (tan a − tan b)/(1 + tan a·tan b)**

Hatırlama kuralı: Sinüste **isimler karışık** (sin·cos, cos·sin) ve **işaret aynı**; kosinüste **isimler eşleşik** (cos·cos, sin·sin) ve **işaret ters**tir.

Bu formüller sayesinde özel olmayan bazı açıların değerleri bulunur: 75° = 45° + 30°, 15° = 45° − 30°, 105° = 60° + 45°.

| Açı | sin | cos | tan |
|---|---|---|---|
| 15° | (√6 − √2)/4 | (√6 + √2)/4 | 2 − √3 |
| 75° | (√6 + √2)/4 | (√6 − √2)/4 | 2 + √3 |

15° ile 75° tümler olduğundan sinüs ve kosinüs değerleri yer değiştirir.

:::ornek Örnek 1 — Değer hesaplama
cos 105° nin değeri aşağıdakilerden hangisidir?

A) (√2 − √6)/4
B) (√6 − √2)/4
C) (√6 + √2)/4
D) −(√6 + √2)/4
E) (√2 − √3)/2
---
105° = 60° + 45° yazılır:

cos 105° = cos 60°·cos 45° − sin 60°·sin 45° = (1/2)(√2/2) − (√3/2)(√2/2) = √2/4 − √6/4 = (√2 − √6)/4.

Kontrol: 105° ikinci bölgededir, kosinüs negatif olmalıdır; √2 < √6 olduğundan sonuç negatiftir ✓. Ayrıca cos 105° = −sin 15° = −(√6 − √2)/4 ile aynıdır.

Artı işaret kullanan öğrenci (√2 + √6)/4 bulur ve pozitif bir değer seçer. **Doğru cevap: A.**
:::

### Formülü tersten tanımak

Sınavda çoğu zaman formülün **sağ tarafı** verilir ve sadeleştirilmesi istenir:

- sin 50°·cos 10° + cos 50°·sin 10° = sin 60°
- cos 80°·cos 20° + sin 80°·sin 20° = cos 60°
- (tan 25° + tan 20°)/(1 − tan 25°·tan 20°) = tan 45° = 1

### tan(a + b) ile açı bulma

tan a ve tan b biliniyorsa tan(a + b) hesaplanır ve açının aralığı dikkate alınarak a + b bulunur. tan a = 1/2, tan b = 1/3 (dar açılar) için tan(a + b) = 1 ve a + b = π/4'tür.

:::ornek Örnek 2 — Tanjant ve açı
ABC üçgeninde tan A = 2 ve tan B = 3 olduğuna göre C açısının ölçüsü kaç derecedir?

A) 30°
B) 45°
C) 60°
D) 120°
E) 135°
---
A + B + C = 180° olduğundan C = 180° − (A + B) ve tan C = −tan(A + B).

tan(A + B) = (2 + 3)/(1 − 2·3) = 5/(−5) = −1 → tan C = 1.

C bir üçgen açısıdır (0° < C < 180°) ve tanjantı 1 olan açı 45°'dir.

tan(A + B) = −1'den A + B = 135° bulunur ve C = 45° olur; iki yol aynı sonucu verir. Formüldeki paydayı 1 + tan A·tan B alan öğrenci tan(A + B) = 5/7 bulur ve yanlış sonuca gider. **Doğru cevap: B.**
:::

**Sınav ipucu:** Bir ifadede sin·cos ± cos·sin ya da cos·cos ± sin·sin yapısını görür görmez formülü tersten uygulayın; açıların özel değerlerini tek tek hesaplamaya çalışmak hem zaman kaybettirir hem de hata riskini artırır.

## 2. İki Kat Açı ve Yarım Açı Formülleri

### İki kat açı

Toplam formüllerinde a = b = x alınarak elde edilir:

- **sin 2x = 2·sin x·cos x**
- **cos 2x = cos²x − sin²x = 2cos²x − 1 = 1 − 2sin²x**
- **tan 2x = 2tan x/(1 − tan²x)**

cos 2x'in üç biçiminden hangisinin kullanılacağı verilen bilgiye bağlıdır: yalnız cos x verildiyse 2cos²x − 1, yalnız sin x verildiyse 1 − 2sin²x seçilir.

Tanjant cinsinden sinüs ve kosinüs: sin 2x = 2tan x/(1 + tan²x), cos 2x = (1 − tan²x)/(1 + tan²x).

### sin x ± cos x biçimi

(sin x + cos x)² = 1 + sin 2x ve (sin x − cos x)² = 1 − sin 2x. Bu nedenle toplam ya da fark verildiğinde kare alınarak sin 2x (ya da sin x·cos x) bulunur.

:::ornek Örnek 3 — Kare alma
sin x − cos x = 1/3 olduğuna göre sin 2x kaçtır?

A) 2/3
B) 8/9
C) −8/9
D) 1/9
E) 4/9
---
Kare alınır: sin²x − 2sin x·cos x + cos²x = 1/9 → 1 − sin 2x = 1/9 → sin 2x = 8/9.

İşareti karıştırıp 1 + sin 2x = 1/9 yazan öğrenci −8/9 bulur. Fark verildiğinde çift çarpım eksiyle gelir. **Doğru cevap: B.**
:::

### Kuvvet indirgeme ve yarım açı

cos 2x = 2cos²x − 1 ve cos 2x = 1 − 2sin²x eşitlikleri kare için çözülürse:

- **cos²x = (1 + cos 2x)/2**
- **sin²x = (1 − cos 2x)/2**

x yerine x/2 yazılırsa yarım açı formülleri elde edilir:

- cos(x/2) = ±√((1 + cos x)/2)
- sin(x/2) = ±√((1 − cos x)/2)
- **tan(x/2) = sin x/(1 + cos x) = (1 − cos x)/sin x**

İşaret, **x/2 açısının** bulunduğu bölgeye göre seçilir.

Kuvvet indirgeme, sin²x gibi fonksiyonların periyodunu da açıklar: sin²x = (1 − cos 2x)/2 olduğundan periyot π'dir.

:::ornek Örnek 4 — Yarım açı
x ∈ (π, 3π/2) ve cos x = −7/25 olduğuna göre sin(x/2) kaçtır?

A) 4/5
B) −4/5
C) 3/5
D) −3/5
E) 16/25
---
sin²(x/2) = (1 − cos x)/2 = (1 + 7/25)/2 = (32/25)/2 = 16/25.

x ∈ (π, 3π/2) ise x/2 ∈ (π/2, 3π/4); bu aralık ikinci bölgededir ve sinüs pozitiftir. sin(x/2) = 4/5.

İşareti x'in bölgesine (üçüncü bölge, sinüs negatif) göre seçen öğrenci −4/5'i işaretler. İşaret, x'in değil x/2'nin bölgesinden okunur. **Doğru cevap: A.**
:::

:::ornek Örnek 5 — Çarpım zinciri
sin 10°·cos 10°·cos 20°·cos 40° çarpımı aşağıdakilerden hangisine eşittir?

A) sin 80°/8
B) sin 80°/4
C) sin 40°/8
D) 1/8
E) sin 20°/8
---
İki kat açı formülü ardışık uygulanır:

sin 10°·cos 10° = (1/2)·sin 20°

(1/2)·sin 20°·cos 20° = (1/4)·sin 40°

(1/4)·sin 40°·cos 40° = (1/8)·sin 80°

Sonuç sin 80°/8'dir; sin 80° = cos 10° olduğundan bu değer cos 10°/8 olarak da yazılabilir. Her adımda 1/2 çarpanı geldiğini unutup katsayıyı 1/4'te bırakan öğrenci B'yi; son adımı atlayan öğrenci C'yi seçer. **Doğru cevap: A.**
:::

:::dikkat İki kat açıda üç tuzak
(1) sin 2x = 2sin x değildir; doğrusu 2sin x·cos x'tir. (2) cos 2x'in üç biçiminden yanlış olanı seçmek (yalnız cos x bilinirken 1 − 2sin²x kullanmak) gereksiz işlem ve işaret hatası doğurur. (3) Yarım açı formülündeki ± işareti x'in değil x/2'nin bölgesine göre seçilir; örneğin x ∈ (π, 3π/2) ise x/2 ∈ (π/2, 3π/4), yani ikinci bölgededir.
:::

**Sınav ipucu:** "cos x verildi, cos 2x isteniyor" → 2cos²x − 1; "sin x + cos x verildi" → kare al; "açılar ikişer katı" (10°, 20°, 40°) → sin ile genişletip iki kat açıyı zincirleme uygulayın.

## 3. Dönüşüm Formülleri

### Toplamı çarpıma dönüştürme

- **sin a + sin b = 2·sin((a + b)/2)·cos((a − b)/2)**
- **sin a − sin b = 2·cos((a + b)/2)·sin((a − b)/2)**
- **cos a + cos b = 2·cos((a + b)/2)·cos((a − b)/2)**
- **cos a − cos b = −2·sin((a + b)/2)·sin((a − b)/2)**

### Çarpımı toplama dönüştürme

- **2·sin a·cos b = sin(a + b) + sin(a − b)**
- **2·cos a·cos b = cos(a + b) + cos(a − b)**
- **2·sin a·sin b = cos(a − b) − cos(a + b)**

Bu formüller toplam-fark formüllerinin taraf tarafa toplanması ya da çıkarılmasıyla elde edilir. Bazı güncel programlarda ayrı bir kazanım olarak yer almasalar da AYT'de sadeleştirme sorularında kısa yol olarak, ÖABT'de ise doğrudan kullanılırlar.

:::ornek Örnek 6 — Sadeleştirme
(cos 3x − cos 7x)/(sin 7x + sin 3x) ifadesinin en sade biçimi aşağıdakilerden hangisidir?

A) tan 2x
B) cot 2x
C) tan 5x
D) −tan 2x
E) tan 4x
---
Pay: cos 3x − cos 7x = −2·sin 5x·sin(−2x) = 2·sin 5x·sin 2x.

Payda: sin 7x + sin 3x = 2·sin 5x·cos 2x.

Oran: (2·sin 5x·sin 2x)/(2·sin 5x·cos 2x) = tan 2x.

Payda cos 7x − cos 3x sıralamasıyla çalışan öğrenci işaret hatasıyla −tan 2x bulur. sin(−2x) = −sin 2x olduğu unutulmamalıdır. **Doğru cevap: A.**
:::

:::ornek Örnek 7 — Çarpımı toplama
4·cos 75°·cos 15° ifadesinin değeri kaçtır?

A) 1/2
B) 1
C) √3
D) 2
E) √3/2
---
2·cos a·cos b = cos(a + b) + cos(a − b) formülüyle 2·cos 75°·cos 15° = cos 90° + cos 60° = 0 + 1/2 = 1/2.

4·cos 75°·cos 15° = 2 · (1/2) = 1.

Kısa yol: cos 75° = sin 15° olduğundan ifade 4·sin 15°·cos 15° = 2·sin 30° = 1. Yalnız 2 katsayısıyla işlem yapıp 4'ü unutan öğrenci 1/2'yi seçer. **Doğru cevap: B.**
:::

**Sınav ipucu:** Açıları birbirinden farklı sinüs ya da kosinüslerin toplamı veya farkı kesirli bir ifadede yer alıyorsa dönüşüm formülünü deneyin; pay ve paydada çoğu zaman ortak bir çarpan (ör. sin 5x) belirir ve sadeleşir.

## 4. a·sin x + b·cos x İfadesi

a·sin x + b·cos x ifadesi, R = √(a² + b²) olmak üzere R·sin(x + φ) biçiminde yazılabilir; burada cos φ = a/R, sin φ = b/R'dir. Sonuçlar:

- İfadenin **en büyük değeri √(a² + b²)**, **en küçük değeri −√(a² + b²)**'dir.
- a·sin x + b·cos x = c denkleminin çözümü olması için |c| ≤ √(a² + b²) olmalıdır.

Sık kullanılan özel hâller:

| İfade | Tek fonksiyon biçimi |
|---|---|
| sin x + cos x | √2·sin(x + π/4) |
| √3·sin x + cos x | 2·sin(x + π/6) |
| sin x + √3·cos x | 2·sin(x + π/3) |
| sin x − cos x | √2·sin(x − π/4) |

:::ornek Örnek 8 — En büyük-en küçük değer
f(x) = 5sin x − 12cos x + 3 fonksiyonunun görüntü kümesi aşağıdakilerden hangisidir?

A) [−13, 13]
B) [−10, 16]
C) [−14, 20]
D) [−4, 10]
E) [−17, 17]
---
5sin x − 12cos x ifadesinin genliği √(25 + 144) = 13'tür; bu ifade [−13, 13] aralığında değer alır.

3 eklenince görüntü kümesi [−10, 16] olur.

Katsayıları toplayıp genliği 17 (5 + 12) alan öğrenci [−14, 20]'yi seçer; sinüs ve kosinüs aynı anda 1 ve −1 olamaz. Sabit terimi unutan öğrenci ise A'yı işaretler. **Doğru cevap: B.**
:::

**Sınav ipucu:** a·sin x + b·cos x gördüğünüzde hemen √(a² + b²)'yi hesaplayın; en büyük-en küçük değer, görüntü kümesi ve "denklemin çözümü var mı?" sorularının üçü de bu tek sayıyla yanıtlanır.

## 5. Ters Trigonometrik Fonksiyonlar

### Neden kısıtlama gerekir?

Trigonometrik fonksiyonlar periyodik olduğundan bire bir değildir; tersleri ancak bire bir oldukları bir aralığa kısıtlanarak tanımlanır:

| Fonksiyon | Tanım kümesi | Görüntü kümesi |
|---|---|---|
| arcsin x | [−1, 1] | [−π/2, π/2] |
| arccos x | [−1, 1] | [0, π] |
| arctan x | ℝ | (−π/2, π/2) |
| arccot x | ℝ | (0, π) |

y = arcsin x ⟺ sin y = x ve y ∈ [−π/2, π/2]. Diğerleri de benzer biçimde tanımlanır.

### Özellikler

- arcsin(−x) = −arcsin x, arctan(−x) = −arctan x (tek fonksiyonlar)
- arccos(−x) = π − arccos x
- arcsin x + arccos x = π/2 (x ∈ [−1, 1])
- sin(arcsin x) = x (x ∈ [−1, 1]); ancak **arcsin(sin x) = x yalnızca x ∈ [−π/2, π/2]** için doğrudur.

### Bileşke ifadeler

cos(arcsin(3/5)) gibi ifadelerde açıya bir ad verilir (θ = arcsin(3/5)), θ'nın bölgesi görüntü kümesinden belirlenir ve dik üçgen ya da özdeşlikle istenen değer bulunur.

:::ornek Örnek 9 — Bileşke ifade
sin(2·arctan(1/2)) ifadesinin değeri kaçtır?

A) 1/2
B) 3/5
C) 4/5
D) 2/5
E) 1
---
θ = arctan(1/2) denirse tan θ = 1/2 ve θ ∈ (0, π/2) olur.

sin 2θ = 2tan θ/(1 + tan²θ) = 1/(1 + 1/4) = 1/(5/4) = 4/5.

Dik üçgen yoluyla kontrol: karşı 1, komşu 2, hipotenüs √5; sin θ = 1/√5, cos θ = 2/√5, sin 2θ = 2 · (1/√5) · (2/√5) = 4/5 ✓.

sin 2θ = 2sin θ sanan öğrenci 2/√5 gibi seçeneklerde olmayan bir değer bulur; 3/5 ise cos 2θ'dır ((1 − 1/4)/(1 + 1/4)). **Doğru cevap: C.**
:::

:::ornek Örnek 10 — Görüntü kümesine dikkat
arccos(cos(4π/3)) ifadesinin değeri kaç radyandır?

A) 4π/3
B) −2π/3
C) π/3
D) 2π/3
E) −π/3
---
cos(4π/3) = −1/2'dir.

arccos(−1/2), [0, π] aralığında kosinüsü −1/2 olan açıdır: 2π/3.

4π/3 seçeneği "arccos ile cos birbirini götürür" diye düşünen öğrencinin cevabıdır; ancak 4π/3, arccos'un görüntü kümesinde değildir. **Doğru cevap: D.**
:::

:::dikkat Sık yapılan hata
arcsin, arccos ve arctan **tek bir değer** verir; trigonometrik **denklem** ise sonsuz çözüm verir. "sin x = 1/2 ise x = arcsin(1/2) = π/6" yazıp bırakmak, 5π/6 ve 2kπ eklenmiş tüm çözümleri kaybettirir. Ters fonksiyon yalnızca çözüm kümesinin **bir temsilcisini** verir.
:::

**Sınav ipucu:** Ters trigonometrik fonksiyon sorularında ilk iş görüntü aralığını yazmaktır; arcsin ve arctan sağ yarım düzlemde (I. ve IV. bölge), arccos üst yarım düzlemde (I. ve II. bölge) değer üretir.

## 6. Trigonometrik Denklemler

### Temel denklemlerin genel çözümü (k ∈ ℤ)

| Denklem | Genel çözüm |
|---|---|
| sin x = sin a | x = a + 2kπ veya x = π − a + 2kπ |
| cos x = cos a | x = a + 2kπ veya x = −a + 2kπ |
| tan x = tan a | x = a + kπ |
| cot x = cot a | x = a + kπ |

Özel durumlar: sin x = 0 → x = kπ; cos x = 0 → x = π/2 + kπ; sin x = 1 → x = π/2 + 2kπ; cos x = −1 → x = π + 2kπ. |sin x| > 1 ya da |cos x| > 1 gerektiren denklemlerin çözümü yoktur.

:::ornek Örnek 11 — Aralıkta çözüm
[0, 2π) aralığında 2cos x + √3 = 0 denkleminin çözüm kümesi aşağıdakilerden hangisidir?

A) {5π/6, 7π/6}
B) {π/6, 11π/6}
C) {5π/6}
D) {2π/3, 4π/3}
E) {7π/6, 11π/6}
---
cos x = −√3/2. Kosinüsü √3/2 olan dar açı π/6'dır; kosinüs negatif olduğundan çözümler II. ve III. bölgededir: π − π/6 = 5π/6 ve π + π/6 = 7π/6.

Genel çözüm diliyle: cos x = cos(5π/6) → x = ±5π/6 + 2kπ; −5π/6 + 2π = 7π/6.

{π/6, 11π/6} işareti göz ardı edilmiş cos x = √3/2'nin çözümleridir; {2π/3, 4π/3} ise cos x = −1/2 ile karıştırılmasından doğar. **Doğru cevap: A.**
:::

### Katlı açılı denklemler

sin 2x = 1/2 gibi denklemlerde önce **2x** için genel çözüm yazılır, sonra 2'ye bölünür: 2x = π/6 + 2kπ veya 2x = 5π/6 + 2kπ → x = π/12 + kπ veya x = 5π/12 + kπ. [0, 2π) aralığında k = 0 ve k = 1 alınarak 4 kök bulunur. Katsayı büyüdükçe aralıktaki kök sayısı artar.

### sin A = sin B, cos A = cos B biçimi

- sin A = sin B → A = B + 2kπ veya A = π − B + 2kπ
- cos A = cos B → A = ±B + 2kπ
- sin A = cos B → sin A = sin(π/2 − B) yazılıp yukarıdaki kural uygulanır.

:::ornek Örnek 12 — sin A = cos B
[0, π/2] aralığında sin 3x = cos x denkleminin köklerinin toplamı kaç radyandır?

A) π/8
B) π/4
C) 3π/8
D) 5π/8
E) π/2
---
cos x = sin(π/2 − x) yazılır: sin 3x = sin(π/2 − x).

**1. durum:** 3x = π/2 − x + 2kπ → 4x = π/2 + 2kπ → x = π/8 + kπ/2. [0, π/2] aralığında yalnız x = π/8 (k = 1 için 5π/8 aralık dışındadır).

**2. durum:** 3x = π − (π/2 − x) + 2kπ → 2x = π/2 + 2kπ → x = π/4 + kπ. Aralıkta yalnız x = π/4.

Kökler π/8 ve π/4; toplam 3π/8'dir. Kontrol: x = π/4 için sin(3π/4) = √2/2 = cos(π/4) ✓.

İkinci durumu unutan öğrenci A'yı, aralık sınırını kontrol etmeden 5π/8'i de ekleyen öğrenci π toplamına ulaşır. **Doğru cevap: C.**
:::

### İkinci dereceden ve çarpanlara ayrılan denklemler

- **Değişken değiştirme:** 2sin²x − sin x − 1 = 0 → t = sin x → (2t + 1)(t − 1) = 0. t değerleri [−1, 1] aralığında olmalıdır.
- **Tek fonksiyona çevirme:** 2cos²x + 3sin x = 3 → 2(1 − sin²x) + 3sin x − 3 = 0 → 2sin²x − 3sin x + 1 = 0.
- **Ortak çarpan:** sin 2x = cos x → cos x(2sin x − 1) = 0.

:::dikkat Kök kaybettiren işlem
sin 2x = cos x denkleminde iki tarafı cos x'e bölmek, cos x = 0 köklerini (π/2, 3π/2) kaybettirir. Benzer biçimde iki tarafın karesini almak kök **ekleyebilir** (yabancı kök); bulunan her değer ilk denklemde kontrol edilmelidir.
:::

:::ornek Örnek 13 — Tek fonksiyona çevirme
[0, 2π) aralığında 2cos²x + 3sin x − 3 = 0 denkleminin köklerinin toplamı kaç radyandır?

A) π
B) 3π/2
C) 2π
D) 5π/2
E) 3π
---
cos²x = 1 − sin²x yazılır: 2 − 2sin²x + 3sin x − 3 = 0 → −2sin²x + 3sin x − 1 = 0 → 2sin²x − 3sin x + 1 = 0 → (2sin x − 1)(sin x − 1) = 0.

sin x = 1/2 → x = π/6, 5π/6. sin x = 1 → x = π/2.

Toplam: π/6 + 5π/6 + π/2 = π + π/2 = 3π/2.

sin x = 1'in iki kökü olduğunu sanan öğrenci fazladan bir kök ekler. **Doğru cevap: B.**
:::

### a·sin x + b·cos x = c denklemi

Sol taraf R·sin(x + φ) biçimine getirilir. √3·sin x + cos x = 1 → 2sin(x + π/6) = 1 → sin(x + π/6) = 1/2 → x + π/6 = π/6 veya 5π/6 (+2kπ) → x = 0 veya 2π/3 (+2kπ).

:::ornek Örnek 14 — Gerçek hayat modeli (açık uçlu)
Bir limandaki su derinliği d(t) = 8 + 3·sin(πt/6) metre ile modelleniyor (t, gece yarısından itibaren saat). 9,5 m'den fazla su çekimi olan bir gemi limana hangi saat aralıklarında girebilir? (Gün içi, 0 ≤ t < 24)
---
8 + 3sin(πt/6) > 9,5 → sin(πt/6) > 1/2.

sin u > 1/2 eşitsizliği bir periyotta π/6 < u < 5π/6 için sağlanır. u = πt/6 → 1 < t < 5. Fonksiyonun periyodu 2π/(π/6) = 12 saattir; ikinci aralık 13 < t < 17'dir.

Gemi saat **01.00–05.00** ve **13.00–17.00** arasında limana girebilir. En derin an t = 3 ve t = 15'te (11 m) gerçekleşir.
:::

**Sınav ipucu:** Denklem sorularında üç adımı atlamayın: (1) tek fonksiyona veya tek açıya indirgeyin, (2) genel çözümü yazın, (3) k'ya değer vererek aralıktaki kökleri **tek tek listeleyin**; kök sayısı ve köklerin toplamı sorularında liste en güvenli kontroldür.

## 7. Özet Tablo

| Konu | Formül / kural |
|---|---|
| sin(a ± b) | sin a·cos b ± cos a·sin b |
| cos(a ± b) | cos a·cos b ∓ sin a·sin b |
| tan(a ± b) | (tan a ± tan b)/(1 ∓ tan a·tan b) |
| sin 2x | 2sin x·cos x |
| cos 2x | 2cos²x − 1 = 1 − 2sin²x |
| tan(x/2) | sin x/(1 + cos x) |
| sin a + sin b | 2sin((a + b)/2)·cos((a − b)/2) |
| a·sin x + b·cos x | en büyük √(a² + b²) |
| arcsin, arccos, arctan | [−π/2, π/2], [0, π], (−π/2, π/2) |
| sin x = sin a | a + 2kπ, π − a + 2kπ |
| cos x = cos a | ±a + 2kπ |
| tan x = tan a | a + kπ |

:::akilda Akılda kalsın
Trigonometrik fonksiyonlar toplamaya dağılmaz; toplam-fark formülü gerekir ve kosinüste işaret ters döner. İki kat açının üç kosinüs biçimi, verilen bilgiye göre seçilir. Ters fonksiyon tek değer verir ve görüntü aralığına hapsolur; denklem sonsuz çözüm verir. Denklemde bilinmeyene bölmeyin, çarpanlara ayırın; aralıktaki kökleri k'ya değer vererek tek tek yazın.
:::

**Sınav ipucu:** Tabloyu karışık sorulardan önce bir kez yazarak tekrar edin; özellikle kosinüsteki ters işaret ve sinüs denklemindeki π − a çözümü en sık unutulan iki satırdır.

## 8. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### En sık karşılaşılan soru tipleri

1. **Özel olmayan açının değeri:** 15°, 75°, 105° gibi açılar; toplam-fark formülü.
2. **Formülü tersten tanıma:** sin·cos + cos·sin yapısını tek değere indirme.
3. **İki kat açı hesabı:** sin x, cos x ya da tan x verilip 2x'teki değer istenmesi.
4. **sin x ± cos x verilip sin 2x istenmesi:** Kare alma.
5. **Yarım açı:** x/2'nin bölgesinden işaret belirleme.
6. **Dönüşüm formülüyle sadeleştirme:** Kesirli ifadelerde ortak çarpan.
7. **En büyük-en küçük değer:** √(a² + b²) ya da iki kat açıyla sin 4x/4 gibi dönüşümler.
8. **Ters trigonometrik fonksiyon:** Değer, tanım kümesi, bileşke ifade.
9. **Denklem çözümü:** Çözüm kümesi, kök sayısı, köklerin toplamı, en küçük pozitif kök.
10. **Modelleme:** Dönme dolap, gelgit, sarkaç gibi periyodik hareketlerde belirli bir değere ulaşma zamanı.

### Zaman kazandıran stratejiler

- **Değer verme:** Sadeleştirme sorularında x = π/6 gibi bir değer koyup seçenekleri test edin.
- **Seçenekten kontrol:** Çözüm kümesi sorularında seçeneklerdeki değerleri denkleme yerleştirmek çoğu zaman en hızlı yoldur.
- **Birim çember çizimi:** Denklem kökleri için kısa bir çember taslağı, bölge hatalarını önler.
- **Görüntü kümesi önce:** Ters fonksiyon sorularında aralığı yazmadan işlem yapmayın.

### Çalışma önerisi

Önce Trigonometri I'deki özel açılar ve indirgeme kurallarını sağlamlaştırın; bu konu tamamen o temelin üstüne kuruludur. Formülleri ezberlemek yerine toplam formülünden iki kat açıyı, iki kat açıdan yarım açıyı türetmeyi bir kez kendiniz yapın. ÖABT adayları için dönüşüm formülleri ve ters fonksiyonların türevleri (arcsin x' = 1/√(1 − x²), arctan x' = 1/(1 + x²)) analiz sorularında sık kullanılır.

**Sınav ipucu:** Trigonometrik denklem sorularında seçeneklerdeki kökleri yerine koyarak eleme yapmak, genel çözüm yazmaktan çoğu zaman daha hızlıdır; ancak "kaç kök vardır" sorularında bu yöntem yetmez, listeleme şarttır.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Ortaöğretim Matematik Dersi Öğretim Programı'nın trigonometri ünitelerindeki ters trigonometrik fonksiyonlar, toplam-fark ve iki kat açı formülleri ile trigonometrik denklemlere ilişkin kazanımları ve ÖSYM'nin YKS AYT Matematik testi kapsamı esas alınarak, yerleşik matematik bilgisi doğrultusunda özgün olarak hazırlanmıştır. Dönüşüm formülleri ve a·sin x + b·cos x biçimi, AYT'de kısa yol olarak ve ÖABT Matematik kapsamında kullanıldığı için eklenmiştir; okulda bu formüllerin işlenme düzeyi programa göre farklılık gösterebilir. Program ve sınav kapsamları zaman içinde güncellenebileceğinden güncel kılavuzların takip edilmesi önerilir. Örneklerin tamamı özgündür.
:::
