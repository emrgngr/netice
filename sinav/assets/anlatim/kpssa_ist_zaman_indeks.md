:::bilgi Bu konuda neler öğreneceksiniz?
- Zaman serisinin bileşenlerini (trend, mevsimsellik, konjonktür, düzensiz) tanımayı ve ayırt etmeyi
- Toplamsal ve çarpımsal ayrıştırma modellerini ve hangisinin ne zaman uygun olduğunu
- En küçük kareler trendi, hareketli ortalamalar ve merkezleme işlemlerini
- Basit üssel düzeltme, Holt ve Holt-Winters yöntemlerinin mantığını
- Mevsimsel indeksin hesaplanmasını, normalleştirilmesini, mevsimsellikten arındırmayı ve tahmin doğruluğu ölçütlerini
- Basit ve bileşik indeksleri; Laspeyres, Paasche ve Fisher indekslerini ve indeks testlerini
- Zincirleme indeks, taban kaydırma, seri birleştirme, reel değer, deflatör ve satın alma gücü hesaplarını
:::

## 1. Zaman Serisi ve Bileşenleri

### Tanım

**Zaman serisi**, bir değişkenin eşit aralıklı ardışık zaman noktalarında (gün, ay, çeyrek, yıl) gözlenen değerlerinden oluşan dizidir: aylık enflasyon, çeyreklik GSYH, günlük elektrik tüketimi. Kesit verisinden farkı, gözlemlerin **sıralı ve çoğunlukla birbirine bağımlı** olmasıdır. Zaman serisi analizinin iki amacı vardır: serinin geçmiş davranışını **betimlemek** ve geleceği **tahmin etmek (öngörü)**.

### Klasik ayrıştırmada dört bileşen

- **Trend (T):** Serinin uzun dönemli genel eğilimi; nüfus artışı, teknolojik gelişme, verimlilik artışı gibi yavaş işleyen etkenlerden kaynaklanır. Artan, azalan ya da doğrusal olmayan (üstel, logistik) olabilir.
- **Mevsimsellik (S):** Bir yıl içinde (ya da hafta, gün gibi sabit bir periyotta) **düzenli ve aynı periyotla** yinelenen dalgalanma. İklim, takvim, bayramlar, okul dönemleri gibi etkenlerden doğar. Periyodu bellidir: aylık veride 12, çeyreklik veride 4.
- **Konjonktür (C):** Ekonomik genişleme–daralma dönemlerine bağlı, **bir yıldan uzun süren ve periyodu sabit olmayan** dalgalanmalar. Tepe ve dip noktaları önceden kesin bilinemez.
- **Düzensiz (rastgele) bileşen (I):** Deprem, grev, salgın, olağanüstü hava gibi öngörülemeyen, tekrarlanmayan olayların etkisi ve kalan rastgele gürültü.

:::ornek Örnek 1 — Kavram eşleştirme
Aşağıdaki gözlemlerden hangisi konjonktürel bileşene örnektir?

A) Kış aylarında doğal gaz tüketiminin her yıl artması
B) Bir ülkede otomobil sahipliğinin 40 yıl boyunca sürekli yükselmesi
C) İnşaat sektörü üretiminin yaklaşık dört–altı yıllık genişleme ve daralma evreleri göstermesi
D) Bir fabrikada yangın nedeniyle bir ay boyunca üretimin durması
E) Okulların açıldığı eylül ayında kırtasiye satışlarının artması
---
Konjonktür, bir yıldan uzun ve periyodu değişken ekonomik dalgalanmalardır; inşaattaki dört–altı yıllık genişleme–daralma döngüsü bu tanıma uyar.

A ve E, yıl içinde aynı dönemde yinelenen mevsimsel hareketlerdir. B uzun dönem eğilim olduğu için trend, D ise tekrarlanmayan bir olay olduğu için düzensiz bileşendir. **Doğru cevap: C.**
:::

### Toplamsal ve çarpımsal model

| Model | Biçim | Ne zaman? |
|---|---|---|
| Toplamsal | Y = T + S + C + I | Mevsimsel genlik düzeyden bağımsız, sabit |
| Çarpımsal | Y = T · S · C · I | Mevsimsel genlik düzeyle orantılı büyüyor |

Toplamsal modelde S, C ve I serinin birimiyle ölçülen **mutlak sapmalardır** (ör. −20 birim). Çarpımsal modelde T serinin biriminde, S, C ve I ise **oran** (ör. 1,10 ya da indeks olarak 110) biçimindedir. Ekonomik serilerin çoğunda seri büyüdükçe mevsimsel dalga da büyüdüğünden çarpımsal model daha yaygındır. Çarpımsal modelin logaritması alınınca toplamsal model elde edilir: log Y = log T + log S + log C + log I.

