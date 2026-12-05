:::bilgi Bu konuda neler öğreneceksiniz?
- Küme kavramı, gösterim biçimleri, boş küme, evrensel küme, eşit ve denk kümeler
- Alt küme, öz alt küme; alt küme sayısı ve belirli elemanları içeren alt küme sayısı
- Birleşim, kesişim, fark ve tümleme işlemleri; De Morgan kuralları
- İki ve üç kümede eleman sayısı formülleri; Venn şemasıyla "yalnız", "en az", "hiçbiri" problemleri
- Kartezyen çarpım
- Sayma: toplama ve çarpma ilkeleri, faktöriyel, permütasyon, tekrarlı ve dairesel permütasyon, kombinasyon
- Koşullu sayma: yan yana olma, olmama, rakam problemleri, "en az bir" seçimleri
- Olasılık: örnek uzay, olay, temel olasılık, tümleyen, birleşim, bağımsız olaylar, iadeli ve iadesiz çekiliş, koşullu olasılık
:::

## 1. Kümelerde Temel Kavramlar

### Küme ve eleman

Ortak bir özellikle **iyi tanımlanmış** nesneler topluluğuna **küme** denir. "İyi tanımlanmış" ifadesi, bir nesnenin kümeye ait olup olmadığının kişiden kişiye değişmeden kesin olarak belirlenebilmesi anlamına gelir. "Türkiye'nin komşu ülkeleri" bir küme belirtir; "dünyanın en güzel şehirleri" ise belirtmez, çünkü güzellik kişiye göre değişir.

Kümeler genellikle büyük harflerle (A, B, C), elemanları küçük harf ya da sayılarla gösterilir. a, A'nın elemanıysa **a ∈ A**, değilse **a ∉ A** yazılır. Bir kümenin eleman sayısı **s(A)** ile gösterilir. Bir kümede aynı eleman birden çok kez yazılsa da **bir kez** sayılır ve elemanların sırası önemsizdir: {1, 2, 2, 3} = {3, 1, 2}, eleman sayısı 3'tür.

### Gösterim biçimleri

- **Liste yöntemi:** Elemanlar küme parantezi içinde virgülle yazılır: A = {2, 3, 5, 7}.
- **Ortak özellik yöntemi:** A = {x | x, 10'dan küçük asal sayı}. Dikey çizgi "öyle ki" diye okunur.
- **Venn şeması:** Kümeler kapalı eğrilerle, elemanlar içlerine nokta ile gösterilir.

### Özel kümeler ve ilişkiler

- **Boş küme:** Hiç elemanı olmayan küme; **∅** ya da { } ile gösterilir. {∅} ise boş küme değildir; tek elemanlı bir kümedir.
- **Evrensel küme (E):** Üzerinde çalışılan bütün elemanları içeren kümedir.
- **Eşit kümeler:** Aynı elemanlardan oluşan kümeler (A = B).
- **Denk kümeler:** Eleman sayıları eşit olan kümeler (A ≡ B). Eşit kümeler denktir; denk kümeler eşit olmayabilir: {1, 2} ile {a, b} denktir ama eşit değildir.
- **Sonlu ve sonsuz kümeler:** Doğal sayılar kümesi sonsuz, bir sınıftaki öğrenciler kümesi sonludur.

## 2. Alt Küme

### Tanım

A'nın her elemanı B'nin de elemanıysa A, B'nin **alt kümesidir**: **A ⊂ B** (bazı kaynaklarda A ⊆ B). Özellikler:

- Her küme kendisinin alt kümesidir: A ⊂ A.
- Boş küme her kümenin alt kümesidir: ∅ ⊂ A.
- A ⊂ B ve B ⊂ A ise A = B'dir.
- A ⊂ B ve B ⊂ C ise A ⊂ C'dir (geçişme).

Bir kümenin kendisi dışındaki alt kümelerine **öz alt küme** denir.

### Alt küme sayıları

n elemanlı bir küme için:

- **Alt küme sayısı = 2ⁿ** (her eleman için "alınır" ya da "alınmaz" olmak üzere 2 seçenek vardır; seçimler çarpılır.)
- **Öz alt küme sayısı = 2ⁿ − 1**
- **r elemanlı alt küme sayısı = C(n, r)** (kombinasyon; aşağıda ayrıntılı işlenmiştir)
- **Belirli k elemanı içeren** ya da **belirli k elemanı içermeyen** alt küme sayısı = **2ⁿ⁻ᵏ** (bu k elemanın durumu kesinleşmiştir; geriye kalan n − k eleman serbesttir.)
- "**En az bir** belirli elemanı içeren" alt küme sayısı = 2ⁿ − 2ⁿ⁻ᵏ (tümü eksi hiçbirini içermeyenler).

Örneğin 4 elemanlı bir kümenin 2⁴ = 16 alt kümesi, 15 öz alt kümesi, C(4, 2) = 6 tane iki elemanlı alt kümesi vardır. 0, 1, 2, 3 ve 4 elemanlı alt küme sayıları 1 + 4 + 6 + 4 + 1 = 16'yı verir.

:::ornek Örnek 1 — Koşullu alt küme sayısı
A = {1, 2, 3, 4, 5, 6} kümesinin alt kümelerinden kaç tanesinde 1 bulunur ama 2 bulunmaz?

A) 8
B) 16
C) 32
D) 48
E) 64
---
**1. adım:** 1 ve 2'nin durumu kesinleşmiştir (1 var, 2 yok). Serbest kalan elemanlar 3, 4, 5, 6.

