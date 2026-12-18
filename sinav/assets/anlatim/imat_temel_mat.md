:::bilgi Bu konuda neler öğreneceksiniz?
- Önermeler, bağlaçlar, doğruluk tabloları, totoloji ve çelişki; temel mantıksal denklikler
- Koşullu önermenin karşıtı, tersi ve karşıt tersi; niceleyiciler ve olumsuzlama kuralları
- İspat yöntemleri: doğrudan ispat, karşıt ters, olmayana ergi, tümevarım, aksine örnek, güvercin yuvası ilkesi
- Kümeler cebiri, kuvvet kümesi, kartezyen çarpım, içerme-dışarma ve sayılabilirlik
- Bağıntı özellikleri, denklik bağıntısı ve denklik sınıfları, sıralama bağıntıları, bağıntı sayıları
- Fonksiyon türleri, fonksiyon sayımı, bileşke ve ters fonksiyon; ikili işlem özellikleri
- Karmaşık sayılar: cebirsel ve kutupsal biçim, De Moivre formülü, kök bulma ve geometrik yer
- Bu konuların öğretiminde öğrencilerin tipik kavram yanılgıları
:::

## 1. Önermeler Mantığı

ÖABT İlköğretim Matematik testinde temel matematik soruları, lisansın ilk yılındaki "soyut matematik" dersine dayanır. Çeldiriciler tipik mantık hatalarına göre kurulur.

### Önerme ve bağlaçlar

Önerme, doğru (1) ya da yanlış (0) olduğu kesin olarak belirlenebilen hüküm bildiren cümledir. "7 asaldır" bir önermedir; "x + 2 = 5" ise x'e değer verilmedikçe doğruluk değeri belirlenemediği için açık önermedir. Soru cümleleri, ünlem cümleleri ve görece yargılar ("Bu film güzeldir") önerme değildir.

Beş temel bağlacın doğruluk koşulları şöyledir:

| Bağlaç | Okunuş | Ne zaman yanlış? |
|---|---|---|
| p ∧ q | p ve q | En az biri yanlışsa |
| p ∨ q | p veya q | İkisi de yanlışsa |
| p ⇒ q | p ise q | Yalnız p = 1, q = 0 iken |
| p ⇔ q | p ancak ve ancak q | Değerler farklıysa |
| p ⊻ q | ya p ya q | Değerler aynıysa |

Koşullu önermede hipotez yanlışsa önerme kendiliğinden doğrudur. Öğrencilere koşullu önermeyi bir söz gibi anlatmak işe yarar: söz yalnız şart gerçekleşip sonuç gerçekleşmediğinde bozulur.

n basit önermeden kurulan bileşik önermenin doğruluk tablosu 2ⁿ satırlıdır. Her satıra bağımsız olarak 0 ya da 1 yazılabildiğinden n önermeyle birbirine denk olmayan 2^(2ⁿ) farklı bileşik önerme kurulabilir; n = 2 için bu sayı 16'dır.

### Totoloji, çelişki ve denklik

Her satırda doğru olan bileşik önerme totoloji, her satırda yanlış olan çelişkidir. İki önermenin denk olması (p ≡ q), p ⇔ q'nun totoloji olması demektir. Sınavda en sık kullanılan denklikler:

- p ⇒ q ≡ p' ∨ q ≡ q' ⇒ p'
- (p ⇒ q)' ≡ p ∧ q'
- (p ∧ q)' ≡ p' ∨ q' ve (p ∨ q)' ≡ p' ∧ q' (De Morgan)
- p ⇔ q ≡ (p ⇒ q) ∧ (q ⇒ p)
- p ⇒ (q ⇒ r) ≡ (p ∧ q) ⇒ r (ihracat kuralı)
- (p ⇒ r) ∧ (q ⇒ r) ≡ (p ∨ q) ⇒ r
- p ∨ (q ∧ r) ≡ (p ∨ q) ∧ (p ∨ r) (dağılma)

Totolojiyi tanımanın en hızlı yolu, önermeyi yanlış yapan satırı aramaktır; böyle bir satır yoksa önerme totolojidir.

:::ornek Örnek 1 — Totoloji tanıma
Aşağıdakilerden hangisi bir totolojidir?
A) (p ⇒ q) ⇒ (p' ⇒ q')
B) [(p ⇒ q) ∧ q'] ⇒ p'
C) (p ∨ q) ⇒ (p ∧ q)
D) p ⇒ (p ∧ q)
E) (p ⇒ q) ∨ (p ∧ q')'
---
**Cevap: B.** B seçeneği modus tollens kuralıdır. Yanlış olması için hüküm p' yanlış (p = 1) ve hipotez doğru olmalı: q' = 1 (q = 0) ve p ⇒ q = 1. Ama p = 1, q = 0 iken p ⇒ q = 0'dır; çelişki. Demek ki yanlış satır yoktur. A seçeneği p = 0, q = 1 için 1 ⇒ 0 biçiminde yanlış olur (ters, koşulluya denk değildir). C ve D, p = 1, q = 0 satırında yanlıştır. E seçeneğinde (p ∧ q')' ≡ p ⇒ q olduğundan önerme p ⇒ q'ya denktir ve totoloji değildir.
:::

### Koşullu önermenin türevleri

p ⇒ q önermesinden üç yeni önerme türetilir:

| Ad | Biçim | p ⇒ q'ya denk mi? |
|---|---|---|
| Karşıt | q ⇒ p | Hayır |
| Ters | p' ⇒ q' | Hayır |
| Karşıt ters | q' ⇒ p' | Evet |

