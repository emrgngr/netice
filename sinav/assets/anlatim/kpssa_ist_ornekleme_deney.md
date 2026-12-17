:::bilgi Bu konuda neler öğreneceksiniz?
- Anakütle, örnekleme çerçevesi, örneklem, parametre ve istatistik kavramlarını ayırt etmeyi
- Olasılıklı ve olasılıksız örnekleme yöntemlerini tanımayı ve sınıflandırmayı
- Basit rastgele, tabakalı (orantılı, Neyman, maliyetli optimum), sistematik, küme, çok aşamalı ve PPS örneklemeyi
- Tabakalı ortalama, toplam tahmini ve varyans hesabını
- Ortalama ve oran için örneklem büyüklüğü hesabını, sonlu anakütle düzeltmesini ve tasarım etkisini
- Örnekleme hatası ile örnekleme dışı hataları (kapsam, yanıtlamama, ölçme) ayırt etmeyi
- Fisher'in deney tasarımı ilkelerini; tamamen rastgele, rastgele blok, Latin kare ve faktöriyel tasarımları, serbestlik dereceleriyle birlikte
:::

## 1. Temel Kavramlar: Anakütleden Örnekleme

### Anakütle, çerçeve ve örneklem

**Anakütle (evren, popülasyon)**, hakkında bilgi edinilmek istenen birimlerin tamamıdır: Türkiye'deki tüm haneler, bir fabrikanın bir günde ürettiği tüm parçalar, bir ildeki tüm ilkokul öğrencileri. Anakütleyi betimleyen sayısal değerlere **parametre** denir (μ, σ², P). Parametreler genellikle bilinmez.

**Örneklem**, anakütleden seçilen ve gözlenen alt kümedir. Örneklemden hesaplanan değerlere **istatistik** denir (x̄, s², p̂). İstatistikler parametrelerin **tahmincisi** olarak kullanılır.

**Örnekleme çerçevesi**, seçimin fiilen yapıldığı listedir: adres kayıt sistemi, öğrenci listesi, işletme kayıtları. Çerçevenin hedef anakütleyle tam örtüşmemesi **kapsam (çerçeve) hatası** doğurur. Örneğin sabit telefon rehberi, sabit hattı olmayan haneleri dışarıda bırakır.

**Örnekleme birimi** seçimin yapıldığı birimdir; **gözlem (analiz) birimi** ise ölçümün yapıldığı birimdir. Okullar seçilip öğrenciler ölçülüyorsa örnekleme birimi okul, gözlem birimi öğrencidir.

### Neden örnekleme?

Tam sayım (sayım) her birimi gözler. Örnekleme ise şu nedenlerle tercih edilir:

- **Maliyet ve zaman:** Daha az birim, daha hızlı ve ucuz sonuç.
- **Bozucu testler:** Ampul ömrü, çarpışma testi gibi ölçümlerde birim yok olur; tam sayım imkânsızdır.
- **Kalite:** Az sayıda iyi eğitilmiş anketörle çalışmak, ölçme ve işleme hatalarını tam sayımdakinden daha düşük tutabilir.
- **Sonsuz ya da tanımsız anakütle:** Bir üretim sürecinin gelecekteki çıktıları gibi.

### Olasılıklı ve olasılıksız örnekleme

**Olasılıklı (rastgele) örneklemede** anakütledeki her birimin seçilme olasılığı bilinir ve sıfırdan büyüktür. Bu sayede örnekleme hatası ölçülebilir, güven aralığı kurulabilir. Başlıca türler: basit rastgele, sistematik, tabakalı, küme, çok aşamalı ve büyüklükle orantılı olasılıkla (PPS) örnekleme.

**Olasılıksız örneklemede** seçim olasılıkları bilinmez; genelleme gücü sınırlıdır:

- **Kolayda (uygun) örnekleme:** En kolay ulaşılan birimler alınır.
- **Yargısal (amaçlı) örnekleme:** Araştırmacı uzmanlığına göre "tipik" birimleri seçer.
- **Kota örneklemesi:** Anakütledeki oranlara göre kotalar konur, kotalar araştırmacının seçtiği birimlerle doldurulur.
- **Kartopu örneklemesi:** İlk katılımcılar yeni katılımcıları önerir; ulaşılması zor gruplar için kullanılır.
- **Gönüllü yanıt örneklemesi:** Katılımcılar kendilerini seçer (internet anketleri).

:::ornek Örnek 1 — Vaka: yöntemi tanıma
Bir araştırma şirketi, bir ilin nüfusunda kadınların %51, erkeklerin %49 olduğunu bilmektedir. 500 kişilik ankette anketörlere "255 kadın ve 245 erkekle görüşün" talimatı verilmiş, anketörler bu sayılara ulaşana kadar caddede rastladıkları kişilerle görüşmüştür. Kullanılan yöntem hangisidir?

A) Orantılı tabakalı örnekleme
B) Kota örneklemesi
C) Sistematik örnekleme
D) Küme örneklemesi
E) Basit rastgele örnekleme
---
Cinsiyet oranları korunmuş, ancak her gruptaki kişiler **rastgele değil, anketörün tercihiyle** seçilmiştir. Bu, kota örneklemesidir.

