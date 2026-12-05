:::bilgi Bu konuda neler öğreneceksiniz?
- Ağ türleri (PAN, LAN, MAN, WAN), topolojiler ve iletim ortamları
- OSI ve TCP/IP modelleri, katmanların görevleri ve veri birimleri
- Ağ cihazlarının çalıştığı katmanlar ve işlevleri
- IPv4 adres yapısı, özel adresler, alt ağ maskesi ve alt ağlara bölme hesapları; IPv6
- Temel protokoller (TCP, UDP, IP, ARP, DHCP, DNS, HTTP/HTTPS, e-posta protokolleri) ve bağlantı noktaları
- Bilgi güvenliğinin ilkeleri, kötü amaçlı yazılımlar ve saldırı türleri
- Simetrik-asimetrik şifreleme, özet fonksiyonları, sayısal imza ve savunma araçları
- Bilişim hukukunun temel düzenlemeleri
:::

## 1. Ağ Kavramları, Türleri ve Topolojiler

**Bilgisayar ağı**, iki ya da daha fazla cihazın veri ve kaynak (yazıcı, dosya, internet bağlantısı) paylaşmak amacıyla bir iletim ortamı üzerinden birbirine bağlanmasıdır. Ağların sağladığı başlıca yararlar kaynak paylaşımı, iletişim, merkezî yönetim ve yedekliliktir.

### Kapsama alanına göre ağlar

| Tür | Kapsam | Örnek |
|---|---|---|
| PAN (kişisel alan ağı) | Birkaç metre | Telefon-akıllı saat Bluetooth bağlantısı |
| LAN (yerel alan ağı) | Oda, bina, kampüs | Okul bilişim laboratuvarı |
| MAN (kentsel alan ağı) | Şehir | Belediyenin kent içi fiber ağı |
| WAN (geniş alan ağı) | Ülke, kıta | İnternet, bankaların şube ağı |

Kablosuz yerel ağlara **WLAN** denir (Wi-Fi, IEEE 802.11 standartları). Kablolu Ethernet ağları IEEE 802.3 standart ailesine dayanır.

### Ağ mimarileri

- **İstemci-sunucu:** Hizmeti merkezî sunucular verir, istemciler ister; yönetim ve güvenlik kolaydır.
- **Eşler arası (P2P):** Her cihaz hem istemci hem sunucudur; kurulumu kolay, merkezî denetim zayıftır.

### Topolojiler

| Topoloji | Yapı | Güçlü yön | Zayıf yön |
|---|---|---|---|
| Ortak yol (bus) | Tüm cihazlar tek omurga kablosunda | Az kablo | Omurga kopunca ağ çöker; çakışma |
| Yıldız (star) | Cihazlar merkezî anahtara bağlı | Arıza bulmak kolay, yaygın | Merkez cihaz tek hata noktası |
| Halka (ring) | Her cihaz iki komşuya bağlı, kapalı halka | Düzenli erişim | Bir kopukluk halkayı bozabilir |
| Tam bağlantılı (mesh) | Her cihaz her cihaza bağlı | En yüksek yedeklilik | n(n − 1)/2 bağlantı, pahalı |
| Ağaç | Hiyerarşik yıldızlar | Genişletilebilir | Üst düzey arıza alt dalları etkiler |

Fiziksel topoloji kabloların gerçek yerleşimini, mantıksal topoloji verinin nasıl aktığını anlatır; ikisi farklı olabilir.

### İletim ortamları

- **Bükümlü çift kablo (UTP/STP):** RJ-45 konnektör; LAN'larda en yaygın. Kategori (Cat5e, Cat6 vb.) yükseldikçe desteklenen hız artar. Ethernet bakır kablo bölümü için yaygın uzunluk sınırı yaklaşık 100 metredir.
- **Koaksiyel kablo:** Kablo TV ve eski ağlar.
- **Fiber optik:** Işıkla iletim; elektromanyetik girişimden etkilenmez, uzun mesafe ve yüksek bant genişliği sağlar. Tek modlu (uzun mesafe) ve çok modlu (kısa mesafe) türleri vardır.
- **Kablosuz:** Radyo dalgaları (Wi-Fi, Bluetooth, hücresel), kızılötesi, mikrodalga, uydu.

İletim yönüne göre **simpleks** (tek yön; televizyon yayını), **yarı çift yönlü** (iki yön ama sırayla; telsiz) ve **tam çift yönlü** (iki yön aynı anda; telefon görüşmesi) iletişim vardır.

