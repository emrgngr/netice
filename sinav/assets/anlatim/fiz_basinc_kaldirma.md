:::bilgi Bu konuda neler öğreneceksiniz?
- Basınç kavramı, birimleri (Pa, kPa, bar, atm, cmHg) ve birimler arası dönüşüm
- Katı basıncı: P = F / A, düzgün türdeş cisimlerde P = h·d·g, kesme ve üst üste koyma durumları
- Durgun sıvı basıncı, kap tabanına etkiyen kuvvet ve kap şeklinin etkisi, karışmayan sıvılar, bileşik kaplar ve U borusu
- Pascal ilkesi, su cenderesi (hidrolik pres) ve iş–yol ilişkisi
- Açık hava basıncı, Torricelli deneyi, barometre, açık ve kapalı uçlu manometre
- Gaz basıncı ve Boyle yasası; akışkanlarda süreklilik ve hız–basınç ilişkisi (Bernoulli)
- Kaldırma kuvveti (Arşimet ilkesi), yüzme–askıda kalma–batma koşulları ve günlük hayattaki uygulamalar
:::

## 1. Basınç Kavramı ve Birimleri

Günlük dilde "basınç" çoğu zaman "kuvvet" ile eş anlamlı kullanılır; fizikte ise bu iki kavram kesinlikle farklıdır. **Basınç**, bir yüzeyin **birim alanına dik olarak** etki eden kuvvettir. Aynı kuvvet küçük bir alana uygulandığında büyük, geniş bir alana yayıldığında küçük bir basınç oluşturur. Bu nedenle basınç, kuvvetin "ne kadar yoğunlaştığını" anlatan bir büyüklüktür.

**P = F / A**

- P: basınç, birimi **pascal (Pa)**; 1 Pa = 1 N/m²
- F: yüzeye dik etki eden kuvvet, birimi newton (N)
- A: kuvvetin etki ettiği yüzey alanı, birimi metrekare (m²)

Basınç **skaler** bir büyüklüktür; yönü yoktur. Kuvvet ise vektöreldir. Bir kuvvet yüzeye eğik etki ediyorsa basınca yalnızca yüzeye **dik bileşeni** katkı yapar: kuvvet yüzeyle α açısı yapıyorsa dik bileşen F·sin α olur.

1 Pa çok küçük bir basınçtır (masaya yayılmış bir kâğıt yaprağının basıncı bu mertebededir). Bu yüzden uygulamada daha büyük birimler kullanılır:

| Birim | Pascal karşılığı | Nerede kullanılır? |
|---|---|---|
| 1 kPa (kilopascal) | 10³ Pa | Lastik basıncı, mühendislik |
| 1 bar | 10⁵ Pa | Meteoroloji, tüp ve kompresörler |
| 1 atm (atmosfer) | ≈ 1,013·10⁵ Pa (sorularda çoğunlukla 10⁵ Pa) | Açık hava basıncı |
| 1 cmHg | 1 cm cıva sütununun basıncı | Torricelli deneyi, manometre |
| 76 cmHg | 1 atm | Deniz seviyesinde, 0 °C'de |

Birim dönüşümünde en sık hata alanların çevrilmesinde yapılır: **1 cm² = 10⁻⁴ m²**, **1 mm² = 10⁻⁶ m²**. Hacimde ise **1 cm³ = 10⁻⁶ m³**, **1 L = 10⁻³ m³** ve özkütlede **1 g/cm³ = 1000 kg/m³**'tür.

## 2. Katıların Basıncı

### Temel bağıntı

Yatay zemine konmuş bir katı cisim, zemine **ağırlığı kadar** dik kuvvet uygular. Bu nedenle katı basıncı **P = G / A = m·g / A** ile bulunur. Burada A, cismin zemine **temas eden** alanıdır; cismin toplam yüzey alanı ya da en büyük yüzü değildir.

Bu bağıntıdan iki önemli yorum çıkar:

1. **Ağırlık sabitken temas alanı küçülürse basınç artar.** Çivinin sivri ucu, bıçağın keskin ağzı, iğne, raptiye ve kramponlar bu ilkeyle tasarlanır. Amaç az kuvvetle büyük basınç oluşturmaktır.
2. **Temas alanı büyütülürse basınç azalır.** Kar ayakkabısı, tank ve iş makinelerindeki paletler, ağır yük taşıyan tırlarda çok sayıda tekerlek, sırt çantası askılarının geniş yapılması, deve ayağının geniş tabanı bu duruma örnektir. Amaç zeminin çökmesini ya da vücudun zarar görmesini önlemektir.

### Düzgün türdeş cisimlerde P = h·d·g

Kesiti her yükseklikte aynı olan (dikdörtgenler prizması, küp, silindir gibi) ve her noktasında özkütlesi aynı olan (türdeş) bir cismin ağırlığı G = m·g = d·V·g = d·(A·h)·g'dir. Bunu alana böldüğümüzde:

**P = (d·A·h·g) / A = h·d·g**

elde edilir. Burada h cismin **zemine dik yüksekliği** (m), d özkütlesi (kg/m³), g yer çekimi ivmesidir (m/s²). Bu sonuç çok önemlidir: **Düzgün türdeş bir cismin zemine yaptığı basınç taban alanına bağlı değildir.** Aynı maddeden yapılmış, boyları eşit ince ve kalın iki silindirin basınçları eşittir; kalın olanın ağırlığı fazladır ama alanı da aynı oranda büyüktür.

Bu bağıntının kullanılabilmesi için cismin **düzgün** (yukarı doğru daralmayan ya da genişlemeyen) ve **türdeş** olması gerekir. Koni, piramit ya da ters konmuş kesik koni gibi cisimlerde mutlaka P = G / A kullanılmalıdır.

### Kesme ve üst üste koyma

- Düzgün türdeş bir prizma **düşey doğrultuda** kesilip bir parçası kaldırılırsa, kalan parçanın basıncı **değişmez** (h ve d değişmemiştir; ağırlık ve alan aynı oranda azalmıştır).
- **Yatay doğrultuda** kesilip üst kısmı kaldırılırsa yükseklik azaldığından basınç **azalır**.
- Bir cismin üzerine başka bir cisim konursa zemine etkiyen kuvvet toplam ağırlık olur: P = (G₁ + G₂) / A_temas. Üstteki cismin alttakine yaptığı basınç ise G₂ / (iki cismin ortak temas alanı) ile bulunur.

