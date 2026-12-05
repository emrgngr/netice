:::bilgi Bu konuda neler öğreneceksiniz?
- Bölünebilme, bölme algoritması, Öklid algoritması, EBOB-EKOK ve Bézout eşitliği
- Asal sayılar, aritmetiğin temel teoremi, bölen sayısı ve bölen toplamı, Euler φ fonksiyonu
- Kongrüanslar; Fermat, Euler ve Wilson teoremleri; doğrusal kongrüanslar ve Çin kalan teoremi
- Diophantus denklemleri
- Grup aksiyomları, eleman mertebesi, alt grup, Lagrange teoremi, devirli gruplar
- Simetrik gruplar, permütasyonların mertebesi ve işareti; homomorfizma, çekirdek, normal alt grup
- Halka, tamlık bölgesi, cisim, ideal; Zₙ ve polinom bölüm halkaları
:::

## 1. Bölünebilme, EBOB ve Asal Sayılar

Sayılar teorisi ve soyut cebir, ÖABT'de "küçük ama keskin" sorularla temsil edilir: Bir kalan hesabı, bir mertebe ya da bir yapının grup veya cisim olup olmadığı sorulur. Bu soruların ortak noktası, doğru teoremi seçtiğinizde hesabın birkaç satırda bitmesidir. Bu nedenle bu konuda en önemli beceri, soruyu gördüğünüzde hangi teoremin devreye gireceğini tanımaktır.

### Bölme algoritması ve Öklid algoritması

a ve b > 0 tam sayıları için a = bq + r ve 0 ≤ r < b olacak biçimde tek q ve r vardır. Bu basit gerçek, EBOB(a, b) = EBOB(b, r) eşitliğini verir ve Öklid algoritmasının temelini oluşturur: ardışık bölmeler yapılır, son sıfırdan farklı kalan EBOB'dur.

**Bézout eşitliği:** a ve b'den en az biri sıfırdan farklı ise ax + by = EBOB(a, b) eşitliğini sağlayan x, y tam sayıları vardır. Ayrıca ax + by biçimindeki sayıların kümesi tam olarak EBOB(a, b)'nin katlarıdır. Sonuç: a ile b aralarında asal ⇔ ax + by = 1 çözümlüdür.

Diğer temel bağıntılar: EBOB(a, b)·EKOK(a, b) = a·b (pozitif a, b için); a | bc ve EBOB(a, b) = 1 ⇒ a | c (Öklid lemmasının genellemesi).

:::ornek Örnek 1 — Bézout katsayıları
119x + 84y = 7 eşitliğini sağlayan (x, y) tam sayı ikilisi aşağıdakilerden hangisidir?
A) (5, −7)
B) (−5, 7)
C) (7, −5)
D) (3, −4)
E) (1, −1)
---
**Cevap: A.** Öklid algoritması: 119 = 1·84 + 35; 84 = 2·35 + 14; 35 = 2·14 + 7; 14 = 2·7 + 0 ⇒ EBOB = 7. Geriye doğru: 7 = 35 − 2·14 = 35 − 2(84 − 2·35) = 5·35 − 2·84 = 5(119 − 84) − 2·84 = 5·119 − 7·84. Kontrol: 595 − 588 = 7. B seçeneği −7 verir; C seçeneği 833 − 420 = 413 olur. Bézout katsayıları tek değildir; genel çözüm x = 5 + 12t, y = −7 − 17t'dir.
:::

### Asal sayılar ve aritmetiğin temel teoremi

1'den büyük ve yalnız 1'e ve kendisine bölünen tam sayıya asal denir. **Aritmetiğin temel teoremi:** Her n > 1 tam sayısı asal çarpanlarına sıralama dışında tek türlü ayrılır. **Öklid teoremi:** Sonsuz çoklukta asal vardır (p₁p₂…pₖ + 1 sayısı listedeki hiçbir asala bölünmez).

Bir n sayısının asallığını sınamak için √n'den küçük ya da ona eşit asallara bölünüp bölünmediğine bakmak yeterlidir; çünkü n = ab ise a ve b'den biri √n'den büyük olamaz.