En güçlü çeldirici orantılı tabakalı örneklemedir: Orada da tabaka payları korunur, ama tabaka içindeki seçim bir çerçeveden **rastgele** yapılır. Rastgelelik yoksa yöntem olasılıksızdır. **Doğru cevap: B.**
:::

:::dikkat Sık yapılan hata: kota ile tabakalı örneklemeyi karıştırmak
İki yöntem de anakütleyi gruplara ayırır ve grup paylarını gözetir. Belirleyici soru şudur: **Grup içinde seçim rastgele mi?** Evetse tabakalı (olasılıklı), hayırsa kota (olasılıksız). ÖSYM bu farkı vaka metniyle sorar; metinde "rastgele", "listeden kura ile", "rastgele sayılar tablosu" gibi ifadeleri arayın.
:::

**Sınav ipucu:** Yöntem tanıma sorularında önce "seçim birimi ne?" (birey mi, grup mu) ve "seçim rastgele mi?" sorularını sorun; bu iki soru beş şıktan dördünü çoğu zaman eler.

## 2. Basit Rastgele Örnekleme

### Tanım

N birimlik bir anakütleden n birimlik **her olası alt kümenin** seçilme olasılığının eşit olduğu yönteme **basit rastgele örnekleme (BRÖ)** denir. İadesiz ve sırasız seçimde olası örneklem sayısı **C(N, n)**'dir ve her birinin olasılığı 1/C(N, n)'dir.

Bu tanımın önemli sonucu: Her birimin örnekleme girme (**içerilme**) olasılığı **n/N**'dir. n/N oranına **örnekleme oranı (f)** denir.

Seçim uygulamada kura, rastgele sayılar tablosu ya da bilgisayarda üretilen rastgele sayılarla yapılır.

### İadeli ve iadesiz seçim

- **İadeli seçimde** seçilen birim geri konur; aynı birim birden fazla kez gelebilir. Sıralı iadeli örneklem sayısı Nⁿ'dir.
- **İadesiz seçimde** her birim en çok bir kez seçilir. Uygulamada örnekleme hemen her zaman iadesizdir.

### Tahminciler ve standart hata

Örneklem ortalaması x̄, anakütle ortalaması μ'nün **yansız** tahmincisidir: E(x̄) = μ. Varyansı:

- İadeli seçimde: V(x̄) = σ²/n
- İadesiz seçimde: V(x̄) = (σ²/n) · (N − n)/(N − 1) ≈ (σ²/n)(1 − f)

**(N − n)/(N − 1)** çarpanına **sonlu anakütle düzeltmesi (SAD)** denir. 0 ile 1 arasındadır; n = N olduğunda sıfır olur, çünkü anakütlenin tamamı gözlenmiştir. Örnekleme oranı yaklaşık %5'in altındaysa çarpan 1'e çok yakındır ve genellikle ihmal edilir.

Oran için: p̂ yansızdır ve V(p̂) ≈ P(1 − P)/n · (1 − f).

:::ornek Örnek 2 — İşlem: örneklem sayısı ve içerilme olasılığı
8 birimlik bir anakütleden iadesiz basit rastgele örnekleme ile 3 birim seçilecektir. Olası örneklem sayısı ve belirli bir birimin örnekleme girme olasılığı sırasıyla hangisidir?

A) 56 ve 0,125
B) 336 ve 0,375
C) 56 ve 0,375
D) 24 ve 0,375
E) 512 ve 0,125
---
Sırasız iadesiz seçim sayısı C(8, 3) = 56'dır. Belirli bir birimin içerilme olasılığı n/N = 3/8 = 0,375'tir.

Kontrol: Belirli birimi içeren örneklemler, kalan 7 birimden 2'sinin seçilmesiyle oluşur: C(7, 2) = 21; 21/56 = 0,375. 0,125 değeri tek çekilişteki olasılıktır (1/8); 336 ise sıralı seçim sayısıdır (8 · 7 · 6). **Doğru cevap: C.**
:::

**Sınav ipucu:** "İçerilme olasılığı" soruluyorsa cevap n/N'dir; "tek çekilişte seçilme" soruluyorsa 1/N. SAD sorularında çarpanın 1'den küçük olduğunu, dolayısıyla düzeltilmiş standart hatanın her zaman düzeltmesizden küçük çıktığını kontrol edin.

## 3. Tabakalı Örnekleme

### Mantık

Anakütle, ilgilenilen değişken açısından **kendi içinde homojen, birbirinden farklı** alt gruplara (tabakalara) ayrılır; her tabakadan **bağımsız** basit rastgele örneklem çekilir. Kazançlar:

- Tabaka içi varyans küçük olduğundan tahminler daha hassastır.
- Her alt grup için ayrı tahmin yapılabilir (bölge, gelir grubu).
- Saha örgütlenmesi kolaylaşır.

Tabakalamanın kazancı, **tabakalar arası değişkenliğin** toplam değişkenlik içindeki payı arttıkça büyür. Tabakalama değişkeni, incelenen değişkenle güçlü ilişkili olmalıdır.

