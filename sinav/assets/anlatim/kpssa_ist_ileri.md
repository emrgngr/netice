:::bilgi Bu konuda neler öğreneceksiniz?
- Parametrik olmayan yöntemlerin ne zaman ve neden kullanıldığını, parametrik testlerle karşılıklarını
- İşaret testi, Wilcoxon işaretli sıralar testi, Mann-Whitney U testi, Kruskal-Wallis H testi, Friedman testi ve Spearman sıra korelasyonunu
- Temel bileşenler analizinde özdeğer, açıklanan varyans, bileşen yükü ve bileşen sayısı ölçütlerini
- Faktör analizinde ortak varyans, KMO, Bartlett testi ve döndürme yöntemlerini
- Kümeleme analizinde uzaklık ölçülerini, hiyerarşik yöntemleri ve k-ortalamalar algoritmasını
- Diskriminant analizinin amacını, varsayımlarını ve sınıflandırma kuralını
- Markov zincirlerinde geçiş matrisi, n adımlı geçiş, durağan dağılım ve emici durumları
- Poisson sürecinin tanımını, gelişler arası sürelerin üstel dağılımını ve süreçlerin birleştirilmesini
:::

## 1. Parametrik Olmayan Yöntemlere Giriş

### Neden parametrik olmayan yöntemler?

t testi, F testi ve Pearson korelasyonu gibi **parametrik** yöntemler, verinin belirli bir dağılımdan (çoğunlukla normal) geldiğini ve en az aralıklı ölçekte olduğunu varsayar. Bu varsayımlar sağlanmadığında **parametrik olmayan (dağılımdan bağımsız)** yöntemler kullanılır. Bu yöntemler veriyi **işaretlere** ya da **sıralara** dönüştürerek çalışır.

Tercih edildiği durumlar:

- Veri **sıralı (ordinal)** ölçekte ise (memnuniyet sıralaması, derece).
- Örneklem küçük ve normallik sınanamıyor ya da açıkça ihlal ediliyorsa.
- **Aykırı değerler** varsa: sıralar uç değerlerin etkisini sınırlar.
- Hipotez ortalama yerine **medyan** ya da dağılımın konumu hakkındaysa.

Sınırlılıklar: Parametrik varsayımlar gerçekten sağlanıyorsa parametrik olmayan testler bilginin bir kısmını kullanmadığı için **daha düşük güce** sahiptir (göreli verimlilik). Örneğin normal dağılımda Mann-Whitney testinin t testine göre asimptotik göreli verimliliği yaklaşık 0,955'tir; yani güç kaybı küçüktür.

### Parametrik testlerin karşılıkları

| Durum | Parametrik | Parametrik olmayan |
|---|---|---|
| Bağımsız iki grup | Bağımsız t | Mann-Whitney U (Wilcoxon sıra toplamı) |
| Eşleştirilmiş iki ölçüm | Eşleştirilmiş t | Wilcoxon işaretli sıralar, işaret testi |
| Bağımsız k grup | Tek yönlü ANOVA | Kruskal-Wallis H |
| Aynı deneklerde k koşul | Tekrarlı ölçümler ANOVA | Friedman |
| İki değişken ilişkisi | Pearson r | Spearman rₛ, Kendall τ |

:::ornek Örnek 1 — Vaka: test seçimi
Bir hastanede üç farklı servis (dahiliye, cerrahi, pediatri) için rastgele seçilen hastalardan beşli Likert tipi memnuniyet puanları toplanmıştır. Her hasta yalnız bir serviste yatmıştır. Servisler arasında memnuniyet farkı olup olmadığını sınamak için en uygun test hangisidir?

A) Friedman testi
B) Wilcoxon işaretli sıralar testi
C) Kruskal-Wallis H testi
D) Eşleştirilmiş t testi
E) Mann-Whitney U testi
---
Üç **bağımsız** grup vardır ve veri **sıralı** ölçektedir; tek yönlü ANOVA'nın parametrik olmayan karşılığı Kruskal-Wallis testidir.

Friedman aynı deneklerin farklı koşullarda ölçüldüğü bağımlı tasarımlar içindir; burada her hasta tek serviste yer aldığından gruplar bağımsızdır. Mann-Whitney ve Wilcoxon yalnız iki grup içindir. **Doğru cevap: C.**
:::

**Sınav ipucu:** Test seçimi sorularında iki soruyu sırayla sorun: "Kaç grup?" ve "Gruplar bağımsız mı, eşleştirilmiş mi?" Bu iki cevap tablodaki satırı doğrudan verir.

## 2. İşaret Testi ve Wilcoxon İşaretli Sıralar Testi

### İşaret testi

