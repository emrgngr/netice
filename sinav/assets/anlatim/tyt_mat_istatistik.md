:::bilgi Bu konuda neler öğreneceksiniz?
- Veri, değişken ve istatistiksel araştırma sürecinin temel kavramları
- Aritmetik ortalama, ağırlıklı ortalama; veri ekleme, çıkarma ve hatalı veri düzeltme
- Ortanca (medyan) ve tepe değer (mod); sıklık tablosundan bu ölçüleri bulma
- Hangi merkezî eğilim ölçüsünün ne zaman kullanılacağı; uç değerin etkisi
- Açıklık, çeyrekler açıklığı, varyans ve standart sapma; standart sapmanın yorumu
- Verilere sabit ekleme ve verileri bir sayıyla çarpmanın ölçülere etkisi
- Sütun, daire, çizgi grafiği ve histogram; grafikler arası dönüşüm ve yorum
:::

## 1. Temel Kavramlar: Veri, Değişken ve Araştırma Süreci

İstatistik, bir soruya cevap aramak için veri toplama, düzenleme, özetleme ve yorumlama bilimidir. Türkiye Yüzyılı Maarif Modeli'nin matematik programında bu çalışma bir **istatistiksel araştırma süreci** olarak ele alınır: bağlamı belirleme ve araştırma sorusu sorma, veri toplama planı yapma, verileri toplama ve analize hazırlama, verileri analiz etme (tablo, grafik, merkezî eğilim ve yayılım ölçüleri) ve sonuçları yorumlama. TYT'de bu sürecin özellikle analiz ve yorum basamakları sorulur.

### Veri ve değişken türleri

Bir araştırmada gözlenen ya da ölçülen her bir değere **veri**, verinin ait olduğu özelliğe **değişken** denir. Değişkenler iki temel gruba ayrılır:

- **Nitel (kategorik) değişken:** Sayıyla değil, kategoriyle ifade edilir. Göz rengi, tutulan takım, ulaşım aracı, kan grubu bu türdendir.
- **Nicel (sayısal) değişken:** Sayıyla ifade edilir ve aritmetik işlem anlamlıdır. Nicel değişkenler de ikiye ayrılır: **kesikli** (sayılarak elde edilir: kardeş sayısı, gol sayısı) ve **sürekli** (ölçülerek elde edilir: boy, kütle, süre, sıcaklık).

Bu ayrım hangi ölçünün ve hangi grafiğin kullanılabileceğini belirler. Kategorik bir verinin ortalaması alınamaz; "en çok tercih edilen ulaşım aracı" sorusunun cevabı ancak tepe değerle verilir. Sürekli veriler ise çoğunlukla aralıklara bölünerek histogramla gösterilir.

### Ana kütle ve örneklem

Araştırmanın ilgilendiği bütün bireylerin oluşturduğu gruba **ana kütle (evren)**, ana kütleden seçilip incelenen gruba **örneklem** denir. Örneklem ana kütleyi temsil etmelidir; yalnız bir sınıfa sorulan sorunun sonucu bütün okula genellenemez. TYT'de bu bilgi daha çok "hangi sonuca ulaşılamaz?" biçimindeki yorum sorularında karşımıza çıkar.

**Sınav ipucu:** Soruda verilen değişkenin türünü ilk bakışta belirleyin. Kategorik veri varsa ortalama ve standart sapma içeren seçenekler doğrudan elenir; yalnız sıklık, oran ve tepe değer anlamlıdır.

## 2. Aritmetik Ortalama

n tane verinin **aritmetik ortalaması**, verilerin toplamının veri sayısına bölümüdür:

x̄ = (x₁ + x₂ + … + xₙ) / n

Bu tanımın sınavdaki en önemli sonucu şudur: **toplam = ortalama × veri sayısı.** Ortalama sorularının büyük çoğunluğu, ortalamayı toplama çevirip toplamlar arasındaki farka bakarak çözülür.

### Ortalamanın özellikleri

- Ortalama, en küçük veri ile en büyük veri arasındadır.
- Bütün verilerin ortalamadan farklarının toplamı sıfırdır: Σ(xᵢ − x̄) = 0. Ortalama bir "denge noktası"dır.
- Ortalamaya eşit bir veri eklenirse ya da çıkarılırsa ortalama değişmez.
- Ortalamadan büyük bir veri eklenirse ortalama artar, küçük bir veri eklenirse azalır.
- Eşit aralıklı verilerde (ardışık sayılar, aritmetik dizi) ortalama ortadaki veriye, yani ortancaya eşittir.

:::ornek Örnek 1 — Veri ekleme
Bir masada oturan 6 kişinin yaş ortalaması 15'tir. Masaya bir kişi daha oturunca yaş ortalaması 16 oluyor. Masaya yeni oturan kişi kaç yaşındadır?

A) 16
B) 17
C) 20
D) 21
E) 22
---
İlk toplam 6 · 15 = 90, yeni toplam 7 · 16 = 112'dir. Yeni kişinin yaşı 112 − 90 = 22 olur.

