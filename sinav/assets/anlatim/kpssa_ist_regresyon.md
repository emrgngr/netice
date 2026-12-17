:::bilgi Bu konuda neler öğreneceksiniz?
- Regresyon ile korelasyonun farkı; serpilme diyagramının yorumu
- Basit doğrusal regresyon modeli ve en küçük kareler (EKK) tahmini; kalıntıların özellikleri
- Belirlilik katsayısı, tahminin standart hatası, regresyon ANOVA tablosu ve katsayı testleri
- Çoklu doğrusal regresyon: kısmi etki yorumu, genel F testi, düzeltilmiş R², kukla değişkenler, esneklik
- Klasik varsayımlar ve Gauss-Markov teoremi; değişen varyans, otokorelasyon ve çoklu doğrusallık
- Pearson korelasyon katsayısı, anlamlılık testi ve Spearman sıra korelasyonu
:::

Regresyon ve korelasyon, KPSS A Grubu İstatistik testinde hem hesap hem yorum olarak sorulur. Tipik soru; özet toplamlar (ΣX, ΣY, ΣXY, ΣX²) verilip eğim ve sabit terimi buldurur, R² ile r arasındaki ilişkiyi yoklar, eksik regresyon ANOVA tablosunu tamamlatır ya da bir varsayım ihlalinin adını, testini ve sonucunu sorar. Ekonometri testiyle örtüşen varsayım soruları, istatistik testinde daha çok kavramsal düzeyde gelir. Bu anlatım her iki yönü de sınav bakışıyla ele alır.

## 1. Regresyon ve Korelasyon: Temel Ayrım

**Korelasyon analizi**, iki nicel değişken arasındaki doğrusal ilişkinin **yönünü ve gücünü** ölçer; değişkenler simetrik ele alınır (r_XY = r_YX). **Regresyon analizi** ise bir **bağımlı değişkenin** (Y, açıklanan) bir ya da daha çok **bağımsız değişkene** (X, açıklayıcı) göre ortalama değerini bir denklemle ifade eder ve tahmin yapmaya yarar. Regresyon yönlüdür: Y'nin X'e regresyonu ile X'in Y'ye regresyonu, r = ±1 olmadıkça farklı doğrulardır.

"Regresyon" terimi F. Galton'un (1886) boy araştırmalarından gelir: çok uzun ya da çok kısa ebeveynlerin çocuklarının boylarının ortalamaya doğru "gerilediğini" (ortalamaya dönüş) gözlemlemiştir. Korelasyon katsayısının bugünkü biçimini K. Pearson geliştirmiştir.

**Serpilme (saçılım) diyagramı**, gözlem çiftlerinin koordinat düzleminde gösterimidir. Noktalar sağa yukarı doğru dar bir bant oluşturuyorsa güçlü pozitif, sağa aşağı doğru oluşturuyorsa güçlü negatif doğrusal ilişki vardır; noktalar bulut gibi dağınıksa ilişki zayıftır. Noktalar U biçimindeyse doğrusal olmayan güçlü bir ilişki olabilir ve r sıfıra yakın çıkabilir.

:::ornek Örnek 1 — Kavram: korelasyon ve regresyon
Aşağıdaki ifadelerden hangisi yanlıştır?

A) Korelasyon katsayısı değişkenlerin sırasından bağımsızdır.
B) Regresyon analizinde bağımlı ve bağımsız değişken ayrımı yapılır.
C) Y'nin X'e ve X'in Y'ye regresyon doğruları genellikle farklıdır.
D) Yüksek korelasyon, değişkenlerden birinin diğerinin nedeni olduğunu kanıtlar.
E) Korelasyon katsayısı birimsizdir.
---
Korelasyon ne kadar yüksek olursa olsun nedenselliği kanıtlamaz; ilişki üçüncü bir değişkenden (karıştırıcı değişken) kaynaklanabilir ya da yönü tersi olabilir. Diğer ifadeler doğrudur: r simetrik ve birimsizdir; regresyon yönlüdür ve iki regresyon doğrusu ancak ∣r∣ = 1 iken çakışır. **Doğru cevap: D.**
:::

**Sınav ipucu:** "Neden olur", "etkiler", "kanıtlar" gibi nedensellik iddiası taşıyan şıklar korelasyon ve regresyon sorularında neredeyse her zaman yanlıştır; önce bu şıkları eleyin.

## 2. Basit Doğrusal Regresyon ve EKK Tahmini

### Model

Yᵢ = β₀ + β₁Xᵢ + εᵢ

β₀ **sabit terim** (X = 0 iken Y'nin ortalaması), β₁ **eğim** (X bir birim arttığında Y'nin ortalamasındaki değişim), εᵢ **hata terimidir**. Hata terimi; modele alınmamış değişkenleri, ölçme hatalarını ve insan davranışının rastlantısallığını temsil eder. Örneklemden tahmin edilen doğru Ŷ = b₀ + b₁X, gözlenen Y ile tahmin arasındaki fark ise **kalıntı (artık)** eᵢ = Yᵢ − Ŷᵢ'dir. Hata (ε) gözlenemeyen anakütle büyüklüğü, kalıntı (e) onun örneklem karşılığıdır.

