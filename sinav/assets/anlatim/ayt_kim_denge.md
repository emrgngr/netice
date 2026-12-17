:::bilgi Bu konuda neler öğreneceksiniz?
- Dinamik denge kavramı; fiziksel ve kimyasal denge, homojen ve heterojen denge
- Denge kurulmasının koşulları ve ileri–geri hız grafiği
- Derişimler cinsinden denge sabiti (Kc) ve kısmi basınçlar cinsinden denge sabiti (Kp)
- Kp = Kc(RT)^Δn bağıntısı ve kısmi basınç–mol kesri ilişkisi
- Denge sabitinin ters çevirme, katsayı değiştirme ve toplama ile dönüşümü
- Tepkime oranı (Q) ile tepkimenin yönüne karar verme
- Başlangıç–değişim–denge tablosuyla hesaplama, ayrışma yüzdesi
- Le Chatelier ilkesi: derişim, hacim/basınç, soy gaz, sıcaklık ve katalizör etkileri
- Denge grafiklerini (derişim–zaman, hız–zaman, K–sıcaklık) yorumlama
:::

Kimyasal denge, AYT Kimyanın en çok işlem isteyen konularından biridir ve asit–baz dengesi ile çözünürlük dengesinin de temelidir. Bu konuda başarılı olmak için iki beceri gerekir: denge ifadesini hatasız yazmak ve başlangıç–değişim–denge tablosunu düzenli kurmak. Le Chatelier ilkesi ise sözel görünse de aslında Q ile K'nin karşılaştırılmasıdır; bu bakışla öğrenildiğinde ezber gerektirmez. Bu anlatımda tepkime hızları konusunda öğrendiğiniz ileri ve geri hız kavramlarını kullanacağız.

## 1. Dinamik Denge Kavramı

### Denge nasıl kurulur?

Kapalı bir kaba yalnızca girenler konulduğunda başlangıçta yalnızca ileri tepkime gerçekleşir; ürün olmadığı için geri tepkimenin hızı sıfırdır. Girenler harcandıkça ileri hız azalır, ürünler biriktikçe geri hız artar. İki hız eşitlendiği anda **kimyasal denge** kurulur.

Dengenin özellikleri:

- İleri tepkime hızı = geri tepkime hızı.
- Tepkimeler durmaz; denge **dinamiktir**. Moleküler düzeyde dönüşüm sürer.
- Renk, basınç, derişim, kütle gibi gözlenebilir (makroskobik) özellikler sabittir.
- Derişimler sabittir; ama girenlerin ve ürünlerin derişimleri **birbirine eşit olmak zorunda değildir.**
- Aynı sıcaklıkta aynı denge, girenlerden ya da ürünlerden başlanarak kurulabilir.

### Denge koşulları ve türleri

Denge için sistem **kapalı** olmalı ve **sıcaklık sabit** olmalıdır. Ağzı açık kapta gaz ürün kaçarsa geri tepkime gerçekleşemez. Ayrıca tepkime tersinir olmalıdır; yanma gibi tek yönlü kabul edilen tepkimelerde denge incelenmez.

| Tür | Tanım | Örnek |
|---|---|---|
| Fiziksel denge | Madde kimliği değişmez, hâl değişir | H₂O(s) ⇌ H₂O(g), I₂(k) ⇌ I₂(g) |
| Kimyasal denge | Yeni maddeler oluşur | N₂ + 3H₂ ⇌ 2NH₃ |
| Homojen denge | Tüm türler aynı fazda | H₂(g) + I₂(g) ⇌ 2HI(g) |
| Heterojen denge | Farklı fazlarda türler var | CaCO₃(k) ⇌ CaO(k) + CO₂(g) |

:::ornek Örnek 1 — Hız–zaman grafiği yorumu
Kapalı bir kaba yalnızca X₂ ve Y₂ gazları konularak X₂(g) + Y₂(g) ⇌ 2XY(g) tepkimesi başlatılıyor ve t₁ anında denge kuruluyor. Bu süreçle ilgili

I. t = 0 anında geri tepkime hızı sıfırdır.
II. 0–t₁ aralığında ileri tepkime hızı azalır, geri tepkime hızı artar.
III. t₁ anından sonra X₂, Y₂ ve XY derişimleri birbirine eşittir.

yargılarından hangileri doğrudur?

