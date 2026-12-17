:::bilgi Bu konuda neler öğreneceksiniz?
- İşin birim olarak düşünülmesi, verim kavramı ve birlikte çalışma formülü
- İşçi-gün ve işçi-saat birimiyle bileşik orantı; işçi sayısı, süre ve günlük çalışma saati ilişkisi
- Sonradan katılan, ayrılan ve dönüşümlü çalışan işçiler; farklı verimli ekipler (usta-çırak)
- Havuz problemleri: dolduran ve boşaltan musluklar, kısmen dolu havuz, gecikmeli açılan musluk, debi
- Hız-zaman-yol bağıntısı, birim dönüşümleri, karşılaşma ve yetişme problemleri
- Ortalama hız (eşit yol ve eşit süre durumları), tren-tünel ve akıntı problemleri
- Dairesel pistte zıt ve aynı yönlü hareket, karşılaşma sayısı ve başlangıç noktasında buluşma
:::

İşçi-havuz ve hareket problemleri, KPSS Genel Yetenek ve ALES'te neredeyse her oturumda yer alan klasik problem türleridir. İki türün ortak noktası **hız** kavramıdır: işçide hız "günde yapılan iş", musluğunkinde "saatte doldurulan havuz", araçta "saatte alınan yol"dur. Bu nedenle aynı düşünce kalıbı üç türü de çözer: **miktar = hız × süre**. Bu anlatım Problemler serisinin ikinci parçasıdır; denklem kurma temelleri için Problemler I'e başvurabilirsiniz.

## 1. İşçi Problemleri: Verim ve Birlikte Çalışma

### İşin birimi

İşçi problemlerinde işin tamamı **1** kabul edilir. Bir işi t günde bitiren işçi her gün işin 1/t'sini yapar; bu orana **verim** (iş hızı) denir.

- İş = verim × süre
- t günde biten iş için verim = 1/t

### Birlikte çalışma

Birlikte çalışan işçilerin **verimleri toplanır**, süreleri değil:

1/a + 1/b = 1/t

İki işçi için t = a·b/(a + b) kısa formülü kullanılabilir. Üç ve daha fazla işçide verimleri tek tek toplamak daha güvenlidir.

Mantık denetimi: birlikte çalışma süresi, en hızlı işçinin tek başına süresinden **mutlaka kısadır**. Seçeneklerde bundan uzun bir süre varsa doğrudan elenir.

:::ornek Örnek 1 — Birlikte çalışma
Bir boya işini Hakan tek başına 9 günde, Murat tek başına 18 günde bitirebilmektedir. İkisi birlikte çalışırsa işi kaç günde bitirirler?

A) 4
B) 5
C) 6
D) 9
E) 13,5
---
Verimler 1/9 ve 1/18'dir: 2/18 + 1/18 = 3/18 = 1/6. İş **6** günde biter, yanıt **C**.

Kısa formülle: 9 · 18/(9 + 18) = 162/27 = 6. 13,5 seçeneği sürelerin ortalamasıdır; 9 ise hızlı işçinin tek başına süresidir ve birlikte çalışmada bu süreye ulaşılamaz, daha kısa sürede bitmelidir.
:::

### Verim oranları

"A, B'den 2 kat hızlıdır" ya da "B'nin verimi A'nın %50 fazlasıdır" gibi ifadelerde verimler oranla yazılır. Hız ile süre **ters orantılıdır**: 2 kat hızlı çalışan işi yarı sürede bitirir; verimi %50 artan işçinin süresi 2/3'üne iner.

:::ornek Örnek 2 — Yüzdeyle verilen verim
A işçisi bir işi tek başına 20 günde bitirmektedir. B işçisinin verimi A'nın veriminden %50 fazladır. İkisi birlikte çalışırsa bu iş kaç günde biter?

A) 6
B) 8
C) 10
D) 12
E) 8,5
---
A'nın verimi 1/20, B'ninki 1,5 · 1/20 = 3/40'tır. Birlikte 2/40 + 3/40 = 5/40 = 1/8; iş **8** günde biter, yanıt **B**.

