:::bilgi Bu konuda neler öğreneceksiniz?
- Serbest enerji, redoks potansiyeli ve yüksek enerjili fosfat bileşikleri
- Piruvat dehidrogenaz kompleksinin alt birimleri, kofaktörleri, düzenlenmesi ve eksikliği
- Sitrik asit döngüsünün basamakları, enerji verimi, düzenlenmesi, inhibitörleri ve anaplerotik tepkimeler
- Elektron taşıma zincirinin kompleksleri, kemiozmotik kuram ve ATP sentazı
- İnhibitörler, ayrıştırıcılar, siyanür ve salisilat zehirlenmesinin biyokimyası
- NADH mekikleri ve glukozdan ATP hesabı
- Mitokondriyal DNA, mitokondriyal kalıtım ve klasik mitokondriyal hastalıklar
:::

## 1. Biyoenerjetiğin temel kavramları

Canlılar besinlerin oksidasyonundan açığa çıkan enerjiyi, kimyasal bağ enerjisi olarak çoğunlukla **ATP** şeklinde depolar. Bir tepkimenin kendiliğinden yürüyüp yürümeyeceğini **Gibbs serbest enerji değişimi (ΔG)** belirler:
- ΔG < 0: Tepkime kendiliğinden yürür (ekzergonik).
- ΔG > 0: Tepkime dışarıdan enerji gerektirir (endergonik).
- ΔG = 0: Sistem dengededir.

ΔG = ΔG°' + R·T·ln([ürünler]/[substratlar]) ilişkisi, standart değeri pozitif olan bir tepkimenin bile hücredeki konsantrasyon koşullarında yürüyebileceğini gösterir. Enzimler ΔG'yi değiştirmez, yalnızca tepkimeyi hızlandırır.

Redoks tepkimelerinde enerji, elektron vericisi ile alıcısı arasındaki **standart indirgenme potansiyeli farkından** hesaplanır: **ΔG°' = −n·F·ΔE°'** (n: aktarılan elektron sayısı, F: Faraday sabiti ≈ 96,5 kJ/V·mol). Elektronlar daha negatif potansiyelli çiftten (NAD⁺/NADH, −0,32 V) daha pozitif potansiyelli çifte (½O2/H2O, +0,82 V) doğru akar.

**Yüksek enerjili fosfat bileşikleri** (yaklaşık standart hidroliz serbest enerjileri):

| Bileşik | ΔG°' (kJ/mol, yaklaşık) |
|---|---|
| Fosfoenolpiruvat | −62 |
| 1,3-bisfosfogliserat | −49 |
| Kreatin fosfat | −43 |
| ATP → ADP + Pi | −30,5 |
| Glukoz-6-fosfat | −14 |

Fosfat grubu yüksek potansiyelli bileşikten düşük olana aktarılır. ATP'nin "ara" konumu, hem fosfat alıcısı hem vericisi olabilmesini sağlar. Kreatin fosfat kas ve beyinde hızlı ATP yenileme deposudur (kreatin kinaz).

:::ornek Örnek 1 — hesaplama
Ubikinon/ubikinol çiftinin standart indirgenme potansiyeli +0,045 V, sitokrom c (Fe³⁺/Fe²⁺) çiftininki +0,254 V olarak verilmiştir. Koenzim Q'dan sitokrom c'ye iki elektron aktarılırken ΔG°' yaklaşık kaç kJ/mol'dür? (F = 96,5 kJ/V·mol)
A) −10
B) −20
C) −40
D) −80
E) −220
---
Doğru cevap **C**. ΔE°' = +0,254 − (+0,045) = 0,209 V. ΔG°' = −2 × 96,5 × 0,209 = −40,3 kJ/mol, yani yaklaşık −40 kJ/mol. Tek elektron alınırsa −20 bulunur. −220 kJ/mol, NADH'den oksijene tüm zincir boyunca açığa çıkan enerjidir. Bu basamaktaki enerji kompleks III'ün proton pompalamasında kullanılır.
:::

**Sınav ipucu:** Enerji hesaplarında ΔE°' her zaman "alıcı eksi verici" olarak alınır; n değerini (genellikle 2) unutmak en sık hatadır.

## 2. Piruvat dehidrogenaz kompleksi

Glikolizin son ürünü piruvat, mitokondri iç zarındaki piruvat taşıyıcısıyla matrikse girer ve **piruvat dehidrogenaz (PDH) kompleksi** tarafından **oksidatif dekarboksilasyonla** asetil-KoA'ya çevrilir:

Piruvat + KoA + NAD⁺ → Asetil-KoA + CO2 + NADH

Tepkime **geri dönüşsüzdür**; bu nedenle asetil-KoA'dan piruvat ve dolayısıyla glukoz yapılamaz.

**Alt birimler ve kofaktörler:**

