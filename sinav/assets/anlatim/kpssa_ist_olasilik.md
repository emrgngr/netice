:::bilgi Bu konuda neler öğreneceksiniz?
- Deney, örneklem uzayı, olay ve olay cebiri (birleşim, kesişim, tümleyen, De Morgan)
- Olasılığın klasik, göreli frekans ve öznel yorumları; Kolmogorov aksiyomları ve temel teoremler
- Sayma kurallarının olasılıkta kullanımı (permütasyon, kombinasyon)
- Koşullu olasılık, çarpım kuralı, bağımsızlık ve ayrıklık farkı
- Toplam olasılık kuralı ve Bayes teoremi; önsel ve sonsal olasılık
- Kesikli ve sürekli rastlantı değişkenleri; olasılık, yoğunluk ve dağılım fonksiyonları
- Beklenen değer, varyans ve özellikleri; ortak dağılım, marjinal ve koşullu dağılım
- Kovaryans, korelasyon ve doğrusal bileşimlerin varyansı
- Moment çıkaran fonksiyon ve momentlerin elde edilmesi
:::

Olasılık kuramı, istatistiksel çıkarımın dilidir: örnekleme dağılımları, güven aralıkları ve hipotez testleri bu konunun üzerine kurulur. KPSS A İstatistik testinde bu başlıktan hem klasik olasılık hesapları (koşullu olasılık, Bayes) hem de matematiksel istatistik soruları (yoğunluk fonksiyonundan sabit bulma, beklenen değer, varyans, kovaryans, moment çıkaran fonksiyon) gelir. Anlatımdaki tüm sayısal örnekler özgündür ve betikle doğrulanmıştır.

## 1. Temel Kavramlar ve Olasılık Yaklaşımları

### Deney, örneklem uzayı ve olay

**Rastlantı deneyi**, sonucu önceden kesin bilinemeyen ama olası sonuçları bilinen bir süreçtir. Tüm olası sonuçların kümesi **örneklem uzayı** (S), S'nin her alt kümesi bir **olaydır**. Tek sonuçtan oluşan olaya basit olay denir.

| İşlem | Gösterim | Anlam |
|---|---|---|
| Birleşim | A∪B | A ya da B'den en az biri |
| Kesişim | A∩B | A ve B birlikte |
| Tümleyen | A' | A'nın gerçekleşmemesi |
| Fark | A − B = A∩B' | A olur, B olmaz |
| Ayrık olaylar | A∩B = ∅ | Birlikte gerçekleşemez |

**De Morgan kuralları:** (A∪B)' = A'∩B' ("hiçbiri" olayı) ve (A∩B)' = A'∪B' ("en az biri gerçekleşmez").

### Olasılığın yorumları

- **Klasik (a priori) olasılık:** Sonuçlar eşit olasılıklıysa P(A) = n(A)/n(S). Laplace'ın tanımıdır; zar, para, kart sorularında kullanılır.
- **Göreli frekans (frekansçı, a posteriori) olasılık:** Deney çok sayıda tekrarlandığında olayın gerçekleşme oranının yaklaştığı limit. Büyük sayılar yasasıyla temellendirilir.
- **Öznel (subjektif) olasılık:** Kişinin bilgi ve deneyimine dayanan inanç derecesi; tekrarlanamayan olaylar için kullanılır ve Bayesçi istatistiğin temelidir.
- **Aksiyomatik yaklaşım:** A. N. Kolmogorov'un 1933'te ortaya koyduğu, tüm yorumların uyması gereken matematiksel çerçeve.

### Kolmogorov aksiyomları ve sonuçları

1. Her A için P(A) ≥ 0.
2. P(S) = 1.
3. A₁, A₂, ... ikişer ikişer ayrık ise P(∪Aᵢ) = ΣP(Aᵢ).