### Tahminciler

Tabaka ağırlığı Wₕ = Nₕ/N olmak üzere:

- **Tabakalı ortalama:** ȳₛₜ = ΣWₕȳₕ
- **Tabakalı toplam:** Ŷ = ΣNₕȳₕ = N · ȳₛₜ
- **Varyans (SAD ihmal):** V(ȳₛₜ) = ΣWₕ²Sₕ²/nₕ

Tabakalı ortalama **ağırlıklı** bir ortalamadır; tabaka ortalamalarının basit ortalaması alınmaz.

### Örneklemin tabakalara dağıtımı

| Dağıtım | Kural |
|---|---|
| Eşit | nₕ = n/L |
| Orantılı | nₕ = n · Nₕ/N |
| Neyman (optimum) | nₕ = n · NₕSₕ/ΣNₕSₕ |
| Maliyetli optimum | nₕ ∝ NₕSₕ/√cₕ |

- **Orantılı dağıtımda** örneklem anakütlenin küçük bir kopyasıdır; tabakalı ortalama ham örneklem ortalamasına eşit çıkar ("kendiliğinden ağırlıklı" örneklem).
- **Neyman dağıtımı**, sabit n için varyansı en küçükleyen dağıtımdır. Büyük ve değişken tabakalara daha çok birim verir. Tüm Sₕ eşitse orantılı dağıtıma dönüşür. Sₕ'lerin pilot çalışmadan tahmin edilmesi gerekir.
- **Maliyetli optimumda** birim maliyeti cₕ yüksek tabakaya daha az birim ayrılır.

:::ornek Örnek 3 — İşlem: orantılı dağıtım
Bir üniversitedeki 6.000 öğrencinin 1.200'ü birinci, 1.800'ü ikinci, 3.000'i üçüncü fakültededir. Fakülteler tabaka alınarak orantılı dağıtımla 300 öğrencilik örneklem seçilirse ikinci fakülteden kaç öğrenci seçilir?

A) 60
B) 100
C) 150
D) 90
E) 120
---
nₕ = n · Nₕ/N = 300 · 1.800/6.000 = 90.

Diğer tabakalar: 300 · 1.200/6.000 = 60 ve 300 · 3.000/6.000 = 150; toplam 60 + 90 + 150 = 300 tutar. 100 değeri eşit dağıtımdır (300/3). **Doğru cevap: D.**
:::

:::ornek Örnek 4 — İşlem ve yorum: Neyman ile orantılı dağıtımın farkı
İki tabakalı bir anakütlede N₁ = 500, S₁ = 30; N₂ = 1.500, S₂ = 10'dur. 120 birimlik örneklem Neyman dağıtımıyla paylaştırılırsa birinci tabakaya kaç birim düşer ve bu sayı orantılı dağıtıma göre nasıl değişir?

A) 60; orantılı dağıtımdaki 30'un iki katı
B) 30; orantılı dağıtımla aynı
C) 90; orantılı dağıtımdaki 60'ın 1,5 katı
D) 60; orantılı dağıtımdaki 90'dan az
E) 40; orantılı dağıtımdaki 30'dan fazla
---
NₕSₕ değerleri: 500 · 30 = 15.000 ve 1.500 · 10 = 15.000; toplam 30.000. Neyman: n₁ = 120 · 15.000/30.000 = 60.

Orantılı dağıtımda n₁ = 120 · 500/2.000 = 30 olurdu. Birinci tabaka küçük ama üç kat daha değişken olduğu için Neyman dağıtımı ona iki kat birim ayırır. **Doğru cevap: A.**
:::

:::ornek Örnek 5 — İşlem: tabakalı ortalama ve standart hata
İki tabakada W₁ = 0,25, ȳ₁ = 80, S₁² = 64, n₁ = 20 ve W₂ = 0,75, ȳ₂ = 60, S₂² = 36, n₂ = 60'tır. SAD ihmal edilirse tabakalı ortalama ve varyansı sırasıyla hangisidir?

A) 70 ve 0,5375
B) 65 ve 0,5375
C) 65 ve 1,0
D) 70 ve 0,8
E) 65 ve 2,15
---
ȳₛₜ = 0,25 · 80 + 0,75 · 60 = 20 + 45 = 65. (70, ağırlıksız ortalamadır.)

V(ȳₛₜ) = 0,25² · 64/20 + 0,75² · 36/60 = 0,0625 · 3,2 + 0,5625 · 0,6 = 0,2 + 0,3375 = 0,5375. Standart hata √0,5375 ≈ 0,733'tür. **Doğru cevap: B.**
:::

:::dikkat Sık yapılan hata: varyansta ağırlığın karesini unutmak
Tabakalı ortalamada Wₕ, varyansta **Wₕ²** kullanılır. Ayrıca tabakalar arası farklar varyansa girmez; tabakalı örneklemenin bütün kazancı buradan gelir. Ağırlıksız ortalama ise orantısız dağıtımda yanlı sonuç verir.
:::