### En küçük kareler

EKK, kalıntı kareleri toplamı Σeᵢ² = Σ(Yᵢ − b₀ − b₁Xᵢ)²'yi en küçük yapan katsayıları seçer. Türev alınıp sıfıra eşitlenerek elde edilen **normal denklemlerin** çözümü:

b₁ = Σ(X − X̄)(Y − Ȳ)/Σ(X − X̄)² = Sxy/Sxx

b₀ = Ȳ − b₁X̄

Özet toplamlarla hesap: Sxy = ΣXY − nX̄Ȳ = ΣXY − (ΣX)(ΣY)/n ve Sxx = ΣX² − nX̄² = ΣX² − (ΣX)²/n.

**Kalıntıların özellikleri (sabit terimli model):** Σeᵢ = 0; ΣXᵢeᵢ = 0; Ŷ'lerin ortalaması Ȳ'dir; kalıntılar Ŷ ile ilişkisizdir; doğru (X̄, Ȳ) noktasından geçer.

:::ornek Örnek 2 — Ham veriden EKK doğrusu
X: 2, 4, 6, 8 ve Y: 3, 7, 8, 12 gözlemleri için Y'nin X'e EKK regresyon doğrusu aşağıdakilerden hangisidir?

A) Ŷ = 1,4 + 0,5X
B) Ŷ = 7,5 + 1,4X
C) Ŷ = 0,5 + 1,4X
D) Ŷ = 0,5 + 1,5X
E) Ŷ = 1 + 1,25X
---
X̄ = 5, Ȳ = 7,5. Sapmalar: X − X̄ = −3, −1, 1, 3; Y − Ȳ = −4,5; −0,5; 0,5; 4,5.

Sxy = 13,5 + 0,5 + 0,5 + 13,5 = 28; Sxx = 9 + 1 + 1 + 9 = 20. b₁ = 28/20 = 1,4; b₀ = 7,5 − 1,4·5 = 0,5.

Sağlama: Ŷ(5) = 0,5 + 7 = 7,5 = Ȳ; doğru ortalamalar noktasından geçiyor. A katsayıları ters yazar; B sabit terim olarak Ȳ'yi kullanır. **Doğru cevap: C.**
:::

:::ornek Örnek 3 — Özet toplamlardan katsayılar
n = 8 gözlemde ΣX = 40, ΣY = 64, ΣXY = 360, ΣX² = 240'tır. X = 7 için Y'nin tahmini kaçtır?

A) 8
B) 10
C) 7
D) 9
E) 12
---
Sxy = 360 − 40·64/8 = 360 − 320 = 40; Sxx = 240 − 40²/8 = 240 − 200 = 40. b₁ = 1; X̄ = 5, Ȳ = 8 olduğundan b₀ = 8 − 5 = 3.

Ŷ = 3 + 1·7 = 10. Ham toplamları oranlamak (360/240 = 1,5) en sık yapılan hatadır; daima ortalamadan sapmalar (Sxy, Sxx) kullanılır. **Doğru cevap: B.**
:::

### Katsayıların yorumu

- **Eğim:** X bir birim arttığında Y'nin **ortalama** olarak b₁ birim değişmesi.
- **Sabit terim:** X = 0 iken Y'nin ortalaması; X = 0 veri aralığında değilse anlamlı bir ekonomik yorumu olmayabilir.
- **Dışdeğerleme (ekstrapolasyon):** Gözlenen X aralığı dışında tahmin yapmak risklidir; doğrusal ilişkinin o bölgede sürdüğü bilinmez.

:::dikkat Sık yapılan hata: regresyon doğrusunu ters çevirmek
Ŷ = 0,5 + 1,4X doğrusundan "Y verildiğinde X = (Y − 0,5)/1,4" diye X tahmin edilemez. X'in Y'ye regresyonu ayrı bir EKK problemidir ve eğimi b_XY = Sxy/Syy'dir. İki eğimin çarpımı r²'ye eşittir: b_YX·b_XY = r². Bu nedenle ∣r∣ < 1 iken iki doğru farklıdır.
:::

**Sınav ipucu:** Eğim sorusunda verilen bilgilere göre üç yoldan birini seçin: ham veri → Sxy/Sxx; özet toplamlar → [ΣXY − nX̄Ȳ]/[ΣX² − nX̄²]; korelasyon ve standart sapmalar → r·S_Y/S_X. Ardından b₀ = Ȳ − b₁X̄ ile sağlama yapın.

## 3. Uyum İyiliği ve Çıkarsama

### Değişkenliğin ayrışımı

Σ(Y − Ȳ)² = Σ(Ŷ − Ȳ)² + Σ(Y − Ŷ)²

KTT (genel) = KTR (regresyonla açıklanan) + KTH (hata, açıklanamayan)

Basit regresyonda KTR = b₁·Sxy = b₁²·Sxx'tir.

**Belirlilik katsayısı:** R² = KTR/KTT = 1 − KTH/KTT; 0 ≤ R² ≤ 1. Y'deki değişkenliğin modelce açıklanan oranıdır. Basit regresyonda R² = r².