Bu üç aksiyomdan şu teoremler türetilir: P(∅) = 0; P(A') = 1 − P(A); A ⊂ B ise P(A) ≤ P(B); 0 ≤ P(A) ≤ 1; P(A∪B) = P(A) + P(B) − P(A∩B). Üç olay için içerme-dışlama: P(A∪B∪C) = ΣP(A) − ΣP(A∩B) + P(A∩B∩C).

:::ornek Örnek 1 — Toplama kuralı ve De Morgan
40 kişilik bir sınıfta 20 öğrenci İngilizce, 15 öğrenci Almanca kursuna gitmektedir; 6 öğrenci her iki kursa da gitmektedir. Rastgele seçilen bir öğrencinin hiçbir kursa gitmeme olasılığı kaçtır?

A) 5/40
B) 29/40
C) 11/40
D) 6/40
E) 19/40
---
P(İ∪A) = (20 + 15 − 6)/40 = 29/40. "Hiçbiri" olayı birleşimin tümleyenidir: 1 − 29/40 = **11/40**. Yanıt **C**. B seçeneği "en az biri"dir; ortak 6 kişiyi çıkarmayan biri 35/40 bulur ve 5/40 seçeneğine düşer.
:::

**Sınav ipucu:** Olasılık sorusunda önce "en az", "hiçbiri", "yalnız biri" sözcüklerini olay cebirine çevirin; "en az bir" ve "hiçbiri" sorularında tümleyen yolu neredeyse her zaman en kısadır.

## 2. Sayma Kuralları ile Olasılık

Klasik olasılık eşit olasılıklı sonuçları saymayı gerektirir.

| Durum | Sayı |
|---|---|
| n nesnenin dizilişi | n! |
| n'den r'li sıralı seçim (permütasyon) | P(n,r) = n!/(n − r)! |
| n'den r'li sırasız seçim (kombinasyon) | C(n,r) = n!/[r!(n − r)!] |
| Tekrarlı diziliş (n₁ özdeş, n₂ özdeş ...) | n!/(n₁!n₂!…) |
| Daire etrafında diziliş | (n − 1)! |

İadesiz çekilişte "tam olarak k başarı" olasılığı kombinasyonların oranıdır; bu hesap hipergeometrik dağılımın temelidir. İadeli çekilişte denemeler bağımsızdır ve binom dağılımına geçilir.

:::ornek Örnek 2 — Kombinasyonla olasılık
Bir torbada 6 kırmızı ve 4 siyah bilye vardır. Torbadan iadesiz olarak 3 bilye çekiliyor. Tam olarak 2'sinin kırmızı olma olasılığı kaçtır?

A) 0,3
B) 0,432
C) 0,6
D) 0,5
E) 0,25
---
Uygun durum: C(6,2)·C(4,1) = 15·4 = 60. Tüm durum: C(10,3) = 120. P = 60/120 = **0,5**. Yanıt **D**. 0,432 seçeneği iadeli çekiliş (binom) varsayımıyla bulunur: 3·0,6²·0,4 = 0,432. Soru iadesiz dediği için kombinasyon kullanılmalıdır.
:::

**Sınav ipucu:** Soruda "iadesiz" ya da "aynı anda" ifadesi varsa kombinasyon oranı (hipergeometrik), "iadeli" ya da "bağımsız denemeler" varsa binom mantığı kullanın; seçeneklerde genellikle ikisi birden bulunur.

## 3. Koşullu Olasılık ve Bağımsızlık

### Koşullu olasılık

B'nin gerçekleştiği bilindiğinde A'nın olasılığı: **P(A∣B) = P(A∩B)/P(B)**, P(B) > 0. Koşul, örneklem uzayını B'ye daraltır. Buradan **çarpım kuralı** elde edilir: P(A∩B) = P(B)·P(A∣B) = P(A)·P(B∣A). Üç olay için P(A∩B∩C) = P(A)·P(B∣A)·P(C∣A∩B).

:::ornek Örnek 3 — Çapraz tablodan koşullu olasılık
Bir kurumdaki 200 çalışanın 80'i kadın, 120'si erkektir. Kadınların 50'si, erkeklerin 60'ı lisans mezunudur. Rastgele seçilen bir çalışanın lisans mezunu olduğu bilindiğine göre kadın olma olasılığı kaçtır?

