:::bilgi Bu konuda neler öğreneceksiniz?
- Periyot, frekans, açısal hız ve çizgisel hız arasındaki ilişkiler
- Merkezcil ivme ve merkezcil kuvvetin kaynağı; merkezkaç kavram yanılgısı
- Yatay virajlar, eğimli yollar, döner tabla, konik sarkaç ve dönen silindir
- Düşey düzlemde çembersel hareket: ip, ray, tümsek ve çukur
- Dönerek öteleme (yuvarlanma), eylemsizlik momenti ve dönme kinetik enerjisi
- Açısal momentum, tork ile ilişkisi ve açısal momentumun korunumu
:::

Bir otomobilin virajı alması, uydunun Dünya çevresinde dolanması, çamaşır makinesinin suyu sıkması ya da buz patencisinin kollarını kapatınca hızlanması aynı fiziğin farklı yüzleridir. 12. sınıf programının ilk ünitesi olan çembersel hareket, AYT Fizikte genellikle bir ya da iki soruyla temsil edilir. Sorular üç ana eksende toplanır: merkezcil kuvveti hangi kuvvetin sağladığını belirleme (viraj, ip, normal kuvvet), düşey düzlemde en üst ve en alt nokta analizi, açısal momentumun korunumu. Bu bölümde her başlık, kavram yanılgılarıyla birlikte ve çözümlü örneklerle ele alınmaktadır.

## 1. Çembersel Hareketin Temel Büyüklükleri

### Periyot ve frekans

Çembersel yörüngede dolanan bir cismin bir tam turu tamamlama süresine **periyot** (T, birimi s), birim zamandaki tur sayısına **frekans** (f, birimi s⁻¹ ya da Hz) denir:

f = 1/T.

Dakikadaki devir sayısı (devir/dakika) verildiğinde önce 60'a bölünerek frekansa geçilir.

### Çizgisel hız ve açısal hız

Cisim bir periyotta çemberin çevresi kadar yol alır. Hızın büyüklüğü (sürat)

v = 2πr/T = 2πr·f

olur. Çizgisel hız vektörü her an çembere teğettir. **Açısal hız** ise birim zamanda taranan açıdır (radyan cinsinden):

ω = 2π/T = 2πf, v = ω·r.

Açısal yer değiştirme θ = ω·t'dir; bir tur 2π radyandır.

### Katı cisimde ortak büyüklükler

Bir diskin, tekerleğin ya da dönen bir çubuğun tüm noktaları aynı sürede bir tur atar. Bu nedenle **periyot, frekans ve açısal hız bütün noktalar için ortaktır**; çizgisel hız ve merkezcil ivme ise merkezden uzaklıkla doğru orantılıdır.

| Büyüklük | Formül | Katı diskte merkezden uzaklıkla |
|---|---|---|
| Periyot T | 1/f | Değişmez |
| Açısal hız ω | 2π/T | Değişmez |
| Çizgisel hız v | ω·r | Doğru orantılı artar |
| Merkezcil ivme a | ω²·r | Doğru orantılı artar |

:::ornek Örnek 1 — Devir sayısından çizgisel hıza
Yarıçapı 0,25 m olan bir zımpara diski dakikada 120 devir yapmaktadır. Diskin kenarındaki bir noktanın çizgisel hızı kaç m/s'dir? (π = 3)

A) 1,5
B) 6
C) 12
D) 3
E) 180
---
f = 120/60 = 2 Hz. v = 2πr·f = 2 · 3 · 0,25 · 2 = 3 m/s. Bu arada açısal hız ω = 2πf = 12 rad/s ve periyot T = 0,5 s'dir.

C seçeneği açısal hızı çizgisel hız sanmaktan doğar; ikisi arasında yarıçap çarpanı vardır. E seçeneği dakikayı saniyeye çevirmemektir. **Doğru cevap: D.**
:::

:::ornek Örnek 2 — Aynı disk üzerindeki iki nokta
Sabit hızla dönen bir plağın merkezden r uzaklığındaki K noktası ile 3r uzaklığındaki L noktası için;

I. L'nin açısal hızı K'ninkinin 3 katıdır.
II. L'nin çizgisel hızı K'ninkinin 3 katıdır.
III. L'nin merkezcil ivmesi K'ninkinin 9 katıdır.

