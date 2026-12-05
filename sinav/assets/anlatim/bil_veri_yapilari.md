:::bilgi Bu konuda neler öğreneceksiniz?
- Algoritma analizi: zaman ve yer karmaşıklığı, Big-O, en iyi-ortalama-en kötü durum
- Doğrusal veri yapıları: dizi, yığın, kuyruk, bağlı liste ve kullanım alanları
- Ara ek, önek ve sonek gösterim; yığınla ifade hesaplama
- Ağaçlar: ikili ağaç, ikili arama ağacı, dolaşma yöntemleri, heap ve dengeli ağaçlar
- Graflar: gösterim yöntemleri, BFS ve DFS, en kısa yol ve en küçük kapsayan ağaç
- Arama algoritmaları ve hash tabloları
- Sıralama algoritmalarının adım adım işleyişi ve karşılaştırması
:::

## 1. Algoritma Analizi ve Big-O

Aynı problemi çözen iki algoritmadan hangisinin daha iyi olduğunu anlamak için çalışma süresini saniyeyle değil, **girdi boyutu n büyürken adım sayısının nasıl büyüdüğüyle** ölçeriz. Çünkü saniye cinsinden süre donanıma, dile ve derleyiciye bağlıdır; büyüme hızı ise algoritmanın kendi özelliğidir.

**Big-O (O)** gösterimi bir üst sınırdır: f(n) = O(g(n)), yeterince büyük n için f(n)'nin g(n)'nin sabit katını aşmadığını söyler. Big-Omega (Ω) alt sınır, Big-Theta (Θ) sıkı sınırdır. Sınavlarda çoğunlukla Big-O ve en kötü durum sorulur.

Sadeleştirme kuralları:

- Sabit katsayılar atılır: 5n → O(n).
- Baskın terim alınır: n² + 100n + 7 → O(n²).
- Logaritma tabanı önemsizdir: log₂ n ile log₁₀ n aynı sınıftadır.

| Karmaşıklık | Ad | Tipik örnek |
|---|---|---|
| O(1) | Sabit | Dizide indeksle erişim, yığına push |
| O(log n) | Logaritmik | İkili arama |
| O(n) | Doğrusal | Doğrusal arama, dizide en büyüğü bulma |
| O(n log n) | Doğrusal-logaritmik | Birleştirme sıralaması |
| O(n²) | Karesel | İç içe iki döngü, kabarcık sıralaması |
| O(2ⁿ) | Üstel | Saf özyinelemeli Fibonacci, alt küme üretme |
| O(n!) | Faktöriyel | Tüm permütasyonları deneme |

### Koddan karmaşıklık çıkarma

- Ardışık bloklar **toplanır**: O(n) + O(n²) = O(n²).
- İç içe döngüler **çarpılır**: dış n, iç n → O(n²).
- Döngü değişkeni her turda iki katına çıkıyor ya da yarıya iniyorsa döngü **O(log n)** kez döner.
- İç döngü dış değişkene bağlıysa (j = 1 … i) toplam 1 + 2 + … + n = n(n + 1)/2 → yine O(n²).

**Yer karmaşıklığı** algoritmanın girdiden bağımsız olarak kullandığı ek bellektir. Yerinde (in-place) sıralama algoritmaları O(1) ek bellek kullanır; birleştirme sıralaması O(n) ek bellek ister.

:::ornek Örnek 1 — karmaşıklık belirleme

| Satır | Kod |
|---|---|
| 1 | toplam ← 0 |
| 2 | i 1'den n'ye kadar: |
| 3 | → toplam ← toplam + i |
| 4 | k ← n |
| 5 | k > 1 olduğu sürece: |
| 6 | → j 1'den n'ye kadar: |
| 7 | → → toplam ← toplam + 1 |
| 8 | → k ← k div 2 |

Kodun zaman karmaşıklığı hangisidir?