A) 5/11
B) 5/8
C) 1/4
D) 2/5
E) 6/11
---
Lisans mezunu sayısı 50 + 60 = 110'dur. Koşul uzayı bu 110 kişidir; içlerinde kadın sayısı 50. P(K∣L) = 50/110 = **5/11**. Yanıt **A**. B seçeneği (50/80) koşulu ters çevirir: P(L∣K) = 5/8. Ayrıca P(L) = 110/200 = 0,55 ≠ P(L∣K) = 0,625 olduğundan cinsiyet ile eğitim düzeyi bu kurumda bağımsız değildir.
:::

### Bağımsızlık

A ile B **bağımsızdır** ⇔ P(A∩B) = P(A)·P(B). Eşdeğer olarak P(A∣B) = P(A): B'yi bilmek A hakkındaki olasılığı değiştirmez. Bağımsızlık tümleyenlere taşınır: A ile B', A' ile B ve A' ile B' de bağımsızdır.

Üç olayın **karşılıklı bağımsızlığı** için hem ikili çarpım koşulları (P(A∩B) = P(A)P(B) vb.) hem de üçlü koşul P(A∩B∩C) = P(A)P(B)P(C) gerekir. İkili bağımsızlık, karşılıklı bağımsızlığı garanti etmez.

:::dikkat Ayrık olmak bağımsız olmak değildir
Ayrık olaylar birlikte gerçekleşemez: P(A∩B) = 0. Olasılıkları pozitif iki olay ayrıksa, biri gerçekleştiğinde diğerinin olasılığı sıfıra düşer; bu güçlü bir **bağımlılıktır**. Bu yüzden "ayrık ise bağımsızdır" ifadesi yanlıştır. Bağımsızlık olasılıklarla, ayrıklık kümelerle ilgili bir kavramdır; Venn şemasına bakarak bağımsızlık söylenemez.
:::

:::ornek Örnek 4 — Öncüllü kavram sorusu
P(A) = 0,4 ve P(B) = 0,5 olan iki olay için aşağıdakilerden hangileri doğrudur?
I. A ve B bağımsız ise P(A∪B) = 0,7'dir.
II. A ve B ayrık ise P(A∣B) = 0'dır.
III. A ⊂ B ise P(B∣A) = 1'dir.

A) Yalnız I
B) Yalnız III
C) I ve II
D) II ve III
E) I, II ve III
---
I: bağımsızlıkta P(A∩B) = 0,2, P(A∪B) = 0,4 + 0,5 − 0,2 = 0,7; doğru. II: ayrıklıkta kesişim 0 olduğundan P(A∣B) = 0; doğru. III: A ⊂ B ise A gerçekleştiğinde B kesinlikle gerçekleşir, P(B∣A) = P(A)/P(A) = 1; doğru. Yanıt **E**.
:::

**Sınav ipucu:** Bağımsızlık sorusunda tek yapmanız gereken P(A∩B) ile P(A)·P(B)'yi karşılaştırmaktır; çapraz tabloda bunu herhangi bir hücre için yapın, bir hücrede bile eşitlik bozulursa değişkenler bağımlıdır.

## 4. Toplam Olasılık ve Bayes Teoremi

B₁, B₂, ..., Bₖ olayları ayrık ve birleşimleri S ise (**parçalanış**), herhangi bir A olayı için:

**Toplam olasılık:** P(A) = P(B₁)P(A∣B₁) + ... + P(Bₖ)P(A∣Bₖ)

**Bayes teoremi:** P(Bⱼ∣A) = P(Bⱼ)P(A∣Bⱼ) / ΣP(Bᵢ)P(A∣Bᵢ)

Burada P(Bⱼ) **önsel (a priori)**, P(Bⱼ∣A) **sonsal (a posteriori)** olasılık, P(A∣Bⱼ) ise **olabilirliktir**. Thomas Bayes'in fikri ölümünden sonra 1763'te yayımlanmış, P.-S. Laplace tarafından genelleştirilmiştir.

Pratik çözüm için **ağaç diyagramı** kurun: birinci dallar önsel olasılıklar, ikinci dallar koşullu olasılıklardır. Her yolun olasılığı dalların çarpımıdır; istenen yolu, ilgili olayı içeren yolların toplamına bölün.