A) Yalnız I
B) Yalnız III
C) I ve II
D) II ve III
E) I, II ve III
---
Başlangıçta XY olmadığı için geri hız sıfırdır (I doğru). Girenler azaldıkça ileri hız düşer, ürün arttıkça geri hız yükselir (II doğru). Dengede derişimler sabittir, eşit olması gerekmez (III yanlış). **Cevap C.**
:::

**Sınav ipucu:** Öncüllü denge sorularında "eşit" ve "sabit" kelimelerinin yerini kontrol edin. Dengede eşit olan hızlardır, sabit olan derişimlerdir.

## 2. Denge Sabiti: Kc ve Kp

### Kc ifadesinin yazılışı

aA + bB ⇌ cC + dD dengesi için **derişimler cinsinden denge sabiti**:

Kc = [C]ᶜ · [D]ᵈ / ([A]ᵃ · [B]ᵇ)

Kurallar:
- Ürünler paya, girenler paydaya yazılır.
- Katsayılar **üs** olur; çarpan olarak yazılmaz.
- Saf katılar (k) ve saf sıvılar (s) ifadeye girmez; derişimleri sabit kabul edilir.
- Gazlar (g) ve sulu çözeltideki türler (suda) ifadeye girer.
- Bir tepkimenin denge ifadesi mekanizmadan bağımsızdır; hız ifadesinden farklı olarak her zaman net denklemin katsayılarıyla yazılır.

### Kp ve kısmi basınç

Gaz içeren dengelerde denge sabiti gazların kısmi basınçlarıyla da yazılabilir:

Kp = P(C)ᶜ · P(D)ᵈ / (P(A)ᵃ · P(B)ᵇ)

Kısmi basınç Dalton yasasıyla bulunur: Pᵢ = Xᵢ · P(toplam). Burada Xᵢ, o gazın mol kesridir. Kp ifadesine yalnız gazlar girer.

### Kp ile Kc arasındaki ilişki

İdeal gaz denkleminden P = (n/V)·RT = [ ]·RT olduğundan:

Kp = Kc · (RT)^Δn

- Δn = gaz ürünlerin katsayıları toplamı − gaz girenlerin katsayıları toplamı.
- R = 0,082 L·atm·mol⁻¹·K⁻¹; T kelvin cinsindendir.
- Δn = 0 ise Kp = Kc.
- Δn > 0 ise (RT > 1 olan bütün olağan sıcaklıklarda) Kp > Kc; Δn < 0 ise Kp < Kc.

:::ornek Örnek 2 — Denge ifadesi yazma
2NaHCO₃(k) ⇌ Na₂CO₃(k) + CO₂(g) + H₂O(g) tepkimesi için Kc ve Kp ifadeleri aşağıdakilerin hangisinde doğru verilmiştir?

A) Kc = [Na₂CO₃][CO₂][H₂O] / [NaHCO₃]² ; Kp = P(CO₂)·P(H₂O)
B) Kc = [CO₂][H₂O] ; Kp = P(CO₂)·P(H₂O)
C) Kc = [CO₂][H₂O] / [NaHCO₃]² ; Kp = P(CO₂)·P(H₂O)
D) Kc = [CO₂] ; Kp = P(CO₂)
E) Kc = 1 / ([CO₂][H₂O]) ; Kp = 1 / (P(CO₂)·P(H₂O))
---
NaHCO₃ ve Na₂CO₃ katıdır; ifadelere girmez. Su bu tepkimede gaz hâlinde oluştuğu için ifadede yer alır. Paydada hiçbir tür kalmaz: Kc = [CO₂][H₂O], Kp = P(CO₂)·P(H₂O). **Cevap B.**

Suyun fazına dikkat: H₂O(s) olsaydı ifadeye girmezdi ve doğru cevap yalnız CO₂'yi içeren seçenek olurdu.
:::

:::ornek Örnek 3 — Kp ile Kc dönüşümü
N₂(g) + 3H₂(g) ⇌ 2NH₃(g) tepkimesinin 500 K'deki Kc değeri 1681'dir. Bu sıcaklıkta Kp değeri kaçtır? (R = 0,082 L·atm·mol⁻¹·K⁻¹)

A) 0,5
B) 1
C) 41
D) 82
E) 1681
---
Δn = 2 − 4 = −2. RT = 0,082 × 500 = 41; (RT)² = 1681. Kp = Kc · (RT)⁻² = 1681 / 1681 = 1. **Cevap B.**

Δn'in işaretini ters alan öğrenci Kc'yi 1681 ile çarpar ve çok büyük bir sayı bulur. Δn negatifken Kp'nin Kc'den küçük çıkması gerektiğini hatırlamak hızlı bir denetimdir.
:::