B'nin süresini %50 kısaltıp 10 gün alan öğrenci yanılır: verim %50 artınca süre 20 ÷ 1,5 ≈ 13,3 güne iner, 10 güne değil. Bu hatayla birlikte süre 20 · 10/30 ≈ 6,7 bulunur.
:::

### İşçi-gün ve bileşik orantı

İşçi sayısı, gün sayısı ve günlük çalışma saati değişiyorsa işi tek bir birimle ölçün:

iş büyüklüğü = işçi sayısı × gün × günlük saat (aynı verimde)

Bu çarpım sabit kalır. Örneğin 6 işçi 10 günde bitiriyorsa iş 60 işçi-gündür; 4 işçi aynı işi 15 günde bitirir.

:::ornek Örnek 3 — Ekibe katılım
10 işçi günde 8 saat çalışarak bir işi 12 günde bitirebilecektir. İşe başladıktan 3 gün sonra aynı verimde 5 işçi daha ekibe katılıyor ve herkes günde 8 saat çalışmaya devam ediyor. İş, başlangıçtan itibaren toplam kaç günde biter?

A) 8
B) 9
C) 10
D) 11
E) 12
---
İş 10 · 8 · 12 = 960 işçi-saattir. İlk 3 günde 10 · 8 · 3 = 240 işçi-saat yapılır; kalan 720'dir. 15 işçi günde 15 · 8 = 120 işçi-saat yapar: 720 ÷ 120 = 6 gün. Toplam 3 + 6 = **9** gün, yanıt **B**.

6 gün, katılımdan sonraki süredir; kök "başlangıçtan itibaren" dediği için ilk 3 gün eklenmelidir.
:::

:::dikkat Sık yapılan hata: süreleri toplamak ya da ortalamak
"A 6 günde, B 12 günde bitiriyor; birlikte (6 + 12)/2 = 9 günde bitirirler" düşüncesi yanlıştır; iki kişi birlikte çalışırken iş daha kısa sürer, uzamaz. Doğru yol verimleri toplamaktır: 1/6 + 1/12 = 1/4, yani 4 gün. Aynı hata, birlikte süreden tek kişinin süresini bulurken süreleri çıkarmak biçiminde de görülür; verimler çıkarılmalıdır.
:::

**Sınav ipucu:** İşçi sorusunu gördüğünüzde her işçinin yanına verimini (1/t) yazın. Soru ne kadar uzun olursa olsun, her dönemde "verim × gün" ile yapılan işi bulup toplamı 1'e eşitlemek dışında yapacak bir şey yoktur.

## 2. Çalışma Düzeni Değişen İşler

### Ayrılan ve sonradan katılan işçiler

İş dönemlere ayrılır; her dönemde çalışanların verimleri toplanıp o dönemin süresiyle çarpılır. Dönemlerin işleri toplamı 1'dir. Başından sonuna kadar çalışan bir işçi varsa önce onun toplam payını bulmak çözümü kısaltır.

:::ornek Örnek 4 — Sonradan katılan işçi
A işçisi bir işi tek başına 15 günde bitirmektedir. A işe tek başına başlıyor; 3 gün sonra B de katılıyor ve ikisi birlikte 6 gün daha çalışarak işi bitiriyor. B bu işi tek başına kaç günde bitirir?

A) 10
B) 12
C) 18
D) 15
E) 20
---
A işin başından sonuna 3 + 6 = 9 gün çalışmıştır: 9/15 = 3/5. Kalan 2/5'i B 6 günde yapmıştır; B'nin verimi (2/5) ÷ 6 = 1/15'tir. B işi tek başına **15** günde bitirir, yanıt **D**.

A'nın yalnız ilk 3 gününü hesaba katıp birlikte çalışılan 6 günü B'ye yazan öğrenci yanlış verime ulaşır; çözümde önce sona kadar çalışan işçinin payını almak en güvenli yoldur.
:::

### Dönüşümlü çalışma

İşçiler sırayla birer gün çalışıyorsa bir "devir" (her işçinin birer gün çalıştığı dönem) belirlenir. Devirde yapılan iş bulunur, kaç tam devir gerektiği hesaplanır ve son devirde işin hangi işçide bittiğine bakılır.

