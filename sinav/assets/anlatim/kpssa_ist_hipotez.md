:::bilgi Bu konuda neler öğreneceksiniz?
- Sıfır ve alternatif hipotezin kurulması; tek ve iki yönlü testler, ret bölgesi ve kritik değer
- I. tip hata, II. tip hata, anlamlılık düzeyi, testin gücü ve bunları etkileyen etkenler
- p değerinin tanımı, hesaplanması ve doğru yorumu
- Tek örneklem Z, t, oran ve varyans testleri
- İki bağımsız örneklem testleri (Z, havuzlanmış t, Welch t, iki oran), eşleştirilmiş t testi ve F testi
- Ki-kare uyum iyiliği ve bağımsızlık testleri
- Tek yönlü varyans analizi (ANOVA) tablosu, varsayımları ve çoklu karşılaştırmalar
:::

Hipotez testleri, KPSS A Grubu İstatistik testinin en yoğun soru çıkan konularından biridir. Sorular üç ana kalıpta gelir: (1) hata türleri, güç ve p değeri üzerine kavram ve vaka soruları, (2) verilen örneklem bilgisiyle test istatistiği hesaplayıp karar verdiren işlem soruları, (3) eksik bırakılmış ANOVA tablosunu ya da çapraz tabloyu tamamlatan tablo soruları. Kritik tablo değerleri soru içinde verilir; sizden beklenen doğru testi seçmek, doğru serbestlik derecesini kullanmak ve kararı doğru yorumlamaktır.

## 1. Hipotez Testinin Mantığı ve Adımları

### Hipotezler

**Sıfır hipotezi (H₀)**, "fark yoktur", "etki yoktur" ya da "parametre belirli bir değere eşittir" biçimindeki iddiadır ve eşitlik işaretini (=, ≤, ≥) her zaman içerir. **Alternatif hipotez (H₁)**, araştırmacının kanıtlamak istediği iddiadır. Test, H₀ doğru varsayılarak yürütülür; veri H₀ ile yeterince uyumsuzsa H₀ reddedilir.

| H₁ biçimi | Test türü | α = 0,05 için Z kritik değeri |
|---|---|---|
| μ ≠ μ₀ | İki yönlü | ±1,96 |
| μ > μ₀ | Sağ kuyruklu | 1,645 |
| μ < μ₀ | Sol kuyruklu | −1,645 |

### Adımlar

1. H₀ ve H₁'i kur (iddia H₁'e).
2. Anlamlılık düzeyini (α) seç.
3. Uygun test istatistiğini ve dağılımını belirle (Z, t, χ², F).
4. Test istatistiğini hesapla.
5. Kritik değerle ya da p değeriyle karşılaştır.
6. Kararı bağlamda yorumla: "H₀ reddedilir" ya da "H₀ reddedilemez".

H₀ reddedilemediğinde "H₀ kanıtlandı" ya da "H₀ kabul edildi" demek yanlıştır; doğru ifade "H₀'ı reddetmek için yeterli kanıt bulunamadı" şeklindedir. Mahkeme benzetmesiyle sanık suçsuz kabul edilir (H₀); beraat, suçsuzluğun kanıtlandığı anlamına gelmez, yalnız suçun kanıtlanamadığını gösterir.

:::ornek Örnek 1 — Hipotez kurma
Bir belediye, yeni trafik düzenlemesinden sonra bir kavşaktaki ortalama bekleme süresinin 90 saniyenin altına düştüğünü iddia ediyor. Bu iddiayı sınamak için uygun hipotezler hangisidir?

A) H₀: μ = 90; H₁: μ ≠ 90
B) H₀: μ < 90; H₁: μ ≥ 90
C) H₀: μ ≥ 90; H₁: μ < 90
D) H₀: μ ≤ 90; H₁: μ > 90
E) H₀: μ > 90; H₁: μ = 90
---
Kanıtlanmak istenen iddia "90'ın altına düştü" olduğundan H₁: μ < 90 yazılır; eşitlik içeren tümleyen H₀: μ ≥ 90'dır. Test sol kuyrukludur. B seçeneği eşitliği H₁'e koyarak kuralı bozar; A yön belirten iddiayı iki yönlü sınar. **Doğru cevap: C.**
:::

**Sınav ipucu:** Soru metnindeki "fazla, arttı, üstünde" ifadeleri sağ; "az, düştü, altında" sol; "farklı, değişti" iki yönlü testi gösterir. Eşitlik işareti hiçbir zaman H₁'de yer almaz.

## 2. Hata Türleri, Güç ve p Değeri

### Karar tablosu

| Karar | H₀ gerçekte doğru | H₀ gerçekte yanlış |
|---|---|---|
| H₀ reddedilmez | Doğru karar (1 − α) | II. tip hata (β) |
| H₀ reddedilir | I. tip hata (α) | Doğru karar, güç (1 − β) |