yargılarından hangileri doğrudur?

A) Yalnız I
B) Yalnız II
C) I ve II
D) II ve III
E) I, II ve III
---
Katı plakta ω ortaktır; I yanlıştır. v = ωr ile L'nin hızı 3 katıdır; II doğrudur. a = ω²r ile ivme de yalnız 3 katıdır; 9 kat değildir. III yanlıştır.

III'ü doğru sayan öğrenci a = v²/r bağıntısında yalnız payı değiştirip paydadaki yarıçapı unutmuştur: (3v)²/(3r) = 3v²/r. **Doğru cevap: B.**
:::

**Sınav ipucu:** "Aynı disk", "aynı mil", "dişli", "kayış" kelimeleri önce hangi büyüklüğün ortak olduğunu sorar. Aynı disk ve mil: ω ortak. Kayış ve birbirine geçmiş dişli: çevre hızı (v) ortak.

## 2. Merkezcil İvme ve Merkezcil Kuvvet

### Neden ivme vardır?

Düzgün çembersel harekette sürat sabittir, fakat hız bir vektördür ve yönü sürekli değişir. Hız vektöründeki bu değişim, büyüklüğü

a = v²/r = ω²·r

olan ve her an çemberin **merkezine** yönelen bir ivme doğurur. Bu nedenle düzgün çembersel hareket ivmeli bir harekettir ve cisim **dengede değildir**.

### Merkezcil kuvvet

Newton'un ikinci yasasına göre bu ivmeyi bir net kuvvet sağlamalıdır:

F_m = m·v²/r = m·ω²·r.

Merkezcil kuvvet, kütle çekim, sürtünme ya da normal kuvvet gibi **ayrı bir kuvvet türü değildir**; cisme etki eden gerçek kuvvetlerin merkez doğrultusundaki bileşkesine verilen addır. Çözümde "merkezcil kuvveti hangi kuvvet sağlıyor?" sorusu sorulur:

| Durum | Merkezcil kuvveti sağlayan |
|---|---|
| İpe bağlı cisim (yatay düzlem) | İp gerilmesi |
| Düz virajda araç | Statik sürtünme |
| Sürtünmesiz eğimli viraj | Normal kuvvetin yatay bileşeni |
| Uydu, gezegen | Kütle çekim kuvveti |
| Dönen silindirdeki yolcu | Duvarın normal kuvveti |
| Atomda elektron (klasik model) | Elektriksel çekim |

Merkezcil kuvvet her an hıza dik olduğundan **iş yapmaz**; cismin kinetik enerjisi değişmez.

:::ornek Örnek 3 — Periyottan kuvvete
Kütlesi 0,5 kg olan bir cisim, sürtünmesiz yatay düzlemde 0,4 m uzunluğundaki ipin ucunda periyodu 2 s olan düzgün çembersel hareket yapmaktadır. İpteki gerilme kaç N'dir? (π = 3)

A) 1,8
B) 0,9
C) 3,6
D) 0,6
E) 7,2
---
ω = 2π/T = 6/2 = 3 rad/s. F = m·ω²·r = 0,5 · 9 · 0,4 = 1,8 N.

D seçeneği açısal hızın karesini almamaktır. C seçeneği yarıçap yerine çapı (0,8 m) kullanmaktan doğar. **Doğru cevap: A.**
:::

:::dikkat Sık yapılan hata: merkezkaç kuvvetini serbest cisim diyagramına çizmek
Yerdeki gözlemciye göre çembersel hareket eden cisme dışa doğru bir kuvvet etki etmez. "Merkezcil ve merkezkaç kuvvetler dengelenir" düşüncesi yanlıştır; kuvvetler dengelenseydi cisim düz bir doğru boyunca giderdi. İp koptuğunda cisim yarıçap boyunca dışa değil, o anki hız doğrultusunda, çembere teğet olarak hareket eder. Serbest cisim diyagramına yalnız gerçek kuvvetleri (ağırlık, gerilme, normal, sürtünme) çizin.
:::