:::ornek Örnek 1 — topoloji vakası
Bir okulda 20 bilgisayar tek bir anahtara bağlıdır. Bir gün anahtar arızalandığında tüm bilgisayarların ağ bağlantısı kesilmiş, ancak daha önce tek bir bilgisayarın kablosu koptuğunda yalnızca o bilgisayar etkilenmiştir. Bu ağın topolojisi ve ağın en zayıf noktası hangisidir?
A) Ortak yol – omurga kablosu
B) Halka – komşu bilgisayarlar
C) Yıldız – merkezî anahtar
D) Tam bağlantılı – kablo sayısı
E) Ağaç – yaprak bilgisayarlar
---
**Doğru cevap: C.** Tüm cihazların tek bir merkez cihaza bağlı olması yıldız topolojidir. Tek kablo arızası yalnızca o cihazı etkiler (avantaj), merkez cihaz arızası tüm ağı durdurur (tek hata noktası). Ortak yolda omurga kopması tüm ağı etkilerdi ama tek cihazın kablosu sorunu yine yerel kalırdı; ancak soruda merkezî anahtar açıkça verilmiştir.
:::

**Sınav ipucu:** "Merkez cihaz arızası" → yıldız; "tek kablo omurga" → ortak yol; "n(n − 1)/2 kablo" → tam bağlantılı.

## 2. OSI ve TCP/IP Modelleri

Ağ iletişimini katmanlara ayırmak, her katmanın yalnızca kendi işine odaklanmasını ve farklı üreticilerin cihazlarının birlikte çalışmasını sağlar. Gönderici tarafta veri yukarıdan aşağı inerken her katman kendi başlığını ekler (**kapsülleme**); alıcı tarafta başlıklar aşağıdan yukarı çıkarılır.

### OSI başvuru modeli (ISO)

| No | Katman | Görev | Veri birimi | Örnek |
|---|---|---|---|---|
| 7 | Uygulama | Kullanıcı uygulamalarına ağ hizmeti | Veri | HTTP, FTP, SMTP, DNS |
| 6 | Sunum | Biçim çevirme, şifreleme, sıkıştırma | Veri | JPEG, ASCII, TLS'nin bazı işlevleri |
| 5 | Oturum | Oturumu kurma, yönetme, sonlandırma | Veri | Uzak yordam çağrısı oturumları |
| 4 | Taşıma | Uçtan uca iletim, akış ve hata denetimi | Segment | TCP, UDP |
| 3 | Ağ | Mantıksal adresleme, yönlendirme | Paket | IP, ICMP |
| 2 | Veri bağlantı | Fiziksel adresleme (MAC), çerçeveleme | Çerçeve | Ethernet, Wi-Fi |
| 1 | Fiziksel | Bitlerin sinyal olarak iletimi | Bit | Kablo, konnektör, hub |

Katmanları aşağıdan yukarı ezberlemek için baş harflerden bir cümle kurmak yararlıdır (Fiziksel, Veri bağlantı, Ağ, Taşıma, Oturum, Sunum, Uygulama).

### TCP/IP modeli

| TCP/IP katmanı | Karşılık gelen OSI katmanları | Protokoller |
|---|---|---|
| Uygulama | Uygulama, sunum, oturum | HTTP, DNS, SMTP, FTP, SSH |
| Taşıma | Taşıma | TCP, UDP |
| İnternet | Ağ | IP, ICMP, ARP* |
| Ağ erişim | Veri bağlantı, fiziksel | Ethernet, Wi-Fi |

*ARP, IP ile MAC arasında köprü kurduğu için bazı kaynaklarda ağ erişim katmanında gösterilir.

OSI kuramsal bir başvuru modelidir; internet fiilen TCP/IP protokol takımıyla çalışır. Bazı kaynaklar TCP/IP'yi beş katmanlı (fiziksel ve veri bağlantıyı ayrı) olarak da verir.

:::ornek Örnek 2 — katman eşleştirme
Aşağıdaki işlev-katman eşleştirmelerinden hangisi yanlıştır?
A) Verinin sıkıştırılması ve şifrelenmesi – sunum katmanı
B) IP adresine göre en uygun yolun seçilmesi – ağ katmanı
C) Kayıp segmentlerin yeniden gönderilmesi – taşıma katmanı
D) MAC adresleriyle çerçevenin yerel ağda iletilmesi – veri bağlantı katmanı
E) Bitlerin kablo üzerinde elektrik sinyaline dönüştürülmesi – oturum katmanı
---
**Doğru cevap: E.** Bitlerin elektrik, ışık ya da radyo sinyali olarak iletilmesi fiziksel katmanın görevidir. Oturum katmanı iki uygulama arasındaki oturumun kurulması, sürdürülmesi ve sonlandırılmasıyla ilgilenir. Diğer eşleştirmeler doğrudur.
:::