**Sınav ipucu:** Dağıtım sorularında önce hangi kuralın istendiğini (orantılı, Neyman, maliyetli) belirleyin; ardından payda toplamını hesaplayın ve sonuçların toplamının n'yi verdiğini kontrol edin. Bu kontrol, işlem hatalarını saniyeler içinde yakalar.

## 4. Sistematik, Küme, Çok Aşamalı ve PPS Örnekleme

### Sistematik örnekleme

Örnekleme aralığı **k = N/n** hesaplanır; 1 ile k arasından rastgele bir başlangıç r seçilir ve r, r + k, r + 2k, … numaralı birimler alınır. j'inci birim r + (j − 1)k'dır.

- **Üstünlükleri:** Uygulaması çok kolaydır; liste ilgilenilen değişkene göre sıralıysa (ör. işletmeler büyüklüğe göre) örneklem listeye yayılır ve **örtük tabakalama** etkisi doğar.
- **Sakıncası:** Liste k ile aynı periyotta tekrarlanan bir örüntü içeriyorsa (dönemsellik) örneklem tümüyle aynı türden birimlere düşebilir. Tek bir rastgele başlangıç olduğundan varyansın yansız tahmini de zordur.

:::ornek Örnek 6 — İşlem: sistematik seçim
840 kayıtlık bir listeden sistematik örnekleme ile 42 kayıt seçilecek, rastgele başlangıç 13 olarak belirlenmiştir. Örnekleme giren onuncu kaydın numarası kaçtır?

A) 180
B) 193
C) 213
D) 203
E) 173
---
k = 840/42 = 20. Seçilenler 13, 33, 53, … olur; onuncu kayıt 13 + 9 · 20 = 193.

13 + 10 · 20 = 213 hesaplayan öğrenci on birinci kaydı bulmuş olur; ilk kayıt başlangıcın kendisi olduğundan aralık (j − 1) kez eklenir. **Doğru cevap: B.**
:::

### Küme örneklemesi

Anakütle doğal gruplara (kümelere) ayrılır: okullar, köyler, apartmanlar. **Kümeler rastgele seçilir** ve seçilen kümelerdeki tüm birimler incelenir (tek aşamalı küme örneklemesi).

- Çerçeve olarak yalnız küme listesi yeterlidir; saha maliyeti düşüktür.
- **İdeal yapı:** Kümeler kendi içinde **heterojen** (anakütlenin minyatürü), birbirine **benzer** olmalıdır. Bu, tabakalı örneklemenin tam tersidir.
- Gerçekte aynı kümedeki birimler birbirine benzer (komşular, sınıf arkadaşları); bu nedenle küme örneklemesi aynı n'deki BRÖ'den genellikle daha az hassastır.

Hassasiyet kaybı **tasarım etkisi (deff)** ile ölçülür: deff = V(küme)/V(BRÖ) ≈ 1 + (m − 1)ρ. Burada m ortalama küme büyüklüğü, ρ küme içi korelasyondur. **Etkin örneklem büyüklüğü** n/deff'tir.

:::ornek Örnek 7 — İşlem: tasarım etkisi
Ortalama 11 haneden oluşan apartmanların küme olarak seçildiği bir araştırmada küme içi korelasyon 0,1'dir. Toplam 800 haneye ulaşılmışsa etkin örneklem büyüklüğü kaçtır?

A) 400
B) 800
C) 1.600
D) 727
E) 80
---
deff = 1 + (11 − 1) · 0,1 = 2. Etkin örneklem 800/2 = 400'dür: küme örneklemi, 400 hanelik basit rastgele örneklem kadar bilgi taşır.

1.600 bulan öğrenci tasarım etkisiyle çarpmıştır; ama deff varyansı büyüttüğü için etkin örneklem küçülür. **Doğru cevap: A.**
:::

### Çok aşamalı örnekleme

Seçilen kümelerin hepsini incelemek yerine onlardan da alt örneklem çekilir: iller → ilçeler → mahalleler → haneler. Her aşamadaki birime sırasıyla birincil, ikincil… örnekleme birimi denir. Ulusal hane araştırmalarında tabakalama ile birlikte kullanılan standart tasarımdır.

### Büyüklükle orantılı olasılıkla (PPS) örnekleme

Büyüklükleri çok farklı birimlerde (işletmeler, köyler), seçilme olasılığı bir büyüklük ölçüsüyle (ciro, nüfus) orantılı tutulur. Eşit olmayan olasılıkların yarattığı yanlılık, her gözlemi içerilme olasılığının tersiyle ağırlıklandıran **Horvitz-Thompson tahmincisiyle** giderilir.

:::dikkat Sık yapılan hata: tabaka ile kümenin homojenlik koşulunu ters çevirmek
Tabakalı örneklemede **her** tabakadan birim seçilir; bu yüzden tabaka içi benzerlik iyidir. Küme örneklemesinde **yalnız bazı** kümeler seçilir; bu yüzden her kümenin anakütleyi yansıtması, yani içten farklı olması istenir. "Kümeler içte homojen olursa verim artar" ifadesi yanlıştır.
:::