**2. adım:** Serbest 4 elemanın her biri alınabilir ya da alınmayabilir: 2⁴ = 16.

**Kontrol:** A'nın 64 alt kümesi vardır. 1'in var/yok ve 2'nin var/yok durumları dört eşit gruba ayrılır (her biri 16) ✓. C seçeneği yalnızca "1 bulunur" koşulunu uygulayanın sonucudur. **Doğru cevap: B.**
:::

:::ornek Örnek 2 — Eleman eklenince alt küme sayısı
Bir kümeye 2 yeni eleman eklendiğinde alt küme sayısı 96 artıyor. Kümenin başlangıçtaki eleman sayısı kaçtır?

A) 4
B) 5
C) 6
D) 7
E) 8
---
**1. adım:** Başlangıçta n eleman varsa alt küme sayısı 2ⁿ, sonra 2ⁿ⁺².

**2. adım:** 2ⁿ⁺² − 2ⁿ = 4 · 2ⁿ − 2ⁿ = 3 · 2ⁿ = 96 → 2ⁿ = 32 → n = 5.

**Kontrol:** 5 elemanlı kümenin 32, 7 elemanlı kümenin 128 alt kümesi vardır; 128 − 32 = 96 ✓. D seçeneği son durumdaki eleman sayısıdır. **Doğru cevap: B.**
:::

## 3. Küme İşlemleri

### Birleşim, kesişim, fark, tümleyen

| İşlem | Tanım | Gösterim |
|---|---|---|
| Birleşim | A'da ya da B'de olanlar | A ∪ B |
| Kesişim | Hem A'da hem B'de olanlar | A ∩ B |
| Fark | A'da olup B'de olmayanlar | A − B (A \ B) |
| Tümleyen | Evrensel kümede olup A'da olmayanlar | A′ = E − A |

Kesişimi boş olan kümelere **ayrık kümeler** denir. Fark işlemi değişme özelliğine sahip değildir: A − B ile B − A genellikle farklıdır. A − B = A ∩ B′ eşitliği fark işlemini kesişim ve tümleyenle ifade eder.

### Temel özellikler

- Birleşim ve kesişimde değişme ve birleşme özellikleri vardır.
- Dağılma: A ∩ (B ∪ C) = (A ∩ B) ∪ (A ∩ C) ve A ∪ (B ∩ C) = (A ∪ B) ∩ (A ∪ C).
- A ∪ A′ = E, A ∩ A′ = ∅, (A′)′ = A, E′ = ∅.
- **De Morgan kuralları:** (A ∪ B)′ = A′ ∩ B′ ve (A ∩ B)′ = A′ ∪ B′. Sözel karşılıkları: "A ya da B'de olmayanlar = A'da olmayan **ve** B'de olmayanlar"; "hem A'da hem B'de olmayanlar = A'da olmayan **ya da** B'de olmayanlar".

### Eleman sayısı formülleri

İki küme için:

**s(A ∪ B) = s(A) + s(B) − s(A ∩ B)**

Kesişim çıkarılır, çünkü ortak elemanlar s(A) ve s(B) toplamında iki kez sayılmıştır. Ayrıca:

- **s(A − B) = s(A) − s(A ∩ B)** ("yalnız A")
- **s(A ∪ B) = s(A − B) + s(A ∩ B) + s(B − A)**
- **s(A′) = s(E) − s(A)**; hiçbirinde olmayanlar: s(E) − s(A ∪ B)

Üç küme için:

**s(A ∪ B ∪ C) = s(A) + s(B) + s(C) − s(A ∩ B) − s(A ∩ C) − s(B ∩ C) + s(A ∩ B ∩ C)**

Üçlü kesişim önce üç kez eklenir, sonra üç kez çıkarılır; bu yüzden sonda bir kez geri eklenir.

### Venn şemasıyla problem çözme

Sözel küme problemlerinde en güvenli yol Venn şemasını **içten dışa** doldurmaktır: önce en iç bölge (üçlü kesişim), sonra ikili kesişimlerin "yalnız" kısımları, sonra "yalnız A" gibi bölgeler, en sonda hiçbir kümeye girmeyenler. Şu ifadelerin karşılıkları önemlidir:

- "**En az biri**": birleşim
- "**İkisi de / hepsi**": kesişim
- "**Yalnız A**" ya da "**sadece A**": A − (diğerleri)
- "**Yalnız biri**": tek kümeye ait bölgelerin toplamı
- "**Hiçbiri**": birleşimin tümleyeni
- "**En çok biri**": hiçbiri + yalnız biri

:::ornek Örnek 3 — İki küme problemi
40 kişilik bir grupta İngilizce bilen 25, Almanca bilen 18 kişi vardır. Bu iki dilden hiçbirini bilmeyen 7 kişi olduğuna göre yalnızca İngilizce bilen kaç kişi vardır?

A) 8
B) 10
C) 15
D) 18
E) 25
---
**1. adım:** En az bir dil bilen: 40 − 7 = 33.

**2. adım:** İki dili de bilen: 25 + 18 − 33 = 10.

**3. adım:** Yalnızca İngilizce: 25 − 10 = 15.

**Kontrol:** Yalnız Almanca 18 − 10 = 8; bölgeler 15 + 10 + 8 + 7 = 40 ✓. B seçeneği kesişim, A seçeneği yalnız Almanca bilenlerdir. **Doğru cevap: C.**
:::

:::ornek Örnek 4 — Üç küme problemi
30 öğrencinin her biri satranç, müzik ve spor kulüplerinden en az birine üyedir. Satranç kulübünde 14, müzikte 12, sporda 15 üye vardır. Hem satranç hem müzik kulübünde 5, hem satranç hem spor kulübünde 6, hem müzik hem spor kulübünde 4 öğrenci vardır. Yalnızca bir kulübe üye olan kaç öğrenci vardır?

A) 19
B) 21
C) 23
D) 25
E) 26
---
**1. adım (üçlü kesişim):** 30 = 14 + 12 + 15 − 5 − 6 − 4 + x = 26 + x → x = 4.

**2. adım (yalnız ikişer):** Satranç-müzik yalnız: 5 − 4 = 1; satranç-spor yalnız: 6 − 4 = 2; müzik-spor yalnız: 4 − 4 = 0.

**3. adım (yalnız birer):** Yalnız satranç 14 − 1 − 2 − 4 = 7; yalnız müzik 12 − 1 − 0 − 4 = 7; yalnız spor 15 − 2 − 0 − 4 = 9. Toplam 7 + 7 + 9 = 23.

**Kontrol:** Bütün bölgeler: 23 (yalnız bir) + 3 (yalnız iki) + 4 (üç) = 30 ✓. Hiçbir bölge negatif değildir ✓. E seçeneği 30 − 4, D seçeneği 30 − 5 gibi eksik çıkarmaların sonucudur. **Doğru cevap: C.**
:::

:::dikkat Sık yapılan hata
"Hem A hem B'ye üye olanlar" sayısı, **üçünün kesişimini de içerir**. Üç kümeli sorularda ikili kesişim değerlerini doğrudan "yalnız iki kulüp" bölgesine yazmak en yaygın hatadır; önce üçlü kesişim çıkarılmalıdır. Ayrıca s(A ∪ B) formülünde kesişimi çıkarmayı unutmak ya da "hiçbiri" grubunu evrensel kümeden düşmeden formüle sokmak sık rastlanan hatalardır. Venn şemasını her zaman **içten dışa** doldurun ve sonunda bütün bölgeleri toplayarak evrensel kümeyi elde edip etmediğinizi kontrol edin.
:::

### Kartezyen çarpım

A ve B kümelerinin **kartezyen çarpımı**, birinci bileşeni A'dan, ikinci bileşeni B'den alınan bütün sıralı ikililerin kümesidir: A × B = {(a, b) | a ∈ A, b ∈ B}. **s(A × B) = s(A) · s(B)**. Sıralı ikilide sıra önemlidir: (1, 2) ≠ (2, 1); dolayısıyla genel olarak A × B ≠ B × A'dır. Kartezyen çarpım, aşağıdaki çarpma ilkesinin küme dilindeki karşılığıdır.

## 4. Sayma Yöntemleri

### Toplama ve çarpma ilkesi

- **Toplama ilkesi:** Bir iş, birbirini dışlayan farklı yollardan **biriyle** yapılabiliyorsa yol sayıları **toplanır**. İstanbul'dan Ankara'ya 3 otobüs ya da 2 uçak seferiyle gidilebiliyorsa 3 + 2 = 5 seçenek vardır.
- **Çarpma ilkesi:** Bir iş **ardışık aşamalardan** oluşuyorsa her aşamadaki seçenek sayıları **çarpılır**. 4 gömlek ve 3 pantolonla 4 · 3 = 12 farklı kombin yapılabilir.

