:::bilgi Bu konuda neler öğreneceksiniz?
- İstatistiğin temel kavramları: anakütle, örneklem, parametre, istatistik, değişken
- Veri türleri: nitel ve nicel, kesikli ve sürekli değişkenler
- Stevens'ın ölçek düzeyleri: sınıflama, sıralama, aralık, oran ve her ölçekte kullanılabilen istatistikler
- Frekans dağılımlarının kurulması: sınıf sayısı, sınıf genişliği, göreli ve birikimli frekans, grafikler
- Merkezî eğilim ölçüleri: aritmetik, ağırlıklı, geometrik, harmonik ortalama, medyan, mod
- Dağılım ölçüleri: değişim aralığı, çeyrekler, ortalama mutlak sapma, varyans, standart sapma, değişim katsayısı
- Doğrusal dönüşümler, standart puan (z), Chebyshev eşitsizliği
- Çarpıklık ve basıklık: Pearson ve moment katsayıları, kutu grafiği ve aykırı değer
:::

Tanımlayıcı istatistik, bir veri kümesini özetleyen sayısal ve grafiksel yöntemlerin bütünüdür. KPSS A Grubu İstatistik testinde bu konu hem doğrudan (ölçek türü, ortalama, varyans, çarpıklık hesabı) hem de dolaylı olarak (örnekleme, tahmin ve hipotez testi sorularında ortalama ve standart sapma hesabı) karşınıza çıkar. Bu nedenle formülleri ezberlemekten çok, hangi ölçünün hangi durumda kullanıldığını ve verideki bir değişikliğin ölçüleri nasıl etkilediğini kavramak gerekir. Anlatımdaki tüm sayısal örnekler özgündür ve hesaplamaları betikle doğrulanmıştır.

## 1. Temel Kavramlar ve Veri Türleri

### Anakütle, örneklem, parametre ve istatistik

**Anakütle (kitle, evren)**, incelenen özelliğe sahip birimlerin tümüdür. **Örneklem**, anakütleden seçilen ve onu temsil etmesi beklenen alt kümedir. Anakütleyi betimleyen sayısal değerlere **parametre** (μ, σ², p), örneklemden hesaplanan değerlere **istatistik** (x̄, s², p̂) denir. Parametre sabittir ama genellikle bilinmez; istatistik ise örneklemden örnekleme değişen bir rastlantı değişkenidir.

İstatistik bilimi iki ana kola ayrılır:
- **Tanımlayıcı (betimsel) istatistik:** Veriyi düzenler, tablo ve grafikle sunar, ortalama ve yayılım gibi özet ölçüler hesaplar.
- **Çıkarımsal istatistik:** Örneklemden hareketle anakütle hakkında tahmin yapar ve hipotez sınar; olasılık kuramına dayanır.

### Değişken türleri

| Ayrım | Tür | Örnek |
|---|---|---|
| Nitel (kategorik) | Sayısal olmayan kategoriler | Cinsiyet, meslek, kan grubu |
| Nicel kesikli | Sayılabilir değerler | Çocuk sayısı, günlük kaza sayısı |
| Nicel sürekli | Ölçülen, ara değer alabilen | Boy, ağırlık, süre, gelir |

Sürekli bir değişken kayıtta tam sayıya yuvarlanmış olabilir (yaş "34" diye yazılır); bu, değişkenin doğasını değiştirmez. Benzer biçimde nitel bir değişken sayılarla kodlanabilir (kadın = 1, erkek = 2); kodlama onu nicel yapmaz.

**Sınav ipucu:** "Kesikli mi sürekli mi?" sorusunda "sayılıyor mu, ölçülüyor mu?" diye sorun; sayılan değişken kesikli, ölçülen değişken süreklidir.

## 2. Ölçek Düzeyleri

S. S. Stevens'ın 1946'da önerdiği sınıflama, istatistik yöntem seçiminin temelidir. Ölçekler alttan üste doğru sıralanır ve her üst ölçek, alttakilerin tüm özelliklerini taşır.

| Ölçek | Özellik | Örnek | Anlamlı istatistik |
|---|---|---|---|
| Sınıflama (nominal) | Yalnızca ayırt etme (=, ≠) | Kan grubu, plaka, doğum yeri | Mod, frekans |
| Sıralama (ordinal) | Sıra (<, >) | Rütbe, eğitim düzeyi, memnuniyet | + Medyan, çeyrekler, sıra korelasyonu |
| Aralık | Eşit birimler, keyfî sıfır | Celsius, takvim yılı, IQ | + Aritmetik ortalama, standart sapma |
| Oran | Gerçek (mutlak) sıfır | Gelir, ağırlık, süre, Kelvin | + Geometrik ve harmonik ortalama, DK |

