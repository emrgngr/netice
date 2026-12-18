:::bilgi Bu konuda neler öğreneceksiniz?
- Puan dağılımını özetleyen merkezî eğilim, yayılım ve biçim ölçülerini hesaplamayı ve yorumlamayı
- Doğrusal dönüşümlerin ortalama, standart sapma ve varyansa etkisini
- Normal dağılım, z, T, stanin, sapma zekâ bölümü ve yüzdelik sıra kavramlarını
- Korelasyon katsayısını ve belirleme katsayısını doğru yorumlamayı
- Madde güçlüğü, ayırt edicilik, madde-toplam korelasyonu ve duyarlık indeksini hesaplamayı
- KR-21 ve ölçmenin standart hatasıyla güven aralığı kurmayı
- Kontrol listesi, dereceleme ölçeği, analitik ve bütüncül dereceli puanlama anahtarını ayırt etmeyi
- Ürün dosyası, performans görevi, öz ve akran değerlendirmeyi Türkiye Yüzyılı Maarif Modeli'nin öğrenme kanıtları anlayışıyla ilişkilendirmeyi
:::

Bu bölüm, "Ölçme ve Değerlendirme" konusunun devamıdır: geçerlik, güvenirlik ve ölçek türleri ilk bölümde işlendi. Burada sınavda en çok puan kaybettiren iki alana odaklanıyoruz: sayılarla yapılan yorum ve puanlama aracının seçimi.

## 1. Betimsel İstatistiğe Giriş: Puan Dağılımını Okumak

Bir sınavdan sonra öğretmenin elinde bir puan listesi vardır. Bu liste üç soruyla özetlenir:

1. **Tipik puan nedir?** Merkezî eğilim ölçüleri (ortalama, ortanca, tepe değer).
2. **Puanlar ne kadar dağınık?** Yayılım ölçüleri (açıklık, çeyrek sapma, varyans, standart sapma).
3. **Dağılımın biçimi nasıl?** Çarpıklık ve basıklık.

Bu üç bilgiden biri eksik kalırsa yorum yanıltıcı olur. Ortalaması 60 olan iki sınıftan birinde herkes 55–65 arasında, diğerinde puanlar 20–100 arasında olabilir. İlki homojen, ikincisi heterojendir ve öğretmen iki sınıfa aynı ek etkinliği uygulamamalıdır.

Puanlar önce sıralanır ve gerekiyorsa **frekans dağılımı** tablosuna dönüştürülür. Tabloda her puanın (ya da puan aralığının) kaç kez görüldüğü, **eklenik (birikimli) frekans** sütununda ise o puana kadar kaç kişinin bulunduğu yazılır. Eklenik frekans ortanca, çeyrekler ve yüzdelik sıra hesaplarının temelidir.

| Gösterim | Ne işe yarar? |
|---|---|
| Sıralı dizi | Ortanca ve çeyrekleri bulmak |
| Frekans tablosu | Tepe değeri görmek, eklenik frekansla yüzdelik hesaplamak |
| Histogram / frekans poligonu | Dağılımın biçimini (çarpıklık, basıklık) görmek |
| Kutu grafiği | Ortanca, çeyrekler ve uç değerleri birlikte görmek |

**Sınav ipucu:** Soruda yalnız ortalama verilmişse grubun homojenliği hakkında yargıda bulunan seçenekleri eleyin; homojenlik ancak bir yayılım ölçüsüyle ya da dağılımın sivriliğiyle söylenebilir.

## 2. Merkezî Eğilim Ölçüleri

### Aritmetik ortalama

Tüm puanların toplamının kişi sayısına bölümüdür: X̄ = ΣX / N. Bütün puanları kullandığı için en çok bilgi taşıyan, ileri işlemlere (varyans, z puanı, korelasyon) temel olan ölçüdür. Zayıf yanı **uç değerlere duyarlılığıdır**.

Ortalamanın iki önemli özelliği sınavlarda sık kullanılır:

- **Sapmaların toplamı sıfırdır:** Σ(X − X̄) = 0. Bu yüzden z puanlarının toplamı da sıfırdır.
- **Birleşik ortalama ağırlıklıdır:** n₁ kişilik ve X̄₁ ortalamalı grup ile n₂ kişilik ve X̄₂ ortalamalı grup birleşince ortalama (n₁X̄₁ + n₂X̄₂)/(n₁ + n₂) olur. İki ortalamanın basit ortalaması ancak gruplar eşit büyüklükteyse doğrudur.

### Ortanca (medyan)

Sıralı dizinin tam ortasındaki değerdir. N tek ise (N + 1)/2'nci değer; N çift ise ortadaki iki değerin ortalamasıdır. Uç değerlerden etkilenmez; çarpık dağılımlarda (ör. gelir) tipik değeri en iyi gösteren ölçüdür. Sıralama ölçeğindeki verilerde de kullanılabilir.

### Tepe değer (mod)

En sık görülen değerdir. Sınıflama ölçeğinde (ör. en çok tercih edilen kulüp) kullanılabilen tek merkezî eğilim ölçüsüdür. Bir dağılımın iki tepe değeri varsa **iki tepeli** dağılımdan söz edilir; bu, sınıfta iki ayrı başarı grubunun bulunduğunu düşündürebilir.

:::ornek Örnek 1 — işlem (birleşik ortalama)
Bir okulda 15 kişilik A şubesinin matematik ortalaması 80, 35 kişilik B şubesinin ortalaması 70'tir. İki şubenin birlikte ortalaması kaçtır?
A) 72
B) 73
C) 74
D) 75
E) 76
---
Doğru cevap **B**. Birleşik ortalama grup büyüklükleriyle ağırlıklandırılır: (15 · 80 + 35 · 70)/50 = (1200 + 2450)/50 = 3650/50 = 73. 75 değeri iki ortalamanın basit ortalamasıdır ve küçük A şubesine haksız ağırlık verir. Kalabalık şube 70 ortalamalı olduğu için sonuç 75'in altında, 70'e yakın olmalıdır; 74 ve 76 bu mantık süzgecinden geçmez, 72 ise hesap hatasıdır.
:::