**Sınav ipucu:** "Tüm gruplardan seçim" tabakalı, "bazı grupların tamamı" küme, "bazı gruplardan alt seçim" çok aşamalı örneklemedir. Sistematik örneklemede "dönemsellik" kelimesi, yöntemin zayıf noktasını soran şıkta mutlaka geçer.

## 5. Örneklem Büyüklüğünün Belirlenmesi

### Ortalama için

Hata payı E = z · σ/√n eşitliğinden:

**n = (z · σ/E)²**

z güven düzeyine bağlıdır: %90 için 1,645; %95 için 1,96; %99 için 2,576. σ bilinmiyorsa pilot çalışma, önceki araştırmalar ya da değişim aralığı/4 kestirimi kullanılır.

### Oran için

**n = z² · p(1 − p)/E²**

p(1 − p) çarpımı p = 0,5'te en büyük (0,25) değerini alır. Ön bilgi yoksa p = 0,5 alınır; bu en temkinli (en büyük) örneklemi verir. %95 güven ve ±0,05 hata payı için n = 384,16 → **385**.

### Yuvarlama ve sonlu anakütle

- Örneklem büyüklüğü **her zaman yukarı** yuvarlanır; aşağı yuvarlama istenen hata payını aşar.
- Anakütle küçükse: **n = n₀ · N/(N + n₀)** (ya da n = n₀/(1 + n₀/N)). Düzeltilmiş n her zaman n₀'dan küçüktür.

### Etkenlerin yönü

| Etken | n üzerindeki etkisi |
|---|---|
| Güven düzeyi ↑ (z ↑) | n ↑ |
| Varyans ↑ | n ↑ |
| Hata payı E ↑ | n ↓ |
| E yarıya ↓ | n dört katına ↑ |
| N küçük (SAD) | n ↓ |

:::ornek Örnek 8 — İşlem: %99 güvenle ortalama
Standart sapması 12 olan bir değişkenin ortalaması %99 güvenle (z = 2,576) en fazla 2 birim hatayla tahmin edilecektir. Gerekli en küçük örneklem büyüklüğü kaçtır?

A) 238
B) 139
C) 239
D) 144
E) 15
---
n = (2,576 · 12/2)² = 15,456² ≈ 238,89. Yukarı yuvarlanarak 239 bulunur.

238 aşağı yuvarlama hatasıdır; 139 (≈ (1,96 · 6)²) %95 güven katsayısıyla hesaplamaktan, 144 z'yi unutup (12/2)² · 4 gibi karışık işlemlerden gelir. **Doğru cevap: C.**
:::

:::ornek Örnek 9 — İşlem: ön bilgili oran ve sonlu anakütle
Bir ilçede 2.000 çiftçi vardır. Önceki araştırmalar damla sulama kullanım oranının yaklaşık 0,20 olduğunu göstermektedir. Oran %95 güvenle (z = 1,96) ±0,03 hata payıyla tahmin edilecektir. Önce n₀ hesaplanıp ardından n = n₀N/(N + n₀) düzeltmesi uygulanırsa gerekli örneklem kaçtır?

A) 683
B) 1.068
C) 510
D) 385
E) 712
---
n₀ = 1,96² · 0,20 · 0,80/0,03² = 3,8416 · 0,16/0,0009 ≈ 682,95 → 683.

n = 683 · 2.000/(2.000 + 683) = 1.366.000/2.683 ≈ 509,1 → 510.

1.068 değeri p = 0,5 alınarak bulunan n₀'dır; ön bilgi varken kullanılmaz. 683 ise düzeltme yapılmamış değerdir. **Doğru cevap: C.**
:::

**Sınav ipucu:** Örneklem büyüklüğü sorularında üç kontrol yapın: z doğru mu, E paydada karesi alınarak mı kullanıldı, sonuç yukarı mı yuvarlandı? Şıklarda genellikle 96–97 ya da 384–385 gibi "bir eksik" tuzakları bulunur.

## 6. Örnekleme Hataları ve Örnekleme Dışı Hatalar

### Toplam hata

Bir tahminin toplam hatası iki bileşenden oluşur: **örnekleme hatası** (rastgele) ve **örnekleme dışı hatalar** (çoğunlukla sistematik). Ölçüt olarak hata kareler ortalaması kullanılır: **HKO = Varyans + Yanlılık²**.

### Örnekleme hatası

Anakütlenin yalnız bir kısmının gözlenmesinden doğar. Olasılıklı tasarımlarda **standart hata** ile ölçülür, n büyüdükçe √n oranında küçülür, tam sayımda sıfırdır.

### Örnekleme dışı hatalar

- **Kapsam (çerçeve) hatası:** Çerçevenin eksik ya da fazla kapsaması.
- **Yanıtlamama hatası:** Birime ulaşılamaması ya da yanıt reddi (birim yanıtlamama) veya bazı soruların boş bırakılması (madde yanıtlamama). Yanıt vermeyenler sistematik olarak farklıysa yanlılık doğar.
- **Ölçme (yanıt) hatası:** Soru ifadesi, anketör etkisi, sosyal beğenirlik, hatırlama hatası.
- **İşleme hatası:** Kodlama, veri girişi, hesaplama.
- **Seçim yanlılığı:** Gönüllü yanıt, kolayda örnekleme.