| Alt birim | Kofaktör | Vitamin kökeni |
|---|---|---|
| E1 – piruvat dehidrogenaz (dekarboksilaz) | Tiamin pirofosfat (TPP) | B1 |
| E2 – dihidrolipoil transasetilaz | Lipoik asit, koenzim A | (lipoik asit vitamin değil), B5 |
| E3 – dihidrolipoil dehidrogenaz | FAD, NAD⁺ | B2, B3 |

Aynı kofaktör seti **α-ketoglutarat dehidrogenaz** ve **dallı zincirli α-ketoasit dehidrogenaz** komplekslerinde de kullanılır (ikincisinin eksikliği akçaağaç şurubu idrar hastalığıdır). Ezber için kofaktörleri "tiamin, lipoat, KoA, FAD, NAD" sırasıyla sayın.

**Düzenleme:**
- **Ürün inhibisyonu:** Asetil-KoA ve NADH.
- **Kovalent modifikasyon:** **PDH kinaz** E1'i fosforiller ve **inaktive** eder; asetil-KoA, NADH ve ATP kinazı uyarır, piruvat ve ADP baskılar. **PDH fosfataz** enzimi defosforiller ve **aktive** eder; kasta **Ca²⁺**, yağ dokusunda **insülin** fosfatazı uyarır.
- Açlıkta yağ asidi oksidasyonundan gelen asetil-KoA ve NADH, PDH'yi kapatarak piruvatın glukoneogeneze yönelmesini sağlar.

**Klinik bağlantılar:**
- **Tiamin eksikliği:** Beriberi (kuru: periferik nöropati; yaş: yüksek debili kalp yetmezliği) ve Wernicke-Korsakoff sendromu. Alkol bağımlılarında tiamin vermeden glukoz yüklemek PDH ve α-KGDH yetersizliği nedeniyle tabloyu ağırlaştırabilir.
- **Arsenit:** Lipoik asidin sülfhidril gruplarına bağlanarak PDH ve α-KGDH'yi inhibe eder.
- **PDH eksikliği:** En sık E1α alt birimini kodlayan X'e bağlı PDHA1 genindedir. Laktik asidoz, hipotoni, nöbet, gelişme geriliği; kan laktat, piruvat ve alanin yüksektir, **laktat/piruvat oranı normaldir** (solunum zinciri bozukluklarında ise oran yüksektir). Tedavide **ketojenik diyet** ve tiamin denenir.

:::ornek Örnek 2 — vaka
3 yaşındaki çocukta gelişme geriliği, ataksi ve tekrarlayan laktik asidoz var. Laktat ve piruvat yüksek, laktat/piruvat oranı normal; alanin yüksek. Aşağıdakilerden hangisi bu hastada en uygun tedavi yaklaşımlarından biridir?
A) Karbonhidrattan zengin diyet
B) Lizin ve lösinden zengin, karbonhidratı kısıtlı diyet
C) Fenilalanin kısıtlaması
D) Biyotin yüksek dozu ile birlikte yüksek karbonhidrat
E) Fruktozdan zengin beslenme
---
Doğru cevap **B**. Tablo PDH eksikliğini düşündürür. Karbonhidrat kısıtlanıp yağdan zengin (ketojenik) diyet verilir; yalnız ketojenik aminoasitler olan lizin ve lösin PDH'yi atlayarak asetil-KoA ya da keton cisimlerine dönüştüğü için enerji kaynağı olarak tercih edilir. Karbonhidrat ve fruktoz yükü laktik asidozu artırır; biyotin piruvat karboksilaz kofaktörüdür.
:::

**Sınav ipucu:** "Laktik asidoz + normal laktat/piruvat oranı + yüksek alanin" PDH eksikliğini, "laktik asidoz + yüksek laktat/piruvat oranı" solunum zinciri bozukluğunu düşündürür.

## 3. Sitrik asit (TCA, Krebs) döngüsü

Sitrik asit döngüsü, karbonhidrat, yağ ve protein yıkımının ortak son yoludur; **mitokondri matriksinde** gerçekleşir (süksinat dehidrogenaz iç zardadır). Döngü asetil grubunu iki CO2'ye oksitlerken açığa çıkan elektronları NADH ve FADH2 olarak toplar.

