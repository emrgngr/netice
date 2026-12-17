:::bilgi Bu konuda neler öğreneceksiniz?
- Finansal yönetimin amacı, temel kararları ve vekâlet sorunu
- Paranın zaman değeri: gelecek değer, bugünkü değer, efektif faiz, anüite ve perpetüite
- Finansal oran analizi: likidite, faaliyet, mali yapı ve kârlılık oranları; DuPont analizi
- Sermaye bütçelemesi: NBD, İKO, geri ödeme süresi, kârlılık endeksi ve yöntemlerin karşılaştırılması
- Sermaye maliyeti: borç, imtiyazlı hisse ve özkaynak maliyeti (Gordon, CAPM), AOSM
- Sermaye yapısı kuramları: geleneksel görüş, Modigliani-Miller, dengeleme ve finansman hiyerarşisi
- İşletme sermayesi yönetimi: nakit dönüşüm süresi, finansman politikaları, nakit ve ticari kredi yönetimi
- Kaldıraç analizi: faaliyet, finansal ve birleşik kaldıraç
- Kâr payı politikası kuramları
:::

Finansal yönetim, KPSS A İşletme testinde işlem sorusu oranı en yüksek bölümlerden biridir. Paranın zaman değeri, oranlar, NBD, AOSM ve kaldıraç dereceleri kısa hesaplarla çözülür; MM önermeleri, sermaye yapısı kuramları ve oranların sınıflandırılması ise kavram sorusu olarak gelir. Bu anlatımda her formülü bir çözümlü örnekle pekiştireceğiz.

## 1. Finansal Yönetimin Amacı ve Temel Kararları

Finansal yönetim, işletmenin ihtiyaç duyduğu fonların en uygun koşullarla sağlanması ve bu fonların en verimli biçimde kullanılmasıyla ilgilenir. Finans yöneticisinin üç temel kararı vardır:

- **Yatırım kararları:** Hangi varlıklara (makine, tesis, stok, alacak) ne kadar yatırım yapılacağı. Sermaye bütçelemesi bu kararların çekirdeğidir.
- **Finansman kararları:** Fonların hangi kaynaklardan (borç, özkaynak) sağlanacağı; sermaye yapısı.
- **Kâr payı kararları:** Kârın ne kadarının dağıtılıp ne kadarının işletmede bırakılacağı.

### Amaç: kâr mı, değer mi?

Klasik yaklaşım **kâr en çoklamasını** amaç olarak görür. Ancak muhasebe kârı (1) kârın ne zaman elde edildiğini, yani paranın zaman değerini, (2) kârın riskini, (3) nakit akışlarını yansıtmaz. Modern finansın amacı **hissedar servetinin en çoklanmasıdır**; bu, hisse senedinin piyasa değeriyle ölçülür ve büyüklük, zamanlama ve riski birlikte içerir.

### Vekâlet sorunu

Jensen ve Meckling’in (1976) vekâlet kuramına göre yöneticiler (vekil) hissedarların (asil) yerine kendi çıkarlarını gözetebilir. Bu çatışmayı sınırlamak için denetim, yönetim kurulu gözetimi, hisse opsiyonu ve performansa bağlı ücret gibi **vekâlet maliyetlerine** katlanılır. Hissedar ile alacaklı arasında da vekâlet sorunu görülebilir (riskli projelere yatırım, aşırı kâr payı).

:::ornek Örnek 1 — Amaç
Kâr en çoklaması amacına yöneltilen eleştirilerle ilgili
I. Paranın zaman değerini dikkate almaz.
II. Kârın riskini (belirsizliğini) göz ardı eder.
III. Muhasebe yöntemlerine göre değişebilen bir büyüklüğe dayanır.
ifadelerinden hangileri doğrudur?

A) Yalnız I
B) Yalnız II
C) I ve II
D) II ve III
E) I, II ve III
---
Kâr en çoklaması bugün elde edilen 1 TL kâr ile beş yıl sonra elde edilecek 1 TL kârı aynı sayar (I), aynı beklenen kârı farklı riskteki projeler arasında ayırt etmez (II) ve amortisman, stok değerleme gibi muhasebe tercihlerine göre değişebilir (III). Bu üç eksiklik, amacın hissedar servetinin en çoklanması olarak tanımlanmasının gerekçesidir. Yanıt **E**.
:::

**Sınav ipucu:** "Hissedar serveti = hisse senedinin piyasa değeri" eşitliğini ve kâr en çoklamasının üç eksiğini (zaman, risk, nakit) ezberleyin; kavram sorularının çoğu buradan gelir.

