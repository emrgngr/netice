:::bilgi Bu konuda neler öğreneceksiniz?
- Elektrik akımı, akım şiddeti, yük taşıyıcılar ve akım yönü
- Potansiyel farkı (gerilim) ve üretecin devredeki görevi
- Direnç ve direncin bağlı olduğu nicelikler (R = ρ·L/A)
- Ohm yasası, V-I grafiklerinin yorumu ve ohmik olmayan iletkenler
- Dirençlerin seri, paralel ve karışık bağlanması; eşdeğer direnç
- Ampermetre ve voltmetre bağlama, kısa devre ve açık devre
- Üreteçlerin seri ve paralel bağlanması
- Elektriksel güç, enerji, kilowattsaat ve lamba parlaklığı
- Ev tesisatı ve elektrik güvenliği (sigorta, topraklama, kaçak akım rölesi)
:::

Elektrik akımı ve devreler, TYT Fen Bilimleri testindeki fizik sorularının en "işlem" yüklü konularından biridir. Sorular çoğunlukla kısa bir devre betimlemesi verip eşdeğer direnç, akım, gerilim ya da lamba parlaklığı sorar; bazen de bir tablo veya grafikle Ohm yasasının yorumlanmasını ister. Konu 10. sınıf fizik programının Elektrik ve Manyetizma ünitesine dayanır. Bu anlatımda her alt başlığı kavram yanılgılarıyla birlikte ele alıyor, her bölümü sınav tarzı çözümlü örneklerle pekiştiriyoruz.

## 1. Elektrik Akımı ve Akım Şiddeti

### Akımın tanımı

Elektrik akımı, elektrik yüklerinin bir iletken içinde **düzenli (net) hareketidir**. Bir metal telde serbest elektronlar her zaman rastgele hareket eder; ancak bu rastgele hareket net bir yük taşımaz. Telin uçları arasına bir potansiyel farkı uygulandığında elektronlar bu rastgele hareketin üzerine eklenen yavaş bir sürüklenme kazanır; işte bu net yük akışı elektrik akımıdır.

**Akım şiddeti**, iletkenin bir kesitinden birim zamanda geçen yük miktarıdır:

I = q / t

Burada q coulomb (C), t saniye (s), I amper (A) cinsindendir. 1 A, bir kesitten 1 saniyede 1 C yük geçmesi demektir.

### Yük taşıyıcılar

- **Metallerde** yükü serbest elektronlar taşır; pozitif iyonlar kristal örgüde sabittir.
- **Elektrolitlerde** (tuzlu su, asit çözeltileri) hem pozitif hem negatif iyonlar hareket eder.
- **Gazlarda** (floresan lamba, şimşek) iyonlar ve elektronlar birlikte hareket eder.

Yük kuantumludur, yani temel yükün tam katı olarak bulunur: q = n·e, e = 1,6·10⁻¹⁹ C. Bu bağıntıyla bir kesitten geçen elektron sayısı hesaplanabilir.

### Akım yönü

Bilim tarihinde akım yönü elektronların keşfinden önce belirlenmiş ve pozitif yüklerin hareket yönü olarak kabul edilmiştir. Bu **geleneksel akım yönü** dış devrede üretecin + kutbundan − kutbuna doğrudur. Metal tellerde elektronlar bunun tersine, − kutuptan + kutba doğru hareket eder.

:::ornek Örnek 1 — Akım şiddeti hesabı
Bir telin kesitinden 2 dakikada 7,5·10²⁰ elektron geçmektedir. Elektronun yükünün büyüklüğü 1,6·10⁻¹⁹ C olduğuna göre telden geçen akım şiddeti kaç amperdir?

A) 0,5
B) 1
C) 1,2
D) 2
E) 120
---
Önce toplam yük bulunur: q = n·e = 7,5·10²⁰ · 1,6·10⁻¹⁹ = 120 C. Süre saniyeye çevrilir: 2 dakika = 120 s. Akım I = q/t = 120/120 = 1 A'dir.

E seçeneği, yükü akım sanmaktan doğar. Süreyi dakika olarak alan öğrenci 60 A gibi bir değer bulur ki seçeneklerde yoktur; bu da birim kontrolünün önemini gösterir. **Doğru cevap: B.**
:::

:::dikkat Sık yapılan hata: "Akım lambada harcanır"
Pek çok öğrenci, seri bağlı iki lambadan birincisinin akımın bir kısmını "tükettiğini", bu yüzden ikinci lambaya daha az akım ulaştığını düşünür. Bu yanlıştır. Seri devrenin her noktasından aynı akım geçer; yük korunur ve devrede dolaşır. Lambada harcanan şey akım değil, yüklerin taşıdığı **enerjidir**. Üreteç de elektron üretmez; zaten telde bulunan elektronlara enerji kazandırır.
:::

