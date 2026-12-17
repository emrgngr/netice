:::bilgi Bu konuda neler öğreneceksiniz?
- Yüzde kavramı, yüzdelerin kesir karşılıkları ve zihinden hızlı yüzde hesabı
- Zam ve indirimde çarpan yöntemi; ardışık yüzde değişimleri ve ters yüzde (ilk değeri bulma)
- Yüzdenin tabanı, taban değişimi ve yüzde puan ile yüzde değişim farkı
- Kâr-zarar: maliyet, satış, etiket fiyatı; kâr yüzdesinin tabanı; kısmi satış ve gizli zam
- Karışım ve alaşım: su ekleme, buharlaştırma, madde ekleme, iki karışımı birleştirme, kaldıraç kuralı, ayar
- Basit faiz: yıl, ay ve gün üzerinden faiz; anapara, oran ve süre bulma; basit ve bileşik faiz farkı
:::

Yüzde, kâr-zarar, karışım ve faiz problemleri aynı matematiksel fikrin dört yüzüdür: **bir büyüklüğün belirli bir tabana göre oranı**. KPSS Genel Yetenek ve ALES sayısal bölümünde bu sorular hem doğrudan hem de tablo-grafik yorumlarının içinde karşınıza çıkar. Bu konuda başarının anahtarı iki alışkanlıktır: her yüzdenin **tabanını** sormak ve değişimleri **çarpanla** yazmak. Bu anlatım Problemler serisinin üçüncü parçasıdır; denklem kurma becerisi için Problemler I'e başvurabilirsiniz.

## 1. Yüzde Kavramı ve Hızlı Hesap

### Tanım

%p, bir büyüklüğün 100 eşit parçasından p tanesi demektir:

a'nın %p'si = a · p / 100

Yüzde bir **oran**dır; tek başına bir miktar değildir. "%20 zam" ifadesi 20 TL değil, fiyatın beşte biri kadar artış demektir.

### Kesir karşılıkları

Sık kullanılan yüzdeleri kesir olarak bilmek, hesap makinesi olmayan sınavda büyük zaman kazandırır:

| Yüzde | Kesir |
|---|---|
| %50 | 1/2 |
| %25 | 1/4 |
| %75 | 3/4 |
| %20 | 1/5 |
| %12,5 | 1/8 |
| %37,5 | 3/8 |
| %33,3… | 1/3 |
| %16,6… | 1/6 |
| %10 | 1/10 |
| %5 | 1/20 |

### Zihinden yüzde hesabı

- %10'u bulmak için virgül bir basamak sola kaydırılır; %1 için iki basamak.
- %5 = %10'un yarısı; %15 = %10 + %5; %2,5 = %5'in yarısı.
- a'nın %b'si = b'nin %a'sı: 48'in %25'i ile 25'in %48'i aynıdır (12). Hangisi kolaysa o hesaplanır.

:::ornek Örnek 1 — Kesir karşılığıyla yüzde
480 öğrencinin %37,5'i gözlük kullanmaktadır. Gözlük kullanan öğrenci sayısı kaçtır?

A) 160
B) 170
C) 180
D) 192
E) 200
---
%37,5 = 3/8'dir. 480 · 3/8 = 60 · 3 = **180**, yanıt **C**. Parçalı yolla da bulunur: %25'i 120, %12,5'i 60; toplam 180. 192 seçeneği %40 hesabıdır; yüzdeyi yuvarlayan öğrenciyi yakalar.
:::

**Sınav ipucu:** Seçenekler birbirine yakınsa yuvarlama yapmayın; yüzdeyi kesre çevirip tam hesaplayın. Uzak seçeneklerde ise %10 ve %1 değerlerinden tahmin yürütmek çoğu zaman yeterlidir.

## 2. Zam, İndirim ve Ardışık Değişimler

### Çarpan yöntemi

- %p zam: yeni değer = eski değer · (1 + p/100)
- %p indirim: yeni değer = eski değer · (1 − p/100)

%18 zam 1,18 ile, %35 indirim 0,65 ile çarpmak demektir. Bu yöntem hem tek adımda sonuç verir hem de ardışık değişimleri kolaylaştırır.

### Ardışık değişimler

Ardışık zam ve indirimlerde her yeni yüzde **değişmiş değere** uygulanır; bu nedenle yüzdeler toplanmaz, çarpanlar çarpılır.

