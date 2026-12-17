:::bilgi Bu konuda neler öğreneceksiniz?
- Ters türev kavramını, belirsiz integralin temel formüllerini ve integral sabitinin anlamını
- Değişken değiştirme, kısmi integrasyon ve tablo yöntemini
- Rasyonel fonksiyonları basit kesirlere ayırarak integral almayı
- Trigonometrik integralleri, yarım açı formüllerini ve trigonometrik dönüşümleri
- Riemann toplamını, belirli integralin özelliklerini, analizin temel teoremini ve Leibniz kuralını
- İki eğri arasındaki alanı; disk, halka ve kabuk yöntemleriyle hacmi; yay uzunluğunu ve kutupsal alanı
- Genelleştirilmiş integrallerde yakınsaklık ölçütlerini ve gama fonksiyonunu
- İntegral öğretiminde öğrencilerin tipik kavram yanılgılarını
:::

ÖABT İlköğretim Matematik testinde analiz soruları lisans birinci ve ikinci sınıf düzeyindedir; integral, bu soruların en kalabalık bölümlerinden biridir. Sorular çoğunlukla iki tiptir: kısa bir teknikle çözülen **işlem soruları** (belirli integralin değeri, hacim, yay uzunluğu) ve integralin özelliklerini sınayan **öncüllü kavram soruları** (yakınsaklık, simetri, temel teoremin koşulları). Alan eğitimi bölümünde ise öğrencinin integral hesabındaki hatasını teşhis etme ya da Riemann toplamı fikrini kuran etkinliği seçme gibi vaka soruları görülür. Bu anlatım her tekniği bir kalıp olarak tanıtır, ardından sınav tipinde çözümlü örneklerle pekiştirir.

## 1. Ters Türev ve Belirsiz İntegral

Bir I aralığında F'(x) = f(x) koşulunu sağlayan F fonksiyonuna f'nin **ters türevi** (ilkel fonksiyonu) denir. f'nin bütün ters türevleri ∫f(x) dx = F(x) + C biçiminde yazılır. Bunun dayanağı ortalama değer teoremidir: Bir aralıkta türevi sıfır olan fonksiyon sabittir; dolayısıyla iki ters türevin farkı bir sabittir. C sabiti keyfî görünse de bir başlangıç koşulu verildiğinde (ör. F(0) = 2) tek bir değere bağlanır.

### Temel formüller

| İntegral | Sonuç |
|---|---|
| ∫xⁿ dx (n ≠ −1) | xⁿ⁺¹/(n + 1) + C |
| ∫dx/x | ln∣x∣ + C |
| ∫eᵃˣ dx | eᵃˣ/a + C |
| ∫aˣ dx | aˣ/ln a + C |
| ∫sin x dx | −cos x + C |
| ∫cos x dx | sin x + C |
| ∫sec²x dx | tan x + C |
| ∫tan x dx | −ln∣cos x∣ + C |
| ∫dx/(a² + x²) | (1/a) arctan(x/a) + C |
| ∫dx/√(a² − x²) | arcsin(x/a) + C |

İntegral doğrusal bir işlemdir: ∫(αf + βg) dx = α∫f dx + β∫g dx. Ancak **çarpıma ve bölüme dağılmaz**; ∫f·g dx ifadesi ∫f dx · ∫g dx değildir. Çarpım için kısmi integrasyon, bileşke için değişken değiştirme kullanılır.

Bir integral sonucunun doğruluğunu sınamanın en hızlı yolu **türev alarak sağlamadır**. Seçenekli sorularda ters türev seçeneklerinin her birinin türevini almak çoğu zaman integrali hesaplamaktan daha kısa sürer.

:::dikkat Sık yapılan hata
∫dx/x = ln x + C yazıp mutlak değeri unutmak, x < 0 aralığında formülün geçersiz olduğu izlenimini doğurur. Doğrusu ln∣x∣'tir; çünkü x < 0 için (ln(−x))' = (−1)/(−x) = 1/x'tir. Benzer biçimde ∫xⁿ dx formülünü n = −1 için kullanmak sıfıra bölmeye yol açar; bu durum ayrıca ln∣x∣ ile çözülür.
:::

**Sınav ipucu:** Ters türev soran seçenekli sorularda hesap yapmadan önce seçeneklerin türevini alın; çoğu çeldirici yanlış katsayı ya da yanlış işaret içerdiği için türevde hemen ortaya çıkar.

## 2. Değişken Değiştirme

Zincir kuralının tersidir: ∫f(g(x))·g'(x) dx = ∫f(u) du, u = g(x). İntegrandın içinde **bir iç fonksiyon ve onun türevi** (sabit çarpan farkıyla) görülüyorsa bu yöntem uygulanır. Sık görülen kalıplar:

- ∫f'(x)/f(x) dx = ln∣f(x)∣ + C
- ∫f'(x)·eᶠ⁽ˣ⁾ dx = eᶠ⁽ˣ⁾ + C
- ∫f'(x)·[f(x)]ⁿ dx = [f(x)]ⁿ⁺¹/(n + 1) + C
- ∫sinⁿx·cos x dx = sinⁿ⁺¹x/(n + 1) + C

Belirli integralde değişken değiştirilirken **sınırlar da değiştirilir**: x = a için u = g(a), x = b için u = g(b). Böylece eski değişkene dönmeden sonuç bulunur. Sınırları değiştirmeyip u cinsinden ters türeve x'in sınırlarını uygulamak en yaygın işlem hatasıdır.