:::ornek Örnek 2 — yorum (uç değer)
Yedi öğrencinin puanları 40, 42, 45, 47, 50, 52 ve 98'dir. Öğretmen sınıfın "tipik" başarısını velilere tek bir sayıyla bildirecektir. Hangi ölçüyü seçmesi ve gerekçesi en uygundur?
A) Ortalama; çünkü bütün puanları kullanır.
B) Tepe değer; çünkü her puan bir kez geçmektedir.
C) Açıklık; çünkü en yüksek ve en düşük puanı gösterir.
D) Ortanca; çünkü 98 puanlık uç değerden etkilenmez.
E) Standart sapma; çünkü puanların ortalamaya uzaklığını gösterir.
---
Doğru cevap **D**. Ortalama (374/7 ≈ 53,4) tek bir 98 nedeniyle öğrencilerin altısının üzerine çıkmıştır; tipik öğrenciyi temsil etmez. Ortanca 47'dir ve uç değerden etkilenmez. Her puan bir kez geçtiği için tepe değer tanımlı değildir; açıklık ve standart sapma ise yayılım ölçüsüdür, "tipik puan" sorusuna yanıt vermez.
:::

**Sınav ipucu:** "Uç değer", "birkaç çok yüksek/düşük puan", "çarpık dağılım" ifadeleri ortancaya; "sınıflama ölçeği", "en çok tercih edilen" ifadeleri tepe değere; "ileri işlem", "tüm puanları kullanma" ifadeleri ortalamaya işaret eder.

## 3. Yayılım Ölçüleri

### Açıklık (ranj)

En büyük puan ile en küçük puan arasındaki farktır. Hesaplaması en kolay ama en kaba ölçüdür; yalnız iki uç puana dayandığı için tek bir uç değer açıklığı büyük ölçüde değiştirir. Bazı kaynaklar sürekli veride açıklığı "en büyük − en küçük + 1" biçiminde tanımlar; soruda verilen tanım esas alınmalıdır.

### Çeyrek sapma

Q1 (birinci çeyrek) puanların %25'inin, Q3 (üçüncü çeyrek) %75'inin altında kaldığı noktadır. **Çeyrekler arası açıklık** Q3 − Q1, **çeyrek sapma** ise (Q3 − Q1)/2'dir. Ortadaki %50'lik dilime dayandığı için uç değerlere dayanıklıdır ve ortancayla birlikte raporlanır.

### Varyans ve standart sapma

Varyans, puanların ortalamadan sapmalarının karelerinin ortalamasıdır: S² = Σ(X − X̄)² / N. Örneklemden evrene kestirimde paydaya N − 1 yazılır; sınav sorusu hangisini istediğini belirtir. **Standart sapma** varyansın kareköküdür ve puanla aynı birimdedir; bu yüzden yorumda varyans yerine standart sapma kullanılır. Standart sapma küçükse grup **homojen**, büyükse **heterojen**dir.

### Değişim katsayısı

Ortalamaları çok farklı gruplarda standart sapmayı doğrudan karşılaştırmak yanıltıcıdır. **Değişim katsayısı** DK = S / X̄ (çoğu zaman yüzde olarak) göreli yayılımı verir. Ortalaması 20, standart sapması 4 olan grubun DK'si %20; ortalaması 90, standart sapması 9 olan grubun DK'si %10'dur. İkinci grubun standart sapması daha büyük olduğu hâlde göreli olarak daha homojendir.

### Doğrusal dönüşümlerin etkisi

| İşlem | Ortalama, ortanca, tepe | Standart sapma, açıklık, çeyrek sapma | Varyans |
|---|---|---|---|
| Her puana c eklemek | c kadar artar | Değişmez | Değişmez |
| Her puanı c ile çarpmak | c katına çıkar | ∣c∣ katına çıkar | c² katına çıkar |
| Önce çarpıp sonra eklemek (aX + b) | aX̄ + b | ∣a∣ · S | a² · S² |

:::ornek Örnek 3 — işlem (varyans ve standart sapma)
Beş öğrencinin puanları 2, 4, 6, 8 ve 10'dur. Sapma kareleri toplamı N'ye bölünerek hesaplandığında dağılımın standart sapması yaklaşık kaçtır?
A) 2,0
B) 2,8
C) 4,0
D) 6,0
E) 8,0
---
Doğru cevap **B**. Ortalama 6'dır. Sapmalar −4, −2, 0, 2, 4; kareleri 16, 4, 0, 4, 16 ve toplamı 40'tır. Varyans 40/5 = 8, standart sapma √8 ≈ 2,8 olur. 8 varyanstır, karekök alınmamıştır; 6 ortalamadır; 4 en büyük sapmadır. Standart sapmanın her zaman varyansın karekökü olduğunu, puanla aynı birimde yorumlandığını unutmayın.
:::

:::ornek Örnek 4 — öncüllü (doğrusal dönüşüm)
Ortalaması 40, standart sapması 6 olan bir sınavda tüm puanlar 2 ile çarpılıp üzerine 10 ekleniyor. Yeni dağılımla ilgili;
I. Ortalama 90 olur.
II. Standart sapma 12 olur.
III. Varyans 72 olur.
yargılarından hangileri doğrudur?
A) Yalnız I
B) Yalnız II
C) I ve II
D) II ve III
E) I, II ve III
---
Doğru cevap **C**. Yeni ortalama 2 · 40 + 10 = 90; sabit eklemek yayılımı etkilemediği için standart sapma yalnız çarpandan etkilenir: 2 · 6 = 12. Varyans çarpanın karesiyle çarpılır: 36 · 4 = 144; III'teki 72, varyansı 2 ile çarpmaktan doğan tipik hatadır. Bu nedenle yalnız I ve II doğrudur.
:::

