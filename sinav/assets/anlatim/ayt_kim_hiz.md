:::bilgi Bu konuda neler öğreneceksiniz?
- Tepkime hızının tanımı, ortalama hız ve türlerin hızları arasındaki katsayı ilişkisi
- Tepkime hızını izleme yöntemleri: renk, basınç, kütle, gaz hacmi, iletkenlik, pH
- Çarpışma teorisi, etkin çarpışma, aktifleşme enerjisi ve aktifleşmiş kompleks
- Potansiyel enerji diyagramlarında Ea(ileri), Ea(geri) ve ΔH hesabı
- Hız ifadesi (hız yasası), kısmi ve toplam derece, hız sabitinin birimi
- Deney tablolarından derece bulma (başlangıç hızları yöntemi)
- Tepkime mekanizması, hız belirleyen basamak, ara ürün ve katalizör ayrımı
- Hıza etki eden faktörler: madde cinsi, derişim, basınç/hacim, sıcaklık, temas yüzeyi, katalizör ve inhibitör
- Maxwell–Boltzmann dağılım grafiğinin sıcaklık ve katalizörle yorumlanması
:::

Tepkime hızları, AYT Kimyada hem kendi başına soru üreten hem de kimyasal denge konusunun zeminini hazırlayan bir ünitedir. Sınavda bu konudan gelen soruların büyük bölümü ezber değil; bir deney tablosunu okumayı, bir enerji diyagramından sayı çıkarmayı ya da bir mekanizmadan hız ifadesi yazmayı ister. Bu anlatımda her kavramı önce tanımıyla, sonra sınavda nasıl karşınıza çıktığıyla ele alacağız. Konu, 11. sınıf kimya programındaki "kimyasal tepkimelerde hız" bölümüne karşılık gelir; enerji konusundaki entalpi bilgisini bildiğinizi varsayarız.

## 1. Tepkime Hızının Tanımı

### Ortalama hız

Bir kimyasal tepkimede girenler zamanla azalır, ürünler artar. **Tepkime hızı**, birim zamanda girenlerin derişimindeki azalma ya da ürünlerin derişimindeki artıştır. En çok kullanılan birim mol·L⁻¹·s⁻¹'dir (M/s). Gazlarda basınç (atm/s), açık kaplarda kütle (g/dk), gaz toplama düzeneklerinde hacim (mL/s) cinsinden hız da tanımlanabilir. Hangi nicelik kullanılırsa kullanılsın birimde mutlaka bir zaman birimi bulunur.

aA + bB → cC + dD tepkimesi için tek bir "tepkime hızı" tanımlanır:

r = −(1/a)·Δ[A]/Δt = −(1/b)·Δ[B]/Δt = (1/c)·Δ[C]/Δt = (1/d)·Δ[D]/Δt

Girenlerin derişimi azaldığından Δ[A] negatiftir; eksi işareti hızı pozitif yapmak içindir. Bu bağıntının sınavdaki karşılığı şudur: **her türün harcanma ya da oluşma hızı, katsayısıyla orantılıdır.** N₂ + 3H₂ → 2NH₃ tepkimesinde H₂, N₂'nin üç katı hızla harcanır; NH₃ ise N₂'nin iki katı hızla oluşur.

### Ortalama hız zamanla neden azalır?

Tepkime ilerledikçe girenlerin derişimi azalır; birim hacimdeki tanecik sayısı düştükçe çarpışma sayısı da azalır. Bu yüzden derişim–zaman grafiğinde girenlerin eğrisi başlangıçta dik, sonra giderek yatıktır. Eğrinin herhangi bir noktadaki eğimi o andaki (anlık) hızı, iki nokta arasındaki kirişin eğimi ise ortalama hızı verir.

:::ornek Örnek 1 — Katsayı oranıyla hız
2 litrelik kapalı bir kapta gerçekleşen 2SO₂(g) + O₂(g) → 2SO₃(g) tepkimesinde ilk 50 saniyede 0,4 mol O₂ harcanıyor. Bu sürede SO₃'ün ortalama oluşma hızı kaç mol·L⁻¹·s⁻¹'dir?

A) 0,002
B) 0,004
C) 0,006
D) 0,008
E) 0,016
---
Önce mol derişime çevrilir: 0,4 mol / 2 L = 0,2 M. O₂'nin harcanma hızı 0,2/50 = 0,004 M/s'dir. SO₃'ün katsayısı O₂'ninkinin 2 katı olduğundan SO₃ 0,004 × 2 = 0,008 M/s hızla oluşur. **Cevap D.**

0,004 seçeneği O₂'nin hızıdır; 0,016 ise hacme bölmeyi unutup 0,4/50 × 2 hesaplamaktan gelir. Hacim verilen sorularda ilk iş daima mol → derişim dönüşümüdür.
:::

:::ornek Örnek 2 — Derişim–zaman verisinin yorumu
X(g) → 2Y(g) tepkimesinde X'in derişimi t = 0'da 1,00 M, t = 10 s'de 0,60 M, t = 20 s'de 0,36 M'dir. Buna göre