Bu hatalar n'ye bağlı değildir; büyük ama yanlı bir örneklem, küçük ama rastgele bir örneklemden kötü sonuç verebilir. Çareleri tasarım düzeyindedir: iyi çerçeve, tekrar ziyaret, anketör eğitimi, ağırlıklandırma, atama (imputation).

:::ornek Örnek 10 — Öncüllü: hata türleri
Aşağıdakilerden hangileri örnekleme dışı hataya örnektir?
I. Seçilen hanelerden bir kısmının görüşmeyi reddetmesi
II. Aynı tasarımla çekilen farklı örneklemlerin farklı ortalamalar vermesi
III. Gelir sorusunda katılımcıların gelirlerini olduğundan düşük beyan etmesi

A) Yalnız I
B) Yalnız II
C) I ve III
D) II ve III
E) I, II ve III
---
I yanıtlamama, III ölçme (yanıt) hatasıdır; ikisi de örnekleme dışıdır. II ise örneklemden örnekleme doğal değişkenliktir; örnekleme hatasının tanımıdır.

E şıkkı tüm hataları aynı torbaya atar; oysa II, standart hatayla ölçülen ve n arttıkça küçülen rastgele bileşendir. **Doğru cevap: C.**
:::

**Sınav ipucu:** "n artırılırsa giderilir" ifadesi yalnız örnekleme hatası için doğrudur. Şıkta yanıtlamama ya da kapsam hatasıyla birlikte bu ifade geçiyorsa yanlış şıktır.

## 7. Deney Tasarımının Temelleri

### Deney ve gözlemsel çalışma

**Deneyde** araştırmacı işlemleri (tedavi, gübre, öğretim yöntemi) birimlere **kendisi atar**. **Gözlemsel çalışmada** ise birimler işlemi kendileri "seçmiş"tir; araştırmacı yalnız gözler (kesitsel, kohort, vaka-kontrol). Gözlemsel çalışmalar **ilişki** gösterir; **karıştırıcı (confounding) değişkenler** nedeniyle nedensellik kurmak zordur. Rastgele atamalı deney, nedensel çıkarımın altın standardıdır.

### Temel terimler

- **Faktör:** Etkisi incelenen bağımsız değişken (gübre türü). **Düzey:** Faktörün aldığı değerler.
- **İşlem (muamele):** Faktör düzeylerinin bir bileşimi.
- **Deney birimi:** İşlemin bağımsız olarak atandığı en küçük birim (parsel, hasta, şube).
- **Yanıt (bağımlı) değişkeni:** Ölçülen sonuç (verim).
- **Deneysel hata:** Aynı işlemi alan birimler arasındaki açıklanamayan değişkenlik.

### Fisher'in üç ilkesi

1. **Rastgeleleştirme:** İşlemler birimlere rastgele atanır; bilinmeyen karıştırıcıları ortalama olarak dengeler ve geçerli hata tahmini sağlar.
2. **Tekrarlama:** Her işlem birden fazla birimde denenir; deneysel hatanın tahmini ve hassasiyet için gereklidir.
3. **Yerel kontrol (bloklama):** Benzer birimler bloklarda toplanır; bilinen bir değişkenlik kaynağı hata teriminden ayrılır.

Bunlara ek olarak klinik deneylerde **kontrol grubu**, **plasebo** ve **körleme** (tek kör, çift kör) yanlılığı azaltır.

:::dikkat Sık yapılan hata: sözde tekrar (pseudoreplication)
İşlem şubelere atanmışsa deney birimi şubedir; şubedeki 30 öğrenci 30 bağımsız tekrar değildir. Öğrencileri bağımsız gözlem sayan analiz serbestlik derecesini şişirir, standart hatayı küçültür ve olmayan farkları "anlamlı" gösterir.
:::

**Sınav ipucu:** "Nedensellik", "karıştırıcı", "rastgele atama" kelimeleri birlikte geçiyorsa soru deney–gözlem ayrımını ölçüyordur; doğru şık neredeyse her zaman rastgele atamanın karıştırıcıları dengelediğini söyler.

## 8. Temel Deney Tasarımları

### Tamamen rastgele tasarım (TRT)

Deney birimleri homojen kabul edilir; t işlem toplam N birime tümüyle rastgele atanır. Analiz tek yönlü varyans analizidir.

| Kaynak | sd |
|---|---|
| İşlem | t − 1 |
| Hata | N − t |
| Toplam | N − 1 |

F = KOₙ/KOₕ = [KTₙ/(t − 1)]/[KTₕ/(N − t)]; F(t − 1, N − t) tablo değeriyle karşılaştırılır.

:::ornek Örnek 11 — İşlem: ANOVA tablosu
Tamamen rastgele tasarımda 5 işlem, her birinde 4 tekrarla denenmiştir. İşlem kareler toplamı 60, hata kareler toplamı 75 ise F istatistiği kaçtır?