**Sınav ipucu:** Bir soru "merkezcil kuvvet" diye ayrı bir ok çizdirirse dikkatli olun; doğru diyagramda yalnız gerçek kuvvetler bulunur ve bunların merkeze doğru bileşkesi m·v²/r'ye eşitlenir.

## 3. Yatay Düzlemde Uygulamalar

### Düz viraj

Yatay ve düz bir virajda araç merkeze doğru yönelen **statik sürtünme** sayesinde döner. Kayma sınırında:

μ·m·g = m·v²/r → v_max = √(μ·g·r).

Kütle sadeleşir: dolu bir kamyon ile boş bir otomobil, lastikler aynıysa, aynı hız sınırına sahiptir. Islak ya da buzlu yolda μ küçüldüğünden güvenli hız azalır.

:::ornek Örnek 4 — Gereken en küçük sürtünme katsayısı
Bir otomobil yarıçapı 45 m olan yatay düz virajı 15 m/s hızla almaktadır. Kaymaması için lastikler ile yol arasındaki statik sürtünme katsayısı en az kaç olmalıdır? (g = 10 m/s²)

A) 0,3
B) 0,5
C) 0,33
D) 2
E) 0,25
---
μ ≥ v²/(g·r) = 225/(10 · 45) = 0,5.

C seçeneği hızın karesini almadan 15/45 oranını kullanmaktır. D seçeneği oranı ters kurar; sürtünme katsayısının 1'den büyük olması günlük yollarda beklenmez. **Doğru cevap: B.**
:::

### Eğimli (yatık) viraj

Yol yatayla θ açısı yapacak biçimde eğimli yapılırsa normal kuvvetin yatay bileşeni merkezcil kuvvete katkı sağlar. Sürtünme olmadığında:

N·cos θ = mg, N·sin θ = mv²/r → tan θ = v²/(r·g).

Bu hız yolun **tasarım hızıdır**. Daha hızlı giden araç dışa kaymaya eğilimlidir ve sürtünme yol boyunca aşağı (içe) yönelir; daha yavaş giden araç içe kaymaya eğilimlidir ve sürtünme yukarı yönelir.

:::ornek Örnek 5 — Tasarım hızına göre yarıçap
Yatayla 45° eğimli sürtünmesiz bir virajın tasarım hızı 20 m/s'dir. Virajın yarıçapı kaç m'dir? (g = 10 m/s²)

A) 20
B) 80
C) 40
D) 2
E) 400
---
tan 45° = 1 = v²/(r·g) → r = 400/10 = 40 m.

E seçeneği g'ye bölmeyi unutmaktır. A seçeneği hızın karesini almamaktan doğar. **Doğru cevap: C.**
:::

### Döner tabla

Dönen yatay bir tabla üzerindeki cisim için merkezcil kuvveti statik sürtünme sağlar: μ·g ≥ ω²·r. Açısal hız sabitken merkezden uzaktaki cisim önce kayar.

### Konik sarkaç

İpe bağlı cisim yatay bir çember çizerken ip düşeyle θ açısı yapar. İpin düşey bileşeni ağırlığı, yatay bileşeni merkezcil kuvveti karşılar:

T·cos θ = mg, T·sin θ = m·ω²·r, r = L·sin θ.

Buradan T = mg/cos θ, ω² = g/(L·cos θ) ve periyot T_p = 2π√(L·cos θ/g) bulunur. L·cos θ, asılma noktasının dönme düzlemine olan yüksekliğidir (h). Periyot kütleye bağlı değildir.

:::ornek Örnek 6 — Konik sarkacın açısal hızı
Uzunluğu 0,5 m olan bir ipin ucundaki cisim, ip düşeyle 37° açı yapacak biçimde yatay çembersel yörüngede dönmektedir. Cismin açısal hızı kaç rad/s'dir? (g = 10 m/s², cos 37° = 0,8)

A) 4
B) 2,5
C) 25
D) 5
E) √20
---
ω² = g/(L · cos θ) = 10/(0,5 · 0,8) = 10/0,4 = 25 → ω = 5 rad/s.

C seçeneği karekök almayı unutmaktır. E seçeneği cos θ çarpanını yok sayıp ω² = g/L kullanmaktan doğar. **Doğru cevap: D.**
:::