**Sınav ipucu:** Akım sorularında önce birimleri SI'ya çevirin (dakika → saniye, mA → A). "Elektron sayısı" soruluyorsa q = n·e, "akım" soruluyorsa I = q/t kullanılır; iki adımı karıştırmayın.

## 2. Potansiyel Farkı ve Üreteç

### Gerilim kavramı

Potansiyel farkı (gerilim), iki nokta arasında birim yük başına aktarılan enerjidir:

V = W / q

Birimi volttur: 1 V = 1 J/C. 1,5 V'luk bir pil, devrede dolaşan her 1 C yüke 1,5 J enerji kazandırır demektir. Akımın oluşması için iki koşul gerekir: **kapalı bir devre** ve **potansiyel farkı** (bir enerji kaynağı).

Suyun bir boru sisteminde dolaşmasıyla kurulan benzetme işe yarar: Pompa üretece, su akışı akıma, pompanın oluşturduğu basınç farkı gerilime, borudaki daralmalar dirence karşılık gelir. Bu benzetme sezgi kazandırır, ama elektronların boruda "dolup boşalmadığını", devrenin her yerinin zaten yük taşıyıcılarla dolu olduğunu unutmayın.

### Üreteç

Üreteç (pil, akü, güneş pili, jeneratör) bir enerji türünü elektrik enerjisine dönüştürür: pilde kimyasal, güneş pilinde ışık, jeneratörde hareket enerjisi elektrik enerjisine dönüşür. Üretecin uçları arasındaki potansiyel farkına bu konuda **üreteç gerilimi** (ε) diyoruz. TYT düzeyinde üreteçlerin iç direnci genellikle önemsiz kabul edilir.

:::ornek Örnek 2 — Enerji ve gerilim ilişkisi
12 V'luk bir akünün beslediği devrede bir lambadan 10 saniyede 5 C yük geçiyor. Bu sürede lambaya aktarılan elektrik enerjisi kaç joule'dür?

A) 6
B) 24
C) 50
D) 60
E) 120
---
Gerilimin tanımından W = q·V = 5·12 = 60 J bulunur. Bu sırada akım 5/10 = 0,5 A, güç ise 60/10 = 6 W'tır. A seçeneği gücü enerji sanmaktan, E seçeneği ise yük yerine süreyi gerilimle çarpmaktan doğar. **Doğru cevap: D.**
:::

**Sınav ipucu:** "Pil eskidikçe elektronları biter" ifadesi tipik bir yanlış öncüldür. Pil biterken tükenen, kimyasal enerjisidir; devredeki elektron sayısı değişmez.

## 3. Direnç ve Bağlı Olduğu Nicelikler

### Direnç bağıntısı

Direnç, bir iletkenin akıma karşı gösterdiği zorluktur ve birimi ohmdur (Ω). Sabit sıcaklıktaki bir tel için:

R = ρ · L / A

- **L (boy):** Tel uzadıkça elektronların çarpışma yolu uzar; direnç boyla doğru orantılıdır.
- **A (kesit alanı):** Tel kalınlaştıkça akıma açık yol genişler; direnç kesitle ters orantılıdır.
- **ρ (özdirenç):** Maddenin cinsine ve sıcaklığa bağlıdır; boy ve kesitten bağımsızdır. Gümüş ve bakırın özdirenci çok küçük, nikrom telinki büyüktür. Bu yüzden iletim hatlarında bakır, ısıtıcılarda nikrom tercih edilir.

Metallerde sıcaklık arttıkça atomların titreşimi artar, elektronların çarpışması sıklaşır ve direnç artar.

### Tel çekme ve kesme soruları

- **Hacmi sabit tutarak çekme:** Boy n katına çıkarsa kesit 1/n'e iner; direnç n·n = **n² katına** çıkar.
- **Kesme:** Tel n eşit parçaya kesilirse her parçanın direnci R/n olur.
- **Katlama:** Tel ortasından ikiye katlanıp yan yana konursa boy yarıya iner, kesit iki katına çıkar; direnç dörtte birine iner.

:::ornek Örnek 3 — Katlanan tel
Direnci 20 Ω olan düzgün bir tel, ortasından katlanarak iki yarısı yan yana getirilip tek bir iletken gibi kullanılıyor. Yeni direnç kaç Ω'dur?

A) 5
B) 10
C) 20
D) 40
E) 80
---
Katlamada boy yarıya iner (L/2), kesit iki katına çıkar (2A). R' = ρ(L/2)/(2A) = R/4 = 20/4 = 5 Ω olur. Aynı sonuca şöyle de ulaşılır: tel iki eşit parçaya ayrılmış (her biri 10 Ω) ve bunlar paralel bağlanmıştır; 10/2 = 5 Ω. B seçeneği yalnız boyun kısaldığını hesaba katmaktır. **Doğru cevap: A.**
:::