**Basamaklar:**
1. **Sitrat sentaz:** Asetil-KoA + oksaloasetat → sitrat (ATP, NADH, süksinil-KoA ve sitrat inhibe eder).
2. **Akonitaz:** Sitrat → izositrat (Fe-S merkezi; floroasetattan oluşan florositrat inhibe eder).
3. **İzositrat dehidrogenaz:** İzositrat → α-ketoglutarat + CO2 + NADH; **hız kısıtlayıcı**; ADP ve Ca²⁺ aktive, ATP ve NADH inhibe eder.
4. **α-ketoglutarat dehidrogenaz:** α-ketoglutarat → süksinil-KoA + CO2 + NADH; PDH ile aynı kofaktörler; süksinil-KoA ve NADH inhibe eder; arsenit inhibe eder.
5. **Süksinil-KoA sentetaz (süksinat tiyokinaz):** Süksinil-KoA → süksinat; **substrat düzeyinde fosforilasyonla GTP** (ya da ATP).
6. **Süksinat dehidrogenaz (kompleks II):** Süksinat → fumarat; FAD → FADH2; malonat yarışmalı inhibitördür.
7. **Fumaraz:** Fumarat → malat.
8. **Malat dehidrogenaz:** Malat → oksaloasetat + NADH.

**Bir asetil-KoA başına:** 3 NADH + 1 FADH2 + 1 GTP + 2 CO2. Yaklaşık P/O oranlarıyla (NADH 2,5; FADH2 1,5): 7,5 + 1,5 + 1 = **10 ATP**.

**Anaplerotik ve kataplerotik tepkimeler:** Döngü ara ürünleri biyosentez için çekildikçe (sitrat → yağ asidi sentezi; süksinil-KoA → hem sentezi; α-ketoglutarat ve oksaloasetat → glutamat ve aspartat; malat/oksaloasetat → glukoneogenez) yenilenmeleri gerekir. En önemli anaplerotik tepkime **piruvat karboksilazdır**; propiyonil-KoA → süksinil-KoA ve glutamat → α-ketoglutarat dönüşümleri de ara ürün sağlar.

**Klinik notlar:** Süksinat dehidrogenaz alt birimi genlerindeki germ hattı mutasyonları kalıtsal paraganglioma-feokromositoma sendromlarıyla, fumarat hidrataz mutasyonları kalıtsal leiomiyomatozis ve böbrek hücreli kanser sendromuyla ilişkilidir. Bu genler tümör baskılayıcı gibi davranır.

:::ornek Örnek 3 — inhibitör
İzole mitokondri süspansiyonuna bir bileşik eklendiğinde sitrat düzeyinin belirgin arttığı, izositrat ve sonraki ara ürünlerin azaldığı görülüyor. Eklenen bileşik en olası hangisidir?
A) Malonat
B) Floroasetat
C) Arsenit
D) Rotenon
E) Oligomisin
---
Doğru cevap **B**. Floroasetat florositrata dönüşür ve akonitazı inhibe eder; enzim basamağının öncesinde sitrat birikir, sonrası azalır. Malonat süksinat dehidrogenazı inhibe ederek süksinat birikimi yapar; arsenit α-ketoglutarat birikimi yapar. Rotenon ve oligomisin doğrudan döngü enzimini değil, elektron taşınmasını ve ATP sentezini etkiler.
:::

:::ornek Örnek 4 — öncüllü
Aşağıdaki tepkimelerden hangileri sitrik asit döngüsü ara ürünlerini azaltan (kataplerotik) tepkimelerdir?
I. Süksinil-KoA'nın glisinle birleşerek δ-aminolevulinat oluşturması
II. Piruvatın oksaloasetata karboksillenmesi
III. Sitratın sitozole taşınıp yağ asidi sentezinde kullanılması
A) Yalnız I
B) Yalnız II
C) I ve III
D) II ve III
E) I, II ve III
---
Doğru cevap **C**. Hem sentezinde süksinil-KoA ve yağ asidi sentezinde sitrat döngüden çekilir (I ve III kataplerotik). Piruvat karboksilaz ise oksaloasetat sağlayarak ara ürünleri artırır, yani anaplerotiktir (II yanlış).
:::

**Sınav ipucu:** TCA sorularında NADH üreten üç enzimi (izositrat dehidrogenaz, α-ketoglutarat dehidrogenaz, malat dehidrogenaz), FADH2 üreteni (süksinat dehidrogenaz) ve GTP üreteni (süksinil-KoA sentetaz) ayrı ayrı sayabilmelisiniz.

## 4. Elektron taşıma zinciri

Elektron taşıma zinciri **mitokondri iç zarında** yer alır. NADH ve FADH2'den gelen elektronlar giderek daha pozitif redoks potansiyelli taşıyıcılardan geçer ve sonunda oksijeni suya indirger. Bu sırada açığa çıkan enerji, protonları matriksten zarlar arası boşluğa pompalamak için kullanılır.

| Bileşen | Görev ve prostetik gruplar | Proton pompalama (2 elektron başına) |
|---|---|---|
| Kompleks I (NADH-KoQ redüktaz) | NADH → KoQ; FMN, Fe-S | 4 H⁺ |
| Kompleks II (süksinat dehidrogenaz) | Süksinat → KoQ; FAD, Fe-S | Yok |
| Koenzim Q (ubikinon) | Lipitte çözünen hareketli taşıyıcı | — |
| Kompleks III (sitokrom bc1) | KoQH2 → sitokrom c; Q döngüsü | 4 H⁺ |
| Sitokrom c | Suda çözünen hareketli taşıyıcı | — |
| Kompleks IV (sitokrom c oksidaz) | Sitokrom c → O2; Cu, hem a-a3 | 2 H⁺ |