- **α (anlamlılık düzeyi):** I. tip hata olasılığının üst sınırı; araştırmacı tarafından önceden seçilir.
- **β:** II. tip hata olasılığı; gerçek parametre değerine bağlıdır.
- **Güç (1 − β):** Yanlış H₀'ı reddetme olasılığı. Gerçek parametrenin farklı değerleri için gücü veren fonksiyona **güç fonksiyonu**, β'yı verene **işletim karakteristiği (OC) eğrisi** denir.

### Gücü etkileyen etkenler

Diğer koşullar sabitken güç; örneklem büyüklüğü arttıkça, gerçek değer ile μ₀ arasındaki fark (etki büyüklüğü) büyüdükçe, anakütle standart sapması küçüldükçe ve α büyüdükçe artar. Doğru yönde kurulan tek yönlü test, iki yönlü teste göre daha güçlüdür. n sabitken α ile β ters yönde hareket eder.

:::ornek Örnek 2 — Vaka: hata türünü tanıma
Bir kalite kontrol mühendisi H₀: "Parti standartlara uygundur." hipotezini sınıyor ve aslında uygun olan bir partiyi reddediyor. Aşağıdakilerden hangisi bu durumu doğru nitelendirir?

A) II. tip hata; üretici riski
B) II. tip hata; tüketici riski
C) Doğru karar; testin gücü
D) I. tip hata; üretici riski
E) I. tip hata; tüketici riski
---
Doğru olan H₀'ın reddedilmesi I. tip hatadır. Kalite kontrolde iyi partinin reddedilmesi üreticinin zararına olduğundan α'ya **üretici riski**, kötü partinin kabul edilmesine (β) **tüketici riski** denir. **Doğru cevap: D.**
:::

:::ornek Örnek 3 — II. tip hata olasılığı
Standart sapması 8 olan normal bir anakütlede 16 birimlik örneklemle H₀: μ = 50, H₁: μ > 50 sınanıyor. α = 0,05 için ret bölgesi X̄ > 53,29'dur. Gerçek ortalama 54 ise β yaklaşık kaçtır? (Φ(0,355) = 0,6387)

A) 0,0500
B) 0,3613
C) 0,6387
D) 0,9500
E) 0,1807
---
Standart hata 8/√16 = 2. β = P(X̄ ≤ 53,29 ∣ μ = 54) = P(Z ≤ (53,29 − 54)/2) = P(Z ≤ −0,355) = 1 − 0,6387 = 0,3613.

Testin gücü 1 − β = 0,6387'dir (C seçeneği). Gerçek ortalama ret sınırına yakın olduğundan güç düşüktür; örneklem büyütülürse artar. **Doğru cevap: B.**
:::

### p değeri

p değeri, H₀ doğru iken gözlenen kadar ya da daha aşırı bir test istatistiği elde etme olasılığıdır.

- Sağ kuyruk: p = P(Z ≥ z_h); sol kuyruk: p = P(Z ≤ z_h); iki yönlü: p = 2·P(Z ≥ ∣z_h∣).
- **Karar:** p ≤ α ise H₀ reddedilir.
- p değeri ne kadar küçükse H₀ aleyhine kanıt o kadar güçlüdür; ancak p, etkinin **büyüklüğünü** göstermez. Çok büyük örneklemlerde pratikte önemsiz farklar da istatistiksel olarak anlamlı çıkabilir.

:::dikkat Sık yapılan hata: p değerini H₀'ın olasılığı sanmak
"p = 0,03 ise H₀'ın doğru olma olasılığı %3'tür" yorumu yanlıştır. p değeri H₀ doğru **varsayılarak** hesaplanır; H₀'ın kendisine olasılık atamaz. Ayrıca "p = 0,20 ise H₀ doğrudur" demek de yanlıştır; yalnızca reddetmek için yeterli kanıt yoktur. Bir başka tuzak: p değeri ile α'yı karıştırmak; α veriden önce seçilir, p veriden hesaplanır.
:::

**Sınav ipucu:** Hata türü sorularında önce "gerçek durum" sütununu (H₀ doğru mu, yanlış mı), sonra "karar" satırını (ret var mı) belirleyin; dört gözeli tabloyu zihninizde doldurmak tüm vaka sorularını çözer.

## 3. Tek Örneklem Testleri

### Ortalama için Z ve t testleri

- σ biliniyor (ya da n ≥ 30): Z = (X̄ − μ₀)/(σ/√n)
- σ bilinmiyor, anakütle normal: t = (X̄ − μ₀)/(S/√n), sd = n − 1

:::ornek Örnek 4 — Sol kuyruklu Z testi ve p değeri
Bir kargo firması ortalama teslim süresinin en az 30 saat olduğu yönündeki şikâyeti çürütmek istiyor. σ = 6 saat bilinmektedir. 36 gönderide ortalama 28,5 saat bulunmuştur. H₀: μ ≥ 30, H₁: μ < 30 için α = 0,05 düzeyinde karar ve p değeri nedir? (Φ(1,5) = 0,9332; z(0,05) = 1,645)