**Sınav ipucu:** Denge ifadesi sorularında her türün yanına önce fazını yazın, (k) ve (s) olanların üzerini çizin. Sonra ürünleri paya, girenleri paydaya, katsayıları üsse taşıyın. Kp istenmişse sulu türler de çıkar; yalnız gazlar kalır.

## 3. Denge Sabitinin Anlamı ve Dönüşümleri

### K'nin büyüklüğü neyi gösterir?

- K ≫ 1 (ör. 10¹⁰): Dengede ürünler baskındır; tepkime büyük ölçüde tamamlanır.
- K ≪ 1 (ör. 10⁻¹⁰): Dengede girenler baskındır; tepkime çok az ilerler.
- K ≈ 1: Girenler ve ürünler karşılaştırılabilir miktardadır.

K, tepkimenin ne kadar **ilerlediğini** gösterir, ne kadar **hızlı** ilerlediğini göstermez. Çok büyük K'li bir tepkime, aktifleşme enerjisi yüksekse son derece yavaş olabilir.

K yalnızca **sıcaklıkla** değişir. Derişim, basınç, hacim, katalizör ve soy gaz eklenmesi K'yi değiştirmez; bunlar yalnızca denge konumunu (ya da dengeye ulaşma süresini) etkiler.

### Dönüşüm kuralları

| İşlem | Yeni denge sabiti |
|---|---|
| Tepkime ters çevrilir | 1/K |
| Katsayılar n ile çarpılır | Kⁿ |
| Katsayılar 2'ye bölünür | √K |
| Tepkimeler toplanır | K₁ · K₂ |
| Bir tepkime çıkarılır (ters çevirip toplama) | K₁ / K₂ |

Bu kurallar, Hess yasasında ΔH'lerle yapılan işlemlerin denge sabitindeki karşılığıdır: ΔH'ler toplanırken K'ler çarpılır; ΔH bir sayıyla çarpılırken K o sayının kuvvetine yükseltilir.

:::ornek Örnek 4 — Sabitlerin birleştirilmesi
Aynı sıcaklıkta

2A(g) + B(g) ⇌ 2C(g)  K₁ = 16
C(g) ⇌ D(g)  K₂ = 0,5

veriliyor. Buna göre D(g) ⇌ A(g) + ½B(g) tepkimesinin denge sabiti kaçtır?

A) 1/32
B) 1/8
C) 1/2
D) 2
E) 8
---
Hedefe ulaşmak için birinci tepkime 2'ye bölünür (A + ½B ⇌ C, sabit √16 = 4) ve ikinci tepkimeyle toplanır (A + ½B ⇌ D, sabit 4 × 0,5 = 2). Hedef tepkime bunun tersidir: 1/2. **Cevap C.**

Adımları sırayla yazmak işaret hatalarını önler: bölme → karekök, toplama → çarpma, ters çevirme → 1/K.
:::

:::dikkat Sık yapılan hata: katsayı değişimini K'ye çarpan olarak uygulamak
Tepkime 2 ile çarpılınca K'nin iki katı değil karesi alınır. Bunun nedeni, katsayıların denge ifadesinde üs olarak yer almasıdır: her terimin üssü iki katına çıkınca ifadenin tamamı kareye yükselir. Aynı şekilde tepkimeyi yarıya bölmek K'yi yarıya indirmez, karekökünü alır.
:::

**Sınav ipucu:** Birden fazla dönüşüm içeren sorularda K'yi her adımda sayısal olarak güncellemek yerine sonunda tek ifade yazın (ör. 1/√(K₁·K₂)); karekök ve ters alma sırası karışmaz.

## 4. Tepkime Oranı (Q) ve Tepkimenin Yönü

Sistem dengede olmayabilir. Herhangi bir anda derişimler denge ifadesine yazılırsa **tepkime oranı Q** elde edilir. Q'nun K ile karşılaştırılması tepkimenin hangi yöne ilerleyeceğini söyler:

- **Q < K:** Ürünler dengedekinden az; tepkime **ileri** yönde yürür.
- **Q > K:** Ürünler dengedekinden fazla; tepkime **geri** yönde yürür.
- **Q = K:** Sistem dengededir.

Q kavramı, Le Chatelier ilkesinin sayısal açıklamasıdır. Dengedeki bir sisteme ürün eklemek Q'yu büyütür, Q > K olur ve sistem geri yöne kayar. Bu bakış özellikle "hacim değişimi" ve "seyrelme" sorularında sözel ezberden daha güvenilirdir.