**Sınav ipucu:** "Herkese 5 puan eklendi" sorusunda yayılım ölçülerinin hiçbiri değişmez; "puanlar 100'lük sisteme çevrildi" (çarpma) sorusunda standart sapma çarpanla, varyans çarpanın karesiyle değişir.

## 4. Dağılımın Biçimi ve Normal Dağılım

### Normal dağılım

Normal dağılım ortalama çevresinde simetrik, çan biçimli bir dağılımdır; ortalama, ortanca ve tepe değer eşittir. Alanlar standart sapma birimiyle bilinir:

| Aralık | Puanların yaklaşık oranı |
|---|---|
| X̄ ± 1S | %68 |
| X̄ ± 2S | %95 |
| X̄ ± 3S | %99,7 |
| X̄ + 1S'nin altı | %84 |
| X̄ − 1S'nin altı | %16 |
| X̄ − 2S'nin altı | yaklaşık %2,3 |

"z = 1'in üstünde kaç kişi var?" sorusunun cevabı %16; "z = −1 ile +1 arasında kaç kişi var?" sorusunun cevabı %68'dir.

### Çarpıklık

- **Sağa (pozitif) çarpık:** Puanlar düşük uçta yığılır, kuyruk yüksek puanlara uzanır. Test grup için **zordur**. Sıralama: ortalama > ortanca > tepe değer.
- **Sola (negatif) çarpık:** Puanlar yüksek uçta yığılır, kuyruk düşük puanlara uzanır. Test grup için **kolaydır**. Sıralama: tepe değer > ortanca > ortalama.

Çarpıklığın yönü **kuyruğun** yönüdür; yığılmanın yönü değildir. Ortalama her zaman kuyruğa doğru çekilir. **Pearson çarpıklık katsayısı** Sk = 3(X̄ − ortanca)/S ile hesaplanır; işaret çarpıklığın yönünü verir.

### Basıklık

- **Sivri (leptokurtik):** Puanlar ortalama çevresinde yoğunlaşır; grup homojendir, standart sapma küçüktür.
- **Normal (mezokurtik):** Normal dağılımın sivriliği.
- **Basık (platikurtik):** Puanlar geniş bir aralığa yayılır; grup heterojendir.

:::dikkat Sık yapılan hata
"Sağa çarpık" ifadesini "puanlar sağda (yüksekte) toplanmış" diye okumak en yaygın hatadır. Çarpıklığın adı kuyruğun uzandığı yöne göre verilir: sağa çarpık dağılımda puanlar **solda** (düşük puanlarda) yığılmıştır ve test zordur. Bir ikinci tuzak da tek yönlü ve çift yönlü alanları karıştırmaktır: z = +1'in altındaki oran %84, −1 ile +1 arasındaki oran %68'dir.
:::

:::ornek Örnek 5 — tablo yorumu (çarpıklık)
Bir deneme sınavına ilişkin istatistikler şöyledir: ortalama 38, ortanca 33, tepe değer 30, standart sapma 9 (en yüksek puan 100). Bu bilgilere göre aşağıdakilerden hangisi söylenebilir?
A) Dağılım sola çarpıktır; sınav kolaydır.
B) Dağılım simetriktir; ortalama tipik puanı iyi temsil eder.
C) Dağılım sağa çarpıktır; sınav grup için zordur.
D) Pearson çarpıklık katsayısı negatiftir.
E) Grup çok homojen olduğu için standart sapma sıfıra yakındır.
---
Doğru cevap **C**. Ortalama > ortanca > tepe değer sıralaması sağa (pozitif) çarpıklığı gösterir; puanlar düşük uçta yığılmış, birkaç yüksek puan ortalamayı yukarı çekmiştir. Pearson katsayısı 3(38 − 33)/9 ≈ 1,67'dir, yani pozitiftir. Simetri ve sola çarpıklık bu sıralamayla çelişir; standart sapma 9 sıfıra yakın değildir.
:::

**Sınav ipucu:** Üç merkezî eğilim değeri verildiğinde önce sıralamaya bakın: ortalama en büyükse sağa çarpık ve zor; ortalama en küçükse sola çarpık ve kolay. "Ortalama kuyruğa kaçar" cümlesini akılda tutun.

## 5. Standart Puanlar ve Yüzdelik Sıra

Ham puanlar farklı ortalama ve standart sapmalı testlerde doğrudan karşılaştırılamaz. Matematikten 60, Türkçeden 75 alan öğrencinin hangi derste daha başarılı olduğu, iki sınavın ortalaması ve yayılımı bilinmeden söylenemez. **Standart puanlar** her puanı kendi dağılımının ortalaması ve standart sapmasıyla ifade eder.

| Puan türü | Ortalama | Standart sapma | Formül |
|---|---|---|---|
| z | 0 | 1 | z = (X − X̄)/S |
| T | 50 | 10 | T = 50 + 10z |
| Stanin | 5 | yaklaşık 2 | ≈ 5 + 2z (1–9 arası tam sayı) |
| Sapma zekâ bölümü | 100 | 15 | 100 + 15z |

Standart puanların önemli özellikleri:

- Dönüşüm **doğrusaldır**; dağılımın biçimini değiştirmez. Çarpık ham puan dağılımı z puanına dönüşünce de çarpık kalır.
- z puanlarının toplamı ve ortalaması 0'dır; ortalamanın altındaki puanlar negatif z alır. T puanı negatif değerlerden kurtulmak için geliştirilmiştir.
- Farklı testlerdeki puanlar ancak standart puana çevrildikten sonra **anlamlı biçimde toplanabilir** veya karşılaştırılabilir.

### Yüzdelik ve yüzdelik sıra

**Yüzdelik sıra (YS)**, bir puanın altında kalan kişilerin yüzdesidir. Eşit puanlı kişiler olduğunda yarısı alta sayılır:

YS = (B + 0,5 · E) / N · 100 (B: puanın altındaki kişi sayısı, E: bu puanı alan kişi sayısı)