I. 0–10 s aralığında Y'nin ortalama oluşma hızı 0,08 M/s'dir.
II. 10–20 s aralığında X'in ortalama harcanma hızı, 0–10 s aralığındakinden küçüktür.
III. 20. saniyede Y'nin derişimi 1,28 M'dir.

yargılarından hangileri doğrudur?

A) Yalnız I
B) Yalnız II
C) I ve II
D) II ve III
E) I, II ve III
---
I: X'in ilk 10 s'deki azalması 0,40 M; harcanma hızı 0,04 M/s; Y iki katı hızla oluşur: 0,08 M/s. Doğru.
II: İkinci aralıkta azalma 0,24 M; hız 0,024 M/s < 0,04 M/s. Doğru; derişim azaldıkça hız düşer.
III: 20. saniyeye kadar X'ten toplam 0,64 M harcanmıştır; Y = 2 × 0,64 = 1,28 M. Doğru. **Cevap E.**
:::

**Sınav ipucu:** Hız sorusunda verilen mol değilse derişim mi, kısmi basınç mı, kütle mi olduğunu ilk satırda belirleyin; ardından tek bir türün hızını bulup diğerlerine katsayı oranıyla geçin.

## 2. Tepkime Hızının Ölçülmesi

Hızı ölçmek için tepkime boyunca **zamanla değişen ve kolay ölçülen** bir özellik seçilir. Hangi yöntemin kullanılabileceği tepkimenin denklemine bakılarak anlaşılır; AYT'de bu, olumsuz köklü ("kullanılamaz") sorularla sınanır.

| Yöntem | Ne zaman kullanılır? |
|---|---|
| Renk değişimi | Renkli bir tür (NO₂, Br₂, I₂, MnO₄⁻, Cu²⁺) oluşuyor ya da harcanıyorsa |
| Basınç değişimi | Sabit hacim ve sıcaklıkta gaz mol sayısı değişiyorsa |
| Kütle kaybı | Açık kapta gaz çıkışı varsa |
| Gaz hacmi | Ürün gazı toplanabiliyorsa |
| İletkenlik | Çözeltideki iyon sayısı ya da yükü değişiyorsa |
| pH | H⁺ ya da OH⁻ derişimi değişiyorsa |

Örneğin H₂(g) + Cl₂(g) → 2HCl(g) tepkimesinde gaz mol sayısı değişmediği için basınç sabittir; ama Cl₂ sarı-yeşil renkli olduğundan renk azalması izlenebilir. CH₄ + 2O₂ → CO₂ + 2H₂O(g) tepkimesinde ise hem gaz mol sayısı değişmez hem türler renksizdir; bu tepkime için basınç ve renk yöntemleri uygun değildir.

:::ornek Örnek 3 — Yöntem seçimi
Sabit hacimli kapalı bir kapta gerçekleşen 2NO₂(g) → 2NO(g) + O₂(g) tepkimesinin hızını izlemek için

I. Kaptaki gaz renginin açılması
II. Kaptaki toplam basıncın artması
III. Kabın toplam kütlesinin azalması

değişimlerinden hangileri kullanılabilir?

A) Yalnız I
B) Yalnız II
C) I ve II
D) II ve III
E) I, II ve III
---
NO₂ kırmızımsı kahverengi, NO ve O₂ renksizdir; renk açılır (I uygun). 2 mol gazdan 3 mol gaz oluşur; sabit hacim ve sıcaklıkta basınç artar (II uygun). Kap kapalı olduğu için kütle korunur; III kullanılamaz. **Cevap C.**

Açık–kapalı kap ayrıntısı, kütle yönteminin en sık tuzağıdır: kütle ancak gaz kaçabiliyorsa azalır.
:::

**Sınav ipucu:** Yöntem sorularında her seçenek için iki soru sorun: "Bu nicelik tepkime boyunca değişiyor mu?" ve "Koşullar (açık/kapalı kap, sabit hacim) bu değişimi ölçmeye izin veriyor mu?"

## 3. Çarpışma Teorisi ve Aktifleşme Enerjisi

### Etkin çarpışma

Çarpışma teorisine göre bir tepkimenin gerçekleşmesi için tepkimeye girecek taneciklerin çarpışması gerekir. Ancak her çarpışma ürün oluşturmaz. Ürün oluşturan çarpışmaya **etkin çarpışma** denir ve iki koşul birlikte sağlanmalıdır:

1. Tanecikler uygun **geometride (yönelimde)** çarpışmalıdır.
2. Çarpışan taneciklerin kinetik enerjileri toplamı en az **aktifleşme enerjisi (Ea)** kadar olmalıdır.

Hızı artıran her etkenin ortak noktası, birim zamandaki etkin çarpışma sayısını artırmasıdır. Derişim ve temas yüzeyi toplam çarpışma sayısını, sıcaklık ve katalizör ise eşik enerjiyi aşan çarpışmaların oranını artırır.

### Aktifleşmiş kompleks

Etkin çarpışma sırasında eski bağların zayıfladığı, yeni bağların oluşmaya başladığı, kararsız ve çok kısa ömürlü yapıya **aktifleşmiş kompleks** denir. Potansiyel enerji diyagramının tepe noktasındadır; izole edilemez. Aktifleşmiş kompleks girenlere de ürünlere de dönüşebilir.