Karşıt ile ters birbirine denktir (biri diğerinin karşıt tersidir). Bu tablo ispat yöntemlerinin de temelidir: bir koşulluyu ispatlamak yerine karşıt tersini ispatlamak geçerlidir; karşıtını ispatlamak ise geçerli değildir.

:::dikkat Sık yapılan hata
"Karşıt" (converse) ve "karşıt ters" (contrapositive) terimleri sık karıştırılır. Karşıtta yalnız yer değişir; karşıt terste hem yer değişir hem iki bileşen olumsuzlanır. Koşulluya denk olan yalnız karşıt terstir. Ayrıca (p ⇒ q)' önermesi q ⇒ p ya da p' ⇒ q' değil, p ∧ q''dür; bir koşullunun değili yine bir koşullu değildir.
:::

**Sınav ipucu:** Mantık sorusunda önce "hangi satırda yanlış?" diye düşünün; koşullu önermenin tek yanlış satırı (1, 0) neredeyse bütün soruların anahtarıdır.

## 2. Niceleyiciler

Açık önermeyi önermeye dönüştürmenin iki yolu vardır: değişkene değer vermek ya da niceleyici kullanmak. ∀x P(x) "her x için P(x)", ∃x P(x) "en az bir x için P(x)" demektir. Niceleyicili önermenin doğruluk değeri evrensel kümeye bağlıdır: ∃x (x² = 2) ℚ'da yanlış, ℝ'de doğrudur.

### Olumsuzlama kuralları

(∀x P(x))' ≡ ∃x P(x)' ve (∃x P(x))' ≡ ∀x P(x)'. Çok niceleyicili önermede niceleyiciler sırayla karşıtına döner, sıraları korunur ve en sondaki yüklem olumsuzlanır:

(∀x ∃y P(x, y))' ≡ ∃x ∀y P(x, y)'

Bileşik yüklemde De Morgan kuralları uygulanır: (∀x [P(x) ⇒ Q(x)])' ≡ ∃x [P(x) ∧ Q(x)'].

### Sıranın önemi

∀x ∃y ile ∃y ∀x aynı şey değildir. "Her doğal sayıdan büyük bir doğal sayı vardır" (∀x ∃y y > x) doğrudur; "Her doğal sayıdan büyük bir doğal sayı vardır ve bu sayı hepsi için aynıdır" (∃y ∀x y > x) yanlıştır. Genel kural: ∃y ∀x P ⇒ ∀x ∃y P her zaman doğrudur; tersi genelde yanlıştır. Limit tanımı (∀ε ∃δ) ve düzgün süreklilik ile süreklilik farkı da bu sıra meselesine dayanır.

:::ornek Örnek 2 — Niceleyicili önermenin olumsuzu
"∀ε > 0, ∃N ∈ ℕ, ∀n ≥ N: |aₙ − L| < ε" önermesinin olumsuzu aşağıdakilerden hangisidir?
A) ∃ε > 0, ∀N ∈ ℕ, ∃n ≥ N: |aₙ − L| ≥ ε
B) ∀ε > 0, ∃N ∈ ℕ, ∀n ≥ N: |aₙ − L| ≥ ε
C) ∃ε > 0, ∃N ∈ ℕ, ∃n ≥ N: |aₙ − L| ≥ ε
D) ∃ε > 0, ∀N ∈ ℕ, ∀n ≥ N: |aₙ − L| < ε
E) ∀ε > 0, ∀N ∈ ℕ, ∃n ≥ N: |aₙ − L| > ε
---
**Cevap: A.** Verilen önerme "(aₙ) dizisi L'ye yakınsar" tanımıdır. Olumsuzlamada üç niceleyici sırasıyla ∃, ∀, ∃ olur ve < eşitsizliği ≥ olur. Anlamı: Öyle bir ε vardır ki ne kadar ileri gidilirse gidilsin, L'den en az ε uzakta bir terim bulunur. B yalnız yüklemi değiştirir; C tüm niceleyicileri ∃ yapar; D yüklemi olumsuzlamaz; E ise ilk niceleyiciyi değiştirmez ve < yerine > yazar (eşitlik durumu kaybolur).
:::

**Sınav ipucu:** Olumsuzlama sorusunda üç şeyi sırayla kontrol edin: her niceleyici değişti mi, sıra korundu mu, yüklem (eşitsizliğin eşit durumu dahil) doğru olumsuzlandı mı?

## 3. İspat Yöntemleri

ÖABT'de ispat yöntemleri iki biçimde sorulur: verilen bir ispatın hangi yöntemle yapıldığını tanıma ve bir ispatın eksik adımını ya da hatasını bulma. Ayrıca alan eğitimi sorularında öğrencilerin "örnek denemeyi ispat sanma" yanılgısı sık işlenir.

### Doğrudan ispat

p ⇒ q'yu göstermek için p doğru kabul edilip tanımlar ve önceki teoremlerle q'ya ulaşılır. Örnek: "a ve b tek ise ab tektir." a = 2m + 1, b = 2n + 1 ⇒ ab = 4mn + 2m + 2n + 1 = 2(2mn + m + n) + 1.

### Karşıt ters ile ispat

p ⇒ q yerine q' ⇒ p' gösterilir. "n² çift ise n çifttir" önermesinde n² = 2k'dan n'ye ulaşmak zordur; ama "n tek ise n² tektir" doğrudan gösterilir. Hipotez karmaşık, sonucun değili basitse bu yöntem seçilir.