### Katılar kuvveti iletir

Katılar, üzerlerine uygulanan **kuvveti** aynı doğrultuda ve aynı büyüklükte iletir; basıncı ise iletmez. Çiviyi düşünün: çekiç başa (geniş yüz) belli bir kuvvet uygular, aynı kuvvet sivri uca iletilir, uç alanı çok küçük olduğu için tahtaya yapılan basınç çok büyük olur. Sıvılarda durum farklıdır; sıvılar basıncı iletir (Pascal ilkesi).

:::ornek Örnek 1 — Katı basıncı
Boyutları 20 cm × 10 cm × 5 cm olan türdeş bir tuğlanın kütlesi 2 kg'dır. Tuğla yatay zemine farklı yüzleri üzerine konuluyor.

Tuğlanın zemine yapabileceği en büyük basıncın en küçük basınca oranı kaçtır? (g = 10 m/s²)

A) 1/4
B) 1
C) 2
D) 4
E) 8
---
Ağırlık her durumda G = m·g = 2·10 = 20 N'dur. Basınç P = G / A olduğundan en büyük basınç en küçük yüzde, en küçük basınç en büyük yüzde oluşur.

- En küçük yüz: 10 cm × 5 cm = 50 cm² = 0,005 m² → P = 20 / 0,005 = 4000 Pa
- En büyük yüz: 20 cm × 10 cm = 200 cm² = 0,02 m² → P = 20 / 0,02 = 1000 Pa

Oran 4000 / 1000 = 4'tür. **Kontrol:** Tuğla düzgün ve türdeş olduğundan P = h·d·g ile de bulunabilir. Hacim 1000 cm³ = 10⁻³ m³, özkütle d = 2 / 10⁻³ = 2000 kg/m³. Dik durumda h = 0,2 m → 0,2·2000·10 = 4000 Pa; yatık durumda h = 0,05 m → 0,05·2000·10 = 1000 Pa. Oran yine 4'tür (yüksekliklerin oranı 20 / 5 = 4). A seçeneği oranı ters kurana, E seçeneği alanların değil kenarların oranını karıştırana tuzaktır. **Doğru cevap: D.**
:::

## 3. Durgun Sıvıların Basıncı

### Sıvı basıncının kaynağı ve bağıntısı

Bir kaptaki sıvı, tanecikleri arasındaki çekim ve yer çekimi nedeniyle hem tabana hem de kabın yan yüzeylerine kuvvet uygular. Sıvının içindeki bir noktayı, üzerindeki sıvı sütununun ağırlığı ezer. Taban alanı A, yüksekliği h olan bir sıvı sütununun ağırlığı d·A·h·g olduğundan:

**P_sıvı = h·d·g**

- h: noktanın sıvının **serbest (açık) yüzeyinden** düşey derinliği (m) — kabın tabanından olan yükseklik değil!
- d: sıvının özkütlesi (kg/m³)
- g: yer çekimi ivmesi (m/s²)

Bu bağıntının sonuçları:

1. Sıvı basıncı **derinlikle doğru orantılı** artar. Barajların gövdesi bu yüzden aşağıya doğru kalınlaşır; derin dalışlarda dalgıçlar özel donanım kullanır; su kulesi yüksek yapılarak musluklarda yeterli basınç sağlanır.
2. Sıvı basıncı **kabın şekline, taban alanına ve sıvının toplam miktarına bağlı değildir.** Bu durum "hidrostatik paradoks" olarak bilinir: taban alanları farklı fakat sıvı yükseklikleri aynı olan kaplarda (aynı sıvıyla) tabandaki sıvı basınçları eşittir.
3. Durgun sıvıda **aynı derinlikteki bütün noktalarda basınç eşittir** ve bu basınç **her yönde** aynı büyüklükte etki eder. Bu nedenle sıvı basıncı kabın yan yüzeylerine de etki eder; delikli bir şişeden en hızlı su en alttaki delikten fışkırır.

### Toplam basınç

Kabın ağzı açıksa sıvının yüzeyine açık hava basıncı (P₀) da etki eder. Bir noktadaki **toplam (mutlak) basınç** P = P₀ + h·d·g olur. Sorularda "açık hava basıncını ihmal ediniz" ya da "yalnızca sıvı basıncı" ifadesi yoksa toplam basıncın sorulup sorulmadığına dikkat edilmelidir. Suda (d = 1000 kg/m³, g = 10 m/s²) her **10 m** derinlik yaklaşık **10⁵ Pa ≈ 1 atm** ek basınç demektir. Bu nedenle 20 m derinlikteki bir dalgıca etkiyen toplam basınç yaklaşık 3 atm'dir.

### Karışmayan sıvılar

Bir kapta birbirine karışmayan birden fazla sıvı varsa sıvılar özkütlelerine göre sıralanır: **özkütlesi büyük olan en altta** bulunur. Tabandaki toplam sıvı basıncı katmanların basınçlarının toplamıdır:

**P_taban = h₁·d₁·g + h₂·d₂·g + …**

### Tabana etkiyen kuvvet ve kabın şekli

Sıvının kap tabanına uyguladığı kuvvet **F = P·A_taban = h·d·g·A_taban** ile hesaplanır. Bu kuvvet her zaman sıvının ağırlığına eşit değildir:

| Kabın biçimi | Tabana etkiyen kuvvet (F) ile sıvı ağırlığı (G) |
|---|---|
| Düzgün (silindir, prizma) | F = G |
| Ağzı geniş, tabanı dar (yukarı açılan) | F < G (fazla ağırlığı eğik yan yüzeyler taşır) |
| Ağzı dar, tabanı geniş (yukarı daralan) | F > G (yan yüzeyler sıvıyı aşağı iter) |

Bu tablo özellikle "kap ters çevrilirse tabandaki basınç ve kuvvet nasıl değişir?" sorularında kullanılır. Ters çevirmede sıvının hacmi aynı kalır ama yüksekliği değişir; basınç yeni yüksekliğe göre hesaplanmalıdır.

### Yan yüzeye etkiyen ortalama basınç

Dikdörtgen biçimli bir yan yüzeyde basınç üstte sıfırdan (yalnızca sıvı basıncı düşünülürse) altta h·d·g'ye kadar doğrusal artar. Bu yüzden yan yüzeye etkiyen **ortalama basınç (h/2)·d·g**, yan yüzeye etkiyen kuvvet ise F = (h/2)·d·g·A_yan olur.