:::ornek Örnek 4 — Öncüllü direnç sorusu
Aynı sıcaklıktaki bakır ve demir tellerle ilgili;

I. Boyları ve kesitleri eşitse dirençleri de eşittir.
II. Bakır telin boyu artırılırsa özdirenci de artar.
III. Isıtılan demir telin direnci artar.

yargılarından hangileri doğrudur?

A) Yalnız I
B) Yalnız II
C) Yalnız III
D) I ve III
E) II ve III
---
I yanlıştır: boy ve kesit aynı olsa da maddeler farklı olduğundan özdirençler, dolayısıyla dirençler farklıdır. II yanlıştır: özdirenç maddenin ayırt edici özelliğidir, telin boyuna bağlı değildir; boy artınca direnç artar ama özdirenç değişmez. III doğrudur: metallerde sıcaklık artınca direnç artar. **Doğru cevap: C.**
:::

**Sınav ipucu:** Direnç karşılaştırma sorularında her tel için L/A oranını ayrı ayrı yazın; maddeler farklıysa ρ'yu da çarpana katın. "Direnç" ile "özdirenç" kelimelerinden hangisinin sorulduğuna mutlaka dikkat edin.

## 4. Ohm Yasası ve Grafik Yorumu

### Yasanın ifadesi

Georg Simon Ohm, sabit sıcaklıktaki bir metal iletkenin uçları arasındaki gerilimin, iletkenden geçen akıma oranının sabit olduğunu bulmuştur:

V / I = R  ya da  V = I · R

Bu yasaya uyan iletkenlere **ohmik iletken** denir. Ohm yasası, bir dirençle ilgili üç nicelikten ikisi bilindiğinde üçüncüsünü bulmaya yarar.

### V-I ve I-V grafikleri

- **V-I grafiği** (düşey eksende gerilim): Orijinden geçen doğru; **eğim = R**. Eğimi büyük olan iletkenin direnci büyüktür.
- **I-V grafiği** (düşey eksende akım): Orijinden geçen doğru; **eğim = 1/R**. Eğimi büyük olanın direnci küçüktür.

Akkor flamanlı lamba ısındıkça direnci arttığından V-I grafiği doğrusal değildir; gerilim arttıkça grafiğin eğimi artar (I-V grafiğinde ise eğim azalır). Diyot gibi yarı iletken elemanlar da Ohm yasasına uymaz.

:::ornek Örnek 5 — Tablo verisinden yorum
Bir öğrenci X elemanı için şu ölçümleri alıyor: 2 V'ta 0,5 A; 4 V'ta 1 A; 6 V'ta 1,5 A. Y elemanı için ise 2 V'ta 0,5 A; 4 V'ta 0,8 A; 6 V'ta 1 A ölçülüyor. Buna göre aşağıdakilerden hangisi doğrudur?

A) X ohmik değildir; Y ohmiktir.
B) X'in direnci 4 Ω'dur ve sabittir; Y'nin direnci gerilim arttıkça artmaktadır.
C) İki elemanın da direnci sabit 4 Ω'dur.
D) Y'nin direnci gerilim arttıkça azalmaktadır.
E) X'in direnci 0,25 Ω'dur.
---
X için V/I oranları 2/0,5 = 4/1 = 6/1,5 = 4 Ω'dur; oran sabit olduğundan X ohmiktir. Y için oranlar 4 Ω, 5 Ω ve 6 Ω'dur; direnç gerilim arttıkça artmaktadır (akkor lamba flamanı gibi). E seçeneği I/V oranını direnç sanmaktır. **Doğru cevap: B.**
:::

:::dikkat Sık yapılan hata: "Gerilim artarsa direnç artar"
R = V/I bağıntısına bakarak "gerilim iki katına çıkarsa direnç iki katına çıkar" demek yanlıştır. Ohmik bir iletkende gerilim artınca akım da aynı oranda artar ve oran sabit kalır. Direnç, telin maddesi, boyu, kesiti ve sıcaklığıyla belirlenir; R = V/I yalnızca direnci ölçmenin yoludur. Direnci gerilimle değişen elemanlarda (lamba) bunun nedeni gerilimin kendisi değil, artan sıcaklıktır.
:::

**Sınav ipucu:** Grafik sorusunda önce eksenleri okuyun: V düşey eksendeyse eğim direnç, akım düşey eksendeyse eğim direncin tersidir. Bu ayrımı atlayan öğrenci sıralamayı ters kurar.