A) O(n)
B) O(log n)
C) O(n log n)
D) O(n²)
E) O(n² log n)
---
**Doğru cevap: C.** İlk döngü O(n). İkinci kısımda k her turda yarıya indiğinden dış döngü log n kez, içteki for döngüsü her seferinde n kez döner: O(n log n). Ardışık bloklar toplanır: O(n) + O(n log n) = O(n log n). D, k'nin birer azaldığını varsaymaktan doğar.
:::

**Sınav ipucu:** "Yarıya bölme / iki katına çıkarma" gördüğünüz her döngüye log n yazın; sonra iç içe olanları çarpın, ardışık olanlardan büyüğünü alın.

## 2. Doğrusal Veri Yapıları

### Dizi

Bitişik bellek, sabit boyut (statik dizilerde), indeksle O(1) erişim. Ortaya ekleme ve silme elemanları kaydırmayı gerektirdiğinden O(n)'dir. Dinamik diziler (Python listesi, Java ArrayList) dolunca daha büyük bir alana kopyalanır.

### Yığın (stack)

**LIFO (Last In First Out)**: Son giren ilk çıkar. Yalnızca tepeden işlem yapılır.

| İşlem | Anlamı | Karmaşıklık |
|---|---|---|
| push(x) | Tepeye ekle | O(1) |
| pop() | Tepeden çıkar | O(1) |
| peek()/top() | Tepeye bak | O(1) |
| isEmpty() | Boş mu? | O(1) |

Boş yığından pop yapmaya **underflow**, dolu (dizi tabanlı) yığına push yapmaya **overflow** denir.

Kullanım alanları: fonksiyon çağrı yığını, geri al, tarayıcıda geri düğmesi, parantez eşleştirme, ifade dönüştürme ve hesaplama, DFS, özyinelemenin döngüye çevrilmesi.

### Kuyruk (queue)

**FIFO (First In First Out)**: İlk giren ilk çıkar. Arkadan ekleme (enqueue), önden çıkarma (dequeue).

- **Dairesel kuyruk:** Dizi tabanlı kuyrukta önden çıkan elemanların boşalttığı yerleri yeniden kullanır; indeksler mod kapasite ile ilerler.
- **Öncelik kuyruğu:** Elemanlar önceliğe göre çıkar; genellikle heap ile gerçeklenir.
- **Çift uçlu kuyruk (deque):** Her iki uçtan ekleme ve çıkarma yapılabilir.

Kullanım alanları: yazıcı iş sırası, CPU zamanlaması, BFS, ağ tamponları, çağrı merkezi sırası.

### Bağlı liste

Her **düğüm** veri ve sonraki düğümün adresini (işaretçi) tutar; listenin başı **head** ile gösterilir, son düğümün işaretçisi boştur (null).

| | Dizi | Bağlı liste |
|---|---|---|
| Bellek | Bitişik | Dağınık |
| Boyut | Sabit (statik) | Dinamik |
| i. elemana erişim | O(1) | O(n) |
| Başa ekleme | O(n) (kaydırma) | O(1) |
| Ek bellek | Yok | Her düğümde işaretçi |

Türleri: tek yönlü, **çift yönlü** (önceki ve sonraki işaretçi), **dairesel** (son düğüm baştakini gösterir). Yığın ve kuyruk hem dizi hem bağlı listeyle gerçeklenebilir.

:::ornek Örnek 2 — yığın ve kuyruk işlemleri
Boş bir yığın Y ve boş bir kuyruk K vardır. 1, 2, 3, 4 sayıları sırasıyla Y'ye push edilir. Ardından Y'den iki eleman pop edilip çıkış sırasıyla K'ya eklenir; sonra K'dan bir eleman çıkarılıp Y'ye push edilir. Son durumda Y'nin tepesindeki eleman hangisidir?
A) 1
B) 2
C) 3
D) 4
E) Y boştur.
---
**Doğru cevap: D.** Y = [1, 2, 3, 4] (tepe 4). İki pop: önce 4, sonra 3 çıkar; K'ya bu sırayla eklenir: K = [4, 3] (önde 4). K'dan çıkan ilk eleman 4'tür ve Y'ye push edilir: Y = [1, 2, 4]. Tepe 4. C seçeneği, kuyruğun da LIFO çalıştığını sanmaktan doğar.
:::