:::ornek Örnek 2 — Karışmayan sıvılar
Taban alanı 50 cm² olan silindir biçimli bir kapta 20 cm yüksekliğinde su ve suyun üzerinde suyla karışmayan 10 cm yüksekliğinde yağ vardır.

Sıvıların kap tabanına yaptığı toplam basınç kaç Pa'dır? (d_su = 1000 kg/m³, d_yağ = 800 kg/m³, g = 10 m/s², açık hava basıncı ihmal ediliyor.)

A) 1800
B) 2000
C) 2400
D) 2800
E) 3000
---
Her katmanın basıncını ayrı hesaplayıp toplarız (yükseklikleri metreye çeviriyoruz):

- Yağ: 0,1·800·10 = 800 Pa
- Su: 0,2·1000·10 = 2000 Pa
- Toplam: 800 + 2000 = **2800 Pa**

**Kontrol:** Kap düzgün olduğundan tabana etkiyen kuvvet sıvıların toplam ağırlığına eşit olmalıdır. F = P·A = 2800·0,005 = 14 N. Ağırlıklarla: yağ hacmi 500 cm³ → 0,4 kg → 4 N; su hacmi 1000 cm³ → 1 kg → 10 N; toplam 14 N. Sonuçlar tutarlıdır. E seçeneği 30 cm'nin tamamını su sanan, B seçeneği yalnız suyu hesaplayan öğrenciye tuzaktır. **Doğru cevap: D.**
:::

### Bileşik kaplar ve U borusu

Alt kısımlarından birbirine bağlı kaplara **bileşik kaplar** denir. İçlerine **tek bir sıvı** konduğunda, kolların biçimi ve genişliği ne olursa olsun sıvı her kolda **aynı yükseklikte** durur (kollardaki açık hava basıncı aynı olduğu sürece). Çaydanlığın gövdesi ile emziği, su terazisi, şehir su şebekeleri ve kanal kapakları (savaklar) bu ilkeyle çalışır.

U borusuna birbirine karışmayan iki farklı sıvı konduğunda seviyeler eşit olmaz. Çözüm için şu kural kullanılır: **Aynı sıvı içinde, aynı yatay düzlemde bulunan noktaların basınçları eşittir.** Bu düzlem genellikle iki sıvının **ayrım yüzeyinden** geçirilir:

**h₁·d₁ = h₂·d₂** (yükseklikler ayrım yüzeyinden itibaren ölçülür)

Özkütlesi küçük olan sıvının sütunu daha uzun olur. Bu yöntem, özkütlesi bilinmeyen bir sıvının özkütlesini ölçmekte de kullanılır.

:::ornek Örnek 3 — U borusu
İçinde cıva bulunan U biçimli bir borunun sol koluna 27,2 cm yüksekliğinde su dökülüyor. Su ile cıva birbirine karışmıyor.

Denge sağlandığında iki koldaki cıva yüzeyleri arasındaki düşey seviye farkı kaç cm olur? (d_su = 1 g/cm³, d_cıva = 13,6 g/cm³)

A) 1
B) 2
C) 2,72
D) 13,6
E) 27,2
---
Su–cıva ayrım yüzeyinden geçen yatay düzlemi referans alalım. Sol kolda bu düzlemin üstünde yalnızca 27,2 cm su, sağ kolda ise h kadar cıva vardır. Aynı düzlemdeki (cıva içindeki) noktaların basınçları eşit olduğundan:

h_su·d_su = h_cıva·d_cıva → 27,2·1 = h·13,6 → h = 27,2 / 13,6 = **2 cm**

Sağ koldaki cıva yüzeyi, sol koldaki cıva yüzeyinden 2 cm yukarıdadır. **Kontrol:** 2·13,6 = 27,2 ✓. Cıva sudan 13,6 kat yoğun olduğu için aynı basıncı 13,6 kat kısa bir sütunla sağlar. **Doğru cevap: B.**
:::

## 4. Pascal İlkesi ve Su Cenderesi

**Pascal ilkesi:** Kapalı bir kaptaki sıvıya (genel olarak sıkıştırılamayan akışkana) uygulanan **ek basınç**, sıvı tarafından **her yöne ve her noktaya aynen** iletilir. Sıvılar neredeyse sıkıştırılamaz; bu nedenle bir noktaya uygulanan basınç artışı sıvının her yerine eşit miktarda yansır.

### Su cenderesi (hidrolik pres)

Kesit alanları farklı iki pistonun bir sıvıyla bağlandığı düzenekte küçük pistona F₁ kuvveti uygulanırsa oluşan basınç F₁ / A₁'dir. Bu basınç büyük pistona aynen iletildiğinden:

**F₁ / A₁ = F₂ / A₂** ya da **F₂ = F₁·(A₂ / A₁)**

Büyük piston, küçük pistondan kaç kat geniş ise kuvvet o kadar kat büyür. Ancak bu "bedava kuvvet" değildir: **enerji (iş) korunur.** Küçük piston x₁ kadar itildiğinde yer değiştiren sıvı hacmi (A₁·x₁) büyük pistonu x₂ kadar yükseltir:

**A₁·x₁ = A₂·x₂** ve buradan **F₁·x₁ = F₂·x₂**

Yani kuvvetten kazanılan, yoldan kaybedilir. Hidrolik kriko, araçlardaki hidrolik fren sistemi, berber ve dişçi koltukları, iş makinelerinin kepçe kolları ve hidrolik asansörler bu ilkeyle çalışır.

:::ornek Örnek 4 — Hidrolik pres
Bir su cenderesinde küçük pistonun kesit alanı 20 cm², büyük pistonunki 400 cm²'dir. Küçük pistona 50 N kuvvet uygulanarak piston 40 cm aşağı itiliyor.

Büyük pistonun uygulayabileceği kuvvet ve büyük pistonun yükselme miktarı aşağıdakilerden hangisinde doğru verilmiştir? (Pistonların ağırlıkları ve sürtünme önemsizdir.)

A) 1000 N — 2 cm
B) 1000 N — 40 cm
C) 2,5 N — 800 cm
D) 2500 N — 2 cm
E) 100 N — 20 cm
---
**Kuvvet:** F₁ / A₁ = F₂ / A₂ → 50 / 20 = F₂ / 400 → F₂ = 50·20 = **1000 N**. (Alan 20 kat, kuvvet 20 kat.)