## 5. Dirençlerin Seri Bağlanması

### Özellikler

Dirençler uç uca, akımın tek yol izleyeceği biçimde bağlanırsa **seri bağlanmış** olur.

- Her dirençten **aynı akım** geçer.
- Eşdeğer direnç dirençlerin toplamıdır: R_eş = R₁ + R₂ + R₃ + …
- Üreteç gerilimi dirençlere paylaşılır: V = V₁ + V₂ + …; her dirence düşen gerilim direnciyle **doğru orantılıdır** (V₁ : V₂ = R₁ : R₂).
- Eşdeğer direnç, en büyük dirençten de büyüktür.
- Bir eleman koparsa (açık devre) tüm devrenin akımı kesilir. Eski tip yılbaşı ampul dizilerinde bir ampul yanınca hepsinin sönmesi bu yüzdendir.

### Gerilim bölücü

İki seri dirençte bilinmeyen bir direnci bulmanın en hızlı yolu oran kurmaktır: V₁/V₂ = R₁/R₂. Örneğin 10 Ω ve 30 Ω seri bağlanıp 20 V'a bağlanırsa gerilim 1 : 3 oranında, 5 V ve 15 V olarak paylaşılır.

:::ornek Örnek 6 — Seri devrede gerilim paylaşımı
3 Ω, 5 Ω ve R dirençleri seri bağlanıp iç direnci önemsiz 48 V'luk üretece bağlanıyor. 5 Ω'luk direncin uçlarındaki gerilim 15 V olduğuna göre R kaç Ω'dur?

A) 2
B) 4
C) 6
D) 8
E) 12
---
5 Ω'luk direncin akımı 15/5 = 3 A'dir; seri devrede bu akım her dirençten geçer. Toplam direnç 48/3 = 16 Ω olduğundan R = 16 − 3 − 5 = 8 Ω'dur. Kontrol: 3 Ω'a 9 V, 5 Ω'a 15 V, 8 Ω'a 24 V düşer; toplam 48 V. **Doğru cevap: D.**
:::

**Sınav ipucu:** Seri devrede "ortak nicelik akımdır" cümlesini zihninize kazıyın. Bir dirençteki gerilim ve direnç biliniyorsa akımı bulup bütün devreyi çözebilirsiniz.

## 6. Dirençlerin Paralel ve Karışık Bağlanması

### Paralel bağlamanın özellikleri

Dirençlerin uçları aynı iki noktaya bağlanırsa **paralel bağlanmış** olur.

- Her kolun uçları arasındaki **gerilim aynıdır**.
- Eşdeğer direnç: 1/R_eş = 1/R₁ + 1/R₂ + …
- İki direnç için kısa yol: R_eş = R₁·R₂ / (R₁ + R₂).
- n özdeş direnç için: R_eş = R/n.
- Eşdeğer direnç **en küçük dirençten de küçüktür**.
- Ana kol akımı kol akımlarının toplamıdır; akım dirençle **ters orantılı** paylaşılır (I₁ : I₂ = R₂ : R₁).
- Bir kol koparsa diğer kollar çalışmaya devam eder. Evlerdeki prizler ve lambalar bu nedenle paralel bağlanır.

### Karışık devre çözme yöntemi

1. Devrenin en "iç" kısmındaki seri ya da paralel grupları bulun ve tek dirence indirin.
2. Adım adım dışa doğru ilerleyerek eşdeğer direnci hesaplayın.
3. Ana akımı I = V/R_eş ile bulun.
4. Geriye doğru giderek her gruba düşen gerilimi ve her kolun akımını hesaplayın.

:::ornek Örnek 7 — Karışık devrede kol akımı
10 Ω ve 15 Ω'luk dirençler paralel bağlanıyor; bu gruba 4 Ω'luk direnç seri bağlanıp devre iç direnci önemsiz 30 V'luk üretece bağlanıyor. 15 Ω'luk dirençten geçen akım kaç A'dir?

A) 1
B) 1,2
C) 1,8
D) 2
E) 3
---
Paralel grubun direnci 10·15/25 = 6 Ω, toplam direnç 6 + 4 = 10 Ω'dur. Ana akım 30/10 = 3 A'dir. Paralel grubun gerilimi 3·6 = 18 V olduğundan 15 Ω'dan 18/15 = 1,2 A, 10 Ω'dan 1,8 A geçer. C seçeneği akımı yanlış kola vermek, E seçeneği ana akımı kol akımı sanmaktır. **Doğru cevap: B.**
:::

:::ornek Örnek 8 — Kapalı halkada eşdeğer direnç
Dirençleri 2 Ω, 4 Ω, 6 Ω ve 8 Ω olan dört direnç bu sırayla uç uca eklenerek kapalı bir kare halka oluşturuluyor. 2 Ω'luk direncin iki ucu arasındaki eşdeğer direnç kaç Ω'dur?

