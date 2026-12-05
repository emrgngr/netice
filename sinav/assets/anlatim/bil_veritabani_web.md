:::bilgi Bu konuda neler öğreneceksiniz?
- Veritabanı ve veritabanı yönetim sistemi (VTYS) kavramları, veri modelleri
- İlişkisel modelin terimleri, anahtar türleri ve bütünlük kuralları
- Varlık-ilişki (ER) modeli ve ilişkilerin tablolara dönüştürülmesi
- Normalizasyon: anomaliler, fonksiyonel bağımlılık, 1NF, 2NF, 3NF
- SQL: DDL, DML, DCL, TCL komutları; süzme, sıralama, gruplama, birleştirme
- İşlemler ve ACID özellikleri
- Web'in işleyişi: istemci-sunucu, HTTP, URL, durum kodları, çerez ve oturum
- HTML yapısı ve anlamsal etiketler, formlar; CSS seçiciler, öncelik ve kutu modeli; JavaScript'in rolü
:::

## 1. Veritabanı Kavramları

**Veri** işlenmemiş ham olgulardır (85, "Ece"); **bilgi** verinin işlenip anlam kazanmış hâlidir ("Ece'nin matematik notu sınıf ortalamasının üstündedir"). **Veritabanı**, birbiriyle ilişkili verilerin belirli bir düzen içinde, tekrar en aza indirilerek saklandığı bütündür. **Veritabanı yönetim sistemi (VTYS)** ise veritabanını tanımlama, oluşturma, sorgulama, güncelleme ve yönetme işlerini yapan yazılımdır (MySQL, PostgreSQL, SQL Server, Oracle, SQLite).

### VTYS'nin dosya sistemine göre üstünlükleri

| Dosya tabanlı sistem | VTYS |
|---|---|
| Aynı veri farklı dosyalarda tekrar eder | Merkezî tutulur, tekrar azalır |
| Tekrar tutarsızlık doğurur | Bütünlük kısıtlarıyla tutarlılık |
| Program dosya yapısına bağımlı | Veri bağımsızlığı |
| Eş zamanlı erişim sorunlu | Eş zamanlılık denetimi |
| Güvenlik dosya düzeyinde | Kullanıcı-yetki düzeyinde güvenlik |
| Yedekleme elle | Yedekleme ve kurtarma araçları |

VTYS'nin dezavantajları maliyet, karmaşıklık ve uzman gereksinimidir.

### Veri modelleri