### Potansiyel enerji diyagramı

Diyagramda yatay eksen tepkime koordinatını, düşey eksen potansiyel enerjiyi gösterir. Üç temel bağıntı ezberlenmelidir:

- Ea(ileri) = Aktifleşmiş kompleksin enerjisi − Girenlerin enerjisi
- Ea(geri) = Aktifleşmiş kompleksin enerjisi − Ürünlerin enerjisi
- ΔH = Ürünlerin enerjisi − Girenlerin enerjisi = Ea(ileri) − Ea(geri)

Ekzotermik tepkimede Ea(ileri) < Ea(geri), endotermik tepkimede Ea(ileri) > Ea(geri) olur. Ea'nın büyüklüğü tepkimenin hızı hakkında bilgi verir; tepkimenin ısı alıp vermesi hakkında değil.

:::ornek Örnek 4 — Diyagramdan sayı çıkarma
Bir tepkimenin potansiyel enerji diyagramında girenler 120 kJ, aktifleşmiş kompleks 200 kJ, ürünler 60 kJ düzeyindedir. Buna göre tepkimenin geri aktifleşme enerjisi ve ΔH değeri aşağıdakilerin hangisinde doğru verilmiştir?

A) 80 kJ ve −60 kJ
B) 140 kJ ve −60 kJ
C) 140 kJ ve +60 kJ
D) 200 kJ ve −60 kJ
E) 60 kJ ve +80 kJ
---
Ea(geri) = 200 − 60 = 140 kJ. ΔH = 60 − 120 = −60 kJ; tepkime ekzotermiktir. Denetim: Ea(ileri) = 80 kJ ve 80 − 140 = −60 kJ, tutarlıdır. **Cevap B.**

Ea(geri) yerine Ea(ileri) değerini (80 kJ) yazmak en sık yapılan hatadır.
:::

:::dikkat Sık yapılan hata: Ea'dan ekzotermik/endotermik sonucu çıkarmak
"Aktifleşme enerjisi büyük, demek ki tepkime endotermik" yorumu yanlıştır. Ea yalnızca yokuşun yüksekliğidir; tepkimenin ısı alıp vermesini ürünler ile girenlerin enerji farkı (ΔH) belirler. Çok yüksek Ea'lı ekzotermik tepkimeler vardır: odunun yanması güçlü biçimde ekzotermiktir ama oda sıcaklığında kendiliğinden başlamaz, çünkü Ea'sı büyüktür. Benzer biçimde "ekzotermik tepkime hızlıdır" yargısı da yanlıştır.
:::

**Sınav ipucu:** Diyagram sorularında önce üç enerji düzeyini (giren, tepe, ürün) bir satıra yazın; Ea(ileri), Ea(geri) ve ΔH'yi hesaplayıp ΔH = Ea(ileri) − Ea(geri) ile denetleyin. Bu denetim işaret hatalarını yakalar.

## 4. Hız İfadesi ve Tepkime Derecesi

### Hız ifadesinin yazılışı

Bir tepkimenin hızının girenlerin derişimine nasıl bağlı olduğunu gösteren bağıntıya **hız ifadesi (hız yasası)** denir:

Hız = k[A]ˣ[B]ʸ

- k: **hız sabiti**; tepkimenin türüne, sıcaklığa ve katalizöre bağlıdır, derişime bağlı değildir.
- x ve y: **kısmi dereceler**; x + y **toplam derece**dir.
- Saf katılar ve saf sıvılar (ve çözelti ortamında çözücü olarak su) hız ifadesine girmez, çünkü derişimleri sabit kabul edilir.
- Gazlar ve sulu çözeltideki türler hız ifadesine girer.

**Tek basamaklı (elementer) tepkimelerde** üsler denklemdeki katsayılara eşittir. Örneğin tek basamaklı 2NO(g) + O₂(g) → 2NO₂(g) için Hız = k[NO]²[O₂]. **Çok basamaklı tepkimelerde** üsler deneyle bulunur ya da yavaş basamaktan yazılır; net denklemdeki katsayılarla uyuşmayabilir.

### Hız sabitinin birimi

Hız birimi her zaman mol·L⁻¹·s⁻¹ olduğundan k'nin birimi toplam dereceye göre değişir:

| Toplam derece | k'nin birimi |
|---|---|
| 0 | mol·L⁻¹·s⁻¹ |
| 1 | s⁻¹ |
| 2 | L·mol⁻¹·s⁻¹ |
| 3 | L²·mol⁻²·s⁻¹ |

### Derişim ve hacim değişimlerinin hıza etkisi

Hız ifadesi bilindiğinde, bir derişim değişiminin hızı kaç kat değiştireceği doğrudan hesaplanır. Bir türün derişimi n katına çıkarsa hız nˣ katına çıkar. Gaz tepkimelerinde kap hacmi 1/n'e indirilirse bütün gazların derişimi n katına çıkar ve hız n^(toplam derece) katına çıkar. Mol sayısı ile hacim aynı anda değişiyorsa önce her türün yeni derişimi bulunur.

