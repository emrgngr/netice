:::bilgi Bu konuda neler öğreneceksiniz?
- Küme kavramı, iyi tanımlanmışlık ölçütü ve kümelerin liste, ortak özellik ve Venn şeması yöntemleriyle gösterimi
- Eleman ile alt küme ilişkisi (∈ ve ⊂), boş küme, eşit ve denk kümeler
- Alt küme ve öz alt küme sayısı; belirli elemanları içeren ya da içermeyen alt kümeleri sayma
- Birleşim, kesişim, fark ve tümleyen işlemleri; De Morgan kuralları ve işlem özellikleri
- İki ve üç küme için eleman sayısı bağıntıları; Venn şeması ile sözel problemler
- Sıralı ikili, kartezyen çarpım, eleman sayısı ve dağılma özellikleri
- TYT, KPSS ve ALES'te kümeler sorularının tipik kalıpları ve sık yapılan hatalar
:::

## 1. Küme Kavramı ve Gösterim Biçimleri

### Küme nedir?

Matematikte **küme**, iyi tanımlanmış nesneler topluluğudur. "İyi tanımlanmış" ifadesi, herhangi bir nesnenin topluluğa ait olup olmadığının kişiden kişiye değişmeden, kesin olarak söylenebilmesi anlamına gelir. "Türkiye'nin coğrafi bölgeleri", "10'dan küçük asal sayılar" ya da "alfabemizdeki sesli harfler" birer kümedir. Buna karşılık "sınıfın zeki öğrencileri", "lezzetli yemekler" ya da "çok büyük sayılar" küme belirtmez; çünkü zekâ, lezzet ve büyüklük burada öznel ölçütlerdir.

Kümeyi oluşturan nesnelere **eleman** denir. a nesnesi A kümesinin elemanıysa **a ∈ A**, değilse **a ∉ A** yazılır. Bir kümenin eleman sayısı **s(A)** ile gösterilir. Kümede bir eleman birden çok kez yazılsa da bir kez sayılır ve elemanların yazılış sırası önemli değildir: {1, 2, 2, 3} = {3, 1, 2} ve s = 3'tür.

### Gösterim yöntemleri

1. **Liste yöntemi:** Elemanlar küme parantezi içinde virgülle ayrılarak yazılır: A = {2, 3, 5, 7}.
2. **Ortak özellik yöntemi:** Elemanların ortak özelliği bir kuralla belirtilir: A = {x | x asal sayı ve x < 10}. Dikey çizgi "öyle ki" diye okunur.
3. **Venn şeması:** Elemanlar kapalı bir eğrinin içinde, yanlarına nokta konularak gösterilir. Şema özellikle kümeler arası ilişkileri ve bölgeleri görmek için kullanılır.

Ortak özellik yönteminde verilen kümeyi liste yöntemine çevirirken sınır değerlere dikkat edilmelidir. "x < 7" ile "x ≤ 7" arasındaki fark bir elemandır. Ayrıca Türkiye'de ortaöğretim programında **doğal sayılar 0'dan başlar**: N = {0, 1, 2, …}. Sayma sayıları ise 1'den başlar.

### Boş küme, eşit küme, denk küme

- Hiç elemanı olmayan kümeye **boş küme** denir; ∅ ya da { } ile gösterilir. **{∅}** yazımı boş küme değildir; elemanı boş küme olan bir elemanlı kümedir. Benzer biçimde **{0}** kümesinin de bir elemanı vardır.
- Aynı elemanlardan oluşan kümeler **eşit** kümelerdir: A = B.
- Eleman sayıları aynı olan kümeler **denk** kümelerdir: A ≡ B. Her eşit küme denktir; ancak {1, 2} ile {a, b} denk olduğu hâlde eşit değildir.
- Eleman sayısı sayılabilen kümeye **sonlu**, sayılamayan ya da sonu gelmeyen kümeye **sonsuz** küme denir. Doğal sayılar kümesi sonsuzdur.

:::ornek Örnek 1 — Eleman sayısı
A = {∅, 0, {0}, 1, 1} kümesinin eleman sayısı kaçtır?

A) 2
B) 3
C) 4
D) 5
E) 6
---
Elemanları tek tek ayıralım: ∅ (boş küme, burada bir eleman olarak yazılmıştır), 0 sayısı, {0} kümesi ve 1 sayısı. 1 iki kez yazılmıştır ama bir kez sayılır.

∅, 0 ve {0} birbirinden farklı nesnelerdir: ∅ hiç elemanı olmayan kümedir, 0 bir sayıdır, {0} ise 0'ı içeren bir kümedir.