:::ornek Örnek 5 — Q ile yön tayini
Belirli bir sıcaklıkta 2NO(g) + Cl₂(g) ⇌ 2NOCl(g) tepkimesinin Kc değeri 50'dir. 1 litrelik bir kapta aynı sıcaklıkta 0,2 mol NO, 0,1 mol Cl₂ ve 0,4 mol NOCl bulunduğu bir anda aşağıdakilerden hangisi doğrudur?

A) Q = 20; tepkime geri yönde yürür.
B) Q = 40; sistem dengededir.
C) Q = 40; tepkime ileri yönde yürür.
D) Q = 80; tepkime geri yönde yürür.
E) Q = 80; tepkime ileri yönde yürür.
---
Q = [NOCl]² / ([NO]²[Cl₂]) = (0,4)² / ((0,2)² × 0,1) = 0,16 / 0,004 = 40. Q < Kc olduğu için tepkime ileri yönde yürür; NOCl artar. **Cevap C.**

Karesini almayı unutan öğrenci 0,4/(0,2 × 0,1) = 20 bulur ve yönü de yanlış belirler.
:::

**Sınav ipucu:** "Sistem dengede midir, değilse hangi yöne gider?" sorularında Q'yu hesapladıktan sonra şu cümleyi kurun: "Q küçükse ürün eksik, ürün yönüne gider." Böylece yön asla karışmaz.

## 5. Denge Hesaplamaları

### Başlangıç–değişim–denge tablosu

Denge hesaplarının neredeyse tamamı aynı tabloyla çözülür:

1. Başlangıç miktarlarını yazın (mol ya da derişim; gerekirse derişime çevirin).
2. Değişimi bir bilinmeyenle (x) ve katsayılara göre yazın: girenlerde −, ürünlerde +.
3. Denge satırını toplayın.
4. Denge değerlerini K ifadesine yerleştirip x'i çözün.

**Δn ≠ 0** ise mol sayılarını doğrudan K ifadesine koymak yanlış sonuç verir; mutlaka hacme bölünür. **Δn = 0** ise hacim sadeleşir ve mol sayılarıyla çalışmak serbesttir.

İfade tam kare oluşturuyorsa (ör. Kc = (2x)²/(a − x)²) iki tarafın karekökünü almak ikinci dereceden denklem çözmekten kurtarır.

:::ornek Örnek 6 — Dengedeki miktarlardan K
2 litrelik kapalı bir kaba 0,6 mol SO₃ konuluyor. Sabit sıcaklıkta 2SO₃(g) ⇌ 2SO₂(g) + O₂(g) dengesi kurulduğunda kapta 0,2 mol O₂ bulunuyor. Bu sıcaklıkta Kc kaçtır?

A) 0,1
B) 0,2
C) 0,4
D) 0,8
E) 1,6
---
0,2 mol O₂ için 0,4 mol SO₃ harcanır ve 0,4 mol SO₂ oluşur. Dengede SO₃ = 0,2 mol, SO₂ = 0,4 mol, O₂ = 0,2 mol. Derişimler: 0,1 M, 0,2 M, 0,1 M.

Kc = [SO₂]²[O₂] / [SO₃]² = (0,2)² × 0,1 / (0,1)² = 0,004/0,01 = 0,4. **Cevap C.**

Mol sayılarıyla hesaplayan öğrenci (0,16 × 0,2)/0,04 = 0,8 bulur; Δn = 1 olduğu için bu yanlıştır.
:::

:::ornek Örnek 7 — Tam kare yöntemi
1 litrelik bir kapta 1 mol CO ve 1 mol H₂O gazları konuluyor. Sabit sıcaklıkta CO(g) + H₂O(g) ⇌ CO₂(g) + H₂(g) tepkimesinin Kc değeri 9 olduğuna göre dengede kaç mol H₂ bulunur?

A) 0,25
B) 0,50
C) 0,60
D) 0,75
E) 0,90
---
Dengede CO = H₂O = 1 − x, CO₂ = H₂ = x. Kc = x² / (1 − x)² = 9. Karekök: x/(1 − x) = 3, x = 3 − 3x, x = 0,75. **Cevap D.**

Denetim: (0,75)² / (0,25)² = 0,5625/0,0625 = 9. Δn = 0 olduğu için hacim sadeleşir; kap 1 L olmasa da sonuç aynı olurdu.
:::

