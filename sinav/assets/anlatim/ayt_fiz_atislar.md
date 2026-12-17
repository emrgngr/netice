:::bilgi Bu konuda neler öğreneceksiniz?
- Serbest düşme hareketinin denklemlerini ve ardışık saniye yollarının oranını
- Düşey yukarı ve aşağı atışta süre, yükseklik, hız hesaplarını; hareketin tepe noktasına göre simetrisini
- Hareketli araçlardan bırakılan cisimleri ve iki cismin havada karşılaşmasını bağıl hareketle çözmeyi
- Hava direncinin bağlı olduğu nicelikleri, limit hızı ve dirençli hareketin hız-zaman grafiğini
- Yatay atışta hareketlerin bağımsızlığını; menzil, çarpma hızı ve açı hesaplarını
- Eğik atışta bileşenler, uçuş süresi, tepe yüksekliği, menzil ve tamamlayıcı açılar ilişkisini; yüksek bir noktadan yapılan eğik atışı
:::

Atışlar, Newton'un ikinci yasasının en saf uygulamasıdır: hava direnci ihmal edildiğinde cisme yalnız ağırlık etki eder ve ivme her zaman g büyüklüğünde, aşağı yönlüdür. Serbest düşme, düşey atış, yatay atış ve eğik atış aslında aynı fiziğin farklı başlangıç koşullarıdır. AYT'de bu konu, bileşenlere ayırma, simetri ve bağıl hareket becerilerini birlikte sınar; hava direnci ve limit hız ise kavramsal yorum soruları için verimli bir alandır. Bu bölümde, aksi belirtilmedikçe g = 10 m/s² alınacak ve hava direnci ihmal edilecektir.

## 1. Serbest Düşme

Durgun hâlden bırakılan ve yalnız yer çekimi etkisinde hareket eden cismin hareketine **serbest düşme** denir. Bu hareket, ilk hızı sıfır ve ivmesi g olan sabit ivmeli bir harekettir:

- v = g·t
- h = ½·g·t²
- v² = 2·g·h

Hava direnci yokken düşme ivmesi **kütleden bağımsızdır**: tüy ile çekiç havası alınmış bir ortamda aynı anda yere düşer. Galileo'nun düşünce deneyleri ve Ay'da yapılan ünlü gösteri bu ilkeyi doğrular.

### Kullanışlı sonuçlar

| Süre (s) | Hız (m/s) | Toplam yol (m) | O saniyedeki yol (m) |
|---|---|---|---|
| 1 | 10 | 5 | 5 |
| 2 | 20 | 20 | 15 |
| 3 | 30 | 45 | 25 |
| 4 | 40 | 80 | 35 |
| 5 | 50 | 125 | 45 |

Ardışık saniyelerde alınan yollar 1 : 3 : 5 : 7 oranındadır; n. saniyede alınan yol 5(2n − 1) m'dir. Düşme süresi yüksekliğin kareköküyle orantılıdır: yükseklik dört katına çıkınca süre ve çarpma hızı iki katına çıkar.

:::ornek Örnek 1 — Son saniyelerde alınan yol
125 m yükseklikten serbest bırakılan bir cisim, yere çarpmadan önceki son 2 saniyede kaç metre yol alır?

A) 45
B) 60
C) 80
D) 90
E) 100
---
Düşme süresi: 125 = 5t² → t = 5 s. İlk 3 s'de alınan yol 5·9 = 45 m. Son 2 s'deki yol 125 − 45 = 80 m.

Tablodan kontrol: 4. ve 5. saniyelerin yolları 35 + 45 = 80 m. 45 m seçeneği ilk 3 saniyenin yoludur; soru son iki saniyeyi istemektedir. **Doğru cevap: C.**
:::

:::ornek Örnek 2 — Yükseklik ve süre oranları (öncüllü)
K cismi h, L cismi 4h yükseklikten serbest bırakılıyor. Buna göre

I. L'nin düşme süresi K'ninkinin 2 katıdır.
II. L'nin yere çarpma hızı K'ninkinin 4 katıdır.
III. L'nin kütlesi büyükse daha kısa sürede düşer.

yargılarından hangileri doğrudur?