s(A) = 4.

5 bulan öğrenci tekrar eden 1'i iki kez saymıştır; 3 bulan ise ∅ ile {0}'ı ya da 0 ile ∅'yi aynı sanmıştır. **Doğru cevap: C.**
:::

### Eleman ve alt küme ilişkisi

A kümesinin her elemanı B kümesinin de elemanıysa A, B'nin **alt kümesidir**: A ⊂ B. ∈ sembolü bir **eleman** ile bir **küme** arasında, ⊂ sembolü ise iki **küme** arasında kullanılır. Bu ayrım sınavın en sevdiği tuzaktır.

Örneğin A = {1, {2}, 3} kümesinde 2 tek başına eleman değildir; eleman olan {2} kümesidir. Dolayısıyla {2} ∈ A doğrudur, ama {2} ⊂ A yanlıştır (çünkü 2 ∉ A). Buna karşılık {{2}} ⊂ A doğrudur; çünkü {{2}} kümesinin tek elemanı olan {2}, A'nın elemanıdır.

:::ornek Örnek 2 — Öncüllü sembol okuma
A = {1, {2}, 3} kümesi için
I. {1, 3} ⊂ A
II. {2} ⊂ A
III. {{2}} ⊂ A
ifadelerinden hangileri doğrudur?

A) Yalnız I
B) Yalnız II
C) I ve II
D) I ve III
E) II ve III
---
I. {1, 3} kümesinin elemanları 1 ve 3'tür; ikisi de A'nın elemanıdır. Doğru.

II. {2} kümesinin elemanı 2'dir; 2 sayısı A'nın elemanı değildir. Yanlış. (Doğru yazılışı {2} ∈ A'dır.)

III. {{2}} kümesinin elemanı {2}'dir ve {2} ∈ A olduğundan {{2}} ⊂ A doğrudur.

II'yi doğru sanan öğrenci, eleman olan bir kümeyi alt küme sanmıştır. **Doğru cevap: D.**
:::

**Sınav ipucu:** Sembol sorularında her ifadenin sol tarafını "eleman mı, küme mi?" diye etiketleyin; ⊂ gördüğünüzde soldaki kümenin her elemanını tek tek A'da arayın, ∈ gördüğünüzde soldaki nesnenin A'nın listesinde aynen yazılı olup olmadığına bakın.

## 2. Alt Küme ve Alt Küme Sayısı

### Temel özellikler

- Her küme kendisinin alt kümesidir: A ⊂ A.
- Boş küme her kümenin alt kümesidir: ∅ ⊂ A.
- A ⊂ B ve B ⊂ A ise A = B'dir (eşitliğin ispat yolu).
- A ⊂ B ve B ⊂ C ise A ⊂ C'dir (geçişme özelliği).
- Kümenin kendisi dışındaki alt kümelerine **öz alt küme** denir.

### Alt küme sayısı neden 2ⁿ?

n elemanlı bir kümenin alt kümesini oluştururken her eleman için iki karar vardır: **alınır** ya da **alınmaz**. Çarpma ilkesine göre n eleman için 2 · 2 · … · 2 = **2ⁿ** farklı alt küme oluşur. Hiçbir elemanın alınmadığı durum boş kümeyi, hepsinin alındığı durum kümenin kendisini verir.

- Alt küme sayısı: **2ⁿ**
- Öz alt küme sayısı: **2ⁿ − 1**
- r elemanlı alt küme sayısı: **C(n, r) = n! / (r!(n − r)!)**
- Tüm r değerleri için toplam: C(n, 0) + C(n, 1) + … + C(n, n) = 2ⁿ

Örneğin 4 elemanlı bir kümenin 0, 1, 2, 3, 4 elemanlı alt küme sayıları sırasıyla 1, 4, 6, 4, 1'dir ve toplamları 16 = 2⁴ eder.

### Koşullu alt küme sayısı

Belirli bir elemanın **bulunması** ya da **bulunmaması** isteniyorsa o elemanın durumu sabitlenir, seçim yalnız kalan elemanlar üzerinden yapılır. n elemanlı kümede k elemanın durumu (bulunur ya da bulunmaz) belliyse alt küme sayısı **2ⁿ⁻ᵏ** olur.

A ⊂ K ⊂ B koşulu da aynı mantıkla çözülür: K, A'nın elemanlarını mutlaka içerir; B'de olup A'da olmayan elemanlar serbesttir. K kümelerinin sayısı **2^(s(B) − s(A))** olur.

**"En az bir"** ifadesi gördüğünüzde tümleyeni kullanın: istenen = tüm alt kümeler − hiç içermeyenler.

:::ornek Örnek 3 — En az biri koşulu
A = {a, b, c, d, e, f} kümesinin alt kümelerinden kaç tanesinde a ya da b elemanlarından en az biri bulunur?

A) 48
B) 16
C) 32
D) 56
E) 63
---
Tüm alt kümeler 2⁶ = 64 tanedir.