:::ornek Örnek 5 — Dönüşümlü çalışma
Bir işi A işçisi 6 günde, B işçisi 12 günde bitirmektedir. İşe A başlamak üzere iki işçi birer gün arayla dönüşümlü çalışırsa iş kaç günde biter?

A) 8
B) 7
C) 9
D) 10
E) 6
---
Bir devir (2 gün) boyunca yapılan iş 1/6 + 1/12 = 1/4'tür. 4 devir tam olarak işi bitirir: 4 · 2 = **8** gün, yanıt **A**.

Devirde yapılan iş işin tamamını tam bölmeseydi, son devirde kalan işin A'nın gününde mi B'nin gününde mi bittiğine ayrıca bakmak gerekirdi. Burada 7. günün sonunda iş 3/4 + 1/6 = 11/12'dir, bitmemiştir.
:::

### Farklı verimli ekipler

"Bir usta iki çırak kadar iş yapar" gibi bilgilerde bütün çalışanları tek bir birime (ör. usta) çevirin. 4 usta 9 günde bitiriyorsa iş 36 usta-gündür; 2 usta + 2 çırak = 3 usta eder ve iş 12 günde biter.

**Sınav ipucu:** Dönemli işlerde "kim, kaç gün çalıştı?" tablosu kurun. Her satırda verim × gün yazıp toplamı 1'e eşitleyin. Bu yöntem ayrılma, katılma ve dönüşümlü çalışma sorularının tamamında aynı biçimde işler.

## 3. Havuz Problemleri

### Dolduran ve boşaltan musluklar

Havuz problemleri işçi problemlerinin özel bir hâlidir. Dolduran musluğun verimi **artı**, boşaltan musluğun (ya da deliğin) verimi **eksi** işaretle yazılır:

net verim = (dolduranların verimleri toplamı) − (boşaltanların verimleri toplamı)

Net verim pozitifse havuz dolar; negatifse dolu havuz boşalır.

:::ornek Örnek 6 — Üç musluk
Boş bir havuzu A musluğu 4 saatte, B musluğu 6 saatte doldurmaktadır. Havuzun dibindeki C musluğu ise dolu havuzu 12 saatte boşaltmaktadır. Üç musluk birlikte açılırsa boş havuz kaç saatte dolar?

A) 2
B) 2,4
C) 4
D) 4,5
E) 3
---
Net verim: 1/4 + 1/6 − 1/12 = 3/12 + 2/12 − 1/12 = 4/12 = 1/3. Havuz **3** saatte dolar, yanıt **E**.

C'yi de dolduran musluk sayan öğrenci 6/12 = 1/2 bulur ve 2 saat diye yanıtlar. 2,4 ise yalnız A ve B'nin birlikte doldurma süresidir.
:::

### Gecikmeli açılan ve kapanan musluklar

Musluklar farklı zamanlarda açılıp kapanıyorsa, işçi problemlerindeki gibi dönemlere ayrılır. Her dönemde açık olan muslukların net verimi o dönemin süresiyle çarpılır.

:::ornek Örnek 7 — Sonradan açılan boşaltma musluğu
Boş bir havuzu A musluğu 10 saatte doldurmakta, B musluğu dolu havuzu 15 saatte boşaltmaktadır. Önce yalnız A açılıyor; 2 saat sonra B de açılıyor. A'nın açılmasından kaç saat sonra havuz tamamen dolar?

A) 24
B) 26
C) 28
D) 30
E) 32
---
İlk 2 saatte A, havuzun 2/10 = 1/5'ini doldurur. Sonra net verim 1/10 − 1/15 = 1/30 olur; kalan 4/5 için (4/5) · 30 = 24 saat gerekir. Toplam 2 + 24 = **26** saat, yanıt **B**.

24 seçeneği B açıldıktan sonra geçen süredir; 30 ise ilk 2 saati hiç dikkate almadan boş havuzun net verimle dolma süresidir.
:::

### Kısmen dolu havuz, delik ve debi