Aralık ölçeğinde farklar anlamlıdır ama oranlar anlamsızdır: 30 °C, 15 °C'nin "iki katı sıcak" değildir, çünkü 0 °C sıcaklığın yokluğu anlamına gelmez. Oran ölçeğinde ise 0 gerçekten "hiç yok" demektir: 0 TL gelir gelirin yokluğudur; 20.000 TL, 10.000 TL'nin iki katıdır. Değişim katsayısı da bir oran olduğundan anlamlı olması için oran ölçeği gerekir.

:::ornek Örnek 1 — Ölçek eşleştirme
Aşağıdaki değişkenler sırasıyla hangi ölçek düzeyindedir?
I. Bir öğrencinin zekâ testi (IQ) puanı
II. Bir çalışanın aylık brüt maaşı
III. Bir müşterinin hizmetten memnuniyet düzeyi (hiç memnun değil, ..., çok memnun)

A) Aralık – Oran – Sıralama
B) Oran – Oran – Sınıflama
C) Sıralama – Aralık – Sıralama
D) Aralık – Aralık – Sınıflama
E) Oran – Aralık – Sıralama
---
IQ puanlarında eşit aralıklar varsayılır ama 0 puan "zekânın yokluğu" değildir: **aralık**. Maaşta gerçek sıfır vardır ve oranlar anlamlıdır: **oran**. Memnuniyet düzeyi doğal bir sıra izler ancak kategoriler arası uzaklıklar eşit değildir: **sıralama**. Yanıt **A**. E seçeneği IQ ile maaşın yerini değiştirmiştir; IQ'da "iki kat zeki" yorumu yapılamaz.
:::

:::dikkat Sayı olması nicel olmak demek değildir
Okul numarası, T.C. kimlik numarası, forma numarası ve posta kodu sayıyla yazılır ama yalnızca etiket işlevi görür; ölçek düzeyleri **sınıflamadır**. Bu değişkenlerin ortalamasını almak anlamsızdır. Likert tipi maddeler (1–5) ise kesin olarak sıralama ölçeğidir; uygulamada aralık ölçeği gibi işlem görmesi tartışmalı bir varsayımdır.
:::

**Sınav ipucu:** Ölçek sorularında önce "gerçek sıfır var mı?" sorusunu sorun. Varsa oran; yoksa "birimler eşit mi?" diye bakın: eşitse aralık, sadece sıra varsa sıralama, sıra da yoksa sınıflama.

## 3. Frekans Dağılımları ve Grafikler

Ham veri, frekans tablosu hâline getirildiğinde yorumlanabilir olur. Gruplanmış frekans tablosu kurmanın adımları:

1. Değişim aralığını bulun: R = en büyük − en küçük.
2. Sınıf sayısını belirleyin. **Sturges kuralı:** k = 1 + 3,322·log n (log on tabanında). Alternatif olarak k ≈ √n kullanılabilir.
3. Sınıf genişliği h ≈ R/k; kolay okunur bir sayıya yukarı yuvarlanır.
4. Sınıf sınırlarını belirleyin; her gözlem yalnızca bir sınıfa girmelidir.
5. Frekansları sayın; göreli frekans (f/n) ve birikimli frekans sütunlarını ekleyin.

**Sınıf orta noktası** (alt sınır + üst sınır)/2'dir; gruplanmış veride her sınıfın gözlemlerinin orta noktada toplandığı varsayılır. Bu varsayım ortalama ve varyans hesabında küçük bir **gruplama hatasına** yol açar.

:::ornek Örnek 2 — Sınıf sayısı ve genişliği
50 gözlemlik bir veri setinde en küçük değer 18, en büyük değer 82'dir. Sturges kuralı uygulanıp sınıf genişliği tam sayıya yukarı yuvarlandığında sınıf sayısı ve genişliği ne olur? (log 50 ≈ 1,699)

A) 6 sınıf, genişlik 11
B) 7 sınıf, genişlik 10
C) 8 sınıf, genişlik 8
D) 7 sınıf, genişlik 9
E) 5 sınıf, genişlik 13
---
k = 1 + 3,322·1,699 ≈ 6,64 → 7 sınıf. R = 82 − 18 = 64; h = 64/7 ≈ 9,14 → yukarı yuvarlanarak 10. Genişlik 9 alınsaydı 7·9 = 63 < 64 olur, en büyük değer dışarıda kalırdı (D seçeneğinin hatası). Yanıt **B**.
:::

### Grafikler