a ve b'nin ikisinin de bulunmadığı alt kümeler yalnız c, d, e, f'den oluşur: 2⁴ = 16.

En az birinin bulunduğu alt kümeler: 64 − 16 = 48.

16 seçeneği tümleyende kalan değerdir. Durumları ayrı ayrı sayıp "a'yı içeren 32 + b'yi içeren 32 = 64" diyen öğrenci, ikisini birlikte içeren 16 alt kümeyi iki kez saymıştır: 32 + 32 − 16 = 48 ile de aynı sonuca ulaşılır. **Doğru cevap: A.**
:::

:::ornek Örnek 4 — Kombinasyondan eleman sayısına
Bir kümenin 3 elemanlı alt kümelerinin sayısı 20 olduğuna göre bu kümenin öz alt küme sayısı kaçtır?

A) 20
B) 32
C) 64
D) 127
E) 63
---
s(A) = n olsun: C(n, 3) = n(n − 1)(n − 2)/6 = 20, yani n(n − 1)(n − 2) = 120 = 6 · 5 · 4. Buradan n = 6.

Alt küme sayısı 2⁶ = 64, öz alt küme sayısı 64 − 1 = 63.

64 seçeneği "öz" sözcüğünü atlayan öğrencinin cevabıdır. Ardışık üç sayının çarpımına ayırmak, kombinasyon denklemlerini deneme yanılmadan hızlı çözdürür. **Doğru cevap: E.**
:::

:::ornek Örnek 5 — En çok koşulu
A = {1, 2, 3, 4, 5} kümesinin en çok 2 elemanlı alt kümelerinin sayısı kaçtır?

A) 10
B) 15
C) 16
D) 26
E) 31
---
"En çok 2 elemanlı" ifadesi 0, 1 ve 2 elemanlı alt kümeleri kapsar:

C(5, 0) + C(5, 1) + C(5, 2) = 1 + 5 + 10 = 16.

Boş kümeyi unutan öğrenci 15 bulur; boş küme 0 elemanlıdır ve "en çok 2" koşulunu sağlar. 10 seçeneği yalnız 2 elemanlıları, 26 seçeneği ise "en az 2 elemanlı" alt kümeleri (32 − 1 − 5) sayar. **Doğru cevap: C.**
:::

:::dikkat Sık yapılan hata: öz alt küme ve boş küme
Öz alt küme sayısı 2ⁿ − 1'dir; çıkarılan tek küme **kümenin kendisidir**. Boş küme her kümenin öz alt kümesidir ve sayıma dahildir. Bazı öğrenciler "boş küme de sayılmaz" diyerek 2ⁿ − 2 yazar; bu yanlıştır. Ayrıca boş kümenin alt küme sayısı 2⁰ = 1'dir (yalnız kendisi), öz alt kümesi ise yoktur.
:::

**Sınav ipucu:** Alt küme sorusunda önce kaç elemanın durumunun sabitlendiğini sayın, sonra kalan serbest elemanlarla 2'nin kuvvetini yazın. "En az", "en çok" ve "öz" sözcüklerinin altını çizmek, en sık kaybedilen puanı korur.

## 3. Küme İşlemleri ve Özellikleri

### Dört temel işlem

- **Birleşim:** A ∪ B = {x | x ∈ A veya x ∈ B}. İki kümeden en az birinde bulunan elemanlar.
- **Kesişim:** A ∩ B = {x | x ∈ A ve x ∈ B}. İki kümede de bulunan elemanlar. A ∩ B = ∅ ise kümeler **ayrıktır**.
- **Fark:** A \ B = {x | x ∈ A ve x ∉ B}. A'da olup B'de olmayanlar. A \ B = A ∩ B′ yazılabilir.
- **Tümleyen:** Üzerinde çalışılan tüm elemanları içeren kümeye **evrensel küme** (E) denir. A′ = E \ A, evrensel kümede olup A'da olmayan elemanlardır.