Bazen iç fonksiyonun türevi doğrudan görünmez; x başka bir biçimde yazılır. ∫x√(x + 1) dx integralinde u = x + 1 alınırsa x = u − 1 olur ve integral ∫(u − 1)√u du biçiminde kuvvet fonksiyonlarına dönüşür.

:::ornek Örnek 1 — işlem (değişken değiştirme)
∫₀¹ x·e^(x²) dx integralinin değeri aşağıdakilerden hangisidir?
A) e − 1
B) (e − 1)/2
C) e/2
D) 2(e − 1)
E) (e + 1)/2
---
Doğru cevap **B**. u = x² alınırsa du = 2x dx, yani x dx = du/2 olur. Sınırlar x = 0 için u = 0, x = 1 için u = 1'dir. İntegral (1/2)∫₀¹ eᵘ du = (1/2)(e − 1) bulunur. A seçeneği 1/2 çarpanını unutmaktır; C seçeneği alt sınırdaki e⁰ = 1 değerini çıkarmamaktan doğar. D seçeneği ise du = 2x dx eşitliğini ters kurmaktır.
:::

**Sınav ipucu:** Değişken değiştirme sorularında önce "hangi ifadenin türevi integrandda duruyor?" diye bakın; f'/f kalıbını tanımak çoğu soruyu tek satıra indirir.

## 3. Kısmi İntegrasyon

Çarpım kuralının tersidir: **∫u dv = uv − ∫v du**. Amaç, ∫v du integralinin başlangıçtakinden daha kolay olmasıdır. u seçimi için **LAPTÜ** sırası yol gösterir: Logaritma, Ters trigonometrik, Polinom, Trigonometrik, Üstel. Listede önce gelen fonksiyon u seçilir; çünkü türevi sadeleşir (ln x → 1/x, arctan x → 1/(1 + x²), xⁿ → nxⁿ⁻¹).

### Üç tipik durum

1. **Polinom × üstel/trigonometrik:** Polinom u seçilir; polinomun derecesi kadar kısmi integrasyon gerekir. **Tablo yöntemi** burada hızlıdır: Sol sütunda polinomun art arda türevleri, sağ sütunda diğer çarpanın art arda integralleri yazılır; çapraz çarpımlar +, −, +, … işaretleriyle toplanır. Örneğin ∫x²eˣ dx = eˣ(x² − 2x + 2) + C.
2. **Tek başına logaritma ya da ters trigonometrik fonksiyon:** dv = dx alınır. ∫ln x dx = x ln x − x + C, ∫arctan x dx = x arctan x − (1/2)ln(1 + x²) + C.
3. **Döngüsel integraller:** ∫eˣ sin x dx gibi integrallerde iki kez kısmi integrasyon yapılınca başlangıçtaki integral yeniden ortaya çıkar; denklem I için çözülür: ∫eˣ sin x dx = (eˣ/2)(sin x − cos x) + C, ∫eˣ cos x dx = (eˣ/2)(sin x + cos x) + C.

Belirli integralde formül ∫ₐᵇ u dv = [uv]ₐᵇ − ∫ₐᵇ v du biçimini alır; [uv] teriminin her iki sınırda değerlendirilmesi unutulmamalıdır.

:::ornek Örnek 2 — işlem (kısmi integrasyon)
∫₁^e x·ln x dx integralinin değeri aşağıdakilerden hangisidir?
A) e²/4
B) (e² − 1)/4
C) (e² + 1)/4
D) (e² + 1)/2
E) e²/2
---
Doğru cevap **C**. LAPTÜ'ye göre u = ln x, dv = x dx seçilir: du = dx/x, v = x²/2. ∫x ln x dx = (x²/2)ln x − ∫(x/2) dx = (x²/2)ln x − x²/4. Sınırlar: e'de e²/2 − e²/4 = e²/4; 1'de 0 − 1/4 = −1/4. Fark e²/4 + 1/4 = (e² + 1)/4. B seçeneği alt sınırdaki −1/4'ü işaretiyle birlikte çıkarmamaktan doğar; A seçeneği alt sınırı tamamen atlamaktır.
:::

:::ornek Örnek 3 — işlem (ters trigonometrik)
∫₀¹ arctan x dx integralinin değeri aşağıdakilerden hangisidir?
A) π/4
B) π/4 + (1/2)ln 2
C) π/4 − ln 2
D) π/4 − (1/2)ln 2
E) (1/2)ln 2
---
Doğru cevap **D**. u = arctan x, dv = dx alınırsa du = dx/(1 + x²), v = x olur. ∫arctan x dx = x arctan x − ∫x/(1 + x²) dx = x arctan x − (1/2)ln(1 + x²). Sınırlarda 1·(π/4) − (1/2)ln 2 − 0 bulunur. A seçeneği ikinci terimi unutmaktır. C seçeneğinde x/(1 + x²) integralindeki 1/2 çarpanı atlanmıştır. Sonuç yaklaşık 0,44'tür; integrand [0, 1]'de 0 ile π/4 arasında kaldığından makuldür.
:::

**Sınav ipucu:** Kısmi integrasyon sorularında çeldiriciler çoğunlukla [uv] teriminin alt sınır değerinden ve ikinci integraldeki katsayıdan üretilir; iki noktayı ayrı ayrı kontrol edin.

## 4. Rasyonel Fonksiyonlar: Basit Kesirlere Ayırma

P(x)/Q(x) biçimindeki integrallerde izlenecek yol:

1. **Derece kontrolü:** der P ≥ der Q ise önce polinom bölmesi yapılır: P/Q = bölüm + kalan/Q.
2. **Paydayı çarpanlara ayırma:** Q, doğrusal ve indirgenemez ikinci derece çarpanlara ayrılır.
3. **Kesir yazma:** Her çarpan türü için uygun terimler yazılır.

| Payda çarpanı | Yazılacak terim(ler) |
|---|---|
| (x − a) | A/(x − a) |
| (x − a)² | A/(x − a) + B/(x − a)² |
| x² + px + q (indirgenemez) | (Bx + C)/(x² + px + q) |

4. **Katsayıları bulma:** Doğrusal çarpanlarda **örtme (Heaviside) yöntemi** hızlıdır: A katsayısı, (x − a) çarpanı örtülüp kalan ifadede x = a yazılarak bulunur. Tekrarlı ve ikinci derece çarpanlarda katsayı eşitleme ya da uygun x değerleri yerine koyma kullanılır.

Sonuçta ortaya ln∣x − a∣, −1/(x − a) ve arctan terimleri çıkar. İndirgenemez ikinci derece paydalarda kareye tamamlama yapılır: x² + 2x + 5 = (x + 1)² + 4 olduğundan ∫dx/(x² + 2x + 5) = (1/2)arctan((x + 1)/2) + C.

:::ornek Örnek 4 — işlem (örtme yöntemi)
∫₀¹ dx/(x² + 4x + 3) integralinin değeri aşağıdakilerden hangisidir?
A) (1/2)·ln(3/2)
B) ln(3/2)
C) (1/2)·ln 2
D) ln 2
E) (1/2)·ln(2/3)
---
Doğru cevap **A**. x² + 4x + 3 = (x + 1)(x + 3) olduğundan 1/((x + 1)(x + 3)) = (1/2)/(x + 1) − (1/2)/(x + 3) yazılır (örtme: x = −1 için 1/2, x = −3 için −1/2). Ters türev (1/2)ln∣(x + 1)/(x + 3)∣; 1'de (1/2)ln(1/2), 0'da (1/2)ln(1/3). Fark (1/2)ln(3/2). B seçeneği 1/2 katsayısını unutmaktır. E seçeneği negatif bir değerdir; integrand pozitif olduğundan sonucun pozitif olması gerektiği bilgisiyle elenir.
:::

:::ornek Örnek 5 — işlem (polinom bölmesi)
∫₂³ x²/(x − 1) dx integralinin değeri aşağıdakilerden hangisidir?
A) 5/2 + ln 2
B) 7/2
C) 7/2 + ln 2
D) 9/2 + ln 2
E) 7/2 − ln 2
---
Doğru cevap **C**. Pay derecesi paydadan büyük olduğu için önce bölme yapılır: x²/(x − 1) = x + 1 + 1/(x − 1). Ters türev x²/2 + x + ln∣x − 1∣. Üst sınırda 9/2 + 3 + ln 2, alt sınırda 2 + 2 + 0; fark 7/2 + ln 2. B seçeneği kalan teriminin integralini (ln 2) unutmaktır. Bölme yapmadan doğrudan basit kesir yazmaya çalışmak bu soruda çözümsüz bir denklem sistemine götürür.
:::

:::dikkat Sık yapılan hata
Pay derecesi payda derecesine eşit ya da büyükken doğrudan A/(x − a) + B/(x − b) yazmak yanlıştır; önce polinom bölmesi yapılmalıdır. İkinci tipik hata, (x − a)² gibi tekrarlı çarpanda yalnız B/(x − a)² yazıp A/(x − a) terimini unutmaktır; bu durumda katsayı sistemi çelişkili çıkar.
:::

**Sınav ipucu:** Basit kesir sorularında integrandın işaretine bakarak sonucun işaretini önceden kestirin; negatif sonuç veren seçenekler pozitif integrandlı sorularda doğrudan elenir.

## 5. Trigonometrik İntegraller ve Trigonometrik Dönüşümler

### sinᵐx·cosⁿx integralleri

- **Kuvvetlerden biri tek:** Tek kuvvetli çarpandan bir tane ayrılır, kalan çift kuvvet sin²x + cos²x = 1 ile diğer fonksiyona çevrilir ve değişken değiştirilir. cos³x = (1 − sin²x)cos x olduğundan u = sin x ile çözülür.
- **İki kuvvet de çift:** Yarım açı formülleri kullanılır: sin²x = (1 − cos 2x)/2, cos²x = (1 + cos 2x)/2, sin x cos x = (sin 2x)/2.

[0, π/2] aralığında **Wallis formülleri** hesabı hızlandırır: ∫₀^{π/2} sinⁿx dx = ∫₀^{π/2} cosⁿx dx ve bu değer n çift iken [(n − 1)(n − 3)…1/(n(n − 2)…2)]·(π/2), n tek iken (n − 1)(n − 3)…2/(n(n − 2)…3) olur. Örneğin n = 2 için π/4, n = 3 için 2/3, n = 4 için 3π/16.

### Trigonometrik dönüşümler

| Köklü ifade | Dönüşüm | Kullanılan özdeşlik |
|---|---|---|
| √(a² − x²) | x = a sin θ | 1 − sin²θ = cos²θ |
| √(a² + x²) | x = a tan θ | 1 + tan²θ = sec²θ |
| √(x² − a²) | x = a sec θ | sec²θ − 1 = tan²θ |