### Dönen silindir (rotor)

Lunaparklardaki dönen silindirde yolcu duvara yaslanır. Duvarın normal kuvveti merkezcil kuvveti (N = mω²r), statik sürtünme ağırlığı dengeler (μN ≥ mg). Kaymamak için μ ≥ g/(ω²·r) gerekir; şart kütleye bağlı değildir.

**Sınav ipucu:** Yatay düzlem sorularında kuvvetleri iki doğrultuya ayırın: düşeyde denge (ΣF_y = 0), yatayda merkezcil (ΣF_x = mv²/r). Açılı ip ve eğimli yolda bu iki denklem bölünerek tan θ = v²/(rg) elde edilir.

## 4. Düşey Düzlemde Çembersel Hareket

Düşey çemberde ağırlık yön değiştirmez, merkez ise cismin konumuna göre farklı yerde kalır. En alt ve en üst noktada kuvvetler tek doğrultudadır ve analiz kolaydır.

### İpe bağlı cisim

- **En alt nokta:** Gerilme yukarı (merkeze), ağırlık aşağı. T − mg = mv²/r → T = mg + mv²/r.
- **En üst nokta:** Gerilme ve ağırlık ikisi de aşağı (merkeze). T + mg = mv²/r → T = mv²/r − mg.
- **En üstten geçme şartı:** T ≥ 0 → v_üst ≥ √(g·r). Enerji korunumuyla en altta v_alt ≥ √(5g·r).
- Hava direnci yoksa en alt ve en üst gerilmeler arasındaki fark her zaman 6mg'dir.

### Ray üzerindeki araç (lunapark treni)

Ray içinde ters dönen vagon en üstte rayın normal kuvveti ve ağırlıkla merkeze çekilir: N + mg = mv²/r. Hız √(gr)'nin altına inerse vagon raydan ayrılır; bu yüzden gerçek raylarda emniyet tekerleği kullanılır.

:::ornek Örnek 7 — Lunapark treni
Kütlesi 200 kg olan bir vagon, yarıçapı 10 m olan düşey bir halkanın içinde en üst noktadan 15 m/s hızla geçiyor. Rayın vagona uyguladığı normal kuvvet kaç N'dir? (g = 10 m/s²)

A) 4500
B) 2000
C) 6500
D) 2500
E) 0
---
En üstte ağırlık ve normal kuvvet ikisi de merkeze yöneliktir: N + mg = mv²/r. N = 200 · 225/10 − 2000 = 4500 − 2000 = 2500 N.

A seçeneği ağırlığın katkısını unutmaktır. C seçeneği en alt nokta bağıntısını uygulamaktır. **Doğru cevap: D.**
:::

### Tümsek ve çukur

- **Tümsek tepesi** (merkez aşağıda): mg − N = mv²/r → N = m(g − v²/r). Hız √(gr)'ye ulaşınca N = 0 ve araç yoldan kesilir.
- **Çukurun dibi** (merkez yukarıda): N − mg = mv²/r → N = m(g + v²/r).

:::ornek Örnek 8 — Tümsekte yoldan kesilme
Eğrilik yarıçapı 22,5 m olan bir köprü tümseğinin tepesinden geçen otomobilin tekerleklerinin yoldan kesilmemesi için hızı en fazla kaç m/s olabilir? (g = 10 m/s²)

A) 225
B) 22,5
C) 15
D) 7,5
E) 30
---
Sınırda N = 0 ve mg = mv²/r → v = √(g·r) = √225 = 15 m/s.

A seçeneği hızın karesidir. E seçeneği sınır hızı iki katına çıkarmaktır; 15 m/s'de normal kuvvet zaten sıfıra iner, daha yüksek hızda araç yoldan kesilir. **Doğru cevap: C.**
:::

:::dikkat Sık yapılan hata: en üst noktada gerilmeyi yukarı çizmek
Düşey çemberin en üst noktasında ip cismi merkeze, yani aşağı doğru çeker. Gerilmeyi yukarı çizen öğrenci T = mg − mv²/r gibi işaretleri ters bir denklem kurar ve negatif gerilme bulur. Kural basittir: merkeze doğru olan kuvvetler artı, merkezden uzaklaşanlar eksi; toplamları mv²/r'dir.
:::

