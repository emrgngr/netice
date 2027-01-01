# Bir uygulamayı Reklam Merkezi'ne bağlama tarifi

Reklam Merkezi (neticeoptik.com/yonetim/merkez) bir kez yüklenen reklamı bütün projelere yazar. Her uygulama kendi
listesini internetten okur, reklamı kendi ekranında gösterir. Çalışan örnek: `berrak/lib/ads/ads.dart` (liste, indirme,
sayaç) ve `berrak/lib/ads/ad_slot.dart` (görünüm). Flutter uygulamaları bu iki dosyayı uyarlayabilir.

## Listeler

`https://raw.githubusercontent.com/emrgngr/netice/reklamlar/reklam/<proje>_reklamlar.json`

| Proje | `<proje>` | Kod harfi | Yerler (`sayfa/bicim`) |
|---|---|---|---|
| Mihman | `mihman` | m | `ana_sayfa/kart`, `rapor/kart`, `yardim/kart`, `ayarlar/serit` |
| Künye | `kunye` | y | aynı dört yer |
| Nizam | `nizam` | z | aynı dört yer |
| Kitabe | `kitabe` | t | aynı dört yer |
| Ekip | `ekip` | e | aynı dört yer |
| Arzıhal | `arzihal` | a | `ana_sayfa/kart`, `sonuc/kart`, `gecmis/kart`, `takip/kart`, `rehber/kart`, `profil/kart` |

Başka bir uygulama için yeni ad, yeni harf ve yer listesi `web-sitesi/yonetim/merkez-cekirdek.js` içindeki `DIS_PROJELER`'e
eklenir. Yer adı ya da sayısı programda değişirse aynı liste de değişmeli.

Dosya ilk reklam yayınlanınca oluşur. O zamana kadar **404 gelir; bu "reklam yok" demektir, hata değildir.**

## Biçim

```json
{
  "surum": 2,
  "ayarlar": { "istatistik": true },
  "reklamlar": [{
    "id": "omabcdefghijmk", "ad": "Kış kampanyası", "tur": "gorsel", "bicim": "kart",
    "dosya": "https://raw.githubusercontent.com/emrgngr/netice/reklamlar/reklam/site_merkez/….jpg",
    "sayfalar": ["ana_sayfa", "rapor"], "aktif": true, "sure": 8, "oncelik": 1,
    "baglanti": "https://…", "dugme": "Hemen incele", "kod": "KIS10",
    "baslangic": "2027-01-05", "bitis": "2027-02-01", "diller": ["tr"], "ulkeler": ["TR"]
  }]
}
```

| Alan | Anlamı |
|---|---|
| `bicim` | `kart` 16:9 (1280×720), `serit` 5:1 (1200×240) |
| `tur` | `gorsel`, `slider` (`gorseller` dizisi, `baglantilar` aynı sırada, `gecis`: kaydir, sol, yakinlas, cevir, dikey), `video` (`dosya` MP4 H.264) |
| `sayfalar` | Gösterileceği sayfalar; boşsa ya da `hepsi` varsa o biçimin bütün yerleri |
| `aktif`, `taslak` | `aktif: false` ya da `taslak: true` gösterilmez |
| `diller`, `ulkeler` | Doluysa uygulama dili **ve** cihazın ülkesi listede olmalı. Ülke bilinmiyorsa gösterilmez |
| `baslangic`, `bitis` | Yerel gün, ikisi de dahil |
| `gunler`, `saat` | 1–7 (Pazartesi 1); `[9, 18]` = 09.00–18.00, bitiş hariç |
| `gunlukSinir`, `oncelik` | Kişi başına günde en çok kaç kez; gösterim payı 1–5 |
| `sure` | Görselin ya da her slaytın saniyesi |
| `videoYerlesim`, `videoOdak`, `videoZemin` | `bulanik`, `doldur`, `renkli`, `uzat`; odak orta, ust, alt, sol, sag |
| `sesli`, `dokununcaSes`, `tekrar` | Video sessiz başlar; `sesli: true` sesli başlatır; `tekrar: false` bir kez oynatır |
| `geriSayim` | `bitis`e bir haftadan az kalınca "Bitmesine 2 gün" |

Bilinmeyen alan yok sayılır; eksik ya da bozuk kayıt yalnız kendisi atlanır. Yalnız `https://` adresleri açılır.

## Davranış

1. Program açıldıktan sonra arka planda, sonra saatte bir okunur. Zaman aşımı 10 saniye. Açılışı ve hiçbir işi bekletmez.
2. Liste ve görseller program klasörüne indirilir, oradan gösterilir; listeden çıkan dosya silinir.
3. **İnternet yoksa** son indirilen reklamlar (tarihi geçmediyse) gösterilir. Hiç indirilmemişse yer kaplamaz; boş kutu,
   hata ya da "bağlanılamadı" yazısı çıkmaz. Kurum ağı bu adresi engelliyorsa da program aynen çalışır.