:::ornek Örnek 2 — Grafik yorumu (metinle)
Bir turizm işletmesinin 10 yıllık çeyreklik gelir grafiğinde gelir düzeyi sürekli artmakta, yaz çeyreği ile kış çeyreği arasındaki fark ilk yıllarda yaklaşık 5 milyon TL iken son yıllarda yaklaşık 20 milyon TL'ye çıkmaktadır. Buna göre hangisi söylenebilir?

A) Seride trend yoktur.
B) Mevsimsel etki sabit miktardadır; toplamsal model uygundur.
C) Seride mevsimsellik yoktur, yalnız konjonktür vardır.
D) Mevsimsel genlik düzeyle birlikte büyüdüğünden çarpımsal model uygundur.
E) Seri durağandır.
---
Gelir düzeyi arttıkça mevsimler arası fark da büyümektedir; mevsimsel etki sabit bir miktar değil, düzeyin bir oranıdır. Bu, çarpımsal modelin belirtisidir.

Sürekli artış trendin varlığını gösterdiğinden A ve E yanlıştır (trendli seri ortalaması değiştiği için durağan değildir). Yaz–kış farkı düzenli yinelendiğinden mevsimsellik vardır. **Doğru cevap: D.**
:::

### Durağanlık

Ortalaması, varyansı ve gecikmeye bağlı kovaryansı zamanla değişmeyen seriye **(zayıf) durağan** seri denir. Trendli ya da mevsimsel seriler durağan değildir. Durağanlık, Box-Jenkins (ARIMA) modellemesinin ön koşuludur; trend genellikle **fark alma** (ΔYₜ = Yₜ − Yₜ₋₁), mevsimsellik **mevsimsel fark** (Yₜ − Yₜ₋₄) ile giderilir.

**Sınav ipucu:** Bileşen sorularında iki ölçüte bakın: hareketin **süresi** (yıl içi mi, yıllar boyu mu) ve **düzenliliği** (sabit periyot mu, değişken mi, hiç tekrar yok mu). Bu iki soru dört bileşeni kesin biçimde ayırır.

## 2. Trend Analizi

### En küçük kareler doğrusal trendi

Trend doğrusu Ŷ = a + bt, hata kareleri toplamını en küçük yapacak biçimde bulunur. Hesabı kolaylaştırmak için zaman **Σt = 0** olacak biçimde kodlanır:

- Tek sayıda gözlemde ortadaki döneme 0, ötekilere …, −2, −1, 1, 2, … verilir.
- Çift sayıda gözlemde …, −3, −1, 1, 3, … kodlaması kullanılır (bu durumda b yarım döneme karşılık gelir).

Σt = 0 iken normal denklemler sadeleşir: **a = ΣY/n**, **b = ΣtY/Σt²**. b her dönemde ortalama artışı (eğimi), a kodlamanın sıfır noktasındaki trend değerini gösterir. Doğrusal olmayan trendlerde üstel (log Y = a + bt) ya da ikinci derece trend kullanılabilir.

:::ornek Örnek 3 — İşlem: kodlanmış trend ve tahmin
Beş yıllık bir seride yıllar t = −2, −1, 0, 1, 2 olarak kodlanmıştır; gözlemler 8, 10, 13, 14, 15'tir. En küçük kareler trendine göre t = 4 için tahmin kaçtır?

A) 15,0
B) 17,4
C) 19,2
D) 20,0
E) 21,0
---
a = ΣY/n = 60/5 = 12. ΣtY = −16 − 10 + 0 + 14 + 30 = 18; Σt² = 10; b = 1,8.

Ŷ = 12 + 1,8 · 4 = 19,2. 17,4 değeri t = 3 için tahmindir (bir sonraki dönem); t = 4 iki dönem sonrasıdır. **Doğru cevap: C.**
:::

**Sınav ipucu:** Trend sorularında önce t'nin hangi yıla 0 verildiğini ve kaç dönem ileriye gidileceğini yazın; hataların çoğu yanlış t değerinden kaynaklanır. Σt = 0 kodlamasında a doğrudan serinin ortalamasıdır.

## 3. Hareketli Ortalamalar ve Mevsimsel İndeks

### Hareketli ortalama

k dönemlik hareketli ortalama, ardışık k gözlemin ortalamasının pencere kaydırılarak hesaplanmasıdır. Özellikleri:

- Kısa dönem ve düzensiz dalgalanmaları **düzleştirir**, trend–konjonktürü ortaya çıkarır.
- **k mevsimsel periyoda eşitse** (çeyreklikte 4, aylıkta 12) her mevsim bir kez yer aldığından mevsimsellik büyük ölçüde gider.
- k büyüdükçe düzleşme artar ama dönüm noktalarına tepki gecikir.
- Uçlardan gözlem kaybı olur.
- **k çift ise** ortalamalar dönemlerin arasına düşer; ardışık iki ortalamanın ortalaması alınarak **merkezleme** yapılır (2 × 4 hareketli ortalama).

### Oran-hareketli ortalama yöntemiyle mevsimsel indeks

Çarpımsal modelde mevsimsel indeks şu adımlarla bulunur:

1. Merkezlenmiş hareketli ortalama (MHO) hesaplanır; bu, T · C'nin tahminidir.
2. Her gözlem MHO'ya bölünür: Y/MHO = S · I.
3. Her mevsim için bu oranların ortalaması (ya da medyanı) alınır; düzensiz bileşen ortalamada büyük ölçüde yok olur.
4. Ham indeksler, ortalamaları 100 olacak biçimde **normalleştirilir**: her biri (periyot sayısı · 100)/(ham indeksler toplamı) ile çarpılır.

Normalleştirilmiş indekslerin toplamı **çeyreklikte 400, aylıkta 1.200**'dür. İndeks 100'ün üzerindeyse o mevsim ortalamanın üzerinde, altındaysa altındadır.

**Mevsimsellikten arındırma:** Y/S. **Mevsimsel tahmin:** trend tahmini × S.

:::ornek Örnek 4 — İşlem: merkezlenmiş hareketli ortalama
Bir çeyreklik seri 20, 28, 36, 24, 22, 30, 38 değerlerini almaktadır. Dördüncü çeyreğe karşılık gelen 2 × 4 merkezlenmiş hareketli ortalama ve bu çeyreğin Y/MHO oranı (yaklaşık) sırasıyla hangisidir?

A) 27,5 ve 0,873
B) 27,25 ve 0,881
C) 28 ve 0,857
D) 27,75 ve 1,156
E) 27,75 ve 0,865
---
Dört dönemlik ortalamalar: (20 + 28 + 36 + 24)/4 = 27; (28 + 36 + 24 + 22)/4 = 27,5; (36 + 24 + 22 + 30)/4 = 28. Dördüncü çeyrek, ikinci ve üçüncü ortalamaların arasına düşer: (27,5 + 28)/2 = 27,75.

Oran: 24/27,75 ≈ 0,865. 1,156 değeri oranı ters kurmaktan (27,75/24) gelir. Oranın 1'in altında olması dördüncü çeyreğin mevsimsel olarak zayıf olduğuna işaret eder. **Doğru cevap: E.**
:::

:::ornek Örnek 5 — İşlem: normalleştirme
Oran-hareketli ortalama yöntemiyle dört çeyrek için ham mevsimsel oranlar 1,20; 0,90; 0,80 ve 1,30 bulunmuştur. Normalleştirilmiş birinci çeyrek indeksi yaklaşık kaçtır?

A) 120,0
B) 114,3
C) 105,0
D) 125,7
E) 123,8
---
Ham oranlar toplamı 4,20'dir; toplamın 4,00 olması gerektiğinden düzeltme çarpanı 4/4,20 ≈ 0,952'dir.

Birinci çeyrek: 1,20 · 4/4,20 ≈ 1,143 → 114,3. Diğerleri yaklaşık 85,7; 76,2 ve 123,8'dir ve toplamları 400 eder. 120 normalleştirme yapılmamış ham değerdir; 123,8 dördüncü çeyreğe aittir. **Doğru cevap: B.**
:::

:::ornek Örnek 6 — İşlem: trend ve mevsimle tahmin
Bir firmanın çeyreklik satış trendi Ŷ = 200 + 5t'dir (milyon TL). t = 10 olan dönem dördüncü çeyrektir ve dördüncü çeyreğin mevsimsel indeksi 90'dır. Çarpımsal modele göre bu dönemin satış tahmini kaçtır?

A) 225
B) 250
C) 278
D) 240
E) 160
---
Trend tahmini 200 + 5 · 10 = 250. Mevsimsel etki eklenir: 250 · 0,90 = 225.

278 değeri indekse bölmekten (250/0,9) gelir; bu işlem tahmin değil arındırma işlemidir. Mevsim zayıf olduğundan tahmin trendin altında olmalıdır. **Doğru cevap: A.**
:::

:::dikkat Sık yapılan hata: arındırma ile tahmini karıştırmak
Gözlenmiş bir değeri mevsimsellikten **arındırırken** bölünür (Y/S); trend tahminine mevsimsel etkiyi **eklerken** çarpılır (T · S). Kontrol: Zayıf mevsimde (S < 100) arındırılmış değer gözlenenden büyük, mevsimsel tahmin trendden küçük çıkmalıdır.
:::