Yüzdelik sıra **sıralama düzeyinde** bir ölçüdür; dağılımın ortasında küçük ham puan farkları büyük yüzdelik farklarına, uçlarda büyük ham puan farkları küçük yüzdelik farklarına karşılık gelir. Bu yüzden yüzdelik sıralar toplanmaz, ortalaması alınmaz.

:::ornek Örnek 6 — karşılaştırma (z puanı)
Selin fizik sınavından 66 (ortalama 60, S = 4), kimya sınavından 78 (ortalama 70, S = 8), biyoloji sınavından 81 (ortalama 85, S = 2) almıştır. Selin'in sınıfına göre başarısı en yüksekten en düşüğe doğru hangisinde doğru sıralanmıştır?
A) Biyoloji, kimya, fizik
B) Fizik, kimya, biyoloji
C) Kimya, fizik, biyoloji
D) Biyoloji, fizik, kimya
E) Fizik, biyoloji, kimya
---
Doğru cevap **B**. z puanları: fizik (66 − 60)/4 = 1,5; kimya (78 − 70)/8 = 1; biyoloji (81 − 85)/2 = −2. Sıralama fizik > kimya > biyoloji olur. En yüksek ham puan biyolojide olsa da Selin bu derste sınıf ortalamasının iki standart sapma altındadır. Ham puana göre sıralayan A seçeneği, ortalamadan farka göre sıralayan C seçeneği bu soruların klasik tuzaklarıdır.
:::

:::ornek Örnek 7 — işlem (yüzdelik sıra)
80 kişilik bir grupta Mert'in puanından düşük puan alan 52 kişi vardır ve Mert dâhil 4 kişi aynı puanı almıştır. Mert'in yüzdelik sırası kaçtır?
A) 62,5
B) 65
C) 67,5
D) 70
E) 72,5
---
Doğru cevap **C**. YS = (52 + 0,5 · 4)/80 · 100 = 54/80 · 100 = 67,5. Eşit puanlıları hiç saymamak 65, hepsini alta saymak 70 verir. Sonuç, Mert'in grubun yaklaşık üçte ikisinden daha yüksek puan aldığını gösterir; soruların %67,5'ini doğru yaptığı anlamına gelmez.
:::

**Sınav ipucu:** z ve T sorularında önce z'yi bulun, diğer ölçeklere z üzerinden geçin. "Yüzdelik sıra 90" ifadesini gören seçeneklerde "soruların %90'ı" yorumunu hemen eleyin.

## 6. Korelasyon

**Pearson korelasyon katsayısı (r)** iki sürekli değişken arasındaki doğrusal ilişkinin yönünü ve gücünü gösterir; −1 ile +1 arasında değişir.

- **İşaret yönü gösterir:** Pozitif ilişkide biri artarken diğeri artar; negatif ilişkide biri artarken diğeri azalır.
- **Mutlak değer gücü gösterir:** r = −0,80 ilişkisi r = +0,50'den daha güçlüdür.
- **Belirleme katsayısı r²**, iki değişkenin paylaştığı varyans oranıdır. r = 0,70 ise ortak varyans %49'dur.
- Korelasyon katsayısı oranlı ölçekte değildir: r = 0,80, r = 0,40'ın "iki katı güçlü" değildir; r² ile bakıldığında 0,64 ile 0,16 arasında dört kat fark vardır.
- **Korelasyon nedensellik göstermez.** Ayakkabı numarası ile okuma becerisi ilkokulda pozitif ilişkilidir, çünkü ikisi de yaşla artar.
- Grup homojenleştikçe (yayılım daraldıkça) korelasyon katsayısı küçülür; bu, güvenirlik ve ölçüt geçerliği katsayılarının da homojen gruplarda düşük çıkmasının nedenidir.

Sıralama ölçeğindeki veriler için **Spearman sıra farkları korelasyonu** kullanılır; iki öğretmenin aynı kompozisyonları sıralaması arasındaki uyum buna örnektir.

:::ornek Örnek 8 — öncüllü (korelasyon yorumu)
Bir araştırmada öğrencilerin ödevde geçirdiği süre ile matematik başarısı arasında r = 0,50 bulunmuştur. Bu sonuçla ilgili;
I. Başarıdaki farklılığın %25'i ödev süresiyle ortaktır.
II. Ödev süresi arttıkça başarı genel eğilim olarak artmaktadır.
III. Ödev süresini artırmanın başarıyı artıracağı kanıtlanmıştır.
yargılarından hangileri doğrudur?
A) Yalnız I
B) Yalnız III
C) I ve II
D) II ve III
E) I, II ve III
---
Doğru cevap **C**. r² = 0,25 olduğundan ortak varyans %25'tir (I doğru); pozitif katsayı iki değişkenin birlikte arttığını gösterir (II doğru). III yanlıştır: korelasyon neden-sonuç ilişkisini kanıtlamaz; ödev süresi ve başarı, örneğin motivasyon gibi üçüncü bir değişkenden etkileniyor olabilir.
:::

**Sınav ipucu:** "Kanıtlar", "neden olur", "doğrudan etkiler" gibi nedensellik bildiren seçenekler korelasyon sorularında neredeyse her zaman yanlıştır; ortak varyans sorusunda katsayının karesini almayı unutmayın.

## 7. Madde Analizi ve Test İstatistikleri

### Madde güçlük indeksi (p)

p = maddeyi doğru yanıtlayan sayısı / toplam kişi sayısı. Üst-alt grup yönteminde p = (Dü + Da)/(Nü + Na). p büyüdükçe madde **kolaylaşır**; bu yüzden "güçlük" adı yanıltıcıdır. Norm dayanaklı testlerde ortalama güçlüğün 0,50 civarında olması puan varyansını ve güvenirliği en yüksek yapar. Bir maddenin varyansı p · q (q = 1 − p) olup p = 0,50'de en büyük değeri (0,25) alır.