### Olmayana ergi (çelişki ile ispat)

Kanıtlanacak q'nun değili varsayılır ve bir çelişkiye (r ∧ r') ulaşılır. Klasik örnekler: √2'nin irrasyonelliği ve asal sayıların sonsuzluğu (Öklid: sonlu sayıda asal varsa p₁p₂…pₖ + 1 hiçbirine bölünmez).

### Matematiksel tümevarım

P(n) önermesinin her n ≥ n₀ için doğruluğunu göstermek için iki adım gerekir:
1. **Temel adım:** P(n₀) doğrudur.
2. **Tümevarım adımı:** Her k ≥ n₀ için P(k) doğruysa P(k + 1) de doğrudur.

Güçlü tümevarımda hipotez P(n₀), …, P(k)'nin hepsidir; aritmetiğin temel teoreminin (her n ≥ 2 asal çarpanlara ayrılır) ispatı böyle yapılır. Temel adım atlanırsa geçersiz "ispatlar" üretilebilir: "n = n + 1" önermesinde tümevarım adımı geçer (k = k + 1 ⇒ k + 1 = k + 2) ama temel adım hiçbir n için doğru değildir.

:::ornek Örnek 3 — Tümevarım adımı
Her n ≥ 1 için 1·2 + 2·3 + … + n(n + 1) = n(n + 1)(n + 2)/3 eşitliği tümevarımla ispatlanırken, P(k) kabul edildikten sonra eşitliğin sol tarafına eklenmesi gereken terim ve ulaşılması gereken sağ taraf aşağıdakilerden hangisidir?
A) (k + 1)(k + 2) eklenir; (k + 1)(k + 2)(k + 3)/3 elde edilmelidir.
B) k(k + 1) eklenir; (k + 1)(k + 2)(k + 3)/3 elde edilmelidir.
C) (k + 1)(k + 2) eklenir; k(k + 1)(k + 2)/3 elde edilmelidir.
D) (k + 2)(k + 3) eklenir; (k + 1)(k + 2)(k + 3)/3 elde edilmelidir.
E) (k + 1)² eklenir; (k + 1)(k + 2)/3 elde edilmelidir.
---
**Cevap: A.** (k + 1). terim n(n + 1) ifadesinde n = k + 1 yazılarak (k + 1)(k + 2) olur. Hesap: k(k + 1)(k + 2)/3 + (k + 1)(k + 2) = (k + 1)(k + 2)(k + 3)/3; bu da formülde n yerine k + 1 yazılmış hâlidir. B, k. terimi yeniden ekler; C, hedef ifadeyi güncellemez; D bir sonraki terimi ekler.
:::

### Aksine örnek ve varlık ispatları

"Her x için P(x)" iddiasını çürütmek için P'yi sağlamayan tek bir x yeterlidir. Ünlü örnek: n² + n + 41, n = 0, …, 39 için asaldır; ama n = 40 için 41²'ye eşittir.

Güvercin yuvası ilkesi: n + 1 nesne n kutuya yerleştirilirse en az bir kutuda en az iki nesne bulunur; genel biçimde kn + 1 nesne varsa bir kutuda en az k + 1 nesne bulunur. Bu ilke, hangi kutunun dolu olduğunu söylemeden varlığı kanıtlar (yapılandırıcı olmayan ispat).

:::ornek Örnek 4 — Güvercin yuvası
1'den 20'ye kadar olan tam sayılardan rastgele seçilen kaç sayı, toplamı 21 olan iki sayının seçilmiş olmasını kesinlikle garanti eder?
A) 10
B) 11
C) 12
D) 20
E) 21
---
**Cevap: B.** Toplamı 21 olan çiftler {1, 20}, {2, 19}, …, {10, 11} olmak üzere 10 kutu oluşturur. Her kutudan bir sayı seçilerek 10 sayı alınabilir ve hiçbir çiftin toplamı 21 olmaz. 11. sayı mutlaka bir kutudan ikinci sayı olur. 10 seçeneği en kötü durumu gözden kaçırır; 20 ve 21 gereğinden büyüktür.
:::

:::dikkat Sık yapılan hata
"Örneklerle doğruladım, öyleyse doğrudur" ve "bir örnek bulamadım, öyleyse yanlıştır" iki ayrı mantık hatasıdır. Evrensel önerme örnekle ispatlanmaz, tek aksine örnekle çürütülür. Varlık önermesi (∃) ise tek örnekle ispatlanır. Tümevarımda temel adımı n = 1 almak da her zaman doğru değildir: 2ⁿ > n² için temel adım n = 5 olmalıdır.
:::

**Sınav ipucu:** Bir ispat verilip yöntemi sorulduğunda ilk cümleye bakın: "… olmadığını varsayalım" olmayana ergi, "n tek olsun" (sonucun değili) karşıt ters, "n = 1 için…" tümevarımdır.

## 4. Kümeler

### Temel işlemler ve sayma

A ∪ B, A ∩ B, A \ B, A' ve A △ B = (A \ B) ∪ (B \ A) işlemleri önermeler mantığındaki ∨, ∧, ∧', ', ⊻ bağlaçlarının küme karşılıklarıdır. Bu nedenle De Morgan kuralları (A ∪ B)' = A' ∩ B', (A ∩ B)' = A' ∪ B' ve dağılma kuralları aynı biçimde geçerlidir.