:::ornek Örnek 8 — Basınçlarla denge ve ayrışma yüzdesi
Sabit hacim ve sıcaklıktaki bir kapta yalnız PCl₅ varken basınç 1,5 atm'dir. PCl₅(g) ⇌ PCl₃(g) + Cl₂(g) dengesi kurulduğunda toplam basınç 2,1 atm oluyor. Buna göre PCl₅'in ayrışma yüzdesi ve Kp aşağıdakilerin hangisinde doğru verilmiştir?

A) %40 ; 0,4
B) %40 ; 0,6
C) %60 ; 0,4
D) %60 ; 0,9
E) %30 ; 0,36
---
PCl₅'in basıncındaki azalma x: toplam = 1,5 − x + x + x = 1,5 + x = 2,1, x = 0,6 atm. Ayrışma yüzdesi = 0,6/1,5 × 100 = %40. Dengede P(PCl₅) = 0,9, P(PCl₃) = P(Cl₂) = 0,6 atm. Kp = 0,36/0,9 = 0,4. **Cevap A.**
:::

:::dikkat Sık yapılan hata: mol sayısını derişim gibi kullanmak
"Kap 2 litre" bilgisi soruda süs için verilmez. Δn ≠ 0 olan bir tepkimede mol sayılarıyla K hesaplanırsa sonuç hacmin bir kuvvetiyle çarpılmış olur. Güvenli alışkanlık: tabloyu mol cinsinden kurun, ama K ifadesine yazmadan önce her değeri hacme bölün. Sadece Δn = 0 olduğunda bu adımı atlayabilirsiniz.
:::

**Sınav ipucu:** Tabloyu kurduktan sonra denge satırında negatif bir değer çıkıyorsa yön yanlıştır; Q'yu hesaplayıp tepkimenin gerçekten hangi yöne ilerlediğini yeniden belirleyin.

## 6. Le Chatelier İlkesi

**Le Chatelier ilkesi:** Dengedeki bir sisteme dışarıdan bir etki yapıldığında sistem, bu etkiyi azaltacak yönde kayarak yeni bir denge kurar. Etkiyi tamamen değil, **kısmen** giderir.

### Derişim değişimi

- Girenlerden biri eklenirse ya da ürünlerden biri uzaklaştırılırsa denge **ileri** kayar.
- Ürünlerden biri eklenirse ya da girenlerden biri uzaklaştırılırsa denge **geri** kayar.
- Saf katı ya da saf sıvı eklemek/uzaklaştırmak (yeterli miktar kaldıkça) dengeyi etkilemez.
- Bir türü çöktürerek ya da başka bir tepkimeyle ortamdan almak, onu uzaklaştırmakla aynı etkiyi yapar.

Derişim–zaman grafiğinde eklenen tür **ani bir sıçrama** yapar, sonra azalarak yeni denge değerine yerleşir; bu değer eski değerinden büyüktür. Diğer türler ani değil, yavaş değişir. K değişmez.

:::ornek Örnek 9 — Renk ve denge
Kapalı bir kapta CoCl₄²⁻(suda, mavi) + 6H₂O(s) ⇌ Co(H₂O)₆²⁺(suda, pembe) + 4Cl⁻(suda) dengesi kuruludur. Sabit sıcaklıkta çözeltiye derişik HCl eklenirse aşağıdakilerden hangisi gözlenir?

A) Denge ileri kayar, çözelti pembeleşir.
B) Denge geri kayar, çözelti maviye döner.
C) Denge kaymaz, renk değişmez.
D) Denge geri kayar, K küçülür.
E) Denge ileri kayar, K büyür.
---
HCl, ürünlerden biri olan Cl⁻ iyonunun derişimini artırır; sistem Cl⁻'yi harcamak için geri yöne kayar ve mavi CoCl₄²⁻ artar. Sıcaklık değişmediğinden K sabit kalır. **Cevap B.**
:::

### Hacim ve basınç değişimi

Sabit sıcaklıkta kabın hacmi küçültülürse (basınç artırılırsa) denge **gaz mol sayısının az olduğu** yöne kayar; hacim büyütülürse gaz mol sayısının fazla olduğu yöne kayar. Gaz mol sayısı her iki tarafta eşitse (Δn = 0) denge kaymaz. Hesaplarken yalnızca gazların katsayıları sayılır.