Dönüşüm sonrasında sonuç θ cinsinden bulunur ve dik üçgen çizilerek x'e geri dönülür. Belirli integralde ise sınırlar θ'ya çevrilir. Rasyonel trigonometrik ifadelerde **t = tan(x/2)** (Weierstrass) dönüşümü sin x = 2t/(1 + t²), cos x = (1 − t²)/(1 + t²), dx = 2 dt/(1 + t²) eşitlikleriyle integrali rasyonel fonksiyona çevirir.

:::ornek Örnek 6 — işlem (yarım açı)
∫₀^{π/2} sin²x·cos²x dx integralinin değeri aşağıdakilerden hangisidir?
A) π/4
B) π/8
C) 1/4
D) π/16
E) π/32
---
Doğru cevap **D**. sin x cos x = (sin 2x)/2 olduğundan integrand (sin²2x)/4 olur. sin²2x = (1 − cos 4x)/2 yazılırsa ∫₀^{π/2} (1 − cos 4x)/8 dx = (1/8)(π/2 − 0) = π/16. B seçeneği ikinci yarım açı adımındaki 1/2 çarpanını unutmaktır. A seçeneği ise sin²x integralinin sonucudur; iki çarpanın integrallerini çarpmak (π/4 · π/4 düşüncesi) da integral çarpıma dağılmadığı için yanlıştır.
:::

:::ornek Örnek 7 — işlem (trigonometrik dönüşüm)
∫₀¹ dx/(1 + x²)^(3/2) integralinin değeri aşağıdakilerden hangisidir?
A) π/4
B) 1/2
C) √2/2
D) √2
E) 1
---
Doğru cevap **C**. x = tan θ alınırsa dx = sec²θ dθ ve (1 + tan²θ)^(3/2) = sec³θ olur. İntegral ∫cos θ dθ = sin θ biçimine iner. Sınırlar x = 0 için θ = 0, x = 1 için θ = π/4 olduğundan sonuç sin(π/4) = √2/2'dir. A seçeneği üssü göz ardı edip arctan formülünü uygulamaktır. Dik üçgenle geri dönüşte sonuç x/√(1 + x²) olur; x = 1 için de aynı değer elde edilir.
:::

**Sınav ipucu:** [0, π/2] aralığındaki sinⁿx ve cosⁿx integrallerinde Wallis değerlerini (π/4, 2/3, 3π/16, 8/15) bilmek, işlem sorularını birkaç saniyeye indirir.

## 6. Belirli İntegral, Riemann Toplamı ve Temel Teorem

### Riemann toplamı

[a, b] aralığı n eşit parçaya bölünür; Δx = (b − a)/n ve xₖ = a + kΔx olsun. **Riemann toplamı** Σ f(xₖ*)Δx'tir. f sürekli ise parça genişliği sıfıra giderken bu toplamın limiti, seçilen xₖ* noktalarından bağımsız olarak aynı sayıya yaklaşır; bu sayı **∫ₐᵇ f(x) dx** belirli integralidir. Alt toplam her parçada en küçük değeri, üst toplam en büyük değeri kullanır; integrallenebilen fonksiyonda ikisi aynı limite gider.

Limit sorularında ters yön kullanılır: lim(n→∞) (1/n)Σ f(k/n) = ∫₀¹ f(x) dx. Toplamı bu biçime sokmak için genellikle paydadan n çarpanı dışarı alınır.

### Özellikler

- ∫ₐᵃ f = 0, ∫ₐᵇ f = −∫_b^a f, ∫ₐᵇ f = ∫ₐᶜ f + ∫_c^b f.
- [a, b]'de f ≤ g ise ∫ₐᵇ f ≤ ∫ₐᵇ g; m ≤ f ≤ M ise m(b − a) ≤ ∫ₐᵇ f ≤ M(b − a).
- f tek ise ∫₋ₐᵃ f = 0; f çift ise ∫₋ₐᵃ f = 2∫₀ᵃ f.
- ∫ₐᵇ f(x) dx = ∫ₐᵇ f(a + b − x) dx. Bu özellik, ∫₀^{π/2} sinⁿ/(sinⁿ + cosⁿ) gibi integralleri I + I = π/2 yoluyla hesapsız çözer.
- **İntegral için ortalama değer teoremi:** f, [a, b]'de sürekli ise f(c) = (1/(b − a))∫ₐᵇ f(x) dx olan bir c ∈ [a, b] vardır. Bu değer f'nin aralıktaki **ortalama değeridir**.

### Analizin temel teoremi

1. **Birinci kısım:** f sürekli ise G(x) = ∫ₐˣ f(t) dt türevlenebilir ve G'(x) = f(x)'tir. Sınırlar fonksiyon olduğunda **Leibniz kuralı**: d/dx ∫_{h(x)}^{g(x)} f(t) dt = f(g(x))·g'(x) − f(h(x))·h'(x).
2. **İkinci kısım:** f, [a, b]'de sürekli ve F'= f ise ∫ₐᵇ f(x) dx = F(b) − F(a).

Teoremin koşulu süreklilikle ilgilidir. Aralığın içinde sınırsız bir noktası olan fonksiyonlara (1/x², 1/x) ikinci kısım doğrudan uygulanamaz; bu integraller genelleştirilmiş integral olarak incelenir.