- Havuz kısmen doluysa yalnız **kalan** kesir hesaplanır.
- Havuzun belirli bir yüksekliğindeki delik, su o seviyeye ulaşmadan **etkisizdir**; hesap delik seviyesinin altı ve üstü olarak ikiye bölünür.
- Musluk "dakikada 30 litre" gibi **debi** ile verilmişse kesirli verime gerek yoktur; litre/dakika ile doğrudan çalışılır: süre = hacim ÷ net debi.

:::dikkat Sık yapılan hata: boşaltan musluğu artı yazmak ve kısmi doluluğu unutmak
Havuz sorularında iki hata öne çıkar. Birincisi, boşaltan musluğun verimini işaretini değiştirmeden toplamaktır; bu, havuzun gerçekte olduğundan çok daha hızlı dolduğu bir sonuç verir. İkincisi, "havuzun 1/3'ü doluyken" gibi bilgileri atlayıp boş havuzun dolma süresini yanıt vermektir. Çözüme başlamadan önce havuzun başlangıç doluluğunu ve her musluğun işaretini kâğıda yazın.
:::

**Sınav ipucu:** Havuz sorularında net verimi bulduktan sonra "havuzun ne kadarı doldurulacak?" sorusunu sorun. Kalan kesri net verime bölmek, çok aşamalı görünen soruların çoğunu iki satıra indirir.

## 4. Hareket Problemleri: Hız, Zaman, Yol

### Temel bağıntı ve birimler

x = v · t (yol = hız × zaman)

Birimler mutlaka uyumlu olmalıdır:

| Dönüşüm | Kural |
|---|---|
| km/sa → m/s | 3,6'ya böl (× 5/18) |
| m/s → km/sa | 3,6 ile çarp (× 18/5) |
| dakika → saat | 60'a böl (20 dk = 1/3 sa) |
| saniye → saat | 3600'e böl |

"3 saat 20 dakika" 3,2 saat değil, 3 + 20/60 = 10/3 saattir; ondalık yazım dakikayı doğrudan göstermez.

Yol sabitken hız ile süre **ters orantılıdır**: hız %25 artarsa süre 1/1,25 = 0,8 katına iner, yani %20 azalır.

:::ornek Örnek 8 — Birim dönüşümü
Saatte 54 km hızla giden bir araç 2 dakikada kaç metre yol alır?

A) 1.080
B) 1.500
C) 1.800
D) 2.160
E) 3.240
---
54 km/sa = 54 ÷ 3,6 = 15 m/s; 2 dakika = 120 saniye. Yol 15 · 120 = **1.800** m, yanıt **C**.

Saat cinsinden de çözülebilir: 2 dakika 1/30 saattir; 54/30 = 1,8 km = 1.800 m. 3.240 seçeneği hızı 3,6 ile bölmek yerine çarpan öğrencinin işlem zincirinden gelir.
:::

### Karşılaşma ve yetişme

İki hareketlinin aradaki mesafeyi ne hızla değiştirdiğine **bağıl hız** denir:

- **Zıt yönde (birbirine doğru ya da birbirinden uzağa):** bağıl hız v₁ + v₂
- **Aynı yönde:** bağıl hız v₁ − v₂

Süre = (kapanacak ya da açılacak mesafe) ÷ bağıl hız.

:::ornek Örnek 9 — Aradaki mesafe
Aralarında 360 km bulunan iki kentten iki araç aynı anda birbirine doğru saatte 50 km ve 70 km hızla yola çıkıyor. Yola çıktıktan kaç saat sonra araçlar arasında ilk kez 60 km kalır?

A) 1,5
B) 2
C) 3
D) 2,5
E) 3,5
---
Araçlar birbirine 50 + 70 = 120 km/sa hızla yaklaşır. Aradaki mesafenin 360'tan 60'a inmesi için 300 km kapanmalıdır: 300 ÷ 120 = **2,5** saat, yanıt **D**.

"İlk kez" ifadesi önemlidir: karşılaştıktan sonra araçlar birbirinden uzaklaşır ve aralarındaki mesafe bir kez daha 60 km olur; bu ikinci an 420 ÷ 120 = 3,5 saattir. 3 seçeneği karşılaşma anıdır.
:::