A) Yalnız I
B) Yalnız II
C) I ve II
D) I ve III
E) II ve III
---
t = √(2h/g) olduğundan süre yüksekliğin kareköküyle orantılıdır: √4 = 2 kat, I doğrudur. v = √(2gh) de karekökle orantılıdır; çarpma hızı 2 katına çıkar, 4 katına değil; II yanlıştır. Hava direnci yokken düşme kütleden bağımsızdır, III yanlıştır. **Doğru cevap: A.**
:::

:::dikkat Sık yapılan hata: "Ağır cisim daha hızlı düşer"
Hava direnci ihmal edildiğinde bütün cisimler aynı g ivmesiyle düşer; kütle süreyi ve hızı etkilemez. Ağır cismin daha hızlı düştüğü gözlemi yalnız **hava direncinin önemli olduğu** durumlarda ve şekilleri aynı cisimler için geçerlidir; bunun nedeni limit hızın kütleyle artmasıdır (Bölüm 4).
:::

**Sınav ipucu:** Serbest düşme tablosundaki ilk beş satırı ezbere bilin; yükseklikler (5, 20, 45, 80, 125) ve saniye yolları (5, 15, 25, 35, 45) soruların çoğunu işlemsiz çözdürür.

## 2. Düşey Yukarı ve Aşağı Atış

### Düşey yukarı atış

v₀ hızıyla yukarı atılan cisim g ivmesiyle yavaşlar, tepe noktasında anlık olarak durur ve serbest düşmeye başlar. Yukarı yön pozitif alınırsa:

- v = v₀ − g·t
- h = v₀·t − ½·g·t²
- v² = v₀² − 2·g·h
- Tepeye çıkış süresi: t(çıkış) = v₀/g
- En büyük yükseklik: h(max) = v₀²/(2g)
- Atıldığı noktaya dönüş süresi: 2v₀/g

**Simetri:** Hava direnci yoksa hareket tepe noktasına göre simetriktir. Aynı yükseklikten çıkarken ve inerken cisim aynı süratle geçer; bir yüksekliğe çıkış ve o yükseklikten iniş süreleri eşittir. İki farklı anda aynı yükseklikte bulunuyorsa, bu anların ortası tepeye çıkış süresidir. Tepeden önceki son 1 s'de alınan yol her zaman 5 m'dir.

:::ornek Örnek 3 — Yol ve yer değiştirme ayrımı
Yerden 50 m/s hızla düşey yukarı atılan bir cismin atıldıktan sonraki ilk 7 saniyede aldığı toplam yol kaç metredir?

A) 105
B) 125
C) 145
D) 150
E) 175
---
Tepeye çıkış süresi 50/10 = 5 s, en büyük yükseklik 2500/20 = 125 m. Cisim 5–7 s arasında 2 s serbest düşer ve 20 m iner. Toplam yol 125 + 20 = 145 m.

Yer değiştirme ise 125 − 20 = 105 m'dir; konum denklemiyle de 50·7 − 5·49 = 350 − 245 = 105 m bulunur. Konum denklemini doğrudan kullanıp 105 m'yi "yol" sanmak tipik hatadır; cisim yön değiştirdiyse yol, parça parça hesaplanmalıdır. **Doğru cevap: C.**
:::

### Düşey aşağı atış

v₀ hızıyla aşağı atılan cisimde ilk hız ve ivme aynı yöndedir. Aşağı yön pozitif alınırsa h = v₀·t + ½·g·t² ve v = v₀ + g·t olur.

:::ornek Örnek 4 — Aynı anda yere çarpma
45 m yükseklikteki bir köprüden K taşı serbest bırakılıyor. 1 s sonra aynı noktadan L taşı düşey aşağı doğru atılıyor ve iki taş yere aynı anda çarpıyor. L taşının atılma hızı kaç m/s'dir?

A) 10
B) 12,5
C) 15
D) 20
E) 25
---
K'nin düşme süresi: 45 = 5t² → t = 3 s. L, 1 s geç atıldığı için 2 s içinde 45 m inmelidir: 45 = v₀·2 + 5·4 → 2v₀ = 25 → v₀ = 12,5 m/s.

10 m/s, K'nin 1. saniyenin sonundaki hızıdır; L'nin K'ye yetişmesi için bu hızdan daha büyük bir ilk hız gerekir. **Doğru cevap: B.**
:::