"Ya da" ifadesi genellikle toplamaya, "ve/ardından" ifadesi çarpmaya karşılık gelir.

### Faktöriyel

1'den n'ye kadar doğal sayıların çarpımına **n faktöriyel** denir: **n! = n · (n − 1) · … · 2 · 1**. Tanım gereği **0! = 1** ve 1! = 1'dir. 3! = 6, 4! = 24, 5! = 120, 6! = 720.

Faktöriyelli ifadelerde büyük faktöriyel küçüğe kadar açılarak sadeleştirilir: 8!/6! = 8 · 7 · 6!/6! = 56.

### Permütasyon (sıralama)

n farklı nesnenin tamamının bir sıraya dizilişi **n!** kadardır. n farklı nesneden r tanesinin seçilip sıralanması:

**P(n, r) = n!/(n − r)!**

6 kişilik bir yarışmada ilk üç derecenin kaç farklı biçimde belirlenebileceği P(6, 3) = 6 · 5 · 4 = 120'dir. Permütasyonda **sıra önemlidir**: (Ali, Ayşe, Can) sıralaması (Can, Ali, Ayşe) sıralamasından farklıdır.

### Tekrarlı permütasyon

n nesneden n₁ tanesi bir türden, n₂ tanesi başka bir türden … özdeşse farklı diziliş sayısı:

**n!/(n₁! · n₂! · …)**

Özdeş nesnelerin kendi aralarında yer değiştirmesi yeni bir diziliş oluşturmadığı için bölme yapılır.

### Dairesel permütasyon

n farklı nesne bir çember (yuvarlak masa) etrafına **(n − 1)!** farklı biçimde dizilebilir. Çemberde başlangıç noktası olmadığı için bir nesne sabit kabul edilir, kalanlar sıralanır. 6 kişi yuvarlak masaya 5! = 120 farklı biçimde oturur. Anahtarlık, kolye gibi ters çevrilebilen nesnelerde sayı ayrıca 2'ye bölünür: (n − 1)!/2.

### Kombinasyon (seçme)

n farklı nesneden **sırası önemsiz** olarak r tanesinin seçilmesi:

**C(n, r) = n!/(r! · (n − r)!)**

Kombinasyon, permütasyonun r!'e bölünmüş hâlidir: C(n, r) = P(n, r)/r!. Seçilen r kişinin kendi aralarındaki r! farklı sıralaması tek bir "grup" sayılır.

Özellikler:

- C(n, 0) = C(n, n) = 1; C(n, 1) = n
- **C(n, r) = C(n, n − r)** (r kişiyi seçmek, dışarıda kalacak n − r kişiyi seçmekle aynıdır): C(10, 8) = C(10, 2) = 45.
- C(n, 0) + C(n, 1) + … + C(n, n) = 2ⁿ (bütün alt kümelerin sayısı)

Geometride kullanımı: Herhangi üçü doğrusal olmayan n noktadan **C(n, 2)** doğru ve **C(n, 3)** üçgen çizilebilir. n kenarlı çokgenin köşegen sayısı C(n, 2) − n'dir.

### Permütasyon mu kombinasyon mu?

Karar sorusu şudur: **Seçilenlerin sırası ya da görevi sonucu değiştiriyor mu?** Başkan, yardımcı ve sekreter seçimi (görevler farklı) permütasyondur: P(8, 3) = 336. Üç kişilik eşit üyeli komisyon seçimi kombinasyondur: C(8, 3) = 56.

### Koşullu sayma teknikleri

- **Yan yana olsun:** Birlikte olması istenenler tek bir **blok** sayılır; blok diğerleriyle sıralanır, sonra blok içindekilerin kendi aralarındaki dizilişiyle çarpılır.
- **Yan yana olmasın:** Tüm dizilişlerden yan yana olanlar çıkarılır.
- **En az bir:** Tüm seçimlerden "hiç olmayan" seçimler çıkarılır (tümleyen yöntemi).
- **Rakam soruları:** En kısıtlı basamaktan (genellikle ilk basamak: 0 olamaz; son basamak: tek/çift koşulu) başlanır. Koşul hem ilk hem son basamağı etkiliyorsa durumlar ayrılır.

:::ornek Örnek 5 — Yan yana olma
Ali ve Ayşe'nin de bulunduğu 6 kişi düz bir sıraya dizilecektir. Ali ile Ayşe'nin yan yana olduğu kaç farklı diziliş vardır?

A) 120
B) 240
C) 360
D) 480
E) 720
---
**1. adım:** Ali ile Ayşe tek blok sayılır. Blok + 4 kişi = 5 birim; 5! = 120 diziliş.