| Grafik | Uygun veri | Not |
|---|---|---|
| Çubuk (sütun) | Nitel, kesikli | Çubuklar ayrık |
| Pasta (daire) | Nitel; paylar | Dilim açısı = göreli frekans·360° |
| Histogram | Sürekli, gruplanmış | Sütunlar bitişik, alan ∝ frekans |
| Frekans poligonu | Sürekli | Sınıf orta noktaları birleştirilir |
| Ogiv | Birikimli frekans | Medyan ve çeyrekler grafikten okunur |
| Gövde-yaprak | Küçük nicel veri | Ham veriyi korur |
| Kutu grafiği | Nicel | Beş sayı özeti, aykırı değer |

Eşit genişlikte olmayan sınıflarda histogram çizilirken sütun yüksekliği **frekans yoğunluğu** (f/h) olarak alınır; aksi hâlde geniş sınıflar olduğundan büyük görünür.

**Sınav ipucu:** Pasta grafiği sorularında dilim açısı = (f/n)·360°; ters soruda açı verilir, frekans istenir: f = n·açı/360.

## 4. Merkezî Eğilim Ölçüleri

### Aritmetik ortalama

Basit seri için x̄ = Σx/n, frekans serisi için x̄ = Σf·x/Σf. Gruplanmış seride x yerine sınıf orta noktası (m) kullanılır.

Aritmetik ortalamanın temel özellikleri:
- Ortalamadan sapmaların toplamı sıfırdır: Σ(x − x̄) = 0.
- Ortalamadan sapmaların kareleri toplamı, başka herhangi bir noktadan alınan kareli sapmalar toplamından küçüktür (en küçük kareler özelliği).
- Her gözleme c eklenirse ortalama c artar; her gözlem c ile çarpılırsa ortalama c katına çıkar.
- Tüm değerleri kullandığı için uç değerlere duyarlıdır; açık uçlu sınıflarda hesaplanamaz.

**Ağırlıklı ortalama:** x̄w = Σw·x/Σw. Birleşik ortalama bunun özel hâlidir: x̄ = (n₁x̄₁ + n₂x̄₂)/(n₁ + n₂).

:::ornek Örnek 3 — Gruplanmış veride ortalama, medyan, mod
Sınıflar ve frekanslar: 10–20: 4, 20–30: 8, 30–40: 5, 40–50: 3 (n = 20). Bu dağılımın aritmetik ortalaması, medyanı ve modu sırasıyla yaklaşık nedir?

A) 28,5 – 27,5 – 25,71
B) 30 – 27,5 – 25
C) 28,5 – 25 – 27,5
D) 27,5 – 28,5 – 25,71
E) 28,5 – 30 – 25
---
**Ortalama:** orta noktalar 15, 25, 35, 45. Σfm = 60 + 200 + 175 + 135 = 570; x̄ = 570/20 = 28,5.
**Medyan:** n/2 = 10. Birikimli frekanslar 4, 12, ... olduğundan medyan sınıfı 20–30. Me = 20 + [(10 − 4)/8]·10 = 27,5.
**Mod:** mod sınıfı 20–30 (f = 8), Δ1 = 8 − 4 = 4, Δ2 = 8 − 5 = 3. Mo = 20 + [4/(4 + 3)]·10 ≈ 25,71.
Mo < Me < AO olduğundan dağılım sağa çarpıktır. Yanıt **A**.
:::

:::ornek Örnek 4 — Birleşik ortalamadan bilinmeyen grup
40 kişilik bir sınıfın ortalaması 50'dir. Sınıftaki 25 kız öğrencinin ortalaması 56 olduğuna göre erkek öğrencilerin ortalaması kaçtır?

A) 44
B) 46
C) 38
D) 40
E) 42
---
Toplam puan 40·50 = 2000; kızların toplamı 25·56 = 1400. Erkeklerin toplamı 600, sayısı 15; ortalama 600/15 = **40**. Yanıt **D**. "50 − (56 − 50) = 44" gibi simetrik düşünmek, grup büyüklükleri eşit olmadığı için yanlıştır.
:::

### Geometrik ortalama

GO = ⁿ√(x₁·x₂·…·xₙ); logaritmik biçimde log GO = Σlog x/n. Yalnızca pozitif değerlerde tanımlıdır. **Büyüme hızları, faiz oranları, fiyat endeksleri** ve oransal değişimlerin ortalamasında kullanılır. Yüzde değişimler doğrudan değil, büyüme katsayısı (1 + r) olarak ortalamaya sokulur.

:::ornek Örnek 5 — Ortalama büyüme hızı
Bir ilçenin nüfusu iki yılda 100.000'den 121.000'e çıkmıştır. Yıllık ortalama nüfus artış hızı yüzde kaçtır?