Eşleştirilmiş gözlemlerde (önce–sonra) her çiftin farkının yalnız **işareti** kaydedilir. **Sıfır farklar analizden çıkarılır** ve n kalan çift sayısıdır. H₀ (medyan fark = 0) altında pozitif işaret sayısı X ~ **Binom(n; 0,5)** dağılır, E(X) = n/2. Tek örneklem medyan testi olarak da kullanılır: her gözlem hipotez edilen medyanla karşılaştırılır.

Büyük örneklemde (n > 25 civarı) normal yaklaşım: z = (X − n/2)/(√n/2).

:::ornek Örnek 2 — İşlem: işaret testi p değeri
Yeni bir ergonomik sandalyenin bel ağrısını azaltıp azaltmadığını incelemek için 9 çalışanın ağrı puanları önce ve sonra ölçülmüştür. 7 kişide azalma, 1 kişide artış görülmüş, 1 kişide değişiklik olmamıştır. İşaret testine göre tek yönlü p değeri P(X ≥ 7) yaklaşık kaçtır?

A) 0,020
B) 0,090
C) 0,070
D) 0,035
E) 0,004
---
Değişmeyen çalışan çıkarılır; n = 8. H₀ altında X ~ Binom(8; 0,5).

P(X ≥ 7) = [C(8, 7) + C(8, 8)]/2⁸ = (8 + 1)/256 = 9/256 ≈ 0,035.

0,070 çift yönlü p değeridir. n'yi 9 alarak hesap yapmak da farklı (yanlış) sonuç verir; bağlar mutlaka atılmalıdır. α = 0,05'te H₀ reddedilir. **Doğru cevap: D.**
:::

### Wilcoxon işaretli sıralar testi

1. Farklar hesaplanır, sıfır farklar atılır.
2. **Mutlak farklar** küçükten büyüğe sıralanır; bağlı değerlere ortalama sıra verilir.
3. Her sıraya ilgili farkın işareti verilir.
4. T⁺ (pozitif sıralar toplamı) ve T⁻ hesaplanır. **T⁺ + T⁻ = n(n + 1)/2.**
5. H₀ altında E(T) = n(n + 1)/4, Var(T) = n(n + 1)(2n + 1)/24.

Test, farkların dağılımının **simetrik** olduğunu varsayar (normallik gerekmez). Farkların büyüklüğünü de kullandığından işaret testinden genellikle daha güçlüdür.

:::ornek Örnek 3 — İşlem: Wilcoxon sıra toplamları
Yedi çiftin farkları 2, −4, 5, 1, −3, 6, 7'dir. T⁺ ve T⁻ sırasıyla kaçtır?

A) 21 ve 7
B) 5 ve 2
C) 7 ve 21
D) 28 ve 7
E) 21 ve 28
---
Mutlak farklar 1, 2, 3, 4, 5, 6, 7 olup sıraları da aynıdır. Negatif farklar −4 ve −3'ün sıraları 4 ve 3 → T⁻ = 7. Pozitif farkların sıraları 1, 2, 5, 6, 7 → T⁺ = 21.

Kontrol: 21 + 7 = 28 = 7 · 8/2. "5 ve 2" işaret sayılarıdır ve işaret testinin istatistiğidir. **Doğru cevap: A.**
:::

:::dikkat Sık yapılan hata: sıfır farkları saymak
Hem işaret testinde hem Wilcoxon testinde **sıfır farklar n'den çıkarılır**. Sıfırları n'de tutmak beklenen değeri, varyansı ve p değerini bozar. Wilcoxon'da ise sıralama **mutlak** farklarla yapılır; işaretli değerleri sıralamak en sık yapılan işlem hatasıdır.
:::

**Sınav ipucu:** Wilcoxon sorularında T⁺ + T⁻ = n(n + 1)/2 kontrolünü her zaman yapın; şıklardaki çeldiricilerin çoğu bu toplamı sağlamaz.

## 3. Mann-Whitney U, Kruskal-Wallis, Friedman ve Spearman

### Mann-Whitney U testi

İki bağımsız grubun gözlemleri **birlikte** sıralanır. Birinci grubun sıra toplamı R₁ ise:

- U₁ = R₁ − n₁(n₁ + 1)/2, U₂ = n₁n₂ − U₁
- H₀ altında E(U) = n₁n₂/2, Var(U) = n₁n₂(n₁ + n₂ + 1)/12
- Küçük örneklemde küçük U tablo kritik değeriyle karşılaştırılır; büyük örneklemde z = (U − E(U))/√Var(U).

U₁, birinci gruptaki bir gözlemin ikinci gruptaki bir gözlemden büyük olduğu çift sayısını verir. Wilcoxon sıra toplamı testi Mann-Whitney ile eşdeğerdir.

:::ornek Örnek 4 — İşlem: U istatistiği
A grubunun değerleri 12, 15, 18; B grubunun değerleri 10, 14, 20, 22'dir. Birleştirilmiş sıralamaya göre Uₐ ve U_B sırasıyla kaçtır?