Testin ortalama güçlüğü, test ortalamasının madde sayısına oranıdır. Aynı zamanda madde güçlüklerinin toplamı, beklenen test ortalamasına eşittir: 30 maddenin p değerleri toplamı 18 ise ortalama 18'dir ve ortalama güçlük 18/30 = 0,60'tır.

### Ayırt edicilik indeksi (d)

Üst-alt grup yönteminde d = (Dü − Da)/n = pü − pa. Gruplar genellikle toplam puana göre sıralanan grubun en üst ve en alt **%27**'sinden oluşturulur; küçük gruplarda %50'lik ikiye bölme de kullanılır. Ebel'in yaygın ölçütleri:

| d değeri | Karar |
|---|---|
| 0,40 ve üzeri | Çok iyi; olduğu gibi kullanılır |
| 0,30–0,39 | İyi; küçük düzeltmeyle kullanılabilir |
| 0,20–0,29 | Düzeltilmeli |
| 0,19 ve altı | Atılmalı ya da baştan yazılmalı |
| Negatif | Alt grup daha başarılı; anahtar ve madde incelenmeli |

### Güçlük ile ayırt edicilik ilişkisi

Ayırt edicilik, güçlükle sınırlanır. Gruplar eşit büyüklükteyse d'nin alabileceği en büyük değer **2 · min(p, 1 − p)** olur. p = 0,50 iken d en çok 1,00 olabilir; p = 0,80 iken en çok 0,40; p = 0,95 iken en çok 0,10. Çok kolay ya da çok zor maddeler bu nedenle yapısal olarak düşük ayırt edicilik gösterir.

### Madde-toplam korelasyonu

Madde puanı (0/1) ile test toplam puanı arasındaki korelasyondur (nokta çift serili korelasyon). Değeri yükseldikçe madde testin geneliyle aynı özelliği ölçüyor demektir. Genel kabul: 0,30 ve üzeri iyi, 0,20–0,30 arası düzeltilerek kullanılabilir, 0,20'nin altı zayıf; negatif değer maddenin ters çalıştığını gösterir. Bu ölçüt ölçek geliştirmede (ör. Likert tipi tutum ölçekleri) en çok kullanılan madde istatistiğidir.

### Ölçüt dayanaklı testlerde madde analizi

Tam öğrenme testlerinde amaç öğrencileri birbirinden ayırmak değil, kazanıma ulaşılıp ulaşılmadığını belirlemektir. Öğretim sonrasında herkesin doğru yanıtladığı bir madde (p = 1, d = 0) norm dayanaklı testte atılırken ölçüt dayanaklı testte kapsamı temsil ediyorsa tutulur. Bu testlerde **duyarlık indeksi** kullanılır: S = (öğretim sonrası doğru − öğretim öncesi doğru)/N. Değer 1'e yaklaştıkça madde öğretimin etkisini daha iyi yakalar.

### Test düzeyinde iki hesap

- **KR-21:** KR-21 = [k/(k − 1)] · [1 − X̄(k − X̄)/(k · S²)]. Maddelerin eşit güçlükte olduğu varsayılır; güçlükler farklıysa KR-20'den düşük, yani daha temkinli bir kestirim verir.
- **Ölçmenin standart hatası:** SH = S · √(1 − r). Gerçek puan yaklaşık %68 olasılıkla X ± 1 SH, yaklaşık %95 olasılıkla X ± 1,96 SH aralığındadır. Güvenirlik arttıkça SH küçülür; r = 1 iken sıfırdır.

:::ornek Örnek 9 — işlem (ayırt edicilik ve güçlük)
150 kişilik bir grupta %27'lik üst ve alt gruplar 40'ar kişiden oluşturulmuştur. Bir maddeyi üst gruptan 30, alt gruptan 14 öğrenci doğru yanıtlamıştır. Bu maddenin güçlük ve ayırt edicilik indeksleri sırasıyla hangisidir?
A) 0,55 ve 0,40
B) 0,44 ve 0,40
C) 0,55 ve 0,16
D) 0,75 ve 0,35
E) 0,40 ve 0,55
---
Doğru cevap **A**. p = (30 + 14)/80 = 0,55; d = (30 − 14)/40 = 0,40. Madde orta güçlükte ve Ebel ölçütüne göre çok iyi ayırt edicidir. 0,75 yalnız üst grubun doğru oranıdır; 0,44, toplam doğru sayısını yüze bölmekten doğar; E seçeneği iki indeksin yerini değiştirmiştir.
:::

:::ornek Örnek 10 — işlem (standart hata ve güven aralığı)
Standart sapması 10, güvenirlik katsayısı 0,91 olan bir testten 64 puan alan öğrencinin gerçek puanının yaklaşık %68 olasılıkla bulunduğu aralık hangisidir?
A) 54–74
B) 61–67
C) 63–65
D) 58–70
E) 55–73
---
Doğru cevap **B**. SH = 10 · √(1 − 0,91) = 10 · 0,3 = 3. %68 aralığı X ± 1 SH, yani 64 ± 3 = 61–67'dir. 54–74 standart sapmayı standart hata yerine kullanmaktan; 58–70 ise ±2 SH'den (yaklaşık %95) doğar. Güvenirlik çok yüksek olduğu için aralık dardır.
:::

:::dikkat İşlem tuzakları
Ayırt edicilik formülünde payda **bir grubun** kişi sayısıdır; güçlük formülünde ise **iki grubun toplamıdır**. %27'lik grupları hesaplarken önce tüm grubun %27'sini bulun (200 kişi için 54). Ayrıca d'yi yorumlarken p'yi de kontrol edin: p = 0,95 olan bir maddeden 0,40 ayırt edicilik beklemek matematiksel olarak imkânsızdır.
:::

**Sınav ipucu:** Madde tablosu verilen sorularda kararı d belirler; p yalnız tamamlayıcıdır. Negatif d veya negatif madde-toplam korelasyonu gördüğünüzde ilk yorum "anahtar ya da madde ifadesi hatalı olabilir"dir.