İki farkın birleşimi (A \ B) ∪ (B \ A), kümelerin yalnızca birinde bulunan elemanları verir; buna **simetrik fark** denir ve A Δ B ile gösterilir. Simetrik fark, (A ∪ B) \ (A ∩ B) olarak da yazılır.

### İşlem özellikleri

| Özellik | Bağıntı |
|---|---|
| Değişme | A ∪ B = B ∪ A; A ∩ B = B ∩ A |
| Birleşme | (A ∪ B) ∪ C = A ∪ (B ∪ C) |
| Dağılma | A ∩ (B ∪ C) = (A ∩ B) ∪ (A ∩ C) |
| Dağılma | A ∪ (B ∩ C) = (A ∪ B) ∩ (A ∪ C) |
| Tümleyen | A ∪ A′ = E; A ∩ A′ = ∅; (A′)′ = A |
| Evrensel ve boş | E′ = ∅; ∅′ = E; A ∪ E = E; A ∩ ∅ = ∅ |
| Yutma | A ∪ (A ∩ B) = A; A ∩ (A ∪ B) = A |
| De Morgan | (A ∪ B)′ = A′ ∩ B′; (A ∩ B)′ = A′ ∪ B′ |

**Fark işlemi değişmeli değildir:** A \ B ile B \ A ancak A = B iken eşittir (ikisi de boş küme olur).

Alt küme ilişkisi işlemleri sadeleştirir: A ⊂ B ise A ∪ B = B, A ∩ B = A ve A \ B = ∅ olur.

:::ornek Örnek 6 — İşlem sadeleştirme
A ve B herhangi iki küme olmak üzere (A′ ∪ B)′ ∪ (A ∩ B) ifadesinin en sade hâli aşağıdakilerden hangisidir?

A) B
B) A ∩ B
C) E
D) A
E) ∅
---
De Morgan ile (A′ ∪ B)′ = (A′)′ ∩ B′ = A ∩ B′ olur. Bu da A \ B'dir.

İfade (A ∩ B′) ∪ (A ∩ B) hâline gelir. Dağılma özelliğiyle A ∩ (B′ ∪ B) = A ∩ E = A.

Venn şemasıyla kontrol: A \ B ile A ∩ B, A dairesinin iki parçasıdır; birleşimleri A'nın tamamıdır. De Morgan'da yalnız tümleyeni dağıtıp ∪'yi ∩'ye çevirmeyi unutan öğrenci A′′ ∪ B′ = A ∪ B′ gibi yanlış bir ara sonuçla başka seçeneklere gider. **Doğru cevap: D.**
:::

:::ornek Örnek 7 — Tümleyen ve bölünebilme
E = {1, 2, 3, …, 12} evrensel kümesinde A = {x | x çift sayı} ve B = {x | x, 3'ün katı} olduğuna göre s(A′ ∩ B′) kaçtır?

A) 6
B) 4
C) 8
D) 3
E) 2
---
A′ ∩ B′ = (A ∪ B)′ (De Morgan): ne çift ne de 3'ün katı olan sayılar istenmektedir.

A = {2, 4, 6, 8, 10, 12}, B = {3, 6, 9, 12}; A ∩ B = {6, 12}.

s(A ∪ B) = 6 + 4 − 2 = 8; s((A ∪ B)′) = 12 − 8 = 4. Bu sayılar 1, 5, 7, 11'dir.

8 seçeneği tümleyeni almayı unutur. 6 + 4 = 10 deyip kesişimi çıkarmayan öğrenci 12 − 10 = 2 bulur. **Doğru cevap: B.**
:::

:::dikkat Sık yapılan hata: De Morgan'ı yarım uygulamak
Tümleyen parantezin içine dağıtılırken **hem her küme tümlenir hem de işlem değişir**: ∪ yerine ∩, ∩ yerine ∪ gelir. (A ∩ B)′ ifadesini A′ ∩ B′ diye yazmak en yaygın hatadır. Bir sayısal örnekle kontrol edin: E = {1, 2, 3}, A = {1, 2}, B = {2, 3} için (A ∩ B)′ = {1, 3}, A′ ∩ B′ = ∅ çıkar; ikisi eşit değildir.
:::

**Sınav ipucu:** Sembolik sadeleştirme sorularında karmaşık cebirle uğraşmak yerine iki daireli bir Venn şemasının dört bölgesini (yalnız A, kesişim, yalnız B, dışarısı) numaralandırın ve her ifadenin hangi bölgeleri taradığını yazın; aynı bölgeleri tarayan ifadeler eşittir.