Sayısal yöntemlerden **yamuk kuralı** (h/2)[f₀ + 2f₁ + … + 2fₙ₋₁ + fₙ] ve **Simpson kuralı** (h/3)[f₀ + 4f₁ + 2f₂ + … + 4fₙ₋₁ + fₙ] da bu bölüme aittir. Yamuk kuralı konveks fonksiyonda fazla, konkav fonksiyonda eksik tahmin verir; Simpson kuralı üçüncü dereceye kadar polinomlarda tam sonuç verir.

:::ornek Örnek 8 — işlem (Leibniz kuralı)
G(x) = ∫₀^{sin x} √(1 + t²) dt olduğuna göre G'(0) kaçtır?
A) 0
B) 1
C) √2
D) 1/2
E) 2
---
Doğru cevap **B**. Leibniz kuralına göre G'(x) = √(1 + sin²x)·cos x. x = 0 için √(1 + 0)·1 = 1 bulunur. A seçeneği G(0) = 0 değerini türev sanmaktan doğar; fonksiyonun sıfır olduğu noktada türevi sıfır olmak zorunda değildir. C seçeneği ise üst sınırı sin x yerine x = 1 gibi bir değerle değerlendirmekten kaynaklanır.
:::

:::ornek Örnek 9 — limit (Riemann toplamı)
lim(n→∞) [1/(n + 1) + 1/(n + 2) + … + 1/(2n)] limitinin değeri aşağıdakilerden hangisidir?
A) 0
B) 1
C) ln 2
D) 1/2
E) ∞
---
Doğru cevap **C**. Genel terim 1/(n + k) = (1/n)·1/(1 + k/n) olarak yazılır; toplam Σ (k = 1'den n'ye) (1/n)·f(k/n) biçimindeki Riemann toplamıdır ve f(x) = 1/(1 + x). Limit ∫₀¹ dx/(1 + x) = ln 2 olur. A seçeneği her terimin sıfıra gitmesinden toplamın da sıfıra gideceğini sanmaktır; ama terim sayısı da n ile birlikte büyür. E seçeneği harmonik serinin ıraksaklığını bu sonlu toplama yanlış genellemektir.
:::

:::dikkat Sık yapılan hata
"Terimler sıfıra gidiyorsa toplam da sıfıra gider" düşüncesi, terim sayısı n ile birlikte artan toplamlarda yanlıştır. Riemann toplamı limitlerinde her terim 1/n mertebesinde küçülürken terim sayısı n kadar arttığı için sonuç sonlu ve sıfırdan farklı bir integral olabilir.
:::

**Sınav ipucu:** Fonksiyon sınırlı integral sorularında önce Leibniz kuralını yazın, sonra değeri yerine koyun; "F(a) = 0 ise F'(a) = 0" tuzağı bu soru tipinin en sık çeldiricisidir.

## 7. Belirli İntegralin Uygulamaları: Alan, Hacim, Yay Uzunluğu

### Alan

y = f(x) ile y = g(x) arasında [a, b] aralığındaki alan **A = ∫ₐᵇ ∣f(x) − g(x)∣ dx**'tir. Uygulamada önce kesişim noktaları bulunur, her alt aralıkta hangi eğrinin üstte olduğu belirlenir ve "üst − alt" integre edilir. Bölge y'ye göre daha kolay tanımlanıyorsa A = ∫(sağ − sol) dy yazılır. Kutupsal eğride alan **A = (1/2)∫_α^β r² dθ**'dir.

### Hacim

| Yöntem | Formül | Ne zaman? |
|---|---|---|
| Disk | V = π∫ₐᵇ f(x)² dx | Bölge dönme eksenine yapışık |
| Halka (pul) | V = π∫ₐᵇ (R² − r²) dx | Bölge ile eksen arasında boşluk var |
| Kabuk | V = 2π∫ₐᵇ (yarıçap)·(yükseklik) dx | Dönme ekseni integral değişkenine paralel |

Dönme ekseni x = k ya da y = k gibi bir doğru ise yarıçaplar bu eksene uzaklık olarak yeniden yazılır: y = −1 etrafında dönen bölgede R = f(x) + 1 olur.

### Yay uzunluğu

- y = f(x), a ≤ x ≤ b: **L = ∫ₐᵇ √(1 + f'(x)²) dx**
- Parametrik eğri: **L = ∫ √(x'(t)² + y'(t)²) dt**
- Kutupsal eğri: L = ∫ √(r² + (dr/dθ)²) dθ

Sınav sorularında kök içi genellikle tam kareye dönüşecek biçimde seçilir: 1 + sinh²x = cosh²x, (x/2 − 1/(2x))² + 1 = (x/2 + 1/(2x))² gibi.

:::ornek Örnek 10 — işlem (alan)
y = x² ve y = 2 − x² eğrileri arasında kalan sınırlı bölgenin alanı kaç birim karedir?
A) 4/3
B) 2
C) 16/3
D) 4
E) 8/3
---
Doğru cevap **E**. Kesişim: x² = 2 − x² ⇒ x = ±1. [−1, 1]'de 2 − x² üstte kalır. A = ∫₋₁¹ (2 − 2x²) dx = [2x − 2x³/3]₋₁¹ = (4/3) − (−4/3) = 8/3. A seçeneği yalnız [0, 1] yarısını hesaplamaktır; integrand çift olduğu için 2∫₀¹ kısayolu kullanılırken 2 çarpanı unutulmamalıdır.
:::