Eleman sayısı formülleri:
- s(A ∪ B) = s(A) + s(B) − s(A ∩ B)
- s(A ∪ B ∪ C) = s(A) + s(B) + s(C) − s(A ∩ B) − s(A ∩ C) − s(B ∩ C) + s(A ∩ B ∩ C)
- s(P(A)) = 2^s(A); r elemanlı alt küme sayısı C(n, r)
- s(A × B) = s(A)·s(B)

:::ornek Örnek 5 — İçerme-dışarma
1'den 300'e kadar olan tam sayılardan kaç tanesi 3, 5 ya da 7 sayılarından en az birine bölünür?
A) 156
B) 162
C) 170
D) 177
E) 183
---
**Cevap: B.** 3'e bölünen 100, 5'e 60, 7'ye 42 sayı vardır. 15'e 20, 21'e 14, 35'e 8, 105'e 2 sayı bölünür. İçerme-dışarma: 100 + 60 + 42 − 20 − 14 − 8 + 2 = 162. Üçlü kesişimi eklemeyi unutan 160'a, ikili kesişimleri çıkarmayan 202'ye ulaşır; 156 gibi değerler ise taban fonksiyonunu yanlış uygulamaktan doğar.
:::

### Kuvvet kümesi ve kartezyen çarpım

P(A) A'nın tüm alt kümelerinin kümesidir; ∅ ve A her zaman P(A)'nın elemanıdır. Önemli özellikler: A ⊆ B ⇔ P(A) ⊆ P(B); P(A ∩ B) = P(A) ∩ P(B); fakat P(A ∪ B) genelde P(A) ∪ P(B)'den büyüktür. Kartezyen çarpımda sıra önemlidir: A × B ≠ B × A (A ≠ B ve ikisi de boş değilse).

### Sayılabilirlik

ℕ ile birebir eşlenebilen kümelere sayılabilir sonsuz denir. ℤ (0, 1, −1, 2, −2, … sıralamasıyla), ℚ (Cantor'un köşegen sayımıyla), ℤ × ℤ ve cebirsel sayılar sayılabilirdir. Sayılabilir sayıda sayılabilir kümenin birleşimi sayılabilirdir. Cantor'un köşegen yöntemi ise (0, 1) aralığının sayılamaz olduğunu gösterir: varsayılan her listede, n. sayının n. basamağını değiştirerek listede olmayan bir sayı kurulur. Sonuç olarak ℝ sayılamaz, irrasyonel sayılar ve aşkın sayılar kümesi de sayılamazdır.

**Sınav ipucu:** Sayılabilirlik sorusunda "sonlu ya da sayılabilir yapı taşlarının sayılabilir birleşimi mi?" diye sorun; cevap evetse küme sayılabilirdir. ℝ'nin bir aralığını içeren her küme sayılamaz.

## 5. Bağıntılar

### Tanım ve özellikler

A'dan B'ye bir bağıntı A × B'nin bir alt kümesidir; A'da bağıntı ise A × A'nın alt kümesidir. A'daki β bağıntısı için:
- **Yansıma:** Her a ∈ A için (a, a) ∈ β.
- **Simetri:** (a, b) ∈ β ⇒ (b, a) ∈ β.
- **Ters simetri:** (a, b) ∈ β ve (b, a) ∈ β ⇒ a = b.
- **Geçişme:** (a, b) ∈ β ve (b, c) ∈ β ⇒ (a, c) ∈ β.

Simetri ile ters simetri birbirinin olumsuzu değildir: köşegen bağıntısı ikisini birden sağlar. Geçişme koşulu "boş yere" sağlanabilir: {(1, 2)} bağıntısı geçişkendir, çünkü (1, 2) ile zincirlenecek (2, x) ikilisi yoktur.

### Bağıntı sayıları

s(A) = n için:

| Tür | Sayı |
|---|---|
| Tüm bağıntılar | 2^(n²) |
| Yansıyan | 2^(n² − n) |
| Simetrik | 2^(n(n + 1)/2) |
| Yansıyan ve simetrik | 2^(n(n − 1)/2) |
| Ters simetrik | 2ⁿ·3^(n(n − 1)/2) |
| Denklik bağıntısı | Bell sayısı Bₙ (1, 2, 5, 15, 52, …) |

:::ornek Örnek 6 — Bağıntı sayımı
3 elemanlı bir kümede tanımlanan bağıntılardan kaç tanesi hem yansıyan hem simetriktir?
A) 6
B) 8
C) 27
D) 64
E) 512
---
**Cevap: B.** Köşegendeki 3 ikili zorunludur. Köşegen dışında 3 çift {(a, b), (b, a)} vardır ve simetri nedeniyle her çift birlikte seçilir ya da birlikte dışarıda kalır: 2³ = 8. 64 yalnız simetrik bağıntı sayısıdır (köşegen serbest bırakılır); 512 tüm bağıntılardır.
:::

### Denklik bağıntısı ve bölüntü

Yansıyan, simetrik ve geçişken bağıntıya denklik bağıntısı denir. a'nın denklik sınıfı [a] = {x : x β a}'dır. İki sınıf ya aynıdır ya ayrıktır; sınıfların birleşimi A'dır. Yani denklik sınıfları A'nın bir bölüntüsüdür ve her bölüntü de bir denklik bağıntısı tanımlar. Bu birebir eşleme, denklik bağıntısı sayısının bölüntü sayısına (Bell sayısı) eşit olmasını açıklar.