## 4. Eleman Sayısı Bağıntıları ve Venn Şeması Problemleri

### İki küme

**s(A ∪ B) = s(A) + s(B) − s(A ∩ B)**

Kesişimdeki elemanlar hem s(A)'da hem s(B)'de sayıldığından bir kez çıkarılır. Bu bağıntıdan türeyenler:

- s(A \ B) = s(A) − s(A ∩ B)
- s(A ∪ B) = s(A \ B) + s(B \ A) + s(A ∩ B)
- s(A′) = s(E) − s(A)
- Hiçbirinde bulunmayanlar: s(E) − s(A ∪ B)

**Sınır değerler:** s(A) ≥ s(B) ise s(A) ≤ s(A ∪ B) ≤ s(A) + s(B) ve 0 ≤ s(A ∩ B) ≤ s(B). Evrensel küme sınırlıysa kesişimin alt sınırı da vardır: s(A ∩ B) ≥ s(A) + s(B) − s(E).

### Üç küme

**s(A ∪ B ∪ C) = s(A) + s(B) + s(C) − s(A ∩ B) − s(A ∩ C) − s(B ∩ C) + s(A ∩ B ∩ C)**

Üçlü kesişimdeki bir eleman ilk üç terimde üç kez eklenir, ikili kesişimlerde üç kez çıkarılır; sayıma hiç girmemiş olur. Bu yüzden son terimde bir kez geri eklenir.

### Venn şemasını doldurma yöntemi

1. Şemayı çizin ve bölgeleri adlandırın (üç kümede 8 bölge vardır: 7'si dairelerin içinde, 1'i dışarıda).
2. **İçten dışa** doldurun: önce üçlü kesişim, sonra "yalnız ikili" bölgeler (ikili kesişim − üçlü kesişim), en son "yalnız bir küme" bölgeleri.
3. Sözel ifadeleri bölgeye çevirin (aşağıdaki tablo).

| İfade | Bölge |
|---|---|
| Yalnız A | A'nın hiçbir kesişime girmeyen kısmı |
| En az biri | Birleşim |
| Hiçbiri | Dışarıdaki bölge |
| En az ikisi | Yalnız ikili bölgeler + üçlü bölge |
| En çok biri | Yalnız bir küme bölgeleri + dışarısı |

:::ornek Örnek 8 — Simetrik fark
s(A) = 17, s(B) = 13 ve s(A ∪ B) = 24 olduğuna göre kümelerin yalnızca birinde bulunan elemanların sayısı kaçtır?

A) 6
B) 24
C) 12
D) 30
E) 18
---
Kesişim: s(A ∩ B) = 17 + 13 − 24 = 6.

Yalnız A: 17 − 6 = 11; yalnız B: 13 − 6 = 7. Yalnız birinde bulunanlar 11 + 7 = 18.

Kısa yol: birleşimden kesişimi çıkarmak: 24 − 6 = 18. 6 seçeneği kesişimin kendisidir; 24 ise "yalnızca" sözcüğünü atlayıp birleşimi yazan öğrencinin cevabıdır. **Doğru cevap: E.**
:::

:::ornek Örnek 9 — Üç kümede "en az ikisi"
100 kişilik bir ankette X gazetesini 45, Y gazetesini 40, Z gazetesini 35 kişi okuduğunu belirtmiştir. X ve Y'yi 15, X ve Z'yi 12, Y ve Z'yi 10 kişi okumaktadır; üçünü de okuyan 5 kişidir. Bu gazetelerden en az ikisini okuyan kaç kişi vardır?

A) 27
B) 32
C) 37
D) 22
E) 12
---
Üçlü kesişim 5'tir. Yalnız ikili bölgeler:

- Yalnız X ve Y: 15 − 5 = 10
- Yalnız X ve Z: 12 − 5 = 7
- Yalnız Y ve Z: 10 − 5 = 5

En az ikisini okuyanlar: 10 + 7 + 5 + 5 = 27.

İkili kesişimleri doğrudan toplayan öğrenci 15 + 12 + 10 = 37 bulur; bu toplamda üçlü bölge üç kez sayılmıştır. Doğru düzeltme 37 − 2 · 5 = 27'dir. 12 seçeneği hiçbirini okumayanların sayısıdır: 100 − (120 − 37 + 5) = 12. **Doğru cevap: A.**
:::

### Oranlarla verilen grup problemleri

KPSS ve ALES'te kümeler çoğunlukla kesir ya da yüzde içeren sözel problemler olarak sorulur. Bu tür sorularda toplam kişi sayısına bir bilinmeyen verilir ve birleşim bağıntısı denklem olarak kurulur.