:::ornek Örnek 5 — Tek basamaklı tepkimede derişim değişimi
Tek basamakta gerçekleşen X₂(g) + 3Y₂(g) → 2XY₃(g) tepkimesinde sabit sıcaklıkta kabın hacmi 2 katına çıkarılıyor. Tepkimenin hızı başlangıç hızının kaç katı olur?

A) 1/16
B) 1/8
C) 1/4
D) 1/2
E) 2
---
Hız = k[X₂][Y₂]³; toplam derece 4. Hacim 2 katına çıkınca her derişim yarıya iner: hız (1/2)¹ × (1/2)³ = 1/16 katına düşer. **Cevap A.**

Toplam dereceyi katsayıların toplamı olarak hesaplamak burada doğrudur, çünkü tepkime tek basamaklıdır. Çok basamaklı bir tepkime için aynı işlem yapılamaz.
:::

:::ornek Örnek 6 — Saf katı içeren tepkime
Tek basamakta gerçekleştiği varsayılan Mg(k) + 2H⁺(suda) → Mg²⁺(suda) + H₂(g) tepkimesiyle ilgili

I. Hız ifadesi Hız = k[H⁺]² şeklindedir.
II. Mg parçasının kütlesi aynı boyutlu parçalar eklenerek 2 katına çıkarılırsa hız ifadesindeki terimler değişmez.
III. Çözeltiye eşit hacimde saf su eklenirse hız 1/4 katına iner.

yargılarından hangileri doğrudur?

A) Yalnız I
B) Yalnız III
C) I ve II
D) I ve III
E) I, II ve III
---
Mg katı olduğundan hız ifadesine girmez: Hız = k[H⁺]² (I doğru). Mg'nin derişimi tanımsız/sabit olduğu için hız ifadesindeki terimler değişmez (II doğru); katı miktarının hıza etkisi yalnızca temas yüzeyi üzerinden olur. Eşit hacim su eklenince [H⁺] yarıya iner ve hız (1/2)² = 1/4 katına düşer (III doğru). **Cevap E.**
:::

**Sınav ipucu:** Hız ifadesi sorulduğunda önce katı ve sıvıları eleyin, sonra tepkimenin tek basamaklı olup olmadığına bakın. Soru "tek basamaklı" demiyorsa ve mekanizma ya da deney verisi varsa katsayılara güvenmeyin.

## 5. Deney Verilerinden Hız İfadesi Bulma

AYT'nin en sevdiği hız soru tipi **başlangıç hızları yöntemi**dir. Aynı sıcaklıkta birkaç deney yapılır; her seferinde bir türün derişimi değiştirilirken diğerleri sabit tutulur.

Yöntem adım adım:

1. Yalnız bir türün derişiminin değiştiği iki deney seçin.
2. Derişim kaç katına çıkmış (n), hız kaç katına çıkmış (m), bulun.
3. nˣ = m eşitliğinden kısmi dereceyi çözün.
4. Diğer türler için tekrarlayın, hız ifadesini yazın.
5. Gerekirse bir deneydeki değerleri yerine koyup k'yi hesaplayın.

İki türün derişimi birlikte değişmişse, bilinen bir kısmi derecenin etkisini ayırıp kalanı diğer türe yükleyin.

:::ornek Örnek 7 — İki türün birlikte değiştiği tablo
A(g) + B(g) → C(g) tepkimesi için sabit sıcaklıkta şu veriler elde ediliyor:

| Deney | [A] (M) | [B] (M) | Hız (M/s) |
|---|---|---|---|
| 1 | 0,1 | 0,1 | 3·10⁻³ |
| 2 | 0,3 | 0,1 | 2,7·10⁻² |
| 3 | 0,2 | 0,2 | 2,4·10⁻² |

Buna göre hız ifadesi ve k değeri aşağıdakilerin hangisinde doğru verilmiştir?

A) Hız = k[A]²[B], k = 3
B) Hız = k[A]²[B], k = 0,3
C) Hız = k[A][B], k = 0,3
D) Hız = k[A]², k = 0,3
E) Hız = k[A][B]², k = 3
---
Deney 1 → 2: [A] 3 kat, [B] sabit, hız 9 kat → A'ya göre 2. derece.
Deney 1 → 3: [A] 2 kat, [B] 2 kat, hız 8 kat. A'nın etkisi 2² = 4; kalan 8/4 = 2 kat B'den gelir → B'ye göre 1. derece.
Hız = k[A]²[B]; deney 1'den k = 3·10⁻³ / (0,01 × 0,1) = 3 L²·mol⁻²·s⁻¹. **Cevap A.**
:::

:::ornek Örnek 8 — Süre verilen tablo
P + Q → R tepkimesinde belirli bir miktar R oluşması için geçen süreler aynı sıcaklıkta ölçülüyor:

| Deney | [P] (M) | [Q] (M) | Süre (s) |
|---|---|---|---|
| 1 | 0,2 | 0,2 | 60 |
| 2 | 0,4 | 0,2 | 30 |
| 3 | 0,4 | 0,6 | 30 |

Buna göre tepkimenin hız ifadesi hangisidir?