Kompleks I'e gelen NADH elektronları toplam yaklaşık 10 proton, kompleks II'den giren FADH2 elektronları yaklaşık 6 proton pompalatır. Bu nedenle NADH yaklaşık 2,5, FADH2 yaklaşık 1,5 ATP verir. Gliserol-3-fosfat dehidrogenaz (mitokondriyal) ve yağ açil-KoA dehidrogenaz da elektronlarını FAD üzerinden koenzim Q'ya aktarır.

**Sitokrom c** kompleks III ile IV arasında elektron taşır; mitokondri dış zarı geçirgenleşip sitozole çıkarsa Apaf-1 ve kaspaz-9 ile **intrinsik apoptozu** başlatır.

**Sınav ipucu:** "Proton pompalamayan kompleks" sorusunun cevabı kompleks II'dir; "suda çözünen hareketli taşıyıcı" sitokrom c, "lipitte çözünen hareketli taşıyıcı" koenzim Q'dur.

## 5. Kemiozmotik kuram, ATP sentazı ve mekikler

Mitchell'in **kemiozmotik kuramına** göre elektron taşınmasıyla oluşan proton gradyanı (pH farkı + zar potansiyeli = **proton itici güç**) ATP sentezini yürütür. **ATP sentaz (kompleks V)** iki bölümden oluşur:
- **F0:** İç zara gömülü proton kanalı; protonların geçişi c-halkasını döndürür. **Oligomisin** bu bölüme bağlanır.
- **F1:** Matrikse bakan katalitik baş (α3β3); dönen γ alt birimi β alt birimlerinin biçimini değiştirerek ADP + Pi'den ATP yapılmasını sağlar (bağlanma değişimi mekanizması).

Bir ATP sentezi için yaklaşık 3 proton ATP sentazdan, 1 proton da fosfat ve ADP/ATP taşınması için kullanılır.

**Solunum kontrolü:** Eşleşmiş mitokondride elektron taşınması ATP sentezine bağlıdır. ADP bol ise ATP sentazı çalışır, proton gradyanı tüketilir ve elektron taşınması hızlanır; ADP azsa gradyan yükselir ve elektron akışı yavaşlar. Bu nedenle **ATP sentazı inhibe edilirse oksijen tüketimi de düşer**.

**Taşıyıcılar:** **ADP/ATP translokazı** (adenin nükleotit translokazı) ATP'yi dışarı, ADP'yi içeri taşır; **atraktilozid** ve bongkrekik asit inhibe eder. Fosfat, H⁺ ile birlikte taşınır.

**NADH mekikleri:** Sitozolik NADH iç zardan geçemez; elektronları mekiklerle taşınır.
- **Malat-aspartat mekiği** (karaciğer, kalp, böbrek): Elektronlar matriks NADH'sine aktarılır; yaklaşık 2,5 ATP.
- **Gliserol-3-fosfat mekiği** (iskelet kası, beyin): Elektronlar FAD üzerinden koenzim Q'ya verilir; yaklaşık 1,5 ATP.

**Glukozun tam oksidasyonundan ATP:**

| Basamak | Ürünler | ATP (malat-aspartat mekiği) |
|---|---|---|
| Glikoliz | 2 ATP (net) + 2 NADH | 2 + 5 = 7 |
| PDH (2 piruvat) | 2 NADH | 5 |
| TCA (2 asetil-KoA) | 6 NADH + 2 FADH2 + 2 GTP | 15 + 3 + 2 = 20 |
| Toplam | | 32 (gliserol-3-fosfat mekiğiyle 30) |

Eski kitaplarda NADH için 3, FADH2 için 2 ATP alındığından 36–38 değerleri verilir. Sınavda sorunun hangi P/O oranlarını kabul ettiğine bakın.

:::ornek Örnek 5 — hesaplama
Bir iskelet kası hücresinde, sitozolik NADH'ler gliserol-3-fosfat mekiğiyle taşındığında ve NADH için 2,5, FADH2 için 1,5 ATP kabul edildiğinde, bir glukozun tam oksidasyonundan kaç ATP elde edilir?
A) 28
B) 30
C) 32
D) 36
E) 38
---
Doğru cevap **B**. Glikoliz: net 2 ATP + 2 NADH, bunlar mekikle FADH2 gibi değerlendirilir: 2 × 1,5 = 3. PDH: 2 NADH = 5. TCA: 2 × 10 = 20. Toplam 2 + 3 + 5 + 20 = 30 ATP. Malat-aspartat mekiğinde sonuç 32'dir; 36–38 eski P/O oranlarına aittir.
:::