- **Hiyerarşik model:** Ağaç yapısı; her kaydın tek ebeveyni vardır.
- **Ağ modeli:** Kayıtlar arasında çoklu bağlantılar (graf).
- **İlişkisel model:** Veriler tablolarda; günümüzde en yaygın model (E. F. Codd'un çalışmalarına dayanır).
- **Nesne yönelimli model:** Veriler nesneler olarak saklanır.
- **NoSQL:** Belge (JSON benzeri), anahtar-değer, sütun ailesi ve graf tabanlı sistemler; çok büyük ve esnek yapılı veriler için.

**Veri bağımsızlığı** iki düzeyde düşünülür: Fiziksel bağımsızlıkta depolama yapısı değişse de uygulamalar etkilenmez; mantıksal bağımsızlıkta kavramsal şemadaki değişiklik dış görünümleri bozmaz.

**Sınav ipucu:** VTYS "üstünlük" sorularında "veri tekrarını artırır" gibi ters ifadeler doğru cevaptır; dikkatle okuyun.

## 2. İlişkisel Model

İlişkisel modelde her **tablo (ilişki)** satır ve sütunlardan oluşur.

| Resmî terim | Günlük karşılık |
|---|---|
| İlişki (relation) | Tablo |
| Demet (tuple) | Satır, kayıt |
| Nitelik (attribute) | Sütun, alan |
| Etki alanı (domain) | Niteliğin alabileceği değerler kümesi |
| Derece | Sütun sayısı |
| Kardinalite | Satır sayısı |

### Anahtar türleri

- **Süper anahtar:** Satırları benzersiz tanımlayan herhangi bir nitelik kümesi.
- **Aday anahtar:** Fazlalık içermeyen (en küçük) süper anahtar; bir tabloda birden çok olabilir (OgrNo, TC kimlik no).
- **Birincil anahtar:** Aday anahtarlar arasından seçilen; **benzersiz ve NULL olamaz**.
- **Alternatif anahtar:** Seçilmeyen aday anahtarlar.
- **Bileşik anahtar:** Birden çok sütundan oluşan anahtar (OgrNo + DersKodu).
- **Yabancı anahtar:** Başka (ya da aynı) tablonun birincil anahtarına başvuran sütun.

### Bütünlük kuralları

- **Varlık bütünlüğü:** Birincil anahtar NULL olamaz ve tekrar edemez.
- **Başvuru (referans) bütünlüğü:** Yabancı anahtar değeri ya NULL olmalı ya da başvurduğu tabloda bulunmalıdır. Başvurulan kayıt silinirken ne olacağı tanımlanabilir: işlemi engelleme, bağlı kayıtları da silme (CASCADE) ya da NULL yapma.
- **Etki alanı bütünlüğü:** Değer, sütunun türüne ve kısıtına (CHECK, NOT NULL) uygun olmalıdır.

:::ornek Örnek 1 — anahtar türleri
Ogretmen(SicilNo, TCKimlikNo, Ad, Soyad, BransKodu) tablosunda SicilNo ve TCKimlikNo her öğretmen için benzersizdir; SicilNo birincil anahtar seçilmiştir. BransKodu ise Brans tablosunun birincil anahtarına başvurur. Buna göre aşağıdakilerden hangisi yanlıştır?
A) TCKimlikNo bir aday anahtardır.
B) TCKimlikNo alternatif anahtardır.
C) BransKodu yabancı anahtardır.
D) (SicilNo, Ad) bir süper anahtardır.
E) BransKodu, Ogretmen tablosunun birincil anahtarıdır.
---
**Doğru cevap: E.** BransKodu Ogretmen tablosunda yabancı anahtardır; birincil anahtar SicilNo'dur. TCKimlikNo benzersiz olduğundan aday anahtardır ve seçilmediği için alternatif anahtardır. SicilNo zaten benzersiz olduğundan ona eklenen her nitelik kümesi (SicilNo, Ad) süper anahtardır ama fazlalık içerdiği için aday anahtar değildir.
:::

## 3. Varlık-İlişki (ER) Modeli

ER modeli, veritabanının kavramsal tasarımında kullanılır. Chen gösteriminde **varlık** dikdörtgen, **nitelik** elips, **ilişki** eşkenar dörtgenle çizilir. Anahtar nitelik altı çizili, çok değerli nitelik çift elips, türetilmiş nitelik (yaştan doğum tarihine gibi hesaplanabilen) kesik çizgili elipsle gösterilir.

### İlişki türleri ve tablolara dönüşüm

| İlişki | Örnek | Tabloya dönüşüm |
|---|---|---|
| 1:1 | Okul – Müdür | Taraflardan birine diğerinin anahtarı yabancı anahtar olarak eklenir |
| 1:N | Sınıf – Öğrenci | "Çok" tarafına (Öğrenci) "bir" tarafının anahtarı (SinifNo) eklenir |
| M:N | Öğrenci – Kulüp | İki yabancı anahtar içeren ara tablo: Uyelik(OgrNo, KulupNo) |

M:N ilişkinin kendi nitelikleri (üyelik tarihi gibi) ara tabloya yazılır. Ara tablonun birincil anahtarı çoğunlukla iki yabancı anahtarın birleşimidir.

:::ornek Örnek 2 — ER'den tabloya
Bir kütüphane sisteminde bir öğrenci birden çok kitap ödünç alabilmekte, bir kitap da farklı zamanlarda birden çok öğrenci tarafından ödünç alınabilmektedir; her ödünç işleminin tarihi saklanacaktır. Tasarım için en uygun tablo yapısı hangisidir?
A) Ogrenci ve Kitap tablolarına ek olarak OduncAlma(OgrNo, KitapNo, Tarih) tablosu
B) Kitap tablosuna OgrNo ve Tarih sütunlarının eklenmesi
C) Ogrenci tablosuna KitapNo sütununun eklenmesi
D) Tüm bilgilerin tek bir tabloda toplanması
E) Kitap numaralarının öğrenci tablosunda virgülle ayrılarak tutulması
---
**Doğru cevap: A.** İlişki çoka-çoktur ve ilişkiye ait bir nitelik (tarih) vardır; bu bilgi ara tabloda tutulmalıdır. B ve C seçenekleri yalnızca 1:N ilişkiyi karşılar; bir kitabın birden çok öğrenciyle geçmişi ya da öğrencinin birden çok kitabı tutulamaz. E 1NF'yi bozar; D veri tekrarına ve anomalilere yol açar.
:::