**Sınav ipucu:** Mevsimsel indeks sorularında şıkları önce "toplam 400/1.200 mü?" ve "yön doğru mu?" kontrolleriyle eleyin; bu iki kontrol çoğu çeldiriciyi hesap yapmadan saf dışı bırakır.

## 4. Üssel Düzeltme ve Tahmin Doğruluğu

### Basit üssel düzeltme

Trend ve mevsimsellik içermeyen seriler için:

**Fₜ₊₁ = αYₜ + (1 − α)Fₜ = Fₜ + α(Yₜ − Fₜ)**, 0 < α < 1

Yeni tahmin, eski tahmine hatanın α kadarının eklenmesiyle bulunur. Yinelemeli yazılınca geçmiş gözlemlerin ağırlıkları α, α(1 − α), α(1 − α)², … biçiminde **üssel azalır**; bu nedenle yöntem tüm geçmişi kullanır ama yakın geçmişe daha çok ağırlık verir.

- **α büyük (1'e yakın):** Son gözleme büyük ağırlık, hızlı tepki, gürültüye duyarlılık.
- **α küçük (0'a yakın):** Düzgün, kararlı ama gecikmeli tahmin.
- α, genellikle geçmiş verideki hata kareler ortalamasını en küçükleyen değer olarak seçilir.

### Holt ve Holt-Winters

- **Holt (çift parametreli):** Düzey (α) ve trend (β) için iki ayrı düzeltme denklemi; trendli seriler için.
- **Holt-Winters (üç parametreli):** Düzey, trend ve mevsimsellik (γ); toplamsal ya da çarpımsal mevsimsel biçimleri vardır.

:::ornek Örnek 7 — İşlem: iki adımlı üssel düzeltme
α = 0,2 ve F₁ = 80'dir. Gerçekleşen değerler Y₁ = 90 ve Y₂ = 70 ise F₃ kaçtır?

A) 79,6
B) 82,0
C) 80,0
D) 74,0
E) 72,4
---
F₂ = 0,2 · 90 + 0,8 · 80 = 18 + 64 = 82.

F₃ = 0,2 · 70 + 0,8 · 82 = 14 + 65,6 = 79,6. α küçük olduğundan tahmin son gözleme (70) doğru yalnızca biraz yaklaşır. 74 ve 72,4 gibi değerler ağırlıkların ters uygulanmasından gelir. **Doğru cevap: A.**
:::

### Tahmin doğruluğu ölçütleri

Hata eₜ = Yₜ − Fₜ olmak üzere:

- **Ortalama hata (ME):** Σe/n — yanlılığı gösterir; pozitif ve negatif hatalar birbirini götürür.
- **Ortalama mutlak sapma (MAD/MAE):** Σ∣e∣/n.
- **Hata kareler ortalaması (MSE):** Σe²/n — büyük hataları daha çok cezalandırır; karekökü RMSE.
- **Ortalama mutlak yüzde hata (MAPE):** Σ∣e/Y∣/n · 100 — ölçekten bağımsızdır.

**Sınav ipucu:** Üssel düzeltme sorularında Fₜ₊₁ = Fₜ + α · hata biçimini kullanın; tek çarpma ve toplama ile sonuca ulaşır, ağırlıkları ters koyma riskini ortadan kaldırırsınız.

## 5. İndeks Sayıları: Temel Kavramlar ve Basit İndeksler

### Tanım

**İndeks sayısı**, bir değişkenin (fiyat, miktar, değer) zaman ya da mekân içindeki göreli değişimini, bir **temel (baz) dönem = 100** alarak ölçen göstergedir. Tüketici fiyat endeksi (TÜFE), üretici fiyat endeksi (ÜFE), sanayi üretim endeksi ve ücret endeksleri başlıca örneklerdir.

### Basit indeks (nispi)

Tek bir mal için:

- Fiyat nispisi: p₁/p₀ · 100
- Miktar nispisi: q₁/q₀ · 100
- Değer nispisi: p₁q₁/p₀q₀ · 100

### Ağırlıksız bileşik indeksler

- **Ağırlıksız toplam indeksi:** Σp₁/Σp₀ · 100. Ölçü birimine duyarlıdır; fiyatı yüksek mal sonucu belirler.
- **Nispiler ortalaması:** Σ(p₁/p₀)/n · 100. Her mala eşit ağırlık verir. Geometrik ortalama biçimi de kullanılır.

:::ornek Örnek 8 — İşlem: iki ağırlıksız yöntemi karşılaştırma
Üç malın temel yıl fiyatları 10, 12 ve 6 TL; cari yıl fiyatları 12, 15 ve 9 TL'dir. Ağırlıksız toplam indeksi ve nispiler ortalaması yaklaşık olarak hangisidir?