## 2. Paranın Zaman Değeri

Bugün elde edilen bir lira, yatırılıp faiz kazanabileceği, enflasyonla değer yitirebileceği ve gelecekteki tutar belirsiz olduğu için yarın elde edilecek bir liradan değerlidir.

### Temel formüller

- **Gelecek değer:** FV = PV(1 + r)ⁿ
- **Bugünkü değer:** PV = FV / (1 + r)ⁿ
- **Basit faiz:** FV = PV(1 + r·n) — faizin faizi yoktur.
- **Yılda m kez bileşik:** FV = PV(1 + r/m)ᵐⁿ
- **Efektif faiz:** (1 + r/m)ᵐ − 1; sürekli bileşikte eʳ − 1
- **Anüite (dönem sonu eşit akış) bugünkü değeri:** PV = C × [1 − (1 + r)⁻ⁿ]/r
- **Perpetüite:** PV = C/r; sabit g büyüyen perpetüite: PV = C₁/(r − g)

Dönem başında yapılan ödemeler (peşin anüite), dönem sonu anüitenin (1 + r) ile çarpılmasıyla bulunur.

:::ornek Örnek 2 — Gelecek değer
Yıllık %10 bileşik faizle 3 yıl süreyle yatırılan 1.000 TL’nin dönem sonu değeri kaç TL’dir?

A) 1.300
B) 1.310
C) 1.331
D) 1.400
E) 1.464
---
FV = 1.000 × 1,1³ = 1.000 × 1,331 = 1.331 TL. Basit faizle 1.000 × (1 + 0,1 × 3) = 1.300 TL bulunurdu; aradaki 31 TL faizin faizidir. 1.464 ise dört dönemlik bileşik değerdir. Yanıt **C**.
:::

:::ornek Örnek 3 — Bileşme sıklığı
Yıllık nominal %10 faizin altı ayda bir bileşik işletildiği bir hesaba yatırılan 10.000 TL, 2 yıl sonunda yaklaşık kaç TL olur?

A) 12.000
B) 12.100
C) 12.155
D) 12.210
E) 12.500
---
Dönem faizi 0,10/2 = 0,05, dönem sayısı 2 × 2 = 4’tür. FV = 10.000 × 1,05⁴ ≈ 12.155 TL. Yıllık bileşik olsaydı 12.100 TL olurdu; bileşme sıklığı arttıkça gelecek değer artar. Efektif yıllık faiz (1,05)² − 1 = %10,25’tir. Yanıt **C**.
:::

**Sınav ipucu:** Bileşme sıklığı sorusunda iki şeyi birlikte değiştirin: faizi m’ye bölün, dönem sayısını m ile çarpın. Birini unutmak en yaygın çeldiricidir.

## 3. Finansal Oran Analizi

Finansal tablolar (bilanço, gelir tablosu, nakit akış tablosu) oranlarla yorumlanır. Oranlar zaman içinde (trend analizi) ya da sektör ortalamasıyla (kesitsel analiz) karşılaştırılır. Dikey analiz kalemlerin toplam içindeki payını, yatay analiz kalemlerin dönemler arası değişimini inceler.

| Grup | Oran | Formül |
|---|---|---|
| Likidite | Cari oran | Dönen varlıklar / KVYK |
| Likidite | Asit-test (likidite) oranı | (Dönen varlıklar − stoklar) / KVYK |
| Likidite | Nakit oran | (Hazır değerler + menkul kıymetler) / KVYK |
| Faaliyet | Stok devir hızı | Satılan malın maliyeti / ortalama stok |
| Faaliyet | Alacak devir hızı | Net (kredili) satışlar / ortalama alacak |
| Faaliyet | Aktif devir hızı | Net satışlar / toplam aktif |
| Mali yapı | Borç oranı | Toplam borç / toplam aktif |
| Mali yapı | Faiz karşılama oranı | FVÖK / faiz gideri |
| Kârlılık | Net kâr marjı | Net kâr / net satışlar |
| Kârlılık | Aktif kârlılığı (ROA) | Net kâr / toplam aktif |
| Kârlılık | Özkaynak kârlılığı (ROE) | Net kâr / özkaynak |
| Piyasa | Fiyat/kazanç oranı | Hisse fiyatı / hisse başı kâr |

Devir süreleri 360 (ya da 365) gün devir hızına bölünerek bulunur. Geleneksel ölçüt olarak cari oranın 2, asit-test oranının 1 civarında olması yeterli kabul edilse de sektöre göre değişir.