**2. adım:** Blok içinde Ali-Ayşe ya da Ayşe-Ali: 2! = 2.

**3. adım:** 120 · 2 = 240.

**Kontrol:** Tüm dizilişler 6! = 720. Yan yana olmayanlar 720 − 240 = 480 (D seçeneği, soru "yan yana olmasın" deseydi doğru olurdu). Blok içi sıralamayı unutan öğrenci A'yı bulur. **Doğru cevap: B.**
:::

:::ornek Örnek 6 — Rakam problemi
{0, 1, 2, 3, 4, 5} rakamları kullanılarak rakamları birbirinden farklı üç basamaklı kaç çift sayı yazılabilir?

A) 40
B) 48
C) 52
D) 60
E) 100
---
**1. adım (son basamak 0):** Son basamak 0; ilk basamak kalan 5 rakamdan biri (0 kullanıldı, sorun yok): 5; orta basamak 4. → 5 · 4 = 20.

**2. adım (son basamak 2 ya da 4):** Son basamak için 2 seçenek. İlk basamak 0 olamaz ve son basamaktaki rakam olamaz: 4 seçenek. Orta basamak kalan 4 rakam. → 2 · 4 · 4 = 32.

**3. adım:** 20 + 32 = 52.

**Kontrol (tümleyen):** Rakamları farklı üç basamaklı sayılar 5 · 5 · 4 = 100. Tek olanlar (son basamak 1, 3, 5): 3 · 4 · 4 = 48. Çiftler 100 − 48 = 52 ✓. Son basamak 0 durumunu ayırmadan 3 · 4 · 4 = 48 hesaplayan öğrenci B'yi bulur. **Doğru cevap: C.**
:::

:::ornek Örnek 7 — Tekrarlı permütasyon
ANKARA kelimesinin harfleri kullanılarak anlamlı ya da anlamsız 6 harfli kaç farklı kelime yazılabilir?

A) 60
B) 120
C) 180
D) 360
E) 720
---
**1. adım:** Harfler: A (3 tane), N, K, R (birer tane); toplam 6 harf.

**2. adım:** 6!/3! = 720/6 = 120.

**Kontrol:** Üç A'nın kendi aralarında yer değiştirmesi (3! = 6 farklı sıralama) aynı kelimeyi verir; 720 diziliş 6'şarlı gruplara ayrılır ✓. E seçeneği bütün harfleri farklı sayan öğrencinin cevabıdır. **Doğru cevap: B.**
:::

:::ornek Örnek 8 — En az bir koşulu
4 kadın ve 5 erkek arasından 3 kişilik bir komisyon seçilecektir. Komisyonda en az bir kadın bulunması koşuluyla kaç farklı seçim yapılabilir?

A) 40
B) 64
C) 70
D) 74
E) 84
---
**1. adım (tümü):** C(9, 3) = 9 · 8 · 7/6 = 84.

**2. adım (hiç kadın yok):** C(5, 3) = 10.

**3. adım:** 84 − 10 = 74.

**Kontrol (doğrudan sayma):** 1 kadın 2 erkek: 4 · C(5, 2) = 4 · 10 = 40; 2 kadın 1 erkek: C(4, 2) · 5 = 6 · 5 = 30; 3 kadın: C(4, 3) = 4. Toplam 74 ✓. E seçeneği koşulu yok sayar; A seçeneği yalnızca "tam bir kadın" durumudur. **Doğru cevap: D.**
:::

:::dikkat Sık yapılan hata
Permütasyon ile kombinasyonu karıştırmayın: **görev, sıra ya da derece varsa permütasyon, yalnızca grup oluşturuluyorsa kombinasyon** kullanılır. "En az bir" koşulunu "bir kişiyi önce seç, kalanları sonra seç" biçiminde çözmek (ör. 4 · C(8, 2) = 112) aynı grupları birden çok kez sayar; bu nedenle "en az" sorularında **tümleyen yöntemi** ya da durumları ayrık biçimde ayırma tercih edilmelidir. Rakam sorularında da 0'ın ilk basamağa gelemeyeceğini unutmak, sonucu her zaman büyütür.
:::

## 5. Olasılık

### Temel kavramlar

- **Deney:** Sonucu önceden kesin bilinemeyen, aynı koşullarda tekrarlanabilen işlem (zar atmak, torbadan top çekmek).
- **Çıktı:** Deneyin olası sonuçlarından her biri.
- **Örnek uzay (E):** Bütün çıktıların kümesi. Bir zar için E = {1, 2, 3, 4, 5, 6}; iki madenî para için E = {YY, YT, TY, TT}.
- **Olay:** Örnek uzayın herhangi bir alt kümesi. "Çift gelmesi" olayı A = {2, 4, 6}.
- **Kesin olay:** Örnek uzayın kendisi; olasılığı 1. **İmkânsız olay:** ∅; olasılığı 0.
- **Ayrık olaylar:** Aynı anda gerçekleşemeyen olaylar (A ∩ B = ∅).