16 cevabı, yeni gelenin ortalamaya eşit olduğunu sanmaktan gelir; oysa ortalamaya eşit bir veri ortalamayı değiştirmezdi. 17 ise "ortalama 1 arttı, demek ki yeni kişi 1 fazla" gibi hatalı bir sezgidir. Yeni kişi, eski 6 kişinin her birine 1 yaş "dağıtıp" kendisi de 16'da kalacak kadar büyük olmalıdır: 16 + 6 · 1 = 22. **Doğru cevap: E.**
:::

### Hatalı veri düzeltme

Bir veri yanlış yazılmışsa toplamdaki hata, veri sayısına bölünerek ortalamaya yansır. Doğru değer yanlış yazılandan küçükse ortalama azalır, büyükse artar.

:::ornek Örnek 2 — Yanlış yazılan veri
15 sayının aritmetik ortalaması 40 olarak hesaplanmıştır. Sonradan sayılardan birinin 58 yerine 85 yazıldığı anlaşılıyor. Doğru ortalama kaçtır?

A) 38
B) 38,2
C) 38,8
D) 41,8
E) 42
---
Hatalı toplam 15 · 40 = 600'dür. 85 yerine 58 yazılınca toplam 85 − 58 = 27 azalır: 600 − 27 = 573. Doğru ortalama 573 / 15 = 38,2 olur.

41,8 sonucu, toplamı azaltmak yerine artırmaktan gelir. 38 ise 27'yi 15'e bölmeyi unutup yaklaşık 2 düşmekten çıkar. Kısa yol: ortalamadaki değişim 27/15 = 1,8'dir; 40 − 1,8 = 38,2. **Doğru cevap: B.**
:::

### Ağırlıklı ortalama

Farklı büyüklükteki grupların ya da farklı öneme sahip notların ortalaması **ağırlıklı ortalama** ile bulunur:

x̄ = (w₁x₁ + w₂x₂ + … + wₖxₖ) / (w₁ + w₂ + … + wₖ)

Ağırlıklar öğrenci sayısı, ders kredisi ya da yüzde olabilir. Genel ortalama her zaman grup ortalamalarının arasında yer alır ve **ağırlığı büyük olan grubun ortalamasına daha yakındır.** Bu bilgi, seçenekleri hesap yapmadan elemek için çok güçlüdür.

:::ornek Örnek 3 — Yüzdeli ağırlık
Bir derste dönem notu, yazılı sınavın %60'ı ile proje notunun %40'ı toplanarak hesaplanmaktadır. Yazılı sınavdan 70 alan bir öğrencinin dönem notunun 79 olması için proje notu kaç olmalıdır?

A) 85
B) 88
C) 90
D) 92,5
E) 95
---
Dönem notu = 0,6 · 70 + 0,4 · p = 42 + 0,4p. Bu ifade 79'a eşitlenir: 0,4p = 37 → p = 92,5.

Basit ortalama düşünen öğrenci (70 + p)/2 = 79 → p = 88 bulur; ancak ağırlıklar eşit değildir. Proje notunun ağırlığı küçük olduğundan ortalamayı 70'ten 79'a çekmek için daha yüksek bir proje notu gerekir. **Doğru cevap: D.**
:::

:::dikkat Sık yapılan hata: ortalamaların ortalaması
İki grubun ortak ortalaması, grup ortalamalarının basit ortalaması değildir. 10 kişilik grubun ortalaması 50, 30 kişilik grubun ortalaması 90 ise ortak ortalama (50 + 90)/2 = 70 değil, (10 · 50 + 30 · 90)/40 = 80'dir. Basit ortalama ancak gruplar eşit büyüklükteyse doğru sonuç verir.
:::

**Sınav ipucu:** Ortalama sorusunu gördüğünüz anda "toplam = ortalama × sayı" satırını yazın. Ekleme, çıkarma, düzeltme ve grup birleştirme sorularının hepsi bu satırdan sonra tek bir çıkarma ya da bölme işlemine dönüşür.

## 3. Ortanca (Medyan) ve Tepe Değer (Mod)

### Ortanca

Veriler küçükten büyüğe sıralandığında ortada kalan değere **ortanca** denir.

- n tek ise ortanca (n + 1)/2. sıradaki veridir.
- n çift ise ortanca n/2. ve (n/2 + 1). sıradaki verilerin ortalamasıdır.

Ortanca, verilerin yarısının ondan küçük ya da eşit, yarısının büyük ya da eşit olduğu noktadır. Sıralamadaki **yerine** bağlı olduğu için uç değerlerin büyüklüğünden etkilenmez: 3, 5, 7, 9, 11 verisinde en büyük değer 11 yerine 1100 olsa da ortanca 7 kalır.

### Sıklık tablosundan ortanca

Veriler sıklık tablosuyla verilmişse her değeri tek tek yazmak gerekmez. **Birikimli sıklık** (değerlerin sıklıklarının sırayla toplanması) hesaplanır ve ortanca sırasındaki verinin hangi değere düştüğüne bakılır.

### Tepe değer

Veri grubunda en çok tekrar eden değere **tepe değer** denir. Tepe değer:

- tek olabilir (3, 4, 4, 6 → 4),
- birden fazla olabilir (2, 2, 5, 5, 7 → 2 ve 5),
- hiç olmayabilir (bütün değerler eşit sıklıktaysa: 1, 3, 8, 9).

Tepe değer, kategorik verilerde kullanılabilen tek merkezî eğilim ölçüsüdür.

:::ornek Örnek 4 — Sıklık tablosundan ortanca ve tepe değer
Bir sınıftaki 24 öğrencinin kardeş sayıları aşağıdaki tabloda verilmiştir.

| Kardeş sayısı | Öğrenci sayısı |
|---|---|
| 0 | 4 |
| 1 | 9 |
| 2 | 6 |
| 3 | 3 |
| 4 | 2 |

Bu verilerin ortancası ile tepe değerinin toplamı kaçtır?

A) 1
B) 1,5
C) 2
D) 2,5
E) 3
---
Tepe değer, en büyük sıklığa (9) sahip değerdir: 1. (Sıklığın kendisi olan 9 tepe değer değildir.)

24 veri olduğundan ortanca 12. ve 13. verilerin ortalamasıdır. Birikimli sıklıklar: 0 için 4, 1 için 4 + 9 = 13. Demek ki 5. veriden 13. veriye kadar bütün veriler 1'dir; 12. ve 13. veri 1 olduğundan ortanca 1'dir.

Toplam 1 + 1 = 2. Ortancayı tablodaki değerlerin ortası olan 2 sanmak (5 değerin ortası) ve 2 + 1 = 3 bulmak tipik hatadır. **Doğru cevap: C.**
:::

:::ornek Örnek 5 — Kategorik veride ölçü seçimi
Bir anket şirketi 500 kişiye en çok kullandıkları ulaşım aracını (otobüs, metro, özel araç, bisiklet, yürüyüş) sormuştur. Bu verileri özetlemek için aşağıdakilerden hangisi kullanılabilir?

A) Aritmetik ortalama
B) Ortanca
C) Tepe değer
D) Standart sapma
E) Açıklık
---
Ulaşım aracı kategorik (nitel) bir değişkendir; "otobüs + metro" gibi bir toplama ya da "metroyla otobüs arasındaki fark" gibi bir çıkarma anlamsızdır. Bu yüzden ortalama, standart sapma ve açıklık hesaplanamaz. Kategoriler doğal bir sıraya sahip olmadığından ortanca da anlamlı değildir. En çok seçilen kategori, yani tepe değer, kullanılabilecek tek ölçüdür. **Doğru cevap: C.**
:::

**Sınav ipucu:** Ortanca sorularında ilk iş sıralamaktır; soruda "küçükten büyüğe sıralanmış" denmiyorsa listenin ortasındaki sayıyı asla doğrudan almayın. Sıklık tablosunda tepe değer, sıklığı en büyük olan **değerdir**, sıklık sayısı değildir.

## 4. Hangi Ölçü Ne Zaman? Uç Değerin Etkisi

Diğer verilerden çok uzak bir değere **uç değer (aykırı değer)** denir. Uç değer aritmetik ortalamayı kendine doğru çeker; ortanca ve tepe değer ise neredeyse hiç etkilenmez.

| Ölçü | Bütün verileri kullanır mı? | Uç değerden etkilenir mi? |
|---|---|---|
| Aritmetik ortalama | Evet | Çok etkilenir |
| Ortanca | Hayır, sıralamaya bakar | Etkilenmez |
| Tepe değer | Hayır, sıklığa bakar | Etkilenmez |

Dağılımın biçimi de ölçüler arasındaki sıralamayı belirler:

- **Simetrik dağılım:** ortalama ≈ ortanca ≈ tepe değer.
- **Sağa çarpık dağılım** (sağda büyük uç değerler; gelir dağılımı gibi): tepe değer < ortanca < ortalama.
- **Sola çarpık dağılım** (solda küçük uç değerler; kolay bir sınavın puanları gibi): ortalama < ortanca < tepe değer.

:::ornek Örnek 6 — Uç değer yorumu
Küçük bir şirketteki beş çalışanın aylık maaşları (bin TL) 20, 22, 24, 25 ve 159'dur. Buna göre aşağıdakilerden hangisi doğrudur?

A) Ortalama maaş 24 bin TL'dir.
B) Ortanca maaş, ortalama maaştan büyüktür.
C) Ortalama maaş 50 bin TL'dir ve çalışanların çoğunun maaşını temsil etmez.
D) 159 değeri çıkarılırsa ortanca değişmez.
E) Bu veri grubunun tepe değeri 159'dur.
---
Toplam 20 + 22 + 24 + 25 + 159 = 250, ortalama 250/5 = 50 bin TL'dir. Beş çalışandan dördü 25 bin TL ve altında kazandığı için ortalama onları temsil etmez; C doğrudur.

24 ortancadır, ortalama değildir; ortanca (24) ortalamadan (50) küçüktür. 159 çıkarılırsa dört veri kalır ve ortanca (22 + 24)/2 = 23 olur; ortanca değişir. Her değer bir kez geçtiğinden tepe değer yoktur. **Doğru cevap: C.**
:::