## 8. Puanlama Araçları: Kontrol Listesi, Dereceleme Ölçeği, Dereceli Puanlama Anahtarı

Performansa dayalı çalışmaların puanlanması, puanlayıcının öznel yargısına açık olduğu için güvenirlik sorunu doğurur. Bu sorunu azaltmak için ölçütleri önceden yazılı hâle getiren araçlar kullanılır.

### Kontrol listesi

Davranışın ya da ürün özelliğinin **var/yok** (evet/hayır) biçiminde işaretlendiği listedir. İşlem basamakları belli beceriler (mikroskop kullanımı, deney düzeneği kurma, ilk yardım basamakları) için uygundur. Düzey bilgisi vermez.

### Dereceleme ölçeği

Davranışın **ne ölçüde** gerçekleştiğini sayısal (1–5), betimsel (hiçbir zaman–her zaman) ya da grafik basamaklarla gösterir. Basamakların ne anlama geldiği betimlenmediği için puanlayıcılar arası tutarlılık rubriğe göre düşüktür; cömertlik, katılık ve merkeze yığılma hatalarına açıktır.

### Dereceli puanlama anahtarı (rubrik)

Ölçütleri ve her ölçütün **performans düzeylerinin betimlerini** içerir. İki türü vardır:

| Özellik | Analitik rubrik | Bütüncül rubrik |
|---|---|---|
| Puanlama | Her ölçüt ayrı puanlanır, toplanır | Ürün tek bir genel puan alır |
| Dönüt | Ayrıntılı, ölçüt bazında | Genel, sınırlı |
| Süre | Uzun | Kısa |
| Kullanım | Biçimlendirici değerlendirme, gelişim izleme | Büyük ölçekli puanlama, düzey belirleme |
| Güvenirlik | Ölçüt sayısı arttıkça tutarlılık artar | Puanlayıcı eğitimiyle sağlanır |

Rubriğin öğrenciyle **önceden paylaşılması** hem şeffaflık sağlar hem de öğrencinin öz değerlendirme yapmasına zemin hazırlar. Ağırlıklı analitik rubrikte önemli ölçütlere daha yüksek ağırlık verilir; puan, ağırlıklı ortalamanın en yüksek düzeye oranı üzerinden hesaplanır.

:::ornek Örnek 11 — vaka (araç seçimi)
Bir sınıf öğretmeni öğrencilerinin sözlü sunumlarını değerlendirecektir. Her öğrenciye "içerik", "ses tonu ve vurgu", "göz teması" ve "süreyi kullanma" boyutlarında hangi düzeyde olduğunu ve neyi geliştirmesi gerektiğini ayrı ayrı göstermek istemektedir. Öğretmenin kullanması gereken araç hangisidir?
A) Bütüncül dereceli puanlama anahtarı
B) Kontrol listesi
C) Analitik dereceli puanlama anahtarı
D) Çoktan seçmeli test
E) Kelime ilişkilendirme testi
---
Doğru cevap **C**. Her boyutta düzey betimleyen ve ayrı puan veren araç analitik rubriktir; ölçüt bazında dönüt istendiği için en uygunudur. Bütüncül rubrik tek genel puan verir; kontrol listesi yalnız var/yok bilgisi sağlar ve düzeyi göstermez. Çoktan seçmeli test ve kelime ilişkilendirme sözlü performansı ölçmez.
:::

:::ornek Örnek 12 — işlem (ağırlıklı rubrik)
Bir proje "araştırma" (%50), "ürün" (%30) ve "sunum" (%20) ölçütleriyle 1–5 arası düzeylerde puanlanıyor. Bir öğrenci sırasıyla 4, 5 ve 3 almıştır. Öğrencinin 100 üzerinden puanı kaçtır?
A) 80
B) 82
C) 84
D) 86
E) 88
---
Doğru cevap **B**. Ağırlıklı ortalama 0,50 · 4 + 0,30 · 5 + 0,20 · 3 = 2 + 1,5 + 0,6 = 4,1'dir. En yüksek düzey 5 olduğundan 4,1/5 · 100 = 82. Ağırlıkları dikkate almadan 12/15 · 100 hesaplamak 80 verir. Ağırlıklandırma, projede en önemli görülen araştırma boyutunun puana daha çok yansımasını sağlar.
:::

**Sınav ipucu:** "Var/yok", "yaptı/yapmadı" kontrol listesi; "ne sıklıkla, ne düzeyde" dereceleme ölçeği; "her ölçüt için düzey betimleri" rubrik; "ayrı ayrı dönüt" analitik, "genel izlenim, hızlı" bütüncül rubrik demektir.

## 9. Alternatif Değerlendirme: Performans Görevi, Ürün Dosyası, Öz ve Akran Değerlendirme

### Performans görevi ve proje

**Performans görevi**, öğrencinin bilgi ve becerisini gerçek yaşama benzer bir bağlamda kullanarak bir ürün ya da performans ortaya koymasını isteyen görevdir. Özellikleri: açık uçludur, birden çok çözüm yoluna izin verir, süreç ve ürün birlikte değerlendirilir, ölçütler önceden paylaşılır, üst düzey düşünmeyi gerektirir. **Proje** daha uzun süreli, araştırma ve planlama gerektiren bir performans görevi türü olarak düşünülebilir.

Wiggins ve McTighe, anlamaya dayalı tasarımda performans görevlerini **GRASPS** ögeleriyle kurgulamayı önerir: amaç (goal), rol (role), hedef kitle (audience), durum (situation), ürün ya da performans (product) ve ölçütler (standards). Örneğin "Belediyeye sunulacak (hedef kitle) bir çevre danışmanı olarak (rol), okul bahçesindeki atık sorununa (durum) çözüm öneren bir rapor (ürün) hazırla" görevi bu çerçeveye uyar.

### Otantik değerlendirme