A) 1,5
B) 1,8
C) 2
D) 9
E) 20
---
2 Ω'luk direncin uçları arasında iki yol vardır: doğrudan 2 Ω'luk direnç ve halkanın geri kalanı olan 4 + 6 + 8 = 18 Ω'luk seri yol. Bu iki yol paralel bağlıdır: R = 2·18/(2 + 18) = 36/20 = 1,8 Ω. Eşdeğer direncin 2 Ω'dan küçük çıkması paralel bağlamanın beklenen sonucudur. E seçeneği tüm dirençleri seri saymaktır. **Doğru cevap: B.**
:::

:::dikkat Sık yapılan hata: Paralelde dirençleri toplamak
Paralel bağlamada eşdeğer direnci "dirençlerin toplamının tersi" olarak hesaplamak (ör. 3 ve 6 Ω için 1/9 Ω) sık görülür. Doğrusu terslerin toplamının tersidir: 1/3 + 1/6 = 1/2, R = 2 Ω. Hesabınızı her zaman "sonuç en küçük dirençten küçük mü?" sorusuyla kontrol edin.
:::

**Sınav ipucu:** Paralel kollarda "ortak nicelik gerilimdir". Kol akımı sorulduğunda önce grubun gerilimini bulun; ana akımı doğrudan kol akımı olarak yazmak en sık kayıp nedenidir.

## 7. Ölçü Aletleri, Kısa Devre ve Anahtarlar

### Ampermetre ve voltmetre

- **Ampermetre** akım ölçer; akımını ölçeceği elemana **seri** bağlanır. İdeal ampermetrenin direnci sıfırdır, devreyi etkilemez.
- **Voltmetre** gerilim ölçer; gerilimini ölçeceği elemana **paralel** bağlanır. İdeal voltmetrenin direnci sonsuzdur, üzerinden akım geçmez.

Yanlış bağlama sonuçları sınavda sorulur: ampermetre paralel bağlanırsa elemanı kısa devre eder; voltmetre seri bağlanırsa devrenin akımını neredeyse keser ve üreteç gerilimini gösterir.

### Kısa devre ve açık devre

- **Kısa devre:** Bir elemanın uçları direnci önemsiz bir iletkenle birleştirilirse akım bu yolu tercih eder ve eleman akım almaz. Hesapta eleman devreden silinir; toplam direnç azalır, ana akım artar.
- **Açık devre:** Bir koldaki tel koparsa ya da anahtar açılırsa o koldan akım geçmez.
- **Kapalı anahtar** direnci önemsiz bir tel gibi davranır; **açık anahtar** kopuk tel gibi davranır.

:::ornek Örnek 9 — Anahtarın kapanması
Özdeş K, L ve M lambalarından K ile L paralel bağlanıyor, bu gruba M seri bağlanıyor ve devre ideal bir üretece bağlanıyor. M lambasının uçlarına paralel bağlı bir anahtar kapatılırsa aşağıdakilerden hangisi gerçekleşir?

A) M söner; K ve L'nin parlaklığı artar.
B) M söner; K ve L'nin parlaklığı azalır.
C) Üç lambanın parlaklığı da artar.
D) K ve L söner, M'nin parlaklığı artar.
E) Lambaların hiçbirinin parlaklığı değişmez.
---
Anahtar açıkken eşdeğer direnç R/2 + R = 1,5R'dir; paralel gruba V/3, M'ye 2V/3 düşer. Anahtar kapanınca M kısa devre olur ve söner; K ve L doğrudan üretecin uçlarına bağlanır ve her biri V gerilimi alır. Gerilimleri V/3'ten V'ye çıktığı için parlaklıkları artar. **Doğru cevap: A.**
:::

**Sınav ipucu:** Kısa devre sorusunda "akım tembeldir, direnci sıfır olan yolu seçer" diye düşünün. Önce kısa devre edilen elemanı silin, devreyi yeniden çizin, sonra hesaplayın.

## 8. Üreteçlerin Bağlanması

### Seri bağlama

Üreteçlerin farklı kutupları birbirine bağlanırsa seri bağlanmış olur. Toplam gerilim aynı yöndeki gerilimlerin toplamıdır. Bir üreteç ters bağlanırsa (aynı kutuplar yan yana gelirse) gerilimi toplamdan çıkarılır. Seri bağlamada lamba daha parlak yanar, ama çekilen akım büyük olduğundan piller daha çabuk tükenir.

### Paralel bağlama

