:::bilgi Bu konuda neler öğreneceksiniz?
- Analitik sürecin aşamalarını, hata türlerini, doğruluk ve kesinliği, temel istatistik araçlarını
- Gravimetrik analizi: çöktürme koşulları, birlikte çökme, gravimetrik faktör hesabı
- Titrimetrik analizi: birincil standartlar, nötrleşme, redoks, çöktürme ve EDTA titrasyonları, geri titrasyon
- Nitel katyon gruplarını ve anyon tanıma tepkimelerini
- UV-Vis spektroskopisi ve Beer-Lambert yasasını, kalibrasyon ve standart ekleme yöntemlerini
- IR, ¹H NMR ve kütle spektrometrisinin temel yorumunu, atomik spektroskopiyi
- Kromatografinin temel kavramlarını (Rf, k, N, Rs, van Deemter), GC ve HPLC'yi
- Analiz konularında laboratuvar öğretimi ve kavram yanılgılarını
:::

Analitik kimya, ÖABT Kimya testinde hem klasik hesap sorularıyla (gravimetri, titrasyon) hem de enstrümantal yöntemlerin ilkeleriyle (spektroskopi, kromatografi) yer alır. Bu anlatım Skoog Analitik Kimyanın Temelleri, Skoog-Holler-Crouch Enstrümantal Analiz İlkeleri ve Pavia Spektroskopiye Giriş düzeyindedir. Denge temelli konular (pH, tampon, Kçç, EDTA dengesi) ayrı konuda işlenir; burada yöntemlerin uygulanışı ve hesapları ele alınır.

## 1. Analitik Süreç ve Verilerin Değerlendirilmesi

Bir nicel analiz şu basamaklardan oluşur: yöntem seçimi, örnek alma (temsil edici örnek), örneğin hazırlanması ve çözülmesi, girişimlerin giderilmesi, ölçüm, sonuçların hesaplanması ve güvenilirliğin değerlendirilmesi.

### Hata türleri

- **Sistematik (belirli) hatalar:** Aletsel (kalibre edilmemiş büret), yöntem (indikatörün eşdeğerlikten önce dönmesi, birlikte çökme) ve kişisel hatalar. Hep aynı yöndedir; doğruluğu bozar. Standart referans maddeler, kör deneme ve bağımsız yöntemle karşılaştırma ile saptanır.
- **Rastgele (belirsiz) hatalar:** Kontrol edilemeyen küçük değişkenlerden kaynaklanır, her iki yönde dağılır; kesinliği bozar ve istatistikle değerlendirilir.
- **Kaba hatalar:** Tek bir ölçümü büyük ölçüde etkileyen dikkatsizlikler; Q testi ya da Grubbs testiyle sınanır.

**Doğruluk** gerçek değere yakınlık (mutlak ya da bağıl hata ile), **kesinlik** tekrarlanan sonuçların birbirine yakınlığıdır (standart sapma ile). Örneklem standart sapması s = √(Σ(xᵢ − x̄)²/(n − 1)), bağıl standart sapma (BSS) = s/x̄·100'dür. Ortalamanın güven aralığı μ = x̄ ± t·s/√n ile verilir.

:::ornek Örnek 1 — Güven aralığı
Bir analitin dört paralel tayininde ortalama 50,20 mg/L, standart sapma 0,10 mg/L bulunuyor. %95 güven düzeyinde ve 3 serbestlik derecesinde t = 3,18 ise ortalamanın güven aralığı aşağıdakilerden hangisidir?

A) 50,20 ± 0,03
B) 50,20 ± 0,08
C) 50,20 ± 0,16
D) 50,20 ± 0,32
E) 50,20 ± 0,64
---
Güven aralığı x̄ ± t·s/√n = 50,20 ± 3,18 · 0,10/√4 = 50,20 ± 0,159 ≈ 50,20 ± 0,16'dır. √n'ye bölmeyi unutmak ± 0,32 verir; t değerini kullanmamak ± 0,05 civarında, gerçekte olduğundan dar bir aralık üretir. Ölçüm sayısı arttıkça hem t hem s/√n küçülür ve aralık daralır. **Doğru cevap: C.**
:::