:::ornek Örnek 11 — işlem (kabuk yöntemi)
y = √x ve y = x eğrileri arasında kalan bölge y ekseni etrafında 360° döndürülüyor. Oluşan cismin hacmi kaç birim küptür?
A) π/15
B) 2π/15
C) π/6
D) π/3
E) 4π/15
---
Doğru cevap **B**. Eğriler x = 0 ve x = 1'de kesişir; [0, 1]'de √x ≥ x'tir. Kabuk yönteminde yarıçap x, yükseklik √x − x'tir: V = 2π∫₀¹ x(√x − x) dx = 2π(2/5 − 1/3) = 2π/15. A seçeneği 2π yerine π kullanmaktır. Aynı sonuç halka yöntemiyle y'ye göre de bulunabilir: dış yarıçap y, iç yarıçap y², V = π∫₀¹ (y² − y⁴) dy = 2π/15.
:::

:::ornek Örnek 12 — işlem (yay uzunluğu)
y = x²/4 − (ln x)/2 eğrisinin x = 1 ile x = e arasındaki yayının uzunluğu kaç birimdir?
A) (e² − 1)/4
B) (e² + 1)/4
C) (e² + 1)/2
D) e²/4
E) (e² + 3)/4
---
Doğru cevap **B**. y' = x/2 − 1/(2x) olduğundan 1 + y'² = x²/4 + 1/2 + 1/(4x²) = (x/2 + 1/(2x))². L = ∫₁^e (x/2 + 1/(2x)) dx = [x²/4 + (ln x)/2]₁^e = e²/4 + 1/2 − 1/4 = (e² + 1)/4. A seçeneği, kök içini (x/2 − 1/(2x))² sanıp işareti ters almanın sonucudur. Tam kare yapısını görmeden kökü açmaya çalışmak gereksiz yere uzun bir işleme götürür.
:::

:::ornek Örnek 13 — işlem (kutupsal alan)
Kutupsal koordinatlarda r = 2 sin θ (0 ≤ θ ≤ π) eğrisinin sınırladığı bölgenin alanı kaç birim karedir?
A) π/2
B) π
C) 2π
D) 4π
E) 2
---
Doğru cevap **B**. A = (1/2)∫₀^π 4sin²θ dθ = 2·(π/2) = π. Sağlama: r = 2 sin θ eşitliği r² = 2r sin θ, yani x² + y² = 2y biçimine dönüşür; bu, merkezi (0, 1) ve yarıçapı 1 olan çemberdir ve alanı π'dir. C seçeneği 1/2 çarpanını unutmaktır. θ aralığını 0 ile 2π almak da yanlıştır; çember θ ∈ [0, π]'de bir kez çizilir, 2π alınırsa alan iki kez sayılır.
:::

:::dikkat Sık yapılan hata
Halka yönteminde V = π∫(R − r)² dx yazmak klasik bir hatadır. Kesit, dış dairenin alanından iç dairenin alanı çıkarılarak bulunur: π(R² − r²). Kabuk yönteminde ise dönme ekseni ile integral değişkeninin ilişkisi karıştırılır: y ekseni etrafında dönmede x'e göre integral alınıyorsa kabuk, y'ye göre alınıyorsa disk ya da halka yöntemi kullanılır.
:::

**Sınav ipucu:** Hacim sorularında önce dönme eksenini ve bölgenin eksene göre konumunu çizin; çeldiricilerin çoğu aynı bölgenin diğer eksen etrafında dönmesiyle bulunan hacimdir.

## 8. Genelleştirilmiş (Has Olmayan) İntegraller

İki tür genelleştirilmiş integral vardır:

1. **Sınırı sonsuz olanlar:** ∫ₐ^∞ f(x) dx = lim(b→∞) ∫ₐᵇ f(x) dx.
2. **İntegrandı sınırsız olanlar:** f, a noktasında sınırsız ise ∫ₐᵇ f(x) dx = lim(c→a⁺) ∫_c^b f(x) dx. Sınırsızlık aralığın içindeyse integral o noktadan ikiye ayrılır ve **her iki parça ayrı ayrı yakınsamalıdır**.

Limit sonlu bir sayıysa integral **yakınsak**, değilse **ıraksaktır**.

### Temel ölçütler

| İntegral | Yakınsaklık koşulu | Değer |
|---|---|---|
| ∫₁^∞ dx/xᵖ | p > 1 | 1/(p − 1) |
| ∫₀¹ dx/xᵖ | p < 1 | 1/(1 − p) |
| ∫₀^∞ e⁻ᵃˣ dx | a > 0 | 1/a |
| ∫₀^∞ xⁿe⁻ˣ dx | her n ∈ N | n! |

**Karşılaştırma testi:** 0 ≤ f ≤ g ise ∫g yakınsaksa ∫f de yakınsar; ∫f ıraksaksa ∫g de ıraksar. **Limit karşılaştırma testi:** f/g oranı pozitif sonlu bir sayıya gidiyorsa iki integral birlikte yakınsar ya da birlikte ıraksar. Örneğin 1/√(x² + 1), büyük x'lerde 1/x gibi davrandığından ∫₁^∞ dx/√(x² + 1) ıraksar.

**Gama fonksiyonu:** Γ(s) = ∫₀^∞ xˢ⁻¹e⁻ˣ dx (s > 0). Kısmi integrasyonla Γ(s + 1) = sΓ(s) ve Γ(1) = 1 olduğundan Γ(n + 1) = n! bulunur. Ayrıca Γ(1/2) = √π'dir.