:::dikkat Sık yapılan hata: Tepe noktasında ivmeyi sıfır sanmak
Tepe noktasında hız sıfırdır, ivme değildir. İvme bütün hareket boyunca g'dir. Hız-zaman grafiği tek bir eğimli doğrudur ve tepe noktası bu doğrunun zaman eksenini kestiği andır; grafikte hiçbir kırılma yoktur.
:::

**Sınav ipucu:** Düşey atış sorularında konum denklemine geçmeden önce simetriyi deneyin: aynı yükseklik, aynı sürat, eşit süreler. İkinci dereceden denklem çözmek çoğu zaman gerekmez.

## 3. Hareketli Araçlardan Bırakılan Cisimler ve Havada Karşılaşma

Hareket eden bir araçtan (balon, asansör, uçak) bırakılan cisim, **bırakıldığı andaki aracın hızına** sahiptir; bu eylemsizliğin sonucudur. Yukarı giden balondan bırakılan torba hemen düşmez, önce bir süre yükselir. Sabit hızla giden bir asansörün içinde bırakılan cisim, asansöre göre serbest düşme yapar; çünkü asansörün ivmesi sıfırdır.

### Bağıl yaklaşım

Havada aynı anda hareket eden iki cismin ikisi de g ivmesine sahiptir. Bu nedenle **birbirlerine göre ivmeleri sıfırdır** ve birbirlerini sabit hızla görürler. Karşılaşma süresi:

t = (aradaki uzaklık) / (bağıl sürat)

Bu yöntem, ikinci dereceden denklemleri birinci dereceye indirir.

:::ornek Örnek 5 — Asansörde düşen cıvata
Yukarı doğru 5 m/s sabit hızla çıkan bir asansör kabininin tavanından bir cıvata kopuyor. Kabinin taban ile tavanı arasındaki uzaklık 3,2 m olduğuna göre cıvata kaç saniye sonra tabana çarpar?

A) 0,4
B) 0,6
C) 0,8
D) 1,0
E) 1,6
---
Asansör sabit hızla hareket ettiğinden ivmesizdir; içindeki gözlemciye göre cıvata durgun hâlden g ivmesiyle düşer. 3,2 = 5t² → t² = 0,64 → t = 0,8 s.

Yerdeki gözlemciye göre cıvata önce 5 m/s ile yükselir, taban da yükselir; sonuç aynıdır. Asansör ivmeli olsaydı (örneğin a yukarı), kabine göre etkin ivme g + a olurdu. **Doğru cevap: C.**
:::

:::ornek Örnek 6 — Havada karşılaşma
Aynı düşey doğru üzerinde 60 m yükseklikteki K cismi 10 m/s hızla aşağı atıldığı anda L cismi yerden 20 m/s hızla yukarı atılıyor. Cisimler yerden kaç metre yükseklikte karşılaşır?

A) 10
B) 15
C) 20
D) 30
E) 40
---
Bağıl ivme sıfır, bağıl sürat 10 + 20 = 30 m/s. Karşılaşma süresi 60/30 = 2 s. L'nin yüksekliği: 20·2 − 5·4 = 40 − 20 = 20 m. K ile kontrol: 60 − (10·2 + 5·4) = 60 − 40 = 20 m ✓.

40 m, L'nin yalnız sabit hız kısmını (20·2) hesaplamaktan doğar. Karşılaşma anında L tepe noktasındadır (hızı 20 − 20 = 0). **Doğru cevap: C.**
:::

**Sınav ipucu:** "Aynı anda atılan iki cisim" ifadesi gördüğünüzde bağıl hareketi düşünün: ivmeler sadeleşir, yalnızca ilk hızların farkı ve aradaki uzaklık kalır.

## 4. Hava Direnci ve Limit Hız

Gerçek ortamda havada hareket eden cisme, hareketine zıt yönde bir **hava direnci** kuvveti etki eder. Bu kuvvet yaklaşık olarak:

F = k·A·v²

bağıntısıyla ifade edilir. Burada k, ortamın yoğunluğuna ve cismin şekline bağlı bir katsayı; A, cismin hareket yönüne dik kesit alanı; v, cismin ortama göre süratidir. **Hava direnci kütleye bağlı değildir.** Aerodinamik (sivri, akış çizgili) şekiller k'yı küçültür; araçların ve uçakların burun yapıları bu yüzden sivridir.

### Limit hız

Durgun hâlden düşen bir cismin hızı arttıkça direnç de artar, ivme a = g − F/m azalır. Direnç ağırlığa eşitlendiğinde ivme sıfır olur ve cisim sabit hızla düşer. Bu hıza **limit hız** (son hız) denir:

k·A·v(L)² = m·g → v(L) = √(mg/(kA))

Limit hızda:

- Net kuvvet ve ivme sıfırdır; kinetik enerji sabittir.
- Potansiyel enerjideki azalma ısıya dönüşür; **mekanik enerji korunmaz**.
- Ağır cisim (aynı şekil ve boyutta) daha büyük limit hıza ulaşır.

Dirençli düşüşün hız-zaman grafiği, eğimi başlangıçta g olan ve giderek yatıklaşarak v(L) değerine yaklaşan bir eğridir. Paraşüt açıldığında A aniden büyür; direnç ağırlığı aşar, ivme yukarı yönlü olur ve paraşütçü yavaşlayarak daha küçük yeni bir limit hıza ulaşır.

:::ornek Örnek 7 — Yağmur damlalarının limit hızı
Küresel iki yağmur damlasından birinin yarıçapı diğerinin 2 katıdır. Hava direnci F = k·A·v² bağıntısına uyduğuna göre büyük damlanın limit hızının küçük damlanınkine oranı kaçtır?

A) 1
B) √2
C) 2
D) 2√2
E) 4
---
Kütle hacimle (r³), kesit alanı r² ile orantılıdır. v(L)² ∝ m/A ∝ r³/r² = r. Yarıçap 2 katına çıkınca v(L)² iki katına, v(L) √2 katına çıkar.

2 sonucu kütlenin 8 katına çıktığını unutup yalnız alanı düşünmekten ya da karekökü atlamaktan doğar. Büyük damlaların daha hızlı düşmesinin nedeni budur. **Doğru cevap: B.**
:::

:::ornek Örnek 8 — Dirençli harekette grafik yorumu (öncüllü)
Durgun hâlden bırakılıp hava içinde düşen ve sonunda limit hıza ulaşan bir cisim için

I. Hız-zaman grafiğinin eğimi zamanla azalır.
II. Hava direnci kuvveti zamanla artar ve ağırlığa yaklaşır.
III. Limit hıza ulaştıktan sonra cismin mekanik enerjisi sabit kalır.

yargılarından hangileri doğrudur?

A) Yalnız I
B) Yalnız II
C) I ve II
D) II ve III
E) I, II ve III
---
Hız arttıkça direnç artar (II doğru), net kuvvet ve ivme azalır; hız-zaman grafiğinin eğimi ivme olduğundan eğim azalır (I doğru). Limit hızda kinetik enerji sabit kalır ama yükseklik azaldığı için potansiyel enerji azalmaya devam eder; mekanik enerji azalır, III yanlıştır. **Doğru cevap: C.**
:::

**Sınav ipucu:** Hava direnci sorularında önce "direnç hıza bağlıdır" bilgisini yazın; hız değiştikçe direncin, dolayısıyla ivmenin değiştiğini fark etmek grafik sorularının anahtarıdır.

## 5. Yatay Atış

h yüksekliğinden v₀ hızıyla yatay atılan cismin hareketi iki bağımsız harekete ayrılır:

- **Yatay:** Kuvvet yoktur; düzgün doğrusal hareket: x = v₀·t, vx = v₀ (sabit).
- **Düşey:** Serbest düşme: y = ½·g·t², vy = g·t.

Sonuçlar:

- Uçuş süresi t = √(2h/g) yalnız yüksekliğe bağlıdır.
- Menzil x = v₀·√(2h/g).
- Çarpma hızı v = √(v₀² + 2gh).
- Hızın yatayla yaptığı açı: tanθ = gt/v₀.
- Yer değiştirmenin yatayla yaptığı açı: tanφ = y/x = gt/(2v₀). Dolayısıyla tanθ = 2·tanφ.

Yörünge bir paraboldür. Uçaktan bırakılan paket, uçakla aynı yatay hıza sahip olduğundan uçaktaki gözlemciye göre düşey bir doğru boyunca düşer ve yere çarptığında uçağın tam altındadır.

:::ornek Örnek 9 — Çarpma hızı
80 m yükseklikteki bir uçurumdan 30 m/s hızla yatay atılan taşın yere çarpma hızı kaç m/s'dir?