A) z = −1,5; p = 0,0668; H₀ reddedilemez
B) z = −1,5; p = 0,1336; H₀ reddedilemez
C) z = −0,25; p = 0,4013; H₀ reddedilemez
D) z = −1,5; p = 0,0668; H₀ reddedilir
E) z = −9; p ≈ 0; H₀ reddedilir
---
Standart hata 6/√36 = 1. z = (28,5 − 30)/1 = −1,5. Sol kuyruk p değeri P(Z ≤ −1,5) = 1 − 0,9332 = 0,0668.

p = 0,0668 > 0,05 olduğundan (ya da −1,5 > −1,645) H₀ reddedilemez. B seçeneği tek yönlü testte p'yi ikiyle çarpar; C standart hata yerine σ kullanır. **Doğru cevap: A.**
:::

:::ornek Örnek 5 — İki yönlü t testi
Normal dağılımlı bir anakütleden alınan 25 gözlemin ortalaması 98, standart sapması 5'tir. H₀: μ = 100, H₁: μ ≠ 100 için α = 0,05 düzeyinde karar nedir? (t(0,025; 24) = 2,064; t(0,05; 24) = 1,711)

A) t = −2; ∣t∣ > 1,711 olduğundan H₀ reddedilir.
B) t = −0,4; H₀ reddedilemez.
C) t = −2; ∣t∣ < 2,064 olduğundan H₀ reddedilemez.
D) t = −10; H₀ reddedilir.
E) z = −2 < −1,96 olduğundan H₀ reddedilir.
---
Standart hata 5/√25 = 1; t = (98 − 100)/1 = −2, sd = 24. İki yönlü testte kritik değer ±2,064'tür; ∣−2∣ < 2,064 olduğundan H₀ reddedilemez.

A seçeneği tek yönlü kritik değeri, E seçeneği z kritik değerini kullanır; σ bilinmediğinden t kullanılmalıdır ve iki karar farklı çıkar. Bu örnek, t ile z arasındaki farkın karar değiştirebileceğini gösterir. **Doğru cevap: C.**
:::

### Oran testi

Z = (p̂ − p₀)/√[p₀(1 − p₀)/n]. Standart hata H₀ altındaki **p₀** ile hesaplanır, çünkü test H₀ doğru varsayılarak yürütülür. np₀ ≥ 5 ve n(1 − p₀) ≥ 5 koşulu aranır.

:::ornek Örnek 6 — Oran testi
Bir üretici kusurlu oranının %8'in altına indiğini iddia ediyor. 600 üründen 36'sı kusurlu çıkmıştır. α = 0,05 düzeyinde iddia için ne söylenebilir? (z(0,05) = 1,645)

A) z ≈ −1,81; iddia desteklenir.
B) z ≈ −1,81; iddia desteklenmez.
C) z ≈ −2,06; iddia desteklenmez.
D) z ≈ −0,02; iddia desteklenmez.
E) z ≈ 1,81; iddia desteklenir.
---
H₀: p ≥ 0,08, H₁: p < 0,08. p̂ = 36/600 = 0,06. Standart hata √(0,08·0,92/600) ≈ 0,01108. z = (0,06 − 0,08)/0,01108 ≈ −1,81.

−1,81 < −1,645 olduğundan H₀ reddedilir ve iddia desteklenir. C seçeneği standart hatayı p̂ ile hesaplar (√(0,06·0,94/600) ≈ 0,0097 → z ≈ −2,06); testte p₀ kullanılır. **Doğru cevap: A.**
:::

### Varyans testi

χ² = (n − 1)S²/σ₀², sd = n − 1. Sağ kuyruklu testte χ²(α), sol kuyruklu testte χ²(1 − α) kritik değeri kullanılır; iki yönlü testte her iki uç kontrol edilir.

**Sınav ipucu:** Tek örneklem sorularında üç soruyu sırayla sorun: Parametre ne (μ, p, σ²)? σ biliniyor mu? H₁'in yönü ne? Bu üç cevap testi, dağılımı ve kritik değeri tek seferde belirler.

## 4. İki Örneklem Testleri

### Bağımsız iki ortalama

| Durum | Test istatistiği | sd |
|---|---|---|
| σ₁², σ₂² biliniyor | Z = (X̄₁ − X̄₂)/√(σ₁²/n₁ + σ₂²/n₂) | — |
| Varyanslar bilinmiyor, eşit | t = (X̄₁ − X̄₂)/[Sp√(1/n₁ + 1/n₂)] | n₁ + n₂ − 2 |
| Varyanslar bilinmiyor, eşit değil | Welch t = (X̄₁ − X̄₂)/√(S₁²/n₁ + S₂²/n₂) | Satterthwaite yaklaşık sd |

Havuzlanmış varyans: Sp² = [(n₁ − 1)S₁² + (n₂ − 1)S₂²]/(n₁ + n₂ − 2).

:::ornek Örnek 7 — Havuzlanmış t testi
İki farklı gübre uygulanan tarlalardan alınan verim örneklemleri: A gübresi n₁ = 8, X̄₁ = 15, S₁² = 4; B gübresi n₂ = 12, X̄₂ = 13, S₂² = 6. Varyanslar eşit kabul ediliyor. α = 0,05 düzeyinde iki yönlü testin sonucu nedir? (t(0,025; 18) = 2,101)