### İfade gösterimleri

| Gösterim | Örnek | Not |
|---|---|---|
| Ara ek (infix) | (A + B) × C | İnsanlar için doğal; parantez gerekir |
| Önek (prefix, Polonya) | × + A B C | İşleç önde |
| Sonek (postfix, ters Polonya) | A B + C × | İşleç sonda; parantez gerekmez |

**Sonek ifade hesaplama** yığınla yapılır: İşlenen gelince yığına it; işleç gelince iki eleman çek (önce çekilen sağ işlenendir), işlemi yap, sonucu yığına it. Sonda yığında kalan tek değer sonuçtur.

Örnek: 8 2 − 3 × hesabı: 8, 2 → − gelir, 8 − 2 = 6 → 3 → × gelir, 6 × 3 = 18.

:::ornek Örnek 3 — gösterim dönüşümü
(A − B) × (C + D) / E ifadesinin sonek gösterimi hangisidir?
A) A B − C D + × E /
B) A B C D − + × E /
C) A − B C + D × E /
D) A B − C D + E / ×
E) × − A B / + C D E
---
**Doğru cevap: A.** Parantezler önce: A B − ve C D +. Çarpma ile bölme eşit önceliklidir ve soldan sağa işlenir: önce (A − B) × (C + D) → A B − C D + ×, sonra bu sonuç E'ye bölünür → A B − C D + × E /. D seçeneği bölmeyi çarpmadan önce yapar; bu (A − B) × ((C + D) / E) ifadesine karşılık gelir ve soldan sağa kuralına aykırıdır.
:::

**Sınav ipucu:** Yığın-kuyruk sorularında her işlemden sonra yapının içeriğini köşeli parantezle yazın ve "tepe" ya da "ön" ucunu işaretleyin.

## 3. Ağaçlar

**Ağaç**, döngü içermeyen, hiyerarşik ve bağlantılı bir yapıdır. Temel terimler: **kök** (ebeveyni olmayan düğüm), **yaprak** (çocuğu olmayan düğüm), **derinlik** (kökten düğüme kenar sayısı), **yükseklik** (kökten en derin yaprağa kenar sayısı), **alt ağaç**. n düğümlü bir ağaçta n − 1 kenar bulunur.

### İkili ağaç

Her düğümün en çok iki çocuğu vardır. Kökün derinliği 0 ise:

- d. düzeyde en çok 2ᵈ düğüm,
- yüksekliği h olan ağaçta en çok 2ʰ⁺¹ − 1 düğüm,
- n düğümlü ikili ağacın yüksekliği en az ⌊log₂ n⌋.

**Tam (complete) ikili ağaç:** Son düzey hariç tüm düzeyler dolu, son düzey soldan doldurulmuş. **Dolu (full/proper) ikili ağaç:** Her düğümün 0 ya da 2 çocuğu var. (Terimler kaynaklara göre farklı adlandırılabilir; soru metnindeki tanımı esas alın.)

### Dolaşma (traversal) yöntemleri

| Yöntem | Sıra | Kullanım |
|---|---|---|
| Preorder | Kök – sol – sağ | Ağacı kopyalama, önek ifade |
| Inorder | Sol – kök – sağ | BST'de sıralı çıktı, ara ek ifade |
| Postorder | Sol – sağ – kök | Ağacı silme, sonek ifade |
| Düzey sırası | Düzey düzey, soldan sağa | BFS, kuyrukla |

### İkili arama ağacı (BST)

Her düğüm için sol alt ağaçtaki değerler küçük, sağ alt ağaçtaki değerler büyüktür. Arama, ekleme ve silme ağacın yüksekliği kadar sürer: Dengeli ağaçta O(log n), sıralı veriyle oluşturulmuş "çubuk" biçimli ağaçta O(n). **AVL** ve **kırmızı-siyah** ağaçlar döndürme işlemleriyle dengeyi koruyarak O(log n) garanti eder. AVL ağacında her düğümün sol ve sağ alt ağaç yükseklikleri arasındaki fark en çok 1'dir. Veritabanı dizinlerinde çok yollu dengeli **B-ağaçları** ve B+ ağaçları kullanılır.