:::ornek Örnek 5 — Tedarikçi seçimi
Bir firma parçalarının %60'ını T1, %30'unu T2, %10'unu T3 tedarikçisinden almaktadır. Kusur oranları sırasıyla %1, %2 ve %4'tür. Kusurlu çıkan bir parçanın T3'ten gelmiş olma olasılığı kaçtır?

A) 0,10
B) 0,04
C) 0,375
D) 0,016
E) 0,25
---
Yollar: T1 ve kusur 0,6·0,01 = 0,006; T2 ve kusur 0,3·0,02 = 0,006; T3 ve kusur 0,1·0,04 = 0,004. P(kusur) = 0,016. P(T3∣kusur) = 0,004/0,016 = **0,25**. Yanıt **E**. 0,10 önsel olasılıktır; yüksek kusur oranı T3'ün sonsal payını 2,5 katına çıkarmıştır. 0,016 ise toplam kusur olasılığıdır.
:::

:::ornek Örnek 6 — Tarama testi
Bir hastalığın yaygınlığı %1'dir. Test hastaların %90'ında pozitif (duyarlılık), sağlıklıların %95'inde negatif (özgüllük) sonuç vermektedir. Pozitif sonuç alan kişinin hasta olma olasılığı yaklaşık kaçtır?

A) 0,90
B) 0,154
C) 0,009
D) 0,95
E) 0,5
---
P(+∣H)P(H) = 0,9·0,01 = 0,009. Yanlış pozitif: P(+∣H')P(H') = 0,05·0,99 = 0,0495. P(+) = 0,0585. P(H∣+) = 0,009/0,0585 ≈ **0,154**. Yanıt **B**. A seçeneği duyarlılıktır; P(+∣H) ile P(H∣+)'yi karıştırmak "taban oranı yanılgısı" olarak bilinir.
:::

:::dikkat Koşulu ters çevirmeyin
P(A∣B) ile P(B∣A) farklı sorulardır: "Hastaysa testin pozitif çıkma olasılığı" duyarlılıktır; "test pozitifse hasta olma olasılığı" Bayes ile hesaplanır ve yaygınlığa (önsel olasılığa) güçlü biçimde bağlıdır. Sınavda seçeneklerden biri neredeyse her zaman ters koşullu olasılıktır.
:::

**Sınav ipucu:** Bayes sorusunu ağaçla çözün ve paydayı (toplam olasılık) mutlaka ayrı yazın; bazı sorular yalnızca paydayı, yani toplam olasılık kuralını sorar.

## 5. Rastlantı Değişkenleri ve Dağılım Fonksiyonları

**Rastlantı değişkeni**, örneklem uzayındaki her sonuca bir gerçek sayı atayan fonksiyondur (ör. iki zarın toplamı, bir ampulün ömrü).

### Kesikli rastlantı değişkeni

Sonlu ya da sayılabilir sonsuz değer alır. **Olasılık fonksiyonu** p(x) = P(X = x) için iki koşul vardır: p(x) ≥ 0 ve Σp(x) = 1. **Dağılım fonksiyonu** F(x) = P(X ≤ x) = Σ(t ≤ x) p(t) basamaklıdır; sıçrama yükseklikleri olasılıkları verir: P(X = a) = F(a) − F(a⁻).

### Sürekli rastlantı değişkeni

Bir aralıktaki her değeri alabilir. **Olasılık yoğunluk fonksiyonu** f(x) için f(x) ≥ 0 ve ∫f(x)dx = 1 koşulları aranır. Olasılık eğri altındaki alandır: P(a ≤ X ≤ b) = ∫ₐᵇ f(x)dx = F(b) − F(a). Dağılım fonksiyonu süreklidir ve f(x) = F'(x).

| Özellik | Kesikli | Sürekli |
|---|---|---|
| Fonksiyon | p(x) = P(X = x) | f(x) yoğunluk (olasılık değil) |
| Koşul | Σp(x) = 1 | ∫f(x)dx = 1 |
| Nokta olasılığı | Pozitif olabilir | Daima 0 |
| F(x) | Basamaklı | Sürekli, F' = f |
| E(X) | Σx·p(x) | ∫x·f(x)dx |

Dağılım fonksiyonunun genel özellikleri: azalmayandır, lim(x → −∞) F(x) = 0, lim(x → ∞) F(x) = 1 ve sağdan süreklidir.