A) 10,5
B) 11
C) 21
D) 10
E) 9,5
---
Büyüme katsayılarının çarpımı 121.000/100.000 = 1,21. Geometrik ortalama √1,21 = 1,1; yıllık artış hızı **%10**. Yanıt **D**. Toplam artışı (%21) yıla bölmek (%10,5) bileşik büyümeyi göz ardı eder: 1,105² ≈ 1,221 olur, 1,21 değil.
:::

### Harmonik ortalama

HO = n/Σ(1/x). Gözlemler bir oran (km/sa, TL/birim) olduğunda ve **payı sabit tutulan** büyüklük eşit olduğunda kullanılır: eşit yolların farklı hızlarla alınması, eşit tutarlarla farklı fiyatlardan alım. Payda sabitse (eşit süre, eşit miktar) aritmetik ortalama kullanılır.

:::ornek Örnek 6 — Üç eşit parçada ortalama hız
Bir bisikletçi eşit uzunluktaki üç etabı sırasıyla 30, 60 ve 90 km/sa hızla tamamlamıştır. Ortalama hızı yaklaşık kaç km/sa'tir?

A) 60
B) 52,4
C) 49,1
D) 45
E) 55
---
Eşit yollar söz konusu olduğundan harmonik ortalama: 3/(1/30 + 1/60 + 1/90) = 3/(11/180) = 540/11 ≈ **49,1** km/sa. Yanıt **C**. Aritmetik ortalama (60) hızlı etapta geçen kısa süreyi fazla ağırlıklandırır. Not: etaplar eşit **süreli** olsaydı ortalama hız 60 olurdu.
:::

### Ortalamalar arasındaki ilişki

Pozitif sayılar için **AO ≥ GO ≥ HO**; eşitlik yalnızca tüm değerler eşitse sağlanır. İki sayı için ayrıca GO² = AO·HO özdeşliği geçerlidir. Kareli ortalama (√(Σx²/n)) ise aritmetik ortalamadan büyük ya da ona eşittir.

### Medyan ve mod

**Medyan**, sıralanmış verinin tam ortasıdır. n tekse (n + 1)/2. gözlem; n çiftse n/2. ve (n/2 + 1). gözlemlerin ortalamasıdır. Gruplanmış veride Me = L + [(n/2 − F)/f]·h. Medyan uç değerlerden etkilenmez, açık uçlu sınıflarda (medyan sınıfı açık uçlu değilse) hesaplanabilir ve mutlak sapmalar toplamını en küçük yapar.

**Mod**, en sık tekrarlanan değerdir. Bir seride hiç mod olmayabilir ya da birden fazla mod (iki tepeli, çok tepeli) olabilir. Gruplanmış veride Czuber formülü: Mo = L + [Δ1/(Δ1 + Δ2)]·h. Mod, sınıflama ölçeğinde kullanılabilen tek merkezî eğilim ölçüsüdür.

:::dikkat Hangi ortalama?
"Ortalama hız" sorusunda önce neyin eşit olduğuna bakın: yollar eşitse harmonik, süreler eşitse aritmetik ortalama. "Ortalama büyüme/faiz/enflasyon" sorusunda yüzdeler toplanıp bölünmez; (1 + r) katsayılarının geometrik ortalaması alınır ve sonunda 1 çıkarılır.
:::

**Sınav ipucu:** Merkezî eğilim sorularında seçeneklerde hem aritmetik hem harmonik/geometrik sonuç bulunur; doğru ortalama türünü seçtiğiniz anda en güçlü çeldirici (aritmetik ortalama sonucu) elenmiş olur.

## 5. Dağılım (Yayılım) Ölçüleri

Merkezî eğilim ölçüleri aynı olan iki seri çok farklı yayılıma sahip olabilir: {48, 50, 52} ve {10, 50, 90} serilerinin ortalaması 50'dir ama ikincisi çok daha değişkendir. Dağılım ölçüleri bu farkı sayıya döker.

### Değişim aralığı ve çeyrekler

**Değişim aralığı (ranj):** R = max − min. Hesabı kolaydır ama yalnızca iki uç değere dayanır.

**Çeyrekler:** Q1 verinin %25'ini, Q2 (medyan) %50'sini, Q3 %75'ini altında bırakan değerlerdir. Basit seride sıra (n + 1)·p ile bulunabilir (farklı ders kitapları farklı yöntem kullanır; sınavda yöntem genellikle belirtilir). **Çeyrekler arası açıklık** IQR = Q3 − Q1, ortadaki %50'lik bölümün genişliğidir ve uç değerlere dirençlidir. **Çeyrek sapma** IQR/2'dir.

**Beş sayı özeti ve kutu grafiği:** min, Q1, Me, Q3, max. Tukey'nin kuralına göre Q1 − 1,5·IQR'nin altında ya da Q3 + 1,5·IQR'nin üstünde kalan değerler **aykırı değer** olarak işaretlenir. Kutu içinde medyan çizgisi Q1'e yakınsa dağılım sağa çarpıktır.