BST'den silme üç durumda incelenir: yaprak doğrudan silinir; tek çocuklu düğümün yerine çocuğu geçer; iki çocuklu düğümün yerine inorder ardılı (sağ alt ağacın en küçüğü) ya da inorder öncülü (sol alt ağacın en büyüğü) getirilir.

:::ornek Örnek 4 — BST oluşturma ve dolaşma
Boş bir ikili arama ağacına sırasıyla 40, 25, 60, 10, 30, 50, 70, 35 değerleri ekleniyor. Bu ağacın postorder dolaşımı ve yüksekliği hangisidir? (Kökün derinliği 0'dır.)
A) 10, 35, 30, 25, 50, 70, 60, 40 – yükseklik 3
B) 10, 25, 30, 35, 40, 50, 60, 70 – yükseklik 3
C) 40, 25, 10, 30, 35, 60, 50, 70 – yükseklik 3
D) 10, 35, 30, 25, 50, 70, 60, 40 – yükseklik 4
E) 35, 30, 10, 25, 70, 50, 60, 40 – yükseklik 2
---
**Doğru cevap: A.** Ağaç: kök 40; solda 25 (çocukları 10 ve 30; 30'un sağ çocuğu 35); sağda 60 (çocukları 50 ve 70). En derin yol 40 → 25 → 30 → 35, yani 3 kenar; yükseklik 3. Postorder: sol alt ağaç (10, 35, 30, 25), sağ alt ağaç (50, 70, 60), kök (40). B inorder, C preorder dolaşımdır. D'de yükseklik düğüm sayısıyla (4) karıştırılmıştır.
:::

### Heap (yığın ağacı)

Tam ikili ağaçtır. **Max-heap**'te her düğüm çocuklarından büyük ya da eşit, **min-heap**'te küçük ya da eşittir; kök en büyük (ya da en küçük) elemandır. Tam ağaç olduğu için işaretçisiz biçimde dizide tutulur (0 tabanlı):

- sol çocuk = 2i + 1, sağ çocuk = 2i + 2, ebeveyn = (i − 1) div 2.

(1 tabanlı dizide sol çocuk 2i, sağ çocuk 2i + 1, ebeveyn i div 2'dir.)

Ekleme: Eleman sona eklenir ve ebeveyniyle karşılaştırılarak yukarı taşınır (O(log n)). En büyüğü silme: Son eleman köke taşınır ve aşağı itilir (O(log n)). Heap, öncelik kuyruğunun ve **yığın sıralamasının** temelidir.

:::dikkat Terim karışıklığı: "yığın" iki farklı şeydir
Türkçe kaynaklarda "yığın" sözcüğü hem LIFO veri yapısı **stack** hem de öncelik ağacı **heap** için kullanılabilir; ayrıca bellekte dinamik ayırma yapılan bölgeye de "heap" denir. Soruda İngilizce karşılık ya da LIFO/ağaç ipucu verilmişse ona göre yorumlayın. Heap sort, stack ile değil heap (yığın ağacı) ile çalışır.
:::

**Sınav ipucu:** BST sorularında ağacı mutlaka kâğıda çizin; dolaşma sırasını ağacın üzerinde kök konumunu işaretleyerek okuyun.

## 4. Graflar

**Graf** G = (V, E), düğümler (köşeler) ve kenarlardan oluşur. Kenarlar **yönlü** ya da **yönsüz**, **ağırlıklı** ya da **ağırlıksız** olabilir. Ağaç, döngüsüz bağlantılı bir graftır.

Temel özellikler:

- Yönsüz grafta derecelerin toplamı = 2 × kenar sayısı. Bu nedenle tek dereceli düğüm sayısı her zaman çifttir.
- n düğümlü yönsüz tam grafta n(n − 1)/2 kenar vardır.
- Bağlantılı n düğümlü bir grafta en az n − 1 kenar bulunur.

### Gösterim

| | Komşuluk matrisi | Komşuluk listesi |
|---|---|---|
| Yer | O(V²) | O(V + E) |
| "u-v arasında kenar var mı?" | O(1) | O(derece) |
| Uygun olduğu graf | Yoğun | Seyrek |

Yönsüz grafın komşuluk matrisi simetriktir.

### Dolaşma: BFS ve DFS

- **BFS (genişlik öncelikli):** Başlangıç düğümünden uzaklık sırasıyla, düzey düzey ilerler. **Kuyruk** kullanır. Ağırlıksız grafta en az kenarlı yolu bulur.
- **DFS (derinlik öncelikli):** Bir yolda gidebildiği kadar ilerler, sonra geri döner. **Yığın** ya da özyineleme kullanır. Döngü tespiti, topolojik sıralama ve bağlı bileşen bulmada kullanılır.

Her ikisi de komşuluk listesiyle O(V + E) sürede çalışır.

:::ornek Örnek 5 — BFS sırası
Yönsüz bir grafın kenarları: 1–2, 1–3, 2–4, 2–5, 3–6, 5–6. 1 numaralı düğümden başlayan genişlik öncelikli arama, komşuları küçükten büyüğe ziyaret ederse ziyaret sırası hangisidir?
A) 1, 2, 4, 5, 6, 3
B) 1, 2, 3, 4, 5, 6
C) 1, 3, 2, 6, 5, 4
D) 1, 2, 4, 5, 3, 6
E) 1, 2, 5, 6, 3, 4
---
**Doğru cevap: B.** Kuyruk: [1] → 1'i çıkar, komşuları 2 ve 3'ü ekle → [2, 3] → 2'yi çıkar, ziyaret edilmemiş komşuları 4 ve 5'i ekle → [3, 4, 5] → 3'ü çıkar, 6'yı ekle → [4, 5, 6] → kalanlar sırayla çıkar. Sıra 1, 2, 3, 4, 5, 6. A, DFS sırasıdır (1 → 2 → 4, geri, 5 → 6 → 3).
:::