**Sınav ipucu:** Düşey çember sorularında iki araç birlikte kullanılır: noktadaki dinamik (ΣF_merkez = mv²/r) ve iki nokta arasındaki enerji korunumu. "En alt noktada en az hız" sorusu bu ikisinin birleşimidir ve √(5gr) sonucunu verir.

## 5. Dönerek Öteleme ve Eylemsizlik Momenti

### Yuvarlanma

Zeminde **kaymadan** yuvarlanan bir tekerlek bir turda çevresi kadar ilerler. Bu nedenle kütle merkezinin hızı ile açısal hız arasında

v = ω·r

bağıntısı vardır. Yuvarlanma, kütle merkezinin ötelenmesi ile merkez etrafında dönmenin birleşimidir. Sonuç olarak zemine değen nokta **anlık olarak durgundur**, merkez v, en üst nokta 2v hızla hareket eder.

### Eylemsizlik momenti

Eylemsizlik momenti (I), bir cismin dönme hareketindeki değişime gösterdiği dirençtir ve kütlenin dönme eksenine göre nasıl dağıldığına bağlıdır. Noktasal kütle için I = m·r²'dir. Simetri ekseni etrafında dönen yaygın cisimler için I = k·m·r² yazılır:

| Cisim | k | Yorum |
|---|---|---|
| İnce halka, ince silindir kabuk | 1 | Kütle eksenden en uzakta |
| Dolu disk, dolu silindir | 1/2 | Kütle eşit dağılmış |
| Dolu küre | 2/5 | Kütle merkeze daha yakın |

Aynı kütle ve yarıçapta kütlesi dışa yığılmış cisim daha büyük eylemsizlik momentine sahiptir ve döndürülmesi daha zordur.

### Kinetik enerji

Yuvarlanan cismin toplam kinetik enerjisi:

E_k = ½mv² + ½Iω² = ½mv²(1 + k).

Eğik düzlemden h yüksekliğinden durgun bırakılan cisim için mgh = ½mv²(1 + k), yani v² = 2gh/(1 + k). Kaymadan yuvarlanmada statik sürtünme iş yapmaz; mekanik enerji korunur. Sonuç kütle ve yarıçaptan bağımsızdır, yalnız k'ya bağlıdır.

:::ornek Örnek 9 — Kürenin kinetik enerjisi
Kütlesi 5 kg olan dolu bir küre yatay düzlemde 2 m/s hızla kaymadan yuvarlanmaktadır. Kürenin toplam kinetik enerjisi kaç J'dür? (Küre için I = (2/5)mr²)

A) 10
B) 14
C) 4
D) 20
E) 12
---
E_k = ½mv²(1 + k) = ½ · 5 · 4 · (1 + 0,4) = 10 · 1,4 = 14 J.

A seçeneği yalnız öteleme enerjisidir. C seçeneği yalnız dönme enerjisidir. D seçeneği halka için (k = 1) bulunacak değerdir. **Doğru cevap: B.**
:::

:::ornek Örnek 10 — Kayan blok ile yuvarlanan disk
Aynı yükseklikteki iki eğik düzlemden biri sürtünmesizdir ve üzerinde bir blok kayar; diğerinde dolu bir disk kaymadan yuvarlanır. İkisi de durgun hâlden bırakılıyor. Buna göre;

I. Düzlemin altında bloğun hızının karesi, diskin hızının karesinin 3/2 katıdır.
II. Disk, potansiyel enerjisinin 1/3'ünü dönme enerjisine dönüştürür.
III. Diskin alttaki hızı, kütlesi artırılırsa artar.

yargılarından hangileri doğrudur?

A) Yalnız I
B) I ve II
C) Yalnız III
D) II ve III
E) I, II ve III
---
Blok: v₁² = 2gh. Disk: v₂² = 2gh/1,5. Oran v₁²/v₂² = 1,5 = 3/2; I doğru. Diskte dönme enerjisinin toplam enerjiye oranı k/(1 + k) = (1/2)/(3/2) = 1/3; II doğru. Hız kütleden bağımsızdır; III yanlış.