:::ornek Örnek 7 — Kutu grafiği ve aykırı değer
Sıralı veri: 4, 7, 9, 10, 13, 15, 30. Çeyrekleri (n + 1)·p sırasıyla bulunuz. Tukey kuralına göre aykırı değer var mıdır?

A) Yok; tüm değerler [−5, 27] aralığında.
B) Var; 4 alt sınırın altında kalır.
C) Var; 30 üst sınır olan 27'nin üstündedir.
D) Var; hem 4 hem 30 aykırıdır.
E) Yok; IQR = 26 olduğundan çitler çok geniştir.
---
n = 7. Q1 sırası 8·0,25 = 2 → Q1 = 7; Q3 sırası 8·0,75 = 6 → Q3 = 15. IQR = 8; 1,5·IQR = 12. Alt çit 7 − 12 = −5, üst çit 15 + 12 = 27. 30 > 27 olduğundan **30 aykırıdır**. Yanıt **C**. E seçeneği IQR yerine değişim aralığını (30 − 4 = 26) kullanmıştır.
:::

### Ortalama mutlak sapma, varyans ve standart sapma

**Ortalama mutlak sapma:** OMS = Σ∣x − x̄∣/n. Mutlak değer alınır, çünkü sapmaların kendisinin toplamı daima sıfırdır.

**Varyans** sapmaların karelerinin ortalamasıdır:
- Anakütle: σ² = Σ(x − μ)²/N
- Örneklem: s² = Σ(x − x̄)²/(n − 1)

n − 1'e bölme (**Bessel düzeltmesi**) s²'yi σ²'nin yansız tahmincisi yapar; n − 1 serbestlik derecesidir, çünkü sapmalar toplamı sıfır olduğundan n sapmadan yalnızca n − 1'i serbestçe değişebilir.

**Hesap formülü:** σ² = Σx²/N − μ²; örneklem için s² = [Σx² − (Σx)²/n]/(n − 1). Gruplanmış veride σ² = Σf(m − x̄)²/Σf.

**Standart sapma** varyansın pozitif kareköküdür; verinin birimiyle ifade edildiği için yorumu kolaydır.

:::ornek Örnek 8 — Anakütle ve örneklem varyansı
Gözlemler: 2, 5, 8, 9, 11. Bu değerler (i) bir anakütlenin tamamı, (ii) bir örneklem olarak ele alındığında varyanslar sırasıyla kaçtır?

A) 12,5 – 10
B) 10 – 12,5
C) 50 – 12,5
D) 10 – 10
E) √10 – √12,5
---
Ortalama 35/5 = 7. Sapma kareleri 25, 4, 1, 4, 16; toplam 50. (i) σ² = 50/5 = **10**; (ii) s² = 50/4 = **12,5**. Yanıt **B**. A seçeneği iki formülü karıştırmıştır; örneklem varyansı her zaman aynı veriden hesaplanan anakütle varyansından büyüktür, çünkü payda küçüktür.
:::

### Değişim katsayısı

DK = (s/x̄)·100. Birimsiz ve göreli bir ölçüdür; ortalamaları çok farklı ya da birimleri farklı serilerin değişkenliğini karşılaştırmak için kullanılır. DK'si küçük olan seri daha **homojendir**. Ortalamanın sıfıra yakın olduğu ya da negatif değerlerin bulunduğu serilerde anlamını yitirir.

:::ornek Örnek 9 — Farklı birimlerde karşılaştırma
Bir grupta boy ortalaması 170 cm, standart sapması 8,5 cm; ağırlık ortalaması 70 kg, standart sapması 10,5 kg'dır. Hangisi doğrudur?

A) Boyların değişkenliği daha fazladır, çünkü standart sapma 8,5'tir.
B) İki değişkenin standart sapmaları karşılaştırılarak sonuca varılır.
C) Boyun DK'si %15, ağırlığın DK'si %5'tir.
D) İki değişken eşit derecede homojendir.
E) Ağırlığın DK'si %15'tir ve ağırlık daha heterojendir.
---
Birimler farklı olduğundan (cm ve kg) standart sapmalar doğrudan karşılaştırılamaz. DK(boy) = 8,5/170 = %5; DK(ağırlık) = 10,5/70 = **%15**. Ağırlık göreli olarak üç kat daha değişkendir. Yanıt **E**. C seçeneği değerleri yer değiştirmiştir.
:::

### Doğrusal dönüşümlerin etkisi

Y = aX + b dönüşümünde:

| Ölçü | Y için değer |
|---|---|
| Ortalama, medyan, mod, çeyrekler | a·(X'teki değer) + b |
| Standart sapma, ranj, IQR, OMS | ∣a∣·(X'teki değer) |
| Varyans | a²·Var(X) |
| Çarpıklık katsayısı | a > 0 ise aynı, a < 0 ise işaret değişir |
| Basıklık katsayısı | Değişmez |

:::ornek Örnek 10 — Birim dönüşümü
Bir kentte günlük sıcaklıkların ortalaması 20 °C, standart sapması 5 °C'dir. F = 1,8·C + 32 dönüşümüyle Fahrenheit'a geçildiğinde ortalama ve standart sapma nedir?

A) 68 °F ve 9 °F
B) 68 °F ve 41 °F
C) 36 °F ve 9 °F
D) 68 °F ve 5 °F
E) 52 °F ve 9 °F
---
Ortalama 1,8·20 + 32 = **68 °F**; standart sapma yalnızca çarpandan etkilenir: 1,8·5 = **9 °F**. Yanıt **A**. B seçeneği 32'yi standart sapmaya da eklemiştir; sabit, yayılımı değiştirmez.
:::

### Standart puan ve Chebyshev eşitsizliği

**z = (x − x̄)/s** bir gözlemin ortalamadan kaç standart sapma uzakta olduğunu gösterir. z puanlarının ortalaması 0, standart sapması 1'dir; farklı testlerdeki başarıyı karşılaştırmaya yarar. T puanı T = 50 + 10z biçiminde türetilir.

**Chebyshev eşitsizliği:** Dağılımın biçimi ne olursa olsun P(∣X − μ∣ < kσ) ≥ 1 − 1/k² (k > 1). Normal dağılım varsayılabiliyorsa daha kesin **ampirik kural** kullanılır: ±1σ'da yaklaşık %68, ±2σ'da %95, ±3σ'da %99,7.

:::ornek Örnek 11 — Chebyshev ile aralık bulma
Ortalaması 100, standart sapması 15 olan ve biçimi bilinmeyen bir dağılımda gözlemlerin en az 8/9'unun içinde kaldığı, ortalamaya göre simetrik aralık hangisidir?

A) 85–115
B) 70–130
C) 55–145
D) 40–160
E) 92,5–107,5
---
1 − 1/k² = 8/9 → 1/k² = 1/9 → k = 3. Aralık 100 ± 3·15 = **55–145**. Yanıt **C**. B seçeneği k = 2'ye karşılık gelir ve Chebyshev'e göre en az %75'i garanti eder.
:::

:::dikkat Örneklem mi anakütle mi?
Soru "anakütlenin tüm birimleri", "bir şirketin bütün çalışanları" diyorsa N'ye; "örneklem", "tahmin", "yansız tahminci" diyorsa n − 1'e bölün. Seçeneklerde her iki sonuç da mutlaka bulunur.
:::

**Sınav ipucu:** "Her değere 5 eklenirse / her değer 3 ile çarpılırsa" kalıbındaki öncüllü sorularda tabloyu hatırlayın: sabit ekleme yalnızca konum ölçülerini kaydırır; çarpım hem konumu hem yayılımı ölçekler, varyansı ise karesiyle.

## 6. Çarpıklık ve Basıklık

### Çarpıklık

Çarpıklık, dağılımın simetriden sapmasıdır. Kuyruğun uzandığı yön çarpıklığın adını verir:

| Dağılım | Sıralama | Katsayı işareti | Tipik örnek |
|---|---|---|---|
| Simetrik | AO = Me = Mo | 0 | Boy, ölçüm hataları |
| Sağa (pozitif) çarpık | Mo < Me < AO | + | Gelir, servet, bekleme süresi |
| Sola (negatif) çarpık | AO < Me < Mo | − | Kolay sınavda puanlar, ölüm yaşı |

Çarpıklık katsayıları:
- **Pearson birinci katsayısı:** Sk₁ = (AO − Mo)/s
- **Pearson ikinci katsayısı:** Sk₂ = 3(AO − Me)/s
- **Bowley (çeyrek) katsayısı:** (Q3 + Q1 − 2Me)/(Q3 − Q1); −1 ile +1 arasındadır.
- **Moment katsayısı:** a3 = m3/s³ (m3: ortalamaya göre üçüncü moment)

Orta derecede çarpık, tek tepeli dağılımlarda **Pearson'un ampirik ilişkisi** geçerlidir: AO − Mo ≈ 3(AO − Me), yani Mo ≈ 3Me − 2AO.

:::ornek Örnek 12 — Pearson katsayısı ve yorum
Bir dağılımda aritmetik ortalama 30, mod 36, standart sapma 8'dir. Pearson birinci çarpıklık katsayısına göre hangisi doğrudur?