A) 131,7 ve 128,6
B) 128,6 ve 128,6
C) 128,6 ve 131,7
D) 125,0 ve 131,7
E) 136,0 ve 128,6
---
Toplam indeksi: (12 + 15 + 9)/(10 + 12 + 6) = 36/28 ≈ 128,6.

Nispiler: 120, 125 ve 150; ortalama (120 + 125 + 150)/3 ≈ 131,7. Ucuz malın (6 → 9 TL) %50'lik artışı nispiler ortalamasında eşit ağırlıkla yer aldığından ikinci yöntem daha yüksek çıkar. **Doğru cevap: C.**
:::

### Puan değişimi ve yüzde değişim

İndeks 150'den 165'e çıkarsa değişim **15 puan**, ama **%10**'dur. İkisi yalnız önceki değer 100 iken eşittir. Taban yıla göre toplam değişim ise 165 − 100 = %65'tir.

**Sınav ipucu:** Ağırlıksız indeks sorularında hangi yöntemin istendiğini dikkatle okuyun; şıklarda iki yöntemin sonuçları yer değiştirmiş olarak mutlaka bulunur.

## 6. Ağırlıklı İndeksler: Laspeyres, Paasche, Fisher

### Formüller

| İndeks | Fiyat indeksi | Ağırlık |
|---|---|---|
| Laspeyres | Σp₁q₀/Σp₀q₀ · 100 | Temel yıl miktarları |
| Paasche | Σp₁q₁/Σp₀q₁ · 100 | Cari yıl miktarları |
| Fisher | √(L · P) | Geometrik ortalama |

Miktar indekslerinde p ile q yer değiştirir: Laspeyres miktar Σq₁p₀/Σq₀p₀, Paasche miktar Σq₁p₁/Σq₀p₁. **Değer indeksi** V = Σp₁q₁/Σp₀q₀'dır.

Laspeyres fiyat indeksi, fiyat nispilerinin **temel yıl harcama paylarıyla** (wᵢ = p₀q₀/Σp₀q₀) ağırlıklı aritmetik ortalaması olarak da yazılabilir; ulusal TÜFE'ler bu biçime dayanır.

### Özellikler ve yanlılık

- **Laspeyres:** Yalnız fiyatların izlenmesini gerektirir, uygulaması kolaydır, ardışık yıllar aynı sepetle karşılaştırılır. Tüketiciler pahalanan mallardan ucuzlayanlara kaydığında (ikame) sabit sepet bu kaymayı görmez; geçim maliyetini **olduğundan yüksek gösterme** eğilimindedir.
- **Paasche:** Her dönem cari miktar verisi gerektirir; ikame sonrası sepeti kullandığı için **aşağı yanlılık** eğilimindedir. Ardışık yılların Paasche değerleri farklı sepetlere dayandığından birbirleriyle doğrudan karşılaştırılamaz. GSYH örtük deflatörü Paasche tipidir.
- **Fisher:** L ile P arasındadır; "ideal" indeks olarak anılır.

### İndeks testleri (Fisher)

- **Zaman ters çevirme testi:** I₀₁ · I₁₀ = 1. Laspeyres ve Paasche sağlamaz, Fisher sağlar.
- **Faktör ters çevirme testi:** Fiyat indeksi × miktar indeksi = değer indeksi. Laspeyres × Laspeyres ve Paasche × Paasche sağlamaz; Fisher sağlar. Öte yandan **Paasche fiyat × Laspeyres miktar = V** ve **Laspeyres fiyat × Paasche miktar = V** özdeşlikleri her zaman geçerlidir.
- **Orantılılık, özdeşlik, ölçü birimi bağımsızlığı:** Ağırlıklı toplam indeksler sağlar.

:::ornek Örnek 9 — İşlem: üç indeks birlikte
İki malın temel yıl fiyatları 4 ve 10 TL, miktarları 10 ve 6; cari yıl fiyatları 5 ve 12 TL, miktarları 8 ve 7'dir. Laspeyres, Paasche ve Fisher fiyat indeksleri yaklaşık olarak hangisidir?

A) 121,6; 122,0; 121,8
B) 122,0; 121,6; 121,8
C) 122,0; 121,6; 124,0
D) 124,0; 122,0; 123,0
E) 122,0; 102,0; 111,6
---
Σp₀q₀ = 40 + 60 = 100; Σp₁q₀ = 50 + 72 = 122 → L = 122,0.

Σp₁q₁ = 40 + 84 = 124; Σp₀q₁ = 32 + 70 = 102 → P = 124/102 ≈ 121,6.