## 3. Ağ Cihazları

| Cihaz | Katman | İşlev |
|---|---|---|
| Tekrarlayıcı (repeater) | Fiziksel | Zayıflayan sinyali güçlendirir |
| Hub | Fiziksel | Gelen sinyali tüm bağlantı noktalarına yayar |
| Köprü (bridge) | Veri bağlantı | İki ağ kesimini MAC adresine göre bağlar |
| Anahtar (switch) | Veri bağlantı | MAC tablosuyla yalnız hedef bağlantı noktasına iletir |
| Yönlendirici (router) | Ağ | Farklı ağlar arasında IP'ye göre yol seçer |
| Erişim noktası (AP) | Veri bağlantı | Kablosuz cihazları kablolu ağa bağlar |
| Modem | Fiziksel | Sayısal veriyi iletim hattına uygun sinyale çevirir (kipleme) |
| Ağ geçidi (gateway) | Çoğunlukla üst katmanlar | Farklı protokol kullanan ağları birbirine bağlar |

Hub'da tüm cihazlar tek bir **çakışma alanı** paylaşır; anahtarda her bağlantı noktası ayrı çakışma alanıdır. Yönlendiriciler ise **yayın alanlarını** ayırır: Bir yayın iletisi yönlendiriciyi geçmez. Katman 3 anahtarlar hem anahtarlama hem yönlendirme yapabilir. **VLAN**, tek bir fiziksel anahtarı mantıksal olarak ayrı ağlara böler.

Evlerdeki "modem" olarak adlandırılan cihazlar çoğunlukla modem, yönlendirici, anahtar ve erişim noktasının birleşimidir.

**Sınav ipucu:** "MAC" → anahtar/köprü (2. katman), "IP" → yönlendirici (3. katman), "herkese yayar" → hub (1. katman).

## 4. IP Adresleme ve Alt Ağlar

### IPv4 adres yapısı

IPv4 adresi **32 bittir** ve noktalı onluk gösterimle dört oktet olarak yazılır (192.168.1.10). Adresin bir kısmı ağı, kalan kısmı ağdaki ana bilgisayarı (host) gösterir; bu ayrımı **alt ağ maskesi** belirler. 255.255.255.0 maskesi, CIDR gösterimiyle **/24**, ilk 24 bitin ağ kısmı olduğunu anlatır.

Tarihsel sınıflar:

| Sınıf | İlk oktet | Varsayılan maske |
|---|---|---|
| A | 1–126 | /8 |
| B | 128–191 | /16 |
| C | 192–223 | /24 |
| D | 224–239 | Çoklu yayın (multicast) |
| E | 240–255 | Deneysel |

127.0.0.0/8 bloğu **geri döngü (loopback)** içindir; 127.0.0.1 bilgisayarın kendisini gösterir. Günümüzde sınıfsız adresleme (CIDR) kullanılır; sınıflar kavramsal bilgi olarak sorulur.

**Özel (private) adresler** internette yönlendirilmez, yerel ağlarda kullanılır:

- 10.0.0.0 – 10.255.255.255 (10.0.0.0/8)
- 172.16.0.0 – 172.31.255.255 (172.16.0.0/12)
- 192.168.0.0 – 192.168.255.255 (192.168.0.0/16)

Özel adresli cihazların internete çıkabilmesi için yönlendiricideki **NAT** özel adresleri genel bir adrese çevirir.

### Alt ağ hesapları

/n önekli bir ağda:

- Ana bilgisayar biti = 32 − n
- Toplam adres = 2³²⁻ⁿ
- Kullanılabilir ana bilgisayar = 2³²⁻ⁿ − 2 (ağ adresi ve yayın adresi çıkarılır)
- Blok büyüklüğü = 256 − ilgili oktetteki maske değeri

| Önek | Maske | Toplam adres | Kullanılabilir |
|---|---|---|---|
| /24 | 255.255.255.0 | 256 | 254 |
| /25 | 255.255.255.128 | 128 | 126 |
| /26 | 255.255.255.192 | 64 | 62 |
| /27 | 255.255.255.224 | 32 | 30 |
| /28 | 255.255.255.240 | 16 | 14 |
| /30 | 255.255.255.252 | 4 | 2 |

Bir adresin ağ adresini bulmak için ilgili okteti blok büyüklüğünün katlarına göre aşağı yuvarlarız; yayın adresi bir sonraki bloğun başından bir eksiktir.