### Bölen fonksiyonları

n = p₁^a₁·p₂^a₂·…·pₖ^aₖ olsun.

| Fonksiyon | Formül | Örnek (n = 72 = 2³·3²) |
|---|---|---|
| Pozitif bölen sayısı d(n) | (a₁ + 1)(a₂ + 1)…(aₖ + 1) | 4·3 = 12 |
| Bölenler toplamı σ(n) | Π (pᵢ^(aᵢ + 1) − 1)/(pᵢ − 1) | 15·13 = 195 |
| Euler fonksiyonu φ(n) | n·Π(1 − 1/pᵢ) | 72·(1/2)·(2/3) = 24 |

φ(n), 1 ile n arasında n ile aralarında asal olan sayıların sayısıdır. φ çarpımsaldır: EBOB(m, n) = 1 ⇒ φ(mn) = φ(m)φ(n). Ayrıca Σ_{d | n} φ(d) = n.

:::ornek Örnek 2 — Bölen sayısı
Tam olarak 12 pozitif böleni olan en küçük pozitif tam sayı kaçtır?
A) 36
B) 48
C) 60
D) 72
E) 96
---
**Cevap: C.** 12 = 12, 6·2, 4·3, 3·2·2 ayrışımlarına karşılık n = p¹¹, p⁵q, p³q², p²qr biçimleri incelenir. En küçük asallar büyük üslere verilir: 2¹¹ = 2048, 2⁵·3 = 96, 2³·3² = 72, 2²·3·5 = 60. En küçüğü 60'tır. 36 = 2²·3²'nin 9, 48 = 2⁴·3'ün 10 böleni vardır; 72 ve 96'nın 12 böleni vardır ama 60'tan büyüktür.
:::

Sınav ipucu: Bölen sayısı ve φ sorularında önce sayıyı asal çarpanlarına ayırın; hesap hatalarının çoğu bu ilk adımda yapılır.

## 2. Kongrüanslar ve Modüler Aritmetik

### Temel özellikler

a ≡ b (mod n) ⇔ n | (a − b). Kongrüans bir denklik bağıntısıdır ve Z'yi n tane denklik sınıfına ayırır; bu sınıflar Zₙ = {0, 1, …, n − 1} kümesini oluşturur. a ≡ b ve c ≡ d (mod n) ise a + c ≡ b + d, ac ≡ bd ve aᵏ ≡ bᵏ (mod n)'dir.

**Bölme dikkat ister:** ac ≡ bc (mod n) ise a ≡ b (mod n/EBOB(c, n)). Örneğin 2·3 ≡ 2·8 (mod 10) ama 3 ≢ 8 (mod 10); doğru sonuç 3 ≡ 8 (mod 5)'tir.

### Büyük teoremler

| Teorem | İfade | Koşul |
|---|---|---|
| Fermat'nın küçük teoremi | a^(p − 1) ≡ 1 (mod p) | p asal, p ∤ a |
| Fermat (genel biçim) | aᵖ ≡ a (mod p) | p asal, her a |
| Euler teoremi | a^φ(n) ≡ 1 (mod n) | EBOB(a, n) = 1 |
| Wilson teoremi | (p − 1)! ≡ −1 (mod p) | p asal (ve tersi) |

Büyük üslü kalan sorularında üs, Fermat ya da Euler teoremiyle **p − 1'e ya da φ(n)'e göre** indirgenir. Bazen daha küçük bir devir vardır: 3³ ≡ 1 (mod 13) gibi. Devri doğrudan aramak çoğu zaman daha hızlıdır.

:::ornek Örnek 3 — Son basamak
7²²² sayısının birler basamağındaki rakam kaçtır?
A) 1
B) 3
C) 7
D) 9
E) 0
---
**Cevap: D.** Birler basamağı mod 10'daki kalandır. 7¹ = 7, 7² = 49 ≡ 9, 7³ ≡ 63 ≡ 3, 7⁴ ≡ 21 ≡ 1: devir 4'tür (Euler: φ(10) = 4). 222 = 4·55 + 2 ⇒ 7²²² ≡ 7² ≡ 9. Üssü 10'a göre indirgemek (222 mod 10 = 2) burada şans eseri aynı sonucu verse de genel olarak yanlış bir yöntemdir.
:::