**Sınav ipucu:** "Birden çok … ve birden çok …" ifadesini gördüğünüz anda ara tablo düşünün.

## 4. Normalizasyon

**Normalizasyon**, tabloları veri tekrarını ve anomalileri azaltacak biçimde ayrıştırma sürecidir.

### Anomaliler

Kayit(OgrNo, OgrAdi, DersKodu, DersAdi, Kredi) gibi tek tabloda:

- **Ekleme anomalisi:** Henüz öğrencisi olmayan yeni bir ders eklenemez (anahtar eksik kalır).
- **Silme anomalisi:** Dersi alan son öğrenci silinince dersin bilgisi de kaybolur.
- **Güncelleme anomalisi:** Ders adı değişince onlarca satırın güncellenmesi gerekir; biri unutulursa tutarsızlık oluşur.

### Fonksiyonel bağımlılık

A → B, A'nın her değerine B'nin tek bir değerinin karşılık gelmesidir. OgrNo → OgrAdi (öğrenci numarası adı belirler).

- **Kısmi bağımlılık:** Anahtar olmayan nitelik bileşik anahtarın yalnız bir parçasına bağlıdır.
- **Geçişli bağımlılık:** Anahtar olmayan nitelik başka bir anahtar olmayan nitelik üzerinden anahtara bağlıdır (A → B → C).

### Normal formlar

| Normal form | Koşul | Tipik ihlal |
|---|---|---|
| 1NF | Her hücrede atomik tek değer; tekrarlayan grup yok | "Telefonlar: 0555…, 0532…" |
| 2NF | 1NF + kısmi bağımlılık yok | (OgrNo, DersKodu) → DersAdi yalnız DersKodu'na bağlı |
| 3NF | 2NF + geçişli bağımlılık yok | OgrNo → BolumKodu → BolumAdi |
| BCNF | Her belirleyici bir aday anahtardır | 3NF'nin daha katı hâli |

Anahtar tek sütunluysa kısmi bağımlılık olamayacağından 1NF'deki tablo kendiliğinden 2NF'dedir. Uygulamada çoğu tasarım 3NF hedefler; performans için bilinçli olarak normalizasyondan geri adım atılmasına **denormalizasyon** denir.

:::ornek Örnek 3 — normalizasyon çözümlemesi
Sinav(OgrNo, DersKodu, OgretmenNo, OgretmenAdi, Puan) tablosunda birincil anahtar (OgrNo, DersKodu)'dur. Her dersi tek bir öğretmen vermektedir; OgretmenAdi, OgretmenNo'ya bağlıdır. Bu tabloyla ilgili hangisi doğrudur?
A) Tablo 3NF'dedir.
B) Yalnızca geçişli bağımlılık vardır.
C) OgretmenNo, DersKodu'na bağlı olduğundan kısmi bağımlılık vardır; tablo 2NF'de değildir.
D) Tablo 1NF'de değildir.
E) Puan, OgrNo'ya tek başına bağlıdır.
---
**Doğru cevap: C.** Her dersi tek öğretmen verdiğine göre DersKodu → OgretmenNo; bu, bileşik anahtarın bir parçasına bağımlılıktır (kısmi), 2NF bozulur. Ayrıca DersKodu → OgretmenNo → OgretmenAdi geçişli bağımlılığı da vardır; bu yüzden B'deki "yalnızca" ifadesi yanlıştır. Puan ise öğrenci ve dersin birlikte belirlediği değerdir, tam bağımlıdır. Çözüm: Sinav(OgrNo, DersKodu, Puan), Ders(DersKodu, OgretmenNo), Ogretmen(OgretmenNo, OgretmenAdi).
:::