### En kısa yol ve en küçük kapsayan ağaç

| Algoritma | Problem | Not |
|---|---|---|
| Dijkstra | Tek kaynaktan en kısa yollar | Negatif ağırlık olmamalı; açgözlü |
| Bellman-Ford | Tek kaynaktan en kısa yollar | Negatif ağırlıkla çalışır, negatif döngüyü tespit eder |
| Floyd-Warshall | Tüm çiftler arası en kısa yol | Dinamik programlama, O(V³) |
| Prim | En küçük kapsayan ağaç | Bir düğümden büyüyerek |
| Kruskal | En küçük kapsayan ağaç | Kenarları ağırlığa göre sıralayıp döngü oluşturmayanı ekler |

En küçük kapsayan ağaç, bağlantılı ağırlıklı bir grafın tüm düğümlerini döngüsüz biçimde birbirine bağlayan ve toplam ağırlığı en küçük olan ağaçtır; n düğüm için n − 1 kenar içerir.

:::ornek Örnek 6 — Kruskal uygulaması
A, B, C, D düğümlü yönsüz grafın kenar ağırlıkları: A–B 4, A–C 1, B–C 3, B–D 2, C–D 5. Kruskal algoritmasıyla bulunan en küçük kapsayan ağacın toplam ağırlığı kaçtır?
A) 6
B) 7
C) 8
D) 9
E) 10
---
**Doğru cevap: A.** Kenarlar artan sırada: A–C (1) eklenir; B–D (2) eklenir; B–C (3) eklenir ve iki parçayı birleştirir. Artık 3 kenar (n − 1) var; A–B (4) döngü oluşturacağından alınmaz. Toplam 1 + 2 + 3 = 6. 10, A–B'nin de eklenmesiyle; 7, B–C yerine A–B seçilmesiyle bulunur.
:::

**Sınav ipucu:** BFS'de "kuyruğu", DFS'de "yığını" adım adım yazın; komşu ziyaret sırası (alfabetik/küçükten büyüğe) soruda belirtilir, ona uyun.

## 5. Arama Algoritmaları ve Hash Tabloları

### Doğrusal arama