:::ornek Örnek 10 — Yetişme
Ali evinden saatte 5 km hızla yürüyerek yola çıkıyor. 1,5 saat sonra kardeşi aynı yoldan bisikletle saatte 20 km hızla onun peşinden çıkıyor. Kardeşi Ali'ye evden kaç km uzaklıkta yetişir?

A) 5
B) 7,5
C) 12,5
D) 15
E) 10
---
Kardeş yola çıktığında Ali 5 · 1,5 = 7,5 km öndedir. Aradaki fark saatte 20 − 5 = 15 km kapanır: 7,5 ÷ 15 = 0,5 saat. Bu sürede kardeş 20 · 0,5 = **10** km yol alır; yetişme evden 10 km uzaktadır, yanıt **E**.

7,5 seçeneği kardeş çıkarken Ali'nin önde olduğu mesafedir; yetişme noktası değildir. Denetim: Ali toplam 2 saatte 5 · 2 = 10 km yürümüştür.
:::

### Karşılaşmadan sonra varış

İki araç aynı anda karşılıklı yola çıkıp karşılaştıktan sonra hedeflerine t₁ ve t₂ sürede varıyorsa, karşılaşmaya kadar geçen süre t = √(t₁ · t₂)'dir. Bu kural, karşılaşmadan sonraki yolların karşı aracın karşılaşmaya kadar aldığı yollara eşit olmasından çıkar.

**Sınav ipucu:** Hareket sorusunda ilk iş yönü belirlemektir: zıt yön toplama, aynı yön çıkarma. Ardından kökün "kaç saat sonra" sorusunu hangi andan itibaren sorduğunu kontrol edin; geç çıkan aracın süresi ile ilk aracın süresi farklıdır.

## 5. Ortalama Hız

### Tanım

**Ortalama hız = toplam yol ÷ toplam süre.** Mola, bekleme ve durma süreleri de toplam süreye dâhildir (kök aksini söylemedikçe).

Ortalama hız, hızların aritmetik ortalaması değildir. İki özel durum vardır:

| Durum | Ortalama hız |
|---|---|
| Eşit yollar (gidiş-dönüş, yolun iki yarısı) | 2v₁v₂ / (v₁ + v₂) (harmonik ortalama) |
| Eşit süreler | (v₁ + v₂) / 2 (aritmetik ortalama) |
| Genel durum | Toplam yol ÷ toplam süre |

Eşit yollarda araç yavaş giderken daha uzun süre geçirdiği için ortalama, yavaş hıza daha yakındır ve aritmetik ortalamanın altında kalır.

:::ornek Örnek 11 — Üç parçalı yol
Bir araç 360 km'lik bir yolun ilk 120 km'sini saatte 60 km, sonraki 120 km'sini saatte 40 km, son 120 km'sini saatte 120 km hızla gidiyor. Aracın tüm yoldaki ortalama hızı saatte kaç km'dir?

A) 60
B) 73,3
C) 55
D) 72
E) 50
---
Süreler: 120/60 = 2 saat, 120/40 = 3 saat, 120/120 = 1 saat; toplam 6 saat. Ortalama hız 360 ÷ 6 = **60** km/sa, yanıt **A**.

73,3 seçeneği üç hızın aritmetik ortalamasıdır (220/3). Eşit yollarda bu yaklaşım her zaman fazla sonuç verir, çünkü yavaş bölümde daha fazla zaman geçirilir.
:::

:::ornek Örnek 12 — Öncüllü ortalama hız yorumu
Bir araç bir yolun ilk yarısını v₁, ikinci yarısını v₂ hızıyla gitmiştir (v₁ ≠ v₂). Buna göre aşağıdakilerden hangileri kesinlikle doğrudur?

I. Ortalama hız (v₁ + v₂)/2'den küçüktür.
II. Ortalama hız, v₁ ve v₂'den küçük olanından büyüktür.
III. Yavaş gidilen yarıda geçen süre, toplam sürenin yarısından fazladır.