### Doğrusal kongrüanslar ve Çin kalan teoremi

ax ≡ b (mod n) kongrüansı d = EBOB(a, n) olmak üzere ancak d | b ise çözümlüdür ve mod n'de **tam d tane** çözümü vardır. Çözüm için her taraf d'ye bölünür ve a/d'nin mod n/d'deki tersiyle çarpılır.

**Çin kalan teoremi:** n₁, n₂, …, nₖ ikişer ikişer aralarında asal ise x ≡ aᵢ (mod nᵢ) sistemi N = n₁n₂…nₖ modülüne göre tek çözüme sahiptir. Uygulamada iki yol vardır: (1) Mᵢ = N/nᵢ ve yᵢ ≡ Mᵢ⁻¹ (mod nᵢ) alınarak x = Σ aᵢMᵢyᵢ formülü; (2) ardışık yerine koyma. Kalanlar arasında ortak bir örüntü varsa (hepsi "1 eksik" gibi) çözüm çok kısalır.

:::ornek Örnek 4 — Sınıf senaryosu (Çin kalan teoremi)
Bir öğretmen, öğrencilerini 4'erli gruplara ayırdığında 3, 5'erli gruplara ayırdığında 4, 7'şerli gruplara ayırdığında 6 öğrenci artıyor. Öğrenci sayısı 200'den az olduğuna göre en fazla kaçtır?
A) 69
B) 104
C) 139
D) 179
E) 199
---
**Cevap: C.** Her durumda kalan, bölenden 1 eksiktir: x ≡ −1 (mod 4), x ≡ −1 (mod 5), x ≡ −1 (mod 7). Modüller aralarında asal olduğundan x ≡ −1 (mod 140), yani x = 139, 279, … 200'den küçük tek değer 139'dur. 199 seçeneği 199 = 4·49 + 3 ve 5·39 + 4 koşullarını sağlar ama 199 = 7·28 + 3 olduğundan üçüncü koşulu sağlamaz.
:::

### Diophantus denklemleri

ax + by = c denkleminin tam sayı çözümü ⇔ d = EBOB(a, b) | c. Bir (x₀, y₀) çözümü bulunduğunda genel çözüm x = x₀ + (b/d)t, y = y₀ − (a/d)t (t ∈ Z) biçimindedir. Pozitif çözüm sayısı soruluyorsa t için eşitsizlik kurulur.

:::dikkat Sık yapılan hata
Üs indirgemede modül ile üs karıştırılır: a^k (mod p) hesabında **taban** mod p'ye, **üs** ise mod (p − 1)'e göre indirgenir. Örneğin 3¹⁰⁰ (mod 7) için 100'ü 7'ye bölmek değil, 6'ya bölmek gerekir. Ayrıca Euler teoremi EBOB(a, n) = 1 koşulu olmadan uygulanamaz: 2⁴ = 16 ≢ 1 (mod 10).
:::

Sınav ipucu: Kalan sorularında önce küçük kuvvetleri yazıp devri bulun; devir, Fermat-Euler üssünü bölen daha küçük bir sayı olabilir.

## 3. Gruplar

### Tanım ve örnekler

Boş olmayan G kümesi ve ∗ işlemi için (G, ∗) şu dört koşulu sağlıyorsa gruptur: kapalılık, birleşme, birim elemanın varlığı ve her elemanın tersinin varlığı. Ayrıca a ∗ b = b ∗ a ise grup **abel** (değişmeli) grubudur.