A) Hız = k[P]
B) Hız = k[P][Q]
C) Hız = k[P]²
D) Hız = k[Q]
E) Hız = k[P][Q]²
---
Süre hızla ters orantılıdır. Deney 1 → 2: [P] 2 kat, süre yarıya inmiş, hız 2 kat → P'ye göre 1. derece. Deney 2 → 3: [Q] 3 kat, süre değişmemiş, hız değişmemiş → Q'ya göre 0. derece. Hız = k[P]. **Cevap A.**

Q'nun derecesinin sıfır olması, Q'nun yavaş basamakta yer almadığını; tepkimenin çok basamaklı olduğunu gösterir.
:::

:::dikkat Sık yapılan hata: süreyi hız gibi okumak
Tabloda "hız" yerine "süre" verildiğinde süre arttıkça hız azalır. Süre yarıya inmişse hız 2 katına çıkmıştır. Süreyi hız gibi okuyan öğrenci derecenin işaretini ters bulur ya da "negatif derece" gibi anlamsız sonuçlara ulaşır. Ayrıca tablodaki birimlere bakın: hız 10'un kuvvetleriyle verildiğinde katları hesaplarken üsleri dikkatle sadeleştirin.
:::

**Sınav ipucu:** Tablo sorularında hesap yapmadan önce tablonun yanına "× kaç" oklarını yazın. Çoğu soruda k'yi hesaplamaya bile gerek kalmaz; hız ifadesi seçeneklerden biri olarak bulunur, k ise tek bir deneyden çıkar.

## 6. Tepkime Mekanizması

### Basamaklar ve hız belirleyen basamak

Pek çok tepkime tek bir çarpışmayla değil, ardışık basamaklarla gerçekleşir. Bu basamakların bütününe **tepkime mekanizması** denir. Mekanizmanın en yavaş basamağı, yani aktifleşme enerjisi en büyük basamağı, tüm tepkimenin hızını belirler; buna **hız belirleyen basamak** denir. Bir fabrikada üretim hızını en yavaş makinenin belirlemesi gibi düşünülebilir.

Kurallar:
- Hız ifadesi yavaş basamağın girenlerinden, o basamağın katsayıları üs olarak yazılır.
- Basamaklar toplandığında net tepkime elde edilmelidir.
- **Ara ürün:** bir basamakta oluşur, sonraki bir basamakta harcanır; net tepkimede görünmez.
- **Katalizör:** bir basamakta harcanır, sonraki bir basamakta geri oluşur; net tepkimede görünmez ama hız ifadesinde yer alabilir.

### Çok basamaklı potansiyel enerji diyagramı

Diyagramda her basamak bir tepe olarak görünür; tepe sayısı basamak sayısıdır, tepeler arasındaki çukurlar ara ürünleri gösterir. Hız belirleyen basamak **en yüksek tepeye sahip basamak değil, kendi başlangıç düzeyinden tepesine kadar olan farkı (Ea'sı) en büyük basamaktır.**

:::ornek Örnek 9 — Mekanizmadan net tepkime ve hız
Bir tepkimenin mekanizması şöyledir:

1. NO + Br₂ → NOBr₂ (yavaş)
2. NOBr₂ + NO → 2NOBr (hızlı)

Bu tepkimeyle ilgili aşağıdakilerden hangisi yanlıştır?

A) Net tepkime 2NO + Br₂ → 2NOBr şeklindedir.
B) NOBr₂ ara üründür.
C) Hız ifadesi Hız = k[NO][Br₂] şeklindedir.
D) Tepkimenin toplam derecesi 3'tür.
E) NO derişimi 2 katına çıkarılırsa hız 2 katına çıkar.
---
Basamaklar toplanınca NOBr₂ sadeleşir: 2NO + Br₂ → 2NOBr (A doğru). NOBr₂ oluşup harcanan ara üründür (B doğru). Yavaş basamaktan Hız = k[NO][Br₂] (C doğru); toplam derece 2'dir, 3 değil (D yanlış). NO'ya göre 1. derece olduğundan [NO] 2 kat → hız 2 kat (E doğru). **Cevap D.**
:::

:::ornek Örnek 10 — Katalizörlü mekanizma
Ozonun bir türün yardımıyla parçalanması için önerilen mekanizma:

1. O₃ + Z → ZO + O₂ (yavaş)
2. ZO + O → Z + O₂ (hızlı)

Buna göre

I. Z katalizördür.
II. ZO ara üründür.
III. Net tepkime O₃ + O → 2O₂ şeklindedir.

yargılarından hangileri doğrudur?

A) Yalnız I
B) Yalnız II
C) I ve III
D) II ve III
E) I, II ve III
---
Z birinci basamakta harcanıp ikincide geri oluşuyor: katalizör (I). ZO birincide oluşup ikincide harcanıyor: ara ürün (II). Toplam: O₃ + Z + ZO + O → ZO + O₂ + Z + O₂, sadeleşince O₃ + O → 2O₂ (III). **Cevap E.**

Hız ifadesi Hız = k[O₃][Z] olur; katalizör hız ifadesinde yer alabilir, bu yüzden katalizör derişimi artınca hız artar.
:::