**Sınav ipucu:** "Bu verileri en iyi temsil eden ölçü" sorularında önce uç değer arayın. Uç değer varsa ortanca; veri kategorikse tepe değer; veriler dengeli ve uç değersizse aritmetik ortalama doğru seçimdir.

## 5. Yayılım Ölçüleri: Açıklık ve Çeyrekler Açıklığı

Merkezî eğilim ölçüleri verilerin "nerede toplandığını", yayılım ölçüleri ise "ne kadar dağıldığını" anlatır. Ortalamaları aynı olan iki grup çok farklı dağılımlara sahip olabilir: 50, 50, 50 ile 0, 50, 100 gruplarının ortalaması 50'dir ama ikinci grup çok daha dağınıktır.

### Açıklık

**Açıklık = en büyük veri − en küçük veri.** Hesaplaması en kolay yayılım ölçüsüdür; ancak yalnız iki veriye baktığı için uç değerlerden çok etkilenir. Negatif verilerde işaretlere dikkat edilmelidir: en büyük 9, en küçük −6 ise açıklık 9 − (−6) = 15'tir.

### Çeyrekler ve çeyrekler açıklığı

Sıralı veri ortancayla iki yarıya ayrılır. Alt yarının ortancasına **alt çeyrek (Q₁)**, üst yarının ortancasına **üst çeyrek (Q₃)** denir. Verilerin yaklaşık %25'i Q₁'in altında, %25'i Q₃'ün üstündedir. **Çeyrekler açıklığı = Q₃ − Q₁**, verilerin orta %50'lik kısmının yayılımıdır ve uç değerlerden etkilenmez.

Tek sayıda veride ortanca, alt ve üst yarılara katılmaz (ders kitaplarında yaygın uygulama budur; soru farklı bir kural belirtirse ona uyulur). Bazı kaynaklarda en küçük değer, Q₁, ortanca, Q₃ ve en büyük değerden oluşan beş sayılı özet bir **kutu grafiği** ile gösterilir; kutunun uzunluğu çeyrekler açıklığını verir.

:::ornek Örnek 7 — Çift sayıda veride çeyrekler
4, 6, 9, 11, 14, 15, 18, 23 veri grubunun açıklığı ile çeyrekler açıklığının farkı kaçtır?

A) 7
B) 9
C) 10
D) 12
E) 19
---
Açıklık: 23 − 4 = 19.

8 veri olduğundan ortanca (11 + 14)/2 = 12,5'tir. Alt yarı 4, 6, 9, 11; ortancası (6 + 9)/2 = 7,5 = Q₁. Üst yarı 14, 15, 18, 23; ortancası (15 + 18)/2 = 16,5 = Q₃. Çeyrekler açıklığı 16,5 − 7,5 = 9'dur.

Fark 19 − 9 = 10. 19'u işaretlemek yalnız açıklığı, 9'u işaretlemek yalnız çeyrekler açıklığını vermektir; kök farkı sormaktadır. **Doğru cevap: C.**
:::

**Sınav ipucu:** Açıklık sorusunda bilinmeyen bir veri varsa iki durumu ayrı ayrı inceleyin: bilinmeyen en küçük veri olabilir ya da en büyük veri olabilir. Tek durum bulup durmak, "alabileceği değerlerin toplamı" sorularında en sık kaybedilen puandır.

## 6. Varyans ve Standart Sapma

**Standart sapma**, verilerin aritmetik ortalamadan ortalama olarak ne kadar uzaklaştığını gösteren yayılım ölçüsüdür. Ortaöğretim programında örneklem için kullanılan formül şöyledir:

s = √( Σ(xᵢ − x̄)² / (n − 1) )

Karekökün içindeki ifadeye **varyans** denir. Hesap adımları:

1. Aritmetik ortalama (x̄) bulunur.
2. Her verinin ortalamadan farkı (xᵢ − x̄) yazılır. Bu farkların toplamı her zaman 0'dır; kontrol için kullanılabilir.
3. Farkların kareleri alınır ve toplanır.
4. Toplam (n − 1)'e bölünür: varyans.
5. Varyansın karekökü alınır: standart sapma.

Farkların karesinin alınmasının nedeni, pozitif ve negatif farkların birbirini götürmesini engellemektir. Bazı kaynaklar ana kütle için paydaya n yazar; TYT'de formül soruda verilmezse yorumsal soru beklenir, hesap gerekiyorsa genellikle formül de verilir.

:::ornek Örnek 8 — Standart sapma hesabı
5, 7, 7, 9, 12 veri grubunun standart sapması s = √( Σ(xᵢ − x̄)² / (n − 1) ) formülüyle hesaplanırsa sonuç kaç olur?

A) √5
B) √6
C) √7
D) 2√2
E) 3
---
Ortalama: (5 + 7 + 7 + 9 + 12)/5 = 40/5 = 8.

Farklar: −3, −1, −1, 1, 4 (toplamları 0 ✓). Kareleri: 9, 1, 1, 1, 16; toplam 28.

Varyans: 28 / (5 − 1) = 7. Standart sapma: √7.