:::ornek Örnek 6 — deney yorumu
Eşleşmiş izole mitokondrilerde substrat ve ADP varlığında oksijen tüketimi ölçülüyor. Ortama atraktilozid eklendiğinde aşağıdakilerden hangisi beklenir?
A) Oksijen tüketimi artar, ATP sentezi artar.
B) Oksijen tüketimi artar, ATP sentezi azalır.
C) Oksijen tüketimi azalır, ATP sentezi azalır.
D) Oksijen tüketimi değişmez, ATP sentezi artar.
E) Oksijen tüketimi azalır, ATP sentezi değişmez.
---
Doğru cevap **C**. Atraktilozid ADP/ATP translokazını inhibe eder; matrikse ADP giremediği için ATP sentazı substratsız kalır ve durur. Eşleşmiş mitokondride ATP sentazı çalışmayınca proton gradyanı yükselir, elektron taşınması yavaşlar ve oksijen tüketimi azalır. Oksijen tüketiminin artıp ATP'nin azalması (B) ayrıştırıcıların etkisidir.
:::

**Sınav ipucu:** Deney sorularında üç durumu ayırın: elektron taşıma inhibitörü (O2 tüketimi ↓, ATP ↓), ATP sentaz/translokaz inhibitörü (O2 tüketimi ↓, ATP ↓; ayrıştırıcı eklenince O2 tüketimi geri gelir), ayrıştırıcı (O2 tüketimi ↑, ATP ↓).

## 6. İnhibitörler, ayrıştırıcılar ve zehirlenmeler

| Etki yeri | Başlıca inhibitörler |
|---|---|
| Kompleks I | Rotenon, amobarbital (amital), piersidin |
| Kompleks II | Malonat (süksinat dehidrogenaz), karboksin |
| Kompleks III | Antimisin A |
| Kompleks IV | Siyanür, karbon monoksit, azid, hidrojen sülfür |
| ATP sentaz (F0) | Oligomisin |
| ADP/ATP translokazı | Atraktilozid, bongkrekik asit |

**Ayrıştırıcılar** iç zarın protonlara geçirgenliğini artırır; elektron taşınması ATP sentezinden bağımsız hâle gelir. Sonuç: **oksijen tüketimi artar, ATP sentezi azalır, ısı üretimi artar.**
- **2,4-dinitrofenol:** Lipofilik zayıf asit; geçmişte zayıflama ilacı olarak kullanılmış, ölümcül hipertermi nedeniyle yasaklanmıştır.
- **Yüksek doz salisilat:** Ayrıştırıcı etkiyle hipertermi, artmış CO2 üretimi ve metabolik asidoza katkı.
- **Termojenin (UCP1):** Kahverengi yağ dokusunda fizyolojik ayrıştırıcı; yenidoğanda titremesiz termogenez. Soğukta noradrenalin β3 reseptörleriyle lipolizi uyarır, yağ asitleri UCP1'i aktive eder.

**Siyanür zehirlenmesi:** Siyanür, kompleks IV'teki Fe³⁺ hem a3'e bağlanır. Kaynaklar: kapalı alan yangınları (plastik, yün yanması), uzun süreli yüksek doz nitroprussid, amigdalin içeren meyve çekirdekleri, endüstriyel maruziyet. Bulgular: baş ağrısı, konfüzyon, nöbet, koma, hipotansiyon; **ağır laktik asidoz**; **venöz oksijen satürasyonunun yüksek** kalması (arteriyovenöz farkın daralması); kimi zaman acı badem kokusu. Tedavi:
- **Hidroksokobalamin:** Siyanürü bağlayıp idrarla atılan siyanokobalamine dönüştürür; yangın kurbanlarında methemoglobin oluşturmadığı için tercih edilir.
- **Nitritler (amil nitrit, sodyum nitrit):** Methemoglobin oluşturur; methemoglobin siyanürü bağlar (siyanmethemoglobin). CO zehirlenmesi eşlik ediyorsa oksijen taşıma kapasitesini daha da azaltabileceğinden dikkat gerektirir.
- **Sodyum tiyosülfat:** Rodanez enzimine kükürt verir; siyanür tiyosiyanata dönüşür.