### Klasik olasılık

Çıktıların her birinin **eşit olasılıklı** olduğu deneylerde:

**P(A) = s(A)/s(E) = istenen durum sayısı / tüm durum sayısı**

Her olay için **0 ≤ P(A) ≤ 1**'dir. Olasılık hiçbir zaman negatif ya da 1'den büyük olamaz; böyle bir sonuç hesap hatasının kesin göstergesidir.

Bir zar atıldığında asal sayı gelme olasılığı {2, 3, 5} → 3/6 = 1/2'dir. 3 kırmızı ve 5 mavi top bulunan torbadan kırmızı top çekme olasılığı 3/8'dir.

### İki zar ve iki para

İki zar atıldığında örnek uzay **6 · 6 = 36** sıralı ikiliden oluşur; (2, 5) ile (5, 2) farklı çıktılardır. Toplamlara göre durum sayıları şöyledir:

| Toplam | Durum sayısı |
|---|---|
| 2 ve 12 | 1'er |
| 3 ve 11 | 2'şer |
| 4 ve 10 | 3'er |
| 5 ve 9 | 4'er |
| 6 ve 8 | 5'er |
| 7 | 6 |

Tablo, toplam 7'ye göre simetriktir; toplamın 7 olma olasılığı 6/36 = 1/6 ile en yüksektir. n madenî para atıldığında örnek uzay 2ⁿ çıktıdan oluşur.

### Tümleyen olay

A olayının gerçekleşmemesi olayı **A′**'dir ve **P(A′) = 1 − P(A)**. "En az bir" ifadesi geçen olasılık sorularında tümleyen neredeyse her zaman en kısa yoldur: "en az bir" = 1 − "hiç".

### Birleşim olasılığı

**P(A ∪ B) = P(A) + P(B) − P(A ∩ B)**

Bu, küme eleman sayısı formülünün olasılıktaki karşılığıdır. Ayrık olaylarda kesişim boş olduğundan P(A ∪ B) = P(A) + P(B) olur.

### Bağımsız olaylar

Birinin gerçekleşmesi diğerinin olasılığını değiştirmeyen olaylara **bağımsız olaylar** denir. Bağımsız olaylarda:

**P(A ve B) = P(A ∩ B) = P(A) · P(B)**

Bir para iki kez atılınca ikisinde de yazı gelme olasılığı 1/2 · 1/2 = 1/4'tür. Zar ve para atışları birbirinden bağımsızdır.

**Ayrık ile bağımsızı karıştırmayın:** Ayrık olaylar (olasılıkları sıfırdan büyükse) bağımsız **olamaz**, çünkü biri gerçekleşince diğerinin olasılığı 0'a düşer.

### İadeli ve iadesiz çekiliş

- **İadeli (geri koyarak) çekiliş:** Her çekilişte torba aynıdır; çekilişler bağımsızdır, olasılıklar aynen çarpılır.
- **İadesiz (geri koymadan) çekiliş:** Her çekilişten sonra torbadaki top sayısı ve ilgili rengin sayısı azalır; ikinci çekilişin olasılığı birinciye bağlıdır. "Aynı anda iki top çekmek" iadesiz çekilişle aynı sonucu verir ve kombinasyonla da hesaplanabilir.

Farklı renkli iki top istendiğinde sıralı çekilişte iki sıralama (kırmızı-beyaz ve beyaz-kırmızı) ayrı ayrı hesaplanıp toplanır. 4 kırmızı ve 6 beyaz toptan iadesiz çekilen iki topun farklı renkte olma olasılığı 4/10 · 6/9 + 6/10 · 4/9 = 48/90 = 8/15'tir. Kombinasyonla kontrol: (4 · 6)/C(10, 2) = 24/45 = 8/15.

### Koşullu olasılık

"B olayının gerçekleştiği **biliniyorsa**" A'nın olasılığına **koşullu olasılık** denir ve **P(A | B) = P(A ∩ B)/P(B)** ile hesaplanır. Eşit olasılıklı durumlarda pratik yol şudur: **örnek uzay B'ye daraltılır**, A'nın B içindeki eleman sayısı s(B)'ye bölünür.

Örneğin bir zar atılmış ve gelen sayının çift olduğu biliniyor. Sayının 4'ten büyük olma olasılığı: daraltılmış örnek uzay {2, 4, 6}, istenen {6} → 1/3.

:::ornek Örnek 9 — İki zar
İki zar birlikte atılıyor. Üst yüzlerdeki sayıların toplamının 8 olma olasılığı kaçtır?

A) 1/9
B) 5/36
C) 1/6
D) 7/36
E) 2/9
---
**1. adım:** Örnek uzay 36 sıralı ikili.