A) 0,8
B) 4
C) 12
D) 3
E) 2,4
---
N = 20; işlem sd = 4, hata sd = 20 − 5 = 15. KOₙ = 60/4 = 15, KOₕ = 75/15 = 5; F = 15/5 = 3.

0,8 değeri kareler toplamlarını doğrudan oranlamaktan (60/75), 12 ise işlem KT'yi hata KO'ya bölmekten (60/5) gelir. **Doğru cevap: D.**
:::

### Rastgele blok tasarımı (RBT)

Birimler bilinen bir karıştırıcıya göre (toprak verimliliği, yaş grubu, makine) homojen bloklara ayrılır; **her blokta her işlem bir kez** yer alır ve atama **blok içinde** rastgele yapılır. Blok etkisi hata teriminden çıkarıldığı için işlem karşılaştırması daha hassastır.

| Kaynak | sd |
|---|---|
| İşlem | t − 1 |
| Blok | b − 1 |
| Hata | (t − 1)(b − 1) |
| Toplam | tb − 1 |

Eşleştirilmiş t testi, iki işlemli rastgele blok tasarımının özel hâlidir.

### Latin kare tasarımı

İki karıştırıcı (satır ve sütun) aynı anda kontrol edilir; p işlem p × p karede her satır ve sütunda bir kez yer alır. Hata sd = (p − 1)(p − 2). Örneğin 4 × 4 Latin karede hata sd = 3 · 2 = 6.

### Faktöriyel tasarım

İki ya da daha çok faktörün **tüm düzey bileşimleri** denenir. a × b faktöriyelde ab işlem vardır; r tekrarla abr deney birimi gerekir. 2ᵏ tasarımda 2ᵏ işlem bileşimi bulunur.

- **Ana etki:** Bir faktörün, diğerinin düzeyleri üzerinden ortalama etkisi.
- **Etkileşim:** Bir faktörün etkisinin diğer faktörün düzeyine göre değişmesi. Etkileşim grafiğinde çizgiler paralel değildir.
- Etkileşimin sınanabilmesi için tekrar gerekir (r ≥ 2).
- Faktör sayısı arttıkça bileşim sayısı üstel büyüdüğünden **kesirli faktöriyel (2ᵏ⁻ᵖ)** tasarımlar kullanılır; bedeli etkilerin karışmasıdır (aliasing).

:::ornek Örnek 12 — Tablo yorumu: etkileşim
İki faktörlü bir deneyde hücre ortalamaları şöyledir: A₁B₁ = 20, A₁B₂ = 30, A₂B₁ = 25, A₂B₂ = 45. Buna göre aşağıdakilerden hangisi doğrudur?

A) B'nin etkisi A'nın düzeyinden bağımsızdır.
B) A'nın ana etkisi sıfırdır.
C) B'nin etkisi A₁'de 10, A₂'de 20 olduğundan etkileşim vardır.
D) Hücre ortalamalarından etkileşim hakkında bilgi edinilemez.
E) B'nin ana etkisi 25'tir.
---
B₁'den B₂'ye geçiş A₁'de 30 − 20 = 10, A₂'de 45 − 25 = 20 artış sağlar; B'nin etkisi A'ya göre değiştiği için etkileşim vardır (çizgiler paralel değil).

Ana etkiler: A = (25 + 45)/2 − (20 + 30)/2 = 35 − 25 = 10; B = (30 + 45)/2 − (20 + 25)/2 = 37,5 − 22,5 = 15. Etkileşim etkisi (20 − 10)/2 = 5'tir. A'nın ana etkisi sıfır değildir; B'nin ana etkisi 25 değil 15'tir. **Doğru cevap: C.**
:::

:::ornek Örnek 13 — İşlem: serbestlik dereceleri
4 işlemin 6 blokta denendiği rastgele blok tasarımı ile 4 × 4 Latin kare tasarımının hata serbestlik dereceleri sırasıyla hangisidir?

A) 15 ve 6
B) 20 ve 9
C) 18 ve 6
D) 15 ve 9
E) 23 ve 15
---
Rastgele blok: (t − 1)(b − 1) = 3 · 5 = 15. Latin kare: (p − 1)(p − 2) = 3 · 2 = 6.

20 değeri blok etkisini ayırmadan N − t = 24 − 4 hesaplamaktan, 9 ise Latin karede yalnız satır ya da sütunu düşüp (p − 1)² almaktan gelir. **Doğru cevap: A.**
:::

**Sınav ipucu:** Serbestlik derecesi sorularında önce toplam sd'yi (gözlem sayısı − 1) yazın, sonra her kontrol edilen kaynak için düzey − 1 çıkarın; kalan hata sd'sidir. Bu yöntem tüm tasarımlarda formül ezberinden daha güvenlidir.

## 9. Özet Tablo ve Akılda Kalsın