:::ornek Örnek 4 — Likidite oranları
Bir işletmenin dönen varlıkları 900.000 TL, bunun 300.000 TL’si stok, 150.000 TL’si hazır değerlerdir; kısa vadeli yabancı kaynakları 450.000 TL’dir. Aşağıdakilerden hangisi doğrudur?

A) Cari oran 1,33’tür.
B) Asit-test oranı 2’dir.
C) Nakit oran yaklaşık 0,33’tür.
D) Asit-test oranı cari orandan büyüktür.
E) Cari oran 0,5’tir.
---
Cari oran = 900.000/450.000 = 2; asit-test = (900.000 − 300.000)/450.000 ≈ 1,33; nakit oran = 150.000/450.000 ≈ 0,33. Asit-test oranı stokları dışladığı için cari orandan büyük olamaz. A ve B’de değerler yer değiştirmiştir. Yanıt **C**.
:::

### DuPont analizi

ROE = (net kâr / satışlar) × (satışlar / aktif) × (aktif / özkaynak) = net kâr marjı × aktif devir hızı × özkaynak çarpanı.

İlk iki çarpanın çarpımı ROA’dır. Özkaynak çarpanı = 1/(1 − borç oranı) olduğundan borç arttıkça ROE büyür (ama risk de artar).

:::ornek Örnek 5 — DuPont
Net satışları 1.500.000 TL, net kârı 90.000 TL, toplam aktifi 1.000.000 TL ve özkaynağı 500.000 TL olan bir işletmenin özkaynak kârlılığı yüzde kaçtır ve bu kârlılığın bileşenleri nedir?

A) %9; marj %6, devir 1,5, çarpan 1
B) %18; marj %6, devir 1,5, çarpan 2
C) %12; marj %6, devir 2, çarpan 1
D) %18; marj %9, devir 1, çarpan 2
E) %6; marj %6, devir 1, çarpan 1
---
Net kâr marjı = 90.000/1.500.000 = %6; aktif devir hızı = 1.500.000/1.000.000 = 1,5; özkaynak çarpanı = 1.000.000/500.000 = 2. ROE = 0,06 × 1,5 × 2 = %18 (doğrudan 90.000/500.000 ile de doğrulanır). ROA = %9’dur; işletme borç kullanarak ROE’yi ROA’nın iki katına çıkarmıştır. Yanıt **B**.
:::

:::ornek Örnek 6 — Nakit dönüşüm süresi
Stok devir hızı 6, alacak devir hızı 8 olan bir işletme tedarikçilerine ortalama 30 günde ödeme yapmaktadır. Yıl 360 gün kabul edilirse nakit dönüşüm süresi kaç gündür?

A) 45
B) 60
C) 75
D) 105
E) 135
---
Stok devir süresi = 360/6 = 60 gün; alacak tahsil süresi = 360/8 = 45 gün. Faaliyet döngüsü 105 gündür; borç ödeme süresi düşülünce nakit dönüşüm süresi 105 − 30 = 75 gün olur. 105 faaliyet döngüsüdür, borç süresini düşmez. Yanıt **C**.
:::

:::dikkat Stok devir hızında pay satılan malın maliyetidir
Stok devir hızı hesaplanırken pay olarak genellikle **satılan malın maliyeti** kullanılır; çünkü stoklar maliyet değeriyle izlenir. Alacak devir hızında ise pay **net (kredili) satışlardır**. Ayrıca asit-test oranından stoklar düşülür, cari orandan düşülmez; nakit oranda yalnız hazır değerler ve menkul kıymetler kalır.
:::

**Sınav ipucu:** Oran sorusunda önce hangi gruba ait olduğunu belirleyin; "hangisi faaliyet oranıdır" tipi sorularda "devir" kelimesi faaliyet oranını, "kâr" kelimesi kârlılık oranını ele verir.

## 4. Sermaye Bütçelemesi

Sermaye bütçelemesi, getirisi bir yıldan uzun sürecek yatırım projelerinin değerlendirilmesidir. Projeler **bağımsız** (birinin seçimi diğerini etkilemez) ya da **birbirini dışlayan** (yalnız biri seçilebilir) olabilir. Değerlendirmede muhasebe kârı değil, **artı nakit akışları** esas alınır; batık maliyetler dikkate alınmaz, fırsat maliyetleri dahil edilir.

### Yöntemler