4. Reklamın üstünde "Reklam" yazar, kapatma düğmesi vardır; kapatılan yer program yeniden açılana dek boş kalır.
5. Ekranda aynı anda en çok bir reklam. Tıklanınca bağlantı tarayıcıda açılır.
6. Satın alınmış Pro lisansta reklam çıkmaz; ücretsiz sürümde ve denemede çıkar (ailenin ortak kuralı).

## Reklam konmayacak yerler

- Kişisel bilgi görünen ekranlar: öğrenci, personel, ziyaretçi, hasta/sağlık, disiplin ve ücret kayıtları.
- Kayıt girme, silme, onay, giriş ve hata ekranları; Mihman'da kapı ekranı; Arzıhal'de yazma ve önizleme.
- Yazdırılan ya da dışarı alınan her belge (PDF, Word, Excel, kart, çizelge).
- Öğrencinin, velinin ya da ziyaretçinin telefonundan açılan kurum ağı sayfaları.

## Sayaç (isteğe bağlı)

`POST https://netice-reklam-sayac.bilgi-7ff.workers.dev/olay`, başlıklar `content-type: application/json` ve
`x-netice-app: netice-app-1`:

```json
{ "olaylar": [{ "gun": "2027-01-05", "reklam": "omabcdefghijmk", "surum": "a", "tur": "g", "n": 3 }] }
```

`gun` UTC gündür, `tur` g (görülme) ya da t (tıklama). Birkaç dakikada bir toplu gönderilir, en çok 200 satır.
Kurum adı, kullanıcı, cihaz kimliği ya da kayıtlardan **hiçbir şey gönderilmez**. `ayarlar.istatistik` `false` ise gönderilmez.

## Yayından önce değişecek sözler

Bu sözler bugün doğru; reklamlı sürüm çıkınca yanlış olur. Sürümle aynı gün değişmeli, daha önce değil.

| Yer | Bugün yazan | Olması gereken |
|---|---|---|
| gizlilik (Mihman ve Nizam), "İnternete giden bilgi" | "Yalnız lisans alınırken ve denetlenirken Microsoft Store'a ya da App Store'a bağlanılır." | Ek: internet varsa tanıtım listesini ve görsellerini indirir; kayıtlardan bilgi gitmez. İndirirken bilgisayarın IP adresini dosyaların durduğu GitHub görür |
| gizlilik (Kitabe ve Künye), "İnternete giden bilgi" | "Kitabe'de kitap ararken yalnızca ISBN numarası gider." | Aynı ek |
| gizlilik (beş program) | "Kullanım istatistiği … toplanmaz." | Sayaç kullanılırsa: "Yalnız tanıtımların toplam görülme ve tıklanma sayısı gönderilir; kim olduğunuz bilinmez." |
| gizlilik (Ekip) | İnternete giden bilgi başlığı yok | Başlık ve aynı ek |
| kurum-yardim, Mihman | "Program internete bağlanıyor mu? Hayır." (bütün diller) | "Çalışmak için gerekmez. İnternet varsa lisansı denetler ve tanıtımları indirir; kayıtlarınız gitmez." |
| kurum-yardim, Künye ve Kitabe | "Yalnız … internet kullanır", "Lisans … bağlanılır" | Tanıtım indirme eklenir |
| kunye.html | "İnternet ne zaman? Yalnız lisans satın alınırken ve denetlenirken Microsoft Store'a bağlanılır" | Tanıtım indirme eklenir |
| kitabe.html | "Dışarı ne gider?" ve "İnternet isteyenler" bölümleri | Tanıtım indirme eklenir |
| Mağaza sayfaları, PDF kılavuzlar, kurum sunumları | "İnternete bağlanmaz" benzeri her cümle | Aynı ek |
| Microsoft Store, App Store, Google Play beyanları | Reklam yok | Reklam var (Play: "Reklam içerir"); veri beyanı sayaçla uyumlu |

Değişmesi gerekmeyenler: "İnternetsiz çalışır", "Günlük işler için internet gerekmez", "Kayıtlarınız bize gelmez". Bunlar
yukarıdaki davranışla doğru kalır. Arzıhal'in güven cümlesi ("Reklam ağı yok · Sizi izleyen reklam yok") de doğru kalır;
"reklamsız" yalnız Pro için söylenir.

Ayrıca: kurum müşterileri satın aldıkları programda reklam beklemez. Duyuruda ve sürüm notunda reklamın nerede çıktığı ve
Pro'da çıkmadığı açıkça yazılmalı.

## Panelde açma

Reklam yerli sürüm kullanıcılara ulaşınca `DIS_PROJELER`'de ilgili satırın son değeri `true` yapılır. O ana kadar panel
projeyi "Hazırlanıyor" gösterir, reklam seçtirmez. Yerlerin ekran görüntüsü gelirse önizlemeye eklenir.