**2. adım:** Toplamı 8 olanlar: (2, 6), (3, 5), (4, 4), (5, 3), (6, 2) → 5 durum.

**3. adım:** P = 5/36.

**Kontrol:** Tabloya göre toplam 6 ve 8 için 5'er durum vardır ✓. (4, 4) yalnızca bir kez sayılır; (2, 6) ile (6, 2) ise ayrı çıktılardır. Sıralamayı dikkate almayıp 3/21 gibi hesaplar yapan öğrenci yanılır. C seçeneği toplam 7'nin olasılığıdır. **Doğru cevap: B.**
:::

:::ornek Örnek 10 — İadesiz çekiliş
Bir torbada 4 kırmızı ve 6 beyaz top vardır. Torbadan geri konulmadan art arda iki top çekiliyor. İki topun da kırmızı olma olasılığı kaçtır?

A) 2/15
B) 4/25
C) 1/5
D) 4/15
E) 2/5
---
**1. adım:** İlk topun kırmızı olma olasılığı 4/10.

**2. adım:** İlk top kırmızıysa torbada 3 kırmızı, 9 top kalır: 3/9.

**3. adım:** 4/10 · 3/9 = 12/90 = 2/15.

**Kontrol (kombinasyon):** C(4, 2)/C(10, 2) = 6/45 = 2/15 ✓. B seçeneği iadeli çekilişin sonucudur (4/10 · 4/10 = 16/100 = 4/25). **Doğru cevap: A.**
:::

:::ornek Örnek 11 — Tümleyen olay
Bir madenî para 4 kez atılıyor. En az bir kez yazı gelme olasılığı kaçtır?

A) 1/4
B) 1/2
C) 3/4
D) 7/8
E) 15/16
---
**1. adım:** Tümleyen olay: hiç yazı gelmemesi, yani dört atışın da tura gelmesi. Olasılığı (1/2)⁴ = 1/16.

**2. adım:** P(en az bir yazı) = 1 − 1/16 = 15/16.

**Kontrol:** Örnek uzay 2⁴ = 16 çıktıdan oluşur; yazı içermeyen tek çıktı TTTT'dir; geriye 15 çıktı kalır ✓. **Doğru cevap: E.**
:::

:::ornek Örnek 12 — Birleşim olasılığı
1'den 30'a kadar (30 dâhil) numaralandırılmış kartlardan rastgele biri çekiliyor. Çekilen kartın numarasının 2 ya da 3 ile tam bölünebilme olasılığı kaçtır?

A) 1/2
B) 3/5
C) 2/3
D) 5/6
E) 11/15
---
**1. adım:** 2'ye bölünenler: 30/2 = 15. 3'e bölünenler: 30/3 = 10.

**2. adım:** Hem 2'ye hem 3'e (yani 6'ya) bölünenler: 30/6 = 5.

**3. adım:** 15 + 10 − 5 = 20 → P = 20/30 = 2/3.

**Kontrol (tümleyen):** Ne 2'ye ne 3'e bölünenler: 1, 5, 7, 11, 13, 17, 19, 23, 25, 29 → 10 kart; 1 − 10/30 = 2/3 ✓. D seçeneği kesişimi çıkarmayı unutan öğrencinin sonucudur (25/30 = 5/6). **Doğru cevap: C.**
:::

:::ornek Örnek 13 — Koşullu olasılık
İki çocuklu bir ailede çocuklardan en az birinin kız olduğu bilinmektedir. Bu ailenin iki çocuğunun da kız olma olasılığı kaçtır? (Her doğumda kız ve erkek olasılıkları eşit kabul edilecektir.)

A) 1/4
B) 1/3
C) 1/2
D) 2/3
E) 3/4
---
**1. adım:** Koşulsuz örnek uzay: {KK, KE, EK, EE}.

**2. adım:** "En az biri kız" bilgisiyle örnek uzay daralır: {KK, KE, EK}.

**3. adım:** İstenen {KK} → P = 1/3.

**Kontrol (formül):** P(KK ∩ en az bir kız)/P(en az bir kız) = (1/4)/(3/4) = 1/3 ✓. C seçeneği "diğer çocuk kız mı erkek mi" diye düşünüp KE ile EK'yi ayrı saymayan öğrencinin, A seçeneği ise verilen bilgiyi hiç kullanmayan öğrencinin cevabıdır. **Doğru cevap: B.**
:::

## 6. Özet Tablo