Önemli ayrıntı: Hacim yarıya indiğinde denge kaysa da kaymasa da bütün gaz derişimleri ilk anda iki katına çıkar. Denge kayması bu artışın bir kısmını geri alır, tamamını değil.

### Soy gaz eklenmesi

- **Sabit hacimde:** Toplam basınç artar ama tepkimeye giren gazların kısmi basınçları ve derişimleri değişmez; denge kaymaz.
- **Sabit basınçta (pistonlu kap):** Hacim artar, tepkimeye giren gazların derişimi düşer; denge gaz mol sayısının fazla olduğu yöne kayar.

:::ornek Örnek 10 — Hacim değişiminde mol ve derişim
2NO₂(g) ⇌ N₂O₄(g) dengesindeki bir sistemde sabit sıcaklıkta kabın hacmi 2 katına çıkarılıyor. Yeni denge kurulduğunda ilk dengeye göre

I. N₂O₄'ün mol sayısı azalır.
II. NO₂'nin mol sayısı artar.
III. NO₂'nin derişimi artar.

yargılarından hangileri doğrudur?

A) Yalnız I
B) Yalnız III
C) I ve II
D) II ve III
E) I, II ve III
---
Hacim artınca denge gaz mol sayısının fazla olduğu NO₂ yönüne kayar: N₂O₄'ün mol sayısı azalır (I), NO₂'nin mol sayısı artar (II). Ancak hacim iki katına çıktığı için NO₂'nin derişimi ilk anda yarıya inmiştir; kayma bu düşüşün yalnız bir kısmını telafi eder, yeni derişim ilk dengedekinden küçük kalır (III yanlış). **Cevap C.**
:::

:::dikkat Sık yapılan hata: "Denge kaydı, o türün derişimi de o yönde değişir" sanmak
Hacim değişimlerinde mol sayısı ile derişim farklı yönlerde değişebilir. Hacim büyütülünce denge NO₂ yönüne kaysa bile NO₂'nin derişimi ilk dengedekinden küçüktür; çünkü hacim artışı derişimi doğrudan düşürmüştür. Öncüllerde "mol sayısı" mı "derişim" mi sorulduğunu ayrı ayrı okuyun.
:::

### Sıcaklık değişimi

Sıcaklık, denge sabitini değiştiren **tek** etkendir. Isıyı tepkimenin bir bileşeni gibi düşünün:

- Endotermik (ΔH > 0): ısı girenler tarafındadır. Sıcaklık artışı dengeyi ileri kaydırır, K **büyür**.
- Ekzotermik (ΔH < 0): ısı ürünler tarafındadır. Sıcaklık artışı dengeyi geri kaydırır, K **küçülür**.

Sıcaklık düşürüldüğünde etkiler tersine döner. Bir tabloda sıcaklık arttıkça K azalıyorsa tepkime ekzotermiktir.

:::ornek Örnek 11 — Sıcaklık ve K
A(g) + B(g) ⇌ C(g) tepkimesinin denge sabiti 300 K'de 0,8, 600 K'de 12'dir. Buna göre aşağıdakilerden hangisi doğrudur?

A) Tepkime ekzotermiktir.
B) Sıcaklık artırılınca C'nin mol sayısı azalır.
C) Ürün verimini artırmak için sıcaklık düşürülmelidir.
D) Tepkime endotermiktir; sıcaklık artınca denge ileri kayar.
E) Sıcaklık değişimi denge sabitini etkilemez.
---
Sıcaklık artınca K büyüyor; ürünler artıyor demektir. Isıyı soğuran yön ileri yöndür, yani tepkime endotermiktir. Sıcaklık artışı dengeyi ileri kaydırır ve C artar. Verimi artırmak için sıcaklık yükseltilmelidir. **Cevap D.**
:::

### Katalizör

Katalizör ileri ve geri tepkimelerin aktifleşme enerjisini eşit miktarda düşürür; iki yönü aynı oranda hızlandırır. Bu nedenle **denge kaymaz, K değişmez, verim değişmez**; yalnızca dengeye daha kısa sürede ulaşılır.

### Endüstriyel uygulama: amonyak sentezi

N₂(g) + 3H₂(g) ⇌ 2NH₃(g) tepkimesi ekzotermiktir ve gaz mol sayısı azalır. Le Chatelier ilkesine göre yüksek basınç ve düşük sıcaklık verimi artırır. Ancak düşük sıcaklıkta tepkime çok yavaşlar. Bu yüzden endüstride yüksek basınç, orta düzeyde (yaklaşık 400–500 °C aralığında) bir sıcaklık ve demir esaslı katalizör kullanılır; oluşan NH₃ soğutularak ortamdan uzaklaştırılır, bu da dengeyi sürekli ileri iter. Bu, hız ile verim arasındaki uzlaşmanın klasik örneğidir.