:::ornek Örnek 3 — alt ağ hesabı
10.20.30.200/28 adresine sahip bir cihaz için ağ adresi, yayın adresi ve ilk kullanılabilir adres hangisinde doğru verilmiştir?
A) 10.20.30.192 – 10.20.30.207 – 10.20.30.193
B) 10.20.30.200 – 10.20.30.215 – 10.20.30.201
C) 10.20.30.192 – 10.20.30.255 – 10.20.30.193
D) 10.20.30.0 – 10.20.30.255 – 10.20.30.1
E) 10.20.30.176 – 10.20.30.191 – 10.20.30.177
---
**Doğru cevap: A.** /28'de maske 255.255.255.240; blok büyüklüğü 256 − 240 = 16. 16'nın katları: …, 176, 192, 208. 200, 192–207 bloğundadır. Ağ adresi .192, yayın .207, ilk kullanılabilir .193, son kullanılabilir .206. D /24 varsayımıyla, C /26 benzeri yanlış blokla bulunur; E bir önceki bloktur.
:::

:::ornek Örnek 4 — ihtiyaca göre alt ağ seçimi
Bir okulun her birinde en çok 50 cihaz bulunan laboratuvarları için alt ağlar oluşturulacaktır. Adres israfını en aza indirmek için her laboratuvara hangi önek verilmelidir?
A) /24
B) /25
C) /26
D) /27
E) /28
---
**Doğru cevap: C.** 50 cihaz için 2ᵏ − 2 ≥ 50 sağlanmalıdır: k = 5 ise 30 (yetmez), k = 6 ise 62 (yeter). Ana bilgisayar biti 6 → önek 32 − 6 = /26. /27 yalnızca 30 cihaz alır; /25 ve /24 gereğinden büyüktür ve adres israfına yol açar.
:::

### IPv6

IPv4 adreslerinin tükenmesi üzerine geliştirilen IPv6 **128 bittir** ve onaltılık gösterimle iki nokta üst üste ile ayrılmış sekiz grup olarak yazılır (örneğin 2001:db8::1). Ardışık sıfır gruplar bir kez "::" ile kısaltılabilir; her gruptaki baştaki sıfırlar atılabilir. IPv6'da yayın (broadcast) yoktur; tek hedefli, çoklu yayın ve en yakına (anycast) adresler vardır. Otomatik adres yapılandırması ve başlık yapısının sadeleştirilmesi başlıca yeniliklerdir.

**MAC adresi** ağ kartına üretimde atanan 48 bitlik fiziksel adrestir (örneğin 00:1A:2B:3C:4D:5E); ilk 24 bit üretici kimliğidir.

:::dikkat Sık yapılan hata
Kullanılabilir adres sayısında "− 2" unutulur. /26'da 64 adres vardır ama ağ adresi ve yayın adresi cihaza atanamadığından kullanılabilir adres 62'dir. Ayrıca varsayılan ağ geçidine (yönlendirici arayüzü) de bu 62 adresten biri verilir. Bir başka hata da 172.32.x.x'i özel adres sanmaktır: Özel blok 172.16 ile 172.31 arasındadır.
:::

**Sınav ipucu:** Alt ağ sorularında önce blok büyüklüğünü (256 − maske) bulun; sonra adresin hangi bloğa düştüğüne bakın.

## 5. Protokoller ve Bağlantı Noktaları

### Taşıma katmanı: TCP ve UDP

| Özellik | TCP | UDP |
|---|---|---|
| Bağlantı | Bağlantı yönelimli (üçlü el sıkışma) | Bağlantısız |
| Güvenilirlik | Onay, yeniden gönderim, sıra koruma | Garanti yok |
| Akış ve tıkanıklık denetimi | Var | Yok |
| Hız ve yük | Görece yavaş, başlık büyük | Hızlı, başlık küçük |
| Kullanım | Web, e-posta, dosya aktarımı | DNS sorgusu, canlı yayın, VoIP, çevrim içi oyun |

**Üçlü el sıkışma:** istemci SYN → sunucu SYN-ACK → istemci ACK. Bağlantı sonlandırmada FIN bayrakları kullanılır.

**Bağlantı noktası (port)**, aynı bilgisayardaki farklı uygulamaları ayırt eden 16 bitlik numaradır (0–65535). 0–1023 arası "iyi bilinen" bağlantı noktalarıdır.

| Protokol | Port | İşlev |
|---|---|---|
| FTP | 20 (veri), 21 (denetim) | Dosya aktarımı |
| SSH | 22 | Şifreli uzak bağlantı |
| Telnet | 23 | Şifresiz uzak bağlantı |
| SMTP | 25 | E-posta gönderme |
| DNS | 53 | Alan adı çözümleme |
| DHCP | 67 (sunucu), 68 (istemci) | Otomatik IP atama |
| HTTP | 80 | Web |
| POP3 | 110 | E-postayı sunucudan indirme |
| IMAP | 143 | E-postayı sunucuda yönetme |
| HTTPS | 443 | Şifreli web (TLS) |