Dizinin başından sonuna her eleman tek tek karşılaştırılır. Sıralı olma şartı yoktur. En iyi durum O(1) (ilk eleman), en kötü O(n), ortalama yaklaşık n/2 karşılaştırma.

### İkili arama

**Sıralı** dizide ortadaki elemanla karşılaştırma yapılır; aranan küçükse sol yarıda, büyükse sağ yarıda aramaya devam edilir.

| Satır | Kod |
|---|---|
| 1 | alt ← 0, üst ← n − 1 |
| 2 | alt ≤ üst olduğu sürece: |
| 3 | → orta ← (alt + üst) div 2 |
| 4 | → eğer A[orta] = x ise döndür orta |
| 5 | → değilse eğer A[orta] < x ise alt ← orta + 1 |
| 6 | → değilse üst ← orta − 1 |
| 7 | döndür −1 |

Her adımda aralık yarıya indiği için en kötü durumda yaklaşık ⌊log₂ n⌋ + 1 karşılaştırma yapılır: 1000 elemanda 10, 1.000.000 elemanda 20.

### Hash tablosu

Anahtar, **hash fonksiyonu** ile tablo indeksine dönüştürülür; örneğin h(k) = k mod m. Ortalama arama, ekleme ve silme O(1)'dir. İki anahtarın aynı yuvaya düşmesine **çakışma** denir:

- **Zincirleme:** Aynı yuvadaki elemanlar bir bağlı listede tutulur.
- **Açık adresleme:** Boş yuva bulunana kadar yoklanır. Doğrusal yoklamada (h + 1), (h + 2)…; karesel yoklamada (h + 1²), (h + 2²)… denenir.

Doluluk oranı (eleman sayısı / yuva sayısı) arttıkça çakışmalar artar; tablo büyütülerek yeniden yerleştirme (rehashing) yapılır. En kötü durumda (tüm anahtarlar aynı yuvaya) erişim O(n)'ye düşer.

:::ornek Örnek 7 — hash ve çakışma
10 yuvalı (0–9) bir hash tablosunda h(k) = k mod 10 ve doğrusal yoklama kullanılmaktadır. Boş tabloya sırasıyla 23, 43, 13, 27 anahtarları eklenirse 27 hangi yuvaya yerleşir?
A) 3
B) 5
C) 6
D) 7
E) 8
---
**Doğru cevap: D.** 23 → yuva 3. 43 → 3 dolu, yuva 4. 13 → 3 ve 4 dolu, yuva 5. 27 → 27 mod 10 = 7; yuva 7 boş olduğundan doğrudan 7'ye yerleşir. C ve E seçenekleri, 27'nin de 3 numaralı kümeye yığıldığını sanmaktan doğar; oysa çakışma yalnız aynı hash değerine ya da dolu yuvaya düşen anahtarlar için yaşanır.
:::

## 6. Sıralama Algoritmaları

### Basit (karesel) algoritmalar

- **Kabarcık sıralaması (bubble):** Komşu elemanlar karşılaştırılıp gerekirse yer değiştirilir. Her geçişte en büyük eleman sona "kabarcık gibi" çıkar. Takas olmayan bir geçişte duran bayraklı sürüm sıralı dizide O(n)'dir.
- **Seçmeli sıralama (selection):** Her geçişte kalan kısmın en küçüğü bulunup başa alınır. Her durumda n(n − 1)/2 karşılaştırma yapar ama en çok n − 1 takas yapar.
- **Eklemeli sıralama (insertion):** Elemanlar tek tek alınıp soldaki sıralı kısımda doğru yere yerleştirilir (iskambil kâğıdı dizme gibi). Neredeyse sıralı ve küçük dizilerde çok verimlidir.

### Böl ve yönet algoritmaları

- **Birleştirme sıralaması (merge):** Dizi ikiye bölünür, parçalar özyinelemeli sıralanır, sıralı parçalar birleştirilir. Her durumda O(n log n), kararlı, O(n) ek bellek.
- **Hızlı sıralama (quick):** Bir pivot seçilir; küçükler sola, büyükler sağa bölünür; parçalar özyinelemeli sıralanır. Ortalama O(n log n), en kötü O(n²) (pivot hep en küçük ya da en büyük seçilirse). Yerinde çalışır, pratikte çok hızlıdır, kararlı değildir.