Klasik örnekler: ℤ'de mod n denkliği (n sınıf), ℤ × ℤ*'da (a, b) ~ (c, d) ⇔ ad = bc (rasyonel sayıların inşası), üçgenler arasında benzerlik.

:::ornek Örnek 7 — Denklik sınıfı
ℝ'de x β y ⇔ x − y ∈ ℤ bağıntısı tanımlanıyor. Buna göre aşağıdakilerden hangisi yanlıştır?
A) β bir denklik bağıntısıdır.
B) [0,3] sınıfı 2,3 sayısını içerir.
C) Her denklik sınıfı [0, 1) aralığında tam bir eleman içerir.
D) [√2] = [√2 − 1]'dir.
E) Denklik sınıflarının sayısı sonludur.
---
**Cevap: E.** x − x = 0 ∈ ℤ (yansıma), x − y ∈ ℤ ⇒ y − x ∈ ℤ (simetri), iki tam sayının toplamı tam sayıdır (geçişme); A doğrudur. 2,3 − 0,3 = 2 olduğundan B doğrudur. Her x'in sınıfı kesir kısmıyla belirlenir; C doğrudur ve bu da sınıfların [0, 1) aralığındaki her sayı için birer tane, yani sayılamaz sonsuz çoklukta olduğunu gösterir. D'de fark 1'dir, doğrudur. Sınıflar sonlu değildir.
:::

### Sıralama bağıntıları

Yansıyan, ters simetrik ve geçişken bağıntı kısmi sıralamadır: (ℝ, ≤), (P(A), ⊆), (ℕ⁺, |). Her iki eleman karşılaştırılabiliyorsa tam (doğrusal) sıralamadır; (ℝ, ≤) tamdır, (ℕ⁺, |) değildir (2 ile 3 karşılaştırılamaz). ℤ'de bölünebilme kısmi sıralama değildir, çünkü 2 | −2 ve −2 | 2 iken 2 ≠ −2.

:::dikkat Sık yapılan hata
Geçişmeyi denetlerken yalnız "göze çarpan" zincirlere bakılır ve (a, a) içeren zincirler unutulur. Ayrıca simetrik ve geçişken bir bağıntının yansıyan olduğu sanılır; oysa ∅ bağıntısı ya da {(1, 1)} bağıntısı {1, 2} kümesinde simetrik ve geçişken olduğu hâlde yansıyan değildir. "Simetrik + geçişken ⇒ yansıyan" ispatındaki hata, her a'nın bir b ile ilişkili olduğunu varsaymaktır.
:::

**Sınav ipucu:** Bağıntı özelliği sorularında ikilileri tabloya ya da yönlü grafa dökün; yansıma köşegen, simetri çift yönlü oklar, geçişme ise "iki adımda gidilen her yere tek adımda gidilebiliyor mu?" sorusudur.

## 6. Fonksiyonlar ve İşlemler

### Tanım ve türler

f: A → B fonksiyonu, A'nın her elemanını B'nin yalnız bir elemanıyla eşleyen bağıntıdır. A tanım kümesi, B değer kümesi, f(A) görüntü kümesidir. Fonksiyonun türü yalnız kurala değil, tanım ve değer kümesine de bağlıdır:
- **Birebir (injektif):** f(x₁) = f(x₂) ⇒ x₁ = x₂.
- **Örten (sürjektif):** f(A) = B.
- **Birebir örten (bijektif):** her ikisi; ancak bu durumda f⁻¹: B → A fonksiyonu vardır.

Reel fonksiyonlarda birebirlik için kesin monotonluk ya da yatay doğru testi kullanılır.

### Fonksiyon sayıları

s(A) = m, s(B) = n için:
- Tüm fonksiyonlar: nᵐ
- Birebir fonksiyonlar (m ≤ n): n!/(n − m)!
- Birebir örten (m = n): n!
- Örten fonksiyonlar (m ≥ n): Σ (k = 0'dan n'ye) (−1)ᵏ C(n, k)(n − k)ᵐ = n!·S(m, n)
- Sabit fonksiyonlar: n

:::ornek Örnek 8 — Örten fonksiyon sayısı
5 elemanlı bir kümeden 3 elemanlı bir kümeye kaç örten fonksiyon tanımlanabilir?
A) 60
B) 90
C) 120
D) 150
E) 243
---
**Cevap: D.** İçerme-dışarma: 3⁵ − 3·2⁵ + 3·1⁵ = 243 − 96 + 3 = 150. Kontrol: S(5, 3) = 25 ve 3!·25 = 150. 243 tüm fonksiyonlardır. 90 ve 60 gibi değerler, ikişerli blokları farklı yollarla sayıp tekrarları dikkate almamaktan doğar.
:::

### Bileşke ve ters fonksiyon

(g ∘ f)(x) = g(f(x)); bileşke birleşmelidir ama genelde değişmeli değildir. Bileşke ile birebirlik-örtenlik ilişkisi:
- f ve g birebir ⇒ g ∘ f birebir; f ve g örten ⇒ g ∘ f örten.
- g ∘ f birebir ⇒ f birebir (g olmayabilir).
- g ∘ f örten ⇒ g örten (f olmayabilir).
- (g ∘ f)⁻¹ = f⁻¹ ∘ g⁻¹ (çorap-ayakkabı kuralı).

f(x) = (ax + b)/(cx + d) için f⁻¹(x) = (−dx + b)/(cx − a); yani a ile d yer ve işaret değiştirir.