:::ornek Örnek 10 — Kesirli grup problemi
Bir sınıftaki öğrencilerin 2/3'ü İngilizce kursuna, 1/2'si yazılım kursuna gitmektedir. Her öğrenci bu kurslardan en az birine gitmekte ve 8 öğrenci her iki kursa da gitmektedir. Sınıfta kaç öğrenci vardır?

A) 36
B) 48
C) 42
D) 54
E) 60
---
Sınıf mevcudu n olsun. Her öğrenci en az bir kursa gittiğinden s(İ ∪ Y) = n'dir:

2n/3 + n/2 − 8 = n → 7n/6 − n = 8 → n/6 = 8 → n = 48.

Kontrol: İngilizce 32, yazılım 24, ikisi 8; birleşim 32 + 24 − 8 = 48. Kesirlerin toplamı 1'i aşıyorsa (2/3 + 1/2 = 7/6) aşan kısım kesişime karşılık gelir: 1/6'sı 8 kişidir. 42 ve 54 seçenekleri 2/3 ya da 1/2 ile tam bölünmediğinden veriyle tutarsızdır. **Doğru cevap: B.**
:::

:::dikkat Sık yapılan hata: "yalnız" ile "toplam" bölgeyi karıştırmak
"Futbol oynayanlar" ifadesi futbol dairesinin tamamını, "yalnız futbol oynayanlar" ise o dairenin kesişimlerden arındırılmış kısmını gösterir. Soruda verilen sayıların hangisi olduğunu belirlemeden şemaya yazmak, özellikle üç kümeli sorularda zincirleme hataya yol açar. Verilen her sayının yanına "toplam" ya da "yalnız" notu düşün.
:::

**Sınav ipucu:** Venn sorusunda şemayı çizmek 20 saniye alır ama hata oranını belirgin biçimde düşürür. Dolan bölgelerin toplamının verilen toplamla tutup tutmadığını son adımda mutlaka kontrol edin.

## 5. Kartezyen Çarpım

### Sıralı ikili

(a, b) yazılışında a **birinci bileşen**, b **ikinci bileşendir**. Sıralı ikilide sıra önemlidir: (2, 5) ≠ (5, 2). İki sıralı ikilinin eşitliği bileşen bileşen tanımlanır:

**(a, b) = (c, d) ⇔ a = c ve b = d**

Kümelerde {2, 5} = {5, 2} olduğu hâlde sıralı ikililerde böyle değildir; bu fark, analitik düzlemdeki noktaların temelini oluşturur.

### Kartezyen çarpımın tanımı

**A × B = {(x, y) | x ∈ A ve y ∈ B}**

Birinci bileşeni A'dan, ikinci bileşeni B'den alınan tüm sıralı ikililerin kümesidir. A = {1, 2}, B = {a, b, c} için A × B = {(1, a), (1, b), (1, c), (2, a), (2, b), (2, c)}.

### Özellikler

- **s(A × B) = s(A) · s(B)** (çarpma ilkesi)
- A × B'nin alt küme sayısı 2^(s(A)·s(B))
- A ≠ B ve ikisi de boş değilse **A × B ≠ B × A**; ancak eleman sayıları eşittir.
- A × ∅ = ∅ × A = ∅
- A × (B ∪ C) = (A × B) ∪ (A × C)
- A × (B ∩ C) = (A × B) ∩ (A × C)
- A × (B \ C) = (A × B) \ (A × C)
- (A × B) ∩ (B × A) = (A ∩ B) × (A ∩ B)

### Grafik gösterim

A ve B sayı kümeleri ise A × B'nin her elemanı analitik düzlemde bir noktadır. A ve B sonlu tam sayı kümeleriyse grafik bir **nokta ızgarası**, A ve B aralık ise grafik bir **dikdörtgensel bölge** olur. Örneğin A = [1, 3], B = [0, 2] için A × B kenarları 2 birim olan bir kare bölgedir ve alanı 4 birimkaredir. B × A grafiği, A × B grafiğinin y = x doğrusuna göre simetriğidir.

:::ornek Örnek 11 — Koşullu ikililer
A = {1, 2, 3, 4} ve B = {2, 3} olduğuna göre A × B kümesinin kaç elemanında birinci bileşen ikinci bileşenden büyüktür?

A) 2
B) 3
C) 4
D) 5
E) 8
---
İkinci bileşene göre ayıralım:

- y = 2 iken x > 2: x = 3, 4 → 2 ikili
- y = 3 iken x > 3: x = 4 → 1 ikili

Toplam 2 + 1 = 3 ikili: (3, 2), (4, 2), (4, 3).

8 seçeneği koşulsuz s(A × B)'dir. "Büyük" yerine "büyük veya eşit" sayan öğrenci (2, 2) ve (3, 3) ikililerini de katarak 5 bulur; eşitsizliğin kesin olduğuna dikkat edin. **Doğru cevap: B.**
:::

:::ornek Örnek 12 — Birleşim ve kesişimle çarpım
s(A) = 3, s(B) = 4 ve s(A ∩ B) = 2 olduğuna göre (A ∪ B) × (A ∩ B) kümesinin eleman sayısı kaçtır?

A) 10
B) 12
C) 14
D) 20
E) 24
---
s(A ∪ B) = 3 + 4 − 2 = 5.

s((A ∪ B) × (A ∩ B)) = 5 · 2 = 10.

Birleşimi 3 + 4 = 7 alan öğrenci 14 bulur; kesişimi çıkarmayı unutmuştur. 12 seçeneği s(A × B)'dir ve sorulan küme değildir. **Doğru cevap: A.**
:::

:::ornek Örnek 13 — Çarpımlar arasında fark
A = {1, 2, 3} ve B = {2, 3} olduğuna göre (A × B) \ (B × A) kümesinin eleman sayısı kaçtır?

A) 0
B) 1
C) 2
D) 4
E) 6
---
s(A × B) = 3 · 2 = 6. Bu ikililerden B × A'da da bulunanlar (A ∩ B) × (A ∩ B) kümesidir. A ∩ B = {2, 3} olduğundan ortak ikililer 2 · 2 = 4 tanedir: (2, 2), (2, 3), (3, 2), (3, 3).

Fark: 6 − 4 = 2. Bu ikililer (1, 2) ve (1, 3)'tür; birinci bileşenleri B'de olmadığından B × A'ya girmezler.

A × B = B × A sanan öğrenci 0 bulur. 4 seçeneği farkı değil ortak kısmı verir. **Doğru cevap: C.**
:::

:::dikkat Sık yapılan hata: kartezyen çarpımı birleşimle karıştırmak
A × B'nin elemanları **sıralı ikililerdir**, A ile B'nin elemanları değildir. Bu yüzden s(A × B) toplam değil çarpımdır ve A × B kümesinde "1" ya da "a" gibi tek başına elemanlar bulunmaz. A × B'den A'yı bulmak için ikililerin birinci bileşenleri, B'yi bulmak için ikinci bileşenleri toplanır.
:::

**Sınav ipucu:** Kartezyen çarpım sorularında önce eleman sayılarını bulun, sonra istenen kümeyi dağılma özellikleriyle tek bir çarpıma indirgeyin; (A × B) ∩ (B × A) gibi ifadeleri ikili ikili yazarak saymak hem zaman alır hem hataya açıktır.

## 6. Özet Tablo

| Kavram | Kural |
|---|---|
| Alt küme sayısı | 2ⁿ |
| Öz alt küme sayısı | 2ⁿ − 1 |
| r elemanlı alt küme | C(n, r) |
| k elemanın durumu sabit | 2ⁿ⁻ᵏ |
| A ⊂ K ⊂ B | 2^(s(B) − s(A)) |
| Fark | A \ B = A ∩ B′ |
| De Morgan | (A ∪ B)′ = A′ ∩ B′ |
| De Morgan | (A ∩ B)′ = A′ ∪ B′ |
| İki küme | s(A) + s(B) − s(A ∩ B) |
| Üç küme | toplam − ikililer + üçlü |
| Yalnız birinde | s(A ∪ B) − s(A ∩ B) |
| Kartezyen çarpım | s(A)·s(B) |
| Ortak ikililer | (A ∩ B) × (A ∩ B) |

:::akilda Akılda kalsın
Küme iyi tanımlanmış olmalı; {∅} boş değildir. ∈ eleman içindir, ⊂ küme içindir. Her eleman "alınır ya da alınmaz" der, bu yüzden alt küme sayısı 2ⁿ'dir; durumu belli eleman serbest değildir. Tümleyen parantezin içine girerken işlemi de çevirir. Venn şeması içten dışa doldurulur ve "yalnız" sözcüğü kesişimi çıkarır. Sıralı ikilide sıra önemlidir; kartezyen çarpımda eleman sayıları çarpılır.
:::