A) t ≈ 1,92; ortalamalar farklıdır.
B) t ≈ 0,84; ortalamalar farklı değildir.
C) t ≈ 2,92; ortalamalar farklıdır.
D) t ≈ 1,92; ortalamaların farklı olduğu söylenemez.
E) t ≈ 0,38; ortalamaların farklı olduğu söylenemez.
---
Sp² = (7·4 + 11·6)/18 = 94/18 ≈ 5,22. Standart hata √[5,22·(1/8 + 1/12)] = √(5,22·0,2083) ≈ 1,043. t = 2/1,043 ≈ 1,92.

∣1,92∣ < 2,101 olduğundan H₀ reddedilemez; %5 düzeyinde ortalamaların farklı olduğu söylenemez. **Doğru cevap: D.**
:::

### Eşleştirilmiş t testi

Aynı birimlerden iki ölçüm (önce-sonra) ya da eşleştirilmiş çiftler varsa gözlemler bağımsız değildir. Farklar dᵢ = X₁ᵢ − X₂ᵢ hesaplanır ve tek örneklem t testi uygulanır:

t = d̄/(S_d/√n), sd = n − 1 (n: çift sayısı)

Eşleştirme, bireyler arası değişkenliği ayıkladığı için uygun durumlarda bağımsız teste göre daha güçlüdür.

:::ornek Örnek 8 — Eşleştirilmiş test
Altı çalışana uygulanan ergonomi eğitiminden önce ve sonra günlük hata sayılarının farkları (önce − sonra) 2, −1, 3, 4, 0, 4'tür. Farkların standart sapması yaklaşık 2,10'dur. α = 0,05 düzeyinde iki yönlü testte eğitimin etkili olduğu söylenebilir mi? (t(0,025; 5) = 2,571)

A) t ≈ 2,34; etkili olduğu söylenemez.
B) t ≈ 0,95; etkili olduğu söylenemez.
C) t ≈ 2,34; etkilidir.
D) t ≈ 5,71; etkilidir.
E) t ≈ 2,34; etkilidir, çünkü sd = 10 kullanılır.
---
d̄ = 12/6 = 2. Standart hata 2,10/√6 ≈ 0,857. t = 2/0,857 ≈ 2,34; sd = 5.

2,34 < 2,571 olduğundan H₀: μ_d = 0 reddedilemez. E seçeneği veriyi bağımsız iki örneklem gibi ele alır (sd = 10); bu tasarım için yanlıştır. Tek yönlü (eğitim hatayı azaltır) test kurulsaydı t(0,05; 5) = 2,015 ile H₀ reddedilirdi; yön seçimi veriden önce yapılmalıdır. **Doğru cevap: A.**
:::

### İki oran ve iki varyans

**İki oran:** Z = (p̂₁ − p̂₂)/√[p̄(1 − p̄)(1/n₁ + 1/n₂)], p̄ = (x₁ + x₂)/(n₁ + n₂). H₀: p₁ = p₂ altında ortak oran kullanılır.

**İki varyans (F testi):** F = S₁²/S₂², sd (n₁ − 1, n₂ − 1). Genellikle büyük varyans paya yazılır; iki yönlü testte α/2 kuyruğuna ait kritik değer kullanılır. F testi normallik varsayımına çok duyarlıdır; varyans homojenliği için Levene testi daha sağlamdır.

:::ornek Örnek 9 — İki yönlü F testi
İki ölçüm cihazının hassasiyeti karşılaştırılıyor. Birinci cihazla 10 ölçümde S₁² = 18, ikinci cihazla 15 ölçümde S₂² = 6 bulunmuştur. H₀: σ₁² = σ₂², H₁: σ₁² ≠ σ₂² için α = 0,05 düzeyinde karar nedir? (F(0,025; 9, 14) = 3,21; F(0,05; 9, 14) = 2,65)

A) F = 3 > 2,65 olduğundan H₀ reddedilir.
B) F = 3 < 3,21 olduğundan H₀ reddedilemez.
C) F = 0,33 olduğundan H₀ reddedilir.
D) F = 12 olduğundan H₀ reddedilir.
E) F = 3 > 1,96 olduğundan H₀ reddedilir.
---
F = 18/6 = 3; sd (9, 14). İki yönlü testte üst kuyruğa α/2 = 0,025 düşer; kritik değer 3,21. 3 < 3,21 olduğundan H₀ reddedilemez.

A seçeneği tek yönlü kritik değeri kullanır ve kararı değiştirir. D farkı (18 − 6) F sanmaktır. **Doğru cevap: B.**
:::

:::dikkat Sık yapılan hata: bağımlı örneklemi bağımsız gibi çözmek
"Aynı öğrenciler", "önce ve sonra", "ikizler", "aynı arabaların sol ve sağ lastikleri" gibi ifadeler eşleştirilmiş tasarımı gösterir. Bu verileri bağımsız iki örneklem t testiyle çözmek hem serbestlik derecesini (n − 1 yerine 2n − 2) hem standart hatayı yanlış verir ve çoğu zaman gerçek bir farkı gizler.
:::