**Tahminin standart hatası:** s = √[KTH/(n − 2)] (basit), genel olarak s = √[KTH/(n − k − 1)]. Gözlemlerin regresyon doğrusu etrafındaki ortalama yayılımını Y'nin biriminde verir.

:::ornek Örnek 4 — R², r ve tahminin standart hatası
Örnek 2'deki veride (X: 2, 4, 6, 8; Y: 3, 7, 8, 12; Ŷ = 0,5 + 1,4X) belirlilik katsayısı ve tahminin standart hatası yaklaşık olarak aşağıdakilerin hangisinde birlikte verilmiştir?

A) 0,978 ve 0,90
B) 0,956 ve 0,67
C) 0,956 ve 0,95
D) 0,044 ve 0,95
E) 0,956 ve 1,80
---
KTT = 20,25 + 0,25 + 0,25 + 20,25 = 41. KTR = b₁·Sxy = 1,4·28 = 39,2. KTH = 41 − 39,2 = 1,8.

R² = 39,2/41 ≈ 0,956; s = √(1,8/(4 − 2)) = √0,9 ≈ 0,95.

A seçeneğindeki 0,978 korelasyon katsayısı r = √0,956'dır, 0,90 ise karekökü alınmamış s²'dir. B, n − 2 yerine n'e böler (√(1,8/4) ≈ 0,67). E yalnızca KTH'dir. **Doğru cevap: C.**
:::

### Regresyon ANOVA tablosu

| Kaynak | KT | sd | KO | F |
|---|---|---|---|---|
| Regresyon | KTR | k | KOR = KTR/k | KOR/KOH |
| Hata | KTH | n − k − 1 | KOH = KTH/(n − k − 1) | |
| Genel | KTT | n − 1 | | |

Basit regresyonda k = 1'dir; F = KOR/KOH ve **F = t²** (eğim t testinin karesi).

### Katsayı testleri

Eğim için H₀: β₁ = 0 (X'in Y üzerinde doğrusal etkisi yoktur):

t = b₁/s(b₁), s(b₁) = s/√Sxx, sd = n − 2

Eğim için güven aralığı: b₁ ± t(α/2; n − 2)·s(b₁). Aralık 0'ı içermiyorsa eğim anlamlıdır.

:::ornek Örnek 5 — Eğimin anlamlılığı
Örnek 2'deki veride s ≈ 0,949 ve Sxx = 20'dir. H₀: β₁ = 0 hipotezi α = 0,05 düzeyinde iki yönlü sınanırsa sonuç nedir? (t(0,025; 2) = 4,303; t(0,025; 3) = 3,182)

A) t ≈ 1,48; eğim anlamlı değildir.
B) t ≈ 6,60; eğim anlamlıdır.
C) t ≈ 6,60; eğim anlamlı değildir.
D) t ≈ 29,5; eğim anlamlıdır.
E) t ≈ 0,21; eğim anlamlı değildir.
---
s(b₁) = 0,949/√20 ≈ 0,949/4,472 ≈ 0,212. t = 1,4/0,212 ≈ 6,60; sd = 4 − 2 = 2.

6,60 > 4,303 olduğundan H₀ reddedilir; eğim anlamlıdır. A seçeneği standart hata yerine s'yi kullanır (1,4/0,949). E yalnızca standart hatanın kendisidir. **Doğru cevap: B.**
:::

:::ornek Örnek 6 — Eksik regresyon ANOVA tablosu
20 gözlemli bir basit regresyonda genel kareler toplamı 400, belirlilik katsayısı 0,60'tır. F istatistiği ve eğim için t istatistiğinin mutlak değeri sırasıyla nedir? (F(0,05; 1, 18) = 4,41)

A) 27 ve yaklaşık 5,20
B) 1,5 ve yaklaşık 1,22
C) 27 ve 729
D) 24 ve yaklaşık 4,90
E) 13,5 ve yaklaşık 3,67
---
KTR = 0,60·400 = 240; KTH = 160. sd: 1 ve 18. KOR = 240; KOH = 160/18 ≈ 8,89. F = 240/8,89 = 27.

Basit regresyonda ∣t∣ = √F = √27 ≈ 5,20. F > 4,41 olduğundan model anlamlıdır. B kareler toplamlarını doğrudan oranlar (240/160); C t'yi F'nin karesi sanır. **Doğru cevap: A.**
:::

**Sınav ipucu:** R² ve KTT verilen sorularda önce KTR = R²·KTT ve KTH = KTT − KTR yazın; serbestlik dereceleri (k, n − k − 1) ile kareler ortalamalarını bulun. Basit regresyonda F = t² ve R² = r² eşitlikleri sağlama aracıdır.

## 4. Çoklu Doğrusal Regresyon

### Model ve yorum

Y = β₀ + β₁X₁ + β₂X₂ + … + βₖXₖ + ε