:::dikkat Sık yapılan hata: katalizör ile ara ürünü karıştırmak
İkisi de net tepkimede görünmez; fark sıradadır. Önce **harcanıp** sonra geri oluşan katalizördür; önce **oluşup** sonra harcanan ara üründür. Ayrıca "katalizör tepkimeye girmez" cümlesi yanlıştır: katalizör tepkimeye girer, mekanizmanın bir basamağında harcanır, ancak sonunda geri kazanılır.
:::

**Sınav ipucu:** Mekanizma sorusunda önce basamakları toplayıp sadeleştirin; her türün yanına "oluştu/harcandı" işareti koyun. Sonra yavaş basamağı bulup hız ifadesini yazın. Deneysel hız ifadesi verildiyse, seçeneklerde yavaş basamağı bu ifadeyi üretmeyen mekanizmaları eleyin.

## 7. Hıza Etki Eden Faktörler

### Madde cinsi

Aynı koşullarda farklı tepkimelerin hızları çok farklı olabilir. Genel eğilim:

- Zıt yüklü iyonlar arasındaki tepkimeler (Ag⁺ + Cl⁻ → AgCl, H⁺ + OH⁻ → H₂O) oda sıcaklığında çok hızlıdır; bağ kırılması gerekmez.
- Kırılacak bağ sayısı ve sağlamlığı arttıkça tepkime yavaşlar (yanma, N₂'nin tepkimeleri).
- Fiziksel hâl de etkilidir: aynı tür için genellikle gaz ve çözelti fazındaki tepkimeler katılarınkinden hızlıdır.

### Derişim

Derişim artınca birim hacimdeki tanecik sayısı ve buna bağlı olarak çarpışma sayısı artar; hız artar. Artışın ne kadar olacağını hız ifadesindeki üs belirler; sıfırıncı derecedeki bir türün derişimi hızı etkilemez. Derişim ile mol sayısını karıştırmayın: aynı mol sayısı daha küçük hacimde daha derişik çözelti verir ve tepkimeyi hızlandırır, ama ürün miktarını değiştirmez.

### Basınç ve hacim (gazlar)

Sabit sıcaklıkta kap hacmi küçültülürse gazların kısmi basınçları ve derişimleri artar, hız artar. Ancak sabit hacimde tepkimeye katılmayan bir gaz (He, Ar) eklenirse toplam basınç artsa da tepkimeye girenlerin derişimleri değişmez; hız da değişmez. Sıvı ve katıların hızına basıncın etkisi ihmal edilir.

### Temas yüzeyi

Katı ile sıvı ya da gaz arasındaki (heterojen) tepkimelerde tepkime yalnız yüzeyde olur. Katıyı toz hâline getirmek yüzey alanını büyütür, birim zamandaki çarpışmayı ve hızı artırır. Toz kömürün maden ocaklarında patlamaya yol açması, toz şekerin küp şekerden hızlı çözünmesi bu ilkeyle açıklanır. Temas yüzeyi oluşacak ürünün toplam miktarını değiştirmez; yalnızca ürüne ulaşma süresini kısaltır.

:::ornek Örnek 11 — Grafik yorumu (temas yüzeyi ve derişim)
Aynı sıcaklıkta üç deney yapılıyor. Her deneyde 1 g CaCO₃ ve aşırı miktarda HCl kullanılıyor:
- Deney K: 1 g tek parça CaCO₃, 1 M HCl
- Deney L: 1 g toz CaCO₃, 1 M HCl
- Deney M: 1 g tek parça CaCO₃, 2 M HCl

Açığa çıkan CO₂ hacminin zamana karşı grafikleri için aşağıdakilerden hangisi doğrudur?

A) Üç eğri aynı eğimle başlar ve aynı değerde yataylaşır.
B) L ve M eğrileri K'dan daha dik başlar; üç eğri aynı değerde yataylaşır.
C) L eğrisi en yüksek değerde yataylaşır.
D) M eğrisi K'dan daha yüksek değerde yataylaşır.
E) K eğrisi en dik başlar; yataylaşma değerleri farklıdır.
---
L'de temas yüzeyi, M'de H⁺ derişimi büyük olduğu için ikisi de K'dan hızlı başlar. HCl aşırı olduğundan CO₂ miktarını CaCO₃ belirler; üç deneyde de 1 g CaCO₃ olduğu için toplam CO₂ eşittir ve eğriler aynı değerde yataylaşır. **Cevap B.**
:::

### Sıcaklık

Sıcaklık artışı hem ekzotermik hem endotermik bütün tepkimelerin hızını artırır. Bunun iki nedeni vardır: tanecikler daha hızlı hareket ettiği için çarpışma sayısı artar ve, daha önemlisi, aktifleşme enerjisini aşan taneciklerin oranı büyür. Sıcaklık **Ea'yı değiştirmez, k'yi büyütür.**

**Maxwell–Boltzmann dağılımı:** Bir gaz örneğindeki taneciklerin kinetik enerjilerine göre dağılımını gösterir. Eğrinin altındaki toplam alan tanecik sayısına eşittir. Sıcaklık artınca:
- Eğri sağa (yüksek enerjiye) kayar ve yayılır; tepe noktası alçalır.
- Toplam alan değişmez (tanecik sayısı aynı).
- Eşik enerjisi (Ea) çizgisinin sağında kalan alan büyür.