A) 11 ve 17
B) 5 ve 7
C) 7 ve 5
D) 11 ve 1
E) 5 ve 12
---
Birleştirilmiş sıralama: 10(1), 12(2), 14(3), 15(4), 18(5), 20(6), 22(7). Rₐ = 2 + 4 + 5 = 11.

Uₐ = 11 − 3 · 4/2 = 11 − 6 = 5; U_B = 3 · 4 − 5 = 7.

Doğrudan sayımla kontrol: A'daki her değerin B'dekilerden kaçını geçtiği: 12 → 1, 15 → 2, 18 → 2; toplam 5. 11 sıra toplamıdır, U değildir. **Doğru cevap: B.**
:::

### Kruskal-Wallis H testi

k bağımsız grubun N gözlemi birlikte sıralanır; Rᵢ i'nci grubun sıra toplamıdır:

**H = [12/(N(N + 1))] · Σ(Rᵢ²/nᵢ) − 3(N + 1)**

H₀ altında H yaklaşık **χ²(k − 1)** dağılır. H büyükse gruplar arasında fark vardır; hangi grupların farklı olduğu için ikili karşılaştırmalar (ör. Dunn testi) yapılır. Bağ çoksa H, bağ düzeltme çarpanına bölünür.

:::ornek Örnek 5 — İşlem: H istatistiği
Her birinde 4 gözlem bulunan üç bağımsız grubun sıra toplamları 15, 30 ve 33'tür. H yaklaşık kaçtır ve %5 düzeyinde (χ²(2; 0,05) ≈ 5,99) karar nedir?

A) 3,58; H₀ reddedilmez
B) 3,58; H₀ reddedilir
C) 42,58; H₀ reddedilir
D) 7,15; H₀ reddedilir
E) 1,79; H₀ reddedilmez
---
N = 12; sıra toplamları 15 + 30 + 33 = 78 = 12 · 13/2 (kontrol tutuyor).

Σ(Rᵢ²/nᵢ) = (225 + 900 + 1.089)/4 = 553,5. H = [12/(12 · 13)] · 553,5 − 3 · 13 ≈ 42,58 − 39 = 3,58.

3,58 < 5,99 olduğundan grupların dağılımlarının aynı olduğu hipotezi reddedilemez. 42,58, son terimi çıkarmamaktan gelir. **Doğru cevap: A.**
:::

### Friedman testi

Aynı n denek (ya da blok) k koşulda ölçülür; her deneğin değerleri **kendi içinde** 1'den k'ye sıralanır. Koşulların sıra toplamları karşılaştırılır; istatistik yaklaşık χ²(k − 1) dağılır. Rastgele blok tasarımının parametrik olmayan karşılığıdır.

### Spearman sıra korelasyonu

Her iki değişken ayrı ayrı sıralanır, sıra farkları dᵢ bulunur:

**rₛ = 1 − 6Σd²/[n(n² − 1)]** (bağ yokken)

−1 ile +1 arasındadır; tekdüze (monoton) ilişkiyi ölçer. Kendall τ, uyumlu ve uyumsuz çiftlere dayalı diğer bir sıra korelasyonudur.

:::ornek Örnek 6 — İşlem: Spearman
Beş yarışmacının iki jüri tarafından verilen sıraları şöyledir: birinci jüri 1, 2, 3, 4, 5; ikinci jüri 2, 1, 4, 3, 5. Spearman sıra korelasyonu kaçtır?

A) 0,20
B) 0,90
C) 0,60
D) 0,80
E) 0,96
---
Farklar −1, 1, −1, 1, 0 → Σd² = 4.

rₛ = 1 − 6 · 4/[5 · (25 − 1)] = 1 − 24/120 = 1 − 0,2 = 0,80. 0,20 çıkarılması gereken kesirdir. Jürilerin değerlendirmeleri güçlü biçimde uyumludur. **Doğru cevap: D.**
:::

**Sınav ipucu:** Sıra tabanlı her hesapta önce sıra toplamının N(N + 1)/2 olduğunu doğrulayın; bu tek kontrol sıralama hatalarını işlem yapmadan yakalar.

## 4. Temel Bileşenler Analizi

### Amaç ve mantık

**Temel bileşenler analizi (TBA)**, p tane ilişkili değişkeni, toplam varyansı azalan sırada açıklayan, birbiriyle **ilişkisiz** doğrusal bileşimlere (temel bileşenler) dönüştürür. Amaç **boyut indirgeme**: az sayıda bileşenle bilginin büyük kısmını korumak. Çoklu doğrusal bağlantı sorununda regresyona girdi olarak da kullanılır.

- Bileşenler, kovaryans (ya da korelasyon) matrisinin **özvektörleriyle** tanımlanır.
- Her bileşenin varyansı ilgili **özdeğerdir** (λ).
- Özdeğerler toplamı toplam varyansa eşittir; korelasyon matrisinde bu **p**'dir.
- j'inci bileşenin açıkladığı oran λⱼ/Σλ'dır.
- Değişken ile bileşen arasındaki korelasyon (yük): özvektör katsayısı · √λ.