:::ornek Örnek 7 — vaka
Hipertansif acil durum nedeniyle günlerdir yüksek doz sodyum nitroprussid infüzyonu alan hastada bilinç bulanıklığı ve giderek artan metabolik asidoz gelişiyor; laktat yüksek, santral venöz oksijen satürasyonu %88. Bu tablonun en olası nedeni hangisidir?
A) Methemoglobinemi
B) Siyanür birikimi
C) Tiyosiyanatın kompleks I'i inhibe etmesi
D) Nitrik oksidin ayrıştırıcı etkisi
E) Karbon monoksit zehirlenmesi
---
Doğru cevap **B**. Nitroprussid molekülü siyanür grupları taşır; yüksek doz ve uzun süreli kullanımda rodanez sisteminin kapasitesi aşılır ve siyanür birikir. Laktik asidoz ve yüksek venöz oksijen satürasyonu hücresel oksijen kullanımının bozulduğunu gösterir. Tiyosiyanat ayrıca toksik olabilir (özellikle böbrek yetmezliğinde) ama kompleks I'i inhibe etmez; tablo methemoglobinemi ile açıklanmaz.
:::

:::ornek Örnek 8 — eşleştirme
Aşağıdaki madde–etki eşleştirmelerinden hangisi yanlıştır?
A) Amobarbital – kompleks I inhibisyonu
B) Antimisin A – kompleks III inhibisyonu
C) Azid – kompleks IV inhibisyonu
D) Oligomisin – proton gradyanının dağıtılması (ayrıştırma)
E) Termojenin – fizyolojik ayrıştırma
---
Doğru cevap **D**. Oligomisin ayrıştırıcı değildir; ATP sentazın F0 bölümünü bloke eden bir inhibitördür. Oligomisinle oksijen tüketimi azalır, ayrıştırıcılarla artar. Diğer eşleştirmeler doğrudur.
:::

:::dikkat Sık yapılan hata
"İnhibitör" ve "ayrıştırıcı" sık karıştırılır. Elektron taşıma inhibitörleri ve ATP sentaz inhibitörleri **oksijen tüketimini azaltır**; ayrıştırıcılar ise **oksijen tüketimini artırır**. Her ikisinde de ATP sentezi azalır, ancak yalnız ayrıştırıcılar ısı artışı (hipertermi) yapar. Malign hipertermi ise ayrıştırıcı etkiyle değil, riyanodin reseptörü mutasyonu ve kontrolsüz kas kasılmasıyla oluşur.
:::

:::dikkat Sık yapılan hata
Siyanür ve karbon monoksit ikisi de kompleks IV'ü etkiler, ancak klinik tablo farklıdır. CO ayrıca hemoglobine bağlanıp oksijen içeriğini azaltır ve eğriyi sola kaydırır; siyanürde oksijen taşınması normaldir ama kullanılamaz, bu yüzden venöz kan oksijence zengindir. Yangın kurbanında ikisi birlikte bulunabileceğinden nitrit yerine hidroksokobalamin tercih edilir.
:::

**Sınav ipucu:** "Laktik asidoz + yüksek venöz O2 satürasyonu" siyanürü, "hipertermi + artmış O2 tüketimi + ilaç/zayıflama ürünü" ayrıştırıcıyı düşündürmelidir.

## 7. Mitokondriyal DNA ve mitokondriyal hastalıklar

İnsan mitokondriyal DNA'sı (mtDNA) yaklaşık 16,6 kb büyüklüğünde, halkasal, histonsuz bir moleküldür ve **37 gen** taşır: **13 polipeptit** (kompleks I'den 7, kompleks III'ten 1, kompleks IV'ten 3, ATP sentazdan 2 alt birim), **22 tRNA** ve **2 rRNA**. **Kompleks II'nin tüm alt birimleri nükleer kodludur.** Mitokondriyal proteinlerin büyük çoğunluğu nükleer genlerce kodlanır, sitozolde sentezlenip mitokondriye taşınır; bu nedenle "mitokondriyal hastalık" her zaman anneden kalıtım anlamına gelmez.

**mtDNA kalıtımının özellikleri:**
- **Anneden kalıtım:** Etkilenmiş anne tüm çocuklarına aktarır; baba aktarmaz.
- **Heteroplazmi:** Normal ve mutant mtDNA aynı hücrede birlikte bulunur; oran dokudan dokuya ve kardeşten kardeşe değişir.
- **Eşik etkisi:** Mutant oranı belli bir eşiği aşınca enerji gereksinimi yüksek dokularda (beyin, kas, kalp, retina, böbrek, iç kulak) belirti başlar.
- **Darboğaz etkisi:** Oogenez sırasında az sayıda mtDNA kopyasının aktarılması, nesiller arasında heteroplazmi oranlarının hızla değişmesine yol açar.

**Klasik sendromlar:**