**Sınav ipucu:** İki örneklem sorusunda önce "aynı birimler mi?" sorusunu sorun. Bağımsızsa "varyanslar biliniyor mu, eşit mi?" sorusuyla Z, havuzlanmış t ya da Welch arasında seçim yapın.

## 5. Ki-Kare Testleri

K. Pearson'ın 1900'de geliştirdiği ki-kare testleri, gözlenen frekansları (G) H₀ altında beklenen frekanslarla (B) karşılaştırır:

χ² = Σ(G − B)²/B

Testler her zaman **sağ kuyrukludur**: gözlenen ile beklenen arasındaki uyumsuzluk büyüdükçe χ² artar.

### Uyum iyiliği testi

Bir değişkenin dağılımının belirli bir teorik dağılıma (eşit olasılıklı, Poisson, normal, belirli oranlar) uyup uymadığını sınar. Beklenen frekans Bᵢ = n·pᵢ; serbestlik derecesi k − 1 − m (m: veriden tahmin edilen parametre sayısı).

:::ornek Örnek 10 — Uyum iyiliği
Bir şirket pazar payının A, B ve C markaları arasında %50, %30 ve %20 olduğunu belirtiyor. Rastgele 200 tüketiciden 90'ı A, 70'i B, 40'ı C markasını tercih etmiştir. α = 0,05 düzeyinde karar nedir? (χ²(0,05; 2) = 5,991; χ²(0,05; 3) = 7,815)

A) χ² ≈ 2,67 < 5,991; belirtilen paylar reddedilemez.
B) χ² ≈ 2,67 > 0,103; belirtilen paylar reddedilir.
C) χ² = 200; paylar reddedilir.
D) χ² ≈ 2,67 < 7,815; sd = 3 olduğundan paylar reddedilemez.
E) χ² ≈ 13,3; paylar reddedilir.
---
Beklenen frekanslar 100, 60 ve 40'tır. χ² = (90 − 100)²/100 + (70 − 60)²/60 + 0 = 1 + 1,667 ≈ 2,67. sd = 3 − 1 = 2, kritik değer 5,991.

2,67 < 5,991 olduğundan H₀ reddedilemez. D seçeneği kararı doğru bulsa da serbestlik derecesini yanlış alır. **Doğru cevap: A.**
:::

### Bağımsızlık testi

r × c çapraz tabloda iki nitel değişkenin bağımsızlığını sınar. Beklenen frekans Bᵢⱼ = (i. satır toplamı × j. sütun toplamı)/n; serbestlik derecesi (r − 1)(c − 1). Aynı hesap, birden çok anakütlenin bir nitel değişken bakımından benzer dağıldığını sınayan **homojenlik testinde** de kullanılır. 2 × 2 tablolarda küçük frekanslarda Yates süreklilik düzeltmesi (∣G − B∣ − 0,5)²/B ya da Fisher'ın kesin testi önerilir. İlişkinin gücü için Cramér'in V katsayısı ya da phi katsayısı hesaplanır.

:::ornek Örnek 11 — 2 × 3 bağımsızlık testi
200 kişilik bir ankette cinsiyet ile tercih edilen haber kaynağı incelenmiştir.

| | Televizyon | Gazete | İnternet |
|---|---|---|---|
| Kadın | 40 | 30 | 30 |
| Erkek | 20 | 30 | 50 |

α = 0,05 düzeyinde karar nedir? (χ²(0,05; 2) = 5,991)

A) χ² ≈ 5,83; değişkenler bağımsızdır.
B) χ² ≈ 11,67; değişkenlerin bağımsız olduğu reddedilir.
C) χ² ≈ 11,67; sd = 5 olduğundan bağımsızlık reddedilemez.
D) χ² ≈ 2,92; değişkenler bağımsızdır.
E) χ² = 0; değişkenler bağımsızdır.
---
Satır toplamları 100 ve 100; sütun toplamları 60, 60, 80. Beklenen frekanslar her satırda 30, 30, 40'tır.

χ² = 2 × [(40 − 30)²/30 + 0 + (30 − 40)²/40] = 2 × (3,333 + 2,5) ≈ 11,67. sd = (2 − 1)(3 − 1) = 2. 11,67 > 5,991 olduğundan bağımsızlık reddedilir; haber kaynağı tercihi cinsiyetle ilişkilidir. A seçeneği yalnız bir satırı hesaplar. **Doğru cevap: B.**
:::

:::dikkat Sık yapılan hata: serbestlik derecelerini karıştırmak
Uyum iyiliğinde sd = k − 1 − m, bağımsızlıkta sd = (r − 1)(c − 1), varyans testinde sd = n − 1'dir. Bağımsızlık testinde gözelerin sayısından 1 çıkarmak (rc − 1) ya da satır-sütun eksiklerini toplamak [(r − 1) + (c − 1)] sık yapılan hatalardır. Uyum testinde veriden tahmin edilen her parametre bir serbestlik derecesi daha düşürür.
:::