### Kovaryans mı korelasyon mu?

Değişkenler farklı birimlerdeyse (TL, yıl, cm) **korelasyon matrisi** (standartlaştırılmış değişkenler) kullanılır; aksi hâlde sayısal varyansı büyük değişken ilk bileşeni tek başına belirler.

### Kaç bileşen?

- **Kaiser ölçütü:** Özdeğeri ≥ 1 olanlar (korelasyon matrisinde).
- **Yamaç (scree) grafiği:** Özdeğerlerin düzleşmeye başladığı "dirsek" noktasından önceki bileşenler.
- **Açıklanan varyans:** Birikimli oran belirli bir düzeye (ör. %70–80) ulaşana kadar.

:::ornek Örnek 7 — İşlem: Kaiser ve açıklanan varyans
Beş standartlaştırılmış değişkenle yapılan TBA'da özdeğerler 2,5; 1,2; 0,8; 0,3 ve 0,2'dir. Kaiser ölçütüne göre kaç bileşen tutulur ve bunlar toplam varyansın yüzde kaçını açıklar?

A) 2 bileşen; %74
B) 1 bileşen; %50
C) 3 bileşen; %90
D) 2 bileşen; %37
E) 2 bileşen; %92,5
---
Özdeğeri ≥ 1 olanlar 2,5 ve 1,2'dir; 2 bileşen tutulur. Toplam varyans 5'tir (değişken sayısı).

(2,5 + 1,2)/5 = 3,7/5 = 0,74 → %74. %92,5 değeri paydayı yanlışlıkla 4 almaktan gelir; %50 yalnız birinci bileşenin payıdır. **Doğru cevap: A.**
:::

**Sınav ipucu:** Korelasyon matrisiyle yapılan TBA sorularında özdeğerler toplamının değişken sayısına eşit olduğunu unutmayın; toplam verilmemişse bile payda budur.

## 5. Faktör Analizi

### Model

**Faktör analizi**, gözlenen değişkenlerin az sayıda **gizil (örtük) ortak faktör** ile her değişkene özgü bir hata tarafından üretildiğini varsayar: Xᵢ = lᵢ₁F₁ + … + lᵢₘFₘ + εᵢ. lᵢⱼ'ler **faktör yükleridir**.

- **Ortak varyans (communality):** hᵢ² = Σⱼ lᵢⱼ² (dik faktörlerde) — değişken varyansının ortak faktörlerce açıklanan kısmı.
- **Özgün varyans:** 1 − hᵢ² (standartlaştırılmış değişkende).
- **Açımlayıcı (keşfedici)** faktör analizi yapıyı veriden çıkarır; **doğrulayıcı** faktör analizi önceden kurulan yapıyı sınar.

### TBA ile farkı

TBA **toplam** varyansı açıklayan bileşimler üretir ve bir model varsaymaz; faktör analizi yalnız **ortak** varyansla ilgilenir ve gizil değişken modelidir.

### Uygunluk ölçütleri

- **KMO (Kaiser-Meyer-Olkin):** 0–1 arası; 0,5'in altı kabul edilmez, 0,8 ve üzeri çok iyi sayılır.
- **Bartlett küresellik testi:** H₀: korelasyon matrisi birim matristir. **Reddedilmesi** (anlamlı sonuç) faktör analizi için gereklidir.

### Döndürme

Yorumlanabilir **basit yapı** (her değişkenin tek faktöre yüksek yük vermesi) için eksenler döndürülür:

- **Dik (ortogonal):** Varimax, quartimax, equamax — faktörler ilişkisiz kalır.
- **Eğik (oblique):** Oblimin, promax — faktörler arası korelasyona izin verir.

Döndürme toplam açıklanan ortak varyansı ve ortak varyansları değiştirmez; yalnız faktörler arasında yeniden dağıtır.

:::ornek Örnek 8 — İşlem ve öncüllü: ortak varyans
Bir değişkenin iki dik faktör üzerindeki yükleri 0,7 ve 0,5'tir. Aşağıdakilerden hangileri doğrudur?
I. Ortak varyans 0,74'tür.
II. Özgün varyans 0,26'dır.
III. Varimax döndürmesinden sonra ortak varyans değişir.

A) Yalnız I
B) I ve III
C) II ve III
D) I ve II
E) I, II ve III
---
h² = 0,7² + 0,5² = 0,49 + 0,25 = 0,74 (I doğru). Özgün varyans 1 − 0,74 = 0,26 (II doğru).

Dik döndürme yükleri değiştirir ama bir değişkenin yükleri kareleri toplamını korur; ortak varyans değişmez (III yanlış). **Doğru cevap: D.**
:::