:::ornek Örnek 14 — öncüllü (yakınsaklık)
Verilen ifadelerden hangileri doğrudur?
I. ∫₀^∞ dx/(x² + 4) yakınsaktır ve değeri π/4'tür.
II. ∫₁^∞ dx/√x yakınsaktır.
III. ∫₀^∞ x³e⁻ˣ dx = 6'dır.
A) Yalnız I
B) Yalnız II
C) I, II ve III
D) II ve III
E) I ve III
---
Doğru cevap **E**. I: (1/2)arctan(x/2), sonsuzda π/4, sıfırda 0 değerini alır; integral π/4'tür. II: p = 1/2 ≤ 1 olduğu için sonsuz aralıkta ıraksar; [2√x]₁^b, b → ∞ iken sonsuza gider. III: Γ(4) = 3! = 6'dır. II'yi doğru sanmak, ∫₀¹ dx/√x integralinin yakınsak olmasıyla karıştırmaktan doğar; p ölçütü iki tür için ters yönde işler.
:::

:::dikkat Sık yapılan hata
∫₁^∞ ve ∫₀¹ için p ölçütleri birbirinin tersidir: Sonsuz aralıkta p > 1, sıfır yakınındaki sınırsızlıkta p < 1 gerekir. p = 1 her iki durumda da ıraksaktır. Ayrıca ∫₋₁¹ dx/x gibi bir integralde simetriye dayanarak "sonuç 0" demek yanlıştır; parçalar ayrı ayrı ıraksadığı için integral tanımsızdır.
:::

**Sınav ipucu:** Yakınsaklık sorularında integrandı büyük x için (ya da sorunlu noktanın yakınında) en baskın terimine indirip p ölçütünü uygulayın; üstel çarpan e⁻ˣ her polinom büyümesini bastırır.

## 9. İntegral Öğretimi ve Kavram Yanılgıları

ÖABT'nin alan eğitimi bölümünde integral, öğrencinin kavram imgesi ile kavram tanımı arasındaki uyumsuzluk üzerinden sorulur. Tall ve Vinner'in kavram imgesi yaklaşımına göre öğrencinin zihnindeki imge, çoğu zaman formel tanımdan daha dar ya da hatalıdır. Matematik eğitimi araştırmalarında sık raporlanan yanılgılar şunlardır:

- **İntegral = ters türev:** Öğrenci belirli integrali yalnız işlem olarak görür; Riemann toplamı ve birikim (toplam değişim) anlamını kuramaz. Bu öğrenciler hız-zaman grafiğinden yol bulma gibi uygulamalarda zorlanır.
- **İntegral = alan:** Belirli integralin işaretli alan olduğu gözden kaçar; eksenin altında kalan bölgeler negatif katkı verir.
- **Temel teoremi koşulsuz uygulama:** ∫₋₁¹ dx/x² = −2 gibi pozitif bir fonksiyondan negatif sonuç çıkaran hesaplar.
- **C sabitinin anlamsızlaştırılması:** Sabitin "ezber eki" gibi görülmesi; başlangıç koşulu verilen problemlerde C'nin bulunamaması.
- **Hacimde yarıçap hatası:** Halka yönteminde (R − r)² yazılması; kabuk ve diskin karıştırılması.

Öğretimde önerilen yaklaşım, dikdörtgenlerle yaklaşım ve dinamik geometri yazılımlarıyla alt-üst toplamların görselleştirilmesi, hız-yol gibi bağlamlarla birikim fikrinin kurulması ve işaretli alanla geometrik alanın karşılaştırıldığı etkinliklerdir. MEB ortaöğretim matematik programı da belirli integrali Riemann toplamı fikri üzerinden tanıtıp alan hesabına bağlar.

:::ornek Örnek 15 — vaka (kavram yanılgısı)
Bir öğretmen, hızı v(t) = 3 − t (m/s) olan bir aracın t = 0 ile t = 6 saniye arasında aldığı toplam yolu soruyor. Öğrenci ∫₀⁶ (3 − t) dt = 0 bulup "araç hiç yol almadı" diyor. Öğrencinin durumu ve doğru yanıt için aşağıdakilerden hangisi doğrudur?
A) Öğrenci haklıdır; toplam yol 0 metredir.
B) Öğrenci yer değiştirme ile toplam yolu karıştırmıştır; toplam yol 9 metredir.
C) Öğrenci ters türevi yanlış almıştır; toplam yol 18 metredir.
D) Öğrenci yer değiştirme ile toplam yolu karıştırmıştır; toplam yol 4,5 metredir.
E) Hız negatif olamayacağı için soru hatalıdır.
---
Doğru cevap **B**. ∫₀⁶ (3 − t) dt = 0 yer değiştirmedir: araç 3. saniyede yön değiştirip başladığı noktaya döner. Toplam yol ∫₀⁶ ∣3 − t∣ dt = 4,5 + 4,5 = 9 metredir. Öğrencinin ters türevi doğrudur; sorun integralin işaretli alan olduğunu ve hızın negatif olabileceğini gözden kaçırmasıdır. D seçeneği yalnız bir yöndeki yoldur. Bu vaka, işaretli alan ile geometrik alan ayrımını anlamlı bir bağlamda tartışmak için uygundur.
:::

**Sınav ipucu:** Vaka sorularında önce öğrencinin hesabının hangi kısmının doğru olduğunu belirleyin; ÖABT seçenekleri çoğu zaman "işlem hatası" ile "kavramsal hata" ayrımı üzerine kurulur ve doğru seçenek hatanın kavramsal nedenini adlandırır.

## 10. Özet Tablo