Değerlendirme görevinin gerçek yaşamdaki işlere benzediği yaklaşımdır. Her performans görevi otantik değildir; bağlam yapay ise (ör. yalnız ders kitabındaki işlemi poster olarak yazmak) otantiklik düşüktür.

### Ürün dosyası (portfolyo)

Öğrencinin belirli bir amaç doğrultusunda seçilmiş çalışmalarının, **öğrencinin seçim ve yansıtmalarıyla birlikte** sistemli biçimde toplandığı koleksiyondur. Türleri:

- **Süreç (çalışma) dosyası:** Taslaklar, düzeltmeler ve son ürünler; gelişimi gösterir.
- **Gösterim (en iyi örnekler) dosyası:** Öğrencinin en iyi bulduğu ürünler; başarıyı sergiler.
- **Değerlendirme dosyası:** İçeriği ve ölçütleri önceden belirlenmiş, not ya da belgelendirme amaçlı dosya.

Ürün dosyasının ayırt edici ögesi **yansıtma**dır: Öğrenci "Bu çalışmayı neden seçtim, ne öğrendim, neyi geliştirmeliyim?" sorularını yanıtlar. Dosya öğrenciyi başkalarıyla değil kendi geçmiş performansıyla karşılaştırır; öğrenci, öğretmen ve veli arasında iletişim aracıdır. Sınırlılıkları: zaman alıcıdır ve rubrik olmadan puanlama güvenirliği düşüktür.

### Öz değerlendirme ve akran değerlendirme

**Öz değerlendirme**, öğrencinin kendi çalışmasını ölçütlere göre değerlendirmesidir; üstbiliş ve öz düzenlemeyi geliştirir. Öğrenciler kendilerine cömert davranabildiği için genellikle tek başına not kaynağı yapılmaz.

**Akran değerlendirme**, öğrencilerin birbirlerinin çalışmasını ölçütlerle değerlendirmesidir. Eleştirel düşünme, sorumluluk ve dönüt verme-alma becerisi kazandırır; grup çalışmalarında bireysel katkıyı görünür kılar. Sorunları: arkadaşlık yanlılığı, intikam ya da rekabet kaynaklı düşük puanlar, herkese aynı puanı verme ve grup içinde "bedavacılık" (sosyal kaytarma). Çözüm: açık ölçütler, ölçüt kullanımı üzerine kısa eğitim, adsız form, birden çok akrandan puan alma ve öğretmen denetimi.

:::dikkat Karıştırılan kavramlar
Akran değerlendirme ile **akran öğretimi** farklıdır: İlki bir değerlendirme yöntemi, ikincisi bir öğretim yöntemidir. Benzer biçimde **öz değerlendirme** "öğrencinin kendini değerlendirmesi", **öz-düzenleme** ise öğrencinin öğrenmesini planlama-izleme-düzenleme becerisidir; öz değerlendirme bu becerinin bir aracıdır. Ürün dosyasında öğrencinin **seçim ve yansıtma** notları yoksa ortaya çıkan şey dosya değil, sıradan bir ödev klasörüdür.
:::

### Kavram haritası ve diğer tamamlayıcı araçlar

Kavram haritası kavramlar arası ilişkileri bağlantı sözcükleriyle gösterir. Novak ve Gowin'in puanlama yaklaşımında geçerli önermeler, hiyerarşi düzeyleri, çapraz bağlantılar ve örnekler puanlanır; farklı kavram kümelerini birleştiren **çapraz bağlantılar** bütünleştirici anlamayı gösterdiği için en yüksek puanı alır.

### Türkiye Yüzyılı Maarif Modeli ve öğrenme kanıtları

2024'ten itibaren kademeli olarak uygulanan Türkiye Yüzyılı Maarif Modeli öğretim programlarında her ünite için ölçme ve değerlendirme etkinlikleri **"Öğrenme Kanıtları"** başlığı altında verilir. Programlar süreç odaklı ve biçimlendirici değerlendirmeyi öne çıkarır; tanılayıcı, biçimlendirici ve düzey belirleyici değerlendirme dengeli kullanılır. Performans görevleri, gözlem formları, öz ve akran değerlendirme formları, dereceli puanlama anahtarları ve kontrol listeleri öğrenme kanıtı toplamanın tipik araçlarıdır. Amaç yalnız not vermek değil, öğrencinin beceri gelişimini görünür kılıp öğretimi buna göre düzenlemektir.

:::ornek Örnek 13 — olumsuz kök (ürün dosyası)
Ürün dosyasıyla değerlendirme yapan bir öğretmenin aşağıdaki uygulamalarından hangisi bu yöntemin anlayışıyla bağdaşmaz?
A) Öğrencilerin dosyaya koyacakları çalışmaları seçmesine izin vermesi
B) Her çalışma için kısa bir yansıtma notu istemesi
C) Dosyayı veli görüşmelerinde gelişimi göstermek için kullanması
D) Dosyaları yalnız dönem sonunda toplayıp öğrencileri dosya kalınlığına göre sıralaması
E) Dosyayı değerlendirmek için önceden paylaşılan bir rubrik kullanması
---
Doğru cevap **D**. Ürün dosyası süreç içinde sürekli dönütle işler ve öğrenciyi kendi gelişimiyle karşılaştırır; dosyaları yalnız dönem sonunda toplamak ve hacme göre sıralamak hem biçimlendirici işlevi hem de bireysel gelişim anlayışını yok eder. Öğrenci seçimi, yansıtma, veliyle iletişim ve önceden paylaşılan rubrik yöntemin temel ögeleridir.
:::

**Sınav ipucu:** Alternatif değerlendirme sorularında doğru seçenek genellikle "süreç", "yansıtma", "önceden paylaşılan ölçüt", "gerçek yaşam bağlamı", "bireysel gelişim" sözcüklerini içerir; "yalnız dönem sonu", "sıralama", "tek doğru yanıt" içeren seçenekler çoğunlukla çeldiricidir.

## 10. Özet Tablo