Özdeş üreteçlerin aynı kutupları birbirine bağlanırsa paralel bağlanmış olur. Grubun gerilimi tek üretecin gerilimine eşittir; lambanın parlaklığı değişmez ama akım üreteçler arasında paylaşıldığından grup **daha uzun süre** dayanır. Gerilimleri farklı üreteçler paralel bağlanmamalıdır; aralarında istenmeyen akım dolaşır.

| Bağlama | Grup gerilimi | Lamba parlaklığı | Kullanım süresi |
|---|---|---|---|
| n özdeş seri | n·ε | Artar | Kısalır |
| n özdeş paralel | ε | Tek pilliyle aynı | Uzar |
| Biri ters seri | (n − 2)·ε | Azalır | — |

:::ornek Örnek 10 — Pil grubu
Gerilimi 1,5 V olan beş özdeş pilden ikisi ters yönde olmak üzere hepsi seri bağlanıyor ve bu grup 3 Ω'luk bir dirence bağlanıyor. Dirençten geçen akım kaç A'dir? (Pillerin iç dirençleri önemsizdir.)

A) 0,5
B) 1
C) 1,5
D) 2,5
E) 7,5
---
Aynı yöndeki üç pilin gerilimi 4,5 V'tur; ters bağlı iki pil 3 V çıkarır. Grubun gerilimi 4,5 − 3 = 1,5 V'tur. Akım I = 1,5/3 = 0,5 A olur. D seçeneği beş pilin gerilimini toplamak (7,5/3), E seçeneği gerilimi akım sanmaktır. **Doğru cevap: A.**
:::

**Sınav ipucu:** Ters bağlı üreteç sorularında ters pili "devreden çıkmış" saymayın; kendi gerilimi kadar toplamı azaltır. Paralel pil sorularında parlaklık değil süre değişir.

## 9. Elektriksel Güç ve Enerji

### Bağıntılar

Elektriksel güç, birim zamanda harcanan elektrik enerjisidir:

P = V · I = I² · R = V² / R

Birimi watt'tır (1 W = 1 J/s). Bir dirençte t sürede harcanan enerji:

E = P · t = V · I · t = I² · R · t

Dirençlerde harcanan enerji ısıya dönüşür (Joule ısınması). Su ısıtıcıları, ütüler, saç kurutma makineleri ve akkor lambalar bu ilkeyle çalışır.

### Hangi formülü seçmeli?

- **Seri bağlamada** akım ortaktır → P = I²R kullanın; güç dirençle doğru orantılıdır.
- **Paralel bağlamada** gerilim ortaktır → P = V²/R kullanın; güç dirençle ters orantılıdır.
- **Lamba parlaklığı** lambanın harcadığı güçle belirlenir.

### Lamba etiketleri

"220 V – 100 W" etiketi, lamba 220 V'a bağlandığında 100 W güç harcadığını söyler. Etiketten direnç hesaplanır: R = V²/P = 220²/100 = 484 Ω. Lamba farklı bir gerilime bağlanırsa (direnç sabit varsayılarak) güç gerilimin karesiyle değişir.

:::ornek Örnek 11 — Güç oranı
Dirençleri 2 Ω ve 6 Ω olan X ve Y dirençleri önce seri, sonra paralel bağlanarak aynı ideal üretece bağlanıyor. Seri bağlamada X'te harcanan gücün paralel bağlamada X'te harcanan güce oranı kaçtır?

A) 1/16
B) 1/8
C) 1/4
D) 1/2
E) 4
---
Paralel bağlamada X'in gerilimi üreteç gerilimi V'dir. Seri bağlamada gerilim 2 : 6 oranında paylaşılır; X'e V/4 düşer. Güç gerilimin karesiyle orantılı olduğundan oran (1/4)² = 1/16'dır. C seçeneği gücü gerilimle doğru orantılı sanmaktan doğar. **Doğru cevap: A.**
:::

:::ornek Örnek 12 — Etiketli lambalar paralel
"12 V – 24 W" ve "12 V – 36 W" etiketli iki lamba paralel bağlanarak 12 V'luk ideal bir üretece bağlanıyor. Üreteçten çekilen toplam akım kaç A'dir?

A) 2
B) 3
C) 5
D) 6
E) 10
---
Lambalar paralel bağlı ve anma gerilimlerinde çalıştıkları için etiket güçlerini harcarlar. I = P/V ile birinci lamba 24/12 = 2 A, ikinci lamba 36/12 = 3 A çeker; toplam 5 A'dir. Bu durumda 36 W'lık lamba daha parlak yanar; seri bağlansalardı tersine 24 W'lık lamba daha parlak yanardı. **Doğru cevap: C.**
:::