**IP adresi + bağlantı noktası** birleşimine **soket** denir (örneğin 192.168.1.5:443).

### Diğer temel protokoller

- **IP:** Paketlerin adreslenmesi ve yönlendirilmesi; en iyi çaba (garanti vermez).
- **ICMP:** Hata ve tanı iletileri; ping (yankı isteği/yanıtı) ve traceroute bu protokolü kullanır.
- **ARP:** IP adresinden MAC adresini bulur (yerel ağda yayınla sorar).
- **DHCP:** IP adresi, alt ağ maskesi, varsayılan ağ geçidi ve DNS sunucusu bilgilerini otomatik verir. Süreç **DORA:** Discover → Offer → Request → Acknowledge.
- **DNS:** Alan adını IP adresine çevirir; hiyerarşiktir (kök → üst düzey alan adı → yetkili sunucu). A kaydı IPv4, AAAA kaydı IPv6, MX kaydı e-posta sunucusu bilgisini tutar.
- **E-posta:** Gönderme SMTP ile; alma POP3 (indirip genellikle sunucudan siler) ya da IMAP (sunucuda tutar, cihazlar arasında eşitler) ile.

:::ornek Örnek 5 — sorun giderme vakası
Bir öğrencinin bilgisayarında komut satırında ipconfig çalıştırıldığında IP adresi 169.254.12.7 olarak görülmekte ve öğrenci hiçbir ağ kaynağına erişememektedir. Sorunun en olası nedeni hangisidir?
A) DNS sunucusunun alan adlarını çözememesi
B) Bilgisayarın DHCP sunucusundan adres alamaması
C) Varsayılan ağ geçidinin internete çıkışının kapalı olması
D) Tarayıcının HTTPS sertifikasını reddetmesi
E) SMTP bağlantı noktasının kapalı olması
---
**Doğru cevap: B.** 169.254.0.0/16 bloğu otomatik özel IP adresleme (APIPA, bağlantı-yerel adres) içindir; işletim sistemi DHCP sunucusuna ulaşamadığında kendine bu bloktan adres atar. Kablo, anahtar bağlantısı ya da DHCP hizmeti denetlenmelidir. DNS sorunu olsaydı IP adresiyle erişim mümkün olurdu.
:::

**Sınav ipucu:** "Adla değil IP ile açılıyor" → DNS; "169.254 adresi" → DHCP; "IP'den MAC" → ARP; "ping" → ICMP.

## 6. Bilgi Güvenliğinin Temelleri

Bilgi güvenliği, bilginin yetkisiz erişim, kullanım, değiştirme, ifşa ve yok edilmeye karşı korunmasıdır. Temel ilkeler **CIA üçlüsü** olarak bilinir:

| İlke | Anlamı | İhlal örneği |
|---|---|---|
| Gizlilik (confidentiality) | Bilgiye yalnız yetkililerin erişmesi | Öğrenci bilgilerinin sızdırılması |
| Bütünlük (integrity) | Bilginin yetkisiz değiştirilmemesi | Notların değiştirilmesi |
| Erişilebilirlik (availability) | Yetkililerin gerektiğinde erişebilmesi | DDoS ile sistemin çökertilmesi |

Bunlara ek olarak **kimlik doğrulama** (kişinin iddia ettiği kişi olması), **yetkilendirme** (neye erişebileceği), **inkâr edilemezlik** (yapılan işlemin sonradan reddedilememesi) ve **hesap verebilirlik** (kayıt tutma) ilkeleri de sayılır.

### Kimlik doğrulama etmenleri

- **Bilinen:** parola, PIN, güvenlik sorusu
- **Sahip olunan:** telefon, akıllı kart, donanım anahtarı
- **Kişinin kendisi:** parmak izi, yüz, iris (biyometri)

**Çok etmenli doğrulama** farklı türlerden en az iki etmen ister. İki parola istemek iki adımlıdır ama tek etmenlidir.

**Güçlü parola** uzun (en az 12 karakter önerilir), büyük-küçük harf, rakam ve sembol içeren, sözlük sözcüğü olmayan, her hizmette farklı paroladır. Parola yöneticileri bu yükü hafifletir.

## 7. Kötü Amaçlı Yazılımlar ve Saldırı Türleri