:::ornek Örnek 7 — Dağılım fonksiyonundan beklenen değer
Kesikli X'in dağılım fonksiyonu F(1) = 0,2; F(2) = 0,5; F(3) = 0,9; F(4) = 1'dir (X yalnızca 1, 2, 3, 4 değerlerini alır). E(X) kaçtır?

A) 2,5
B) 2,6
C) 3
D) 2,4
E) 2,2
---
Olasılıklar ardışık farklardır: P(1) = 0,2; P(2) = 0,3; P(3) = 0,4; P(4) = 0,1. E(X) = 0,2 + 0,6 + 1,2 + 0,4 = **2,4**. Yanıt **D**. F değerlerini olasılık sanıp çarpmak (1·0,2 + 2·0,5 + ...) en sık hatadır. 2,5 ise değerlerin basit ortalamasıdır.
:::

:::ornek Örnek 8 — Yoğunluk fonksiyonunda sabit
X'in yoğunluk fonksiyonu 0 ≤ x ≤ 2 için f(x) = c·x(2 − x), diğer yerlerde 0'dır. c ve E(X) sırasıyla nedir?

A) 3/4 ve 1
B) 4/3 ve 1
C) 3/4 ve 4/3
D) 1/2 ve 1
E) 3/8 ve 1
---
∫₀² c(2x − x²)dx = c(4 − 8/3) = c·4/3 = 1 → c = **3/4**. Yoğunluk x = 1 çevresinde simetrik (parabol) olduğundan E(X) = **1**. Yanıt **A**. B seçeneği integral sonucunu ters çevirmeden almıştır.
:::

:::ornek Örnek 9 — Dağılım fonksiyonundan olasılık ve medyan
x ≥ 1 için F(x) = 1 − 1/x² (x < 1 için 0) olarak veriliyor. P(X > 2) ve medyan sırasıyla nedir?

A) 3/4 ve √2
B) 1/4 ve 2
C) 1/4 ve √2
D) 1/2 ve √2
E) 1/4 ve 1,5
---
P(X > 2) = 1 − F(2) = 1 − (1 − 1/4) = **1/4**. Medyan: 1 − 1/m² = 0,5 → m² = 2 → m = **√2** ≈ 1,414. Yanıt **C**. A seçeneği F(2)'yi P(X > 2) sanar.
:::

**Sınav ipucu:** Yoğunluktan sabit bulma sorusu neredeyse her sınavda gelir: integrali 1'e eşitleyin. Ardından gelen soru genellikle bir olasılık, ortalama ya da medyandır; F(x)'i bir kez çıkarırsanız hepsini hızla bulursunuz.

## 6. Beklenen Değer ve Varyans

**Beklenen değer** dağılımın ağırlık merkezidir: E(X) = Σx·p(x) ya da ∫x·f(x)dx. Bir fonksiyonun beklenen değeri E[g(X)] = Σg(x)p(x) ile bulunur.

**Varyans:** Var(X) = E[(X − μ)²] = E(X²) − [E(X)]². Standart sapma σ = √Var(X).

| Özellik | Formül |
|---|---|
| Sabit | E(c) = c, Var(c) = 0 |
| Doğrusal dönüşüm | E(aX + b) = aE(X) + b |
| Doğrusal dönüşüm | Var(aX + b) = a²Var(X) |
| Toplam | E(X + Y) = E(X) + E(Y) (her zaman) |
| Bağımsız çarpım | E(XY) = E(X)E(Y) |
| Bağımsız toplam | Var(X ± Y) = Var(X) + Var(Y) |

Beklenen değerin toplama özelliği bağımlı değişkenlerde de geçerlidir; varyansın toplama özelliği ise kovaryans sıfır değilse geçerli değildir. Standartlaştırılmış değişken Z = (X − μ)/σ'nın ortalaması 0, varyansı 1'dir.

:::ornek Örnek 10 — Varyans hesabı
Örnek 7'deki X için (P(1) = 0,2; P(2) = 0,3; P(3) = 0,4; P(4) = 0,1) Var(X) kaçtır?