Paydaya 5 yazan öğrenci 28/5 = 5,6 bulur ve hiçbir seçeneğe ulaşamaz ya da yuvarlayıp yanlış seçeneğe gider; varyansı (7) standart sapma sanmak da sık rastlanan bir hatadır. **Doğru cevap: C.**
:::

### Standart sapmanın yorumu

TYT'de standart sapma çoğunlukla **hesaplatılmadan yorumlatılır**:

- Standart sapma hiçbir zaman negatif değildir.
- Bütün veriler eşitse standart sapma 0'dır; tersine, standart sapma 0 ise bütün veriler eşittir.
- Ortalamaları eşit iki grupta standart sapması küçük olan grup daha **homojen (tutarlı, istikrarlı)**, büyük olan daha **heterojendir**.
- Ortalamaya eşit bir veri eklemek standart sapmayı küçültür; ortalamadan çok uzak bir veri eklemek büyütür.

:::ornek Örnek 9 — Yorumsal karşılaştırma
Üç fabrikada üretilen 5'er cıvatanın uzunlukları (mm) aşağıda verilmiştir.

| Fabrika | Uzunluklar |
|---|---|
| P | 48, 49, 50, 51, 52 |
| R | 30, 40, 50, 60, 70 |
| S | 50, 50, 50, 50, 50 |

Buna göre:

I. Üç fabrikanın ortalama cıvata uzunluğu eşittir.
II. Standart sapması en büyük fabrika R'dir.
III. Üretimi en tutarlı fabrika P'dir.

ifadelerinden hangileri doğrudur?

A) Yalnız I
B) Yalnız II
C) I ve II
D) II ve III
E) I, II ve III
---
Her fabrikada toplam 250, ortalama 50 mm'dir; I doğrudur. R'deki değerler ortalamadan 20 mm'ye kadar uzaklaşır, P'dekiler en fazla 2 mm uzaklaşır; standart sapması en büyük olan R'dir, II doğrudur. S'nin bütün cıvataları 50 mm olduğundan standart sapması 0'dır ve en tutarlı fabrika S'dir; III yanlıştır. Hiç hesap yapmadan yalnız sapmaların büyüklüğüne bakarak karar verilebilir. **Doğru cevap: C.**
:::

:::dikkat Sık yapılan hata: büyük standart sapma = yüksek başarı
Standart sapma verilerin konumunu değil dağınıklığını anlatır. Standart sapması büyük bir sınıfın "daha başarılı" ya da "daha başarısız" olduğu söylenemez; yalnız puanlarının birbirinden daha farklı olduğu söylenebilir. Başarı karşılaştırması ortalama, ortanca gibi merkezî eğilim ölçüleriyle yapılır.
:::

**Sınav ipucu:** Standart sapma sorusunda formül verilmemişse büyük olasılıkla hesap istenmiyordur. Verilerin ortalamaya uzaklıklarına göz atarak "hangisi daha dağınık?" sorusunu cevaplayın.

## 7. Verilere Uygulanan Dönüşümlerin Etkisi

Bir veri grubunun her elemanına aynı işlem uygulandığında ölçülerin nasıl değiştiğini bilmek, uzun hesapları tek satıra indirir.

| İşlem | Ortalama, ortanca, mod | Açıklık, çeyrekler açıklığı, standart sapma |
|---|---|---|
| Her veriye c eklemek | c artar | Değişmez |
| Her veriden c çıkarmak | c azalır | Değişmez |
| Her veriyi k ile çarpmak (k > 0) | k katına çıkar | k katına çıkar |
| Her veriyi k ile çarpıp c eklemek | k · ölçü + c | k · ölçü |

Varyans, standart sapmanın karesi olduğu için k ile çarpmada **k²** katına çıkar. k negatifse yayılım ölçüleri ∣k∣ katına çıkar; çünkü uzaklıklar negatif olamaz.

:::ornek Örnek 10 — Doğrusal dönüşüm
Ortalaması 12, ortancası 11, açıklığı 8 ve standart sapması 2 olan bir veri grubundaki her sayı 3 ile çarpılıp 4 çıkarılıyor. Yeni veri grubunun aritmetik ortalaması ile standart sapmasının toplamı kaçtır?

A) 30
B) 34
C) 36
D) 38
E) 42
---
Yeni ortalama: 3 · 12 − 4 = 32. Yeni standart sapma: 3 · 2 = 6 (çıkarılan 4 yayılımı etkilemez). Toplam 32 + 6 = 38.

Standart sapmaya da −4 uygulayan öğrenci 3 · 2 − 4 = 2 bulur ve toplamı 34 yapar. Açıklık ve ortanca soruda çeldirici olarak verilmiştir; yeni açıklık 24, yeni ortanca 29 olur ama kök bunları sormamaktadır. **Doğru cevap: D.**
:::

**Sınav ipucu:** "Her veriye … eklenirse" ifadesini gördüğünüzde yayılım ölçülerinin değişmeyeceğini hemen not edin; öncüllü sorularda bu bilgi çoğu zaman iki öncülü birden eler.

## 8. Verilerin Grafikle Gösterimi

### Sütun grafiği