:::dikkat Sık yapılan hata: "Etiket gücü büyük olan her zaman daha parlak yanar"
Etiket gücü, lambanın anma geriliminde tek başına çalıştığı durumu anlatır. Lambalar seri bağlanırsa akım ortaktır ve **direnci büyük olan** (yani etiket gücü küçük olan) lamba daha fazla güç harcayıp daha parlak yanar. Paralel bağlamada ise etiket gücü büyük olan daha parlak yanar. Önce bağlama türünü belirleyin.
:::

**Sınav ipucu:** Güç sorusunda ilk iş "ortak nicelik ne?" sorusunu sormaktır. Akım ortaksa I²R, gerilim ortaksa V²/R kullanın; böylece tek adımda oran kurabilirsiniz.

## 10. Kilowattsaat, Ev Tesisatı ve Elektrik Güvenliği

### Kilowattsaat

Elektrik dağıtım şirketleri tüketilen enerjiyi kilowattsaat (kWh) ile ölçer. 1 kWh, 1 kW gücündeki bir cihazın 1 saatte harcadığı enerjidir: 1 kWh = 1000 W · 3600 s = 3,6·10⁶ J. Fatura hesabında güç kW'a, süre saate çevrilir ve çarpılır; sonra birim fiyatla çarpılır.

### Ev tesisatı

- Evdeki lambalar, prizler ve cihazlar birbirine **paraleldir**; her biri şebeke gerilimiyle çalışır.
- Yeni bir cihaz açıldığında eşdeğer direnç azalır, hattan çekilen toplam akım artar; diğer cihazlar etkilenmez.
- **Sigorta** hatta seri bağlanır; belirlenen akım aşıldığında devreyi keser ve kabloların aşırı ısınıp yangına yol açmasını önler.
- **Topraklama**, cihazın metal gövdesini toprağa bağlar; gövdeye kaçan akım insan yerine bu hattan toprağa akar.
- **Kaçak akım rölesi**, hatta giden ve dönen akım arasındaki farkı algılar; fark belli bir değeri aşınca (örneğin akım bir insan üzerinden toprağa kaçıyorsa) devreyi çok kısa sürede açar.
- Islak elle prize dokunmak tehlikelidir; ıslak deri vücut direncini düşürür ve geçen akımı artırır. İnsan için tehlikeli olan, vücuttan geçen **akımdır**.

:::ornek Örnek 13 — Fatura hesabı
Bir evde gücü 150 W olan bir buzdolabı günde ortalama 8 saat çalışmaktadır (kompresörün çalıştığı süre). 1 kWh'lik enerjinin bedeli 2,5 TL varsayılırsa buzdolabının 30 günlük enerji bedeli kaç TL'dir?

A) 9
B) 36
C) 72
D) 90
E) 360
---
Günlük enerji 0,15 kW · 8 h = 1,2 kWh, 30 günde 36 kWh'tir. Bedel 36 · 2,5 = 90 TL'dir. B seçeneği enerjiyi bedel sanmaktır; E seçeneği gücü kW'a çevirirken basamak hatası yapmaktır. **Doğru cevap: D.**
:::

:::ornek Örnek 14 — Sigorta seçimi (öncüllü)
220 V'luk bir hatta 16 A'lik bir sigorta bulunmaktadır. Bu hatta aynı anda çalıştırılan cihazlarla ilgili;

I. 2200 W'lık bir fırın ve 1100 W'lık bir ütü birlikte çalıştırılabilir.
II. 2200 W'lık bir fırın ve 2200 W'lık bir çamaşır makinesi birlikte çalıştırılırsa sigorta devreyi keser.
III. Hatta yeni cihaz eklemek her zaman hat gerilimini düşürür.

yargılarından hangileri doğrudur?

A) Yalnız I
B) Yalnız II
C) I ve II
D) I ve III
E) II ve III
---
I'de toplam akım 10 + 5 = 15 A'dir; 16 A'in altında kalır, cihazlar çalışır. II'de toplam akım 10 + 10 = 20 A'dir; 16 A aşıldığı için sigorta devreyi keser. III yanlıştır: ideal şebekede paralel cihaz eklemek gerilimi değil, toplam akımı değiştirir. **Doğru cevap: C.**
:::

**Sınav ipucu:** Güvenlik sorularında "seri bağlanan sigorta", "gövdeyi toprağa bağlayan topraklama" ve "fark akımını algılayan kaçak akım rölesi" eşleştirmesini bilmek yeterlidir; tehlikeli olanın gerilim değil vücuttan geçen akım olduğunu unutmayın.

## 11. Özet Tablo