- **Net bugünkü değer (NBD):** NBD = Σ CFₜ/(1 + k)ᵗ − I₀. NBD ≥ 0 → kabul.
- **İç kârlılık oranı (İKO):** NBD’yi sıfır yapan oran. İKO ≥ k → kabul.
- **Kârlılık endeksi (KE):** Σ CFₜ/(1 + k)ᵗ / I₀. KE ≥ 1 → kabul. Sermaye kısıtında sıralama için kullanılır.
- **Geri ödeme süresi:** Yatırımın nakit girişleriyle geri kazanıldığı süre. İskontolu geri ödeme süresi zaman değerini dikkate alır ama süre sonrası akışları yine yok sayar.
- **Ortalama muhasebe getiri oranı:** ortalama net kâr / ortalama yatırım; nakit akışı ve zaman değeri kullanmaz.

:::ornek Örnek 7 — NBD
100.000 TL yatırım gerektiren bir proje üç yıl boyunca her yıl sonunda 50.000 TL nakit girişi sağlayacaktır. Sermaye maliyeti %10 ise NBD yaklaşık kaç TL’dir? (1,1⁻¹ ≈ 0,9091; 1,1⁻² ≈ 0,8264; 1,1⁻³ ≈ 0,7513)

A) 24.343
B) 50.000
C) 124.343
D) 15.000
E) −24.343
---
Bugünkü değer = 50.000 × (0,9091 + 0,8264 + 0,7513) = 50.000 × 2,4868 ≈ 124.343 TL. NBD = 124.343 − 100.000 ≈ 24.343 TL; proje kabul edilir. 124.343 yatırım düşülmemiş değerdir; 50.000 iskontosuz farktır. Yanıt **A**.
:::

:::ornek Örnek 8 — Geri ödeme ve İKO
60.000 TL’lik bir yatırım sırasıyla 20.000, 25.000 ve 30.000 TL nakit girişi sağlamaktadır. Ayrıca tek dönemlik bir projede 10.000 TL yatırım bir yıl sonra 11.500 TL getirmektedir. Birinci projenin geri ödeme süresi ile ikinci projenin İKO’su sırasıyla nedir?

A) 2,5 yıl – %15
B) 2,4 yıl – %15
C) 3 yıl – %11,5
D) 2,5 yıl – %11,5
E) 2 yıl – %15
---
İlk iki yılda 45.000 TL geri kazanılır; kalan 15.000 TL üçüncü yılın 30.000 TL’sinin yarısıdır: 2 + 0,5 = 2,5 yıl. Tek dönemlik projede İKO, 10.000 = 11.500/(1 + İKO) eşitliğinden 0,15 yani %15’tir. Yanıt **A**.
:::

### NBD ile İKO karşılaştırması

Bağımsız ve normal (önce eksi, sonra artı) nakit akışlı projelerde iki yöntem aynı kararı verir. Birbirini dışlayan projelerde ise ölçek ya da zamanlama farkı nedeniyle sıralamalar çelişebilir; bu durumda **NBD esas alınır**, çünkü NBD servete doğrudan katkıyı gösterir ve yeniden yatırım varsayımı (sermaye maliyeti) daha gerçekçidir. İşareti birden çok kez değişen akışlarda çoklu İKO sorunu doğar; düzeltilmiş İKO (MIRR) bu sorunu giderir.

:::dikkat Geri ödeme süresi kârlılık ölçüsü değildir
Geri ödeme süresi kısa olan proje daha likittir ama daha kârlı olmayabilir; çünkü süreden sonraki nakit akışları hesaba girmez. Ayrıca basit geri ödeme süresi paranın zaman değerini dikkate almaz. "En kısa geri ödeme süreli proje en yüksek NBD’ye sahiptir" ifadesi genellikle yanlıştır.
:::

**Sınav ipucu:** NBD bir tutardır (TL), İKO bir orandır (%), geri ödeme bir süredir (yıl), kârlılık endeksi bir katsayıdır; şıklarda birimleri karıştıran ifadeleri hemen eleyin.

## 5. Sermaye Maliyeti

Sermaye maliyeti, yatırımcıların işletmeye sağladıkları fonlar için bekledikleri getiri oranıdır; yeni yatırımlar için **kesme (eşik) oranıdır**.

- **Borç maliyeti:** kd(1 − T). Faiz vergiden düşüldüğü için vergi kalkanı vardır.
- **İmtiyazlı hisse maliyeti:** kp = Dp / Pp (ihraç maliyeti varsa net fiyat).
- **Özkaynak maliyeti — Gordon:** ke = D₁/P₀ + g (D₁ = D₀(1 + g)).
- **Özkaynak maliyeti — CAPM (Sharpe, Lintner):** ke = rf + β(rm − rf).
- **Yeni hisse ihracı:** ihraç maliyeti nedeniyle dağıtılmayan kârların maliyetinden yüksektir.
- **AOSM** = wd·kd(1 − T) + wp·kp + we·ke. Ağırlıklarda tercihen piyasa değerleri kullanılır.