**Sınav ipucu:** Ki-kare tablosu sorularında önce marjinal toplamları yazın; beklenen frekansların toplamının da gözlenen toplamla aynı olduğunu kontrol edin. Simetrik tablolarda tek satırı hesaplayıp ikiyle çarpmak zaman kazandırır.

## 6. Tek Yönlü Varyans Analizi (ANOVA)

### Amaç ve model

R. A. Fisher'ın geliştirdiği varyans analizi, k ≥ 3 grup ortalamasının eşitliğini tek testte sınar: H₀: μ₁ = μ₂ = … = μₖ; H₁: en az bir ortalama farklıdır. Birden çok t testi yapmak, toplam I. tip hata olasılığını şişirdiği için tercih edilmez. Model: Xᵢⱼ = μ + τᵢ + εᵢⱼ, εᵢⱼ ~ N(0, σ²).

**Varsayımlar:** (1) her grupta normallik, (2) varyans homojenliği (Levene, Bartlett), (3) gözlemlerin bağımsızlığı. Grup büyüklüklerinin eşitliği zorunlu değildir.

### Kareler toplamları

- KTT (genel) = ΣΣ(Xᵢⱼ − X̄)²
- KTA (gruplar arası) = Σnᵢ(X̄ᵢ − X̄)²
- KTİ (gruplar içi, hata) = ΣΣ(Xᵢⱼ − X̄ᵢ)² = Σ(nᵢ − 1)Sᵢ²
- KTT = KTA + KTİ

### ANOVA tablosu

| Kaynak | KT | sd | KO | F |
|---|---|---|---|---|
| Gruplar arası | KTA | k − 1 | KOA = KTA/(k − 1) | KOA/KOİ |
| Gruplar içi | KTİ | N − k | KOİ = KTİ/(N − k) | |
| Genel | KTT | N − 1 | | |

F, (k − 1, N − k) serbestlik dereceli F dağılımına uyar ve test sağ kuyrukludur. KOİ, ortak varyans σ²'nin yansız tahminidir.

:::ornek Örnek 12 — Eksik ANOVA tablosunu tamamlama
Her birinde 6 gözlem bulunan üç grupla yapılan ANOVA'da genel kareler toplamı 120, gruplar arası kareler toplamı 48'dir. F istatistiği ve α = 0,05 düzeyinde karar nedir? (F(0,05; 2, 15) = 3,68)

A) F = 0,67; H₀ reddedilemez.
B) F ≈ 5,67; H₀ reddedilir.
C) F = 24; H₀ reddedilir.
D) F = 5; H₀ reddedilir.
E) F = 5; H₀ reddedilemez.
---
N = 18, k = 3. KTİ = 120 − 48 = 72. sd: 2 ve 15. KOA = 48/2 = 24; KOİ = 72/15 = 4,8. F = 24/4,8 = 5.

5 > 3,68 olduğundan H₀ reddedilir. A seçeneği kareler toplamlarını doğrudan oranlar (48/72); B, KOİ'yi N − k yerine N − 1 = 17'ye bölmekten doğar (72/17 ≈ 4,24; 24/4,24 ≈ 5,67); C yalnızca KOA'dır. **Doğru cevap: D.**
:::

:::ornek Örnek 13 — Ortalamalar ve varyanslardan ANOVA
Dörder gözlemli üç grubun ortalamaları 6, 8, 10 ve varyansları 2, 3, 4'tür. F istatistiği ve α = 0,05 düzeyinde karar nedir? (F(0,05; 2, 9) = 4,26)

A) F ≈ 5,33; H₀ reddedilir.
B) F ≈ 1,33; H₀ reddedilemez.
C) F ≈ 5,33; H₀ reddedilemez.
D) F = 16; H₀ reddedilir.
E) F ≈ 2,67; H₀ reddedilemez.
---
Genel ortalama 8. KTA = 4·[(6 − 8)² + 0 + (10 − 8)²] = 32; KOA = 32/2 = 16.

KTİ = Σ(nᵢ − 1)Sᵢ² = 3·(2 + 3 + 4) = 27; KOİ = 27/9 = 3. F = 16/3 ≈ 5,33 > 4,26; H₀ reddedilir.

B seçeneği grup büyüklüğüyle çarpmayı unutur (8/2 = 4; 4/3 ≈ 1,33). D yalnızca KOA'dır. **Doğru cevap: A.**
:::

### F anlamlıysa: çoklu karşılaştırmalar ve etki büyüklüğü

F testi yalnızca "en az bir ortalama farklıdır" der. Hangi çiftlerin farklı olduğunu **Tukey HSD**, **Scheffé**, **Bonferroni** ya da **Fisher LSD** gibi çoklu karşılaştırma (post hoc) testleri belirler. Etki büyüklüğü η² = KTA/KTT, toplam değişkenliğin gruplarca açıklanan oranıdır. İki grup varsa ANOVA ile havuzlanmış t testi eşdeğerdir: F = t². Varsayımlar ağır biçimde ihlal edilirse parametrik olmayan **Kruskal-Wallis** testi kullanılır.

