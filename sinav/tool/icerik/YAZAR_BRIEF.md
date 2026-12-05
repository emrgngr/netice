# Yazar görevi: Netice Sınav yeni ders içeriği

Çalışma klasörü: /home/claude/netice/sinav (Flutter uygulaması "Netice Sınav", Türk öğrenciler için sınav hazırlığı).
Sana verilen her DERS için iki tür dosya yazacaksın. Başka hiçbir dosyaya dokunma; git komutu çalıştırma;
`tool/icerik/uret.py`'yi ASLA çalıştırma (ortak dosyaları siler, başka yazarlar paralel çalışıyor).

## 1. Ders dosyası: `content/kaynak/<ders_id>.json`
Örnek: `content/kaynak/fizik.json` (alan dersi), `content/kaynak/bulgarca.json` (dil dersi). Önce birine göz at.

```
{"id": "<ders_id>", "name": "<Görünen ad>", "color": "0xFFRRGGBB",
 "topics": [ {"id": "<konu_id>", "title": "...", "minutes": 6,
   "summary": [["Alt başlık", "2–4 cümlelik yoğun açıklama"], ... 7–9 parça],
   "mustKnow": ["kısa kesin bilgi", ... 8–10 madde],
   "haps": [{"f": "soru/ön yüz", "b": "cevap/arka yüz", "hot": true?}, ... 6 kart, 1–2 tanesi hot],
   "questions": [{"q": "soru kökü", "o": ["A","B","C","D","E"], "a": 0-4, "e": "gerekçeli açıklama: doğru neden doğru, çeldiriciler neden yanlış", "l": 1|2|3}, ...]
 } ] }
```
- Her soruda TAM 5 farklı şık; doğru cevap yeri (a) A–E arasında dengeli dağılsın (aynı harf üst üste 3'ten fazla olmasın).
- Zorluk l: 1 kolay, 2 orta, 3 zor; yaklaşık 1/3'er.
- Soru metinleri hem kendi içinde hem diğer derslerle birebir aynı olmasın (kökü özgün yaz).
- ÖSYM/MEB/yayınevi sorularını KOPYALAMA; tamamen özgün yaz. Emin olmadığın rakam, tarih, madde numarası yazma.
- Türkçe metinler TDK yazımına uygun olsun. Renk diğer derslerinkinden farklı, koyu-orta tonlu bir renk seç.
- JSON geçerli olmalı (UTF-8, `ensure_ascii=False` ile yazmak en kolayı: içeriği Python betiğiyle üretip json.dump et).

## 2. Konu anlatımı: `assets/anlatim/<konu_id>.md` (her konu için bir dosya)
Biçim ve standart: `content/ANLATIM_YAZIM.md` (mutlaka oku). Örnek: `assets/anlatim/bg_gramer.md`, `assets/anlatim/fiz_madde_ozellik.md`.
- Alan konularında 2.500–4.500 kelime; dil derslerinde en az 1.800 kelime (hedef 2.500+).
- En az 5 çözümlü örnek (`:::ornek` içinde A)–E) ayrı satırlarda, sonra tek başına `---`, sonra çözüm),
  en az 2 `:::dikkat`, en az 3 `## ` bölüm, en sonda `:::dayanak` kutusu. Kutular `:::` ile kapanır, iç içe kutu yok.
- Desteklenmeyen biçim kullanma (`>`, `####`, görsel, kod bloğu, bağlantı).

## Kalite beklentisi (kullanıcının özel isteği)
Kullanıcı: "Yabancı diller ve tüm konular akademik bir dille ancak amaca yönelik sınava hazırlık şeklinde detaylı ve bol
örnekli olmalı; örnekleri çeşitlendir; kullanıcılar bu uygulamayı tercih etmeli."
- Anlatım akademik ve doğru, ama ders kitabı gibi değil: her bölüm "sınavda bu nasıl sorulur" bakışıyla yazılsın.
- BOL ÖRNEK: her konuda en az 8 çözümlü `:::ornek` (dil derslerinde 10+). Ayrıca bölüm içinde metin arasına örnek cümle/tablo serpiştir.
- Örnek türlerini ÇEŞİTLENDİR, aynı kalıbı tekrarlama. Dil dersleri için: boşluk doldurma, eş anlamlı kelime, cümle tamamlama,
  Türkçeden hedef dile ve hedef dilden Türkçeye çeviri, paragraf tamamlama, anlamca bozan cümle, diyalog tamamlama, ek/edat seçimi.
  Alan dersleri için: tanım, kavram eşleştirme, vaka/sınıf senaryosu, "hangisi yanlıştır/değildir", öncüllü (I-II-III) sorular,
  kuram-kuramcı eşleştirme, yorum/çıkarım, grafik-tablo yorumu (metinle), işlem gerektiren sorular.
- Testteki 30–40 soru da aynı çeşitlilikte olsun (yalnız bir kalıp değil). Açıklamalar öğretici olsun.
- Her bölümün sonunda kısa "Sınav ipucu" cümlesi; sonda soru tipleri ve çözüm stratejileri bölümü.

## Denetim (bitirmeden önce ikisi de hatasız geçmeli)
```
cd /home/claude/netice/sinav
python3 tool/icerik/ders_denetle.py content/kaynak/<ders_id>.json
python3 tool/icerik/anlatim_denetle.py <konu_id_1> <konu_id_2> ...
```
`anlatim_denetle.py` konu kimliğini `content/kaynak/*.json`'dan tanır; önce JSON'u yaz.
Hata varsa düzelt ve tekrar çalıştır.

## Uzun dosyaları yazma yöntemi
Bağlamını korumak için her konuyu ayrı ayrı yaz: önce JSON'un konusunu bir Python betiğiyle (scratch klasöründe)
oluşturup dosyaya ekle, sonra o konunun anlatımını Write ile yaz. Bir konu bitmeden diğerine geçme.

## Bitince
Kısa rapor ver: yazdığın dosyalar, her konunun soru sayısı ve kelime sayısı, iki denetimin sonucu
(TAMAM/HATA), içerikte emin olamadığın noktalar.

Yardımcı betikleri scratchpad içinde YALNIZ KENDİNE ait, benzersiz adlı bir alt klasörde tut (ör. scratchpad/<görev_adı>/); başka ajanlar aynı klasörü kullanıyor.