:::dikkat Sık yapılan hata
2NF ile 3NF karıştırılır. Ölçüt, bağımlı olunan niteliğin ne olduğudur: **Anahtarın bir parçasına** bağımlılık kısmi bağımlılıktır (2NF sorunu); **anahtar olmayan bir niteliğe** bağımlılık geçişli bağımlılıktır (3NF sorunu). Tek sütunlu birincil anahtarı olan tabloda 2NF ihlali aramayın.
:::

## 5. SQL

SQL (Structured Query Language), ilişkisel veritabanlarının standart, bildirimsel sorgu dilidir.

| Alt dil | Komutlar | Amaç |
|---|---|---|
| DDL (veri tanımlama) | CREATE, ALTER, DROP, TRUNCATE | Tablo ve yapı işlemleri |
| DML (veri işleme) | SELECT, INSERT, UPDATE, DELETE | Veri okuma ve değiştirme |
| DCL (veri denetim) | GRANT, REVOKE | Yetki verme ve geri alma |
| TCL (işlem denetimi) | COMMIT, ROLLBACK, SAVEPOINT | İşlemi onaylama ve geri alma |

(Bazı kaynaklar SELECT'i ayrı bir DQL grubu olarak verir.)

### Temel komutlar

Tablo oluşturma:

CREATE TABLE Ogrenci (OgrNo INT PRIMARY KEY, Ad VARCHAR(30) NOT NULL, Sinif CHAR(3), Puan INT CHECK (Puan BETWEEN 0 AND 100));

Kayıt ekleme, güncelleme, silme:

| Satır | Kod |
|---|---|
| 1 | INSERT INTO Ogrenci (OgrNo, Ad, Sinif, Puan) VALUES (101, 'Ece', '10A', 85); |
| 2 | UPDATE Ogrenci SET Puan = 90 WHERE OgrNo = 101; |
| 3 | DELETE FROM Ogrenci WHERE Sinif = '12C'; |

WHERE olmadan çalıştırılan UPDATE ve DELETE **tüm satırları** etkiler.

| Komut | Etkisi | Tür |
|---|---|---|
| DELETE | Satırları siler, koşul verilebilir, yapı kalır | DML |
| TRUNCATE | Tüm satırları hızla siler, yapı kalır | DDL |
| DROP | Tabloyu yapısıyla birlikte kaldırır | DDL |

### SELECT sorgusunun yapısı

| Satır | Kod |
|---|---|
| 1 | SELECT sütunlar |
| 2 | FROM tablo |
| 3 | WHERE satır koşulu |
| 4 | GROUP BY gruplama sütunu |
| 5 | HAVING grup koşulu |
| 6 | ORDER BY sıralama sütunu ASC/DESC; |

Mantıksal yürütme sırası: FROM → WHERE → GROUP BY → HAVING → SELECT → ORDER BY. Bu sıra, WHERE'de toplama işlevi kullanılamamasının nedenidir.

Yararlı işleçler: BETWEEN 50 AND 70 (sınırlar dahil), IN ('10A', '10B'), LIKE 'A%' (A ile başlayan), LIKE '%an' (an ile biten), LIKE '_e%' (ikinci harfi e), IS NULL (NULL karşılaştırması = ile değil IS ile yapılır), DISTINCT (tekrarları kaldırır).

### Toplama işlevleri

COUNT, SUM, AVG, MIN, MAX. **COUNT(*)** tüm satırları sayar; **COUNT(sütun)**, **SUM** ve **AVG** NULL değerleri yok sayar.

:::ornek Örnek 4 — sorgu sonucu yorumlama

Ogrenci tablosu: (1, Ali, 10A, 70), (2, Ece, 10A, 90), (3, Can, 10B, 60), (4, Su, 10B, 80), (5, Ela, 10B, NULL). Sütunlar sırasıyla OgrNo, Ad, Sinif, Puan'dır.

SELECT Sinif, AVG(Puan) FROM Ogrenci GROUP BY Sinif HAVING COUNT(*) > 2;

sorgusunun sonucu hangisidir?

A) 10A – 80 ve 10B – 70
B) 10B – 70
C) 10B – 46,67
D) 10A – 80
E) Sonuç boştur.
---
**Doğru cevap: B.** Gruplar: 10A (2 satır), 10B (3 satır). HAVING COUNT(*) > 2 yalnızca 10B'yi bırakır; COUNT(*) NULL puanlı satırı da sayar. 10B'nin ortalaması NULL'u dışlar: (60 + 80) / 2 = 70. C, NULL'u 0 kabul edip 3'e bölmekten (140 / 3) doğar.
:::