| Yapı | Grup mu? | Gerekçe |
|---|---|---|
| (Z, +) | Evet, abel | Birim 0, ters −n |
| (N, +) | Hayır | Ters eleman yok |
| (Q∖{0}, ·) | Evet, abel | Birim 1, ters 1/q |
| (Zₙ, +) | Evet, abel | Mod n toplama |
| (Zₙ∖{0}, ·) | Ancak n asal ise | Aksi hâlde sıfır bölen |
| U(n) = {a : EBOB(a, n) = 1}, · | Evet, abel | Mertebesi φ(n) |
| Sₙ (permütasyonlar), ∘ | Evet; n ≥ 3 için abel değil | Mertebesi n! |
| GLₙ(R) (tersinir matrisler), · | Evet; n ≥ 2 için abel değil | det ≠ 0 |

Grupta sadeleştirme kuralı geçerlidir (ab = ac ⇒ b = c), birim ve ters tektir, (ab)⁻¹ = b⁻¹a⁻¹'dir.

### Mertebe, alt grup ve Lagrange teoremi

Bir a elemanının mertebesi, aⁿ = e olan en küçük pozitif n'dir. Toplamsal Zₙ'de k elemanının mertebesi n/EBOB(k, n)'dir. Ayrıca aᵐ = e ⇔ mertebe | m.

H ⊆ G, G'nin işlemiyle grup ise alt gruptur. Pratik test: H boş değil ve a, b ∈ H ⇒ ab⁻¹ ∈ H.

**Lagrange teoremi:** G sonlu ise her H alt grubu için |H|, |G|'yi böler; indeks [G : H] = |G|/|H|'dir. Sonuçları: (1) her elemanın mertebesi |G|'yi böler; (2) asal mertebeli grup devirlidir; (3) a^|G| = e (Euler ve Fermat teoremleri bunun özel hâlidir). Lagrange teoreminin tersi genel olarak doğru değildir: 12 mertebeli A₄ grubunun 6 mertebeli alt grubu yoktur.

### Devirli gruplar

G = ⟨a⟩ ise G devirlidir. Devirli gruplar abeldir ve her alt grupları da devirlidir. n mertebeli devirli grupta:

- Üreteç sayısı φ(n)'dir: aᵏ üreteçtir ⇔ EBOB(k, n) = 1.
- n'nin her d böleni için tam bir tane d mertebeli alt grup vardır; dolayısıyla alt grup sayısı d(n)'dir.
- Zₘ × Zₙ devirlidir ⇔ EBOB(m, n) = 1.

:::ornek Örnek 5 — Öncüllü grup sorusu
U(15) = {1, 2, 4, 7, 8, 11, 13, 14} çarpma grubu (mod 15) için verilen ifadelerden hangileri doğrudur?
I. Grubun mertebesi 8'dir.
II. 2 elemanının mertebesi 4'tür.
III. Grup devirlidir.
A) Yalnız I
B) Yalnız III
C) I ve II
D) I ve III
E) I, II ve III
---
**Cevap: C.** I: φ(15) = 8, doğru. II: 2² = 4, 2³ = 8, 2⁴ = 16 ≡ 1; mertebe 4, doğru. III: Elemanların mertebeleri incelenirse 4, 11, 14 mertebesi 2; 2, 7, 8, 13 mertebesi 4'tür. 8 mertebeli eleman olmadığından grup devirli değildir; yanlış. (Aslında U(15) ≅ Z₂ × Z₄'tür.) Grup mertebesinin 8 olması devirli olduğunu göstermez.
:::

:::ornek Örnek 6 — Alt grup sayısı
(Z₁₂, +) grubunun kaç tane alt grubu vardır?
A) 4
B) 5
C) 6
D) 12
E) 2
---
**Cevap: C.** Devirli grupta her pozitif d | 12 için tam bir alt grup vardır. 12'nin bölenleri 1, 2, 3, 4, 6, 12 olduğundan 6 alt grup vardır: ⟨0⟩, ⟨6⟩, ⟨4⟩, ⟨3⟩, ⟨2⟩, ⟨1⟩. A seçeneği, aşikâr alt grupları ({0} ve Z₁₂) saymamaktan doğar.
:::

Sınav ipucu: "Devirli midir?" sorusunda grup mertebesine eşit mertebeli bir eleman arayın; yoksa grup devirli değildir.