| Yöntem/kavram | Anahtar bilgi |
|---|---|
| Basit rastgele | İçerilme n/N; C(N, n) örneklem; V(x̄) = σ²/n · SAD |
| Tabakalı | ȳₛₜ = ΣWₕȳₕ; V = ΣWₕ²Sₕ²/nₕ; tabaka içte homojen |
| Orantılı / Neyman | nₕ ∝ Nₕ / nₕ ∝ NₕSₕ |
| Sistematik | k = N/n; dönemsellik riski |
| Küme | Küme içte heterojen; deff = 1 + (m − 1)ρ |
| Örneklem büyüklüğü | (zσ/E)²; z²p(1 − p)/E²; yukarı yuvarla |
| Hatalar | Örnekleme (n ile azalır) / örnekleme dışı (azalmaz) |
| Fisher ilkeleri | Rastgeleleştirme, tekrarlama, yerel kontrol |
| Hata sd | TRT N − t; RBT (t − 1)(b − 1); Latin (p − 1)(p − 2) |
| Faktöriyel | ab işlem; etkileşim; 2ᵏ bileşim |

:::akilda Akılda kalsın
- Rastgelelik yoksa yöntem olasılıksızdır: kota ≠ tabakalı.
- Tabaka içte homojen, küme içte heterojen.
- Neyman: büyük ve değişken tabakaya çok birim; Sₕ eşitse orantılı.
- Hata payı yarıya → n dört katına; sonuç her zaman yukarı yuvarlanır.
- Örnekleme dışı hata n ile azalmaz; tam sayımda da vardır.
- Deney birimi, işlemin atandığı birimdir; nedensellik için rastgele atama gerekir.
- Toplam sd − kontrol edilen kaynakların sd'leri = hata sd.
:::

**Sınav ipucu:** Bu tabloyu son tekrar sayfası olarak kullanın; KPSS A İstatistik testinde örnekleme ve deney tasarımı soruları genellikle bu satırlardan birinin doğrudan uygulamasıdır.

## 10. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### Sık görülen soru tipleri

1. **Yöntem tanıma (vaka):** Bir araştırma senaryosu verilir, yöntemin adı sorulur. Seçim birimi ve rastgelelik iki anahtar sorudur.
2. **Dağıtım hesabı:** Orantılı, Neyman ya da maliyetli dağıtımla bir tabakaya düşen birim sayısı.
3. **Tabakalı tahmin:** Ağırlıklı ortalama, toplam ve varyans.
4. **Sistematik seçim:** k ve j'inci birimin numarası.
5. **Örneklem büyüklüğü:** Ortalama, oran, SAD; etkenlerin yönünü soran öncüllü sorular.
6. **Hata türleri:** Kapsam, yanıtlamama, ölçme, seçim yanlılığı; "hangisi n ile azalır?"
7. **Deney tasarımı kavramları:** Fisher ilkeleri, deney birimi, körleme, karıştırıcı.
8. **ANOVA iskeleti:** Serbestlik dereceleri, KO ve F hesabı.
9. **Etkileşim yorumu:** Hücre ortalamaları tablosundan ana etki ve etkileşim.

### Stratejiler

- **Toplam kontrolü:** Dağıtılan nₕ'lerin toplamı n'yi, sd'lerin toplamı toplam sd'yi vermelidir.
- **Yön kontrolü:** SAD ve deff sonrasında sonucun büyüyüp küçülmesi gereken yönü önceden kestirin; ters yöndeki şıkları eleyin.
- **Kelime avı:** "Rastgele", "tüm tabakalardan", "seçilen kümelerin tamamı", "her k'ıncı" ifadeleri yöntemi ele verir.
- **Olumsuz köklere dikkat:** "Hangisi yanlıştır/değildir" sorularında her şıkkı ayrı ayrı doğru–yanlış diye işaretleyin.

**Sınav ipucu:** Bu konudaki sayısal soruların çoğu tek formülle çözülür; zaman kaybı formül seçiminde yaşanır. Soruyu okurken "hangi formül?" kararını ilk 15 saniyede verin, işlemi sonra yapın.

:::dayanak Kaynak ve dayanak
Bu anlatım, ÖSYM KPSS A Grubu İstatistik testinin kapsamındaki örnekleme ve deney tasarımı konuları ile lisans düzeyi Örnekleme Teorisi ve Deney Tasarımı derslerinin standart içeriği esas alınarak özgün olarak hazırlanmıştır. Başlıca dayanaklar: W. G. Cochran, Sampling Techniques (3. baskı, 1977) — basit rastgele, tabakalı (orantılı, Neyman ve maliyetli optimum dağıtım), sistematik, küme ve çok aşamalı örnekleme; L. Kish, Survey Sampling (1965) — tasarım etkisi; D. G. Horvitz ve D. J. Thompson (1952) — eşit olmayan olasılıklı örneklemede tahmin; R. M. Groves ve diğerleri, Survey Methodology — toplam araştırma hatası; R. A. Fisher, The Design of Experiments (1935) ve D. C. Montgomery, Design and Analysis of Experiments — deney tasarımı ilkeleri ve temel tasarımlar. ÖSYM'nin konu bazlı resmî soru dağılımı yayımlanmadığından konu ağırlıkları geçmiş sınav içerikleri ve ders kitapları dikkate alınarak belirlenmiştir. Örneklerin tamamı özgündür ve sayısal sonuçları hesaplanarak doğrulanmıştır.
:::