| Konu | Formül ya da kural |
|---|---|
| Alt küme sayısı | 2ⁿ |
| Öz alt küme sayısı | 2ⁿ − 1 |
| r elemanlı alt küme | C(n, r) |
| k elemanı içeren/içermeyen | 2ⁿ⁻ᵏ |
| İki küme birleşim | s(A) + s(B) − s(A ∩ B) |
| Yalnız A | s(A) − s(A ∩ B) |
| De Morgan | (A ∪ B)′ = A′ ∩ B′ |
| Kartezyen çarpım | s(A × B) = s(A) · s(B) |
| Sıralama | n! |
| Permütasyon | P(n, r) = n!/(n − r)! |
| Tekrarlı permütasyon | n!/(n₁! n₂! …) |
| Dairesel permütasyon | (n − 1)! |
| Kombinasyon | C(n, r) = n!/(r!(n − r)!) |
| Yan yana | Blok! · blok içi |
| Olasılık | İstenen/tüm durum |
| Tümleyen | 1 − P(A) |
| Birleşim | P(A) + P(B) − P(A ∩ B) |
| Bağımsız olaylar | P(A) · P(B) |
| Koşullu olasılık | Örnek uzayı daralt |

:::akilda Akılda kalsın
**Kümelerde ortak olanı bir kez say:** birleşim = toplam − kesişim. **Saymada "ve" çarpar, "ya da" toplar; sıra önemliyse permütasyon, değilse kombinasyon.** "En az bir" gördüğünde **tümünden hiçbirini çıkar**. Olasılık her zaman **0 ile 1 arasındadır**; bağımsız olaylarda **çarp**, iadesiz çekilişte her adımda torbayı **güncelle**, "biliniyorsa" ifadesinde **örnek uzayı daralt**.
:::

## 7. Sınava Hazırlık: Soru Tipleri ve Çözüm Stratejileri

### En sık karşılaşılan soru tipleri

1. **Alt küme soruları:** Alt küme sayısı, belirli elemanları içeren/içermeyen alt kümeler, eleman eklenince değişen alt küme sayısı. 2'nin kuvvetlerini (2¹⁰ = 1.024'e kadar) ezbere bilmek hız kazandırır.
2. **Küme işlemleri:** Liste ile verilen kümelerde birleşim, kesişim, fark ve tümleyen; De Morgan kuralları. Her işlemi küçük bir Venn şemasıyla görselleştirin.
3. **Sözel küme problemleri:** İki ve üç kümeli "dil bilen", "kulübe üye" soruları. Venn şemasını içten dışa doldurun; sonunda bölgelerin toplamını evrensel kümeyle karşılaştırın.
4. **Sayma soruları:** Sıralama, seçme, yan yana olma/olmama, rakam ve kelime soruları. İlk iş "sıra önemli mi?" sorusunu yanıtlamaktır.
5. **Temel olasılık:** Zar, para, torba ve kart soruları. Örnek uzayı yazmak ya da tabloyla göstermek hatayı en aza indirir.
6. **Bileşik olasılık:** İadeli/iadesiz çekiliş, "en az bir", birleşim ve koşullu olasılık. Soru kökündeki "geri konmadan", "aynı anda", "biliniyorsa" ifadelerinin altını çizin.

### Zaman kazandıran stratejiler

- **Tümleyen yöntemi:** "En az bir", "en çok …", "farklı" gibi ifadelerde istenmeyen durumu saymak çoğu zaman daha kısadır.
- **Kontrol için ikinci yol:** Sayma ve olasılık sorularında doğrudan sayma ile tümleyen ya da sıralı çekiliş ile kombinasyon iki ayrı yoldan aynı sonucu vermelidir.
- **Mantık kontrolü:** Olasılık 1'i aşıyorsa, alt küme sayısı 2'nin kuvveti değilse ya da Venn bölgelerinden biri negatif çıkıyorsa hata vardır.

### Çalışma önerisi

- Faktöriyelleri (6!'e kadar) ve küçük kombinasyon değerlerini (C(5, 2) = 10, C(6, 2) = 15, C(6, 3) = 20, C(8, 2) = 28, C(10, 2) = 45, C(9, 3) = 84) ezberleyin.
- İki zarın 36 durumluk tablosunu bir kez kendiniz çizin; toplam ve fark sorularında bu tablo doğrudan kullanılır.
- Kümeler bölümündeki birleşim formülü ile olasılıktaki birleşim formülünün aynı mantığa dayandığını fark edin; iki konuyu birlikte tekrar etmek kalıcılığı artırır.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Ortaöğretim Matematik Dersi Öğretim Programı'nın kümeler, sayma ve olasılık öğrenme alanlarındaki kazanımları ile ÖSYM'nin TYT ve KPSS Temel Matematik kapsamı esas alınarak yerleşik küme kuramı ve kombinatorik bilgisi doğrultusunda özgün olarak hazırlanmıştır. Örnek sorular özgündür; her sonuç tümleyen yöntemi, doğrudan sayma ya da kombinasyonla ikinci kez kontrol edilmiştir.
:::