| Sendrom | Temel bulgular | Moleküler temel |
|---|---|---|
| MELAS | Ensefalomiyopati, laktik asidoz, inme benzeri ataklar, kısa boy, işitme kaybı | Çoğunlukla tRNA-Leu m.3243A>G |
| MERRF | Miyoklonik epilepsi, ataksi, düzensiz kırmızı lifler | Çoğunlukla tRNA-Lys m.8344A>G |
| LHON | Genç erkekte ardışık, ağrısız santral görme kaybı | Kompleks I alt birim genleri (ör. MT-ND4) |
| Kearns-Sayre | 20 yaşından önce progresif dış oftalmopleji, pigmenter retinopati, kalp bloğu | Büyük mtDNA delesyonu, çoğunlukla sporadik |
| Leigh sendromu | Süt çocukluğunda gerileme, beyin sapı ve bazal ganglionlarda simetrik lezyonlar | Nükleer veya mtDNA (ör. SURF1, MT-ATP6), PDH eksikliği |

**Tanısal ipuçları:** Laktik asidoz (yüksek laktat/piruvat oranı), BOS laktatı yüksekliği, kas biyopsisinde **düzensiz kırmızı lifler** (modifiye Gomori trikrom; sarkolemma altında mitokondri kümelenmesi) ve **sitokrom c oksidaz negatif lifler**, genetik incelemede heteroplazmi oranı.

:::ornek Örnek 9 — vaka
14 yaşındaki erkekte miyoklonik sıçramalar, jeneralize nöbetler ve ilerleyici ataksi var. Annesinde kas güçsüzlüğü, dayısında işitme kaybı mevcut. Kas biyopsisinde düzensiz kırmızı lifler görülüyor. En olası tanı ve moleküler temel hangisidir?
A) MELAS – tRNA-Leu mutasyonu
B) MERRF – tRNA-Lys mutasyonu
C) LHON – kompleks I mutasyonu
D) Kearns-Sayre – büyük mtDNA delesyonu
E) Friedreich ataksisi – nükleer GAA tekrar genişlemesi
---
Doğru cevap **B**. Miyoklonik epilepsi, ataksi ve düzensiz kırmızı lifler MERRF'in tanımıdır; aile üyelerinde farklı şiddette bulgular heteroplazmiyi ve anneden kalıtımı yansıtır. MELAS'ta inme benzeri ataklar, LHON'da görme kaybı, Kearns-Sayre'de oftalmopleji ve kalp bloğu öne çıkar. Friedreich ataksisi otozomal resesif ve nükleer kökenlidir (frataksin).
:::

:::ornek Örnek 10 — kavram
Mitokondriyal hastalıklarla ilgili aşağıdaki ifadelerden hangisi yanlıştır?
A) Mitokondriyal proteinlerin çoğu nükleer genlerce kodlanır.
B) Heteroplazmi aynı mutasyonu taşıyan kardeşlerde farklı klinik şiddeti açıklayabilir.
C) Enerji gereksinimi yüksek dokular daha sık etkilenir.
D) Tüm mitokondriyal hastalıklar yalnızca anneden kalıtılır.
E) Kas biyopsisinde düzensiz kırmızı lifler görülebilir.
---
Doğru cevap **D**. Yalnızca mtDNA mutasyonları anneden kalıtılır. Mitokondri işlevi için gerekli proteinlerin çoğu nükleer DNA'da kodlandığından, birçok mitokondriyal hastalık otozomal resesif, otozomal dominant ya da X'e bağlı kalıtılır (ör. kompleks II eksiklikleri, PDH eksikliği, birçok Leigh sendromu olgusu). Diğer ifadeler doğrudur.
:::

:::dikkat Sık yapılan hata
"Mitokondriyal hastalık = anneden kalıtım" genellemesi yanlıştır; yalnız mtDNA kökenli olanlar anneden geçer. Ayrıca Kearns-Sayre sendromuna yol açan büyük delesyonlar çoğunlukla sporadik ortaya çıkar ve ailede başka etkilenen bulunmayabilir. LHON'da ise mutasyonu taşıyan her bireyde hastalık gelişmez; penetrans eksiktir ve erkeklerde belirgin olarak daha yüksektir.
:::

**Sınav ipucu:** Sendrom adını bulgu harfleriyle çözün: MELAS (Mitokondriyal Ensefalomiyopati, Laktik Asidoz, İnme benzeri ataklar), MERRF (Miyoklonik Epilepsi, düzensiz kırmızı lifler). Kompleks II'nin mtDNA kodlu alt birimi olmadığını unutmayın.

## 8. Özet tablo ve akılda kalması gerekenler

| Konu | Anahtar bilgi |
|---|---|
| PDH | TPP, lipoik asit, KoA, FAD, NAD⁺; kinaz kapatır, fosfataz açar |
| TCA hız kısıtlayıcı | İzositrat dehidrogenaz (ADP, Ca²⁺ ile aktive) |
| TCA ürünleri | 3 NADH, 1 FADH2, 1 GTP, 2 CO2 ≈ 10 ATP |
| TCA inhibitörleri | Floroasetat → akonitaz; malonat → süksinat dehidrogenaz; arsenit → α-KGDH |
| ETZ inhibitörleri | Rotenon/amital (I), antimisin A (III), siyanür/CO/azid (IV), oligomisin (F0), atraktilozid (translokaz) |
| Ayrıştırıcılar | DNP, salisilat, UCP1: O2 ↑, ATP ↓, ısı ↑ |
| ATP verimi | NADH 2,5; FADH2 1,5; glukoz 30–32 |
| mtDNA | 13 protein, 22 tRNA, 2 rRNA; kompleks II nükleer |