:::dikkat Sık yapılan hata: TBA ile faktör analizini aynı saymak
İki yöntem de boyut indirger ve çıktıları benzer görünür; ama TBA **bileşenleri değişkenlerin bileşimi** olarak tanımlar, faktör analizi ise **değişkenleri faktörlerin bileşimi** olarak modeller. "Gizil değişken", "ortak varyans", "özgün hata" ifadeleri faktör analizine; "toplam varyans", "ilişkisiz doğrusal bileşim" ifadeleri TBA'ya aittir.
:::

**Sınav ipucu:** Faktör analizinde KMO "yüksek olmalı", Bartlett "anlamlı olmalı" diye ezberleyin; şıklarda bunların tersi verilerek çeldirici kurulur.

## 6. Kümeleme ve Diskriminant Analizi

### Kümeleme analizi

Grupları **önceden bilinmeyen** gözlemleri, kendi içinde benzer ve birbirinden farklı kümelere ayırır (**denetimsiz** öğrenme).

**Uzaklık ölçüleri:**

- Öklid: √Σ(xᵢ − yᵢ)²
- Kareli Öklid: Σ(xᵢ − yᵢ)² (Ward yönteminde)
- Manhattan (şehir bloğu): Σ∣xᵢ − yᵢ∣
- Değişkenler farklı birimlerdeyse önce standartlaştırma yapılır.

**Hiyerarşik birleştirici yöntemler:** Her gözlem ayrı küme olarak başlar; en yakın iki küme adım adım birleştirilir; sonuç **dendrogramla** gösterilir. Kümeler arası uzaklık tanımına göre:

- **Tek bağlantı (en yakın komşu):** En yakın iki üye arası uzaklık; zincirleme eğilimi.
- **Tam bağlantı (en uzak komşu):** En uzak iki üye; yoğun, küçük kümeler.
- **Ortalama bağlantı:** Tüm çiftlerin ortalama uzaklığı.
- **Ward:** Küme içi kareler toplamındaki artışı en küçükleyen birleşme.

**Hiyerarşik olmayan (k-ortalamalar):** Küme sayısı k **önceden belirlenir**; gözlemler en yakın merkeze atanır, merkezler küme ortalamalarıyla güncellenir, atama değişmeyene kadar yinelenir.

:::ornek Örnek 9 — İşlem: k-ortalamalar ataması
k-ortalamalar algoritmasında iki küme merkezi (1, 2) ve (6, 8)'dir. (3, 4) gözlemi Öklid uzaklığına göre hangi kümeye atanır?

A) Uzaklıklar eşit olduğundan atanamaz.
B) İkinci kümeye; uzaklık 5
C) Birinci kümeye; uzaklık yaklaşık 2,83
D) Birinci kümeye; uzaklık 4
E) İkinci kümeye; uzaklık yaklaşık 2,83
---
Birinci merkeze uzaklık √[(3 − 1)² + (4 − 2)²] = √8 ≈ 2,83; ikinci merkeze √[(3 − 6)² + (4 − 8)²] = √25 = 5.

Gözlem en yakın merkeze, yani birinci kümeye atanır. 4 değeri Manhattan uzaklığıdır (2 + 2); soru Öklid uzaklığını istemektedir. **Doğru cevap: C.**
:::

### Diskriminant analizi

Gözlemlerin **hangi gruba ait olduğu bilinir** (**denetimli** sınıflandırma). Amaç, gruplar arası varyansın grup içi varyansa oranını en büyükleyen **diskriminant fonksiyonlarını** türetmek ve yeni gözlemleri sınıflandırmaktır.

- k grup için en çok min(k − 1, p) fonksiyon elde edilir.
- **Varsayımlar:** Her grupta çok değişkenli normallik, **eşit kovaryans matrisleri** (Box M testiyle sınanır), bağımsız gözlemler. Kovaryanslar farklıysa **kuadratik** diskriminant analizi kullanılır.
- Ayrımın anlamlılığı **Wilks lambda** ile değerlendirilir (küçük lambda iyi ayrım).
- İki grupta, eşit önsel olasılık ve maliyette kesim noktası **grup merkezlerinin orta noktasıdır**.
- Başarı, **doğru sınıflandırma oranı** (isabet oranı) ile ölçülür. Lojistik regresyon, normallik varsayımı gerektirmeyen alternatiftir.

:::ornek Örnek 10 — Tablo yorumu: doğru sınıflandırma oranı
İki gruplu bir diskriminant analizinin sınıflandırma tablosu şöyledir: birinci gruptaki 50 gözlemin 40'ı, ikinci gruptaki 50 gözlemin 45'i doğru gruba atanmıştır. Genel doğru sınıflandırma oranı ve şansa göre beklenen oran sırasıyla hangisidir?

A) %85 ve %50
B) %80 ve %50
C) %90 ve %85
D) %85 ve %100
E) %42,5 ve %50
---
Doğru sınıflandırılan 40 + 45 = 85 gözlem; 85/100 = %85.