:::ornek Örnek 14 — Öncüllü ANOVA kavram sorusu
Tek yönlü ANOVA ile ilgili aşağıdaki ifadelerden hangileri doğrudur?
I. Gruplar içi kareler ortalaması, ortak varyansın yansız tahminidir.
II. F anlamlı çıkarsa tüm grup ortalamalarının birbirinden farklı olduğu sonucuna varılır.
III. İki grup için ANOVA'nın F değeri havuzlanmış t istatistiğinin karesine eşittir.

A) Yalnız I
B) Yalnız II
C) I ve III
D) II ve III
E) I, II ve III
---
I doğrudur: KOİ, H₀ doğru olsun ya da olmasın σ²'nin yansız tahminidir. II yanlıştır: anlamlı F yalnızca en az bir ortalamanın farklı olduğunu gösterir; hangi çiftlerin farklı olduğu post hoc testlerle belirlenir. III doğrudur: F(1, ν) = t²(ν). **Doğru cevap: C.**
:::

**Sınav ipucu:** ANOVA tablosu sorularında önce serbestlik derecelerini (k − 1, N − k, N − 1) yazın; sonra eksik KT'yi KTT = KTA + KTİ ile bulun. Kareler ortalamasını hesaplamadan F'yi KT'lerden oranlamak en yaygın çeldiricidir.

## 7. Test Seçimi: Toplu Bakış

| Amaç | Test | Dağılım / sd |
|---|---|---|
| μ, σ biliniyor | Z | N(0, 1) |
| μ, σ bilinmiyor | t | n − 1 |
| p | Z | N(0, 1), standart hata p₀ ile |
| σ² | χ² | n − 1 |
| μ₁ − μ₂, bağımsız, eşit varyans | Havuzlanmış t | n₁ + n₂ − 2 |
| μ₁ − μ₂, eşit olmayan varyans | Welch t | Satterthwaite |
| Önce-sonra | Eşleştirilmiş t | n − 1 |
| p₁ − p₂ | Z | Havuzlanmış p̄ |
| σ₁²/σ₂² | F | (n₁ − 1, n₂ − 1) |
| Dağılıma uyum | χ² uyum | k − 1 − m |
| İki nitel değişken | χ² bağımsızlık | (r − 1)(c − 1) |
| k ≥ 3 ortalama | ANOVA F | (k − 1, N − k) |

:::ornek Örnek 15 — Test seçimi eşleştirmesi
Aşağıdaki araştırma soruları ile uygun testlerin eşleştirmelerinden hangisi yanlıştır?

A) Üç bölgedeki ortalama hane gelirleri farklı mı? — Tek yönlü ANOVA
B) Eğitim düzeyi ile oy tercihi ilişkili mi? — Ki-kare bağımsızlık testi
C) Aynı hastalarda ilaç öncesi ve sonrası kolesterol değişti mi? — Eşleştirilmiş t testi
D) İki makinenin ürettiği parçaların çap değişkenliği aynı mı? — F testi
E) Bir zarın hilesiz olup olmadığı — Havuzlanmış t testi
---
Zarın hilesizliği, gözlenen yüz frekanslarının eşit olasılıklı (1/6) dağılıma uyup uymadığını sorar; uygun test ki-kare uyum iyiliği testidir. Havuzlanmış t testi iki bağımsız ortalamayı karşılaştırır. Diğer eşleştirmeler doğrudur. **Doğru cevap: E.**
:::

**Sınav ipucu:** "Ortalama" kelimesi Z/t/ANOVA'ya, "oran" kelimesi Z'ye, "değişkenlik, tutarlılık, hassasiyet" kelimeleri χ² ya da F'ye, "ilişki" ve "dağılım" kelimeleri nitel verilerde ki-kareye işaret eder.

## 8. Özet Tablo

| Kavram | Kural | Sık tuzak |
|---|---|---|
| I. tip hata | Doğru H₀ reddi, α | II. tip ile karıştırmak |
| Güç | 1 − β | 1 − α sanmak |
| p değeri | p ≤ α → ret | H₀'ın olasılığı sanmak |
| İki yönlü p | 2 × tek kuyruk | Tek yönlüde de ikiye katlamak |
| Oran testi | Standart hata p₀ ile | p̂ kullanmak |
| Havuzlanmış t | sd n₁ + n₂ − 2 | Eşleştirilmiş veride kullanmak |
| Eşleştirilmiş t | sd n − 1 (çift) | 2n − 2 almak |
| χ² bağımsızlık | (r − 1)(c − 1) | rc − 1 almak |
| χ² uyum | k − 1 − m | m'yi düşmemek |
| F testi | Büyük varyans paya yazılır | İki yönlüde α/2 unutmak |
| ANOVA | F = KOA/KOİ | KT'leri oranlamak |
| Güven aralığı ikiliği | μ₀ aralık dışında → ret | Tek yönlü testle karıştırmak |