A) 6,6
B) 0,84
C) 0,92
D) 5,76
E) 1,24
---
E(X²) = 1·0,2 + 4·0,3 + 9·0,4 + 16·0,1 = 0,2 + 1,2 + 3,6 + 1,6 = 6,6. Var(X) = 6,6 − 2,4² = 6,6 − 5,76 = **0,84**. Yanıt **B**. A seçeneği ikinci ham moment, D ise ortalamanın karesidir.
:::

:::ornek Örnek 11 — Sigorta primi (beklenen değer uygulaması)
Bir sigorta şirketi bir yıllık poliçede %1 olasılıkla 200.000 TL tazminat ödemektedir. Şirket poliçe başına 500 TL idari gider beklediğine ve beklenen kârını sıfır tutmak istediğine göre primi kaç TL belirlemelidir?

A) 2.000
B) 2.500
C) 1.500
D) 200.500
E) 3.000
---
Beklenen tazminat 0,01·200.000 = 2.000 TL. Beklenen kâr = prim − 2.000 − 500 = 0 → prim = **2.500 TL**. Yanıt **B**. A seçeneği giderleri unutur; "adil prim" kavramı beklenen değerin doğrudan uygulamasıdır.
:::

**Sınav ipucu:** Varyans sorularında E(X²)'yi ayrı satıra yazın; seçeneklerde E(X²), [E(X)]² ve standart sapma çeldirici olarak bulunur.

## 7. Ortak Dağılımlar, Kovaryans ve Korelasyon

İki kesikli değişkenin **ortak olasılık fonksiyonu** p(x, y) = P(X = x, Y = y) bir tabloyla verilir. **Marjinal dağılım** satır ya da sütun toplamıdır: pX(x) = Σᵧ p(x, y). **Koşullu dağılım** p(y∣x) = p(x, y)/pX(x). X ile Y **bağımsızdır** ⇔ her (x, y) için p(x, y) = pX(x)·pY(y).

**Kovaryans:** Cov(X, Y) = E[(X − μX)(Y − μY)] = E(XY) − E(X)E(Y). Pozitif kovaryans değişkenlerin birlikte artma eğilimini, negatif kovaryans ters yönlü eğilimi gösterir; büyüklüğü birime bağlıdır.

**Korelasyon katsayısı:** ρ = Cov(X, Y)/(σX·σY); birimsizdir ve −1 ≤ ρ ≤ 1. ∣ρ∣ = 1 yalnızca Y = aX + b tam doğrusal ilişkisinde gerçekleşir.

Doğrusal bileşimlerin varyansı:
- Var(aX + bY) = a²Var(X) + b²Var(Y) + 2ab·Cov(X, Y)
- Cov(aX + b, cY + d) = ac·Cov(X, Y)
- Corr(aX + b, cY + d) = işaret(ac)·Corr(X, Y)

:::ornek Örnek 12 — Ortak tablodan kovaryans
X, Y ∈ {1, 2} ve p(1,1) = 0,1; p(1,2) = 0,4; p(2,1) = 0,3; p(2,2) = 0,2'dir. Cov(X, Y) kaçtır?

A) 0,1
B) 2,3
C) −0,1
D) 0
E) −0,4
---
P(X = 1) = 0,5, P(X = 2) = 0,5 → E(X) = 1,5. P(Y = 1) = 0,4, P(Y = 2) = 0,6 → E(Y) = 1,6. E(XY) = 1·0,1 + 2·0,4 + 2·0,3 + 4·0,2 = 2,3. Cov = 2,3 − 1,5·1,6 = 2,3 − 2,4 = **−0,1**. Yanıt **C**. Negatif kovaryans X büyükken Y'nin küçük olma eğilimini gösterir; B seçeneği E(XY)'yi kovaryans sanır.
:::

:::ornek Örnek 13 — Portföy riski
İki yatırım aracının getirilerinin varyansları 9 ve 16, korelasyon katsayısı −0,5'tir. İki getirinin toplamının varyansı kaçtır?

A) 13
B) 25
C) 37
D) 19
E) 7
---
Cov = ρ·σX·σY = −0,5·3·4 = −6. Var(X + Y) = 9 + 16 + 2·(−6) = **13**. Yanıt **A**. B seçeneği kovaryansı yok sayar, C ise işareti pozitif alır. Negatif korelasyonlu varlıkları birleştirmek riski azaltır; çeşitlendirmenin istatistiksel temeli budur.
:::