E seçeneğini işaretleyen öğrenci ağır cismin daha hızlı ineceği yanılgısını taşır. **Doğru cevap: B.**
:::

**Sınav ipucu:** Yuvarlanma yarışlarında kütle ve yarıçap verilmiş olsa bile yalnız k'ya bakın: k küçükse cisim hızlıdır. Sıra her zaman kayan sürtünmesiz blok, küre, disk, halkadır.

## 6. Açısal Momentum ve Tork

### Tanım

Çizgisel momentumun (p = mv) dönme hareketindeki karşılığı **açısal momentumdur**:

- Noktasal cisim, çembersel yörünge: L = m·v·r.
- Katı cisim, sabit eksen: L = I·ω.

Birimi kg·m²/s'dir. Açısal momentum vektörel bir büyüklüktür; yönü sağ el kuralıyla bulunur: dört parmak dönme yönünde kıvrılınca başparmak L'nin yönünü gösterir. Yönü dönme düzlemine diktir.

### Tork ile ilişki

Newton'un ikinci yasası F = Δp/Δt biçiminde yazılabildiği gibi, dönme için

τ_net = ΔL/Δt

yazılır. Net tork açısal momentumu değiştirir; τ·Δt çarpımı **açısal itme** olarak adlandırılır. Açısal momentum–zaman grafiğinin eğimi net torku verir.

:::ornek Örnek 11 — Açısal momentumdaki değişimden tork
Eylemsizlik momenti 0,5 kg·m² olan durgun bir tekerlek, sabit bir torkla 4 saniyede 20 rad/s açısal hıza ulaşıyor. Tekerleğe uygulanan net tork kaç N·m'dir?

A) 2,5
B) 10
C) 5
D) 40
E) 1,25
---
ΔL = I · Δω = 0,5 · 20 = 10 kg·m²/s. τ = ΔL/Δt = 10/4 = 2,5 N·m.

B seçeneği açısal momentum değişiminin kendisidir; süreye bölmek gerekir. C seçeneği açısal hızı süreye bölmekten (açısal ivme) doğar; tork için eylemsizlik momentiyle çarpmak gerekir. **Doğru cevap: A.**
:::

**Sınav ipucu:** "Açısal momentum–zaman" grafiği verilirse eğim torktur; "tork–zaman" grafiği verilirse alan açısal momentum değişimidir. Bu ikilik, kuvvet–zaman grafiğinde alanın itme olmasıyla birebir aynıdır.

## 7. Açısal Momentumun Korunumu

Sisteme etki eden **net dış tork sıfırsa** açısal momentum korunur:

I₁·ω₁ = I₂·ω₂ (katı cisim) ya da m·v₁·r₁ = m·v₂·r₂ (noktasal cisim).

Günlük hayattan örnekler:

- Kollarını gövdesine çeken patenci ya da balerin hızlanır (I azalır, ω artar).
- Dalgıç havada vücudunu toplayarak takla sayısını artırır.
- Masadaki delikten ipi çekilen cisim yarıçap küçüldükçe hızlanır; ip merkezden geçtiği için tork yapmaz.
- Dönen bir tablaya düşen kil parçası eylemsizlik momentini artırır, tabla yavaşlar.
- Gezegenler Güneş'e yaklaştıkça hızlanır (Kepler'in ikinci yasası; kütle çekim konusunda ayrıntılı ele alınır).

### Enerji korunur mu?

Dönme kinetik enerjisi E = ½Iω² = L²/(2I) biçiminde yazılabilir. L sabitken I azalırsa enerji **artar**; bu artışı patencinin kaslarının yaptığı iş karşılar. I artarsa (kil düşmesi) enerji azalır, fark ısıya dönüşür. Dolayısıyla açısal momentumun korunması kinetik enerjinin korunması anlamına gelmez.

:::ornek Örnek 12 — Dambıllı öğrenci
Sürtünmesiz dönebilen bir taburede kollarında dambıllarla oturan öğrencinin eylemsizlik momenti 4 kg·m² ve açısal hızı 2 rad/s'dir. Öğrenci kollarını kapattığında eylemsizlik momenti 2,5 kg·m²'ye iniyor. Öğrencinin yeni açısal hızı ve dönme kinetik enerjisindeki değişim için hangisi doğrudur?