Kategorileri ya da kesikli verileri karşılaştırmak için kullanılır. Yatay eksende kategoriler, dikey eksende sıklıklar bulunur; sütunlar eşit genişlikte ve aralıklıdır. Okurken önce dikey eksenin **ölçeğine** (her çizginin kaç birim olduğuna) ve eksenin **sıfırdan başlayıp başlamadığına** bakılır. Sıfırdan başlamayan eksen farkları olduğundan büyük gösterir.

### Daire grafiği

Bir bütünün parçalarının oranlarını gösterir. Her dilimin merkez açısı payıyla orantılıdır:

dilim açısı = (dilim miktarı / toplam) · 360°

Pratik eşdeğerler: %1 = 3,6°, %10 = 36°, %25 = 90°, %50 = 180°. Bir dilimin hem açısı hem miktarı biliniyorsa **1°'lik miktar** bulunur ve diğer bütün dilimler bununla hesaplanır.

:::ornek Örnek 11 — Bilinmeyen açılı daire grafiği
540 öğrencinin en sevdiği dersi gösteren bir daire grafiğinde Fen dilimi 100°, Matematik dilimi 140°'dir. Türkçe dilimi x°, Tarih dilimi 2x° olduğuna göre Tarih dersini seçen kaç öğrenci vardır?

A) 60
B) 80
C) 100
D) 120
E) 150
---
Açılar toplamı 360° olmalıdır: 100 + 140 + x + 2x = 360 → 3x = 120 → x = 40. Tarih dilimi 2x = 80°'dir.

Öğrenci sayısı 540 · 80/360 = 120. Kısa yol: 360° 540 öğrenciye karşılık geldiğinden 1° = 1,5 öğrenci; 80 · 1,5 = 120.

80 cevabı açıyı doğrudan öğrenci sayısı sanmaktan, 60 cevabı ise Türkçe dilimini hesaplamaktan gelir (40 · 1,5 = 60). **Doğru cevap: D.**
:::

:::ornek Örnek 12 — Sütundan daireye dönüşüm
Bir anketin sonuçları sütun grafiğinde K: 24, L: 36, M: 30, N: 30 kişi olarak verilmiştir. Bu veriler daire grafiğine dönüştürülürse L diliminin merkez açısı kaç derece olur?

A) 90
B) 96
C) 100
D) 108
E) 120
---
Toplam 24 + 36 + 30 + 30 = 120 kişidir. 360°/120 = 3° olduğundan her kişi 3°'lik yer kaplar. L dilimi 36 · 3 = 108°'dir.

120° cevabı, dört kategoriyi eşit sanıp 360'ı 3'e bölmek ya da M ile N'yi birleştirip yanlış toplamak gibi hatalardan doğar. 90° ise dört dilimin eşit (360/4) olduğunu varsaymaktır. **Doğru cevap: D.**
:::

### Çizgi grafiği

Bir niceliğin **zaman içindeki değişimini** gösterir. Yatay eksende zaman, dikey eksende değer bulunur; ardışık noktalar doğru parçalarıyla birleştirilir. Çizginin dikliği değişimin hızını gösterir: en dik yükselen parça en büyük artışı, yatay parça değişmeyen değeri gösterir. İki çizgi aynı grafikte verilirse aralarındaki dikey uzaklık iki seri arasındaki farktır; çizgilerin kesiştiği yerde sıralama değişir.

:::ornek Örnek 13 — Çizgi grafiğinde ortalama değişim
Bir ürünün altı aylık fiyatı (TL) çizgi grafiğinde gösterilmiştir.

| Ay | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---|---|---|---|---|---|
| Fiyat | 50 | 55 | 55 | 65 | 60 | 75 |

Buna göre aşağıdakilerden hangisi yanlıştır?

A) Fiyat 2. aydan 3. aya değişmemiştir.
B) Fiyat yalnız bir ayda düşmüştür.
C) Fiyatın en çok arttığı geçiş 5. aydan 6. aya geçiştir.
D) 1. aydan 6. aya fiyat aylık ortalama 5 TL artmıştır.
E) Altı ayın fiyat ortalaması 61 TL'dir.
---
Ardışık değişimler: +5, 0, +10, −5, +15. Fiyat 2.–3. ay arasında sabittir (A doğru), yalnız 4.–5. ay arasında düşmüştür (B doğru), en büyük artış +15 ile 5.–6. ay arasındadır (C doğru). İlk aydan son aya 5 aralıkta 25 TL artış vardır; aylık ortalama 25/5 = 5 TL'dir (D doğru).

Altı ayın toplamı 50 + 55 + 55 + 65 + 60 + 75 = 360, ortalama 360/6 = 60 TL'dir; 61 değildir. E yanlıştır. Aralık sayısını 6 alıp 25/6 hesaplayan öğrenci D'yi yanlış sanabilir. **Doğru cevap: E.**
:::

### Histogram

**Sürekli** verilerin (boy, süre, kütle) eşit genişlikteki aralıklara (gruplara) göre sıklığını gösterir. Sütunlar arasında boşluk bırakılmaz; çünkü aralıklar kesintisizdir. Histogram oluşturmak için açıklık bulunur, grup sayısına bölünerek grup genişliği belirlenir (genellikle yukarı yuvarlanır) ve her aralığa düşen veri sayılır. En yüksek sütunun aralığına **tepe sınıf** denir.