- %20 zam + %20 zam: 1,2 · 1,2 = 1,44 → %44 artış (%40 değil)
- %25 zam + %20 indirim: 1,25 · 0,8 = 1 → değişim yok
- %p zam + %p indirim: (1 + p/100)(1 − p/100) = 1 − p²/10000 → her zaman p²/100 yüzde azalma

:::ornek Örnek 2 — Art arda indirim
Bir mağaza bir ürüne önce %30, ardından indirimli fiyat üzerinden %10 daha indirim uyguluyor. Ürünün fiyatı başlangıca göre toplam yüzde kaç azalmıştır?

A) %40
B) %37
C) %38
D) %36
E) %33
---
Çarpanlar: 0,70 · 0,90 = 0,63. Ürün ilk fiyatının %63'üne satılır; toplam indirim **%37**, yanıt **B**.

%40 seçeneği indirimleri toplayan öğrencinin yanıtıdır. İkinci indirim küçülmüş fiyata uygulandığından toplam indirim her zaman yüzdelerin toplamından küçüktür.
:::

### Ters yüzde: ilk değeri bulmak

Değişimden sonraki değer verilip ilk değer sorulduğunda son değer çarpana bölünür:

ilk değer = son değer ÷ (1 ± p/100)

En sık hata, son değer üzerinden yüzde hesaplamaktır.

:::ornek Örnek 3 — Zamlı fiyattan ilk fiyata
%15 zam yapıldıktan sonra fiyatı 1.380 TL olan bir ürünün zamdan önceki fiyatı kaç TL'dir?

A) 1.150
B) 1.173
C) 1.180
D) 1.200
E) 1.240
---
İlk fiyat x ise 1,15x = 1.380 ve x = **1.200** TL, yanıt **D**. Denetim: 1.200'ün %15'i 180, 1.200 + 180 = 1.380.

1.173 seçeneği 1.380'den 1.380'in %15'ini (207) çıkaran öğrencinin klasik hatasıdır: zam ilk fiyat üzerinden yapıldığı için geri dönüş de ilk fiyata göre hesaplanır.
:::

:::dikkat Sık yapılan hata: yüzdeleri toplamak ve yanlış tabandan geri dönmek
"%20 zam, sonra %20 indirim" fiyatı değiştirmez sanmak; "%15 zamlı fiyattan %15 düşerek ilk fiyata dönülür" demek; "iki kez %10 zam %20'dir" diye düşünmek aynı yanılgının farklı biçimleridir. Her yüzde kendi tabanına uygulanır; tabanlar farklıysa yüzdeler toplanamaz. Güvenli yol: başlangıca 100 deyin ve her adımı sırayla uygulayın.
:::

### Taban değişimi

"A, B'den %p büyüktür" ifadesinde taban B'dir. Aynı ilişki A tabanıyla söylenirse yüzde değişir:

- A, B'den %25 büyükse B, A'dan %20 küçüktür.
- A, B'den %p büyükse B, A'dan p/(100 + p) · 100 yüzde küçüktür.

:::ornek Örnek 4 — Taban değişimi
Bir mağazada A ürünü B ürününden %60 daha pahalıdır. B ürünü A ürününden yüzde kaç daha ucuzdur?

A) %37,5
B) %40
C) %60
D) %62,5
E) %30
---
B = 100 ise A = 160'tır. Fark 60, taban A = 160'tır: 60/160 = 3/8 = **%37,5**, yanıt **A**. %60 seçeneği tabanın değiştiğini fark etmeyen, %40 ise 100 − 60 hesabını yapan öğrencinin seçimidir.
:::

### Yüzde puan ve yüzde değişim

Oranların kendisi değiştiğinde iki farklı ölçü kullanılır:

- **Yüzde puan:** iki oranın düz farkı. %12'den %15'e: 3 yüzde puan artış.
- **Yüzde değişim:** farkın ilk orana bölümü. %12'den %15'e: 3/12 = %25 artış.

KPSS'de tablo-grafik yorumu sorularında bu ayrım öncüllerle sınanır.

**Sınav ipucu:** Zam-indirim sorusunda ilk iş her yüzdeyi bir çarpana çevirmektir. Çarpanları çarpıp 1'den farkını yüzdeye çevirdiğinizde, kaç adımlı olursa olsun soru tek satıra iner.