:::ornek Örnek 12 — Etkenlerin toplu değerlendirilmesi
2SO₂(g) + O₂(g) ⇌ 2SO₃(g) ΔH < 0 dengesi için aşağıdaki değişikliklerden hangisi hem SO₃'ün mol sayısını artırır hem de Kc değerini değiştirmez?

A) Sıcaklığı artırmak
B) Sıcaklığı düşürmek
C) Sabit sıcaklıkta kaba O₂ eklemek
D) Sabit sıcaklıkta kaba katalizör eklemek
E) Sabit sıcaklıkta ve basınçta kaba helyum eklemek
---
O₂ eklemek dengeyi ileri iter ve SO₃ artar; sıcaklık sabit olduğu için Kc değişmez. Sıcaklığı düşürmek de SO₃'ü artırır ama Kc'yi büyütür. Sıcaklık artışı SO₃'ü azaltır ve Kc'yi küçültür. Katalizör SO₃ miktarını değiştirmez. Sabit basınçta helyum hacmi artırır, denge geri kayar. **Cevap C.**
:::

:::dikkat Sık yapılan hata: ürün eklenince K'nin değiştiğini düşünmek
Derişim, hacim ya da basınç değişikliklerinden sonra sistem farklı bir denge konumuna ulaşır, ama yeni denge derişimleri yine aynı K değerini sağlar. K'yi değiştiren tek etken sıcaklıktır. Bir soruda "K artar/azalır" seçeneği görüyorsanız önce sıcaklığın değişip değişmediğine bakın.
:::

:::ornek Örnek 13 — Sayısal Le Chatelier
1 litrelik bir kapta sabit sıcaklıkta X(g) ⇌ 2Y(g) dengesinde 0,5 mol X ve 1 mol Y bulunmaktadır. Kaptan bir miktar Y uzaklaştırılıyor ve yeni denge kurulduğunda kapta 0,32 mol X bulunuyor. Yeni dengede kaç mol Y vardır?

A) 0,2
B) 0,4
C) 0,5
D) 0,6
E) 0,8
---
İlk dengeden Kc = (1)² / 0,5 = 2. Sıcaklık değişmediği için yeni dengede de [Y]² / [X] = 2 olmalıdır: [Y]² = 2 × 0,32 = 0,64, [Y] = 0,8 M. Kap 1 litre olduğundan Y = 0,8 mol. **Cevap E.**

Yorum: Y uzaklaştırılınca denge Y'yi yeniden üretmek için ileri kaymış, X 0,5 molden 0,32 mole inmiştir. Bu kayma 0,36 mol Y üretmiştir; yani uzaklaştırma sonrası kapta 0,44 mol Y kalmıştı (1 − 0,44 = 0,56 mol Y uzaklaştırılmıştır). Y, eski değerine (1 mol) dönmez; Le Chatelier etkiyi kısmen giderir.
:::

**Sınav ipucu:** Le Chatelier sorularında her etki için iki soru sorun: "Denge hangi yöne kayar?" ve "K değişir mi?" İkinci sorunun cevabı yalnız sıcaklık değiştiğinde "evet"tir.

## 7. Özet Tablo

| Etki | Denge kayması | K |
|---|---|---|
| Giren eklemek | İleri | Değişmez |
| Ürün eklemek | Geri | Değişmez |
| Saf katı/sıvı eklemek | Kaymaz | Değişmez |
| Hacmi küçültmek (Δn ≠ 0) | Gaz mol sayısı az olan yöne | Değişmez |
| Hacmi küçültmek (Δn = 0) | Kaymaz (derişimler artar) | Değişmez |
| Sabit hacimde soy gaz | Kaymaz | Değişmez |
| Sabit basınçta soy gaz | Gaz mol sayısı fazla olan yöne | Değişmez |
| Sıcaklık artışı, ΔH > 0 | İleri | Büyür |
| Sıcaklık artışı, ΔH < 0 | Geri | Küçülür |
| Katalizör | Kaymaz | Değişmez |