## 4. Permütasyonlar ve Homomorfizmalar

### Simetrik grup

Sₙ, {1, …, n} kümesinin tüm birebir örten dönüşümlerinin bileşke işlemiyle oluşturduğu gruptur; |Sₙ| = n!. Permütasyonlar devir gösterimiyle yazılır: (1 3 2), 1 → 3 → 2 → 1 demektir. Bileşke genellikle **sağdan sola** okunur: στ, önce τ sonra σ demektir.

- Ayrık devirlerin çarpımının mertebesi = devir uzunluklarının EKOK'u.
- k uzunluklu devir k − 1 yer değiştirmenin (transpozisyonun) çarpımıdır.
- Çift sayıda yer değiştirmeye ayrılan permütasyon çifttir. Çift permütasyonlar Aₙ alterne grubunu oluşturur; |Aₙ| = n!/2.

:::ornek Örnek 7 — Permütasyon bileşkesi
S₃'te σ = (1 2 3) ve τ = (1 2) olmak üzere στ (önce τ, sonra σ) aşağıdakilerden hangisidir?
A) (1 3)
B) (2 3)
C) (1 2)
D) (1 3 2)
E) Birim permütasyon
---
**Cevap: A.** στ(1) = σ(τ(1)) = σ(2) = 3; στ(2) = σ(1) = 2; στ(3) = σ(3) = 1. Dolayısıyla στ = (1 3). Ters sırayla τσ(1) = τ(2) = 1, τσ(2) = τ(3) = 3, τσ(3) = τ(1) = 2 ⇒ τσ = (2 3). στ ≠ τσ olması S₃'ün abel olmadığını gösterir; B seçeneği sıra hatasıdır.
:::

### Homomorfizma, normal alt grup, bölüm grubu

φ: G → H, her a, b için φ(ab) = φ(a)φ(b) sağlıyorsa homomorfizmadır. Sonuçları: φ(e) = e, φ(a⁻¹) = φ(a)⁻¹, φ(a)'nın mertebesi a'nın mertebesini böler. Çekirdek Çek φ = {a : φ(a) = e}, G'nin **normal alt grubudur**; φ birebir ⇔ Çek φ = {e}.

N normal alt grup (her g için gNg⁻¹ = N) ise G/N sol yan kümeleri bir grup oluşturur. Abel grubun her alt grubu normaldir; indeksi 2 olan her alt grup normaldir.

**Birinci izomorfizma teoremi:** G/Çek φ ≅ φ(G). Örneğin det: GLₙ(R) → R∖{0} örten homomorfizmasının çekirdeği SLₙ(R)'dir; dolayısıyla GLₙ(R)/SLₙ(R) ≅ R∖{0}.

Devirli gruplar arasında Zₘ → Zₙ homomorfizmalarının sayısı EBOB(m, n)'dir; çünkü 1'in görüntüsü b, m·b ≡ 0 (mod n) koşulunu sağlamalıdır.

:::ornek Örnek 8 — Çekirdek ve bölüm grubu
φ: (R, +) → (C∖{0}, ·), φ(t) = cos(2πt) + i·sin(2πt) homomorfizması için aşağıdakilerden hangisi doğrudur?
A) Çek φ = Z ve R/Z birim çemberle izomorftur.
B) Çek φ = {0} ve φ birebirdir.
C) Çek φ = R ve φ sabittir.
D) Çek φ = 2πZ ve görüntü tüm C∖{0}'dır.
E) φ bir homomorfizma değildir.
---
**Cevap: A.** φ(s + t) = φ(s)φ(t) olduğu Euler formülünden (e^(2πi(s + t)) = e^(2πis)·e^(2πit)) görülür. φ(t) = 1 ⇔ t tam sayıdır; Çek φ = Z. Görüntü |z| = 1 birim çemberidir (tüm C∖{0} değil). Birinci izomorfizma teoremiyle R/Z ≅ birim çember. D seçeneği, açı parametresi 2πt ile t'yi karıştırmaktadır.
:::

## 5. Halkalar ve Cisimler