:::akilda Akılda kalsın
- PDH tepkimesi geri dönüşsüzdür; asetil-KoA'dan glukoz yapılamaz.
- Tiamin eksikliğinde glukozdan önce tiamin verilir.
- PDH eksikliğinde ketojenik diyet; laktat/piruvat oranı normaldir.
- Süksinat dehidrogenaz hem TCA enzimi hem kompleks II'dir; proton pompalamaz.
- Oligomisin ve atraktilozid O2 tüketimini azaltır; ayrıştırıcılar artırır.
- Siyanürde venöz kan oksijence zengindir; hidroksokobalamin, nitrit ve tiyosülfat kullanılır.
- mtDNA hastalıkları anneden geçer; heteroplazmi ve eşik etkisi değişken klinik yapar.
:::

**Sınav ipucu:** Bu konunun sayısal soruları (ATP verimi, ΔG) ve deney soruları (inhibitör + ayrıştırıcı ardışık eklenmesi) TUS'ta sık görülen "düşünme" sorularıdır; ezber yerine akış mantığını kurmak doğru cevabı garantiler.

## 9. Sınava hazırlık: soru tipleri ve stratejiler

1. **Kofaktör soruları:** PDH, α-KGDH ve dallı zincirli α-ketoasit dehidrogenaz için aynı beş kofaktör geçerlidir; "hangisi değildir" kökünde biyotin, B6 ya da B12 çeldirici olarak gelir.
2. **Düzenleme soruları:** "Enerji bol" sinyalleri (ATP, NADH, asetil-KoA, sitrat) yıkım enzimlerini kapatır; "enerji gerekli" sinyalleri (ADP, AMP, Ca²⁺) açar. PDH'de fosforilasyonun inaktive ettiğini unutmayın.
3. **ATP hesabı:** Önce sorunun kabul ettiği P/O oranlarını ve mekik türünü belirleyin; sonra basamak basamak toplayın.
4. **Deney yorumu:** Oksijen tüketimi ve ATP sentezi için iki sütunlu küçük bir tablo çizip her eklenen maddeden sonra okları güncelleyin.
5. **Zehirlenme vakaları:** Siyanür (yangın, nitroprussid, çekirdek), CO (soba, yangın), arsenik (sarımsak kokusu, pirinç suyu ishal), salisilat (hipertermi, solunum alkalozu + metabolik asidoz), DNP (zayıflama ürünü, hipertermi).
6. **Mitokondriyal hastalık vakaları:** Soy ağacında anneden aktarım, enerji yoğun dokuların tutulumu ve düzensiz kırmızı lifler üçlüsünü arayın; ardından sendromu bulgulara göre seçin.
7. **Öncüllü ve "yanlış olan" soruları:** "Ayrıştırıcıda elektron taşınması durur", "tüm mitokondriyal hastalıklar anneden geçer", "kompleks II proton pompalar" en sık kullanılan yanlış öncüllerdir.

**Sınav ipucu:** Biyoenerjetik sorularında şıklara bakmadan önce "elektron nereden giriyor, nerede tıkanıyor, proton gradyanı ne oluyor" sorularını kendinize sorun; doğru cevap bu üç adımın sonucundan çıkar.

:::dayanak Kaynak ve dayanak
- Nelson DL, Cox MM. Lehninger Biyokimyanın İlkeleri (biyoenerjetik, sitrik asit döngüsü, oksidatif fosforilasyon; P/O oranları ve ATP verimi).
- Rodwell VW ve ark. Harper'ın Resimli Biyokimyası (piruvat dehidrogenaz, solunum zinciri, inhibitörler ve ayrıştırıcılar).
- Harrison İç Hastalıklarının İlkeleri (mitokondriyal hastalıklar, Wernicke ensefalopatisi, siyanür ve salisilat zehirlenmesi).
- Kumar V, Abbas AK, Aster JC. Robbins Temel Patoloji (mitokondriyal kalıtım, apoptoz).
- Katzung Temel ve Klinik Farmakoloji (antidotlar: hidroksokobalamin, nitritler, tiyosülfat).
- ÖSYM TUS Temel Tıp Bilimleri testi biyokimya kapsamı. ATP verimleri kabul edilen P/O oranlarına göre kaynaklarda farklı verilir (30–32 ya da 36–38); sorularda kabul edilen oranlar belirtilmiştir.
:::