| Bağıntı | Hatırlatma |
|---|---|
| Kc | Ürünler / girenler, katsayılar üs, (k) ve (s) yok |
| Kp | Kısmi basınçlarla; Pᵢ = Xᵢ·P |
| Kp – Kc | Kp = Kc(RT)^Δn |
| Ters tepkime | 1/K |
| Katsayı × n | Kⁿ |
| Q < K | İleri yöne |

:::akilda Akılda kalsın
Denge, durgunluk değil eşitliktir: iki yönün hızı eşittir. Denge ifadesinde katı ve sıvı yoktur, katsayılar üstür. K yalnız sıcaklığın emrindedir; diğer bütün etkiler denge konumunu kaydırır ama K'ye dokunmaz. Le Chatelier sorularını Q ile K'yi karşılaştırarak çözün: Q küçükse ileri, büyükse geri. Hacim sorularında mol sayısı ile derişimi ayrı ayrı düşünün.
:::

**Sınav ipucu:** Özet tablonun "K" sütununu ezberlemek, öncüllü sorulardaki tuzak ifadelerin yarısını tek başına eler.

## 8. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### En sık karşılaşılan soru tipleri

1. **Denge ifadesi yazma:** Heterojen dengelerde katı/sıvı ayıklama; Kc ve Kp ifadeleri.
2. **Dengedeki değerlerden K:** Mol → derişim dönüşümü ve Δn kontrolü.
3. **Başlangıç–değişim–denge tablosu:** Dengedeki miktar, ayrışma yüzdesi, tam kare yöntemi.
4. **Basınçlarla denge:** Toplam basınç artışından kısmi basınç bulma ve Kp.
5. **Kp–Kc dönüşümü:** Δn'in işaretine dikkat.
6. **K dönüşümleri:** Ters çevirme, katsayı değiştirme, toplama.
7. **Q ile yön tayini:** Sistem dengede mi, hangi yöne gider?
8. **Le Chatelier öncüllü sorular:** Derişim, hacim, soy gaz, sıcaklık ve katalizör etkileri; mol–derişim ayrımı.
9. **Grafik yorumu:** Derişim–zaman grafiğinde ani sıçrama; hız–zaman grafiğinde katalizör; K–sıcaklık tablosundan ΔH işareti.

### Zaman kazandıran stratejiler

- **Seçenekten denetim:** Hesap sorularında bulduğunuz değeri K ifadesine geri koyun; birkaç saniyelik denetim çoğu hatayı yakalar.
- **Δn hızlı kontrolü:** Soruyu okur okumaz gaz katsayılarını sayın; Δn = 0 ise hacim ve basınç ayrıntıları önemsizleşir.
- **Tam kare fark etme:** Girenler eşit başlangıçlı ve katsayılar simetrikse karekök yöntemini deneyin.
- **Q ile Le Chatelier:** Sözel yorumda kararsız kalırsanız etkiyi Q'ya yansıtın.

### Çalışma önerisi

- Önce denge ifadesi ve tablo kurma becerisini otomatikleştirin; Le Chatelier sorularının çoğu bu temelin üzerine kurulur.
- Her Le Chatelier etkisi için "kayma yönü, K, mol sayısı, derişim" dörtlüsünü yazan bir alıştırma tablosu hazırlayın.
- Bu konudan sonra asit–baz dengesine ve çözünürlük dengesine geçin; Ka, Kb ve Kçç birer denge sabitidir ve aynı kurallarla yazılır.

**Sınav ipucu:** AYT'de denge soruları genellikle bir tablo ve bir işlemle çözülür. Denge satırında 0'dan küçük bir değer, ya da K'yi sağlamayan bir sonuç görürseniz yön ya da hacim hatası yapmışsınızdır.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Ortaöğretim Kimya Dersi Öğretim Programı'nın 11. sınıf "kimyasal tepkimelerde denge" bölümündeki dinamik denge, denge sabiti (Kc, Kp), tepkime oranı ve Le Chatelier ilkesi başlıkları ile ÖSYM'nin YKS AYT Kimya kapsamı (ortaöğretim kimya programına dayalı) esas alınarak, yerleşik fizikokimya bilgisi doğrultusunda özgün olarak hazırlanmıştır. 2024'ten itibaren 11. sınıfta Türkiye Yüzyılı Maarif Modeli programı uygulandığından ünite adları ve sıralaması kaynaklara göre farklılık gösterebilir; güncel ÖSYM kılavuzu ve MEB programı takip edilmelidir. Amonyak sentezine ilişkin sıcaklık aralığı yaklaşık olarak verilmiştir. Örnek soruların tamamı özgündür.
:::