A) 30
B) 40
C) 50
D) 70
E) 10√7
---
Düşme süresi 80 = 5t² → t = 4 s. Düşey hız 10·4 = 40 m/s, yatay hız 30 m/s. Çarpma hızı √(900 + 1600) = 50 m/s. Enerjiyle kontrol: v² = 30² + 2·10·80 = 900 + 1600 = 2500 ✓.

70 m/s, bileşenleri cebirsel toplamaktır; 40 m/s yalnız düşey bileşendir. **Doğru cevap: C.**
:::

:::ornek Örnek 10 — Duvara çarpma
Bir top, 20 m/s hızla yatay olarak atılıyor ve 40 m ilerideki düşey duvara çarpıyor. Top, atıldığı noktanın kaç metre aşağısında duvara çarpar?

A) 5
B) 10
C) 20
D) 40
E) 80
---
Yatayda 40 m, 40/20 = 2 s sürer. Bu sürede düşey düşüş ½·10·4 = 20 m'dir.

Duvara çarpma süresini bulmak için yalnız yatay hareket, düşüşü bulmak için yalnız düşey hareket kullanılır; bu, bağımsızlık ilkesinin tipik uygulamasıdır. **Doğru cevap: C.**
:::

:::dikkat Sık yapılan hata: Hız açısı ile konum açısını karıştırmak
"Hız yatayla 45° açı yapıyor" ifadesi vy = vx demektir. "Cisim, atış noktasından 45° aşağıda görünüyor" ya da "45° eğimli yamaca çarpıyor" ifadesi ise y = x, yani konum bileşenlerinin eşitliğidir. İki açının tanjantları arasında tanθ = 2·tanφ ilişkisi vardır; bu ikisini karıştırmak sonucu iki kat değiştirir.
:::

**Sınav ipucu:** Yatay atış sorusunda ilk işiniz süreyi bulmak olsun: ya yükseklikten (düşey) ya da yatay uzaklıktan (yatay). Süre bulunduktan sonra diğer bütün büyüklükler tek satırda hesaplanır.

## 6. Eğik Atış

Yerden v hızıyla ve yatayla α açısı yapacak biçimde atılan cismin hızı bileşenlerine ayrılır:

- vx = v·cosα (sabit)
- vy = v·sinα − g·t

| Büyüklük | Bağıntı |
|---|---|
| Tepeye çıkış süresi | t(çıkış) = v·sinα/g |
| Uçuş süresi | T = 2v·sinα/g |
| Tepe yüksekliği | H = (v·sinα)²/(2g) |
| Menzil | R = v²·sin2α/g = 2·vx·vy/g |
| Tepe noktasındaki hız | v·cosα (en küçük hız) |

### Önemli sonuçlar

- En büyük menzil α = 45°'de elde edilir: R(max) = v²/g.
- **Tamamlayıcı açılar** (α ve 90° − α) aynı süratle atıldığında menzilleri eşittir; büyük açılı cismin uçuş süresi ve tepe yüksekliği büyüktür.
- R·tanα = 4H; 45°'de R = 4H.
- Aynı tepe yüksekliğine çıkan cisimlerin düşey bileşenleri ve uçuş süreleri eşittir; menzilleri yatay bileşenleriyle orantılıdır.
- Hızın büyüklüğü tepe noktasına kadar azalır, sonra artar; aynı yükseklikteki iki noktada süratler eşittir.

:::ornek Örnek 11 — Menzil hesabı
Yerden 50 m/s hızla ve yatayla 53° açıyla atılan bir topun menzili kaç metredir? (sin53° = 0,8; cos53° = 0,6)

A) 120
B) 200
C) 240
D) 250
E) 320
---
vx = 30 m/s, vy = 40 m/s. Uçuş süresi T = 2·40/10 = 8 s. Menzil 30·8 = 240 m. Formülle: R = 2500·sin106°/10 = 2500·(2·0,8·0,6)/10 = 2500·0,96/10 = 240 m ✓.

320 m, bileşenleri karıştırıp vx = 40 almaktan; 120 m yalnız tepe noktasına kadarki yatay yoldan doğar. 250 m, aynı süratle 45°'de elde edilecek en büyük menzildir; 53° için daha küçük bir değer beklenir. **Doğru cevap: C.**
:::

:::ornek Örnek 12 — Duvarın üzerinden geçiş
Yerden 20√2 m/s hızla ve yatayla 45° açıyla atılan bir top, 30 m ilerideki düşey duvarın hizasından geçerken yerden kaç metre yüksektedir? (sin45° = cos45° = √2/2)