| Tür | Tanım |
|---|---|
| Virüs | Bir dosyaya ya da programa bulaşır; dosya çalıştırılınca etkinleşip yayılır |
| Solucan (worm) | Kullanıcı müdahalesi olmadan ağ üzerinden kendini kopyalar |
| Truva atı (trojan) | Yararlı görünür; arka kapı açar, kendini çoğaltmaz |
| Fidye yazılımı (ransomware) | Dosyaları şifreleyip fidye ister |
| Casus yazılım (spyware) | Kullanıcıyı gizlice izler, bilgi toplar |
| Tuş kaydedici (keylogger) | Klavye vuruşlarını kaydeder |
| Reklam yazılımı (adware) | İstenmeyen reklam gösterir |
| Rootkit | Kendini ve diğer zararlıları sistemde gizler |
| Bot / botnet | Uzaktan yönetilen ele geçirilmiş bilgisayarlar ağı |

### Saldırı türleri

- **Sosyal mühendislik:** İnsanların güvenini kötüye kullanarak bilgi elde etme. **Oltalama (phishing)** sahte e-posta/site; **hedefli oltalama (spear phishing)** belirli kişiye özel; **smishing** SMS ile; **vishing** telefonla.
- **DoS / DDoS:** Hizmeti aşırı istekle kullanılamaz hâle getirme; DDoS çok sayıda kaynaktan (çoğunlukla botnet) yapılır. Erişilebilirliği hedefler.
- **Ortadaki adam (MITM):** İki taraf arasındaki iletişimin araya girilerek dinlenmesi ya da değiştirilmesi; özellikle şifresiz kamuya açık Wi-Fi ağlarında risklidir.
- **Kaba kuvvet ve sözlük saldırısı:** Parolaların sistematik denenmesi. Hesap kilitleme ve çok etmenli doğrulama korur.
- **SQL enjeksiyonu:** Kullanıcı girdisinin SQL sorgusuna doğrudan eklenmesinden yararlanma. Parametreli sorgularla önlenir.
- **XSS (siteler arası betik çalıştırma):** Web sayfasına zararlı betik yerleştirip diğer kullanıcıların tarayıcısında çalıştırma. Çıktı kodlama ve girdi doğrulama ile önlenir.
- **Sıfırıncı gün (zero-day):** Üreticinin henüz yamasını yayımlamadığı açığın kullanılması.

:::ornek Örnek 6 — kavram ve senaryo eşleştirme

Bir okulun bilgisayarlarında aşağıdaki olaylar yaşanmıştır:

I. Ücretsiz oyun diye indirilen program arka planda saldırgana uzaktan erişim açmıştır.

II. Hiçbir dosya açılmadığı hâlde zararlı yazılım ağdaki güncellenmemiş bilgisayarlara kendiliğinden yayılmıştır.

III. Öğretmen bilgisayarındaki tüm belgeler şifrelenmiş ve çözmek için ödeme istenmiştir.

Bu olaylara neden olan zararlı yazılım türleri sırasıyla hangisidir?

A) Virüs – solucan – casus yazılım
B) Truva atı – virüs – fidye yazılımı
C) Truva atı – solucan – fidye yazılımı
D) Solucan – Truva atı – rootkit
E) Reklam yazılımı – solucan – fidye yazılımı
---
**Doğru cevap: C.** I: Yararlı görünüp arka kapı açan yazılım Truva atıdır. II: Kullanıcı müdahalesi olmadan ağda yayılan solucandır; virüs için taşıyıcı dosyanın çalıştırılması gerekir. III: Dosyaları şifreleyip fidye isteyen fidye yazılımıdır.
:::

:::dikkat Sık yapılan hata
Truva atı kendini çoğaltmaz; "yayılma" ifadesi varsa virüs ya da solucan düşünülmelidir. Virüs ile solucan arasındaki ayrım ise kullanıcı etkileşimidir: Virüs bulaştığı dosyanın açılmasını bekler, solucan beklemez. Ayrıca DDoS saldırısı verileri çalmaz; hedefi erişilebilirliktir.
:::

## 8. Kriptografi ve Savunma Araçları

### Şifreleme türleri

| | Simetrik | Asimetrik |
|---|---|---|
| Anahtar | Tek, ortak gizli anahtar | Açık-özel anahtar çifti |
| Hız | Hızlı | Yavaş |
| Sorun | Anahtarın güvenli paylaşımı | İşlem maliyeti |
| Örnek | AES, DES, 3DES | RSA, ECC, Diffie-Hellman (anahtar değişimi) |

Uygulamada iki yöntem birlikte kullanılır: HTTPS'te (TLS) asimetrik yöntemlerle bir oturum anahtarı güvenle belirlenir, veri bu anahtarla simetrik olarak şifrelenir.

**Asimetrik anahtar kullanım kuralları:**