A) 3,2 rad/s; enerji 4,8 J artar
B) 1,25 rad/s; enerji azalır
C) 3,2 rad/s; enerji değişmez
D) 2 rad/s; enerji değişmez
E) 3,2 rad/s; enerji 4,8 J azalır
---
L korunur: 4 · 2 = 2,5 · ω₂ → ω₂ = 3,2 rad/s. İlk enerji ½ · 4 · 4 = 8 J, son enerji ½ · 2,5 · 10,24 = 12,8 J. Enerji 4,8 J artar.

C seçeneği, açısal momentum gibi enerjinin de korunduğunu sanmaktır. B seçeneği oranı ters kurar. **Doğru cevap: A.**
:::

:::ornek Örnek 13 — İpi kısaltılan cisim
Sürtünmesiz yatay masada, masanın ortasındaki delikten geçen ipe bağlı cisim 0,8 m yarıçaplı çemberde 3 m/s süratle dolanıyor. İp aşağıdan çekilerek yarıçap 0,4 m'ye indiriliyor. Cismin kinetik enerjisi kaç katına çıkar?

A) 2
B) 8
C) 1
D) 16
E) 4
---
İpin cisme uyguladığı kuvvet merkezden geçer, tork sıfırdır: m · 3 · 0,8 = m · v · 0,4 → v = 6 m/s. Kinetik enerji hızın karesiyle orantılıdır: (6/3)² = 4 kat.

A seçeneği hızdaki artışı enerjideki artış sanmaktır. C seçeneği enerjinin korunduğunu varsayar; oysa ipi çeken el iş yapmaktadır. **Doğru cevap: E.**
:::

:::ornek Örnek 14 — Döner tablaya düşen kil
Eylemsizlik momenti 2 kg·m² olan yatay bir döner tabla 6 rad/s açısal hızla dönerken, 1 kg kütleli bir kil parçası düşey olarak düşüp tablanın merkezinden 1 m uzaklığa yapışıyor. Tablanın yeni açısal hızı kaç rad/s'dir?

A) 6
B) 3
C) 4
D) 12
E) 2
---
Kilin düşey hareketi tablanın dönme eksenine göre açısal momentum taşımaz. Kil yapıştıktan sonra toplam eylemsizlik momenti 2 + 1 · 1² = 3 kg·m². 2 · 6 = 3 · ω → ω = 4 rad/s.

B seçeneği kilin eylemsizlik momentini 2 kg·m² almaktan doğar. A seçeneği açısal hızın değişmeyeceğini sanmaktır. **Doğru cevap: C.**
:::

:::dikkat Sık yapılan hata: korunum şartını kontrol etmemek
Açısal momentumun korunumu yalnız net dış tork sıfırken geçerlidir. Motorla döndürülen bir tabla, sürtünmeli bir yatak ya da dışarıdan teğet kuvvetle itilen bir tekerlek için I₁ω₁ = I₂ω₂ yazılamaz. Ayrıca korunum, aynı eksene göre hesaplanan açısal momentumlar için geçerlidir; eksen değiştirilmez.
:::

**Sınav ipucu:** Korunum sorularında önce "dış tork var mı?" diye sorun. İç kuvvetler (kas kuvveti, yapışma, ip çekme merkezden) açısal momentumu değiştirmez, ancak kinetik enerjiyi değiştirebilir. Enerji oranı sorulduğunda E = L²/(2I) kısa yoldur.

## 8. Özet Tablo

| Konu | Temel bağıntı |
|---|---|
| Periyot–frekans | f = 1/T |
| Hızlar | v = 2πr/T, ω = 2π/T, v = ωr |
| Merkezcil ivme | a = v²/r = ω²r |
| Merkezcil kuvvet | F = mv²/r |
| Düz viraj | v_max = √(μgr) |
| Eğimli viraj | tan θ = v²/(rg) |
| Konik sarkaç | T_ip = mg/cos θ, T_p = 2π√(L cos θ/g) |
| Düşey çember | v_üst ≥ √(gr), v_alt ≥ √(5gr) |
| Tümsek / çukur | N = m(g ∓ v²/r) |
| Yuvarlanma | v = ωr, E = ½mv²(1 + k) |
| Açısal momentum | L = mvr = Iω |
| Tork | τ = ΔL/Δt |
| Korunum | I₁ω₁ = I₂ω₂ |