### Birleştirme (JOIN)

| Tür | Sonuç |
|---|---|
| INNER JOIN | Yalnız iki tabloda eşleşen satırlar |
| LEFT (OUTER) JOIN | Sol tablonun tümü; eşleşmeyenlerde sağ sütunlar NULL |
| RIGHT (OUTER) JOIN | Sağ tablonun tümü |
| FULL (OUTER) JOIN | İki tablonun tümü |
| CROSS JOIN | Kartezyen çarpım (m × n satır) |

Örnek: SELECT o.Ad, k.KulupAdi FROM Ogrenci o INNER JOIN Kulup k ON o.KulupNo = k.KulupNo;

:::ornek Örnek 5 — JOIN türü seçimi
Bir rehber öğretmen, kulübe üye olmayanlar da dahil tüm öğrencilerin adlarını ve varsa kulüp adlarını listelemek istiyor. Ogrenci tablosu solda olacak biçimde hangi birleştirme kullanılmalıdır?
A) INNER JOIN
B) LEFT JOIN
C) RIGHT JOIN
D) CROSS JOIN
E) Birleştirme gerekmez; yalnız Kulup tablosu yeterlidir.
---
**Doğru cevap: B.** Sol tablodaki (Ogrenci) tüm satırlar istenmektedir; eşleşmeyen öğrencilerin kulüp adı NULL görünür. INNER JOIN kulübü olmayanları dışarıda bırakır. RIGHT JOIN, Kulup sağdayken tüm kulüpleri (üyesi olmayanlar dahil) getirirdi. CROSS JOIN her öğrenciyi her kulüple eşleştirir.
:::

**Sınav ipucu:** SQL sorularında sorguyu yürütme sırasına göre (FROM, WHERE, GROUP BY, HAVING, SELECT, ORDER BY) adım adım uygulayın; NULL değerlere özellikle dikkat edin.

## 6. İşlemler ve ACID

**İşlem (transaction)**, mantıksal olarak bölünmez bir iş birimidir (para aktarımı: bir hesaptan düş, diğerine ekle). İşlemin sonunda COMMIT ile onaylanır ya da ROLLBACK ile geri alınır.

| Özellik | Anlamı |
|---|---|
| Atomiklik (atomicity) | Ya hep ya hiç; yarım kalan işlem geri alınır |
| Tutarlılık (consistency) | İşlem veritabanını bir tutarlı durumdan başka bir tutarlı duruma geçirir |
| Yalıtım (isolation) | Eş zamanlı işlemler birbirinin ara sonuçlarını görmez |
| Kalıcılık (durability) | Onaylanmış değişiklik çökmeden sonra da korunur |

Eş zamanlılık sorunlarına kayıp güncelleme, kirli okuma (onaylanmamış veriyi okuma) ve tekrarlanamayan okuma örnek verilebilir; VTYS bunları kilitleme gibi yöntemlerle denetler.

**İndeks**, kitap dizini gibi aramayı hızlandıran yapıdır (çoğunlukla B+ ağacı). Okumayı hızlandırır, ancak ekleme-güncellemeyi yavaşlatır ve ek yer kaplar. **Görünüm (view)**, bir sorgunun sanal tablo olarak saklanmasıdır; güvenlik ve kolaylık sağlar.

## 7. Web Teknolojileri: İstemci-Sunucu ve HTTP

Web, **istemci-sunucu** mimarisiyle çalışır: Tarayıcı (istemci) bir **HTTP isteği** gönderir, web sunucusu bir **HTTP yanıtı** döndürür. Sayfa açılırken tipik akış şöyledir: Kullanıcı adresi yazar → DNS alan adını IP'ye çevirir → TCP (HTTPS'te ayrıca TLS) bağlantısı kurulur → HTTP isteği gönderilir → sunucu HTML'i döndürür → tarayıcı HTML'i çözümleyip CSS, JavaScript ve görselleri ayrı isteklerle alır → sayfa görüntülenir.