:::ornek Örnek 14 — Histogram yorumu
Bir okuldaki 40 öğrencinin boy uzunlukları histogramla gösterilmiştir.

| Boy aralığı (cm) | Öğrenci sayısı |
|---|---|
| 150–155 | 3 |
| 155–160 | 7 |
| 160–165 | 10 |
| 165–170 | 12 |
| 170–175 | 8 |

Aralıkların alt sınırı dahil, üst sınırı hariç olduğuna göre boyu 160 cm ve üzerinde olan öğrencilerin oranı yüzde kaçtır?

A) %60
B) %65
C) %70
D) %75
E) %80
---
160 cm ve üzeri üç aralıktadır: 10 + 12 + 8 = 30 öğrenci. Oran 30/40 = 0,75 yani %75'tir.

%70 cevabı, son iki aralığı (20 öğrenci) toplayıp 160–165 aralığını unutarak yanlış bir paydaya bölmekten; %80 ise ilk aralığı dışarıda bırakıp 37'yi esas almaktan gelebilir. Tepe sınıf 165–170 aralığıdır, ancak kök bunu sormamaktadır. **Doğru cevap: D.**
:::

:::dikkat Sık yapılan hata: daire grafiğinde açıyı yüzde sanmak
Daire grafiğinde 72°'lik dilim %72 değil, 72/360 = %20'dir. Ayrıca iki ayrı daire grafiğinde aynı açı, toplamlar farklıysa farklı miktarlar gösterir: 600 kişilik ankette 90° 150 kişi, 800 kişilik ankette 200 kişidir. Grafikler arası karşılaştırmada her zaman miktara çevirerek düşünün.
:::

### Uygun grafik seçimi

| Amaç | Uygun grafik |
|---|---|
| Kategorileri karşılaştırmak | Sütun grafiği |
| Bütünün parçalara dağılımı | Daire grafiği |
| Zamana bağlı değişim, eğilim | Çizgi grafiği |
| Sürekli verinin aralıklara dağılımı | Histogram |
| Dağılımın beş sayılı özeti | Kutu grafiği |

**Sınav ipucu:** Grafik sorularında önce grafiği tabloya çevirin (her kategorinin sayısal değerini yazın). Yorum sorularının çoğu, bu tablo üzerinde toplam, fark ve oran hesaplamaktan ibarettir.

## 9. Karışık Uygulamalar

Bu bölümdeki örnekler, TYT'de birden fazla kavramın tek soruda birleştiği türdendir.

:::ornek Örnek 15 — Öncüllü karışık yorum
7 farklı tam sayıdan oluşan bir veri grubunun en küçük elemanı 1 azaltılıyor. Buna göre:

I. Aritmetik ortalama azalır.
II. Ortanca değişmez.
III. Açıklık 1 artar.

ifadelerinden hangileri kesinlikle doğrudur?

A) Yalnız I
B) Yalnız II
C) I ve III
D) II ve III
E) I, II ve III
---
Toplam 1 azaldığı için ortalama 1/7 azalır; I doğrudur. En küçük eleman azaltıldığında yine en küçük kalır ve sıralamadaki yerleri değişmez; ortanca (4. eleman) aynı kalır, II doğrudur. En büyük eleman değişmediği hâlde en küçük eleman 1 azaldığı için açıklık 1 artar; III doğrudur.

Örnek 15'i, en büyük sayının 2 katına çıkarıldığı durumdan ayırın: çarpma işleminde sonuç sayının işaretine bağlıdır, 1 azaltmada ise her durumda aynıdır. **Doğru cevap: E.**
:::

:::ornek Örnek 16 — Ortalama ve ortanca birlikte
Birbirinden farklı beş pozitif tam sayının ortalaması 12, ortancası 10'dur. Bu sayıların en büyüğü en çok kaç olabilir?

A) 33
B) 35
C) 36
D) 38
E) 39
---
Toplam 5 · 12 = 60'tır. En büyük sayıyı büyütmek için diğerleri olabildiğince küçük seçilir: ortancanın altındaki iki farklı pozitif tam sayı 1 ve 2, ortanca 10, ortancanın üstündeki ilk sayı 11'dir. En büyük sayı 60 − (1 + 2 + 10 + 11) = 36 olur.

38 çeldiricisi, sayıların doğal sayı olduğu durumu (en küçük ikisi 0 ve 1) düşünmekten gelir; kökteki "pozitif" kelimesi 0'ı dışarıda bırakır. 39 ise "farklı" koşulunu unutup ortancanın üstündeki sayıyı 10 almaktan doğar. **Doğru cevap: C.**
:::

**Sınav ipucu:** "En çok / en az kaç olabilir?" sorularında diğer verileri koşulların izin verdiği en uç değerlere çekin; "farklı", "pozitif", "doğal sayı" kelimelerinin altını çizin.

## 10. Özet Tablo