Gruplar eşit büyüklükte olduğundan rastgele atamada beklenen oran %50'dir. Modelin başarısı bu şans düzeyiyle karşılaştırılarak yorumlanır. **Doğru cevap: A.**
:::

**Sınav ipucu:** "Gruplar önceden biliniyor mu?" sorusu kümeleme–diskriminant ayrımını çözer; "değişken sayısı azaltılıyor mu?" sorusu ise TBA ve faktör analizini öne çıkarır.

## 7. Markov Zincirleri

### Tanım

Kesikli zamanlı bir stokastik süreç {Xₙ}, **Markov özelliği** taşıyorsa Markov zinciridir: P(Xₙ₊₁ = j ∣ Xₙ = i, Xₙ₋₁, …, X₀) = P(Xₙ₊₁ = j ∣ Xₙ = i) = pᵢⱼ. Yani gelecek, yalnız **şimdiki duruma** bağlıdır (belleksizlik).

### Geçiş matrisi

P = [pᵢⱼ], her eleman 0 ile 1 arasında ve **her satırın toplamı 1**'dir (stokastik matris).

- **n adımlı geçiş:** Pⁿ (Chapman-Kolmogorov eşitliği: Pᵐ⁺ⁿ = PᵐPⁿ).
- **Dağılımın evrimi:** πₙ₊₁ = πₙP, πₙ = π₀Pⁿ (π satır vektörü).

### Durumların sınıflandırılması

- **Erişilebilirlik ve iletişim:** i'den j'ye ve j'den i'ye ulaşılabiliyorsa iletişim hâlindedir. Tüm durumlar iletişimdeyse zincir **indirgenemez**.
- **Emici durum:** pᵢᵢ = 1; bir kez girilince çıkılmaz.
- **Geri dönüşlü (kalıcı) / geçici durum:** Duruma kesin olarak geri dönülüyorsa kalıcı, dönmeme olasılığı pozitifse geçici.
- **Periyot:** Duruma dönüş adım sayılarının en büyük ortak böleni; 1 ise periyodik değil.

### Durağan dağılım

**π = πP, Σπⱼ = 1.** İndirgenemez ve periyodik olmayan (ergodik) sonlu zincirde durağan dağılım **tektir** ve zincir başlangıçtan bağımsız olarak bu dağılıma yakınsar. πⱼ, uzun dönemde j durumunda geçirilen zaman oranıdır; 1/πⱼ ise j'ye ortalama dönüş süresidir.

İki durumlu zincirde kısa yol (akış dengesi): **π₁p₁₂ = π₂p₂₁**, dolayısıyla π₁ = p₂₁/(p₁₂ + p₂₁).

:::ornek Örnek 11 — İşlem: durağan dağılım
Bir makine her gün "çalışıyor" ya da "arızalı" durumdadır. Çalışan makine ertesi gün 0,8 olasılıkla çalışmakta, 0,2 olasılıkla arızalanmaktadır; arızalı makine ertesi gün 0,5 olasılıkla onarılmış olarak çalışmaktadır. Uzun dönemde makinenin çalışır durumda olduğu günlerin oranı yaklaşık kaçtır?

A) 0,800
B) 0,500
C) 0,286
D) 0,650
E) 0,714
---
p₁₂ = 0,2 (çalışıyor → arızalı), p₂₁ = 0,5 (arızalı → çalışıyor). π₁ = 0,5/(0,2 + 0,5) = 5/7 ≈ 0,714.

Doğrulama: 0,714 · 0,8 + 0,286 · 0,5 ≈ 0,571 + 0,143 = 0,714. 0,286 arızalı günlerin oranıdır. 0,8 yalnız bir günlük kalma olasılığıdır. **Doğru cevap: E.**
:::

:::ornek Örnek 12 — İşlem: iki adımlı geçiş
Örnek 11'deki makine bugün arızalıdır. İki gün sonra çalışır durumda olma olasılığı kaçtır?

A) 0,50
B) 0,65
C) 0,40
D) 0,25
E) 0,714
---
Arızalı → çalışıyor → çalışıyor: 0,5 · 0,8 = 0,40. Arızalı → arızalı → çalışıyor: 0,5 · 0,5 = 0,25. Toplam 0,40 + 0,25 = 0,65.

0,40 yalnız bir yolu hesaba katar; 0,714 uzun dönem oranıdır ve iki adımda henüz ulaşılmamıştır. **Doğru cevap: B.**
:::

:::dikkat Sık yapılan hata: satır ile sütunu karıştırmak
pᵢⱼ "i'den j'ye" geçiştir; **satır** mevcut durum, **sütun** sonraki durumdur. Dağılım güncellemesi satır vektörü ile soldan çarpımla (πP) yapılır. Sütun toplamlarının 1 olması gerekmez; eşit (uniform) durağan dağılım yalnız sütun toplamları da 1 olan çift stokastik matrislerde ortaya çıkar.
:::