**Anlamlı rakamlar:** Toplama-çıkarmada sonuç en az ondalık basamağa, çarpma-bölmede en az anlamlı rakama göre yuvarlanır; logaritmada mantisin basamak sayısı sayının anlamlı rakamı kadardır (pH 4,74'ün iki anlamlı rakamı vardır).

**Sınav ipucu:** "Sonuçlar birbirine yakın ama hep aynı yönde sapıyor" ifadesi sistematik hatayı, "sonuçlar her iki yönde saçılıyor" ifadesi rastgele hatayı anlatır; ölçüm sayısını artırmak yalnız rastgele hatanın etkisini azaltır.

## 2. Gravimetrik Analiz

Gravimetride analit, saf ve bileşimi belirli bir bileşik hâlinde ayrılıp tartılır. **Çöktürme gravimetrisi** en yaygın türdür; buharlaştırma (nem tayini) ve elektrogravimetri diğer türlerdir. İyi bir çöktürücü seçici olmalı, oluşan çökelek az çözünür, kolay süzülebilir, saf ve bilinen bileşimde olmalıdır.

### Çökelek oluşumu

von Weimarn'a göre tanecik boyutu **bağıl aşırı doygunlukla** (Q − S)/S ters orantılıdır; Q anlık derişim, S denge çözünürlüğüdür. Bağıl aşırı doygunluk büyükse çekirdeklenme baskın olur ve küçük, kolloidal tanecikler oluşur; küçükse kristal büyümesi baskındır. Bu yüzden:

- Seyreltik çözeltilerle çalışılır, çöktürücü yavaşça ve karıştırarak eklenir.
- Çözünürlüğü artırmak için sıcak çözeltide çöktürülür.
- Çökelek ana çözeltide bekletilir (**olgunlaştırma, sindirme**); küçük kristaller çözünüp büyüklere eklenir.
- **Homojen çöktürme:** Çöktürücü çözeltide yavaşça oluşturulur (üre hidrolizinden OH⁻, dimetil sülfattan SO₄²⁻).

Kolloidal çökelekler (AgCl, Fe(OH)₃) elektrolit içeren çözeltiyle yıkanarak pıhtılaştırılır; saf suyla yıkanırsa **peptitleşme** olur ve kolloid yeniden dağılır.

### Birlikte çökme

| Tür | Mekanizma | Giderme |
|---|---|---|
| Yüzey adsorpsiyonu | Yabancı iyonlar kolloidin büyük yüzeyine tutunur | Olgunlaştırma, uçucu elektrolitle yıkama, yeniden çöktürme |
| Karışık kristal | Yabancı iyon örgüde ana iyonun yerine geçer | Ayırma basamağı ya da başka çöktürücü |
| Hapsetme (oklüzyon) | Hızlı büyümede yabancı iyonlar kristal içinde kalır | Yavaş çöktürme, olgunlaştırma |
| Mekanik tutulma | Kristaller çözelti cebini kapatır | Yavaş çöktürme |

### Hesap

Analit kütlesi = tartılan çökelek kütlesi × gravimetrik faktör; gravimetrik faktör = a·M(aranan)/b·M(tartılan) ve a, b aranan ile tartılan maddedeki ortak elementi eşitleyen katsayılardır.

:::ornek Örnek 2 — Sülfat tayini
0,5000 g'lık bir örnekteki sülfat BaCl₂ ile çöktürülüyor; yakılıp tartılan BaSO₄ kütlesi 0,4668 g'dır. Örnekteki sülfatın (SO₄²⁻) kütlece yüzdesi yaklaşık kaçtır? (BaSO₄ = 233,39; SO₄ = 96,06 g/mol)

A) 19,21
B) 38,43
C) 41,16
D) 76,85
E) 93,36
---
Gravimetrik faktör SO₄/BaSO₄ = 96,06/233,39 ≈ 0,4116'dır. Sülfat kütlesi 0,4668 · 0,4116 ≈ 0,1921 g; yüzde 0,1921/0,5000 · 100 ≈ 38,43'tür. 19,21, sülfat kütlesini yüzde sanmaktan; 41,16 ise gravimetrik faktörü yüzde gibi kullanmaktan doğar. 93,36, çökelek kütlesinin örneğe oranıdır. **Doğru cevap: B.**
:::

:::ornek Örnek 3 — Çöktürme koşulları
Bir öğrenci, demir(III)'ü Fe(OH)₃ olarak çöktürüp yaktıktan sonra Fe₂O₃ olarak tartmak istiyor. Aşağıdaki uygulamalardan hangisi analizin doğruluğunu artırmaz?

A) Kolloidal çökeleği seyreltik NH₄NO₃ çözeltisiyle yıkamak
B) Çökeleği bir kez çözüp yeniden çöktürmek
C) Çökeleği saf suyla bol miktarda yıkamak
D) Yakma sonrası krozeyi desikatörde soğutup sabit tartıma getirmek
E) Çöktürmeyi sıcak çözeltide yapmak
---
Fe(OH)₃ kolloidal bir çökelektir. Saf suyla yıkanırsa pıhtılaşmayı sağlayan elektrolit uzaklaşır, kolloid yeniden dağılır (peptitleşme) ve süzgeçten geçerek kayba uğrar. Uçucu NH₄NO₃ ile yıkama hem peptitleşmeyi önler hem de yakmada uzaklaşır. Yeniden çöktürme yüzey adsorpsiyonuyla tutulan iyonları azaltır; sabit tartım nem hatasını giderir. **Doğru cevap: C.**
:::

**Sınav ipucu:** Gravimetrik faktörde katsayıyı mutlaka denetleyin (2Fe/Fe₂O₃, 2P/Mg₂P₂O₇); sonucu kabaca tahmin edip yüzde 100'ü aşan seçenekleri hemen eleyin.

## 3. Titrimetrik Analiz

Titrimetride derişimi bilinen bir çözelti (titrant) analitle stokiyometrik olarak tepkimeye girene kadar eklenir. Tepkime hızlı, tam ve stokiyometrisi belirli olmalı, dönüm noktası gözlenebilmelidir.

- **Eşdeğerlik noktası:** Titrantın analitle stokiyometrik olarak eşit olduğu kuramsal nokta.
- **Dönüm noktası:** Bu noktanın deneysel olarak gözlendiği an (renk değişimi, potansiyel sıçraması). Aradaki fark **titrasyon hatasıdır**; kör titrasyonla düzeltilebilir.
- **Birincil standart:** Yüksek saflıkta, kararlı, higroskopik olmayan, büyük molar kütleli madde: potasyum hidrojen ftalat (KHP, bazlar için), Na₂CO₃ ve boraks (asitler için), K₂Cr₂O₇, Na₂C₂O₄ (redoks), AgNO₃, NaCl (çöktürme), CaCO₃ ve Zn (EDTA).
- **İkincil standart:** Derişimi birincil standartla belirlenen (ayarlanan) çözelti: NaOH, HCl, KMnO₄, Na₂S₂O₃.

**Doğrudan titrasyon** dışında, analitin yavaş tepkimeye girdiği ya da uygun indikatörün bulunmadığı durumlarda **geri titrasyon** uygulanır: analite bilinen fazla miktarda reaktif eklenir, artan reaktif ikinci bir standartla titre edilir. **Yer değiştirme titrasyonunda** analit bir maddeyi açığa çıkarır ve açığa çıkan madde titre edilir (iyodometri).

:::ornek Örnek 4 — HCl'nin ayarlanması
0,2650 g saf Na₂CO₃ (105,99 g/mol) metil oranj eşliğinde HCl ile titre ediliyor ve 25,00 mL asit harcanıyor (CO₃²⁻ + 2H⁺ → H₂O + CO₂). HCl'nin derişimi kaç mol/L'dir?