:::akilda Akılda kalsın
İddia H₁'e, eşitlik H₀'a yazılır. **α = doğru H₀'ı reddetme**, **β = yanlış H₀'ı reddetmeme**, **güç = 1 − β**. p ≤ α ise ret. σ bilinmiyorsa t, oran için Z (standart hata p₀ ile), varyans için χ², iki varyans için F, önce-sonra için eşleştirilmiş t, üç ve daha çok ortalama için ANOVA, nitel değişken ilişkisi için ki-kare. ANOVA'da KTT = KTA + KTİ, sd'ler k − 1 ve N − k, F = KOA/KOİ.
:::

**Sınav ipucu:** Özet tablonun "sık tuzak" sütunundaki her satır, bir çeldirici şıkkın nasıl üretildiğini anlatır; çözdüğünüz soruların yanlış şıklarını bu sütunla eşleştirmek çok verimli bir tekrar yöntemidir.

## 9. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### En sık karşılaşılan soru tipleri

1. **Hata türü vakaları:** İlaç, mahkeme, kalite kontrol senaryolarında I. ve II. tip hatayı tanıma; üretici ve tüketici riski.
2. **Güç ve β hesabı:** Ret bölgesi verilip gerçek μ altında olasılık hesaplama; gücü artıran etkenler (öncüllü).
3. **p değeri:** Z değerinden p hesaplama; t tablosundan p aralığı belirleme; farklı α düzeylerinde karar.
4. **Tek ve iki örneklem testleri:** Z, t, oran, havuzlanmış t, eşleştirilmiş t; doğru kritik değer ve karar.
5. **Ki-kare:** Beklenen frekans, serbestlik derecesi, χ² hesabı ve karar.
6. **ANOVA tablosu:** Eksik hücreleri tamamlama; F, η²; varsayımlar ve post hoc testler.
7. **Test seçimi:** Araştırma senaryosu ile test eşleştirmesi.

### Zaman kazandıran stratejiler

- **Kritik değer tablosunu soru içinden okuyun:** Soruda iki farklı kritik değer verildiyse biri bilinçli bir tuzaktır (tek/iki yönlü, sd = n ya da n − 1). Hangi değerin gerektiğini hesaplamadan önce belirleyin.
- **Karar cümlesini kalıplaştırın:** ∣hesaplanan∣ > kritik → ret; p ≤ α → ret.
- **Simetriyi kullanın:** Ki-karede eşit marjinallerde beklenen frekanslar aynıdır; ANOVA'da eşit grup büyüklüklerinde KTA = n·Σ(X̄ᵢ − X̄)².
- **Güven aralığıyla sağlama:** İki yönlü test sonucunu, aynı verinin güven aralığı μ₀'ı içeriyor mu diye kontrol edin.

### Çalışma önerisi

- Test seçimi tablosunu (Bölüm 7) ezbere yazabilecek düzeye getirin.
- Her test türü için en az iki işlem sorusu çözün; serbestlik derecesini her soruda ayrıca not edin.
- Ardından regresyon ve korelasyon konusuna geçin: regresyon katsayılarının t testi ve modelin F testi, bu konudaki t ve ANOVA mantığının doğrudan uygulamasıdır.

**Sınav ipucu:** KPSS A İstatistik testinde 40 soru için 60 dakika vardır; hipotez testi işlem sorularında hesaplamadan önce testi ve kritik değeri belirlemek, işlem sonrasında yanlış tabloya bakma kaynaklı hataları önler.

:::dayanak Kaynak ve dayanak
Bu anlatım, KPSS A Grubu İstatistik alan testinin hipotez testleri ve varyans analizi kapsamı esas alınarak lisans düzeyi istatistik literatüründeki yerleşik bilgiyle özgün olarak hazırlanmıştır: J. Neyman ve E. S. Pearson, "On the Problem of the Most Efficient Tests of Statistical Hypotheses" (1933); R. A. Fisher, *Statistical Methods for Research Workers* (1925) ve *The Design of Experiments* (1935); K. Pearson (1900) ki-kare testi; Student (W. S. Gosset, 1908) t dağılımı; B. L. Welch (1947) ve F. E. Satterthwaite (1946); F. Yates (1934) süreklilik düzeltmesi; J. W. Tukey (1949) ve H. Scheffé (1953) çoklu karşılaştırmalar; D. C. Montgomery ve G. C. Runger, *Applied Statistics and Probability for Engineers*; P. Newbold, W. L. Carlson ve B. Thorne, *Statistics for Business and Economics*. ÖSYM alan testlerinin alt konu dağılımını ayrıntılı ilan etmediğinden (osym.gov.tr bu çalışma sırasında erişilemedi) kapsam, geçmiş sınavlarda sorulan konu alanları ve ikincil kaynaklardan hareketle belirlenmiştir. Tüm örnekler özgündür; sayısal sonuçlar Python (SciPy) ile hesaplanarak doğrulanmış, kritik tablo değerleri soru içinde verilmiştir.
:::