**Sınav ipucu:** Tablodaki bağıntıların çoğu tek bir ilkeden türetilir: merkeze doğru net kuvvet = mv²/r. Kalanlar enerji korunumu ve açısal momentumun korunumudur; üç ilkeyi bilen öğrenci formül unutsa bile sonuca ulaşır.

:::akilda Akılda kalsın
- Düzgün çembersel hareket ivmelidir; sürat sabit, hız vektörü değişkendir.
- Merkezcil kuvvet ayrı bir kuvvet değildir; gerçek kuvvetlerin merkeze doğru bileşkesidir ve iş yapmaz.
- Viraj, döner tabla ve rotor sınırları kütleden bağımsızdır.
- Düşey çember: en üstte v ≥ √(gr), en altta v ≥ √(5gr); gerilme farkı 6mg.
- Yuvarlanmada k küçük olan hızlıdır: küre > disk > halka.
- Dış tork yoksa L korunur; dönme kinetik enerjisi değişebilir.
:::

## 9. Sınava Hazırlık: Soru Tipleri ve Stratejiler

Bu konudan AYT'de karşılaşılan başlıca soru tipleri şunlardır:

1. **Oran ve karşılaştırma soruları:** Aynı disk üzerindeki noktalar, farklı yarıçap ve hızlardaki cisimler. Strateji: ortak büyüklüğü belirleyip oranları tek tek kurmak.
2. **Merkezcil kuvvet kaynağı:** Viraj, ip, döner tabla, rotor. Strateji: serbest cisim diyagramı + düşeyde denge, yatayda mv²/r.
3. **Düşey çember:** En alt/en üst gerilme, kritik hız, tümsek ve çukurda görünür ağırlık. Strateji: merkeze doğru kuvvetleri artı alarak denklem kurmak; gerekirse enerji korunumu eklemek.
4. **Grafik yorumu:** F–v², a–r, ω–r, L–t grafikleri. Strateji: bağıntıyı y = eğim · x biçimine getirip eğimin fiziksel anlamını bulmak.
5. **Yuvarlanma:** Enerji paylaşımı, hız ve yükseklik hesabı, yarış sıralaması. Strateji: E = ½mv²(1 + k).
6. **Açısal momentum:** Patenci, ipi kısalan cisim, tablaya düşen kil; enerji değişimi. Strateji: önce dış tork kontrolü, sonra I₁ω₁ = I₂ω₂.
7. **Öncüllü kavram soruları:** Merkezkaç yanılgısı, iş yapmama, kütleden bağımsızlık, korunum şartları.

Hız kazandıran alışkanlıklar: π = 3 verildiyse 2π = 6 olarak kullanın; 37°–53° açılarında 3-4-5 üçgenini hatırlayın; sonuçların fiziksel anlamını kontrol edin (sürtünme katsayısı genelde 1'den küçük, gerilme negatif olamaz).

**Sınav ipucu:** Şıklarda aynı sayının hem karesi hem karekökü görünüyorsa (ör. 15 ve 225), soru büyük olasılıkla karekök alma dikkatinizi ölçmektedir; son adımı birim kontrolüyle doğrulayın.

:::dayanak Kaynak ve dayanak
MEB Ortaöğretim Fizik Dersi Öğretim Programı, 12. sınıf Çembersel Hareket ünitesi (düzgün çembersel hareket, dönerek öteleme hareketi, açısal momentum) ve ÖSYM YKS Alan Yeterlilik Testi (AYT) Fizik kapsamı. Konu başlıkları ikincil eğitim kaynaklarındaki güncel AYT Fizik konu listeleriyle karşılaştırılmıştır; resmî sitelere bu çalışma sırasında erişilemediğinden kazanım numarası verilmemiştir. Eylemsizlik momenti katsayıları (halka 1, disk 1/2, küre 2/5) standart mekanik bağıntılarıdır. Örnekler bu metin için özgün olarak yazılmıştır.
:::