| Kavram | Kilit bilgi |
|---|---|
| Ortalama / ortanca / tepe | Uç değere duyarlı / dayanıklı / sınıflama ölçeğinde kullanılabilir |
| Çeyrek sapma | (Q3 − Q1)/2; ortancayla birlikte |
| Varyans, standart sapma | S² = Σ(X − X̄)²/N; S = √S² |
| Değişim katsayısı | S/X̄; farklı ortalamalı grupların göreli yayılımı |
| Dönüşüm aX + b | Ortalama aX̄ + b; S → ∣a∣S; varyans → a²S² |
| Normal dağılım | ±1S %68; ±2S %95; ±3S %99,7 |
| Çarpıklık | Sağa: zor test, ort > ortanca > tepe; sola: kolay test |
| Standart puanlar | z = (X − X̄)/S; T = 50 + 10z; stanin ≈ 5 + 2z; IQ = 100 + 15z |
| Yüzdelik sıra | (B + 0,5E)/N · 100; sıralama düzeyi |
| Korelasyon | Yön + güç; r² ortak varyans; nedensellik yok |
| Madde analizi | p = doğru/toplam; d = pü − pa; d en çok 2·min(p, 1 − p) |
| Duyarlık indeksi | (son − ön doğru)/N; ölçüt dayanaklı test |
| KR-21, SH | KR-21 eşit güçlük varsayar; SH = S√(1 − r) |
| Rubrik | Analitik: ölçüt bazlı dönüt; bütüncül: tek puan, hızlı |
| Ürün dosyası | Süreç, gösterim, değerlendirme; yansıtma esastır |

:::akilda Akılda kalsın
- Ortalama kuyruğa kaçar: ortalama en büyükse test zor, en küçükse test kolay.
- Sabit eklemek yayılımı değiştirmez; çarpmak S'yi çarpan kadar, varyansı karesi kadar değiştirir.
- Farklı testler ham puanla değil z ile karşılaştırılır.
- r = 0,60 ise ortak varyans %36'dır; korelasyon neden göstermez.
- p büyükse madde kolay; d'nin tavanı p'ye bağlıdır ve p = 0,50'de en yüksektir.
- Ölçüt dayanaklı testte herkesin bildiği madde atılmak zorunda değildir.
- Rubrik önceden paylaşılır; ürün dosyasının kalbi öğrencinin yansıtmasıdır.
:::

**Sınav ipucu:** Özet tabloyu sınavdan önceki gün yeniden yazarak çalışın; formüllerin paydalarını (bir grup mu, iki grup mu, N mi, N − 1 mi) özellikle işaretleyin.

## 11. Sınava hazırlık: soru tipleri ve stratejiler

1. **İşlem soruları (ortalama, varyans, z-T, p-d, yüzdelik sıra, rubrik puanı):** Formülü kâğıda yazın, sonucu mantık süzgecinden geçirin. p ve d 0–1 aralığında değilse, T puanı 20–80 dışına çıktıysa hesabı kontrol edin.
2. **Doğrusal dönüşüm soruları:** "Eklendi mi, çarpıldı mı?" sorusunu sorun. Ekleme yalnız merkezî eğilimi, çarpma her ikisini değiştirir; varyans çarpanın karesiyle değişir.
3. **Dağılım yorumu:** Üç merkezî eğilim değerinin sıralamasından çarpıklığı, standart sapmadan homojenliği, basıklıktan yığılmayı çıkarın; sonra testin zorluğu hakkında yorum yapın.
4. **Standart puan karşılaştırma:** Her ders için z'yi ayrı hesaplayın; ham puan ve ham farkla sıralayan seçenekleri eleyin.
5. **Madde tablosu:** Önce negatif d'yi, sonra 0,20 altını eleyin; norm ve ölçüt dayanaklı test ayrımına dikkat edin.
6. **Araç seçimi vakaları:** Var/yok → kontrol listesi; düzey → dereceleme ölçeği; düzey betimli ve ölçüt bazlı dönüt → analitik rubrik; genel izlenim → bütüncül rubrik; gelişim ve yansıtma → ürün dosyası; gerçek yaşam ürünü → performans görevi.
7. **Öncüllü sorular:** Her öncülü bağımsız değerlendirin; "kanıtlar", "her zaman", "kesinlikle" gibi mutlak ifadeler çoğunlukla yanlış öncülü işaret eder.

**Sınav ipucu:** İşlem sorularında seçeneklerin çoğu tipik hatalardan üretilir (N − 1 yerine N, varyans yerine standart sapma, eşit puanlıları saymamak). Kendi sonucunuz seçeneklerden birine uysa bile hangi hatanın hangi seçeneği ürettiğini bir kez düşünmek, yanlışlıkla çeldiriciye düşmenizi önler.

:::dayanak Kaynak ve dayanak
Bu anlatım; MEB Akademi Giriş Sınavı eğitim bilimleri kapsamındaki ölçme ve değerlendirme konuları esas alınarak, klasik test kuramı ve betimsel istatistiğe ilişkin genel kabul görmüş bilgiler (Turgut ve Baykul, Eğitimde Ölçme ve Değerlendirme; Büyüköztürk, Sosyal Bilimler İçin Veri Analizi El Kitabı), Ebel'in ayırt edicilik ölçütleri, Kuder-Richardson formülleri, Novak ve Gowin'in kavram haritası puanlama yaklaşımı, Wiggins ve McTighe'nin GRASPS performans görevi çerçevesi ve MEB Türkiye Yüzyılı Maarif Modeli öğretim programlarının (2024) "öğrenme kanıtları" yaklaşımı doğrultusunda özgün olarak hazırlanmıştır. Ayırt edicilik ve madde-toplam korelasyonu sınır değerleri, açıklık tanımı ve stanin dilimleri kaynaklara göre küçük farklılıklar gösterebilir; sınavda soru metninde verilen tanım ve ölçüt esas alınmalıdır.
:::