:::dikkat Sıfır kovaryans bağımsızlık değildir
Bağımsız değişkenlerin kovaryansı sıfırdır; ancak sıfır kovaryans yalnızca **doğrusal** ilişkinin yokluğunu gösterir. X, −1, 0, 1 değerlerini eşit olasılıkla alsın ve Y = X² olsun: E(XY) = E(X³) = 0, E(X) = 0, dolayısıyla Cov = 0; oysa Y tamamen X'e bağlıdır. İstisna: X ve Y ortak normal dağılıyorsa sıfır korelasyon bağımsızlık demektir.
:::

**Sınav ipucu:** Ortak tablo sorularında önce satır ve sütun toplamlarını (marjinalleri) tablonun kenarına yazın; kovaryans, koşullu olasılık ve bağımsızlık sorularının tamamı bu toplamlarla çözülür.

## 8. Moment Çıkaran Fonksiyon

X'in **moment çıkaran fonksiyonu** (MÇF): M(t) = E(e^(tX)), sıfırı içeren bir aralıkta tanımlı olduğunda kullanılır. Adını, türevlerinin sıfırdaki değerlerinin ham momentleri vermesinden alır:

- M(0) = 1
- M'(0) = E(X), M''(0) = E(X²), genel olarak M⁽ᵏ⁾(0) = E(Xᵏ)
- Var(X) = M''(0) − [M'(0)]²

Özellikler:
- **Teklik:** İki değişkenin MÇF'leri sıfır çevresinde eşitse dağılımları aynıdır.
- **Doğrusal dönüşüm:** M_(aX+b)(t) = e^(bt)·M_X(at).
- **Bağımsız toplam:** M_(X+Y)(t) = M_X(t)·M_Y(t). Bu özellik, bağımsız Poisson değişkenlerinin toplamının Poisson, bağımsız normal değişkenlerin toplamının normal olduğunu göstermekte kullanılır.

Sık karşılaşılan MÇF'ler: Bernoulli (1 − p) + peᵗ; binom [(1 − p) + peᵗ]ⁿ; Poisson e^(λ(eᵗ − 1)); üstel (ortalama θ) 1/(1 − θt); normal e^(μt + σ²t²/2).

:::ornek Örnek 14 — MÇF'den ortalama ve varyans
X'in moment çıkaran fonksiyonu M(t) = e^(3t + 2t²) olarak veriliyor. E(X) ve Var(X) sırasıyla nedir?

A) 3 ve 2
B) 3 ve 13
C) 2 ve 3
D) 3 ve 4
E) 9 ve 4
---
M'(t) = (3 + 4t)·M(t) → M'(0) = 3. M''(t) = 4M(t) + (3 + 4t)²M(t) → M''(0) = 4 + 9 = 13. Var(X) = 13 − 9 = **4**. Yanıt **D**. Bu MÇF μ = 3, σ²/2 = 2 yani σ² = 4 olan normal dağılımın MÇF'sidir. A seçeneği üsteki t² katsayısını doğrudan varyans sanır; B ise ikinci ham momenttir.
:::

**Sınav ipucu:** MÇF sorularında önce fonksiyonun hangi bilinen dağılıma ait olduğunu tanımaya çalışın; tanırsanız türev almadan parametrelerden ortalama ve varyansı yazabilirsiniz.

## 9. Özet Tablo