Her βⱼ bir **kısmi regresyon katsayısıdır**: diğer bağımsız değişkenler sabitken (ceteris paribus) Xⱼ'deki bir birimlik artışın Y'nin ortalamasında yarattığı değişim. Matris gösterimiyle EKK çözümü b = (X'X)⁻¹X'Y'dir; sınavda genellikle hazır çıktı yorumlatılır.

### Genel F testi ve R²

H₀: β₁ = β₂ = … = βₖ = 0 (model açıklayıcı değildir).

F = KOR/KOH = [R²/k]/[(1 − R²)/(n − k − 1)], sd (k, n − k − 1)

Her yeni değişken R²'yi **azaltmaz**; bu nedenle farklı sayıda değişken içeren modeller **düzeltilmiş R²** ile karşılaştırılır:

R̄² = 1 − (1 − R²)(n − 1)/(n − k − 1)

R̄² ≤ R²'dir, negatif de olabilir; eklenen değişkenin t değeri mutlakça 1'den küçükse R̄² düşer. Model seçiminde AIC ve SIC (Schwarz) bilgi ölçütleri de kullanılır.

:::ornek Örnek 7 — R²'den F ve R̄²
30 gözlem ve 3 bağımsız değişkenli bir modelde R² = 0,50 bulunmuştur. Genel F istatistiği ve düzeltilmiş R² yaklaşık olarak nedir? (F(0,05; 3, 26) = 2,98)

A) F ≈ 8,67; R̄² ≈ 0,44
B) F ≈ 1,00; R̄² ≈ 0,50
C) F ≈ 8,67; R̄² ≈ 0,56
D) F ≈ 9,67; R̄² ≈ 0,44
E) F ≈ 0,33; R̄² ≈ 0,46
---
F = (0,50/3)/(0,50/26) = 26/3 ≈ 8,67 > 2,98; model anlamlıdır.

R̄² = 1 − 0,50·(29/26) ≈ 1 − 0,558 = 0,442. R̄² R²'den büyük olamayacağından C elenir. B, R²'lerin oranını serbestlik derecesine bölmeden alır. **Doğru cevap: A.**
:::

### Kukla değişkenler ve fonksiyon biçimleri

**Kukla (gölge) değişken**, nitel bir özelliği 0-1 değeriyle modele katar. m kategorili bir değişken için sabit terimli modelde **m − 1** kukla kullanılır; m kukla birden kullanılırsa tam çoklu doğrusallık oluşur (**kukla değişken tuzağı**). Kukla katsayısı, ilgili kategorinin **temel (dışlanan) kategoriye** göre ortalama farkıdır.

| Model | Eğimin yorumu |
|---|---|
| Y = β₀ + β₁X (doğrusal) | X 1 birim ↑ → Y β₁ birim değişir; esneklik β₁·X/Y |
| ln Y = β₀ + β₁ ln X (log-log) | β₁ esnekliktir: X %1 ↑ → Y %β₁ değişir |
| ln Y = β₀ + β₁X (log-doğrusal) | X 1 birim ↑ → Y yaklaşık %(100·β₁) değişir |
| Y = β₀ + β₁ ln X (doğrusal-log) | X %1 ↑ → Y yaklaşık β₁/100 birim değişir |

:::ornek Örnek 8 — Kukla değişken yorumu
Bir kentte konut fiyatları (bin TL) üç bölge için Ŷ = 2.000 + 15·Alan + 300·Kuzey − 150·Güney modeliyle tahmin edilmiştir; Kuzey ve Güney kukladır, temel kategori Merkez'dir. Aynı alanlı iki konuttan Kuzey'dekinin Güney'dekine göre tahmini fiyat farkı kaç bin TL'dir?

A) 150
B) 300
C) 450
D) −450
E) 2.450
---
Alan sabitken Kuzey'deki konut Merkez'e göre 300, Güney'deki konut Merkez'e göre −150 bin TL farklıdır. Kuzey − Güney farkı 300 − (−150) = 450 bin TL'dir.

A ve B yalnızca tek bir kukla katsayısını, D farkı ters yönde alır. Üç bölge için iki kukla kullanılması kukla değişken tuzağından kaçınmak içindir. **Doğru cevap: C.**
:::

:::ornek Örnek 9 — Yarı logaritmik model
ln(Ücret) = 1,8 + 0,05·Eğitim modelinde eğitim süresi bir yıl arttığında ücret yaklaşık ne kadar değişir?

A) 0,05 TL artar.
B) %0,05 artar.
C) %50 artar.
D) Yaklaşık %5 artar.
E) %5 azalır.
---
Log-doğrusal modelde X'teki bir birimlik artış Y'yi yaklaşık %(100·β₁) değiştirir: 100·0,05 = %5. Kesin değer e^0,05 − 1 ≈ %5,13'tür. A seçeneği düzey modelinin, B ise log-log modelinin yorumunu karıştırır. **Doğru cevap: D.**
:::

**Sınav ipucu:** Çoklu regresyon yorumunda doğru şık neredeyse her zaman "diğer değişkenler sabitken" ifadesini içerir. Fonksiyon biçimi sorularında önce Y'nin, sonra X'in logaritmalı olup olmadığına bakın; tablo ezberi çözüm süresini yarıya indirir.

## 5. Klasik Varsayımlar ve Varsayım İhlalleri

### Klasik doğrusal regresyon modeli varsayımları