:::ornek Örnek 9 — Bileşkeden fonksiyon bulma
f(x) = 3x − 2 ve (g ∘ f)(x) = 9x² − 12x + 7 olduğuna göre g(4) kaçtır?
A) 7
B) 11
C) 19
D) 23
E) 31
---
**Cevap: C.** f(x) = 4 ⇒ 3x − 2 = 4 ⇒ x = 2 bulunur ve g(4) = g(f(2)) = (g ∘ f)(2) = 9·4 − 24 + 7 = 19 olur. Genel yoldan kontrol: t = 3x − 2 için (3x − 2)² = 9x² − 12x + 4 olduğundan 9x² − 12x + 7 = t² + 3, yani g(t) = t² + 3 ve g(4) = 19. 23, sabit terimi yanlış dengeleyip g(t) = t² + 7 yazmaktan doğar. 7 ise f(x) = 4 denklemi kurulmadan x = 0 koymaktır, yani (g ∘ f)(0) değeridir.
:::

### İkili işlem

A'da ∗ işlemi A × A → A fonksiyonudur (kapalılık tanımın içindedir). Özellikler: değişme (a ∗ b = b ∗ a), birleşme, birim eleman (a ∗ e = e ∗ a = a), ters eleman (a ∗ a' = e), yutan eleman (a ∗ z = z). a ∗ b = a + b + kab işleminde birim 0'dır, a'nın tersi −a/(1 + ka)'dır ve −1/k yutan elemandır; bu nedenle −1/k'nin tersi yoktur.

:::dikkat Sık yapılan hata
Ters eleman ararken birim elemanı bulmadan "toplamsal ters" (−a) ya da "çarpımsal ters" (1/a) yazmak yaygın bir hatadır. Ters eleman daima o işlemin birim elemanına göre tanımlanır; önce e bulunur, sonra a ∗ x = e çözülür. Benzer biçimde f⁻¹(x) ile 1/f(x) farklı nesnelerdir.
:::

**Sınav ipucu:** Bileşke sorularında içteki fonksiyonun değerini veren x'i bulup dış fonksiyona koymak, g'yi açıkça bulmaktan hızlıdır; yine de iki yoldan birini kontrol için kullanın.

## 7. Karmaşık Sayılar

### Cebirsel biçim

i² = −1 olmak üzere z = a + bi; Re(z) = a, Im(z) = b. Eşlenik z̄ = a − bi, modül |z| = √(a² + b²). Temel özellikler: z·z̄ = |z|², |z₁z₂| = |z₁||z₂|, |z₁/z₂| = |z₁|/|z₂|, (z₁ + z₂)‾ = z̄₁ + z̄₂, (z₁z₂)‾ = z̄₁z̄₂. Bölmede pay ve payda paydanın eşleniğiyle çarpılır. Reel katsayılı polinomun karmaşık kökleri eşlenik çiftler hâlinde bulunur.

iⁿ değeri üssün 4 ile bölümünden kalana göre bulunur: kalan 0 → 1, 1 → i, 2 → −1, 3 → −i. Ardışık dört kuvvetin toplamı 0'dır: iⁿ + iⁿ⁺¹ + iⁿ⁺² + iⁿ⁺³ = 0.

:::ornek Örnek 10 — Karmaşık denklem
z karmaşık sayısı için 2z − i·z̄ = 3 olduğuna göre |z| kaçtır?
A) √2
B) √5
C) 3
D) √10
E) 5
---
**Cevap: B.** z = a + bi ⇒ z̄ = a − bi ve i·z̄ = b + ai. Buna göre 2z − i·z̄ = (2a − b) + (2b − a)i = 3 + 0i. Reel ve sanal kısımlar eşitlenir: 2a − b = 3 ve 2b − a = 0. İkinci denklemden a = 2b, birinciden 3b = 3 ⇒ b = 1, a = 2; z = 2 + i ve |z| = √5. i·z̄'yi −b + ai almak (i·(−bi) = +b olduğunu unutmak) farklı bir sistem ve yanlış modül verir; 3 seçeneği ise sağ taraftaki sayının modülünü cevap sanmaktır.
:::

### Kutupsal biçim ve De Moivre

z = r(cos θ + i sin θ) = r·cis θ, r = |z|, θ = arg z. Argüman belirlenirken noktanın bulunduğu bölgeye bakılır: −1 + √3i için tan θ = −√3 ama nokta II. bölgede olduğundan θ = 120°'dir.

Çarpma ve bölmede: z₁z₂ = r₁r₂ cis(θ₁ + θ₂), z₁/z₂ = (r₁/r₂) cis(θ₁ − θ₂). De Moivre formülü: zⁿ = rⁿ cis(nθ). Euler gösterimi: z = re^(iθ).

### Kök bulma

zⁿ = w = R cis φ denkleminin n farklı kökü vardır: z_k = R^(1/n) cis((φ + 2kπ)/n), k = 0, 1, …, n − 1. Kökler, merkezi orijin ve yarıçapı R^(1/n) olan çember üzerinde düzgün n-genin köşeleridir; köklerin toplamı (n ≥ 2 için) 0'dır.