A) 0,0500
B) 0,1000
C) 0,1500
D) 0,2000
E) 0,4000
---
Na₂CO₃ mol sayısı 0,2650/105,99 = 2,500·10⁻³ mol'dür. Metil oranj ikinci dönüm noktasında (H₂CO₃) renk değiştirdiğinden her karbonat iki H⁺ tüketir: HCl = 5,000·10⁻³ mol. Derişim 5,000·10⁻³/0,02500 = 0,2000 M bulunur. 1:1 oran kullanmak 0,1000 sonucunu verir; bu, fenolftalein ile birinci dönüm noktasına (HCO₃⁻) kadar yapılan titrasyona uyardı. **Doğru cevap: D.**
:::

### Redoks titrasyonları

| Yöntem | Temel tepkime | Dönüm noktası |
|---|---|---|
| Permanganometri | MnO₄⁻ + 5Fe²⁺ + 8H⁺ → Mn²⁺ + 5Fe³⁺ + 4H₂O | Fazla MnO₄⁻'nın pembe rengi |
| Dikromatometri | Cr₂O₇²⁻ + 6Fe²⁺ + 14H⁺ → 2Cr³⁺ + 6Fe³⁺ + 7H₂O | Difenilamin sülfonat |
| İyodometri | Oksitleyici + I⁻ → I₂; I₂ + 2S₂O₃²⁻ → 2I⁻ + S₄O₆²⁻ | Nişasta (sona yakın eklenir) |
| İyodimetri | I₂ ile doğrudan titrasyon (askorbik asit, SO₂) | Nişastayla mavi renk |

Permanganat birincil standart değildir; sodyum okzalatla ayarlanır ve kendi indikatörüdür. Potansiyometrik titrasyonda eşdeğerlik noktası potansiyel-hacim eğrisinin en dik noktasından (birinci türevin en büyük, ikinci türevin sıfır olduğu yer) bulunur.

:::ornek Örnek 5 — Dikromatla demir tayini
0,4000 g'lık bir demir cevheri çözülüp tüm demir Fe²⁺'ye indirgeniyor ve asidik ortamda 0,01667 M K₂Cr₂O₇ ile titre ediliyor; 30,00 mL harcanıyor. Cevherdeki demirin kütlece yüzdesi yaklaşık kaçtır? (Fe = 55,85)

A) 6,98
B) 20,95
C) 34,91
D) 41,89
E) 83,79
---
Harcanan dikromat 30,00 · 0,01667 ≈ 0,5001 mmol'dür. Her Cr₂O₇²⁻ iyonu 6 elektron alır (2 Cr, +6 → +3), bu yüzden 6 Fe²⁺ yükseltger: Fe = 3,001 mmol, kütlesi 3,001 · 55,85 ≈ 167,6 mg. Yüzde 167,6/400,0 · 100 ≈ 41,89'dur. 1:1 oran 6,98, 1:3 oran 20,95, 1:12 ise 83,79 sonucunu verir. **Doğru cevap: D.**
:::

### Çöktürme ve kompleksleşme titrasyonları

**Arjantometri** (gümüş nitratla titrasyon) üç yöntemle yapılır. **Mohr**: Cl⁻ ve Br⁻ nötr-hafif bazik ortamda (pH 7–10) kromat indikatörüyle titre edilir; dönüm noktasında kırmızı Ag₂CrO₄ çöker. Asidik ortamda kromat dikromata dönüşür, bazik ortamda AgOH çöker. **Volhard**: Asidik ortamda fazla AgNO₃ eklenir, artan Ag⁺ KSCN ile Fe³⁺ indikatörü eşliğinde geri titre edilir; kırmızı FeSCN²⁺ dönüm noktasını gösterir. **Fajans**: Floresein, eozin gibi adsorpsiyon indikatörleri eşdeğerlik noktasından sonra yükü değişen çökelek yüzeyine tutunup renk değiştirir.

**EDTA titrasyonları** metal iyonlarıyla 1:1 kompleks oluşumuna dayanır; suyun sertliği pH 10 amonyak tamponunda Eriokrom siyahı T ile, kalsiyum tek başına pH 12–13'te (Mg(OH)₂ çöktürülerek) mureksit ya da kalkon indikatörüyle tayin edilir.

:::ornek Örnek 6 — Volhard geri titrasyonu
Bir örnekteki klorür için 50,00 mL 0,1000 M AgNO₃ ekleniyor; AgCl çökeleği uzaklaştırıldıktan sonra artan Ag⁺, Fe³⁺ indikatörü eşliğinde 10,00 mL 0,1000 M KSCN ile titre ediliyor. Örnekteki klorür kaç mg'dır? (Cl = 35,45)

A) 35,45
B) 106,4
C) 141,8
D) 177,3
E) 212,7
---
Eklenen Ag⁺ 5,000 mmol, KSCN ile titre edilen artan Ag⁺ 1,000 mmol'dür. Klorürle tepkimeye giren Ag⁺ 4,000 mmol olduğundan Cl⁻ 4,000 mmol, yani 4,000 · 35,45 = 141,8 mg'dır. Artan miktarı çıkarmayı unutmak 177,3 mg verir; 35,45 yalnız geri titre edilen kısmın karşılığıdır. AgCl'nin süzülmesi, AgCl'nin daha az çözünen AgSCN'ye dönüşerek sonucu düşürmesini önler. **Doğru cevap: C.**
:::

:::dikkat Sık yapılan hata
Redoks titrasyonlarında mol oranını yarı tepkimelerden çıkarmadan 1:1 kabul etmek en yaygın hatadır: MnO₄⁻ beş, Cr₂O₇²⁻ altı elektron alır; tiyosülfatla iyot 2:1 oranında tepkimeye girer. Geri titrasyonda ise analitle tepkimeye giren miktar, eklenen toplamdan artan miktarın çıkarılmasıyla bulunur; artan miktarı analit sanmak tipik çeldiricidir.
:::

**Sınav ipucu:** Titrasyon hesaplarında milimol ile çalışın (mL × M = mmol); bu, birim dönüşümünü ortadan kaldırır ve geri titrasyon basamaklarını tek satırda gösterir.