| Konu | Kilit bilgi |
|---|---|
| f'/f kalıbı | ∫f'/f dx = ln∣f∣ + C |
| Kısmi integrasyon | ∫u dv = uv − ∫v du; LAPTÜ sırası |
| Döngüsel | ∫eˣ sin x dx = (eˣ/2)(sin x − cos x) + C |
| Basit kesir | Önce derece kontrolü; örtme yöntemi |
| arctan tipi | ∫dx/(a² + x²) = (1/a)arctan(x/a) + C |
| Trigonometrik dönüşüm | √(a² − x²): a sin θ; √(a² + x²): a tan θ; √(x² − a²): a sec θ |
| Wallis | [0, π/2]: sin² → π/4, sin³ → 2/3, sin⁴ → 3π/16 |
| Riemann limiti | lim (1/n)Σf(k/n) = ∫₀¹ f(x) dx |
| Leibniz | f(g(x))g'(x) − f(h(x))h'(x) |
| Simetri | Tek → 0; çift → 2∫₀ᵃ |
| Alan | ∫∣f − g∣ dx; kesişimde böl |
| Hacim | Disk πf²; halka π(R² − r²); kabuk 2π·x·h |
| Yay uzunluğu | ∫√(1 + y'²) dx; parametrik ∫√(x'² + y'²) dt |
| Kutupsal alan | (1/2)∫r² dθ |
| p ölçütü | ∫₁^∞: p > 1; ∫₀¹: p < 1 |
| Gama | Γ(n + 1) = n!; Γ(1/2) = √π |

:::akilda Akılda kalsın
- Ters türev sonucunu türev alarak sağlayın.
- Belirli integralde değişken değiştirince sınırları da değiştirin.
- Pay derecesi ≥ payda derecesi ise önce bölme yapın.
- Alan sorularında aralığı kesişim noktalarından bölün; integral işaretli alandır.
- Halka yönteminde R² − r²; kabukta 2π·yarıçap·yükseklik.
- p ölçütü: sonsuzda p > 1, sıfır yakınında p < 1; p = 1 her zaman ıraksak.
- Aralık içindeki sınırsızlık, temel teoremin doğrudan uygulanmasını engeller.
:::

**Sınav ipucu:** Bu tabloyu bir formül kartına dönüştürüp sınavdan önce Wallis değerleri, p ölçütü ve hacim formülleri üzerinde hızlı tekrar yapın; ÖABT işlem sorularının çoğu bu satırlardan birine dayanır.

## 11. Sınava hazırlık: soru tipleri ve stratejiler

1. **Ters türev seçmeli sorular:** Seçeneklerin türevini alın. Katsayı (1/2, 1/a) ve işaret çeldiricileri türevde hemen görünür.
2. **Belirli integral işlem soruları:** Tekniği belirleyin (f'/f, değişken değiştirme, kısmi, basit kesir, Wallis). Sonucun işaretini ve büyüklüğünü kabaca kestirip seçenekleri eleyin: integrand pozitifse sonuç pozitiftir; m ≤ f ≤ M ise sonuç m(b − a) ile M(b − a) arasındadır.
3. **Simetri soruları:** Tek-çift ayrımını ve f(a + b − x) özelliğini ilk adımda deneyin; büyük üslü, karmaşık görünen integraller genellikle bu yolla çözülür.
4. **Leibniz ve temel teorem soruları:** Sınırların türevini çarpan olarak yazmayı ve alt sınırın katkısını çıkarmayı unutmayın.
5. **Riemann limitleri:** Toplamı (1/n)Σf(k/n) biçimine getirin; k/n yerine x yazarak integrali kurun.
6. **Uygulama soruları (alan, hacim, yay):** Şekli çizin, kesişimleri bulun, dönme eksenini belirleyin. Yay uzunluğunda kök içinin tam kare olacağını bekleyin.
7. **Genelleştirilmiş integraller:** Önce sorunlu noktayı belirleyin (sonsuz sınır mı, sınırsız integrand mı?), sonra baskın terim ve p ölçütüyle karar verin. Aralık içindeki sınırsızlığı gözden kaçırmayın.
8. **Alan eğitimi vakaları:** Öğrencinin hesabındaki doğru ve yanlış adımları ayırın; doğru seçenek genellikle yanılgının kavramsal nedenini (işaretli alan, temel teoremin koşulları, yer değiştirme-yol ayrımı) adlandırır ve görsel ya da bağlamsal bir etkinlik önerir.

**Sınav ipucu:** Zaman baskısında integrali hesaplamadan önce seçenekleri inceleyin: Negatif değerler, aralık uzunluğundan büyük ya da küçük olması gereken değerler ve türevle sağlanamayan ters türevler hızlıca elenebilir.

:::dayanak Kaynak ve dayanak
Bu anlatım; ÖSYM ÖABT İlköğretim Matematik Öğretmenliği testinin analiz alan bilgisi kapsamı esas alınarak lisans düzeyi analiz ders kitaplarındaki standart sonuçlar (G. B. Thomas, Thomas' Calculus; J. Stewart, Calculus; M. Balcı, Genel Matematik), matematik eğitiminde kavram imgesi ve kavram tanımı yaklaşımı (D. Tall ve S. Vinner, 1981) ile integral öğretimine ilişkin genel kabul görmüş bulgular ve MEB Ortaöğretim Matematik Dersi Öğretim Programı'nın integral ünitesi doğrultusunda özgün olarak hazırlanmıştır. Çözümlü örneklerin tüm sayısal sonuçları sembolik hesapla doğrulanmıştır.
:::