### Diğerleri

- **Yığın sıralaması (heap):** Diziden max-heap kurulur; kök sona alınıp heap küçültülür. O(n log n), yerinde, kararsız.
- **Sayma sıralaması, taban (radix) sıralaması:** Karşılaştırma yapmaz; anahtar aralığı küçük tam sayılarda doğrusal zamana yaklaşır.

| Algoritma | En iyi | Ortalama | En kötü | Ek bellek | Kararlı |
|---|---|---|---|---|---|
| Kabarcık | O(n)* | O(n²) | O(n²) | O(1) | Evet |
| Seçmeli | O(n²) | O(n²) | O(n²) | O(1) | Hayır |
| Eklemeli | O(n) | O(n²) | O(n²) | O(1) | Evet |
| Birleştirme | O(n log n) | O(n log n) | O(n log n) | O(n) | Evet |
| Hızlı | O(n log n) | O(n log n) | O(n²) | O(log n) | Hayır |
| Yığın | O(n log n) | O(n log n) | O(n log n) | O(1) | Hayır |

*Bayraklı sürüm.

Karşılaştırmaya dayalı sıralama algoritmaları en kötü durumda Ω(n log n)'den daha iyi olamaz; bu nedenle birleştirme ve yığın sıralaması bu bakımdan en iyidir.

:::ornek Örnek 8 — eklemeli sıralama izleme
[7, 3, 5, 1, 9] dizisine artan sırada eklemeli sıralama uygulanıyor. Üçüncü elemanın (5) yerleştirilmesinden hemen sonra dizi hangi durumdadır?
A) [3, 5, 7, 1, 9]
B) [3, 7, 5, 1, 9]
C) [1, 3, 5, 7, 9]
D) [3, 5, 1, 7, 9]
E) [5, 3, 7, 1, 9]
---
**Doğru cevap: A.** 1. adım: 3 alınır, 7'den küçük olduğu için başa geçer → [3, 7, 5, 1, 9]. 2. adım: 5 alınır, 7'den küçük, 3'ten büyük → [3, 5, 7, 1, 9]. B yalnız birinci adımın sonucu, C tam sıralı dizidir. Eklemeli sıralamada sol taraf her adımda kendi içinde sıralıdır; bu, seçmeli sıralamadan ayırt etmenin anahtarıdır (seçmelide sol taraf tüm dizinin en küçükleridir).
:::

:::ornek Örnek 9 — öncüllü karşılaştırma

I. Seçmeli sıralamanın karşılaştırma sayısı girdinin sıralı olup olmamasına bağlı değildir.

II. Hızlı sıralama her durumda birleştirme sıralamasından daha az karşılaştırma yapar.

III. İkili arama, sırasız bağlı listede O(log n) sürede çalışır.

Yukarıdakilerden hangileri doğrudur?

A) Yalnız I
B) Yalnız II
C) I ve II
D) I ve III
E) I, II ve III
---
**Doğru cevap: A.** I doğrudur: Seçmeli sıralama her geçişte kalan tüm elemanları tarar; toplam n(n − 1)/2 karşılaştırma sabittir. II yanlıştır: Hızlı sıralamanın en kötü durumu O(n²)'dir; "her durumda" ifadesi yanlıştır. III yanlıştır: İkili arama sıralı veri ve O(1) indeksle erişim ister; bağlı listede ortadaki düğüme erişim bile O(n)'dir.
:::

:::dikkat Sık yapılan hata
"İkili arama her zaman doğrusal aramadan iyidir" yargısı yanlıştır. İkili arama yalnızca sıralı ve rastgele erişimli (dizi) veride kullanılabilir. Sırasız veride önce sıralamak O(n log n) sürer; tek seferlik bir arama için doğrusal arama (O(n)) daha ucuzdur. Ayrıca "kararlı" ile "yerinde" kavramları karıştırılmamalıdır: Birleştirme sıralaması kararlıdır ama yerinde değildir; hızlı sıralama yerindedir ama kararlı değildir.
:::