| Kavram | Bağıntı | Kritik not |
|---|---|---|
| Akım şiddeti | I = q/t, q = n·e | Süre saniye, yük coulomb |
| Gerilim | V = W/q | 1 V = 1 J/C |
| Direnç | R = ρL/A | Özdirenç maddeye ve sıcaklığa bağlı |
| Ohm yasası | V = I·R | V-I grafiğinde eğim = R |
| Seri bağlama | R_eş = ΣR | Akım ortak, V ∝ R |
| Paralel bağlama | 1/R_eş = Σ1/R | Gerilim ortak, I ∝ 1/R |
| Kısa devre | — | Eleman akım almaz, silinir |
| Pil seri / paralel | nε / ε | Parlaklık / süre |
| Güç | P = VI = I²R = V²/R | Seride P ∝ R, paralelde P ∝ 1/R |
| Enerji | E = P·t | 1 kWh = 3,6·10⁶ J |

:::akilda Akılda kalsın
Seride **akım**, paralelde **gerilim** ortaktır; bütün devre soruları bu iki cümle üzerine kuruludur. Direnç maddeye, boya, kesite ve sıcaklığa bağlıdır; gerilimle "ayarlanmaz". Kısa devre edilen eleman devreden silinir. Lamba parlaklığı **güçtür**: seride büyük dirençli lamba, paralelde küçük dirençli lamba daha parlaktır. kWh bir **enerji** birimidir.
:::

**Sınav ipucu:** Bu tabloyu deneme sınavından önce bir kez okuyun; TYT'de elektrik sorularının neredeyse tamamı bu on satırdan birine dayanır.

## 12. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### En sık karşılaşılan soru tipleri

1. **Eşdeğer direnç ve ana akım:** Seri-paralel gruplarını adım adım indirgeme.
2. **Kol akımı ve ölçü aleti okuması:** Ampermetrenin bulunduğu kol, voltmetrenin bağlı olduğu iki nokta.
3. **Lamba parlaklığı karşılaştırma:** Özdeş lambalarda gerilim paylaşımı; etiketli lambalarda R = V²/P.
4. **Devre değişikliği:** Anahtar kapanması, lamba kopması, kısa devre sonrası parlaklık değişimi.
5. **Direnç bağıntısı:** Tel çekme, kesme, katlama; L/A oranıyla sıralama.
6. **Grafik ve tablo yorumu:** V-I eğimi, ohmik olmayan eleman, akım-zaman grafiğinde alan.
7. **Güç ve enerji hesabı:** kWh, fatura, su ısıtma süresi.
8. **Kavram ve güvenlik:** Akım yönü, ölçü aletlerinin bağlanması, sigorta-topraklama.

### Zaman kazandıran stratejiler

- **Oran kurun:** Özdeş lambalarda gerçek değer yerine V, R gibi sembollerle çalışmak işlemi kısaltır.
- **Eleme yapın:** Paralel eşdeğer direnç en küçük dirençten küçük, seri eşdeğer en büyükten büyüktür.
- **Devreyi yeniden çizin:** Kısa devre ve anahtar sorularında yeni devreyi zihinde değil kâğıtta sadeleştirin.
- **Toplam kontrolü:** Seri gerilimlerin toplamı üreteç gerilimine, kol akımlarının toplamı ana akıma eşit olmalı.

### Çalışma önerisi

- Her gün iki-üç karışık devre çözüp akım ve gerilimleri tablo hâlinde yazın.
- Lamba parlaklığı sorularını "önce, sonra" gerilim tablosuyla çözme alışkanlığı edinin.
- Bu konuyu manyetizma ve elektrostatik konularıyla bağlantılı tekrar edin; AYT'de iç direnç ve sığaçlarla genişleyecektir.

**Sınav ipucu:** TYT'de fizik soruları kısa sürede çözülmelidir; devre sorusunda bir dakikayı aşıyorsanız soruyu işaretleyip testin sonuna bırakın, dönüşte devreyi yeniden çizerek başlayın.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Ortaöğretim Fizik Dersi Öğretim Programı'nın 10. sınıf Elektrik ve Manyetizma ünitesi (elektrik akımı, potansiyel farkı ve direnç; Ohm yasası; dirençlerin ve üreteçlerin bağlanması; elektriksel güç ve enerji; elektrik güvenliği) ile ÖSYM YKS Temel Yeterlilik Testi Fen Bilimleri kapsamı esas alınarak, yerleşik fizik bilgisi doğrultusunda özgün olarak hazırlanmıştır. Türkiye Yüzyılı Maarif Modeli ile programın sınıf düzeyleri ve kazanım ifadeleri yenilendiğinden kapsam için ÖSYM'nin güncel kılavuzu izlenmelidir. Örneklerdeki elektrik birim fiyatları hesap amaçlı varsayımlardır, güncel tarifeyi yansıtmaz. Örnek soruların tamamı özgündür ve sonuçlar ayrı bir hesapla kontrol edilmiştir.
:::