## 3. Kâr ve Zarar

### Temel kavramlar

- **Maliyet (alış fiyatı):** malın satıcıya maliyeti
- **Satış fiyatı:** malın satıldığı fiyat
- **Kâr = satış − maliyet;** satış maliyetin altındaysa fark zarardır
- **Kâr yüzdesi = kâr ÷ maliyet · 100** (aksi belirtilmedikçe taban maliyettir)
- **Etiket fiyatı:** satıcının belirlediği liste fiyatı; indirim buna uygulanır

Çarpan yöntemi burada da geçerlidir: %p kârla satış = maliyet · (1 + p/100); %p zararla satış = maliyet · (1 − p/100).

:::ornek Örnek 5 — Satıştan maliyete
Bir ürün %35 kârla 2.700 TL'ye satılmıştır. Ürünün maliyeti kaç TL'dir?

A) 1.755
B) 2.000
C) 2.025
D) 2.100
E) 2.160
---
1,35 · M = 2.700 ise M = **2.000** TL, yanıt **B**. 1.755 seçeneği 2.700'den 2.700'ün %35'ini çıkaran hatadır; kâr yüzdesinin tabanı satış değil maliyettir. Denetim: 2.000'in %35'i 700, 2.000 + 700 = 2.700.
:::

### Etiket ve indirim zinciri

Satıcı maliyete bir yüzde ekleyerek etiketi belirler, sonra etiket üzerinden indirim yapar. Gerçek kâr, iki çarpanın çarpımıyla bulunur:

gerçek satış = maliyet · (1 + eklenen/100) · (1 − indirim/100)

:::ornek Örnek 6 — Etiket ve indirim
Bir giyim mağazası etiket fiyatlarını maliyetin %40 fazlası olarak belirliyor. Sezon sonunda etiket fiyatı üzerinden %10 indirim yaptığında kâr yüzdesi kaç olur?

A) %20
B) %24
C) %30
D) %36
E) %26
---
Maliyet 100 ise etiket 140, indirimli satış 140 · 0,9 = 126'dır. Kâr yüzdesi **%26**, yanıt **E**. %30 seçeneği 40 − 10 farkını alan öğrencinin seçimidir; indirim etiket fiyatına uygulandığı için 14 birim düşer, 10 değil.
:::

### Kâr yüzdesinin tabanı: maliyet mi, satış mı?

Soru "satış fiyatının %20'si kadar kâr" derse taban satış fiyatıdır: kâr = 0,2S ve maliyet = 0,8S. Aynı kâr maliyete göre 0,2S/0,8S = %25 eder. Bir sorunun öncüllerinde bu iki yüzde birlikte sınanabilir.

:::dikkat Sık yapılan hata: %p kâr ile %p zararın birbirini götürdüğünü sanmak
Aynı satış fiyatına biri %20 kârla, diğeri %20 zararla satılan iki ürün düşünün. Zararlı ürünün maliyeti daha yüksektir (satış ÷ 0,8), kârlı ürününki daha düşüktür (satış ÷ 1,2). Toplamda her zaman zarar edilir. Aynı mantık, "önce %20 zam sonra %20 indirim fiyatı değiştirmez" yanılgısının kâr-zarar sorularındaki karşılığıdır.
:::

### Kısmi satış

Malın parçaları farklı yüzdelerle satıldığında toplam kâr yüzdesi, parça yüzdelerinin **maliyet paylarıyla ağırlıklı ortalaması**dır. Satılamayan (bozulan, çalınan) mal, satış geliri sıfır olan bir parça gibi düşünülür.

:::ornek Örnek 7 — Kısmi satış ve bozulan mal
Bir manav kilogramını 20 TL'den 300 kg elma alıyor. Elmaların 1/3'ünü %50 kârla, 1/2'sini %20 kârla satıyor; kalan elmalar bozuluyor ve satılamıyor. Manavın bu işteki kâr-zarar durumu nedir?

A) %5 zarar
B) Kâr-zarar yok
C) %5 kâr
D) %8 kâr
E) %10 kâr
---
Toplam maliyet 300 · 20 = 6.000 TL'dir.

- 100 kg, kilogramı 30 TL'den: 3.000 TL
- 150 kg, kilogramı 24 TL'den: 3.600 TL
- 50 kg bozuk: 0 TL