1. Model parametrelerde doğrusaldır.
2. Hata teriminin koşullu ortalaması sıfırdır: E(ε ∣ X) = 0 (bağımsız değişkenler hata ile ilişkisizdir).
3. **Eş varyans (homoskedastisite):** Var(εᵢ) = σ² sabittir.
4. **Otokorelasyon yoktur:** Kov(εᵢ, εⱼ) = 0 (i ≠ j).
5. **Tam çoklu doğrusallık yoktur;** gözlem sayısı parametre sayısından fazladır.
6. (Çıkarsama için) Hatalar normal dağılır.

**Gauss-Markov teoremi:** 1–5 varsayımları altında EKK tahmin edicileri **en iyi doğrusal yansız tahmin edicilerdir (BLUE)**. Normallik bu teorem için gerekmez; t ve F testlerinin küçük örneklemde geçerliliği için gerekir (normallik Jarque-Bera testiyle sınanabilir).

### Değişen varyans (heteroskedastisite)

Hata varyansı gözlemden gözleme değişir; kesit verilerinde (gelir-harcama gibi) sık görülür: yüksek gelirli hanelerde harcama değişkenliği daha büyüktür.

- **Sonuç:** EKK yansız ve tutarlı kalır, fakat etkin değildir (BLUE değil); alışılmış standart hatalar yanlıdır, t ve F testleri güvenilmez.
- **Saptama:** Kalıntı grafikleri (huni biçimi), White, Breusch-Pagan, Goldfeld-Quandt, Park ve Glejser testleri.
- **Çözüm:** Ağırlıklı/genelleştirilmiş EKK (AEKK), logaritmik dönüşüm, White'ın dirençli standart hataları.

### Otokorelasyon (ardışık bağımlılık)

Hata terimleri birbiriyle ilişkilidir; çoğunlukla zaman serilerinde, ataletten, eksik değişkenden ya da yanlış fonksiyon biçiminden kaynaklanır.

- **Sonuç:** EKK yansız kalır (bağımsız değişkenler arasında gecikmeli bağımlı değişken yoksa), ama etkin değildir; pozitif otokorelasyonda standart hatalar genellikle küçük tahmin edilir, t değerleri şişer ve R² olduğundan yüksek görünebilir.
- **Saptama:** Durbin-Watson d istatistiği (d ≈ 2(1 − ρ̂), 0 ≤ d ≤ 4); dL ve dU sınırları arasında karar verilemez. Gecikmeli bağımlı değişken varsa Durbin h, yüksek mertebede Breusch-Godfrey (LM) testi.
- **Çözüm:** Genelleştirilmiş fark alma, Cochrane-Orcutt yöntemi, Newey-West standart hataları.

| d değeri | Yorum |
|---|---|
| 0'a yakın | Güçlü pozitif otokorelasyon |
| 2 civarı | Otokorelasyon yok |
| 4'e yakın | Güçlü negatif otokorelasyon |

:::ornek Örnek 10 — Durbin-Watson yorumu
Bir zaman serisi regresyonunda Durbin-Watson istatistiği 3,2 bulunmuştur. Birinci dereceden otokorelasyon katsayısının yaklaşık değeri ve yorumu nedir?

A) ρ̂ ≈ 0,6; pozitif otokorelasyon
B) ρ̂ ≈ −0,6; negatif otokorelasyon
C) ρ̂ ≈ 1,6; pozitif otokorelasyon
D) ρ̂ ≈ 0; otokorelasyon yok
E) ρ̂ ≈ −1,6; negatif otokorelasyon
---
ρ̂ ≈ 1 − d/2 = 1 − 1,6 = −0,6. d'nin 2'den büyük ve 4'e yakın olması negatif otokorelasyon işaretidir. ρ̂ bir korelasyon katsayısı olduğundan ∣ρ̂∣ ≤ 1'dir; C ve E bu nedenle olanaksızdır. **Doğru cevap: B.**
:::

### Çoklu doğrusallık

Bağımsız değişkenler arasındaki güçlü doğrusal ilişkidir (ör. aynı modelde hem "yaş" hem "iş deneyimi").

- **Tam çoklu doğrusallık:** (X'X) tersi alınamaz; katsayılar hesaplanamaz.
- **Yüksek derecede çoklu doğrusallık:** EKK yansız ve BLUE kalır, ancak katsayı varyansları büyür; güven aralıkları genişler, t değerleri küçülür. Tipik belirti: **yüksek R² + anlamlı F + anlamsız t'ler**; katsayılarda beklenmedik işaretler, küçük veri değişikliklerinde kararsızlık.
- **Ölçüler:** VIF = 1/(1 − Rⱼ²) (Rⱼ²: Xⱼ'nin diğer bağımsız değişkenlere regresyonunun R²'si); tolerans = 1 − Rⱼ² = 1/VIF. VIF > 10 genellikle ciddi kabul edilir. Koşul sayısı da kullanılır.
- **Çözüm:** Değişken çıkarma (model belirleme hatası riskine dikkat), ek veri, değişkenleri birleştirme, temel bileşenler, ridge regresyonu.

:::ornek Örnek 11 — VIF ve tolerans
X₂'nin modeldeki diğer bağımsız değişkenlere regresyonunda R² = 0,75 bulunmuştur. X₂ için VIF ve tolerans değerleri sırasıyla nedir?

A) 0,25 ve 4
B) 1,33 ve 0,75
C) 4 ve 0,75
D) 4 ve 0,25
E) 10 ve 0,10
---
VIF = 1/(1 − 0,75) = 1/0,25 = 4; tolerans = 1 − 0,75 = 0,25 = 1/VIF.