A) Sk = 0,75; sağa çarpık
B) Sk = −0,75; sola çarpık
C) Sk = −6; sola çarpık
D) Sk = 0; simetrik
E) Sk = −0,75; sağa çarpık
---
Sk₁ = (30 − 36)/8 = **−0,75**. Negatif işaret sola (negatif) çarpıklığı gösterir: ortalama moddan küçüktür, uzun kuyruk sol taraftadır. Yanıt **B**. C seçeneği standart sapmaya bölmeyi unutmuştur; E ise işaret ile yönü yanlış eşleştirmiştir.
:::

### Basıklık

Basıklık (kurtosis), dağılımın tepe sivriliği ve kuyruk kalınlığının normal dağılımla karşılaştırılmasıdır. Moment basıklık katsayısı **a4 = m4/s⁴** (β2) normal dağılımda 3'tür.

- a4 = 3: mezokurtik (normal basıklık)
- a4 > 3: leptokurtik (sivri, kalın kuyruklu)
- a4 < 3: platikurtik (basık, ince kuyruklu)

Bazı yazılım ve kaynaklar "fazla basıklık" (excess kurtosis) a4 − 3'ü raporlar; bu durumda normal dağılımın değeri 0 olur. Soruda hangi tanımın kullanıldığına dikkat edilmelidir. Düzgün (uniform) dağılım platikurtiktir (a4 = 1,8); t dağılımı ve Laplace dağılımı leptokurtiktir.

:::ornek Örnek 13 — Momentlerden yorum
Ortalamaya göre momentleri m2 = 9, m3 = 27, m4 = 200 olan bir dağılım için hangisi doğrudur?

A) Sola çarpık ve sivri
B) Sağa çarpık ve sivri
C) Simetrik ve basık
D) Sağa çarpık ve basık
E) Sola çarpık ve basık
---
s = 3, s³ = 27, s⁴ = 81. a3 = 27/27 = 1 > 0 → **sağa çarpık**. a4 = 200/81 ≈ 2,47 < 3 → **basık (platikurtik)**. Yanıt **D**. B seçeneği a4'ü 0 ile karşılaştırma hatasından doğar.
:::

:::dikkat "Sağa çarpık" yığılmanın değil kuyruğun yönüdür
Sağa çarpık dağılımda gözlemlerin çoğu **solda** (küçük değerlerde) toplanır, uzun ve ince kuyruk sağa uzanır. Grafiğe bakıp "tepe solda, o hâlde sola çarpık" demek en sık yapılan hatadır. Gelir dağılımı klasik sağa çarpık örneğidir: çoğunluk düşük-orta gelirdedir, az sayıda çok yüksek gelir ortalamayı yukarı çeker.
:::

:::ornek Örnek 14 — Öncüllü yorum
Bir şirkette maaşların ortalaması 42.000 TL, medyanı 35.000 TL'dir. Buna göre aşağıdakilerden hangileri kesinlikle söylenebilir?
I. Dağılım sağa çarpıktır.
II. Çalışanların yarısı 35.000 TL veya daha az kazanmaktadır.
III. Çalışanların çoğunluğu 42.000 TL'den fazla kazanmaktadır.

A) Yalnız I
B) Yalnız II
C) I ve II
D) I ve III
E) I, II ve III
---
AO > Me olduğundan dağılım sağa çarpıktır (I). Medyan tanımı gereği gözlemlerin yarısı 35.000 TL'nin altında ya da ona eşittir (II). Sağa çarpık dağılımda çalışanların çoğunluğu ortalamanın **altında** kazanır; III yanlıştır. Yanıt **C**.
:::