Toplam gelir 6.600 TL, kâr 600 TL; kâr yüzdesi 600/6.000 = **%10**, yanıt **E**. Ağırlıklı ortalamayla: (1/3)·50 + (1/2)·20 + (1/6)·(−100) = 16,67 + 10 − 16,67 = 10.
:::

### Gizli zam: miktarın azaltılması

Fiyat aynı kalıp ambalajdaki miktar azalırsa birim fiyat artar. Miktar %p azalırsa birim fiyat 1/(1 − p/100) katına çıkar.

:::ornek Örnek 8 — Ambalajda gizli zam
Bir üretici paket fiyatını değiştirmeden paketteki ürün miktarını %20 azaltıyor. Ürünün kilogram fiyatı yüzde kaç artmış olur?

A) %20
B) %25
C) %16
D) %24
E) %30
---
Paket 1 kg ve 100 TL ise kilogram fiyatı 100 TL'dir. Yeni pakette 0,8 kg ürün yine 100 TL'dir: kilogram fiyatı 100 ÷ 0,8 = 125 TL. Artış **%25**, yanıt **B**. %20 seçeneği miktardaki azalmayı fiyattaki artışla eşit sanan öğrencinin yanıtıdır; taban değiştiği için yüzde de değişir.
:::

**Sınav ipucu:** Kâr-zarar sorularında maliyeti 100 birim almak hemen her soruyu çarpma-bölmeye indirir. Soru "satış fiyatının yüzdesi" demiyorsa kâr yüzdesinin tabanı daima maliyettir; bu tek kural çeldiricilerin yarısını eler.

## 4. Karışım ve Alaşım Problemleri

### Temel ilke

Karışım oranı = madde miktarı ÷ karışımın tamamı. Payda, maddeyle çözücünün **toplamıdır**: 50 g tuz ve 200 g su karışımı %25 değil, 50/250 = %20 tuzludur.

Her karışım sorusunda üç durumdan biri vardır:

| İşlem | Değişmeyen | Değişen |
|---|---|---|
| Su ekleme | Madde miktarı | Karışım artar, oran düşer |
| Su buharlaştırma | Madde miktarı | Karışım azalır, oran yükselir |
| Madde ekleme | Su (çözücü) miktarı | Madde ve karışım birlikte artar |
| İki karışımı birleştirme | Toplam madde korunur | Oran ağırlıklı ortalama olur |

Değişmeyen bileşeni bulmak, çoğu soruyu tek bölmeye indirir.

### İki karışımı birleştirme ve kaldıraç kuralı

İki karışımın oranları r₁ ve r₂, miktarları m₁ ve m₂ ise yeni oran

r = (m₁·r₁ + m₂·r₂) / (m₁ + m₂)

ağırlıklı ortalamasıdır. **Kaldıraç kuralı:** m₁ : m₂ = (r₂ − r) : (r − r₁). Yani sonuç oran, miktarı fazla olan karışıma daha yakındır.

:::ornek Örnek 9 — Hedef orana ulaşmak
Şeker oranı %12 olan 250 g şekerli suya, şeker oranı %30 olan şekerli sudan kaç gram eklenirse karışımın şeker oranı %20 olur?

A) 150
B) 180
C) 200
D) 250
E) 300
---
Denklem: 0,12 · 250 + 0,30x = 0,20(250 + x) → 30 + 0,3x = 50 + 0,2x → x = **200**, yanıt **C**.

Kaldıraçla: 20, 12'ye 8 birim, 30'a 10 birim uzaklıktadır. Miktarlar ters oranda: %12'lik : %30'luk = 10 : 8 = 5 : 4. 250 g'a karşılık 200 g. 300 seçeneği oranı ters çeviren öğrencinin hesabıdır.
:::

:::ornek Örnek 10 — Aynı anda su ve tuz ekleme
Tuz oranı %20 olan 300 g tuzlu suya 30 g tuz ve bir miktar su eklendiğinde karışımın tuz oranı %18 oluyor. Eklenen su kaç gramdır?

A) 120
B) 150
C) 160
D) 170
E) 200
---
Başlangıçta 60 g tuz vardır; eklemeden sonra 90 g tuz olur. %18 oranında 90 g tuz içeren karışım 90 ÷ 0,18 = 500 g'dır. 300 g + 30 g tuz + x g su = 500 g → x = **170**, yanıt **D**.