### Tanımlar ve hiyerarşi

(R, +, ·) yapısı; (R, +) abel grubu, çarpma birleşmeli ve çarpma toplama üzerine dağılmalı ise **halkadır**. Değişmeli ve birimli halkalarda şu sınıflandırma kullanılır:

| Yapı | Koşul | Örnek | Karşı örnek |
|---|---|---|---|
| Tamlık bölgesi | Sıfır bölen yok (ab = 0 ⇒ a = 0 ya da b = 0) | Z, Z[x] | Z₆ (2·3 = 0) |
| Cisim | Sıfırdan farklı her eleman tersinir | Q, R, C, Zₚ | Z (2⁻¹ yok) |

Her cisim tamlık bölgesidir; **sonlu** her tamlık bölgesi cisimdir. Zₙ'de a tersinir ⇔ EBOB(a, n) = 1; aksi hâlde a (a ≠ 0) sıfır bölendir. Bu nedenle Zₙ cisim ⇔ tamlık bölgesi ⇔ n asal.

Bir halkanın **karakteristiği**, n·1 = 0 olan en küçük pozitif n'dir (yoksa 0). Tamlık bölgesinin karakteristiği 0 ya da bir asaldır. Zₘ × Zₙ'nin karakteristiği EKOK(m, n)'dir.

### İdealler ve bölüm halkaları

I ⊆ R, toplamsal alt grup ve her r ∈ R, a ∈ I için ra ∈ I ise idealdir. Z'nin bütün idealleri nZ biçimindedir; ⟨a, b⟩ = ⟨EBOB(a, b)⟩ ve aZ ∩ bZ = EKOK(a, b)Z.

Değişmeli birimli R'de: R/I cisimdir ⇔ I maksimal idealdir; R/I tamlık bölgesidir ⇔ I asal idealdir. F bir cisim olmak üzere F[x]/(p(x)) cisimdir ⇔ p(x), F üzerinde indirgenemez. Derece 2 ya da 3 olan polinom, ancak F'de kökü yoksa indirgenemezdir. p(x) derecesi n ve F = Zₚ ise bölüm cisminin eleman sayısı pⁿ'dir.

:::ornek Örnek 9 — Halka sınıflandırma
Aşağıdakilerden hangisi tamlık bölgesidir ancak cisim değildir?
A) Z₅
B) Z
C) Z₆
D) Q
E) Z₂ × Z₂
---
**Cevap: B.** Z'de ab = 0 ⇒ a = 0 ya da b = 0; sıfır bölen yoktur. Ancak 2'nin Z'de çarpımsal tersi olmadığından cisim değildir. Z₅ ve Q cisimdir (dolayısıyla tamlık bölgesidir). Z₆'da 2·3 = 0; Z₂ × Z₂'de (1, 0)·(0, 1) = (0, 0) olduğundan bunlar tamlık bölgesi bile değildir.
:::

:::ornek Örnek 10 — Sonlu cisimde ters eleman
F = Z₂[x]/(x² + x + 1) dört elemanlı cisminde x + 1 elemanının çarpımsal tersi aşağıdakilerden hangisidir?
A) 1
B) x
C) x + 1
D) 0
E) Tersi yoktur
---
**Cevap: B.** x² + x + 1, Z₂'de kök içermez (0 → 1, 1 → 1) ve indirgenemezdir; bölüm halkası 2² = 4 elemanlı bir cisimdir: {0, 1, x, x + 1}. Bu cisimde x² = −x − 1 = x + 1 (Z₂'de −1 = 1). x(x + 1) = x² + x = (x + 1) + x = 2x + 1 = 1. Dolayısıyla (x + 1)⁻¹ = x. 0'ın tersi olmaz; E seçeneği ise cisimde sıfırdan farklı her elemanın tersinin olduğunu gözden kaçırır.
:::

:::dikkat Sık yapılan hata
"Z bir halkadır ve her elemanın toplamsal tersi vardır, o hâlde cisimdir" çıkarımı yanlıştır; cisim olmak için **çarpımsal** ters gerekir. Ayrıca karakteristik ile eleman sayısı karıştırılmamalıdır: Z₄ × Z₆'nın 24 elemanı vardır ama karakteristiği 12'dir.
:::