VIF = 4, katsayı varyansının çoklu doğrusallık yokken olacağının dört katı olduğunu gösterir; 10 eşiğinin altında olduğundan genellikle ciddi kabul edilmez. A değerlerin yerini karıştırır; B 1/R² hesaplar. **Doğru cevap: D.**
:::

:::ornek Örnek 12 — Öncüllü: otokorelasyonun sonuçları
Bağımsız değişkenler arasında gecikmeli bağımlı değişken bulunmayan bir modelde hata terimleri pozitif otokorelasyonludur. Buna göre aşağıdakilerden hangileri doğrudur?
I. EKK katsayı tahminleri yansızdır.
II. EKK tahmin edicileri en küçük varyanslı doğrusal yansız tahmin edici değildir.
III. Alışılmış formülle hesaplanan standart hatalar genellikle olduğundan küçük çıkar.

A) Yalnız I
B) Yalnız II
C) I ve II
D) II ve III
E) I, II ve III
---
Otokorelasyon E(ε ∣ X) = 0 varsayımını bozmadığından EKK yansızdır (I). Gauss-Markov'un "otokorelasyon yok" varsayımı ihlal edildiğinden EKK artık BLUE değildir (II). Pozitif otokorelasyonda klasik standart hatalar genellikle gerçek değerden küçük kalır, t değerleri şişer (III). **Doğru cevap: E.**
:::

:::dikkat Sık yapılan hata: üç sorunun sonuçlarını karıştırmak
Değişen varyans ve otokorelasyon **etkinliği** bozar, katsayıları yanlı yapmaz; standart hatalar ve testler güvenilmez olur. Yüksek çoklu doğrusallık ise EKK'nın BLUE özelliğini bozmaz, yalnızca varyansları büyütür. Katsayıları **yanlı ve tutarsız** yapan sorunlar başka kaynaklıdır: önemli bir değişkenin modelden çıkarılması (ihmal edilen değişken yanlılığı), bağımsız değişkenlerde ölçme hatası ve eş anlılık.
:::

**Sınav ipucu:** Varsayım sorularını üç sütunlu bir tabloyla çözün: sorunun adı – testi – EKK'ya etkisi. "Durbin-Watson" görürseniz otokorelasyon, "White/Breusch-Pagan/Goldfeld-Quandt" görürseniz değişen varyans, "VIF/tolerans" görürseniz çoklu doğrusallık.

## 6. Korelasyon Analizi

### Pearson çarpım-moment korelasyon katsayısı

r = Kov(X, Y)/(S_X·S_Y) = Sxy/√(Sxx·Syy)

Özellikleri:

- −1 ≤ r ≤ 1; ∣r∣ = 1 tüm noktalar bir doğru üzerindedir.
- Birimsizdir; U = a + bX, V = c + dY dönüşümlerinde r(U, V) = işaret(b·d)·r(X, Y).
- Yalnızca **doğrusal** ilişkiyi ölçer; r = 0 bağımsızlık anlamına gelmez.
- Aykırı değerlere duyarlıdır.
- Basit regresyonla bağlantısı: b₁ = r·S_Y/S_X, R² = r², b_YX·b_XY = r².

:::dikkat Sık yapılan hata: r = 0'ı bağımsızlık sanmak
X: −2, −1, 0, 1, 2 ve Y = X² (4, 1, 0, 1, 4) verisinde Y tamamen X'e bağlıdır, fakat Sxy = 0 olduğundan r = 0 çıkar. Pearson katsayısı yalnızca doğrusal ilişkiyi yakalar. Tersine, tek bir aykırı gözlem ilişkisiz iki değişken arasında yüksek r üretebilir; bu yüzden r yorumlanmadan önce serpilme diyagramına bakılmalıdır.
:::

**Anlamlılık testi:** H₀: ρ = 0 için t = r√(n − 2)/√(1 − r²), sd = n − 2. Bu test basit regresyondaki eğim testiyle özdeştir.

:::ornek Örnek 13 — Özet toplamlardan r
n = 8 gözlemde Sxy = 40, Sxx = 40 ve ΣY² = 560, ΣY = 64'tür. Pearson korelasyon katsayısı yaklaşık kaçtır?

A) 0,83
B) 0,91
C) 1,00
D) 0,07
E) 0,95
---
Syy = ΣY² − (ΣY)²/n = 560 − 64²/8 = 560 − 512 = 48. r = Sxy/√(Sxx·Syy) = 40/√(40·48) = 40/√1920 ≈ 40/43,82 ≈ 0,91.

A seçeneği r² ≈ 0,83'tür. C, Syy'yi Sxx'e eşit sanmaktır. Ham toplam ΣY² ile Syy'yi karıştırmamak gerekir. **Doğru cevap: B.**
:::