Eklenen tuzu karışım kütlesine katmayı unutan öğrenci 300 + x = 500 yazar ve 200'ü bulur; bu, madde eklendiğinde paydanın da arttığını gözden kaçırmaktır.
:::

:::ornek Örnek 11 — Buharlaştırma
Tuz oranı %8 olan 500 g tuzlu sudan kaç gram su buharlaştırılırsa tuz oranı %10 olur?

A) 100
B) 80
C) 120
D) 125
E) 150
---
Tuz miktarı 500 · 0,08 = 40 g ve sabittir. %10 oranında 40 g tuz içeren karışım 400 g'dır. Buharlaşan su 500 − 400 = **100** g, yanıt **A**. 2 puanlık oran artışını doğrudan 500'ün %2'si (10 g) ya da %20'si sanmak, oranın tabanının değiştiğini görmemektir.
:::

:::dikkat Sık yapılan hata: oranları düz ortalamak ve paydayı unutmak
%10'luk ve %30'luk iki karışımı birleştirince sonuç ancak miktarlar eşitse %20 olur. Miktarlar farklıysa sonuç, kalabalık karışıma yakındır. Bir diğer yaygın hata, madde eklendiğinde paydayı artırmamaktır: tuz eklenen tuzlu suda hem tuz hem karışım büyür. Her iki hatayı önlemek için madde miktarını ve karışım miktarını ayrı ayrı yazan küçük bir tablo kullanın.
:::

### Alaşım ve ayar

Alaşımlarda metal oranları karışım gibi işlenir. Altında **ayar**, 24 birim kütlede kaç birimin saf altın olduğunu gösterir: 22 ayar altının 22/24'ü saf altındır. Farklı ayarlar birleştirildiğinde yeni ayar, kütlelerle ağırlıklı ortalamadır ve kaldıraç kuralı aynen geçerlidir.

:::ornek Örnek 12 — Ayar karışımı
18 ayar 40 g bir bileziği eritip içine kaç gram 24 ayar (saf) altın eklenirse 21 ayar altın elde edilir?

A) 20
B) 30
C) 32
D) 40
E) 60
---
18 · 40 + 24x = 21(40 + x) → 720 + 24x = 840 + 21x → 3x = 120 → x = **40**, yanıt **D**.

Kaldıraçla: 21, 18'e ve 24'e eşit uzaklıktadır (3 birim); bu yüzden kütleler eşittir. 20 seçeneği farkları yanlış oranlayan öğrencinin yanıtıdır.
:::

### Çekip yerine koyma

Saf bir sıvıdan bir kısmı alınıp yerine su konuyorsa her işlemde mevcut sıvının aynı oranı kalır. V litrelik kaptan her seferinde v litre alınıp yerine su konursa n işlem sonunda kalan saf sıvı V · (1 − v/V)ⁿ olur.

**Sınav ipucu:** Karışım sorusunda önce "ne değişmiyor?" sorusunu sorun: su eklemede madde, madde eklemede su, birleştirmede toplam madde. Ardından hedef oranla karışımın tamamını bulun ve farkı alın.

## 5. Basit Faiz

### Formül

Anapara A, yıllık faiz oranı %n ve süre t yıl ise basit faiz:

F = A · n · t / 100

- Süre ay ise: F = A · n · ay / 1200
- Süre gün ise: F = A · n · gün / 36500 (yıl 365 gün kabul edilir; soru 360 derse ona uyulur)

Dönem sonundaki toplam para (anapara + faiz) A · (1 + n·t/100)'dür. Soru "faiz" mi, "faiziyle birlikte toplam para" mı istiyor, dikkatle okunmalıdır.

:::ornek Örnek 13 — Aylık faiz
24.000 TL, yıllık %45 basit faiz oranıyla 10 ay bankada tutuluyor. Elde edilen faiz kaç TL'dir?

A) 9.000
B) 10.800
C) 7.500
D) 8.400
E) 12.000
---
F = 24.000 · 45/100 · 10/12 = 10.800 · 10/12 = **9.000** TL, yanıt **A**. 10.800 seçeneği bir yıllık faizdir; süreyi 12'ye bölmeyi unutan öğrencinin yanıtıdır.
:::