## 4. Nitel Analiz: Katyon ve Anyon Tanıma

Klasik nitel katyon analizi, katyonların grup çöktürücüleriyle sırayla ayrılmasına dayanır. Ayırmanın temeli seçimli çöktürmedir: çöktürücünün derişimi (özellikle S²⁻ derişiminin pH ile ayarlanması) yalnız Kçç'si küçük bileşiklerin çökmesine izin verir.

| Grup | Çöktürücü | Katyonlar |
|---|---|---|
| I | Seyreltik HCl | Ag⁺, Pb²⁺, Hg₂²⁺ (klorürler) |
| II | H₂S, asidik ortam (pH ≈ 0,5) | Hg²⁺, Cu²⁺, Cd²⁺, Bi³⁺, Pb²⁺ (kalan), As, Sb, Sn |
| III | (NH₄)₂S ya da H₂S, bazik ortam | Fe, Al, Cr, Zn, Mn, Co, Ni |
| IV | (NH₄)₂CO₃ | Ba²⁺, Sr²⁺, Ca²⁺ |
| V | Ortak çöktürücü yok | Mg²⁺, Na⁺, K⁺, NH₄⁺ |

**Birinci grup içi ayırma:** PbCl₂ sıcak suda çözünür ve K₂CrO₄ ile sarı PbCrO₄ verir. Kalan çökelek amonyakla işlenince AgCl Ag(NH₃)₂⁺ olarak çözünür (HNO₃ ile asitlendirilince AgCl yeniden çöker), Hg₂Cl₂ ise Hg ve HgNH₂Cl oluşturarak siyah-gri renge döner. Üçüncü grupta Al(OH)₃ ve Zn(OH)₂ amfoter olduğundan fazla NaOH'ta çözünür; Fe(OH)₃ çözünmez. NH₄⁺, NaOH ile ısıtılınca turnusolü maviye çeviren NH₃ gazı verir; Na⁺ ve K⁺ alev testiyle tanınır.

### Anyon tanıma

- **CO₃²⁻:** Seyreltik asitle köpürerek CO₂ verir; gaz kireç suyunu bulandırır.
- **SO₄²⁻:** HCl ile asitlendirilmiş ortamda BaCl₂ ile beyaz BaSO₄ çöker (asitte çözünmez).
- **Halojenürler:** HNO₃'lü ortamda AgNO₃ ile AgCl beyaz (seyreltik NH₃'te çözünür), AgBr açık sarı (derişik NH₃'te kısmen çözünür), AgI sarı (NH₃'te çözünmez).
- **NO₃⁻:** Kahverengi halka testi (FeSO₄ ve derişik H₂SO₄ ile [Fe(NO)]²⁺).
- **S²⁻:** Asitle H₂S (çürük yumurta kokusu); kurşun asetatlı kâğıdı karartır.

:::ornek Örnek 7 — Sistematik tanıma
Bir çözeltiye seyreltik HCl eklenince beyaz çökelek oluşuyor. Çökelek sıcak suyla tamamen çözünüyor ve bu çözeltiye K₂CrO₄ eklenince sarı çökelek oluşuyor. Çözeltide hangi katyonun bulunduğu kesin olarak söylenebilir?

A) Ag⁺
B) Hg₂²⁺
C) Pb²⁺
D) Ba²⁺
E) Cu²⁺
---
HCl ile beyaz çökelek birinci grubu gösterir. Çökeleğin sıcak suda tamamen çözünmesi, AgCl ve Hg₂Cl₂'nin bulunmadığını, çökeleğin PbCl₂ olduğunu gösterir; sarı PbCrO₄ oluşumu bunu doğrular. Ba²⁺ HCl ile çökmez; kromatla sarı BaCrO₄ verse de birinci grupta yer almaz. Cu²⁺ klorür çökeleği vermez. **Doğru cevap: C.**
:::

**Sınav ipucu:** Nitel analiz sorularında gözlemleri sırayla eleyerek ilerleyin: grup çöktürücüsü → grup içi ayırma → doğrulama tepkimesi. "Tamamen çözünür" ifadesi diğer üyelerin yokluğunu gösteren anahtar bilgidir.

## 5. Moleküler ve Atomik Spektroskopi

Spektroskopik yöntemler madde ile elektromanyetik ışımanın etkileşimine dayanır. Enerji E = h·ν = h·c/λ ile dalga boyuyla ters orantılıdır. Bölgelere göre geçiş türleri: morötesi-görünür (UV-Vis) elektronik geçişler, kızılötesi (IR) titreşim geçişleri, mikrodalga dönme geçişleri, radyo dalgaları (NMR) çekirdek spin geçişleri.

### UV-Vis ve Beer-Lambert yasası

Geçirgenlik T = P/P₀, absorbans A = −log T'dir. **Beer-Lambert yasası:** A = ε·b·c (ε molar absorptivite, b ışık yolu, c derişim). Yasa seyreltik çözeltiler ve tek renkli ışık için geçerlidir. Sapmalar: **gerçek** (yüksek derişimde etkileşimler), **aletsel** (polikromatik ışık, kaçak ışık) ve **kimyasal** (dimerleşme, asit-baz dengesi). Ölçümler genellikle λmaks'ta yapılır; burada duyarlılık en büyük, dalga boyu hatasının etkisi en küçüktür.

Organik moleküllerde π → π* ve n → π* geçişleri gözlenir; konjugasyon arttıkça λmaks uzun dalga boyuna kayar (batokromik). Bir madde soğurduğu rengin tümleyeni renkte görünür.

**Nicel uygulama:** Standartlarla kalibrasyon doğrusu çizilir ve bilinmeyen derişim doğrudan okunur. Örnek matrisi ölçümü etkiliyorsa **standart ekleme yöntemi** kullanılır: örneğe bilinen miktarda standart eklenip sinyal artışı ölçülür.

:::ornek Örnek 8 — Tek standartla tayin
2,0·10⁻⁴ M standart çözeltinin 1,00 cm küvetteki absorbansı 0,540'tır. Aynı koşullarda bir örneğin absorbansı 0,405 ölçülüyor. Örneğin derişimi ve maddenin molar absorptivitesi aşağıdakilerin hangisinde doğru verilmiştir?