A) Yalnız I
B) I ve II
C) I ve III
D) II ve III
E) I, II ve III
---
I: Eşit yollarda ortalama harmonik ortalamadır ve v₁ ≠ v₂ iken aritmetik ortalamadan kesinlikle küçüktür (doğru). II: Ortalama hız, iki hız arasında bir değerdir; küçük hızdan büyük, büyük hızdan küçüktür (doğru). III: Yollar eşit olduğundan yavaş bölümün süresi daha uzundur; toplam sürenin yarısından fazladır (doğru). Yanıt **E**.
:::

**Sınav ipucu:** Ortalama hız sorusunda formül hatırlamak yerine yolu uygun bir sayı (hızların ekoku gibi) seçip süreleri hesaplayın. Toplam yol ÷ toplam süre her durumda doğrudur; özel formüller yalnız hız kazandırır.

## 6. Tren ve Akıntı Problemleri

### Tren, tünel ve köprü

Trenin bir uzunluğu vardır; bu yüzden "geçme" sorularında trenin hangi noktasının izlendiğine dikkat edilir:

| Durum | Alınan yol |
|---|---|
| Direk ya da insanı geçme | Tren uzunluğu |
| Tüneli/köprüyü tamamen geçme | Tünel + tren uzunluğu |
| Trenin tamamen tünelin içinde olduğu süre | Tünel − tren uzunluğu |
| İki trenin birbirini geçmesi | İki trenin uzunlukları toplamı (bağıl hızla) |

:::ornek Örnek 13 — Tamamen tünelin içinde
150 m uzunluğundaki bir tren saniyede 20 m hızla 750 m uzunluğundaki bir tünelden geçmektedir. Trenin tamamen tünelin içinde bulunduğu süre kaç saniyedir?

A) 45
B) 37,5
C) 30
D) 7,5
E) 40
---
Tren, son vagonu tünele girdiği andan lokomotifi tünelden çıkana kadar tamamen içeridedir. Bu sürede lokomotif tünel − tren = 750 − 150 = 600 m yol alır: 600 ÷ 20 = **30** saniye, yanıt **C**.

45 seçeneği tüneli tamamen geçme süresidir (900 m); 37,5 ise yalnız tünel uzunluğunu hıza bölen hesaptır.
:::

### Akıntı

Durgun sudaki hızı v olan bir tekne, hızı a olan akıntıda:

- akıntı yönünde v + a,
- akıntıya karşı v − a hızla ilerler.

Bu iki hız biliniyorsa teknenin hızı toplamlarının yarısı, akıntının hızı farklarının yarısıdır. Gidiş-dönüşte akıntı birbirini götürmez; akıntıya karşı daha uzun süre geçirildiği için toplam süre durgun sudakinden uzundur.

:::ornek Örnek 14 — Akıntıda teknenin hızı
Bir tekne 60 km'lik bir yolu akıntı yönünde 3 saatte, akıntıya karşı 5 saatte almaktadır. Teknenin durgun sudaki hızı saatte kaç km'dir?

A) 12
B) 20
C) 4
D) 16
E) 8
---
Akıntı yönünde hız 60/3 = 20, akıntıya karşı 60/5 = 12 km/sa'tir. Teknenin hızı (20 + 12)/2 = **16** km/sa, yanıt **D**. Akıntının hızı (20 − 12)/2 = 4 km/sa'tir ve 4 seçeneği bu değerdir; kökte teknenin hızı istenmektedir.
:::

:::dikkat Sık yapılan hata: tren uzunluğunu unutmak ve akıntıyı yok saymak
Tren sorularında en yaygın hata, trenin kendi uzunluğunu yola eklememektir; tren köprüyü "tamamen" geçmek için köprünün sonuna son vagonunu taşımalıdır. Akıntı sorularında ise gidiş ve dönüşte akıntının etkisinin sıfırlandığını sanmak sık görülür. İki hatada da çeldirici seçenek hazırdır: tren uzunluğu eklenmemiş süre ve akıntısız (durgun su) süre.
:::

**Sınav ipucu:** Tren sorusunda trenin bir noktasını (lokomotifi) takip edin ve bu noktanın ne kadar yol aldığını çizerek bulun. Akıntı sorusunda iki hızı yazın; toplamın yarısı tekne, farkın yarısı akıntıdır.