A) 11,25
B) 15
C) 18,75
D) 20
E) 30
---
vx = vy = 20 m/s. Duvara ulaşma süresi 30/20 = 1,5 s. Yükseklik: 20·1,5 − 5·(1,5)² = 30 − 11,25 = 18,75 m.

30 m, yer çekimini ihmal etmektir; 11,25 m ise yalnızca düşüş miktarıdır. Tepe noktası t = 2 s'de olduğundan top duvarı yükselirken geçer. **Doğru cevap: C.**
:::

**Sınav ipucu:** Eğik atışta önce vx ve vy'yi bir kenara yazın; ardından süre-yükseklik soruları için yalnız vy, yatay uzaklık soruları için vx·t kullanın. Formül ezberinden çok bu iki sayı işinizi görür.

## 7. Yüksekten Eğik Atış ve Özel Durumlar

Cisim yerden yüksek bir noktadan eğik atılırsa simetri bozulur: cisim atış yüksekliğine döndükten sonra ek bir yol düşer. Çözüm için atış noktası başlangıç kabul edilir ve düşey konum denklemi yazılır:

−h = v·sinα·t − ½·g·t²

Bulunan pozitif t değeri toplam uçuş süresidir; yatay uzaklık vx·t ile hesaplanır. Aşağı doğru eğik atışta ise vy aşağı yönlü başlar ve hareket, aşağı atış ile yatay hareketin birleşimidir.

:::ornek Örnek 13 — Kuleden eğik atış
Yerden 50 m yükseklikteki bir kulenin tepesinden 25 m/s hızla, yatayla 37° açı yapacak biçimde yukarı doğru atılan bir cisim, kulenin dibinden kaç metre uzağa düşer? (sin37° = 0,6; cos37° = 0,8)

A) 60
B) 80
C) 100
D) 120
E) 125
---
vx = 20 m/s, vy = 15 m/s. Düşey: −50 = 15t − 5t² → t² − 3t − 10 = 0 → (t − 5)(t + 2) = 0 → t = 5 s. Yatay uzaklık 20·5 = 100 m.

60 m, cismin atış yüksekliğine geri döndüğü andaki (t = 3 s) yataydaki yoldur. Kalan 50 m'lik düşüş 2 s daha sürer ve cisim 40 m daha ilerler. **Doğru cevap: C.**
:::

:::ornek Örnek 14 — Tamamlayıcı açılar (öncüllü)
Aynı noktadan aynı süratle, biri yatayla 30°, diğeri 60° açı yapacak biçimde atılan K ve L cisimleri için

I. Menzilleri eşittir.
II. L'nin uçuş süresi K'ninkinin √3 katıdır.
III. Tepe noktasındaki hızları eşittir.

yargılarından hangileri doğrudur?

A) Yalnız I
B) Yalnız III
C) I ve II
D) II ve III
E) I, II ve III
---
sin60° = sin120° olduğundan menziller eşittir, I doğrudur. Uçuş süresi sinα ile orantılı: sin60°/sin30° = (√3/2)/(1/2) = √3; II doğrudur. Tepe hızları v·cosα: K için v·√3/2, L için v/2; eşit değildir, III yanlıştır. Menzil eşitliğinin hız bileşenlerinin eşitliği anlamına gelmediğine dikkat edin. **Doğru cevap: C.**
:::

**Sınav ipucu:** Yüksekten atışta ikinci dereceden denklem çıkarsa çarpanlara ayrılacak biçimde sayılar seçilmiştir; negatif kökü atın, pozitif kökü kullanın. Kontrol için simetri noktasındaki süreyi (2vy/g) bir alt sınır olarak kullanabilirsiniz.

## 8. Özet Tablo

| Hareket | Temel bağıntılar |
|---|---|
| Serbest düşme | v = gt; h = ½gt²; v² = 2gh |
| Düşey yukarı atış | v = v₀ − gt; h(max) = v₀²/2g; t(çıkış) = v₀/g |
| Düşey aşağı atış | h = v₀t + ½gt² |
| Yatay atış | x = v₀t; y = ½gt²; tanθ = 2tanφ |
| Eğik atış | vx = v·cosα; vy = v·sinα − gt |
| Uçuş süresi | T = 2v·sinα/g |
| Tepe yüksekliği | H = v²sin²α/2g |
| Menzil | R = v²·sin2α/g; en büyük 45° |
| Hava direnci | F = k·A·v² |
| Limit hız | v(L) = √(mg/kA) |