F = √(122 · 121,6) ≈ 121,8. 124,0 değer indeksidir (124/100); fiyat ve miktar değişimini birlikte içerir. A, L ile P'yi yer değiştirmiştir. **Doğru cevap: B.**
:::

:::ornek Örnek 10 — Öncüllü: indeks özellikleri
Aşağıdakilerden hangileri doğrudur?
I. Laspeyres fiyat indeksi faktör ters çevirme testini sağlar.
II. Fisher indeksi Laspeyres ile Paasche arasında bir değer alır.
III. Paasche fiyat indeksi ile Laspeyres miktar indeksinin çarpımı değer indeksine eşittir.

A) Yalnız I
B) Yalnız II
C) I ve II
D) II ve III
E) I, II ve III
---
Fisher, L ve P'nin geometrik ortalaması olduğundan ikisinin arasındadır (II). Paasche fiyat × Laspeyres miktar çarpımında ortadaki Σp₀q₁ terimleri sadeleşir ve Σp₁q₁/Σp₀q₀ kalır (III).

Laspeyres fiyat × Laspeyres miktar çarpımı genel olarak değer indeksini vermez; I yanlıştır. Faktör ters çevirme testini sağlayan Fisher'dir. **Doğru cevap: D.**
:::

:::dikkat Sık yapılan hata: Laspeyres–Paasche ağırlıklarını karıştırmak
Akılda tutma yolu: **L**aspeyres "**L**ast değil, ilk" yıl, yani temel yıl miktarı (q₀); **P**aasche "**P**resent", yani cari yıl miktarı (q₁). Paydada her iki indekste de temel yıl fiyatı p₀ vardır; değişen yalnız miktarın hangi yıla ait olduğudur.
:::

**Sınav ipucu:** Laspeyres–Paasche sorularında önce dört çarpım toplamını (Σp₀q₀, Σp₁q₀, Σp₀q₁, Σp₁q₁) bir kez hesaplayıp yanına yazın; L, P, V ve miktar indeksleri bu dört sayının oranlarıdır.

## 7. Zincirleme İndeks, Taban Kaydırma ve Seri Birleştirme

### Zincirleme indeks

Her dönem bir önceki döneme göre hesaplanan indekse **zincir halkası** denir. Zincirleme indeks, halkaların çarpımıdır: I₀ₜ = I₀₁ · I₁₂ · … · Iₜ₋₁,ₜ. Avantajı, ağırlıkların her dönem (genellikle yıllık) güncellenebilmesidir; yeni ürünler ve değişen tüketim kalıpları sepete yansır, sabit sepetin eskimesinden doğan yanlılık azalır. Bu nedenle ulusal istatistik kurumları TÜFE'yi ağırlıkları düzenli güncellenen **zincirleme Laspeyres tipi** yöntemle hesaplar.

:::ornek Örnek 11 — İşlem: zincir halkaları
Bir fiyat serisinin yıllık zincir halkaları 108, 95 ve 112'dir. Başlangıç yılı 100 iken üçüncü yılın zincirleme indeksi yaklaşık kaçtır?

A) 115,0
B) 105,0
C) 114,9
D) 112,0
E) 117,6
---
1,08 · 0,95 · 1,12 = 1,026 · 1,12 ≈ 1,1491 → 114,9.

115,0, yüzde değişimleri toplamaktan (+8 − 5 + 12 = 15) gelir; bileşik değişim toplanarak değil çarpılarak bulunur. **Doğru cevap: C.**
:::

### Taban kaydırma

Serinin tabanı yeni bir yıla taşınacaksa her değer **yeni taban yılının eski indeks değerine** bölünüp 100 ile çarpılır: Iₜ(yeni) = Iₜ(eski)/I_k(eski) · 100. Yüzde değişimler taban kaydırmadan etkilenmez.

### Seri birleştirme (ekleme)

Eski ve yeni tabanlı iki seri ortak bir yılda örtüşüyorsa yeni seri, ortak yıldaki eski değerle oranlanarak eski tabana taşınır: Iₜ(eski taban) = Iₜ(yeni) · I_ortak(eski)/100.

:::ornek Örnek 12 — İşlem: taban kaydırma ve birleştirme
2015 = 100 tabanlı bir endeks 2020'de 200, 2023'te 300'dür. Yeni bir seri 2023 = 100 tabanıyla başlamış ve 2025'te 130 olmuştur. (I) 2023'ün 2020 = 100 tabanlı değeri, (II) 2025'in 2015 = 100 tabanlı değeri sırasıyla hangisidir?

A) 150 ve 390
B) 150 ve 430
C) 100 ve 390
D) 66,7 ve 390
E) 150 ve 260
---
(I) Taban kaydırma: 300/200 · 100 = 150.