## 7. Dairesel Pist Problemleri

### Zıt yönde ve aynı yönde hareket

Dairesel pistte aynı noktadan aynı anda harekete başlayan iki hareketli için:

- **Zıt yönde:** Her karşılaşma için birlikte bir tur (çevre) yol almaları gerekir. Karşılaşma aralığı = çevre ÷ (v₁ + v₂).
- **Aynı yönde:** Hızlı olanın yavaşa yetişmesi için bir tur fazla yol alması gerekir. Yetişme aralığı = çevre ÷ (v₁ − v₂).

n. karşılaşmaya kadar geçen süre n · çevre ÷ bağıl hızdır. Belirli bir sürede kaç kez karşılaşıldığı, (süre × bağıl hız) ÷ çevre işleminin tam kısmıdır.

### Başlangıç noktasında buluşma

İki hareketlinin başlangıç noktasında yeniden yan yana gelmesi için ikisinin de **tam tur** sayısı tamamlamış olması gerekir. Bu süre, tur sürelerinin **ekoku**dur.

:::ornek Örnek 15 — İkinci karşılaşmanın yeri
Çevresi 480 m olan dairesel bir pistte iki koşucu aynı noktadan zıt yönlere doğru saniyede 5 m ve 7 m hızla aynı anda koşmaya başlıyor. İkinci kez karşılaştıklarında yavaş koşucu başlangıçtan itibaren toplam kaç metre koşmuştur?

A) 400
B) 280
C) 320
D) 480
E) 560
---
Zıt yönde bağıl hız 5 + 7 = 12 m/s'dir. İkinci karşılaşmaya kadar birlikte 2 · 480 = 960 m koşmaları gerekir: 960 ÷ 12 = 80 saniye. Yavaş koşucu 5 · 80 = **400** m koşmuştur, yanıt **A**.

560 seçeneği hızlı koşucunun yoludur (7 · 80); 480 ise yavaş koşucunun ikinci karşılaşmaya kadar tam bir tur attığını sanan öğrencinin tahminidir. İlk karşılaşmada (40. saniye) yavaş koşucu 200 m koşmuştu; her karşılaşmada bu miktar eşit olarak artar.
:::

**Sınav ipucu:** Dairesel pistte önce yönü belirleyin, sonra "bir karşılaşma = bir çevre bağıl yol" kuralını uygulayın. Başlangıç noktası soruluyorsa bağıl hız yerine tur sürelerinin ekokuna geçin.

## 8. Özet Tablo

| Konu | Anahtar kural |
|---|---|
| Verim | t günde biten iş için 1/t |
| Birlikte çalışma | Verimler toplanır; iki kişi için a·b/(a + b) |
| İşçi-gün | İşçi × gün × saat = sabit |
| Dönemli iş | Her dönem verim × süre; toplam 1 |
| Havuz | Dolduran +, boşaltan −; kalan kesir ÷ net verim |
| Debi | Süre = hacim ÷ net debi |
| Hareket | x = v·t; km/sa ÷ 3,6 = m/s |
| Bağıl hız | Zıt yön v₁ + v₂; aynı yön v₁ − v₂ |
| Karşılaşma sonrası | t = √(t₁·t₂) |
| Ortalama hız | Toplam yol ÷ toplam süre; eşit yolda harmonik |
| Tren | Tamamen geçiş: tünel + tren; tamamen içeride: tünel − tren |
| Akıntı | Tekne = (v₊ + v₋)/2; akıntı = (v₊ − v₋)/2 |
| Dairesel pist | Bir karşılaşma = bir çevre bağıl yol |
| Başlangıçta buluşma | Tur sürelerinin ekoku |

:::akilda Akılda kalsın
İşçi, musluk ve araç aynı denkleme uyar: miktar = hız × süre. Verimler toplanır, süreler toplanmaz. Boşaltan eksi yazılır. Zıt yönde hızlar toplanır, aynı yönde çıkarılır. Ortalama hız, hızların ortalaması değil, toplam yolun toplam süreye bölümüdür. Tren kendi boyunu da taşır; pistte her karşılaşma bir turdur.
:::