**Yol:** Sıvı sıkıştırılamaz; küçük pistonun ittiği hacim büyük pistonu yükseltir: A₁·x₁ = A₂·x₂ → 20·40 = 400·x₂ → x₂ = 800 / 400 = **2 cm**.

**Kontrol (iş korunumu):** F₁·x₁ = 50·0,4 = 20 J; F₂·x₂ = 1000·0,02 = 20 J ✓. B seçeneği hacim korunumunu unutup yolu aynı sanan öğrenciye; C seçeneği oranı ters kurana tuzaktır. **Doğru cevap: A.**
:::

## 5. Açık Hava Basıncı

### Atmosferin basıncı

Dünya'yı saran hava tabakasının (atmosferin) ağırlığından kaynaklanan basınca **açık hava basıncı (atmosfer basıncı)** denir. Atmosferin tamamı Dünya yüzeyindeki her noktaya, üzerindeki hava sütununun ağırlığı kadar basınç uygular. Bu basınç her yönde etki eder; vücudumuzun içindeki basınç da dışarıdakine yakın olduğu için onu hissetmeyiz.

### Torricelli deneyi

Evangelista Torricelli, yaklaşık 1 m uzunluğunda, bir ucu kapalı cam boruyu cıvayla doldurup ağzını kapatarak cıva dolu bir kaba ters çevirdi. Boru açıldığında cıva bir miktar alçaldı ve kaptaki cıva yüzeyinden itibaren **yaklaşık 76 cm** yükseklikte durdu. Borunun üst kısmında kalan boşluk neredeyse vakumdur (az miktarda cıva buharı içerir). Kaptaki cıva yüzeyine etkiyen açık hava basıncı, borudaki 76 cm'lik cıva sütununun basıncını dengeler:

**P₀ = h·d_cıva·g** → deniz seviyesinde, 0 °C'de **1 atm = 76 cmHg ≈ 1,013·10⁵ Pa**

Deneyin önemli sonuçları şunlardır:

- Cıva yüksekliği borunun **kesitine, uzunluğuna (yeterince uzunsa) ve eğikliğine bağlı değildir.** Boru eğilirse cıva borunun daha uzun bir kısmını doldurur ama **düşey yükseklik** yine 76 cm'dir.
- Deney cıva yerine suyla yapılsaydı su sütunu yaklaşık 76·13,6 ≈ 1034 cm ≈ **10,3 m** yükselirdi. Cıvanın tercih edilme nedeni yüksek özkütlesidir.
- **Deniz seviyesinden yükseldikçe** üstte kalan hava sütunu kısalır ve havanın özkütlesi azalır; bu yüzden **açık hava basıncı azalır**, cıva sütunu kısalır. Basınç yükseklikle doğrusal değil, giderek azalan bir hızla düşer.

### Açık hava basıncıyla ilgili olaylar

- **Kaynama noktası:** Bir sıvı, buhar basıncı dış basınca eşit olduğunda kaynar. Yükseklerde açık hava basıncı düşük olduğundan su 100 °C'nin altında kaynar; yemekler geç pişer. **Düdüklü tencere** içteki basıncı artırarak kaynama sıcaklığını yükseltir ve yemeği daha kısa sürede pişirir.
- **Pipet, enjektör, vantuz, damlalık:** Pipetin ya da enjektörün içindeki hava basıncı düşürülür; sıvıyı yukarı iten **açık hava basıncıdır**. Vantuzun altındaki hava çıkarıldığında dışarıdaki açık hava basıncı vantuzu yüzeye bastırır.
- **Bardak deneyi:** Ağzına kadar dolu bir bardağın üzerine kâğıt kapatılıp ters çevrildiğinde suyun dökülmemesi açık hava basıncının kâğıdı alttan itmesiyle açıklanır.
- **Kulak tıkanması:** Uçak yükselirken ya da hızla dağa çıkılırken dış basınç azalır, kulak zarının iki yanındaki basınç farkı kulakta tıkanma hissi yaratır.

### Ölçüm aletleri

| Alet | Ölçtüğü büyüklük |
|---|---|
| Barometre | Açık hava basıncı (cıvalı ya da metal/aneroid barometre) |
| Altimetre | Basınç ölçümünden yükseklik bulur (uçak, dağcılık) |
| Manometre | Kapalı kaptaki gaz basıncı |
| Basınçölçer (lastik manometresi) | Lastik, tüp gibi kaplardaki basınç |

**Açık uçlu manometrede** U borusunun bir kolu gaz haznesine bağlı, diğer kolu açık havaya açıktır. Borudaki sıvı (çoğunlukla cıva) gaz kolunda h kadar **aşağıdaysa** gaz basıncı açık hava basıncından büyüktür: P_gaz = P₀ + h. Gaz kolunda h kadar **yukarıdaysa** P_gaz = P₀ − h'dir. **Kapalı uçlu manometrede** ise kapalı kolun üstü boşluk olduğundan P_gaz = h olur ve ölçüm açık hava basıncından bağımsızdır.

:::dikkat Sık yapılan hata
"Torricelli deneyinde daha geniş bir boru kullanılırsa cıva daha az yükselir" düşüncesi yanlıştır. Sıvı basıncı kesitten bağımsız olduğu için cıva her boruda aynı **düşey** yüksekliğe çıkar. Benzer biçimde boru eğildiğinde düşey yükseklik değil, borudaki cıvanın **uzunluğu** artar. Cıva yüksekliğini değiştiren yalnızca **açık hava basıncı** (yer, rakım, hava durumu) ve kullanılan **sıvının özkütlesi**dir.
:::

## 6. Gaz Basıncı ve Boyle Yasası

Kapalı bir kaptaki gazın tanecikleri durmadan rastgele hareket eder ve kabın çeperlerine çarpar. Bu çarpışmaların çeperin birim alanına uyguladığı ortalama kuvvet **gaz basıncını** oluşturur. Sıvı basıncından farklı olarak küçük bir kaptaki gazın basıncı kabın her noktasında hemen hemen aynıdır (gazın kendi ağırlığından doğan fark ihmal edilecek kadar küçüktür).

Gaz basıncı şu durumlarda **artar**:

- Kaba aynı sıcaklıkta gaz eklenirse (tanecik sayısı artar, çarpışma sayısı artar),
- Gaz ısıtılırsa (taneciklerin hızı ve çarpma şiddeti artar),
- Kabın hacmi küçültülürse (aynı tanecikler daha küçük alana daha sık çarpar).

### Boyle yasası

Sabit sıcaklıkta ve sabit miktardaki bir gazın basıncı ile hacmi **ters orantılıdır**:

**P₁·V₁ = P₂·V₂** (sıcaklık ve gaz miktarı sabit)

Hacim yarıya inerse basınç iki katına çıkar; hacim üç katına çıkarsa basınç üçte birine iner. Bisiklet pompası, dalış tüpleri, balonun yükseklere çıktıkça şişmesi Boyle yasasıyla açıklanır. Genel durumda gazlar için **P·V = n·R·T** ideal gaz denklemi kullanılır (T: kelvin cinsinden mutlak sıcaklık); bu bağıntının ayrıntısı kimya dersinin gazlar konusunda işlenir. Burada bilinmesi gereken, basıncın tanecik sayısı ve mutlak sıcaklıkla doğru, hacimle ters orantılı olduğudur.

:::ornek Örnek 5 — Manometre ve Boyle yasası
Hacmi 4 L olan kapalı bir kaptaki gazın basıncı, açık uçlu bir cıva manometresiyle ölçülüyor. Gaz kolundaki cıva yüzeyi, açık koldaki cıva yüzeyinden 24 cm aşağıdadır. Açık hava basıncı 76 cmHg'dir.

Gaz, sıcaklığı değiştirilmeden 4 L'den 2,5 L'ye sıkıştırılırsa yeni basıncı kaç cmHg olur?

A) 52
B) 100
C) 121,6
D) 160
E) 200
---
**1. adım — İlk basınç:** Gaz kolundaki cıva aşağıda olduğuna göre gaz, cıvayı açık kola doğru itmektedir; gaz basıncı açık hava basıncından büyüktür:

P₁ = P₀ + h = 76 + 24 = 100 cmHg

**2. adım — Boyle yasası:** P₁·V₁ = P₂·V₂ → 100·4 = P₂·2,5 → P₂ = 400 / 2,5 = **160 cmHg**

**Kontrol:** Hacim 4 / 2,5 = 1,6 kat azaldı; basınç 100·1,6 = 160 cmHg oldu ✓. A seçeneği ilk basıncı 76 − 24 = 52 sanana, B seçeneği yalnız ilk basıncı bulup duran öğrenciye tuzaktır. C seçeneği ise manometre okumasını unutup ilk basıncı 76 cmHg alarak yapılan hesabın sonucudur (76·4 / 2,5 = 121,6). **Doğru cevap: D.**
:::

## 7. Akışkanlarda Hız ve Basınç

Sıvılar ve gazlar akabildikleri için ortak adla **akışkan** olarak anılır. Hareket hâlindeki akışkanlarda iki temel ilke vardır.

### Süreklilik denklemi

Sıkıştırılamayan bir akışkan bir borudan akarken birim zamanda borunun her kesitinden **aynı hacimde** akışkan geçer (hiçbir yerde birikmez). Bu nedenle:

**A₁·v₁ = A₂·v₂**

Boru daraldıkça akış hızı artar. Bahçe hortumunun ucu parmakla kısmen kapatıldığında suyun daha uzağa fışkırması, nehrin dar boğazlarda hızlanması bu ilkeyle açıklanır.

### Bernoulli ilkesi: hız arttıkça basınç azalır

Daniel Bernoulli'nin adıyla anılan ilkeye göre, yatay akışta **akışkanın hızının büyük olduğu yerde basıncı küçük, hızının küçük olduğu yerde basıncı büyüktür.** Enerji korunumunun akışkanlara uygulanmasıdır: akışkan hızlanırken kinetik enerjisi artar, bu artış basınçtan "ödenir".

Günlük hayattan örnekler:

- **Uçak kanadı:** Kanadın biçimi ve hücum açısı nedeniyle üst yüzeyde hava daha hızlı akar, basınç düşer; alttaki daha büyük basınç kanadı yukarı iter. (Gerçekte kanadın havayı aşağı doğru saptırması da kaldırmaya katkı yapar; ortaöğretim düzeyindeki açıklama hız–basınç ilişkisine dayanır.)
- **Fırtınada çatıların uçması:** Çatının üstünden hızla geçen rüzgâr çatı üzerindeki basıncı düşürür; evin içindeki durgun havanın basıncı çatıyı yukarı iter.
- **Hızlı geçen tren ya da tır:** Araçla kişi arasındaki hava hızlanır, basınç düşer; kişinin arkasındaki yüksek basınç onu araca doğru iter. Peronlardaki güvenlik çizgisi bu yüzdendir.
- **Sprey ve parfüm şişesi, boya tabancası:** Borunun ağzından hızla geçen hava orada basıncı düşürür; kaptaki sıvı açık hava basıncıyla boruda yükselir ve püskürür.
- **İki kâğıt arasına üflemek:** Kâğıtlar birbirinden uzaklaşmaz, aksine birbirine yaklaşır; çünkü arada hızlanan havanın basıncı düşer.
- **Rüzgârda şemsiyenin ters dönmesi** ve **açık pencereden perdenin dışarı çekilmesi** de aynı ilkeyle açıklanır.

:::ornek Örnek 6 — Süreklilik ve basınç
Yatay bir borunun geniş kısmının kesit alanı 12 cm², dar kısmınınki 3 cm²'dir. Borudan akan suyun geniş kısımdaki hızı 2 m/s'dir.

Suyun dar kısımdaki hızı ve dar kısımdaki basıncın geniş kısma göre durumu aşağıdakilerden hangisidir?

A) 0,5 m/s — daha büyük
B) 0,5 m/s — daha küçük
C) 8 m/s — daha büyük
D) 8 m/s — daha küçük
E) 2 m/s — eşit
---
Süreklilik denklemi: A₁·v₁ = A₂·v₂ → 12·2 = 3·v₂ → v₂ = 24 / 3 = **8 m/s**. Alan 4 kat küçüldüğü için hız 4 kat artmıştır.

Bernoulli ilkesine göre yatay akışta hızın arttığı yerde basınç azalır; dar kısımdaki basınç **daha küçüktür**. "Dar yerde su sıkışır, basınç artar" sezgisi yanlıştır; C seçeneği bu yanlış sezgiye tuzaktır. **Doğru cevap: D.**
:::