A) 1,5·10⁻⁴ M; 2700 L/(mol·cm)
B) 1,5·10⁻⁴ M; 1,1·10⁻⁴ L/(mol·cm)
C) 2,7·10⁻⁴ M; 2700 L/(mol·cm)
D) 1,1·10⁻⁴ M; 2025 L/(mol·cm)
E) 1,5·10⁻³ M; 270 L/(mol·cm)
---
ε = A/(b·c) = 0,540/(1,00 · 2,0·10⁻⁴) = 2700 L/(mol·cm)'dir. Örnek için c = 0,405/2700 = 1,5·10⁻⁴ M bulunur; aynı sonuç oranla da elde edilir: c = 2,0·10⁻⁴ · 0,405/0,540. Oranı ters almak 2,7·10⁻⁴ M gibi standarttan büyük, absorbansla çelişen bir değer verir; örneğin absorbansı standartınkinden küçük olduğundan derişimi de küçük olmalıdır. **Doğru cevap: A.**
:::

:::ornek Örnek 9 — Standart ekleme
Bir örneğin absorbansı 0,300'dür. Örneğe, hacmini değiştirmeyecek kadar küçük hacimde standart eklenerek analit derişimi 2,0 mg/L artırılıyor ve absorbans 0,500'e çıkıyor. Örnekteki analit derişimi kaç mg/L'dir?

A) 1,2
B) 2,0
C) 3,0
D) 5,0
E) 6,7
---
Sinyal derişimle orantılıdır: 0,300 = k·cₓ ve 0,500 = k·(cₓ + 2,0). Oranlanırsa 0,500/0,300 = (cₓ + 2,0)/cₓ, buradan cₓ = 0,300 · 2,0/0,200 = 3,0 mg/L bulunur. 5,0 değeri eklenmiş toplam derişimdir; 1,2 ise oranı ters kurmaktan doğar. Standart ekleme, matrisin eğimi (k) etkilediği durumlarda kalibrasyon doğrusundan daha güvenilir sonuç verir. **Doğru cevap: C.**
:::

### Atomik spektroskopi

Atomik spektroskopide örnek atomlaştırılır (alev, grafit fırın, indüktif eşleşmiş plazma). **Atomik absorpsiyon spektroskopisi (AAS)** analit elementine özgü dar çizgiler yayan **oyuk katot lambası** kullanır; atomik soğurma çizgileri çok dar olduğu için sürekli kaynak duyarlılığı düşürür. **Atomik emisyon** (alev fotometrisi, ICP-OES) uyarılmış atomların yaydığı ışığı ölçer; alev testi bunun nitel biçimidir: Na sarı, K menekşe, Li ve Sr kırmızı, Ca tuğla kırmızısı, Ba sarımsı yeşil, Cu yeşil-mavi.

**Sınav ipucu:** Beer-Lambert sorularında absorbans ile geçirgenlik arasındaki logaritmik ilişkiyi unutmayın (T = %10 → A = 1, T = %1 → A = 2); doğrusal olan derişim-absorbans ilişkisidir, derişim-geçirgenlik ilişkisi değildir.

## 6. IR, NMR ve Kütle Spektrometrisi ile Yapı Aydınlatma

### Kızılötesi spektroskopisi

IR soğurması titreşim düzeyleri arasındaki geçişlerle olur ve titreşimin molekülün **dipol momentini değiştirmesi** gerekir. Basit harmonik salınıcı modelinde dalga sayısı ν̃ ∝ √(k/μ)'dür: bağ güçlendikçe (C≡C > C=C > C−C) frekans artar, indirgenmiş kütle arttıkça (C−D < C−H) azalır. N atomlu molekülün 3N − 6 (doğrusal ise 3N − 5) temel titreşimi vardır.

| Bağ / grup | Dalga sayısı (cm⁻¹) | Görünüm |
|---|---|---|
| O−H (alkol) | 3200–3550 | Geniş |
| O−H (karboksilik asit) | 2500–3300 | Çok geniş |
| N−H | 3300–3500 | Primer aminde iki pik |
| C−H (sp³ / sp² / sp) | < 3000 / > 3000 / ~3300 | Keskin |
| C≡N / C≡C | ~2250 / ~2150 | Orta-zayıf |
| C=O | 1680–1750 | Çok şiddetli |
| C=C | ~1650 | Orta |

1500 cm⁻¹'in altındaki bölge **parmak izi bölgesidir**; molekülün tamamına özgüdür ve kütüphane karşılaştırmasında kullanılır.

:::ornek Örnek 10 — IR verisinden fonksiyonel grup
C₃H₅N formüllü bir bileşiğin IR spektrumunda 2250 cm⁻¹'de keskin orta şiddette bir pik görülüyor; 3300–3500 cm⁻¹ ve 1650–1750 cm⁻¹ bölgelerinde pik yok. Bileşik aşağıdakilerden hangisi olabilir?

A) Propanamin
B) Propannitril (CH₃CH₂C≡N)
C) Propanamit
D) Akrilamit
E) Pirol
---
2250 cm⁻¹ C≡N gerilmesine özgüdür. 3300–3500 bölgesinde N−H olmaması amin ve amitleri, 1650–1750 bölgesinde pik olmaması C=O içeren amitleri dışlar. Formül de C₃H₅N ile propannitrile uyar; propanamin C₃H₉N, propanamit C₃H₇NO formüllüdür. Pirol C₄H₅N'dir ve N−H piki verir. **Doğru cevap: B.**
:::

### ¹H NMR spektroskopisi

Manyetik alandaki protonlar iki spin durumuna ayrılır; radyo frekansıyla geçiş sağlanır. Spektrumdan dört bilgi okunur:

- **Sinyal sayısı:** Kimyasal olarak eşdeğer olmayan proton gruplarının sayısı.
- **Kimyasal kayma (δ, ppm):** Elektronegatif atomlar ve π sistemleri protonu korumasızlaştırır ve δ'yı büyütür. TMS 0 ppm; alkan 0,9–1,8; alilik/C=O komşusu 2–2,7; O−CH 3,3–4,5; alken 4,5–6,5; aromatik 6,5–8; aldehit 9–10; karboksilik asit 10–13 ppm.
- **İntegral:** Sinyal alanı, o ortamdaki proton sayısıyla orantılıdır.
- **Yarılma (n + 1 kuralı):** Komşu karbonlarda n eşdeğer proton varsa sinyal n + 1 pike yarılır; O−H protonları genellikle hızlı değişim nedeniyle yarılmaz.

:::ornek Örnek 11 — NMR sinyal analizi
2-Bütanonun (CH₃COCH₂CH₃) ¹H NMR spektrumu için aşağıdakilerden hangisi doğrudur?

A) İki sinyal gözlenir; integral oranı 1:1'dir.
B) Üç sinyal gözlenir; integral oranı 3:2:3'tür ve CH₂ sinyali dörtlüdür.
C) Üç sinyal gözlenir; asetil CH₃ sinyali üçlüdür.
D) Dört sinyal gözlenir; CH₂ sinyali üçlüdür.
E) Üç sinyal gözlenir; tüm sinyaller teklidir.
---
Üç proton ortamı vardır: karbonile bağlı CH₃ (komşu H yok, tekli, ~2,1 ppm), CH₂ (komşu CH₃'teki 3 H nedeniyle dörtlü, ~2,4 ppm) ve uçtaki CH₃ (komşu CH₂ nedeniyle üçlü, ~1,0 ppm). Proton sayıları 3, 2, 3'tür. Asetil CH₃'ün komşu karbonunda (C=O) proton olmadığı için yarılmaz. **Doğru cevap: B.**
:::

### Kütle spektrometrisi

Örnek iyonlaştırılır (elektron çarpması, ESI, MALDI), iyonlar kütle/yük (m/z) oranlarına göre ayrılır. **Moleküler iyon (M⁺)** molekül kütlesini, en şiddetli **temel pik** en kararlı parçacığı verir. İzotop desenleri tanıtıcıdır: bir Cl için M : M + 2 ≈ 3 : 1, bir Br için ≈ 1 : 1; M + 1 piki ¹³C katkısıyla karbon sayısını tahmin ettirir (her C için ~%1,1). **Azot kuralı:** Tek nominal kütle tek sayıda azotu gösterir.

:::ornek Örnek 12 — İzotop deseni
Bir alkil halojenürün kütle spektrumunda m/z = 122 ve 124'te neredeyse eşit şiddette iki moleküler iyon piki görülüyor. Bileşik aşağıdakilerden hangisidir?

A) CH₃CH₂CH₂Cl
B) CH₃CH₂CH₂Br
C) CH₃CH₂I
D) CH₂Cl₂
E) CH₃CH₂CH₂F
---
Eşit şiddetli M ve M + 2 pikleri, yaklaşık %50,7 ⁷⁹Br ve %49,3 ⁸¹Br izotoplarına sahip tek bir brom atomunu gösterir. C₃H₇⁷⁹Br'nin kütlesi 36 + 7 + 79 = 122'dir ve veriyle uyumludur. 1-Kloropropan 78/80'de 3:1, CH₂Cl₂ ise iki klor nedeniyle M, M + 2, M + 4 desenini (9:6:1) verir. Flor ve iyot tek izotopludur. **Doğru cevap: B.**
:::

:::dikkat Sık yapılan hata
NMR yarılmasında n + 1 kuralı protonun kendi sayısına değil komşu (genellikle bitişik karbondaki) eşdeğer protonların sayısına uygulanır: CH₃CH₂− grubunda CH₂ dörtlü, CH₃ üçlü görünür. IR'de ise "soğurma var mı?" sorusu dipol değişimine bağlıdır; simetrik gerilmeler ve homonükleer iki atomlu moleküller IR'de görünmez.
:::

**Sınav ipucu:** Yapı sorularında sırayı koruyun: MS ile kütle ve heteroatom, IR ile fonksiyonel grup, NMR ile iskelet. Formül verilmişse doymamışlık derecesini (C − H/2 + N/2 + 1) hesaplamak seçenekleri hızla daraltır.

## 7. Kromatografik Yöntemler

Kromatografide karışım bileşenleri, sabit faz ile hareketli faz arasındaki farklı dağılımları sayesinde ayrılır. Sabit fazla güçlü etkileşen bileşen daha uzun süre tutulur.

### Temel nicelikler

- **Rf** (ince tabaka ve kâğıt kromatografisi) = madde lekesinin yolu / çözücü cephesinin yolu; 0 ile 1 arasındadır.
- **Alıkonma faktörü** k = (tR − tM)/tM; tM tutulmayan maddenin çıkış süresidir.
- **Seçicilik faktörü** α = k₂/k₁ (k₂ > k₁).
- **Tabaka sayısı** N = 16(tR/W)² (W taban genişliği) ya da 5,54(tR/W½)²; tabaka yüksekliği H = L/N.
- **Ayrım** Rs = 2(tR2 − tR1)/(W1 + W2); Rs ≥ 1,5 taban çizgisinde tam ayırmadır. Rs √N ile artar.

**van Deemter eşitliği** H = A + B/u + C·u, kolon verimini hareketli faz hızına bağlar: A çoklu yol (girdap) difüzyonu, B/u boylamasına difüzyon (düşük hızda baskın), C·u kütle aktarımı direnci (yüksek hızda baskın). H'nin en küçük olduğu bir optimum hız vardır.

:::ornek Örnek 13 — Seçicilik faktörü
Bir kolonda tutulmayan maddenin çıkış süresi 1,0 dakika, iki bileşenin alıkonma süreleri 5,0 ve 6,0 dakikadır. Bu iki bileşen için seçicilik faktörü (α) kaçtır?