**Sınav ipucu:** Tabloyu ezberlemekten çok her satırın nedenini (alınır/alınmaz, iki kez sayılan kesişim, çarpma ilkesi) bilmek, kalıbı değiştirilmiş sorularda sizi korur.

## 7. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### TYT, KPSS ve ALES'te sık görülen soru tipleri

1. **Sembol okuma ve öncüllü sorular:** ∈ ve ⊂ ayrımı, boş küme, {∅} tuzağı; "hangileri doğrudur" kalıbı.
2. **Gösterim dönüştürme:** Ortak özellik yönteminden liste yöntemine geçiş; sınır değerler ve doğal sayıların 0'dan başlaması.
3. **Alt küme sayma:** 2ⁿ, öz alt küme, C(n, r), belirli eleman içeren/içermeyen, "en az bir", "en çok k elemanlı".
4. **İşlem sadeleştirme:** De Morgan, dağılma, yutma; Venn şemasında taralı bölgenin ifadesi.
5. **Eleman sayısı hesapları:** İki ve üç küme bağıntıları; fark, simetrik fark, tümleyen.
6. **Sözel Venn problemleri:** Dil bilen, kulüp, anket, ders başarısı; "yalnız", "en az ikisi", "hiçbiri".
7. **En büyük–en küçük soruları:** Kesişimin ya da birleşimin alabileceği sınır değerler.
8. **Oranlı grup problemleri (KPSS/ALES):** Kesir ve yüzdeyle verilen kümeler; toplamı bilinmeyenle kurma.
9. **Kartezyen çarpım:** Sıralı ikili eşitliği, s(A × B), alt küme sayısı, koşullu ikililer, dağılma özellikleri, grafik.

### Zaman kazandıran stratejiler

- **Şema çiz, bölge numarala:** İki küme için 4, üç küme için 8 bölge vardır. Bilinmeyeni tek bir bölgeye koyup denklem kurun.
- **Tümleyeni düşün:** "En az bir", "hiçbiri değil" gibi ifadelerde doğrudan saymak yerine tümü − istenmeyen yolunu kullanın.
- **Küçük örnekle sına:** Sembolik bir eşitlikten emin değilseniz E = {1, 2, 3, 4} gibi küçük kümelerle deneyin; tek bir karşı örnek, "her zaman doğrudur" iddiasını çürütür.
- **Seçenek kontrolü:** Eleman sayısı negatif, kesirli ya da evrensel kümeden büyük çıkamaz; tutarsız seçenekleri hemen eleyin.
- **Oranlarda kesir toplamı:** Kesirler toplamı 1'i aşıyorsa aşan kısım kesişime karşılık gelir; bu gözlem denklemi tek adımda kurdurur.

### Çalışma önerisi

Kümeler, sayma ve olasılık konularının dilini oluşturur: birleşim–kesişim bağıntısı olasılıkta P(A ∪ B) formülüne, alt küme sayısı kombinasyona, kartezyen çarpım ise iki zar atma gibi örnek uzaylara doğrudan taşınır. Bu nedenle konuyu bitirdikten sonra aynı mantığı olasılık sorularında görmeye çalışın. Her çalışma oturumunda en az bir üç kümeli Venn problemi çözmek, uzun sözel sorulardaki hızınızı artırır.

**Sınav ipucu:** TYT'de kümeler sorusu genellikle tek ve kısa olur; bu soruyu bir dakikanın altında çözmek, sürenin geri kalanını uzun problem sorularına ayırmanızı sağlar. Venn şemasını çizmeyi bir alışkanlığa dönüştürün.

:::dayanak Kaynak ve dayanak
Bu anlatım, MEB Ortaöğretim Matematik Dersi Öğretim Programı'nın kümeler ünitesindeki küme kavramı, alt küme, küme işlemleri ve kartezyen çarpım içerikleri ile ÖSYM'nin YKS TYT Temel Matematik testi kapsamı esas alınarak hazırlanmıştır. Sözel grup problemleri, KPSS Genel Yetenek ve ALES sayısal bölümlerinde karşılaşılan soru türleri göz önünde bulundurularak eklenmiştir. Türkiye Yüzyılı Maarif Modeli'nin 9–11. sınıflarda kademeli uygulanması nedeniyle konunun sınıf düzeyi ve tema içindeki yeri değişebilir; güncel öğretim programı ve sınav kılavuzlarının takip edilmesi önerilir. Örneklerin ve soruların tamamı özgündür; ÖSYM ve MEB sorularından alıntı yapılmamıştır.
:::