## 8. Kaldırma Kuvveti ve Arşimet İlkesi

### Kaldırma kuvvetinin nedeni

Sıvıya batırılmış bir cismin **alt yüzeyi**, üst yüzeyinden daha derindedir; bu yüzden alt yüzeye etkiyen sıvı basıncı daha büyüktür. Yan yüzeylere etkiyen kuvvetler birbirini dengeler, fakat alt ve üst yüzeyler arasındaki basınç farkı **yukarı yönlü** bir net kuvvet oluşturur. Bu kuvvete **kaldırma kuvveti** denir.

Taban alanı A olan, üst yüzeyi h₁, alt yüzeyi h₂ derinliğinde bir prizma için: F_k = (h₂ − h₁)·d_sıvı·g·A = V·d_sıvı·g. Böylece kaldırma kuvvetinin, cismin hacmi kadar sıvının ağırlığına eşit olduğu matematiksel olarak da görülür.

### Arşimet ilkesi

**Bir akışkana kısmen ya da tamamen batırılan cisme, yerini değiştirdiği akışkanın ağırlığına eşit büyüklükte, yukarı yönlü bir kaldırma kuvveti etki eder.**

**F_k = V_batan·d_sıvı·g**

- V_batan: cismin sıvı içinde kalan hacmi (m³)
- d_sıvı: **sıvının** özkütlesi (kg/m³)
- F_k: newton (N)

Kaldırma kuvveti **cismin kütlesine, özkütlesine, şekline ve batma derinliğine bağlı değildir** (tamamen batmış cisim daha derine indirilse kaldırma kuvveti değişmez). Yalnızca batan hacme, sıvının özkütlesine ve g'ye bağlıdır. Aynı hacimdeki demir ve alüminyum küreler suya tamamen batırılırsa kaldırma kuvvetleri eşittir.

### Görünür ağırlık ve dinamometre yöntemi

Bir cisim dinamometreye asılıp sıvıya batırıldığında dinamometrenin gösterdiği değer azalır. Bu değere **görünür (sıvı içindeki) ağırlık** denir:

**G_görünür = G − F_k** ve dolayısıyla **F_k = G_havada − G_sıvıda**

Bu yöntemle önce kaldırma kuvveti, sonra cismin hacmi (V = F_k / (d_sıvı·g)) ve özkütlesi (d = m / V) bulunabilir. Arşimet'in kralın tacının saf altından olup olmadığını anlamak için hacim ölçümünden yararlandığı anlatılır; bu öykü, özkütle ile hacim arasındaki ilişkinin klasik bir örneği olarak aktarılır.

### Taşırma kabı

Ağzına kadar dolu bir taşırma kabına cisim bırakıldığında taşan sıvının hacmi **batan hacme**, taşan sıvının ağırlığı ise **kaldırma kuvvetine** eşittir. Cisim yüzüyorsa taşan sıvının ağırlığı cismin ağırlığına da eşittir; bu yüzden kabın toplam ağırlığı değişmez. Cisim batıyorsa taşan sıvı cismin ağırlığından hafiftir ve kabın toplam ağırlığı artar.

:::ornek Örnek 7 — Dinamometre ile özkütle bulma
Bir cisim dinamometreye asıldığında havada 24 N, suya tamamen batırıldığında 18 N, X sıvısına tamamen batırıldığında 19,2 N gösteriyor.

X sıvısının özkütlesi kaç kg/m³'tür? (d_su = 1000 kg/m³, g = 10 m/s²)

A) 600
B) 750
C) 800
D) 1200
E) 4000
---
**1. adım — Sudaki kaldırma kuvveti:** F_k(su) = 24 − 18 = 6 N

**2. adım — Cismin hacmi:** V = F_k / (d_su·g) = 6 / (1000·10) = 6·10⁻⁴ m³

**3. adım — X sıvısındaki kaldırma kuvveti:** F_k(X) = 24 − 19,2 = 4,8 N

**4. adım — X'in özkütlesi:** d_X = F_k(X) / (V·g) = 4,8 / (6·10⁻⁴·10) = 4,8 / 6·10⁻³ = **800 kg/m³**

**Kısa yol (kontrol):** Hacim aynı olduğundan kaldırma kuvvetleri özkütlelerle orantılıdır: d_X / d_su = 4,8 / 6 = 0,8 → d_X = 800 kg/m³ ✓. E seçeneği (4000 kg/m³) cismin özkütlesidir (kütle 2,4 kg, hacim 6·10⁻⁴ m³); soruyu yanlış okuyana tuzaktır. **Doğru cevap: C.**
:::

## 9. Yüzme, Askıda Kalma ve Batma

Sıvıya bırakılan bir cisme iki kuvvet etki eder: aşağı yönlü ağırlık (G = V_cisim·d_cisim·g) ve yukarı yönlü kaldırma kuvveti. Cismin ne yapacağını **özkütlelerin karşılaştırılması** belirler:

| Durum | Özkütle koşulu | Kuvvet dengesi |
|---|---|---|
| Yüzme | d_cisim < d_sıvı | F_k = G; cismin bir kısmı sıvı dışında |
| Askıda kalma | d_cisim = d_sıvı | F_k = G; cisim tamamen batık, sıvının herhangi bir yerinde durabilir |
| Batma | d_cisim > d_sıvı | F_k < G; cisim tabana iner, taban N = G − F_k kadar tepki uygular |

### Yüzen cisimde batan hacim oranı

Yüzen cisimde F_k = G olduğundan V_batan·d_sıvı·g = V·d_cisim·g ve buradan:

**V_batan / V = d_cisim / d_sıvı**

Özkütlesi 0,8 g/cm³ olan tahta suda hacminin %80'i batık yüzer. Buzun özkütlesi yaklaşık 0,92 g/cm³ olduğundan buz kütleleri tatlı suda hacimlerinin yaklaşık %92'si suyun altında kalacak biçimde yüzer; deniz suyunda bu oran biraz daha azdır. "Buzdağının görünen kısmı" deyimi buradan gelir.

### Aynı cismin farklı sıvılarda yüzmesi