Risk açısından en düşük maliyetli kaynak borç, en yüksek maliyetli kaynak özkaynaktır; çünkü hissedar artık hak sahibidir ve en son ödenir.

:::ornek Örnek 9 — AOSM
Bir işletmenin sermaye yapısı %30 borç, %10 imtiyazlı hisse ve %60 adi özkaynaktan oluşmaktadır. Vergi öncesi borç maliyeti %20, vergi oranı %25, imtiyazlı hisse maliyeti %18 ve özkaynak maliyeti %25’tir. AOSM yüzde kaçtır?

A) 19,5
B) 21,3
C) 22,8
D) 23,0
E) 24,6
---
Vergi sonrası borç maliyeti = 20 × 0,75 = %15. AOSM = 0,30 × 15 + 0,10 × 18 + 0,60 × 25 = 4,5 + 1,8 + 15 = 21,3. Vergi kalkanı unutulursa 0,30 × 20 = 6 alınır ve AOSM 22,8 çıkar. İmtiyazlı hissede vergi düzeltmesi yapılmaz; çünkü kâr payı vergiden düşülmez. Yanıt **B**.
:::

:::ornek Örnek 10 — CAPM ve Gordon
Risksiz faiz %12, piyasa getirisi %22 olan bir ekonomide betası 0,8 olan hissenin beklenen getirisi ile, son kâr payı 1,5 TL olup kâr payları yıllık %4 büyüyen ve yatırımcıların %12 getiri beklediği hissenin değeri sırasıyla nedir?

A) %20 – 19,50 TL
B) %17,6 – 18,75 TL
C) %20 – 18,75 TL
D) %21,6 – 19,50 TL
E) %22 – 12,50 TL
---
CAPM: 12 + 0,8 × (22 − 12) = 12 + 8 = %20; beta 1’den küçük olduğu için getiri piyasanın altındadır. Gordon: D₁ = 1,5 × 1,04 = 1,56; P₀ = 1,56/(0,12 − 0,04) = 19,50 TL. 18,75 TL, D₀’ı büyütmeden kullanmanın sonucudur. Yanıt **A**.
:::

**Sınav ipucu:** AOSM sorusunda vergi yalnız borç bileşenine uygulanır; Gordon sorusunda D₀ mı D₁ mi verildiğine dikkat edin.

## 6. Sermaye Yapısı Kuramları

Sermaye yapısı, işletmenin uzun vadeli borç ile özkaynak bileşimidir. Temel soru: borç kullanımı firma değerini değiştirir mi?

| Kuram | Ana fikir |
|---|---|
| Net gelir (NI) yaklaşımı | Borç arttıkça AOSM düşer, değer artar; en iyi yapı tümüyle borç |
| Net faaliyet geliri (NOI) yaklaşımı | AOSM ve değer sermaye yapısından bağımsızdır |
| Geleneksel görüş | Ilımlı borç AOSM’yi düşürür; U biçimli AOSM, optimal yapı var |
| MM 1958 (vergisiz) | Değer sermaye yapısından bağımsız; ke borçla doğrusal artar |
| MM 1963 (vergili) | V_L = V_U + T·D; faiz vergi kalkanı değeri artırır |
| Dengeleme (trade-off) | Vergi kalkanı ile iflas ve vekâlet maliyetleri dengelenir; optimal borç var |
| Finansman hiyerarşisi (Myers-Majluf) | Asimetrik bilgi: iç kaynak → borç → yeni hisse |

MM’nin 1958 önermesi, vergisiz tam piyasada yatırımcıların kişisel borçlanmayla (ev yapımı kaldıraç) firmanın kaldıracını taklit edebileceği arbitraj argümanına dayanır. Vergiler eklendiğinde (1963) borç kamu payını küçültür ve firma değerini T·D kadar artırır; bu, uç durumda tamamen borçla finansmanı önerir. Gerçek dünyada iflas maliyetleri bu sonucu sınırlar; dengeleme kuramı buradan doğar.

:::ornek Örnek 11 — MM vergili model
Borçsuz değeri 2.000.000 TL olan bir firma 500.000 TL borçlanmaktadır. Kurumlar vergisi %25’tir. MM 1963 modeline göre borçlu firmanın değeri ve faiz vergi kalkanının bugünkü değeri sırasıyla kaç TL’dir?