**Sınav ipucu:** Çarpıklık sorusunda katsayının işaretine, basıklık sorusunda 3 ile karşılaştırmaya (ya da "fazla basıklık" tanımında 0'a) bakın; iki sonucu birleştiren seçenekleri tek tek eleyin.

## 7. Özet Tablo

| Kavram | Hap bilgi |
|---|---|
| Sınıflama ölçeği | Yalnız mod |
| Sıralama ölçeği | Mod, medyan, çeyrek |
| Aralık ölçeği | Keyfî sıfır; ortalama, s |
| Oran ölçeği | Gerçek sıfır; GO, HO, DK |
| Sturges | k = 1 + 3,322·log n |
| Aritmetik ortalama | Σ(x − x̄) = 0; uç değere duyarlı |
| Geometrik ortalama | Büyüme hızı, faiz |
| Harmonik ortalama | Eşit yolda hız, sabit harcamada fiyat |
| Sıralama | AO ≥ GO ≥ HO |
| Gruplanmış medyan | L + [(n/2 − F)/f]·h |
| Gruplanmış mod | L + [Δ1/(Δ1 + Δ2)]·h |
| Örneklem varyansı | Σ(x − x̄)²/(n − 1) |
| DK | s/x̄·100; küçük = homojen |
| Y = aX + b | s → ∣a∣s, varyans → a²·varyans |
| Aykırı değer | Q1 − 1,5·IQR, Q3 + 1,5·IQR |
| Sağa çarpık | Mo < Me < AO |
| Pearson ilişkisi | Mo ≈ 3Me − 2AO |
| Basıklık | Normal = 3 |
| Chebyshev | ≥ 1 − 1/k² |

:::akilda Akılda kalsın
- Ölçek sırası: sınıflama → sıralama → aralık → oran; gerçek sıfır yalnız oran ölçeğinde.
- Yollar eşitse harmonik, oranlar çarpılıyorsa geometrik ortalama.
- Sapmalar toplamı sıfırdır; bu yüzden mutlak değer ya da kare alınır.
- Örneklemde n − 1'e böl; sabit eklemek yayılımı değiştirmez.
- Medyan her zaman mod ile ortalamanın arasındadır.
- Kuyruk nereye uzanıyorsa çarpıklık o yönedir.
:::

**Sınav ipucu:** Özet tablodaki formüller sınavda doğrudan işlem olarak, sıralamalar (AO ≥ GO ≥ HO, Mo < Me < AO) ise öncüllü yorum olarak sorulur; ikisini de sınav öncesi tekrar edin.

## 8. Sınava hazırlık: soru tipleri ve stratejiler

- **Ölçek ve değişken türü:** Kısa bir değişken listesi verilir, ölçek düzeyi ya da kesikli/sürekli ayrımı istenir. Strateji: gerçek sıfır ve eşit aralık testlerini sırayla uygulayın; sayıyla kodlanmış nitel değişken tuzağına dikkat edin.
- **Uygun ortalama seçimi:** Hız, büyüme, fiyat senaryoları. Strateji: neyin sabit tutulduğunu (yol, süre, harcama, miktar) belirleyin.
- **Frekans tablosundan hesap:** Ortalama, medyan, mod, varyans. Strateji: birikimli frekans sütununu hemen yazın; medyan ve çeyrek sınıfını oradan okuyun.
- **Veri değişikliği soruları:** Hatalı kayıt düzeltme, gruba yeni kişi ekleme, doğrusal dönüşüm. Strateji: toplam = n·x̄ eşitliğiyle çalışın; dönüşüm tablosunu uygulayın.
- **Göreli karşılaştırma:** DK ve z puanı. Strateji: birimler ya da ortalamalar farklıysa ham sapmayı değil göreli ölçüyü kullanın.
- **Çarpıklık-basıklık yorumu:** Katsayı hesabı ve AO, Me, Mo sıralaması. Strateji: işareti ve 3 eşiğini kontrol edin; Pearson ilişkisiyle eksik ölçüyü tamamlayın.
- **Kutu grafiği:** Çeyrekler, IQR ve aykırı değer. Strateji: çitleri hesaplayın, sınırın tam üstündeki değerin aykırı sayılmadığını unutmayın.

**Sınav ipucu:** 40 soruluk testte tanımlayıcı istatistik soruları genellikle kısa işlem ister; bu sorulara soru başına bir dakikadan az ayırıp kazandığınız zamanı olasılık dağılımları ve hipotez testi sorularına aktarın.

:::dayanak Kaynak ve dayanak
- ÖSYM KPSS A Grubu İstatistik testi (40 soru) kapsamı; osym.gov.tr bu ortamdan erişilemedi, konu kapsamı hazırlık kaynakları ve ÖSYM'nin yayımladığı geçmiş yıl KPSS İstatistik testlerinin konu dağılımından ikincil olarak doğrulandı.
- S. S. Stevens, "On the Theory of Scales of Measurement", Science (1946): ölçek düzeyleri.
- H. A. Sturges (1926): sınıf sayısı kuralı.
- J. W. Tukey, Exploratory Data Analysis (1977): beş sayı özeti, kutu grafiği ve 1,5·IQR kuralı.
- K. Pearson: çarpıklık katsayıları ve ampirik AO-Me-Mo ilişkisi; moment katsayıları.
- P. L. Chebyshev (Çebişev) eşitsizliği.
- Lisans düzeyi temel istatistik ders kitaplarındaki standart tanımlar. Çeyrek hesaplama yöntemleri kaynaklara göre farklılık gösterir; örneklerde kullanılan yöntem soruda belirtilmiştir. Tüm sayısal örnekler özgündür ve betikle doğrulanmıştır.
:::