**Sınav ipucu:** Durağan dağılım sorularında bulduğunuz π'yi πP ile bir kez çarparak doğrulayın; iki durumlu zincirde akış dengesi formülü sonucu birkaç saniyede verir.

## 8. Poisson Süreci

### Tanım

{N(t), t ≥ 0} sayma süreci şu koşulları sağlıyorsa λ oranlı **Poisson sürecidir**:

1. N(0) = 0.
2. **Bağımsız artışlar:** Çakışmayan aralıklardaki olay sayıları bağımsızdır.
3. **Durağan artışlar:** Bir aralıktaki olay sayısının dağılımı yalnız aralığın uzunluğuna bağlıdır.
4. Çok kısa bir aralıkta iki ya da daha fazla olay olma olasılığı ihmal edilebilir.

Sonuç: **N(t) ~ Poisson(λt)**, yani P(N(t) = k) = e^(−λt)(λt)ᵏ/k!, E[N(t)] = Var[N(t)] = λt.

### Gelişler arası süreler

Ardışık olaylar arasındaki süreler bağımsız ve **Üstel(λ)** dağılır: P(T > t) = e^(−λt), ortalama 1/λ. Üstel dağılım **belleksizdir**: P(T > s + t ∣ T > s) = P(T > t). k'ıncı olaya kadar geçen süre **gama (Erlang)** dağılır.

### Birleştirme ve ayırma

- Bağımsız λ₁ ve λ₂ oranlı süreçlerin toplamı λ₁ + λ₂ oranlı Poisson sürecidir.
- Her olay bağımsız olarak p olasılıkla bir türe ayrılırsa (inceltme) türler λp ve λ(1 − p) oranlı bağımsız Poisson süreçleridir.

:::ornek Örnek 13 — İşlem: aralık uzunluğunu ayarlamak
Bir kavşakta kazalar ayda ortalama 4 olan bir Poisson süreciyle meydana gelmektedir. Yarım ay içinde en az bir kaza olma olasılığı yaklaşık kaçtır?

A) 0,135
B) 0,982
C) 0,865
D) 0,594
E) 0,500
---
Yarım ayda λt = 4 · 0,5 = 2. P(N ≥ 1) = 1 − P(N = 0) = 1 − e⁻² ≈ 1 − 0,135 = 0,865.

0,135 hiç kaza olmama olasılığıdır; 0,982 ise λt'yi 4 alıp aralığı ayarlamamaktan gelir (1 − e⁻⁴). **Doğru cevap: C.**
:::

:::ornek Örnek 14 — İşlem: belleksizlik
Bir hastanenin acil servisine ambulanslar saatte ortalama 4 olan bir Poisson süreciyle gelmektedir. Son ambulans 20 dakika önce gelmişse, bundan sonraki 10 dakika içinde hiç ambulans gelmeme olasılığı yaklaşık kaçtır?

A) 0,513
B) 0,264
C) 0,135
D) 0,487
E) 0,667
---
Belleksizlik nedeniyle geçmiş 20 dakika önemsizdir. 10 dakika = 1/6 saat; P(T > 1/6) = e^(−4/6) ≈ 0,513.

0,264 değeri geçmiş 20 dakikayı kullanmaktan (e^(−4/3)), 0,135 ise toplam 30 dakikayı kullanmaktan (e⁻²) gelir. Üstel dağılımda "şimdiye kadar beklenmiş olması" kalan beklemeyi değiştirmez. **Doğru cevap: A.**
:::

**Sınav ipucu:** Poisson süreci sorularında ilk iş, λ'nın birimini sorudaki zaman aralığına uyarlamaktır (λt). "Hiç olay olmaması" ile "bekleme süresinin t'den uzun olması" aynı olasılıktır: e^(−λt).

## 9. Özet Tablo ve Akılda Kalsın

| Yöntem | Anahtar bilgi |
|---|---|
| İşaret testi | Sıfırlar atılır; Binom(n; 0,5) |
| Wilcoxon | Mutlak farkları sırala; T⁺ + T⁻ = n(n + 1)/2 |
| Mann-Whitney | U₁ = R₁ − n₁(n₁ + 1)/2; E(U) = n₁n₂/2 |
| Kruskal-Wallis / Friedman | Bağımsız / bağımlı k grup; χ²(k − 1) |
| Spearman | 1 − 6Σd²/[n(n² − 1)] |
| TBA | Toplam varyans; özdeğer; Kaiser λ ≥ 1 |
| Faktör analizi | Ortak varyans h² = Σyük²; KMO, Bartlett; döndürme |
| Kümeleme / diskriminant | Denetimsiz / denetimli |
| Markov | Satır toplamı 1; Pⁿ; π = πP |
| Poisson süreci | Poisson(λt); gelişler arası Üstel(λ) |