**Sınav ipucu:** Özet tablodaki "aynı yön–zıt yön" ve "tamamen geçiş–tamamen içeride" satırları sınavda çeldirici üretmenin en sık kullanılan kaynağıdır. Bu iki ayrımı birer küçük çizimle zihninizde canlandırmak, sınav anında doğru formülü seçmenizi sağlar.

## 9. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### En sık karşılaşılan soru tipleri

1. **Birlikte çalışma:** İki ya da üç işçinin birlikte süresi; birlikte süreden tek kişinin süresi.
2. **İşçi-gün-saat:** İşçi sayısı, gün ve günlük saat değişimi; ekibe katılım ya da ayrılma.
3. **Dönemli iş:** Bir işçinin ayrılması, sonradan katılması, dönüşümlü çalışma.
4. **Verim oranı:** "2 kat hızlı", "%50 daha verimli", usta-çırak eşdeğerliği.
5. **Havuz:** Dolduran-boşaltan, kısmen dolu havuz, gecikmeli musluk, delik, debi.
6. **Karşılaşma-yetişme:** Geç çıkan araç, aradaki mesafe, karşılaşma noktası.
7. **Ortalama hız:** Gidiş-dönüş, parçalı yol, mola dâhil süre, öncüllü yorum.
8. **Tren-akıntı:** Köprü ve tünel geçişi, iki trenin karşılaşması, akıntıda gidiş-dönüş.
9. **Dairesel pist:** İlk karşılaşma, karşılaşma sayısı, başlangıç noktasında buluşma.

### Zaman kazandıran stratejiler

- **Ekok birimi:** İşçi ve havuz sorularında işi sürelerin ekoku kadar birim alın (ör. 6 ve 12 gün için iş 12 birim; A günde 2, B günde 1 birim). Kesirlerden tamamen kurtulursunuz.
- **Mantık süzgeci:** Birlikte süre en hızlı işçinin süresinden kısa olmalı; ortalama hız iki hız arasında kalmalı. Bu sınırların dışındaki seçenekleri hemen eleyin.
- **Bağıl hız:** İki hareketli varsa birini durağan kabul edip diğerine bağıl hızı verin; soru tek hareketliye iner.
- **Uygun yol seçimi:** Ortalama hız sorularında yolu hızların ekoku seçin; süreler tam sayı çıkar.
- **Kökü yeniden okuma:** "Kaç saat sonra", "kimin yolu", "tamamen geçme" ifadelerini çözüm bitince tekrar kontrol edin.

### Çalışma önerisi

- Önce verim ve bağıl hız kavramlarını otomatik hâle getirin; bu iki kavram bu konudaki soruların büyük çoğunluğunu çözer.
- Her tipten 15–20 soru çözün; özellikle dönemli iş, tren ve dairesel pist sorularında çizim alışkanlığı edinin.
- Ardından Problemler III (yüzde, kâr-zarar, karışım ve faiz) konusuna geçin; orada da "değişmeyen büyüklüğü bul" yaklaşımı aynı şekilde işe yarar.

**Sınav ipucu:** İşçi-havuz sorularında ekok birimi, hareket sorularında bağıl hız sizi denklem kurmaktan kurtarır. Sınavda bu iki aracı ilk düşünce olarak kullanmak, problem bloğunda soru başına ortalama yarım dakika kazandırır.

:::dayanak Kaynak ve dayanak
Bu anlatım, ÖSYM'nin KPSS Genel Yetenek (Lisans) ve ALES sayısal bölümlerinde yer alan problemler kapsamı (işçi-havuz ve hareket problemleri) ile MEB Ortaöğretim Matematik Dersi Öğretim Programı'nın oran-orantı ve birinci dereceden denklemlerle problem çözme içeriği esas alınarak, yerleşik matematik bilgisi doğrultusunda özgün olarak hazırlanmıştır. Sınav kapsamları ve soru dağılımları yıldan yıla değişebileceğinden güncel ÖSYM kılavuzu takip edilmelidir. Bütün örnekler özgündür.
:::