### URL'nin bölümleri

https://www.okul.example:8080/dersler/liste.html?sinif=10#duyuru

| Bölüm | Örnek |
|---|---|
| Protokol (şema) | https |
| Alan adı | www.okul.example |
| Bağlantı noktası | 8080 (yazılmazsa HTTP için 80, HTTPS için 443) |
| Yol | /dersler/liste.html |
| Sorgu dizesi | ?sinif=10 |
| Parça (fragment) | #duyuru (sayfa içi konum) |

### HTTP yöntemleri ve durum kodları

| Yöntem | Amaç |
|---|---|
| GET | Kaynak getir; veriler URL'de |
| POST | Veri gönder (form); veriler gövdede |
| PUT / PATCH | Güncelle |
| DELETE | Sil |

| Kod grubu | Anlam | Örnek |
|---|---|---|
| 1xx | Bilgi | 100 Continue |
| 2xx | Başarı | 200 OK, 201 Created |
| 3xx | Yönlendirme | 301 kalıcı, 302 geçici |
| 4xx | İstemci hatası | 400 hatalı istek, 401 kimlik doğrulama gerekli, 403 yasak, 404 bulunamadı |
| 5xx | Sunucu hatası | 500 iç hata, 503 hizmet kullanılamıyor |

HTTP **durumsuz** bir protokoldür: Sunucu, iki isteğin aynı kullanıcıdan geldiğini kendiliğinden bilmez. Bu nedenle **çerez** (tarayıcıda saklanan küçük veri) ve **oturum** (sunucuda tutulan, tarayıcıda yalnız kimliği bulunan veri) kullanılır.

### İstemci ve sunucu tarafı

| İstemci tarafı (tarayıcı) | Sunucu tarafı |
|---|---|
| HTML (yapı) | PHP, Python, Java, C#, Node.js |
| CSS (görünüm) | Veritabanı sorguları |
| JavaScript (davranış) | Kimlik doğrulama, iş kuralları |

**Statik sayfa** her kullanıcıya aynı içeriği sunar; **dinamik sayfa** sunucuda ya da istemcide isteğe göre üretilir. **AJAX/fetch** ile sayfa yenilenmeden sunucudan veri (çoğunlukla **JSON** biçiminde) alınabilir. Web sunucusu yazılımlarına Apache, Nginx ve IIS örnektir.

:::ornek Örnek 6 — istemci-sunucu senaryosu
Bir öğretmen, öğrencilerin yalnızca kendi notlarını görebildiği bir sınav sonuç sayfası geliştirecektir. Notların başka öğrencilere gösterilmemesi denetiminin hangi katmanda yapılması zorunludur?
A) Yalnız CSS ile, başka öğrencilerin notlarını gizleyerek
B) Yalnız tarayıcıdaki JavaScript ile
C) Sunucu tarafında, oturumdaki kullanıcı kimliğine göre veritabanı sorgusunu sınırlayarak
D) HTML yorum satırlarıyla
E) Yalnız URL'deki sorgu dizesine güvenerek
---
**Doğru cevap: C.** İstemci tarafındaki her şey (HTML, CSS, JavaScript, URL) kullanıcı tarafından görülebilir ve değiştirilebilir. CSS ile gizlenen veri sayfa kaynağında durur; URL'deki ogrNo değiştirilerek başkasının notuna ulaşılabilir. Yetki denetimi sunucuda, oturumdaki kimlik doğrulanmış kullanıcıya göre yapılmalıdır.
:::

## 8. HTML, CSS ve JavaScript

### HTML

HTML (HyperText Markup Language) bir işaretleme dilidir; programlama dili değildir. Belge iskeleti:

<!DOCTYPE html> → <html lang="tr"> → <head> (meta charset="UTF-8", title, link ile CSS) → <body> (görünen içerik)

| Etiket | Amaç |
|---|---|
| h1 … h6 | Başlıklar (h1 en önemli) |
| p | Paragraf |
| a href="…" | Bağlantı |
| img src="…" alt="…" | Görsel; alt erişilebilirlik için |
| ul / ol / li | Madde işaretli / numaralı liste ve öğesi |
| table, tr, th, td | Tablo, satır, başlık hücresi, veri hücresi |
| div / span | Blok / satır içi genel kapsayıcı |
| form, input, select, textarea, button | Form öğeleri |