### Bilinmeyeni bulma

Formül dört büyüklük içerir; üçü verilince dördüncüsü bulunur:

- Anapara: A = 100F / (n · t)
- Oran: n = 100F / (A · t)
- Süre: t = 100F / (A · n)

Paranın iki katına çıkması "faiz = anapara" demektir: t = 100/n yıl.

:::ornek Örnek 14 — Eşit faiz için süre
Ali 30.000 TL'yi yıllık %40 basit faizle 6 aylığına yatırıyor. Veli de 30.000 TL'yi yıllık %30 basit faizle yatırıyor. Veli'nin Ali ile aynı faizi alması için parasını kaç ay bankada tutması gerekir?

A) 6
B) 7
C) 8
D) 9
E) 10
---
Ali'nin faizi 30.000 · 0,40 · 6/12 = 6.000 TL'dir. Veli için 30.000 · 0,30 · t = 6.000 → t = 2/3 yıl = **8** ay, yanıt **C**.

Kısa yol: anaparalar eşitse oran × süre çarpımları eşit olmalıdır: 40 · 6 = 30 · t → t = 8. 
:::

### Basit ve bileşik faiz

Basit faizde faiz yalnız anaparaya işler; her dönemin faizi eşittir. Bileşik faizde ise her dönemin faizi anaparaya eklenir ve sonraki dönemde faize girer: A · (1 + n/100)ᵗ. KPSS ve ALES problemlerinde aksi belirtilmedikçe basit faiz esas alınır; bileşik faiz ayrıca belirtilir.

:::ornek Örnek 15 — Basit ve bileşik faiz farkı
10.000 TL, yıllık %20 faiz oranıyla 2 yıllığına yatırılıyor. Bileşik faizle elde edilecek faiz, basit faizle elde edilecek faizden kaç TL fazladır?

A) 200
B) 300
C) 360
D) 440
E) 400
---
Basit faiz: 10.000 · 0,20 · 2 = 4.000 TL. Bileşik: 10.000 · 1,2² = 14.400 TL; faiz 4.400 TL. Fark **400** TL, yanıt **E**. Bu fark, birinci yılın faizi olan 2.000 TL'nin ikinci yılda kazandığı faizdir: 2.000 · 0,20 = 400.
:::

:::dikkat Sık yapılan hata: süre birimini dönüştürmemek
Yıllık oranla verilen faizde süre ay ya da gün ise mutlaka yıla çevrilmelidir. 9 aylık süreyi t = 9 yazan öğrenci faizi 12 kat büyük bulur; seçeneklerde bu değer çoğu zaman yer alır. Ayrıca "faiz" ile "faiziyle birlikte alınan para" farklı büyüklüklerdir; kök hangisini istiyorsa o işaretlenmelidir.
:::

**Sınav ipucu:** Faiz sorularında önce süreyi yıl cinsinden yazın, sonra formülü kurun. İki yatırımın karşılaştırıldığı sorularda anaparalar eşitse yalnız oran × süre çarpımlarını karşılaştırmak yeterlidir.

## 6. Özet Tablo

| Konu | Anahtar kural |
|---|---|
| Yüzde | a'nın %p'si = a·p/100 |
| Zam / indirim | Çarpan: (1 + p/100) / (1 − p/100) |
| Ardışık değişim | Çarpanlar çarpılır, yüzdeler toplanmaz |
| Ters yüzde | İlk değer = son değer ÷ çarpan |
| Taban değişimi | A, B'den %p büyükse B, A'dan p/(100 + p) oranında küçük |
| Yüzde puan | Oranların farkı; yüzde değişim = fark ÷ ilk oran |
| Kâr yüzdesi | Kâr ÷ maliyet (aksi belirtilmedikçe) |
| Etiket-indirim | Satış = maliyet · (1 + ek) · (1 − indirim) |
| Kısmi satış | Ağırlıklı ortalama kâr yüzdesi |
| Karışım oranı | Madde ÷ karışımın tamamı |
| Su ekleme / buharlaşma | Madde sabit |
| Madde ekleme | Çözücü sabit |
| İki karışım | Ağırlıklı ortalama; kaldıraç kuralı |
| Basit faiz | F = A·n·t/100; ay için t/12, gün için t/365 |