A) 2.000.000 – 0
B) 2.500.000 – 500.000
C) 2.125.000 – 125.000
D) 2.125.000 – 500.000
E) 1.875.000 – 125.000
---
Faiz vergi kalkanının bugünkü değeri T·D = 0,25 × 500.000 = 125.000 TL. V_L = 2.000.000 + 125.000 = 2.125.000 TL. 2.000.000 – 0 vergisiz MM sonucudur; borç değeri borç tutarı kadar değil, yalnız vergi tasarrufu kadar artırır. Yanıt **C**.
:::

:::dikkat MM 1958 ile 1963’ü karıştırmayın
Vergisiz MM’de sermaye yapısı **ilgisizdir**: değer ve AOSM sabittir; borç arttıkça özkaynak maliyeti yükselir ve ucuz borcun avantajını tam olarak yok eder. Vergili MM’de ise borç değeri artırır. Soruda "vergilerin olmadığı tam piyasa" ifadesi geçiyorsa ilgisizlik, "kurumlar vergisi" geçiyorsa vergi kalkanı sonucu aranır.
:::

**Sınav ipucu:** Kuram eşleştirmelerinde anahtar kelimeler: "ev yapımı kaldıraç, arbitraj" MM; "iflas maliyeti" dengeleme; "asimetrik bilgi, sıralama" finansman hiyerarşisi; "U biçimli AOSM" geleneksel görüş.

## 7. İşletme Sermayesi Yönetimi

İşletme sermayesi yönetimi dönen varlıklar ile kısa vadeli kaynakların yönetimidir. Amaç likidite ile kârlılık arasında denge kurmaktır: fazla dönen varlık likiditeyi artırır ama kârlılığı düşürür.

### Finansman politikaları

- **Dengeli (eşleştirme, vade uyumu):** kalıcı varlıklar uzun vadeli, geçici dönen varlıklar kısa vadeli kaynakla.
- **Atak (agresif):** kalıcı dönen varlıkların bir kısmı da kısa vadeli kaynakla; düşük maliyet, yüksek risk.
- **Muhafazakâr (tutucu):** geçici ihtiyacın bir kısmı da uzun vadeli kaynakla; yüksek maliyet, düşük risk.

### Nakit yönetimi

Keynes’e göre nakit tutma güdüleri işlem, ihtiyat ve spekülasyondur. **Baumol modeli** EOQ mantığıyla optimal nakit çekimini C* = √(2TF/i) olarak verir (T: dönemlik nakit ihtiyacı, F: işlem maliyeti, i: faiz). **Miller-Orr modeli** rastgele nakit akışında alt sınır, geri dönüş noktası ve üst sınır belirler.

### Alacak ve ticari kredi yönetimi

Kredi standartları, kredi süresi, iskonto ve tahsil politikası alacak yönetiminin araçlarıdır; kredi değerliliği 5C ile incelenir: karakter, kapasite, sermaye, teminat, koşullar. Ticari kredide "2/10 net 30" ifadesi, 10 gün içinde ödenirse %2 iskonto, aksi hâlde 30 günde tam ödeme anlamına gelir. İskontodan vazgeçmenin yıllık maliyeti: [d/(1 − d)] × [360/(net süre − iskonto süresi)].

:::ornek Örnek 12 — Ticari kredi maliyeti
"2/10 net 40" koşuluyla mal alan bir işletme iskontodan yararlanmazsa katlandığı yıllık yaklaşık maliyet yüzde kaçtır? Banka kredisinin faizi %30 ise işletme ne yapmalıdır? (Yıl 360 gün)

A) %24,5 – Banka kredisi kullanıp iskontodan yararlanmalıdır.
B) %24,5 – İskontodan vazgeçip 40. gün ödemelidir.
C) %36,7 – Banka kredisi kullanıp iskontodan yararlanmalıdır.
D) %2 – İskontodan vazgeçmelidir.
E) %18 – Banka kredisi kullanmalıdır.
---
Maliyet = 0,02/0,98 × 360/(40 − 10) ≈ 0,0204 × 12 ≈ %24,5. İskontodan vazgeçmek %24,5 maliyetli bir kredi kullanmak demektir; banka kredisi %30 olduğundan daha pahalıdır. Bu durumda ticari krediyi (iskontodan vazgeçmeyi) kullanmak daha ucuzdur ve işletme 40. gün ödemelidir. Yanıt **B**.
:::

**Sınav ipucu:** Ticari kredi maliyetini daima alternatif finansman maliyetiyle karşılaştırın: iskonto maliyeti banka faizinden yüksekse krediyle iskontodan yararlanmak, düşükse 40. gün ödemek doğrudur.