| Kavram | Hap bilgi |
|---|---|
| Toplama kuralı | P(A∪B) = P(A) + P(B) − P(A∩B) |
| Tümleyen | P(A') = 1 − P(A) |
| Koşullu olasılık | P(A∣B) = P(A∩B)/P(B) |
| Bağımsızlık | P(A∩B) = P(A)P(B) |
| Ayrıklık | P(A∩B) = 0 |
| Toplam olasılık | P(A) = ΣP(Bᵢ)P(A∣Bᵢ) |
| Bayes | Sonsal ∝ önsel × olabilirlik |
| Kesikli | Σp(x) = 1 |
| Sürekli | ∫f(x)dx = 1, P(X = a) = 0 |
| Varyans | E(X²) − [E(X)]² |
| Dönüşüm | Var(aX + b) = a²Var(X) |
| Kovaryans | E(XY) − E(X)E(Y) |
| Toplamın varyansı | VarX + VarY + 2Cov |
| Korelasyon | Cov/(σXσY), birimsiz |
| MÇF | M⁽ᵏ⁾(0) = E(Xᵏ); toplamda çarpım |

:::akilda Akılda kalsın
- Ayrık ≠ bağımsız; pozitif olasılıklı ayrık olaylar bağımlıdır.
- "En az bir" = 1 − "hiçbiri".
- Koşulu ters çevirmeyin: P(A∣B) ≠ P(B∣A).
- Yoğunluk olasılık değildir; olasılık alandır.
- Beklenen değer her zaman toplanır; varyans ancak kovaryans sıfırsa.
- Cov = 0 bağımsızlığı garanti etmez.
:::

**Sınav ipucu:** Özet tablodaki formüllerin her biri tek başına bir soru olabilir; özellikle Var(aX + bY) ve Bayes formülünü sınav öncesi kâğıda yazarak tekrar edin.

## 10. Sınava hazırlık: soru tipleri ve stratejiler

- **Klasik olasılık:** Zar, para, torba, kart. Strateji: örneklem uzayını sayın; iadeli/iadesiz ayrımını belirleyin.
- **Toplama ve tümleyen kuralı:** "En az", "hiçbiri", "yalnız biri". Strateji: Venn şeması çizin, kesişimi bir kez sayın.
- **Koşullu olasılık ve çapraz tablo:** Strateji: koşulun belirttiği satır ya da sütunu yeni örneklem uzayı olarak alın.
- **Bağımsızlık-ayrıklık öncülleri:** Strateji: tanımları formülle yazıp her öncülü ayrı test edin.
- **Bayes ve toplam olasılık:** Fabrika, tedarikçi, tarama testi senaryoları. Strateji: ağaç diyagramı; önsel, olabilirlik, payda.
- **Yoğunluk fonksiyonu:** Sabit, olasılık, ortalama, varyans, medyan. Strateji: integral = 1, ardından F(x).
- **Beklenen değer uygulamaları:** Oyun, sigorta, kâr. Strateji: her sonucu olasılığıyla çarpıp toplayın, kayıpları negatif yazın.
- **Kovaryans ve korelasyon:** Ortak tablo, doğrusal bileşim. Strateji: marjinalleri yazın, formülleri uygulayın; işaretlere dikkat edin.
- **MÇF:** Strateji: tanıdık dağılımı fark edin ya da iki kez türev alıp t = 0 koyun.

**Sınav ipucu:** Olasılık sorularında seçenekler genellikle aynı veriden farklı hatalarla elde edilir (koşulu ters çevirme, kesişimi çıkarmama, iadeli-iadesiz karışıklığı); sonucunuzu bulduktan sonra mantık kontrolü yapın: olasılık 0 ile 1 arasında mı, varyans pozitif mi, korelasyon −1 ile 1 arasında mı?

:::dayanak Kaynak ve dayanak
- ÖSYM KPSS A Grubu İstatistik testi (40 soru) kapsamı; osym.gov.tr bu ortamdan erişilemedi, konu kapsamı hazırlık kaynakları ve ÖSYM'nin yayımladığı geçmiş yıl KPSS İstatistik testlerinin konu dağılımından ikincil olarak doğrulandı.
- A. N. Kolmogorov, Grundbegriffe der Wahrscheinlichkeitsrechnung (1933): olasılığın aksiyomatik temeli.
- T. Bayes, "An Essay towards Solving a Problem in the Doctrine of Chances" (1763, ölümünden sonra); P.-S. Laplace: Bayes teoreminin genelleştirilmesi ve klasik olasılık tanımı.
- Lisans düzeyi olasılık ve matematiksel istatistik ders kitaplarındaki standart tanımlar (rastlantı değişkeni, beklenen değer, kovaryans, moment çıkaran fonksiyon).
- Tüm sayısal örnekler özgündür ve betikle doğrulanmıştır.
:::