### Spearman sıra korelasyon katsayısı

C. Spearman'ın (1904) katsayısı, gözlemlerin kendisi yerine **sıra numaraları** üzerinden hesaplanan Pearson korelasyonudur. Bağlı (eşit) sıra yoksa:

rₛ = 1 − 6Σdᵢ²/[n(n² − 1)], dᵢ: her birimin iki sıralaması arasındaki fark

Kullanım alanları: sıralı (ordinal) veriler, normal dağılmayan veriler, aykırı değer içeren veriler ve doğrusal olmayan ama tekdüze (monoton) ilişkiler. Bağlı sıralarda ortalama sıra verilir. Diğer bir sıra korelasyon ölçüsü **Kendall tau** katsayısıdır.

:::ornek Örnek 14 — Spearman hesabı
Yedi ilin iki farklı göstergeye göre sıralamaları şöyledir: Gösterge A: 1, 2, 3, 4, 5, 6, 7; Gösterge B: 2, 1, 4, 3, 7, 5, 6. Spearman sıra korelasyonu yaklaşık kaçtır?

A) 0,82
B) 0,18
C) 0,97
D) 0,64
E) 0,94
---
Farklar: −1, 1, −1, 1, −2, 1, 1; kareleri 1, 1, 1, 1, 4, 1, 1 → Σd² = 10.

rₛ = 1 − 6·10/(7·48) = 1 − 60/336 ≈ 1 − 0,179 ≈ 0,82. B kesrin kendisidir; C, 6 katsayısını atlamaktır (1 − 10/336 ≈ 0,97). n(n² − 1) = 7·48 = 336'dır. **Doğru cevap: A.**
:::

### Korelasyon türlerine kısa bakış

| Ölçü | Veri türü | Not |
|---|---|---|
| Pearson r | İki nicel (aralık/oran) | Doğrusal ilişki |
| Spearman rₛ | Sıralı ya da monoton | Sıralar üzerinden |
| Kendall tau | Sıralı | Uyumlu-uyumsuz çiftler |
| Phi, Cramér V | Nitel (çapraz tablo) | Ki-kare tabanlı |
| Kısmi korelasyon | Nicel | Üçüncü değişken sabitken |

:::ornek Örnek 15 — Yorum: kısmi korelasyon
Bir çalışmada ilçelerde itfaiye aracı sayısı ile yangın hasarı arasında güçlü pozitif korelasyon bulunmuştur. Yangının büyüklüğü sabit tutulduğunda bu iki değişken arasındaki kısmi korelasyon sıfıra yakın çıkmıştır. Bu sonuç en iyi nasıl yorumlanır?

A) İtfaiye araçları hasarı artırmaktadır.
B) Hasar arttıkça itfaiye aracı sayısı azalmaktadır.
C) Basit korelasyon büyük ölçüde yangının büyüklüğünden kaynaklanan sahte bir ilişkidir.
D) Kısmi korelasyon hesabı hatalıdır, çünkü basit korelasyondan küçük olamaz.
E) İki değişken arasında güçlü negatif nedensel ilişki vardır.
---
Büyük yangınlar hem daha çok araç gönderilmesine hem daha çok hasara yol açar; yangın büyüklüğü sabitlendiğinde ilişkinin ortadan kalkması, basit korelasyonun karıştırıcı değişkenden kaynaklandığını gösterir. Kısmi korelasyon basit korelasyondan küçük, hatta ters işaretli olabilir; D yanlıştır. **Doğru cevap: C.**
:::

**Sınav ipucu:** Spearman sorularında önce Σd²'yi bulun ve paydanın n(n² − 1) olduğunu unutmayın (n = 5 → 120, n = 6 → 210, n = 7 → 336, n = 10 → 990). Pearson sorularında kovaryansı iki standart sapmanın çarpımına bölün.

## 7. Özet Tablo

| Konu | Kural | Sık tuzak |
|---|---|---|
| Eğim | b₁ = Sxy/Sxx = r·S_Y/S_X | Ham toplamları oranlamak |
| Sabit terim | b₀ = Ȳ − b₁X̄ | Ȳ'yi sabit sanmak |
| Kalıntı | e = Y − Ŷ; Σe = 0 | Ŷ − Y almak |
| R² | KTR/KTT = 1 − KTH/KTT | r ile karıştırmak |
| r ve R² | Basitte R² = r²; işaret eğimden | İşareti unutmak |
| s | √[KTH/(n − k − 1)] | n'e bölmek |
| Eğim testi | t = b₁/s(b₁), sd n − 2 | z kullanmak |
| Genel F | [R²/k]/[(1 − R²)/(n − k − 1)] | KT'leri oranlamak |
| R̄² | 1 − (1 − R²)(n − 1)/(n − k − 1) | R̄² > R² sanmak |
| Değişen varyans | White, BP, GQ; yansız, etkin değil | Yanlı sanmak |
| Otokorelasyon | DW ≈ 2(1 − ρ̂) | d'yi ρ sanmak |
| Çoklu doğrusallık | VIF = 1/(1 − Rⱼ²) | Toleransla karıştırmak |
| Spearman | 1 − 6Σd²/[n(n² − 1)] | 6'yı unutmak |