## 8. Kaldıraç Analizi

Kaldıraç, sabit giderlerin satışlardaki değişimi kâra büyüterek yansıtmasıdır.

- **Faaliyet kaldıracı derecesi (FKD)** = %ΔFVÖK / %ΔSatış = Katkı payı / FVÖK. Kaynağı sabit faaliyet giderleridir; iş riskini gösterir.
- **Finansal kaldıraç derecesi (FİKD)** = %ΔHBK / %ΔFVÖK = FVÖK / (FVÖK − faiz). Kaynağı sabit finansman giderleridir; finansal riski gösterir. İmtiyazlı hisse varsa paydadan Dp/(1 − T) de düşülür.
- **Birleşik kaldıraç derecesi (BKD)** = FKD × FİKD = KP / (FVÖK − faiz).

Satışlar başabaş noktasına yaklaştıkça FKD sonsuza yaklaşır; satışlar arttıkça FKD azalır. Borç ve imtiyazlı hisse yoksa FİKD = 1’dir.

:::ornek Örnek 13 — Kaldıraç zinciri
Birim fiyatı 40 TL, birim değişken maliyeti 24 TL olan bir işletme 5.000 adet satmaktadır. Sabit faaliyet giderleri 50.000 TL, faiz gideri 10.000 TL’dir. Satışlar %5 artarsa hisse başı kâr yüzde kaç artar?

A) 5
B) 7,5
C) 13,3
D) 20
E) 26,7
---
KP = 5.000 × 16 = 80.000 TL; FVÖK = 80.000 − 50.000 = 30.000 TL. FKD = 80.000/30.000 ≈ 2,67; FİKD = 30.000/20.000 = 1,5; BKD = 2,67 × 1,5 = 4 (ya da 80.000/20.000). Hisse başı kâr artışı = %5 × 4 = %20. 13,3 yalnız FVÖK’teki artıştır (%5 × 2,67). Yanıt **D**.
:::

:::ornek Örnek 14 — Kaldıraç kavramı
Aşağıdakilerden hangisi bir işletmenin finansal kaldıraç derecesini artırır?

A) Sabit faaliyet giderlerinin azalması
B) Faiz giderlerinin artması
C) Borçların özkaynakla değiştirilmesi
D) Satış miktarının artması
E) Değişken maliyetlerin azalması
---
FİKD = FVÖK/(FVÖK − faiz) olduğundan faizin artması paydayı küçültür ve dereceyi yükseltir. Borçların özkaynakla değiştirilmesi faizi azaltır. Satış artışı ve değişken maliyet azalışı FVÖK’ü büyüterek FİKD’yi düşürür. Sabit faaliyet giderleri faaliyet kaldıracını etkiler. Yanıt **B**.
:::

**Sınav ipucu:** Kaldıraç sorularında önce katkı payını, sonra FVÖK’ü, sonra vergi öncesi kârı (FVÖK − faiz) yazın; üç değer üç kaldıraç derecesini hemen verir.

## 9. Kâr Payı Politikası

- **İlgisizlik kuramı (Miller ve Modigliani, 1961):** Vergisiz tam piyasada kâr payı politikası firma değerini etkilemez; değeri yatırım kararları belirler.
- **Eldeki kuş kuramı (Gordon, Lintner):** Yatırımcılar kesin nakit kâr payını tercih eder; yüksek dağıtım değeri artırır.
- **Vergi farkı kuramı:** Sermaye kazançları daha az ya da daha geç vergilendirilirse düşük dağıtım tercih edilir.
- **Bilgi içeriği (sinyal):** Kâr payı artışı yönetimin geleceğe güvenini gösterir.
- **Müşteri (clientele) etkisi:** Her politika kendi yatırımcı kitlesini çeker.
- **Artık kâr payı politikası:** Önce kârlı yatırımlar finanse edilir, kalan dağıtılır.

Bedelsiz hisse ve hisse bölünmesi hisse sayısını artırır, hisse fiyatını orantılı düşürür; toplam değeri doğrudan değiştirmez. Hisse geri alımı, nakit kâr payına alternatif bir dağıtım yöntemidir.

**Sınav ipucu:** "Kesin nakit, eldeki kuş" Gordon-Lintner; "değeri etkilemez" Miller-Modigliani; "sinyal" bilgi içeriği kuramıdır.

## 10. Özet Tablo