A) 1,00
B) 1,20
C) 1,25
D) 4,00
E) 5,00
---
k₁ = (5,0 − 1,0)/1,0 = 4,0 ve k₂ = (6,0 − 1,0)/1,0 = 5,0'tır; α = k₂/k₁ = 5,0/4,0 = 1,25. Alıkonma sürelerini doğrudan oranlamak 6,0/5,0 = 1,20 verir; ölü süre düzeltmesi yapılmadığı için bu sonuç yanlıştır. α = 1 ise iki bileşen hiçbir koşulda ayrılamaz; seçicilik hareketli faz bileşimi, sabit faz türü ve sıcaklıkla değiştirilir. **Doğru cevap: C.**
:::

### Kromatografi türleri

- **İnce tabaka ve kâğıt kromatografisi:** Hızlı nitel analiz, tepkime izleme. Silika (polar) sabit fazda polar maddelerin Rf değeri küçüktür.
- **Gaz kromatografisi (GC):** Hareketli faz inert gaz (He, N₂, H₂); uçucu ve ısıya dayanıklı maddeler; sıcaklık programlaması; dedektörler: alev iyonlaşma (FID, organiklere duyarlı), ısıl iletkenlik (TCD, evrensel), elektron yakalama (ECD, halojenli bileşikler), kütle spektrometresi (GC-MS).
- **HPLC:** Sıvı hareketli faz, yüksek basınç, küçük dolgu tanecikleri. **Normal faz** (polar sabit faz) apolar bileşeni önce, **ters faz** (C18, apolar sabit faz) polar bileşeni önce çıkarır. Gradient elüsyon hareketli faz bileşimini değiştirir. Dedektörler: UV-Vis, floresans, kırılma indisi, MS.
- **İyon değiştirme, boyut dışlama (jel geçirgenlik) ve afinite kromatografisi:** Sırasıyla yük, molekül büyüklüğü (büyük moleküller önce çıkar) ve özgül biyolojik etkileşime göre ayırır.

:::dikkat Sık yapılan hata
Kromatografide "polar madde her zaman önce çıkar" ya da "her zaman sonra çıkar" diye genelleme yapılamaz; sonuç sabit fazın polarlığına bağlıdır. Normal fazda (silika) polar madde tutulur ve geç çıkar; ters fazda (C18) polar madde önce çıkar. Boyut dışlama kromatografisinde ise büyük moleküller gözeneklere giremediği için ilk çıkar.
:::

**Sınav ipucu:** Kromatografi hesaplarında ölü süreyi (tM) gözden kaçırmayın; k ve α için düzeltilmiş süreler, N ve Rs için ise doğrudan alıkonma süreleri kullanılır.

## 8. Alan Eğitimi: Analitik Kimya ve Laboratuvar Öğretimi

Analitik kimya konuları, laboratuvar çalışmasının en yoğun olduğu alanlardır. Domin (1999) laboratuvar öğretimini sonuç (önceden bilinen ya da bilinmeyen), yaklaşım (tümevarım-tümdengelim) ve işlem (verilen ya da öğrenci tasarımı) boyutlarına göre dört türe ayırır: **doğrulama (yemek kitabı)**, **sorgulamaya dayalı (açık araştırma)**, **keşfe dayalı (yönlendirilmiş)** ve **probleme dayalı** laboratuvar. Hofstein ve Lunetta (2004), yalnız işlem basamaklarını izleyen laboratuvarların kavramsal anlamaya ve bilimsel süreç becerilerine sınırlı katkı yaptığını vurgular.

Bu konuda sık görülen kavram yanılgıları ve öğrenme güçlükleri:

- Dönüm noktası ile eşdeğerlik noktasının aynı olduğu; eşdeğerlik noktasında pH'ın her zaman 7 olduğu düşüncesi.
- İndikatörün tepkimeye katılarak sonucu değiştirdiği ya da "nötrleştirdiği" düşüncesi.
- Absorbansın derişimle değil geçirgenlikle doğrusal olduğu; renkli çözeltinin kendi rengindeki ışığı soğurduğu düşüncesi.
- Kromatografide lekenin "çözücüyle birlikte yukarı taşındığı, ağır olanın aşağıda kaldığı" biçiminde kütleye dayalı açıklama.
- Çok sayıda ölçüm almanın sistematik hatayı ortadan kaldıracağı düşüncesi.

Önerilen uygulamalar: mikro ölçekli titrasyonlar ve pH metreyle eğri çizdirme, gündelik örneklerle (meyve suyunda C vitamini, suyun sertliği) bağlam temelli analiz, mürekkep ya da bitki pigmentleriyle kâğıt kromatografisi, öğrencilerin kendi kalibrasyon doğrusunu oluşturduğu kolorimetrik deneyler ve tahmin-gözlem-açıklama etkinlikleri. Laboratuvar güvenliği (derişik asitlerle çalışma, H₂S ve cıva bileşiklerinin tehlikeleri, atık yönetimi) etkinlik planının parçası olmalıdır.

:::ornek Örnek 14 — Laboratuvar türünü belirleme
Bir öğretmen, öğrencilere bir ilaç tabletindeki asetilsalisilik asit miktarının etikettekiyle uyuşup uyuşmadığını araştırma sorusunu veriyor. Öğrenciler hangi titrasyon yöntemini ve indikatörü kullanacaklarına kendileri karar veriyor, deneyi planlayıp yapıyor ve sonucu etiket değeriyle karşılaştırarak rapor ediyor. Bu uygulama aşağıdakilerden hangisine en iyi örnektir?

A) Doğrulama (yemek kitabı) laboratuvarı
B) Gösteri deneyi
C) Probleme dayalı ve sorgulamaya dayalı laboratuvar
D) Sanal laboratuvar
E) Programlı öğretim
---
Etkinlik gerçek yaşamdan bir problemle başlar, sonuç önceden bilinmez, işlem basamakları öğrenciler tarafından tasarlanır ve sonuç kanıta dayalı olarak yorumlanır; bunlar probleme ve sorgulamaya dayalı laboratuvarın özellikleridir. Doğrulama laboratuvarında hem işlem hem beklenen sonuç verilmiştir. Gösteri deneyinde etkinliği öğretmen yapar; sanal laboratuvar simülasyona dayanır. **Doğru cevap: C.**
:::