| Kavram | Tanım / formül | Sınavdaki kilit nokta |
|---|---|---|
| Aritmetik ortalama | Toplam / n | Toplam = ortalama × n |
| Ağırlıklı ortalama | Σwᵢxᵢ / Σwᵢ | Kalabalık gruba yakındır |
| Ortanca | Sıralı verinin ortası | Önce sırala; uç değere dayanıklı |
| Tepe değer | En sık tekrar eden | Birden çok ya da hiç olmayabilir |
| Açıklık | En büyük − en küçük | Negatif verilere dikkat |
| Çeyrekler açıklığı | Q₃ − Q₁ | Orta %50'nin yayılımı |
| Varyans | Σ(xᵢ − x̄)² / (n − 1) | ×k ile k² katına çıkar |
| Standart sapma | √varyans | ≥ 0; küçükse tutarlı |
| Daire grafiği | Açı = pay · 360° | %1 = 3,6° |
| Çizgi grafiği | Zamana bağlı değişim | Diklik = değişim hızı |

:::akilda Akılda kalsın
Ortalama toplamın paylaştırılmasıdır; ortanca sıranın ortasıdır; tepe değer en kalabalık değerdir. Uç değer yalnız ortalamayı çeker. Yayılım ölçüleri sabit eklemeye kayıtsız, çarpmaya duyarlıdır. Standart sapma negatif olamaz ve sıfırsa bütün veriler eşittir. Daire grafiğinde açı yüzde değildir; önce 360'a bölün.
:::

**Sınav ipucu:** Özet tablodaki "kilit nokta" sütununu soru çözerken kontrol listesi olarak kullanın; TYT istatistik sorularındaki çeldiricilerin büyük kısmı bu sütundaki bir kuralın ihmal edilmesine dayanır.

## 11. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### Sık karşılaşılan soru tipleri

1. **Ortalama değişimi:** Veri ekleme, çıkarma, hatalı veri düzeltme. Strateji: eski ve yeni toplamı yazmak.
2. **Ağırlıklı ortalama ve oran bulma:** Grup ortalamaları ve genel ortalamadan grup büyüklüklerinin oranını bulma. Strateji: grup büyüklükleri, genel ortalamaya uzaklıklarla ters orantılıdır. Örneğin erkeklerin ortalaması 60, kızların 75 ve genel ortalama 69 ise uzaklıklar erkeklerde 9, kızlarda 6'dır; erkek : kız = 6 : 9 olur ve genel ortalamaya yakın olan kızlar daha kalabalıktır.
3. **Ortanca ve mod sıklık tablosunda:** Birikimli sıklık.
4. **Bilinmeyenli veri:** Ortanca ya da açıklık koşulundan bilinmeyeni bulma; birden fazla durum olabileceğini unutmamak.
5. **Standart sapma yorumu:** Ortalaması eşit grupların tutarlılık karşılaştırması; dönüşüm etkisi.
6. **Öncüllü "kesinlikle doğrudur" soruları:** Her öncül için karşı örnek arayın; negatif sayı ve eşit veri durumları sık kullanılan karşı örneklerdir.
7. **Grafik okuma ve dönüşüm:** Daire–sütun dönüşümü, çizgi grafiğinde artış hızı, histogramda oran.

### Zaman kazandıran stratejiler

- Grafik ve tablo sorularında değerleri önce kenara düz bir liste olarak yazın.
- Seçenekleri ağırlıklı ortalama sezgisiyle eleyin: genel ortalama grup ortalamalarının arasında ve kalabalık gruba yakın olmalıdır.
- Standart sapma soruları için formüle hemen dalmayın; yorumla çözülüp çözülmediğine bakın.
- "En az / en çok" sorularında diğer değişkenleri koşulların sınırına itin.

:::dikkat Sık yapılan hata: sıklık ile değeri karıştırmak
Sıklık tablolarında öğrenciler sık sık sıklık sütununun ortalamasını ya da ortancasını hesaplar. Ortalama için değer × sıklık çarpımlarının toplamı toplam sıklığa bölünür; ortanca ve tepe değer her zaman **değer** sütunundan okunur.
:::

**Sınav ipucu:** TYT'de istatistik soruları genellikle bir ya da iki işlemlik ama dikkat isteyen sorulardır. Hızlı çözebildiğiniz bu soruları sınavın başında cevaplayıp zamanınızı uzun problemlere ayırın; yine de sıralama ve negatif işaret kontrolünü ihmal etmeyin.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Ortaöğretim Matematik Dersi Öğretim Programı'nın veri ve istatistik içeriği (merkezî eğilim ve yayılım ölçüleri, verilerin grafikle gösterimi), 2024'ten itibaren uygulanan Türkiye Yüzyılı Maarif Modeli'nin istatistiksel araştırma süreci yaklaşımı ve ÖSYM YKS TYT Matematik testi kapsamı esas alınarak özgün olarak hazırlanmıştır. Standart sapma formülünde ders kitaplarında yaygın olan n − 1 paydası kullanılmıştır; bazı kaynaklar ana kütle için n paydasını kullanır. Çeyreklerin bulunmasında farklı kaynaklar farklı yöntemler önerebilir; soru yöntemi belirtiyorsa ona uyulmalıdır. Örneklerin tamamı özgündür ve sonuçlar hesapla doğrulanmıştır.
:::