:::ornek Örnek 11 — Kök bulma
z³ = 8i denkleminin kökleri için aşağıdakilerden hangisi yanlıştır?
A) Köklerden biri −2i'dir.
B) Köklerden biri √3 + i'dir.
C) Köklerin modülleri 2'dir.
D) Köklerin toplamı 0'dır.
E) Köklerden biri 2i'dir.
---
**Cevap: E.** 8i = 8 cis 90° ⇒ kökler 2 cis 30°, 2 cis 150°, 2 cis 270°; yani √3 + i, −√3 + i ve −2i. (2i)³ = 8i³ = −8i olduğundan 2i kök değildir. A, B ve C doğrudur; üç kök düzgün üçgen oluşturduğundan toplamları 0'dır, D de doğrudur.
:::

### Geometrik yer

| Koşul | Geometrik yer |
|---|---|
| ∣z − z₀∣ = r | Merkezi z₀, yarıçapı r olan çember |
| ∣z − z₀∣ < r | Çemberin iç bölgesi |
| ∣z − z₁∣ = ∣z − z₂∣ | z₁z₂ doğru parçasının orta dikmesi |
| ∣z − z₁∣ + ∣z − z₂∣ = 2a (2a > ∣z₁ − z₂∣) | Odakları z₁, z₂ olan elips |
| arg(z − z₀) = θ | z₀'dan çıkan ışın |

:::ornek Örnek 12 — Geometrik yer
Karmaşık düzlemde |z − 3 + 4i| ≤ 2 koşulunu sağlayan z noktaları için |z| ifadesinin alabileceği en büyük değer kaçtır?
A) 3
B) 5
C) 6
D) 7
E) 9
---
**Cevap: D.** |z − (3 − 4i)| ≤ 2, merkezi 3 − 4i ve yarıçapı 2 olan kapalı daireyi belirtir. Merkezin orijine uzaklığı |3 − 4i| = 5'tir. Orijine en uzak nokta, orijin-merkez doğrusu üzerinde merkezin ötesindeki noktadır: 5 + 2 = 7. En küçük değer 5 − 2 = 3'tür (bu, A çeldiricisidir). 5 yalnız merkezin uzaklığıdır.
:::

**Sınav ipucu:** Kuvvet ve kök sorularında hemen kutupsal biçime geçin; modül ve argümanı ayrı ayrı hesaplamak, çarpımı açmaktan hem hızlı hem güvenlidir.

## 8. Öğretimde Kavram Yanılgıları

ÖABT'nin alan eğitimi soruları bu konularda genellikle bir öğrenci ifadesi verir ve yanılgının adını ya da uygun öğretim etkinliğini sorar.

- **Karşıt ile koşulluyu eşitleme:** "Kare dikdörtgendir" doğru olduğundan "Dikdörtgen karedir" sanılır. Aksine örnek etkinlikleri ve Venn şemaları etkilidir.
- **Örneği ispat sanma (deneysel ispat şeması):** Harel ve Sowder'in ispat şemaları sınıflamasında öğrencinin birkaç örnekle ikna olması "deneysel" (empirik) ispat şemasıdır; hedef "analitik/tümdengelimsel" şemadır.
- **Fonksiyonu formülle eşitleme:** Tall ve Vinner'in kavram imajı-kavram tanımı ayrımı, öğrencinin zihnindeki dar imajın resmî tanımla çatışmasını açıklar. Tablo, ok diyagramı ve formülü olmayan eşlemelerle çalışmak imajı genişletir.
- **i'yi bir değişken gibi kullanma:** √(−4)·√(−9) = √36 = 6 hatası; doğrusu 2i·3i = −6'dır. √a·√b = √(ab) kuralı yalnız a, b ≥ 0 için geçerlidir.

:::ornek Örnek 13 — Sınıf içi vaka
Bir öğretmen, öğrencilerinden "Ardışık üç tam sayının toplamı 3'e bölünür." önermesini kanıtlamalarını ister. Ayşe 1 + 2 + 3, 4 + 5 + 6 ve 10 + 11 + 12 toplamlarını hesaplayıp önermenin doğru olduğunu söyler. Ayşe'nin yaklaşımı ve öğretmenin yapması gereken için aşağıdakilerden hangisi en uygundur?
A) Ayşe deneysel ispat şeması sergilemektedir; öğretmen n + (n + 1) + (n + 2) = 3(n + 1) genellemesine yönlendirmelidir.
B) Ayşe tümdengelimsel bir ispat yapmıştır; öğretmen onu onaylamalıdır.
C) Ayşe olmayana ergi kullanmıştır; öğretmen tümevarım önermelidir.
D) Ayşe aksine örnek aramaktadır; öğretmen daha büyük sayılar denemesini istemelidir.
E) Ayşe'nin üç örneği yeterlidir; çünkü her kalan sınıfından bir örnek seçmiştir.
---
**Cevap: A.** Ayşe sonlu sayıda örnekten genelleme yapmaktadır; bu Harel ve Sowder'in deneysel ispat şemasıdır. Öğretmen cebirsel genellemeyle örneklerin ardındaki yapıyı gösterdiğinde öğrenci tümdengelimsel şemaya geçer. B yanlıştır; ortada tümdengelim yoktur. Daha büyük sayılar denemek (D) yanılgıyı pekiştirir. E'deki gerekçe de geçersizdir; ilk terimin kalan sınıfı yapıyı açıklamaz, genel ifade gerekir.
:::

**Sınav ipucu:** Alan eğitimi sorusunda doğru şık çoğunlukla öğrencinin yanılgısını görünür kılan (bilişsel çatışma yaratan) ve genellemeye götüren etkinliktir; ezber, tanım tekrarı ve "daha çok örnek" seçenekleri genellikle çeldiricidir.