**Anlamsal (semantik) etiketler** içeriğin anlamını bildirir: header, nav, main, section, article, aside, footer. Ekran okuyucular ve arama motorları bu yapıdan yararlanır.

Blok öğeler (div, p, h1) yeni satırda başlar ve tüm genişliği kaplar; satır içi öğeler (span, a, strong) metin akışı içinde kalır.

**Formlarda** action verinin gönderileceği adresi, method GET ya da POST yöntemini belirtir. input type değerleri: text, password, email, number, radio, checkbox, submit. label etiketi, giriş alanını açıklayarak erişilebilirliği artırır.

### CSS

CSS (Cascading Style Sheets) sayfanın görünümünü belirler. Üç biçimde eklenir: **satır içi** (style niteliği), **iç** (head içinde style etiketi), **dış** (link ile .css dosyası; en çok önerilen).

Seçiciler: etiket (p), sınıf (.uyari), id (#baslik), alt öğe (nav a), çoklu (h1, h2), sözde sınıf (a:hover).

**Öncelik (özgüllük):** satır içi stil > id > sınıf/sözde sınıf/nitelik > etiket. Özgüllük eşitse **sonra yazılan** kural geçerlidir. !important bu sırayı bozar; zorunlu olmadıkça kullanılmaz.

**Kutu modeli:** Her öğe içerik (content), iç boşluk (padding), kenarlık (border) ve dış boşluk (margin) katmanlarından oluşur. Varsayılan box-sizing: content-box'ta width yalnız içeriğin genişliğidir; görünen genişlik = width + 2 × padding + 2 × border. box-sizing: border-box'ta width kenarlık dahil genişliktir.

**Duyarlı tasarım:** Esnek düzen (flexbox, grid), göreli birimler (%, em, rem, vw) ve **medya sorguları** (@media (max-width: 600px) { … }) ile sayfa farklı ekranlara uyarlanır. Viewport meta etiketi mobil uyum için gereklidir.

### JavaScript

Tarayıcıda çalışan betik dilidir; **DOM** (belge nesne modeli) aracılığıyla sayfa öğelerini okur ve değiştirir, olaylara (tıklama, form gönderme) tepki verir, form verisini istemci tarafında doğrular. İstemci tarafı doğrulama kullanıcıya hızlı geri bildirim verir ama güvenlik için **sunucu tarafı doğrulamanın yerini tutmaz**.

:::ornek Örnek 7 — CSS öncelik ve kutu modeli
Bir sayfada şu kurallar vardır: div { width: 300px; padding: 20px; border: 2px solid; } ve .kart { padding: 10px; }. <div class="kart"> öğesi için box-sizing varsayılan değerdedir. Öğenin kenarlık dahil görünen genişliği kaç pikseldir?
A) 300
B) 320
C) 324
D) 344
E) 364
---
**Doğru cevap: C.** Sınıf seçicisi etiket seçicisinden özgül olduğundan padding 10px olur; width ve border etiket kuralından gelir. content-box'ta görünen genişlik = 300 + 2 × 10 + 2 × 2 = 324. D, padding'i 20px almaktan (300 + 40 + 4 = 344) doğar; A border-box varsayımıdır.
:::

:::ornek Örnek 8 — "hangisi yanlıştır"
Web teknolojileriyle ilgili aşağıdakilerden hangisi yanlıştır?
A) HTML bir işaretleme dilidir.
B) Aynı id değeri bir sayfada yalnızca bir öğeye verilmelidir.
C) GET yöntemiyle gönderilen form verileri adres çubuğunda görülebilir.
D) Tarayıcıda yapılan JavaScript doğrulaması, sunucuda doğrulama yapma gereğini ortadan kaldırır.
E) 500 durum kodu sunucu tarafında oluşan bir hatayı gösterir.
---
**Doğru cevap: D.** İstemci tarafı doğrulama kullanıcı deneyimi içindir; kötü niyetli bir kullanıcı JavaScript'i devre dışı bırakabilir ya da isteği doğrudan sunucuya gönderebilir. Bu nedenle sunucu tarafında doğrulama her zaman gereklidir. Diğer ifadeler doğrudur.
:::