**Sınav ipucu:** Bir sıralama sorusunda "k. geçişten sonra dizi" soruluyorsa algoritmanın değişmezine bakın: kabarcıkta son k eleman, seçmelide ilk k eleman yerine oturmuştur; eklemelide ilk k + 1 eleman kendi içinde sıralıdır.

## 7. Özet Tablo

| Yapı / algoritma | Anahtar bilgi |
|---|---|
| Yığın | LIFO; push/pop O(1); undo, çağrı yığını, DFS |
| Kuyruk | FIFO; BFS, yazıcı, CPU kuyruğu |
| Bağlı liste | Dinamik; erişim O(n), bilinen yerde ekleme O(1) |
| BST | Inorder sıralı; dengeli ise O(log n) |
| Heap | Dizide 2i + 1, 2i + 2; öncelik kuyruğu |
| Graf | Matris O(V²), liste O(V + E); BFS kuyruk, DFS yığın |
| Dijkstra / Prim / Kruskal | En kısa yol / MST / MST |
| İkili arama | Sıralı dizi; O(log n) |
| Hash | Ortalama O(1); zincirleme, açık adresleme |
| Sıralama | Birleştirme ve yığın O(n log n) garanti; hızlı en kötü O(n²) |

:::akilda Akılda kalsın
- Yığın tepeden, kuyruk iki uçtan çalışır: Yığın "tabak", kuyruk "sıra".
- Preorder kök önce, postorder kök sonda, inorder kök ortada.
- BFS kuyrukla genişler, DFS yığınla derinleşir.
- Yarıya bölünen her döngü log n getirir.
- Kararlı üçlü: kabarcık, eklemeli, birleştirme.
:::

## 8. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### Sık karşılaşılan soru tipleri

1. **İşlem dizisi soruları:** Yığın/kuyruk üzerinde push-pop dizisi; son durum ya da çıkış sırası.
2. **İfade dönüşümü ve hesaplama:** Ara ek ↔ sonek/önek; sonek ifadenin değeri.
3. **Ağaç soruları:** BST oluşturma, dolaşma sırası, yükseklik, düğüm sayısı, heap indeksleri.
4. **Graf soruları:** BFS/DFS sırası, kenar-derece hesabı, MST toplam ağırlığı, en kısa yol.
5. **Arama:** İkili aramada karşılaştırılan elemanlar, en çok karşılaştırma sayısı; hash yerleşimi.
6. **Sıralama izleme:** Belirli bir geçişten sonra dizinin durumu.
7. **Karmaşıklık:** Koddan Big-O çıkarma; algoritmaların en iyi/en kötü durum karşılaştırması.
8. **Uygulama eşleştirme:** Gerçek yaşam senaryosuna uygun veri yapısını seçme.

### Çözüm stratejileri

- Ağaç ve graf sorularında çizim yapmadan cevap aramayın; çizim 30 saniye sürer, hatayı büyük ölçüde önler.
- İzleme sorularında her adımı yazın; seçenekler genellikle bir adım eksik ya da fazla yapılmış durumlardır.
- Karmaşıklık sorularında önce döngü sayılarını, sonra iç içe/ardışık ilişkisini belirleyin.
- "Her zaman", "her durumda" ifadeleri içeren seçenekleri en kötü durum tablosuyla sınayın.

:::dayanak Kaynak ve dayanak
Bu anlatım, ÖABT Bilişim Teknolojileri Öğretmenliği alan bilgisi kapsamındaki veri yapıları ve algoritma analizi konuları esas alınarak, veri yapıları ve algoritmalar alanındaki genel kabul görmüş ders kitaplarında yer alan temel kavramlar doğrultusunda özgün olarak hazırlanmıştır. Bazı terimlerin (örneğin tam/dolu ikili ağaç, yığın/heap) Türkçe karşılıkları kaynaklara göre farklılık gösterebilir; soru metnindeki tanımlar esas alınmalıdır.
:::