:::akilda Akılda kalsın
EKK kalıntı karelerini en küçükler; doğru (X̄, Ȳ)'den geçer, b₁ = Sxy/Sxx, b₀ = Ȳ − b₁X̄. **R² açıklanan oran**, basit regresyonda r²; r'nin işareti eğimin işaretidir. Eğim testi t, sd n − 2; basitte F = t². Çoklu regresyonda katsayı "diğerleri sabitken" yorumlanır; değişken eklemek R²'yi düşürmez, R̄²'yi düşürebilir. Gauss-Markov: varsayımlar sağlanınca EKK = BLUE. Değişen varyans ve otokorelasyon etkinliği, çoklu doğrusallık kesinliği bozar; hiçbiri tek başına yanlılık yaratmaz. Korelasyon nedensellik değildir.
:::

**Sınav ipucu:** Özet tablodaki "sık tuzak" sütunu çeldiricilerin üretilme biçimini gösterir; deneme sınavlarında yaptığınız hataları bu sütunla eşleştirerek kişisel hata listenizi oluşturun.

## 8. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### En sık karşılaşılan soru tipleri

1. **EKK hesabı:** Ham veriden ya da özet toplamlardan eğim, sabit terim ve tahmin değeri.
2. **R², r ve standart hata:** KTT, KTR, KTH ayrışımı; R² = r² ve işaret yorumu; b_YX·b_XY = r².
3. **Regresyon ANOVA tablosu:** Eksik hücreleri tamamlama, F ve t ilişkisi, düzeltilmiş R².
4. **Katsayı yorumu:** Eğim, sabit terim, kısmi etki, kukla değişken, esneklik ve logaritmik modeller.
5. **Varsayım ihlalleri:** Ad–test–sonuç eşleştirmesi; Durbin-Watson ve VIF hesabı; öncüllü sonuç soruları.
6. **Korelasyon:** Pearson hesabı, doğrusal dönüşümler, anlamlılık testi, Spearman, nedensellik yanılgısı.

### Zaman kazandıran stratejiler

- **Ortalamalar noktası sağlaması:** Bulduğunuz doğruya X̄'yi koyun; Ȳ çıkmıyorsa hesap yanlıştır.
- **Mantık sınırları:** ∣r∣ ≤ 1, 0 ≤ R² ≤ 1, R̄² ≤ R², ∣ρ̂∣ ≤ 1, VIF ≥ 1. Bu sınırları aşan şıkları hesap yapmadan eleyin.
- **İşaret kuralı:** r, b_YX, b_XY ve kovaryansın işaretleri aynıdır.
- **Serbestlik derecesi:** Basit regresyonda n − 2, çoklu regresyonda n − k − 1.

### Çalışma önerisi

- Aynı küçük veri setiyle (4–5 gözlem) eğim, sabit, R², s, t ve F değerlerinin hepsini bir kez elle hesaplayın; bu, formüller arasındaki bağları kalıcı kılar.
- Varsayım ihlalleri tablosunu (ad, neden, belirti, test, sonuç, çözüm) tek sayfada çıkarın.
- Bu konu, ekonometri testindeki regresyon sorularının da temelidir; iki testte de aynı kavramlar farklı derinlikte sorulur.

**Sınav ipucu:** KPSS A İstatistik testinde 60 dakikada 40 soru çözülür; regresyon işlem sorularında Sxy ve Sxx'i bir kez hesaplayıp eğim, R² ve r için yeniden kullanmak, aynı veri üzerine kurulan soru gruplarında belirgin zaman kazandırır.

:::dayanak Kaynak ve dayanak
Bu anlatım, KPSS A Grubu İstatistik alan testinin regresyon ve korelasyon kapsamı esas alınarak lisans düzeyi istatistik ve ekonometri literatüründeki yerleşik bilgiyle özgün olarak hazırlanmıştır: A.-M. Legendre (1805) ve C. F. Gauss (1809) en küçük kareler yöntemi; F. Galton (1886) ortalamaya dönüş; K. Pearson (1896) korelasyon katsayısı; C. Spearman (1904) sıra korelasyonu; M. G. Kendall (1938); Gauss-Markov teoremi; J. Durbin ve G. S. Watson (1950); T. S. Breusch ve A. R. Pagan (1979); H. White (1980); S. M. Goldfeld ve R. E. Quandt (1965); D. N. Gujarati ve D. C. Porter, *Basic Econometrics*; P. Newbold, W. L. Carlson ve B. Thorne, *Statistics for Business and Economics*. ÖSYM alan testlerinin alt konu dağılımını ayrıntılı ilan etmediğinden (osym.gov.tr bu çalışma sırasında erişilemedi) kapsam, geçmiş sınavlarda sorulan konu alanları ve ikincil kaynaklardan hareketle belirlenmiştir; VIF için 10 eşiği yaygın bir uygulama kuralıdır, kaynaklara göre farklılık gösterebilir. Tüm örnekler özgündür; sayısal sonuçlar Python (NumPy, SciPy) ile hesaplanarak doğrulanmıştır.
:::