:::dikkat Sık yapılan hata
"POST güvenlidir, GET güvensizdir" genellemesi eksiktir. POST verileri adres çubuğunda göstermez ama **şifrelemez**; şifreleme HTTPS (TLS) ile sağlanır. Ayrıca CSS ile gizlenen (display: none) içerik sayfa kaynağında durmaya devam eder; gizli bilgi istemciye hiç gönderilmemelidir.
:::

**Sınav ipucu:** Kutu modeli sorusunda önce box-sizing değerine, sonra hangi kuralın öncelikli olduğuna bakın; margin'in görünen genişliğe katılmadığını unutmayın.

## 9. Özet Tablo

| Kavram | Anahtar bilgi |
|---|---|
| Birincil anahtar | Benzersiz, NULL olamaz |
| Yabancı anahtar | Başvuru bütünlüğü |
| M:N ilişki | Ara tablo |
| 1NF / 2NF / 3NF | Atomik / kısmi bağımlılık yok / geçişli bağımlılık yok |
| SQL grupları | DDL, DML, DCL, TCL |
| WHERE / HAVING | Gruplamadan önce / sonra |
| COUNT(*) | NULL'ları da sayar |
| ACID | Atomiklik, tutarlılık, yalıtım, kalıcılık |
| HTTP | Durumsuz; GET URL'de, POST gövdede |
| CSS önceliği | Satır içi > id > sınıf > etiket |

:::akilda Akılda kalsın
- "Bir öğrencinin bir sınıfı, bir sınıfın çok öğrencisi" → SinifNo öğrenci tablosuna.
- Anahtar parçasına bağımlılık 2NF'yi, anahtar olmayana bağımlılık 3NF'yi bozar.
- DELETE satır siler, DROP tabloyu kaldırır.
- LEFT JOIN soldakilerin hepsini getirir.
- İstemcide doğrulama kolaylık, sunucuda doğrulama zorunluluktur.
:::

## 10. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### Sık karşılaşılan soru tipleri

1. **Terim ve anahtar soruları:** Satır-sütun terimleri, anahtar türleri, bütünlük kuralları.
2. **ER tasarımı:** İlişki türünü belirleme ve tabloya dönüştürme.
3. **Normalizasyon:** Verilen tabloda bağımlılıkları bulup normal formu belirleme; anomali türünü tanıma.
4. **SQL okuma:** Verilen sorgunun sonucunu tablo verisi üzerinden bulma.
5. **SQL yazma:** Amaca uygun sorguyu seçme (UPDATE, DELETE, GROUP BY-HAVING, JOIN).
6. **ACID ve işlemler:** Senaryodan özelliği tanıma.
7. **Web:** HTTP yöntemi ve durum kodu, URL bölümleri, istemci-sunucu ayrımı.
8. **HTML/CSS:** Etiket işlevi, seçici önceliği, kutu modeli hesabı.

### Çözüm stratejileri

- Normalizasyon sorularında önce birincil anahtarı yazın, sonra her nitelik için "neye bağlı?" sorusunu sorun.
- SQL sorgusunun sonucunu bulurken tabloyu kâğıda çizip her adımda satırları eleyin.
- Sözdizimi seçeneklerinde anahtar sözcük sırasını denetleyin: UPDATE … SET … WHERE; INSERT INTO … VALUES; DELETE FROM … WHERE.
- Güvenlikle ilgili web sorularında "istemciye güvenilmez" ilkesini uygulayın.

:::dayanak Kaynak ve dayanak
Bu anlatım, ÖABT Bilişim Teknolojileri Öğretmenliği alan bilgisi kapsamındaki veritabanı ve web teknolojileri konuları esas alınarak; ilişkisel veritabanı kuramı, SQL standardı, W3C tarafından yayımlanan HTML ve CSS belirtimleri ile HTTP protokolüne ilişkin genel kabul görmüş bilgiler doğrultusunda özgün olarak hazırlanmıştır. SQL sözdiziminde VTYS'ye göre küçük farklılıklar bulunabilir; soru metnindeki gösterim esas alınmalıdır.
:::