| Kavram | Formül / anahtar bilgi |
|---|---|
| FV / PV | PV(1 + r)ⁿ / FV/(1 + r)ⁿ |
| Efektif faiz | (1 + r/m)ᵐ − 1 |
| Perpetüite | C/r |
| Cari / asit-test | DV/KVYK; (DV − stok)/KVYK |
| DuPont | ROE = marj × aktif devir × özkaynak çarpanı |
| Nakit dönüşüm süresi | Stok süresi + alacak süresi − borç süresi |
| NBD | Σ CF/(1 + k)ᵗ − I₀ ≥ 0 |
| İKO | NBD = 0 yapan oran ≥ k |
| Gordon | ke = D₁/P₀ + g; P₀ = D₁/(ke − g) |
| CAPM | rf + β(rm − rf) |
| AOSM | wd·kd(1 − T) + wp·kp + we·ke |
| MM vergili | V_L = V_U + T·D |
| Baumol | √(2TF/i) |
| FKD / FİKD / BKD | KP/FVÖK; FVÖK/(FVÖK − faiz); çarpım |

:::akilda Akılda kalsın
- Amaç kâr değil, hissedar serveti.
- Vergi kalkanı yalnız borçta: kd(1 − T).
- NBD ile İKO çelişirse NBD kazanır.
- MM vergisiz: ilgisizlik; vergili: borç değer katar.
- Finansman hiyerarşisi: iç kaynak, borç, hisse.
- Kaldıraç dereceleri çarpılır, toplanmaz.
:::

**Sınav ipucu:** Tablodaki her formülü bir kez kendiniz örnekle çözün; ÖSYM tarzı işlem soruları genellikle tek formül ve iki adımlık hesap ister.

## 11. Sınava hazırlık: soru tipleri ve stratejiler

- **Zaman değeri işlemleri:** FV, PV, efektif faiz, anüite, perpetüite. Strateji: dönem sayısını ve dönem faizini doğru eşleştirin; basit-bileşik ayrımına dikkat edin.
- **Oran hesabı ve sınıflama:** likidite, faaliyet, mali yapı, kârlılık; DuPont. Strateji: oranın payını ve paydasını yazın, sonra grubunu belirleyin.
- **Sermaye bütçelemesi:** NBD, İKO, geri ödeme, kârlılık endeksi; yöntem karşılaştırması. Strateji: karar kurallarını ve her yöntemin zayıf yönünü bilin.
- **Sermaye maliyeti:** AOSM, Gordon, CAPM, vergi sonrası borç maliyeti. Strateji: vergiyi yalnız borca uygulayın; D₁ ile D₀’ı ayırın.
- **Kuram eşleştirme:** MM, dengeleme, finansman hiyerarşisi, kâr payı kuramları, vekâlet kuramı. Strateji: her kuramı tek cümlelik tezle hatırlayın.
- **Kaldıraç:** dereceler ve yüzde değişim. Strateji: KP → FVÖK → VÖK zincirini kurun.
- **Öncüllü kavram soruları:** finansman politikaları, kaldıraç özellikleri, NBD-İKO çelişkisi. Strateji: "toplam" ve "çarpım", "vergili" ve "vergisiz" gibi kilit kelimeleri sınayın.

**Sınav ipucu:** Finans sorularında şıklar genellikle tipik formül hatalarından türetilir; sonucu bulduktan sonra sağlama yapmak (örneğin NBD = 0 kontrolü) zaman kaybı değil, puan güvencesidir.

:::dayanak Kaynak ve dayanak
- ÖSYM KPSS A Grubu İşletme testi kapsamı (finansal yönetim); osym.gov.tr bu ortamdan erişilemedi, kapsam hazırlık kaynaklarından ikincil olarak doğrulandı.
- F. Modigliani ve M. H. Miller, "The Cost of Capital, Corporation Finance and the Theory of Investment" (1958) ve vergili düzeltme (1963); M. H. Miller ve F. Modigliani, kâr payı politikası (1961).
- M. J. Gordon (sabit büyüme modeli); W. F. Sharpe (1964) ve J. Lintner (1965): CAPM; H. Markowitz (1952): portföy kuramı.
- S. C. Myers ve N. S. Majluf (1984): finansman hiyerarşisi; M. C. Jensen ve W. H. Meckling (1976): vekâlet kuramı.
- W. J. Baumol (1952) ve M. H. Miller ile D. Orr (1966): nakit yönetimi modelleri.
- Lisans düzeyi finansal yönetim ders kitaplarındaki standart oran, sermaye bütçelemesi ve kaldıraç formülleri. Sayısal örneklerin tümü özgündür ve betikle doğrulanmıştır.
:::