(II) Ekleme: 130 · 300/100 = 390. 430, puanları toplamaktan (300 + 130) gelir; 66,7 ise oranı ters kurmaktır. **Doğru cevap: A.**
:::

**Sınav ipucu:** Taban kaydırma ve birleştirmede işlem her zaman çarpma–bölmedir; puan toplama ya da çıkarma içeren şıklar yanlıştır. Sonucu "yüzde değişim korunuyor mu?" sorusuyla kontrol edin.

## 8. Reel Değer, Deflatör ve Satın Alma Gücü

### Deflasyon (reelleştirme)

**Reel değer = nominal değer / fiyat indeksi · 100.** Bu işlem, nominal büyüklüğü temel yıl fiyatlarıyla ifade eder. Ücretler TÜFE ile, üretim değerleri ÜFE ya da ilgili fiyat endeksiyle, GSYH ise GSYH deflatörüyle reelleştirilir.

**GSYH örtük deflatörü** = nominal GSYH / reel GSYH · 100'dür; cari yıl üretim bileşimini ağırlık aldığı için Paasche tipidir.

### Reel değişim

Reel değişim oranı = (1 + nominal değişim)/(1 + enflasyon) − 1. "Nominal artış − enflasyon" yaklaşımı yalnız küçük oranlarda kabul edilebilir; yüksek enflasyonda ciddi hata verir.

### Paranın satın alma gücü

Satın alma gücü = 100 / fiyat indeksi. Fiyatlar %25 artarsa satın alma gücü %25 değil, 1 − 1/1,25 = %20 azalır.

:::ornek Örnek 13 — Vaka: reel ücret
Bir çalışanın ücreti iki yıl içinde 25.000 TL'den 40.000 TL'ye, tüketici fiyat endeksi ise 200'den 320'ye çıkmıştır. Çalışanın reel ücretindeki değişim hangisidir?

A) %60 artış
B) %15 artış
C) %37,5 azalış
D) Değişim yoktur.
E) %6 artış
---
Reel ücret, temel yıl fiyatlarıyla: 25.000/200 · 100 = 12.500 TL ve 40.000/320 · 100 = 12.500 TL. Reel ücret değişmemiştir.

Kısa yol: nominal artış 40.000/25.000 = 1,6; fiyat artışı 320/200 = 1,6; oran 1,6/1,6 = 1. %60 yalnızca nominal artıştır. **Doğru cevap: D.**
:::

:::ornek Örnek 14 — Öncüllü: deflatör ve satın alma gücü
Fiyat endeksinin 100'den 160'a çıktığı bir dönemle ilgili aşağıdakilerden hangileri doğrudur?
I. Fiyatlar genel düzeyi %60 artmıştır.
II. Paranın satın alma gücü %60 azalmıştır.
III. Nominal geliri %60 artan bir hanenin reel geliri değişmemiştir.

A) Yalnız I
B) I ve III
C) I ve II
D) II ve III
E) I, II ve III
---
I doğrudur: 160/100 = 1,6. III doğrudur: 1,6/1,6 = 1.

II yanlıştır: satın alma gücü 100/160 = 0,625'e iner, yani %37,5 azalır; fiyat artış oranı satın alma gücündeki kayıp oranına eşit değildir. **Doğru cevap: B.**
:::

:::dikkat Sık yapılan hata: reelleştirmede çarpmak
Nominal değeri fiyat endeksiyle **çarpmak** fiyat etkisini ayıklamaz, aksine iki kez ekler. Reel değer her zaman nominal/indeks · 100'dür. Kontrol: Fiyatlar artmışsa (indeks > 100) reel değer nominal değerden küçük olmalıdır.
:::

**Sınav ipucu:** Reel değer sorularında oranları bölün, yüzdeleri çıkarmayın. Satın alma gücünü soran şıklarda fiyat artış oranıyla aynı yüzdeyi veren seçenek neredeyse her zaman çeldiricidir.

## 9. Özet Tablo ve Akılda Kalsın

| Konu | Anahtar formül/bilgi |
|---|---|
| Bileşenler | T uzun dönem; S yıl içi sabit periyot; C yıldan uzun değişken; I rastgele |
| Modeller | T + S + C + I (sabit genlik); T · S · C · I (orantılı genlik) |
| Trend | Σt = 0: a = ΣY/n, b = ΣtY/Σt² |
| Hareketli ortalama | Periyot kadar dönem mevsimi giderir; çift k merkezlenir |
| Üssel düzeltme | Fₜ₊₁ = Fₜ + α(Yₜ − Fₜ) |
| Mevsimsel indeks | Toplam 400/1.200; arındırma Y/S; tahmin T · S |
| Laspeyres / Paasche | Σp₁q₀/Σp₀q₀ / Σp₁q₁/Σp₀q₁ |
| Fisher | √(L · P); iki testi sağlar |
| Zincir / taban | Halkaların çarpımı / Iₜ/I_k · 100 |
| Reel değer | Nominal/indeks · 100; satın alma gücü 100/indeks |