- **Gizlilik:** Gönderen, **alıcının açık anahtarıyla** şifreler; yalnız alıcı kendi özel anahtarıyla çözer.
- **Sayısal imza:** Gönderen iletinin özetini **kendi özel anahtarıyla** imzalar; herkes gönderenin açık anahtarıyla doğrular. İmza kimlik doğrulama, bütünlük ve inkâr edilemezlik sağlar.
- **Sayısal sertifika:** Bir açık anahtarın kime ait olduğunu güvenilir bir sertifika otoritesinin (CA) onayladığı belgedir.

### Özet (hash) fonksiyonları

Herhangi uzunluktaki veriden sabit uzunlukta özet üretir; tek yönlüdür, anahtar kullanmaz. Küçük girdi değişikliği özeti tamamen değiştirir (çığ etkisi). SHA-256 günümüzde yaygındır; MD5 ve SHA-1 çakışma zafiyetleri nedeniyle güvenlik amaçlı önerilmez. Parolalar **tuzlanmış (salt eklenmiş)** ve yavaş özet fonksiyonlarıyla saklanmalıdır.

### Savunma araçları

- **Güvenlik duvarı (firewall):** Ağ trafiğini kurallara göre izin verir ya da engeller.
- **IDS (saldırı tespit sistemi):** Şüpheli etkinliği tespit edip uyarır. **IPS** ayrıca engeller.
- **VPN:** Ortak ağ üzerinde şifreli tünel.
- **Antivirüs / uç nokta koruması:** İmza ve davranış tabanlı zararlı tespiti.
- **Yama yönetimi:** Güncellemeler bilinen açıkları kapatır.
- **Yedekleme:** 3-2-1 kuralı yaygın bir öneridir: 3 kopya, 2 farklı ortam, 1 kopya farklı konumda. Fidye yazılımına karşı en etkili önlemlerden biridir.
- **En az yetki ilkesi:** Kullanıcıya yalnızca işini yapmaya yetecek yetki verilir.
- **Kablosuz güvenlik:** WEP zayıftır; WPA2 ve WPA3 tercih edilmelidir.

:::ornek Örnek 7 — öncüllü soru

I. Gizli bir ileti göndermek isteyen kişi iletiyi alıcının açık anahtarıyla şifreler.

II. AES, açık ve özel anahtar çifti kullanan bir algoritmadır.

III. Sayısal imzanın doğrulanması, gönderenin açık anahtarıyla yapılır.

Yukarıdakilerden hangileri doğrudur?

A) Yalnız I
B) Yalnız III
C) I ve II
D) I ve III
E) I, II ve III
---
**Doğru cevap: D.** I doğrudur: Alıcının açık anahtarıyla şifrelenen iletiyi yalnız alıcının özel anahtarı çözer. II yanlıştır: AES simetrik bir algoritmadır, tek bir gizli anahtar kullanır. III doğrudur: İmza gönderenin özel anahtarıyla üretilir, açık anahtarıyla doğrulanır.
:::

:::ornek Örnek 8 — en uygun önlem
Bir okulun idari sunucusunda, saldırganların çok sayıda parola deneyerek öğretmen hesaplarına girmeye çalıştığı günlük kayıtlarından anlaşılmıştır. Aşağıdakilerden hangisi bu saldırıya karşı en etkili önlem birleşimidir?
A) Ekran koruyucuyu etkinleştirmek ve masaüstü arka planını değiştirmek
B) Hesap kilitleme politikası ile çok etmenli doğrulamayı birlikte uygulamak
C) Sunucunun RAM kapasitesini artırmak
D) Tüm kullanıcılara aynı güçlü parolayı vermek
E) Parolaları açık metin olarak ayrı bir dosyada yedeklemek
---
**Doğru cevap: B.** Kaba kuvvet saldırısında çok sayıda deneme yapılır; belirli sayıda hatalı girişten sonra hesabı geçici kilitlemek denemeleri yavaşlatır, çok etmenli doğrulama ise parola ele geçse bile girişi engeller. Ortak parola ve açık metin saklama güvenliği azaltır; donanım yükseltmesi saldırıyla ilgisizdir.
:::

### Bilişim hukuku

- **5651 sayılı Kanun:** İnternet ortamında yapılan yayınları ve içerik, yer ve erişim sağlayıcıların yükümlülüklerini düzenler.
- **6698 sayılı Kişisel Verilerin Korunması Kanunu (KVKK):** Kişisel verilerin işlenmesine ilişkin ilke ve yükümlülükleri düzenler; okullarda öğrenci verileri de bu kapsamdadır.
- **5846 sayılı Fikir ve Sanat Eserleri Kanunu:** Bilgisayar programları da dahil olmak üzere eser sahipliği haklarını düzenler.
- **Türk Ceza Kanunu:** "Bilişim alanında suçlar" başlığı altında bilişim sistemine izinsiz girme, sistemi engelleme-bozma, verileri yok etme veya değiştirme gibi fiilleri suç olarak tanımlar.