**Sınav ipucu:** Laboratuvar türü sorularında üç soruyu sorun: Sonuç önceden biliniyor mu? İşlemi kim tasarlıyor? Çıkarım tümevarımla mı yapılıyor? Bu yanıtlar Domin sınıflamasındaki yeri belirler.

## 9. Özet Tablo ve Akılda Kalsın

| Yöntem | Temel bağıntı ya da ölçüt |
|---|---|
| Gravimetri | Analit = çökelek × a·M(aranan)/b·M(tartılan) |
| Çöktürme koşulu | Düşük (Q − S)/S: seyreltik, sıcak, yavaş, olgunlaştırma |
| Titrimetri | mmol = mL × M; redoks oranları yarı tepkimeden |
| Arjantometri | Mohr kromat, Volhard Fe³⁺/SCN⁻, Fajans adsorpsiyon |
| Nitel analiz | I: HCl; II: asidik H₂S; III: bazik S²⁻; IV: CO₃²⁻; V: çöktürücü yok |
| UV-Vis | A = −log T = ε·b·c |
| IR | Dipol değişimi; C=O ~1700, O−H 3200–3550, C≡N ~2250 cm⁻¹ |
| NMR | Sinyal sayısı, δ, integral, n + 1 yarılma |
| MS | M⁺, temel pik; Cl 3:1, Br 1:1; azot kuralı |
| Kromatografi | k = (tR − tM)/tM; N = 16(tR/W)²; Rs ≥ 1,5 |
| İstatistik | s (n − 1), BSS, güven aralığı x̄ ± t·s/√n, Q testi |

:::akilda Akılda kalsın
- Sistematik hata doğruluğu, rastgele hata kesinliği bozar; tekrar sayısı sistematik hatayı gidermez.
- Gravimetrik faktörde katsayılar unutulmamalıdır: 2Fe/Fe₂O₃ = 0,6994.
- NaOH, HCl, KMnO₄ ve tiyosülfat birincil standart değildir; ayarlanmaları gerekir.
- Dönüm noktası deneysel, eşdeğerlik noktası kuramsaldır.
- PbCl₂ sıcak suda çözünür, AgCl amonyakta çözünür, Hg₂Cl₂ amonyakla kararır.
- Absorbans derişimle doğrusal, geçirgenlik logaritmik ilişkilidir.
- Ters faz HPLC'de polar bileşen önce çıkar; boyut dışlamada büyük molekül önce çıkar.
:::

**Sınav ipucu:** Özet tablodaki bağıntıların her birini bir örnek sayıyla denemek, sınavda formülü hatırlamaktan daha güvenilir bir hazırlıktır.

## 10. Sınava hazırlık: soru tipleri ve stratejiler

Bu konudan ÖABT'de gelen sorular şu kalıplarda toplanır:

- **Hesaplama:** Gravimetrik yüzde, standart ayarlama, geri titrasyon, redoks titrasyonu, su sertliği, Beer-Lambert ve kalibrasyon, standart ekleme, Rf, k, α, N, Rs, standart sapma ve Q testi.
- **Eşleştirme:** Titrasyon yöntemi-indikatör, katyon-grup, alev rengi-element, dedektör-kromatografi türü, IR bandı-fonksiyonel grup.
- **Öncüllü sorular:** Çöktürme koşulları, Beer-Lambert sapmaları, iyodometri basamakları, IR aktiflik.
- **Spektrum yorumu:** Metinle verilen IR, NMR ve MS verilerinden yapı önerme.
- **Alan eğitimi:** Laboratuvar türleri, kavram yanılgıları, güvenlik ve bağlam temelli etkinlik seçimi.

### Strateji önerileri

- Hesap sorularında her adımı mmol cinsinden yazın ve stokiyometrik oranı yarı tepkimeden ya da denkleştirilmiş tepkimeden doğrulayın.
- Sonucun fiziksel anlamını denetleyin: yüzde 100'ü aşan değer, 1'den büyük Rf, gerçek sabitten büyük koşullu sabit olanaksızdır.
- Spektrum sorularında önce en tanıtıcı veriyi (MS'te izotop deseni, IR'de C=O ya da geniş O−H, NMR'de tekli sinyal) kullanarak seçenekleri eleyin.
- Kromatografi sorularında sabit fazın polarlığını not edin; çıkış sırası buna göre belirlenir.

**Sınav ipucu:** Analiz yöntemi sorularının çoğu iki adımlıdır: doğru oranı bulmak ve birimi doğru dönüştürmek. Bu iki adımı ayrı ayrı denetlemek hata oranını büyük ölçüde azaltır.

:::dayanak Kaynak ve dayanak
Bu anlatım; Skoog, West, Holler ve Crouch, Analitik Kimyanın Temelleri (analitik verilerin değerlendirilmesi, gravimetrik yöntemler, titrimetri, nötrleşme, çöktürme, kompleksleşme ve redoks titrasyonları); Skoog, Holler ve Crouch, Enstrümantal Analiz İlkeleri (moleküler absorpsiyon, IR, atomik spektroskopi, kromatografik ayırmalara giriş, GC ve HPLC); Pavia, Lampman, Kriz ve Vyvyan, Spektroskopiye Giriş (IR, NMR ve kütle spektrometrisi) ve Vogel, Nitel İnorganik Analiz esas alınarak hazırlanmıştır. Spektroskopik değerler (dalga sayıları, kimyasal kaymalar) tipik aralıklar olarak verilmiştir; kaynaklar arasında küçük farklar olabilir. Alan eğitimi bölümü Domin (1999) laboratuvar öğretimi sınıflaması ve Hofstein ve Lunetta (2004) derlemesine dayanır. Kapsam ÖSYM ÖABT Kimya testinin alan bilgisi ve alan eğitimi bölümlerine göre belirlenmiştir. Örneklerin tamamı özgündür; sayısal sonuçlar hesaplanarak denetlenmiştir.
:::