Bir cisim iki farklı sıvıda da yüzüyorsa **her iki durumda da kaldırma kuvveti ağırlığa eşittir**; yani kaldırma kuvvetleri eşittir. Değişen, batan hacimdir: özkütlesi büyük sıvıda daha az hacim batar. Nehirden denize geçen geminin su çekiminin azalması bu yüzdendir. Gemilerin gövdesindeki **yükleme (Plimsoll) çizgileri** de farklı su türlerine ve mevsimlere göre güvenli batma sınırlarını gösterir.

### Uygulamalar

- **Gemi:** Çelikten yapılmasına karşın içi boş, büyük hacimli gövdesi sayesinde gemi bütününün **ortalama özkütlesi** sudan küçüktür; bu yüzden yüzer.
- **Denizaltı:** Balast tanklarına su alarak ortalama özkütlesini artırır ve dalar; basınçlı havayla suyu boşaltarak özkütlesini azaltır ve yüzeye çıkar. Askıda kalmak için ortalama özkütleyi deniz suyununkine eşitler.
- **Balıklar:** Pek çok balık, yüzme kesesindeki gaz miktarını değiştirerek ortalama özkütlesini ayarlar.
- **Hidrometre (dansimetre):** Sıvıda yüzen, alt kısmı ağırlaştırılmış dereceli bir cam çubuktur. Özkütlesi büyük sıvıda daha az batar; batma derinliğinden sıvının özkütlesi okunur (akü sıvısı, süt, şıra ölçümü).
- **Can yeleği ve simit:** Düşük özkütleli malzeme, kişinin ortalama özkütlesini azaltır.
- **Gazlarda kaldırma kuvveti:** Arşimet ilkesi gazlar için de geçerlidir. Sıcak hava balonunda ısıtılan havanın özkütlesi dışarıdaki soğuk havanınkinden küçüktür; balonun toplam ağırlığı, yerini değiştirdiği havanın ağırlığından küçük olduğunda balon yükselir. Helyum balonları da aynı nedenle yükselir. Havanın özkütlesi yükseldikçe azaldığından balon belli bir yükseklikte dengeye gelir.

:::ornek Örnek 8 — Batma ve tabanın tepkisi
Kütlesi 2 kg, hacmi 800 cm³ olan bir cisim su dolu bir kaba bırakılıyor.

Cisim dengeye geldiğinde kabın tabanının cisme uyguladığı tepki kuvveti kaç N olur? (d_su = 1000 kg/m³, g = 10 m/s²)

A) 0
B) 8
C) 12
D) 20
E) 28
---
**1. adım — Cisim batar mı?** d_cisim = 2000 g / 800 cm³ = 2,5 g/cm³ > 1 g/cm³; cisim batar ve tabana oturur.

**2. adım — Kuvvetler:** G = m·g = 2·10 = 20 N. Cisim tamamen batık olduğundan V_batan = 800 cm³ = 8·10⁻⁴ m³ ve F_k = 8·10⁻⁴·1000·10 = 8 N.

**3. adım — Denge:** Yukarı yönlü kuvvetler (F_k + N) aşağı yönlü ağırlığa eşittir: N = G − F_k = 20 − 8 = **12 N**.

**Kontrol:** 8 + 12 = 20 ✓. D seçeneği kaldırma kuvvetini unutan, B seçeneği yalnızca kaldırma kuvvetini bulan, E seçeneği kuvvetleri toplayan öğrenciye tuzaktır. **Doğru cevap: C.**
:::

:::ornek Örnek 9 — İki sıvıda yüzme
Bir cisim suda hacminin 3/4'ü batık olarak yüzmektedir. Aynı cisim özkütlesi 1,25 g/cm³ olan bir sıvıya konuyor.

Cismin bu sıvıda hacminin yüzde kaçı batık olarak yüzer? (d_su = 1 g/cm³)

A) %40
B) %60
C) %75
D) %80
E) %94
---
**1. adım — Cismin özkütlesi:** Yüzen cisimde V_batan / V = d_cisim / d_sıvı → 3/4 = d_cisim / 1 → d_cisim = 0,75 g/cm³.

**2. adım — Yeni sıvıda oran:** V_batan / V = 0,75 / 1,25 = **0,6** → hacminin %60'ı batık.

**Kontrol:** Sıvının özkütlesi sudan büyük olduğu için batan oranın %75'ten **küçük** çıkması beklenir; %60 bu beklentiye uyar. İki durumda da kaldırma kuvveti ağırlığa eşittir (değişmez). C seçeneği oranın değişmediğini, E seçeneği (0,75·1,25 ≈ 0,94) oranı ters kurmayı yansıtır. **Doğru cevap: B.**
:::

:::dikkat Sık yapılan hata
"Ağır cisme büyük kaldırma kuvveti etki eder" yanlıştır. Kaldırma kuvveti F_k = V_batan·d_sıvı·g'dir; formülde cismin kütlesi ya da özkütlesi **yoktur**. Aynı hacimdeki demir bilye ile tahta bilye suya **tamamen batırılırsa** kaldırma kuvvetleri eşittir. Ancak serbest bırakıldıklarında tahta yüzer ve batan hacmi azalır; bu durumda tahtaya etkiyen kaldırma kuvveti demirinkinden küçük olur. Soruda cismin "tamamen batırıldığı" mı, "serbest bırakıldığı" mı belirtilmiş, mutlaka kontrol edin.
:::

:::ornek Örnek 10 — Kavramsal değerlendirme
Aşağıdaki yargıları inceleyiniz:

I. Tamamen batmış bir cisim daha derine indirildikçe kaldırma kuvveti artar.
II. Yüzen bir gemi tatlı sudan tuzlu suya geçtiğinde kaldırma kuvveti değişmez.
III. Fırtınada çatıların uçması, çatının üstündeki hızlı hava akımının basıncı düşürmesiyle açıklanır.

Yargılarından hangileri doğrudur?

A) Yalnız I
B) Yalnız II
C) I ve III
D) II ve III
E) I, II ve III
---
**I. yanlış:** Derinlik arttıkça üst ve alt yüzeylere etkiyen basınçların ikisi de aynı miktarda artar; aradaki fark (ve kaldırma kuvveti) değişmez. F_k bağıntısında derinlik yer almaz.

**II. doğru:** Gemi iki ortamda da yüzdüğü için F_k = G'dir; ağırlık değişmediği için kaldırma kuvveti de değişmez. Değişen yalnızca batan hacimdir (tuzlu suda azalır).