:::akilda Akılda kalsın
- Yıl içinde ve düzenli → mevsimsellik; yıllar süren ve düzensiz periyotlu → konjonktür.
- Genlik büyüyorsa çarpımsal model.
- Çift dönemli hareketli ortalama merkezlenir.
- α büyük → hızlı tepki; α küçük → düzgün tahmin.
- Laspeyres q₀, Paasche q₁; Laspeyres yukarı, Paasche aşağı yanlılık eğiliminde.
- Zincirde ve reel hesapta yüzdeler toplanmaz/çıkarılmaz; oranlar çarpılır/bölünür.
- Puan değişimi ≠ yüzde değişim.
:::

**Sınav ipucu:** Bu tablodaki on satır, KPSS A İstatistik testinde bu konudan gelebilecek soruların neredeyse tamamının çözüm anahtarıdır; sınavdan önceki son tekrarda özellikle "oranları çarp/böl" ilkesini gözden geçirin.

## 10. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### Sık görülen soru tipleri

1. **Bileşen tanıma:** Kısa senaryolardan trend, mevsimsellik, konjonktür ya da düzensiz bileşeni seçme.
2. **Model seçimi:** Grafik betimlemesinden toplamsal–çarpımsal karar.
3. **Trend hesabı:** Kodlanmış zamanla a, b ve tahmin.
4. **Hareketli ortalama:** Belirli döneme karşılık gelen değer, merkezleme.
5. **Üssel düzeltme:** Bir ya da iki adımlı tahmin; α'nın yorumu.
6. **Mevsimsel indeks:** Eksik indeks, normalleştirme, arındırma, mevsimsel tahmin.
7. **İndeks hesabı:** Laspeyres, Paasche, Fisher, miktar ve değer indeksleri; ağırlıksız indeksler.
8. **İndeks kuramı:** Yanlılık yönü, testler, zincirleme yöntemin gerekçesi.
9. **Reel hesaplar:** Reel ücret, deflatör, satın alma gücü, reel değişim.

### Stratejiler

- **Birim ve yön kontrolü:** Mevsimsel indeks ve reel değer hesaplarında sonucun gözlenen değerden büyük mü küçük mü olması gerektiğini önceden kestirin.
- **Dört toplam yöntemi:** İndeks sorularında Σp₀q₀, Σp₁q₀, Σp₀q₁, Σp₁q₁ değerlerini bir kez hesaplayın.
- **Toplama tuzağı:** Zincir halkalarını, enflasyon ve büyüme oranlarını toplayan şıkları eleyin.
- **Puan–yüzde ayrımı:** Soru kökünde "puan" mı "yüzde" mi istendiğini işaretleyin.

**Sınav ipucu:** Bu konudaki sayısal soruların çeldiricileri büyük ölçüde öngörülebilir: ters oran, toplama yerine çarpma ya da merkezlemeyi unutma. Sonucunuzu bulduktan sonra bu üç hatanın hangi şıkları ürettiğini görmek, cevabınızın doğruluğunu teyit eder.

:::dayanak Kaynak ve dayanak
Bu anlatım, ÖSYM KPSS A Grubu İstatistik testinin kapsamındaki zaman serileri ve indeks sayıları konuları ile lisans düzeyi İstatistik, Zaman Serileri Analizi ve Ekonomik İstatistik derslerinin standart içeriği esas alınarak özgün olarak hazırlanmıştır. Başlıca dayanaklar: G. E. P. Box ve G. M. Jenkins, Time Series Analysis (durağanlık, fark alma); S. Makridakis, S. Wheelwright ve R. Hyndman, Forecasting: Methods and Applications (klasik ayrıştırma, hareketli ortalamalar, üssel düzeltme, Holt-Winters, doğruluk ölçütleri); I. Fisher, The Making of Index Numbers (1922) ve R. G. D. Allen, Index Numbers in Theory and Practice (indeks formülleri ve testleri); ILO/IMF/OECD/Eurostat/UNECE/Dünya Bankası, Consumer Price Index Manual (2020) (zincirleme indeksler ve harcama ağırlıkları). TÜİK'in TÜFE yöntemine ilişkin ayrıntılar (taban yılı, ağırlık güncelleme takvimi) zaman içinde değişebildiğinden güncel bilgi için TÜİK metaveri belgelerine bakılmalıdır. Örneklerin tamamı özgündür ve sayısal sonuçları hesaplanarak doğrulanmıştır.
:::