:::akilda Akılda kalsın
Her yüzdenin bir tabanı vardır; taban değişirse yüzde değişir. Değişimler çarpanla yazılır ve çarpılır. Kâr maliyete, indirim etikete, karışım oranı karışımın tamamına göredir. Karışımda değişmeyeni bul, faizde süreyi yıla çevir. Başlangıca 100 demek bu konudaki en güçlü araçtır.
:::

**Sınav ipucu:** Tablodaki "taban" sütununu sınavdan önce yüksek sesle tekrarlayın: zam ve indirimde eski fiyat, kârda maliyet, indirimde etiket, karışımda toplam kütle, faizde anapara. Çeldiricilerin büyük bölümü yanlış tabandan üretilir.

## 7. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### En sık karşılaşılan soru tipleri

1. **Doğrudan yüzde:** Bir sayının yüzdesi, yüzdesi verilen sayının kendisi; kesir karşılıklarıyla hızlı hesap.
2. **Ardışık zam-indirim:** Toplam değişim, ilk fiyata dönüş için gereken yüzde.
3. **Ters yüzde:** İndirimli ya da zamlı fiyattan ilk fiyatı bulma.
4. **Yüzde puan / taban:** Haber ve tablo verileriyle öncüllü yorum.
5. **Kâr-zarar:** Maliyet, satış, etiket; kâr yüzdesinin tabanı; aynı fiyata kârlı ve zararlı satış.
6. **Kısmi satış:** Malın parçaları farklı yüzdelerle; bozulan mal.
7. **Karışım:** Su ekleme, buharlaştırma, madde ekleme, iki karışım; kuruyan meyve gibi değişmeyen bileşen soruları.
8. **Alaşım:** Metal oranı ve ayar.
9. **Basit faiz:** Yıl, ay, gün; bilinmeyen anapara, oran ya da süre; iki yatırımın karşılaştırılması.

### Zaman kazandıran stratejiler

- **100 varsayımı:** İlk fiyatı ya da maliyeti 100 almak bütün yüzde zincirlerini sadeleştirir.
- **Çarpan düşüncesi:** %35 indirim = 0,65; %12 zarar = 0,88. Çarpanlar çarpıldığında sonuç doğrudan okunur.
- **Değişmeyen bileşen:** Karışımda sabit kalan miktarı bulup hedef orana bölün.
- **Kaldıraç kuralı:** İki karışım, iki fiyatlı ürün ya da iki ayarlı altın sorularında denklem kurmadan oran verir.
- **Seçenek denetimi:** Ters yüzde sorularında seçeneklerden birine yüzdeyi uygulayıp verilen sonuca ulaşılıp ulaşılmadığına bakın.

### Çalışma önerisi

- Önce kesir karşılıkları tablosunu ve çarpan yöntemini otomatikleştirin.
- Her tipte 15–20 soru çözün; özellikle taban değişimi ve kısmi satış sorularını ayrıca tekrar edin.
- Tablo-grafik yorumlama sorularında yüzde puan ve yüzde değişim ayrımını uygulayın; bu ayrım sayısal mantık sorularında da kullanılır.

**Sınav ipucu:** Yüzde problemlerinde kâğıda tek bir satır yazmak çoğu zaman yeterlidir: "100 → ×1,4 → ×0,9 → 126". Bu satırı yazmadan zihinden yüzde toplamaya başladığınız anda çeldiricinin tuzağına düşme olasılığınız yükselir.

:::dayanak Kaynak ve dayanak
Bu anlatım, ÖSYM'nin KPSS Genel Yetenek (Lisans) ve ALES sayısal bölümlerinde yer alan problemler kapsamı (yüzde, kâr-zarar, karışım, faiz) ile MEB Ortaöğretim Matematik Dersi Öğretim Programı'nın oran-orantı, yüzde hesapları ve birinci dereceden denklemlerle problem çözme içeriği esas alınarak, yerleşik matematik bilgisi doğrultusunda özgün olarak hazırlanmıştır. Faiz hesaplarında yıl 365 gün kabul edilmiştir; bir soru farklı bir kabul belirtirse ona uyulmalıdır. Sınav kapsamları yıldan yıla değişebileceğinden güncel ÖSYM kılavuzu takip edilmelidir. Bütün örnekler özgündür.
:::