## 9. Özet Tablo ve Akılda Kalsın

| Konu | Anahtar bilgi |
|---|---|
| Koşullu önerme | Yalnız (1, 0) satırında yanlış; ≡ p' ∨ q ≡ q' ⇒ p' |
| Olumsuzlama | ∀ ↔ ∃, sıra korunur, yüklem olumsuzlanır |
| Tümevarım | Temel adım + P(k) ⇒ P(k + 1) |
| Aksine örnek | Evrenseli tek örnekle çürütür |
| Kuvvet kümesi | 2ⁿ eleman; ∩'ye dağılır, ∪'ye dağılmaz |
| Sayılabilirlik | ℕ, ℤ, ℚ sayılabilir; ℝ sayılamaz |
| Bağıntı sayısı | 2^(n²); yansıyan 2^(n² − n); simetrik 2^(n(n + 1)/2) |
| Denklik | Yansıma + simetri + geçişme ↔ bölüntü |
| Fonksiyon sayısı | nᵐ; birebir n!/(n − m)! |
| Bileşke | g ∘ f birebir ⇒ f birebir; örten ⇒ g örten |
| De Moivre | zⁿ = rⁿ cis(nθ) |
| Kökler | n kök, düzgün n-gen, toplam 0 |

:::akilda Akılda kalsın
- Koşulluya denk olan tek türev karşıt terstir.
- Niceleyicinin sırası değişirse önerme değişebilir: ∃∀ ⇒ ∀∃, tersi değil.
- Tümevarımın temel adımı iddianın doğru olmaya başladığı yerden seçilir.
- Simetrik + geçişken bağıntı yansıyan olmak zorunda değildir.
- Fonksiyonun birebir-örtenliği tanım ve değer kümesine bağlıdır.
- Ters eleman birim elemana göre bulunur.
- √a·√b = √(ab) negatif sayılarda geçerli değildir.
- Karmaşık kökün modülü |w|^(1/n), argümanları 360°/n aralıklıdır.
:::

**Sınav ipucu:** Konu geniş ama formül yükü az; asıl puan, tanımların koşullarını eksiksiz denetleyerek kazanılır.

## 10. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### Sık karşılaşılan soru tipleri

1. **Denklik ve totoloji:** Bir önermeye denk olanı ya da totolojiyi bulma. Strateji: önermeyi yanlış yapan satırı arayın; şıklar için aynı satırı deneyin.
2. **Olumsuzlama:** Niceleyicili, özellikle limit ve yakınsaklık tanımlarına benzeyen önermeler. Strateji: niceleyiciler, sıra ve yüklem üçlü denetimi.
3. **İspat yöntemi tanıma ve eksik adım:** Verilen ispatın yöntemini ya da tümevarım adımında eklenen terimi bulma.
4. **Sayma:** Bağıntı, fonksiyon, örten fonksiyon, denklik bağıntısı sayısı. Strateji: zorunlu ikilileri ayırın, kalan bağımsız seçimleri sayın.
5. **Öncüllü kavram soruları:** Bileşke-birebirlik, kuvvet kümesi özellikleri, sayılabilirlik. Her öncülü ayrı bir aksine örnekle sınayın.
6. **Karmaşık sayı işlemi:** Bölme, modül, kuvvet, kök, geometrik yer. Kutupsal biçim ve modülün çarpımsallığı hız kazandırır.
7. **Alan eğitimi vakası:** Öğrenci ifadesindeki yanılgıyı adlandırma ve uygun etkinliği seçme.

### Çözüm stratejileri

- **Küçük aksine örnek kurun:** 2-3 elemanlı kümeler ve basit fonksiyonlar, öncüllü soruların çoğunu saniyeler içinde eler.
- **Şıkları geri yerine koyun:** Ters fonksiyon ve karmaşık denklem sorularında şıkkı denkleme koymak en güvenli kontroldür.
- **Formülleri türetin:** 2^(n² − n) gibi sayılar "zorunlu + serbest ikili" mantığından gelir.
- **Terimlere dikkat:** karşıt-ters-karşıt ters, birebir-örten, simetrik-ters simetrik çiftleri soru kökünde bilerek yan yana kullanılır.

**Sınav ipucu:** Bu konudaki soruların çoğu bir dakikadan kısa sürede çözülebilir; kazandığınız zamanı analiz ve cebirdeki uzun işlemli sorulara ayırın.

:::dayanak Kaynak ve dayanak
Bu anlatım, ÖSYM'nin ÖABT İlköğretim Matematik Öğretmenliği testinde yer alan temel matematik (mantık, kümeler, bağıntı, fonksiyon, işlem, karmaşık sayılar) ve alan eğitimi kapsamı esas alınarak özgün biçimde hazırlanmıştır. Tanım ve teoremler için lisans düzeyi kaynaklar: D. J. Velleman, How to Prove It; K. H. Rosen, Discrete Mathematics and Its Applications; J. W. Brown ve R. V. Churchill, Complex Variables and Applications. Alan eğitimi bölümü için: D. Tall ve S. Vinner (1981), Concept image and concept definition in mathematics; G. Harel ve L. Sowder (1998), Students' proof schemes. Örneklerdeki sayısal sonuçlar bilgisayar cebiriyle denetlenmiştir. Güncel sınav kapsamı ve ağırlıklar için ÖSYM kılavuzu esas alınmalıdır.
:::