Bazı sorularda "sıcaklık her 10 °C artışta hız 2 katına çıkıyor" gibi bir varsayım verilir. Bu, sorunun verdiği bir kabuldür; evrensel bir yasa değildir. Böyle bir kabulde ΔT/10 adım sayısı bulunur ve hız 2^(adım) katına çıkar; süre ise aynı oranda kısalır.

:::ornek Örnek 12 — Sıcaklık kabulüyle hesap
Bir tepkimenin hızının her 10 °C'lik artışta 3 katına çıktığı varsayılıyor. 25 °C'de 270 saniyede tamamlanan tepkime aynı koşullarda 55 °C'de kaç saniyede tamamlanır?

A) 10
B) 30
C) 45
D) 90
E) 135
---
25 °C'den 55 °C'ye 30 °C artış, yani üç adım vardır; hız 3³ = 27 katına çıkar. Süre hızla ters orantılı olduğundan 270/27 = 10 s. **Cevap A.**

90 s seçeneği hızın yalnız 3 kat arttığını sanmaktan, 30 s ise 3² ile hesaplamaktan gelir.
:::

### Katalizör ve inhibitör

**Katalizör**, tepkimeye daha düşük aktifleşme enerjili alternatif bir mekanizma sunarak hızı artıran ve tepkime sonunda kimyasal olarak değişmeden çıkan maddedir. Özellikleri:

- İleri ve geri tepkimelerin Ea'sını **aynı miktarda** düşürür; iki yönü de aynı oranda hızlandırır.
- ΔH'yi, ürün miktarını (verimi) ve denge sabitini değiştirmez.
- k'yi büyütür; Maxwell–Boltzmann eğrisini değiştirmez, yalnızca eşik çizgisini sola kaydırır.
- Belirli tepkimelere özgüdür; her tepkimeyi hızlandıran evrensel katalizör yoktur.
- **Homojen kataliz:** katalizör girenlerle aynı fazdadır (sulu çözeltide I⁻ ile H₂O₂'nin bozunması).
- **Heterojen kataliz:** katalizör farklı fazdadır; çoğunlukla katı yüzeyinde gaz ya da sıvı tepkimesi (amonyak sentezinde demir, otomobil katalitik konvertörlerinde Pt, Pd, Rh).
- Canlılardaki biyolojik katalizörlere **enzim** denir.

**İnhibitör (negatif katalizör)** ise tepkimeyi yavaşlatan maddedir; gıda koruyucuları ve korozyon önleyiciler örnek verilebilir.

:::ornek Örnek 13 — Katalizörlü diyagram
Katalizörsüz bir tepkimenin ileri aktifleşme enerjisi 150 kJ, ΔH değeri +40 kJ'dir. Katalizör kullanıldığında geri aktifleşme enerjisi 70 kJ oluyor. Buna göre katalizörlü ileri aktifleşme enerjisi kaç kJ'dir?

A) 30
B) 70
C) 110
D) 120
E) 150
---
ΔH katalizörle değişmez: katalizörlü Ea(ileri) − katalizörlü Ea(geri) = +40, yani Ea(ileri) = 70 + 40 = 110 kJ. **Cevap C.**

Denetim: katalizörsüz Ea(geri) = 150 − 40 = 110 kJ idi; katalizör geri Ea'yı 40 kJ düşürmüş (110 → 70), ileri Ea'yı da aynı miktarda (150 → 110) düşürmüştür.
:::

:::dikkat Sık yapılan hata: "katalizör dengeyi ürünlere kaydırır" ya da "ΔH'yi düşürür"
Katalizör yalnızca yolu kısaltır; başlangıç ve bitiş noktaları (girenlerin ve ürünlerin enerjileri) aynı kalır. Bu nedenle ΔH ve elde edilecek ürünün en çok miktarı değişmez. Katalizörlü diyagramda tepe alçalır, iki uç sabit kalır. Grafikte katalizörlü eğrinin ürün düzeyinin farklı çizildiği seçenekler doğrudan elenir.
:::

**Sınav ipucu:** "Hangisi hızı artırır ama k'yi değiştirmez?" sorusunun cevabı derişim, hacim küçültme ya da temas yüzeyidir; "k'yi değiştiren" etkenler yalnızca sıcaklık, katalizör ve maddenin cinsidir.

## 8. Özet Tablo

| Etken | Hız | k | Ea | ΔH |
|---|---|---|---|---|
| Derişim artışı | Artar | Değişmez | Değişmez | Değişmez |
| Hacim küçültme (gaz) | Artar | Değişmez | Değişmez | Değişmez |
| Sabit hacimde soy gaz | Değişmez | Değişmez | Değişmez | Değişmez |
| Temas yüzeyi artışı | Artar | Değişmez | Değişmez | Değişmez |
| Sıcaklık artışı | Artar | Artar | Değişmez | Değişmez |
| Katalizör | Artar | Artar | Azalır | Değişmez |
| İnhibitör | Azalır | Azalır | Artar ya da yol kapanır | Değişmez |