:::akilda Akılda kalsın
Hava direnci yoksa atışlarda ivme her zaman g ve aşağı yönlüdür; tepe noktasında hız sıfır olabilir ama ivme sıfır değildir. Yatay ve düşey hareketler bağımsızdır: süre düşeyden, yatay uzaklık yataydan bulunur. Hareketli araçtan bırakılan cisim aracın hızını taşır. Tamamlayıcı açılar eşit menzil verir. Hava direnci kütleye değil hıza, alana ve şekle bağlıdır; limit hızda ivme sıfır, mekanik enerji azalandır.
:::

**Sınav ipucu:** Tablodaki her bağıntıyı bir kez kendiniz türetin; türetmeyi bilen öğrenci, ezberi zayıf olsa bile sınavda formülü yeniden kurabilir.

## 9. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### Sık karşılaşılan soru tipleri

1. **Oran soruları:** Farklı yükseklik ya da hızlarla atılan cisimlerin süre, menzil, çarpma hızı oranları. Karekök ilişkilerine dikkat.
2. **Simetri soruları:** Düşey atışta aynı yükseklikte bulunan iki an, tepe noktasından önceki son saniye.
3. **Karşılaşma soruları:** Aynı anda atılan iki cisim; bağıl hareketle tek satırlık çözüm.
4. **Hareketli araç soruları:** Balondan, asansörden, uçaktan bırakılan cisimler.
5. **Yatay atışta açı soruları:** Hız açısı, konum açısı, eğik yamaca çarpma.
6. **Eğik atışta bileşen soruları:** Tepe hızı, belirli bir andaki hız, duvarın üzerinden geçiş, yüksekten atış.
7. **Hava direnci yorum soruları:** Limit hız oranları, paraşüt, dirençli harekette çıkış-iniş süreleri, enerji yorumu.

### Strateji önerileri

- **Bileşen tablosu:** Her iki boyutlu soruda vx ve vy'yi en başta yazın.
- **Simetriyi kullanın:** Hava direnci yoksa çıkış ve iniş, aynı yükseklikler ve süratler simetriktir.
- **Bağıl düşünün:** Aynı anda havada olan cisimlerin ivmeleri sadeleşir.
- **Enerjiyle kontrol:** Çarpma süratini v² = v₀² + 2gh ile kontrol edin; bu bağıntı atış açısından bağımsızdır.
- **Seçenek eleme:** 45° dışındaki her açıda menzil v²/g'den küçük olmalıdır; tepe hızı atış hızından büyük olamaz.

### Çalışma önerisi

Önce düşey hareketleri (serbest düşme ve düşey atış) tablo düzeyinde oturtun, ardından yatay atışa geçin; eğik atış bu ikisinin birleşimidir. Hava direnci konusunu Newton'un ikinci yasası ve enerji korunumu ile ilişkilendirerek çalışın. Haftada en az bir kez karışık atış seti çözerek hangi soruda hangi bileşenin kullanılacağını otomatikleştirin.

**Sınav ipucu:** AYT'de atış soruları çoğunlukla sayısal sonuçtan çok oran ve yorum ister; formüldeki karekök ve kare ilişkilerini doğru kurmak, uzun hesaplardan daha fazla puan getirir.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Ortaöğretim Fizik Dersi Öğretim Programı'nın kuvvet ve hareket ünitesindeki serbest düşme, düşey atış, hava direnci ve limit hız ile iki boyutta hareket (yatay ve eğik atış) kazanımları (ağırlıkla 11. sınıf) ile ÖSYM YKS AYT Fizik testinin kapsamı esas alınarak hazırlanmıştır. Hava direncinin F = k·A·v² biçimindeki ifadesi, ders kitaplarında kullanılan yaklaşık modeldir. Türkiye Yüzyılı Maarif Modeli ile yenilenen programda ünite adları ve sınıf dağılımı değişebileceğinden güncel öğretim programı ve ÖSYM kılavuzu izlenmelidir. Örnek soruların tamamı özgündür; sayısal sonuçlar ayrıca hesaplanarak denetlenmiştir.
:::