**Sınav ipucu:** Anahtar sorularında önce amacı belirleyin: Gizlilik ise alıcının açık anahtarı, imza ise gönderenin özel anahtarı.

## 9. Özet Tablo

| Kavram | Anahtar bilgi |
|---|---|
| OSI | 7 katman; bit-çerçeve-paket-segment |
| TCP/IP | 4 katman: ağ erişim, internet, taşıma, uygulama |
| Cihazlar | Hub L1, switch L2, router L3 |
| IPv4 / IPv6 / MAC | 32 / 128 / 48 bit |
| Alt ağ | 2³²⁻ⁿ − 2 ana bilgisayar; blok = 256 − maske |
| TCP / UDP | Güvenilir-bağlantılı / hızlı-bağlantısız |
| Protokoller | DNS ad → IP, ARP IP → MAC, DHCP DORA |
| CIA | Gizlilik, bütünlük, erişilebilirlik |
| Zararlılar | Virüs dosya ister, solucan kendi yayılır, Truva atı çoğalmaz |
| Kriptografi | AES simetrik, RSA asimetrik, SHA özet |

:::akilda Akılda kalsın
- Katmanlar aşağıdan: Fiziksel, Veri bağlantı, Ağ, Taşıma, Oturum, Sunum, Uygulama.
- /24 → 254, /25 → 126, /26 → 62, /27 → 30, /28 → 14.
- 22 SSH, 23 Telnet, 25 SMTP, 53 DNS, 80 HTTP, 443 HTTPS.
- İmza = gönderenin özel anahtarı; gizlilik = alıcının açık anahtarı.
- RAID ve antivirüs yedeğin yerini tutmaz; yedek ayrı ortamda tutulur.
:::

## 10. Sınava Hazırlık: Soru Tipleri ve Stratejiler

### Sık karşılaşılan soru tipleri

1. **Katman-işlev-cihaz eşleştirme:** OSI katmanı, veri birimi ve cihaz soruları.
2. **Alt ağ hesapları:** Ağ ve yayın adresi, kullanılabilir adres sayısı, maske dönüşümü, gereksinime göre önek seçimi.
3. **Protokol ve bağlantı noktası:** Eşleştirme ve "hangisi yanlıştır" soruları.
4. **Sorun giderme vakaları:** DNS, DHCP, ağ geçidi sorunlarının belirtilerden çıkarılması.
5. **Güvenlik senaryoları:** Zararlı yazılım ve saldırı türünü belirleme, CIA ilkesini eşleştirme, en uygun önlemi seçme.
6. **Kriptografi:** Anahtar kullanımı, algoritma türleri, özet fonksiyonu özellikleri.
7. **Bilişim hukuku ve etik:** Kanun-konu eşleştirmesi.

### Çözüm stratejileri

- Alt ağ sorularında ikilik çevirmeye girmeden blok büyüklüğü yöntemini kullanın; sonra seçenekleri "ağ adresi blok katı mı, yayın bir sonraki katın bir eksiği mi" diye sınayın.
- Sorun giderme vakalarında "ne çalışıyor" bilgisini kullanarak katmanları alttan üste eleyin.
- Güvenlik senaryolarında anahtar fiili arayın: "yayıldı" (virüs/solucan), "şifreledi" (fidye), "kandırdı" (oltalama/Truva atı), "çökertti" (DoS).
- Kriptografi sorularında amacı (gizlilik mi, imza mı) yazıp anahtarı ona göre seçin.

:::dayanak Kaynak ve dayanak
Bu anlatım, ÖABT Bilişim Teknolojileri Öğretmenliği alan bilgisi kapsamındaki bilgisayar ağları ve bilgi güvenliği konuları esas alınarak; ISO OSI başvuru modeli, IETF tarafından yayımlanan internet protokol standartlarında tanımlanan genel kavramlar ve alandaki ders kitapları doğrultusunda özgün olarak hazırlanmıştır. Kanunlara ilişkin bilgiler 5651, 6698 ve 5846 sayılı kanunların konusuyla sınırlı tutulmuştur; ayrıntılar ve güncel değişiklikler için mevzuatın güncel metni esas alınmalıdır. Kablo uzunluğu gibi teknik değerler standart ve kablo türüne göre değişebilir.
:::