**III. doğru:** Bernoulli ilkesine göre hızın arttığı yerde basınç azalır; içerideki yüksek basınç çatıyı yukarı iter. **Doğru cevap: D.**
:::

## 10. Özet Tablo

| Konu | Temel bağıntı | Bağlı olduğu / olmadığı |
|---|---|---|
| Katı basıncı | P = F / A | Kuvvet ve temas alanına bağlı |
| Düzgün türdeş katı | P = h·d·g | Taban alanına bağlı değil |
| Sıvı basıncı | P = h·d·g | Kabın şekline ve sıvı miktarına bağlı değil |
| Toplam basınç | P = P₀ + h·d·g | Açık hava basıncı eklenir |
| Tabana kuvvet | F = P·A_taban | Kap şekline göre G'den büyük, küçük ya da eşit |
| U borusu | h₁·d₁ = h₂·d₂ | Ayrım yüzeyinden ölçülür |
| Pascal ilkesi | F₁ / A₁ = F₂ / A₂; A₁·x₁ = A₂·x₂ | İş korunur |
| Açık hava basıncı | 1 atm = 76 cmHg ≈ 10⁵ Pa | Yükseldikçe azalır |
| Boyle yasası | P₁·V₁ = P₂·V₂ | Sabit sıcaklık ve miktar |
| Süreklilik | A₁·v₁ = A₂·v₂ | Dar kesitte hız büyük |
| Bernoulli | Hız ↑ → basınç ↓ | Uçak kanadı, çatı, sprey |
| Kaldırma kuvveti | F_k = V_batan·d_sıvı·g | Cismin kütlesine bağlı değil |
| Yüzme | V_batan / V = d_cisim / d_sıvı | F_k = G |
| Batma | N = G − F_k | d_cisim > d_sıvı |

:::akilda Akılda kalsın
- **Katı kuvveti, sıvı basıncı iletir.** Çivi kuvveti uca iletir; hidrolik fren basıncı tekerleklere iletir.
- Sıvı basıncında **h, serbest yüzeyden aşağıya** ölçülür; tabandan yukarı değil.
- **Düzgün kap → F = G; ağzı geniş → F < G; tabanı geniş → F > G.**
- **Pascal'da kuvvetten kazanç = yoldan kayıp.**
- **Yüzen ve askıdaki cisimde F_k = G; batan cisimde F_k < G.** Yüzen cismin batan hacim oranı = özkütle oranı.
- **Hızlı akış = düşük basınç.** "Dar yerde basınç artar" tuzağına düşmeyin.
:::

## 11. Sınava Hazırlık: Soru Tipleri ve Çözüm Stratejileri

### En sık karşılaşılan soru tipleri

1. **Oran–orantı soruları:** "Tuğla hangi yüzü üzerine konursa basınç en büyük olur?", "Kap ters çevrilirse basınç nasıl değişir?" Bu sorularda sayısal değer verilmez; bağıntıdaki değişkenlerin nasıl değiştiğini tek tek yazın.
2. **Birim dönüşümlü hesap soruları:** cm²–m², cm³–m³, g/cm³–kg/m³ dönüşümleri en çok puan kaybettiren adımdır. Ya her şeyi SI birimine çevirin ya da hep aynı birim sisteminde (ör. cm ve g/cm³) kalın; ikisini karıştırmayın.
3. **U borusu ve manometre:** Referans düzlemini **iki sıvının ayrım yüzeyinden** geçirin ve "aynı sıvı, aynı düzlem, eşit basınç" kuralını uygulayın.
4. **Dinamometre soruları:** Havadaki ve sıvıdaki okumaların farkı kaldırma kuvvetidir; buradan hacim, sonra özkütle bulunur.
5. **Yüzme–batma yorumu:** Önce özkütleleri karşılaştırın; cisim yüzüyorsa F_k = G yazın, batıyorsa F_k'yi hacimden hesaplayın.
6. **Günlük hayat ve teknoloji eşleştirmeleri:** pipet (açık hava basıncı), hidrolik fren (Pascal), uçak kanadı (Bernoulli), denizaltı (yüzme–batma), düdüklü tencere (basınç–kaynama noktası), kar ayakkabısı (katı basıncı).

### Çözüm stratejileri

- **Önce durumu tanımlayın:** Katı mı, sıvı mı, gaz mı? Cisim yüzüyor mu, batıyor mu? Doğru bağıntı bu sınıflandırmadan sonra seçilir.
- **Sağlama yapın:** Kaldırma kuvveti sorularında "yukarı kuvvetler = aşağı kuvvetler"; Pascal sorularında "F₁·x₁ = F₂·x₂" eşitliğini kontrol edin.
- **Seçeneklerdeki tuzakları tanıyın:** Toplam basınç / sıvı basıncı, batan hacim / dışarıda kalan hacim, cismin özkütlesi / sıvının özkütlesi sık kullanılan çeldiricilerdir.
- **Sınır durumlarını düşünün:** Sıvının özkütlesi cisminkine eşit olursa ne olur? Açık hava basıncı sıfır olsaydı ne değişirdi? Bu düşünce deneyi, kavramsal soruların hızlı çözümünü sağlar.

### Çalışma önerisi

Basınç konusu, kuvvet ve özkütle bilgisi üzerine kuruludur. Özkütle (d = m / V) ve ağırlık (G = m·g) bağıntılarını sağlamlaştırdıktan sonra sırayla katı, sıvı, gaz basıncını; ardından kaldırma kuvvetini çalışın. Her alt başlıktan en az bir sayısal ve bir kavramsal soru çözerek uygulamadaki hap bilgi kartlarıyla tekrar yapın.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Ortaöğretim Fizik Dersi Öğretim Programı'nın 10. sınıf "Basınç ve Kaldırma Kuvveti" ünitesi kazanımları ve ÖSYM TYT Fizik kapsamı esas alınarak, ders kitaplarında genel kabul görmüş fizik bilgileri doğrultusunda özgün olarak hazırlanmıştır. Sayısal örneklerde sınavlardaki yaygın kabul olan g = 10 m/s², d_su = 1000 kg/m³ ve 1 atm ≈ 10⁵ Pa değerleri kullanılmıştır; açık hava basıncının tam değeri yaklaşık 1,013·10⁵ Pa'dır. Uçak kanadındaki kaldırma kuvvetinin açıklaması ortaöğretim düzeyinde sadeleştirilmiştir.
:::