:::akilda Akılda kalsın
- Bağımsız iki grup Mann-Whitney, eşleştirilmiş iki ölçüm Wilcoxon, bağımsız k grup Kruskal-Wallis, bağımlı k koşul Friedman.
- Parametrik olmayan testler varsayım gerektirmez ama varsayımlar sağlanıyorsa biraz güç kaybeder.
- TBA toplam varyans, faktör analizi ortak varyans.
- Varimax dik, oblimin eğik; döndürme toplam açıklanan varyansı değiştirmez.
- Gruplar biliniyorsa diskriminant, bilinmiyorsa kümeleme.
- Markov'da satır toplamı 1; iki durumlu zincirde π₁ = p₂₁/(p₁₂ + p₂₁).
- Poisson sürecinde λt'yi ayarla; bekleme süresi belleksiz üstel.
:::

**Sınav ipucu:** Bu konu üç farklı alanı birleştirdiği için sorular genellikle "tanıma" ile başlar: önce sorunun hangi alana (sıra testi, çok değişkenli yöntem, stokastik süreç) ait olduğunu belirleyin, sonra tablodaki ilgili satırı uygulayın.

## 10. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### Sık görülen soru tipleri

1. **Test seçimi (vaka):** Tasarım betimlenir, uygun parametrik olmayan test sorulur.
2. **Eşleştirme:** Parametrik test – parametrik olmayan karşılık; yöntem – amaç.
3. **Sıra istatistiği hesabı:** U, T⁺/T⁻, H, rₛ; bağlı sıralar.
4. **İşaret testi p değeri:** Binom olasılıkları.
5. **TBA yorumu:** Özdeğer tablosundan bileşen sayısı, açıklanan varyans, yük.
6. **Faktör analizi kavramları:** Ortak varyans, KMO, Bartlett, döndürme türleri.
7. **Kümeleme:** Uzaklık hesabı, k-ortalamalar adımı, hiyerarşik bağlantı yöntemleri.
8. **Diskriminant:** Amaç, varsayımlar, kesim noktası, sınıflandırma tablosu.
9. **Markov:** Geçiş matrisi özellikleri, n adımlı geçiş, durağan dağılım, emici durum.
10. **Poisson süreci:** Olay sayısı olasılığı, bekleme süresi, birleştirme.

### Stratejiler

- **Toplam kontrolleri:** Sıra toplamı N(N + 1)/2; geçiş matrisinde satır toplamı 1; durağan dağılım toplamı 1; özdeğerler toplamı p.
- **Ölçek kontrolü:** 1'i aşan korelasyon, yük ya da olasılık veren şıkları hemen eleyin.
- **Kavram anahtarları:** "Önceden bilinen grup" → diskriminant; "gizil" → faktör; "ilişkisiz doğrusal bileşim" → TBA; "belleksiz" → üstel/Poisson; "yalnız şimdiki durum" → Markov.
- **Tümleyen kullanımı:** Poisson'da "en az bir", "en az iki" olasılıklarını 1'den çıkararak bulun.

**Sınav ipucu:** Bu konudaki sorular formül yoğun görünse de çoğu tek bir kontrolle doğrulanabilir; işlemi bitirdikten sonra yukarıdaki toplam ve ölçek kontrollerinden birini uygulamak için on saniye ayırın.

:::dayanak Kaynak ve dayanak
Bu anlatım, ÖSYM KPSS A Grubu İstatistik testinin lisans düzeyi alan bilgisi kapsamı ile Parametrik Olmayan İstatistik, Çok Değişkenli İstatistiksel Analiz ve Stokastik Süreçler derslerinin standart içeriği esas alınarak özgün olarak hazırlanmıştır. Başlıca dayanaklar: W. J. Conover, Practical Nonparametric Statistics (3. baskı, 1999) ve S. Siegel ile N. J. Castellan, Nonparametric Statistics for the Behavioral Sciences (işaret, Wilcoxon, Mann-Whitney, Kruskal-Wallis, Friedman testleri ve Spearman korelasyonu); R. A. Johnson ve D. W. Wichern, Applied Multivariate Statistical Analysis ile J. F. Hair ve diğerleri, Multivariate Data Analysis (temel bileşenler, faktör, kümeleme ve diskriminant analizi; KMO ve Bartlett ölçütleri); S. M. Ross, Introduction to Probability Models ile S. Karlin ve H. M. Taylor, A First Course in Stochastic Processes (Markov zincirleri ve Poisson süreci). KMO için verilen eşik değerleri kaynaklarda küçük farklılıklar gösteren yaygın kabullerdir. ÖSYM'nin bu alt konular için resmî soru dağılımı yayımlanmadığından kapsam, lisans ders programları ve geçmiş sınav içerikleri dikkate alınarak belirlenmiştir. Örneklerin tamamı özgündür ve sayısal sonuçları hesaplanarak doğrulanmıştır.
:::