| Kavram | Hatırlatma |
|---|---|
| Ea(ileri) | Tepe − girenler |
| Ea(geri) | Tepe − ürünler |
| ΔH | Ea(ileri) − Ea(geri) |
| Hız belirleyen basamak | En büyük Ea'lı (yavaş) basamak |
| Ara ürün | Önce oluşur, sonra harcanır |
| Katalizör | Önce harcanır, sonra oluşur |

:::akilda Akılda kalsın
Tepkime hızı, etkin çarpışmaların sıklığıdır. Derişim, hacim ve temas yüzeyi çarpışma **sayısını**; sıcaklık ve katalizör eşiği aşan çarpışma **oranını** artırır. Hız ifadesi tek basamaklıda katsayılardan, çok basamaklıda yavaş basamaktan ya da deneyden yazılır; katı ve saf sıvı girmez. Diyagramda üç sayı yeter: giren, tepe, ürün. Katalizör tepeyi alçaltır, uçlara dokunmaz.
:::

**Sınav ipucu:** Bu tabloyu son tekrarınızda satır satır kapatıp kendinize sorun; özellikle "k" ve "ΔH" sütunları öncüllü sorularda en çok yanlış işaretlenen sütunlardır.

## 9. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### En sık karşılaşılan soru tipleri

1. **Katsayı oranıyla hız:** Bir türün hızı verilir, başka bir türünki istenir. Önce derişime çevirin, sonra katsayı oranını kullanın.
2. **Hız ölçme yöntemi:** "Hangisiyle izlenemez?" Gaz mol sayısı, renk ve açık/kapalı kap koşulunu kontrol edin.
3. **Deney tablosu:** Derece ve k bulma; süre verilmişse önce hıza çevirin.
4. **Mekanizma:** Net tepkime, ara ürün, katalizör, hız ifadesi ve derece; deneysel ifadeyle uyumlu mekanizmayı seçme.
5. **Potansiyel enerji diyagramı:** Ea(ileri), Ea(geri), ΔH; çok basamaklı diyagramda yavaş basamak; katalizörlü/katalizörsüz karşılaştırma.
6. **Derişim/hacim değişimi:** Hız kaç katına çıkar? Mol ve hacim birlikte değişiyorsa her derişimi ayrı hesaplayın.
7. **Grafik yorumu:** Derişim–zaman, ürün miktarı–zaman, kütle–zaman ve Maxwell–Boltzmann grafikleri.
8. **Kavram yanılgısı öncülleri:** "Sıcaklık Ea'yı düşürür", "katalizör ΔH'yi değiştirir", "her çarpışma etkindir" gibi yanlış ifadeler.

### Zaman kazandıran stratejiler

- **Oran yöntemi:** k'yi hesaplamadan, iki durumun hız oranını derişim oranlarının kuvvetleriyle bulun.
- **Birim denetimi:** k'nin biriminden toplam dereceyi geri okuyabilirsiniz; seçeneklerdeki birim tutarsızlığı hızlı eleme sağlar.
- **Sadeleştirme listesi:** Mekanizma sorularında türleri "sol/sağ" olarak iki sütuna yazıp sadeleştirin; ara ürün ve katalizör kendiliğinden ortaya çıkar.
- **Diyagram denetimi:** ΔH = Ea(ileri) − Ea(geri) eşitliğini her diyagram sorusunda son satırda doğrulayın.

### Çalışma önerisi

- Önce hız ifadesi yazma ve tablo yorumu sorularını otomatikleştirin; bu iki beceri konunun yarısından fazlasını taşır.
- Maxwell–Boltzmann grafiğini kendiniz çizin: bir kez sıcaklıkla, bir kez katalizörle değiştirin.
- Bu konudan sonra Kimyasal Denge'ye geçin: denge, ileri ve geri tepkime hızlarının eşitlendiği durumdur ve katalizörün dengeye etkisi orada yeniden sorulur.

**Sınav ipucu:** AYT'de hız soruları genellikle bir ya da iki işlem gerektirir; tabloda dört beş satır hesap yapıyorsanız oran yöntemini kaçırıyorsunuzdur. Sorunun "tek basamaklı" ifadesini ve "kesinlikle" sözcüğünü mutlaka işaretleyin.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Ortaöğretim Kimya Dersi Öğretim Programı'nın 11. sınıf "kimyasal tepkimelerde hız" bölümündeki tepkime hızı, çarpışma teorisi, aktifleşme enerjisi, hız ifadesi ve mekanizma ile hıza etki eden faktörler başlıkları ve ÖSYM'nin YKS AYT Kimya kapsamı (ortaöğretim kimya programına dayalı) esas alınarak, yerleşik fizikokimya bilgisi doğrultusunda özgün olarak hazırlanmıştır. 2024'ten itibaren 11. sınıfta Türkiye Yüzyılı Maarif Modeli programı uygulandığından ünite adları ve sıralaması kaynaklara göre farklılık gösterebilir; güncel ÖSYM kılavuzu ve MEB programı takip edilmelidir. Mekanizma örnekleri öğretim amaçlı sadeleştirilmiştir. Örnek soruların tamamı özgündür.
:::