Sınav ipucu: "Hangisi cisimdir?" sorusunda Zₙ için n'nin asallığına, polinom bölüm halkaları için polinomun o cisimde kökü olup olmadığına bakın.

## 6. Özet Tablo

| Konu | Anahtar sonuç |
|---|---|
| EBOB | Öklid algoritması; ax + by = EBOB(a, b) |
| Bölen sayısı | (a₁ + 1)(a₂ + 1)… |
| Euler fonksiyonu | φ(n) = n·Π(1 − 1/p) |
| Fermat / Euler | a^(p − 1) ≡ 1; a^φ(n) ≡ 1 |
| Wilson | (p − 1)! ≡ −1 (mod p) |
| Doğrusal kongrüans | d = EBOB(a, n), b'yi bölüyorsa d tane çözüm |
| Lagrange | Alt grup mertebesi grup mertebesini böler |
| Zₙ'de mertebe | n/EBOB(k, n) |
| Permütasyon mertebesi | Devir uzunluklarının EKOK'u |
| Zₙ cisim | n asal |

:::akilda Akılda kalsın
- Üs (p − 1)'e, taban p'ye göre indirgenir.
- Kalanlar hep "bölenden bir eksik" ise x ≡ −1 (mod EKOK).
- Devirli ⇒ abel; abel ⇏ devirli (Klein grubu).
- k uzunluklu devir: mertebe k, işaret (−1)^(k − 1).
- Sonlu tamlık bölgesi cisimdir.
- F[x]/(p) cisim ⇔ p indirgenemez.
:::

## 7. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### Sık karşılaşılan soru tipleri

1. **Kalan bulma:** Büyük üs, faktöriyel ya da toplam ifadelerin kalanı. Fermat, Euler, Wilson ya da devir bulma.
2. **Çin kalan teoremi ve senaryo soruları:** Gruplama, takvim, dizilme problemleri. Kalanlar arasında örüntü arayın.
3. **Bölen sayısı ve φ:** Doğrudan hesap ya da "tam olarak k böleni olan en küçük sayı" türü ters problemler.
4. **Grup aksiyomu denetimi:** "Hangisi gruptur?" Her aksiyomu sırayla deneyin; en çok ters eleman ve birleşme koşulu bozulur.
5. **Mertebe ve Lagrange:** Eleman mertebesi, alt grup sayısı, "hangi mertebe olamaz" soruları.
6. **Öncüllü yapı soruları:** Devirlilik, abellik, normal alt grup, tamlık bölgesi ve cisim kavramları birlikte sınanır. Klein grubu, S₃ ve Z₆ en verimli karşı örneklerdir.

### Çözüm stratejileri

- **Küçük modülde deneme:** Genel bir iddiayı küçük bir n (ör. n = 6 ya da 8) ile test etmek, yanlış öncülü hızla ortaya çıkarır.
- **Kontrol çarpımı:** Ters eleman ya da kongrüans çözümü bulduğunuzda çarpımı yapıp 1 ya da istenen kalanın çıktığını doğrulayın.
- **Şıkları bölünebilirlikle eleme:** Lagrange'a dayalı sorularda grup mertebesini bölmeyen şıklar doğrudan elenir.

:::dayanak Kaynak ve dayanak
Bu anlatım, ÖSYM'nin ÖABT Matematik alan bilgisi kapsamındaki soyut cebir ve sayılar teorisi konuları ile lisans düzeyi cebir ve sayılar teorisi derslerinde genel kabul görmüş tanım ve teoremler (Öklid, Fermat, Euler, Wilson, Lagrange, Çin kalan teoremi, birinci izomorfizma teoremi) esas alınarak özgün olarak hazırlanmıştır. Örneklerdeki sayısal sonuçlar bilgisayarla denetlenmiştir. Sınav kapsamı için güncel ÖSYM kılavuzu esas alınmalıdır.
:::
