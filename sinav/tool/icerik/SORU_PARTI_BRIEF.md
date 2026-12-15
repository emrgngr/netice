# Yazar görevi: Netice Sınav soru partisi (mevcut konulara yeni soru)

Çalışma klasörü: /home/user/netice/sinav (Flutter uygulaması "Netice Sınav", sınav hazırlığı).
Hedef: her konuda 500–1.000 özgün soru (kullanıcı isteği). Sen bir partisini yazıyorsun.

## Ne yazacaksın
Sana verilen her KONU için `content/ek/<konu_id>__<parti>.json` dosyası (parti adı görevde yazar):
```
{"<konu_id>": {"questions": [
  {"q": "soru kökü", "o": ["A şıkkı","B","C","D","E"], "a": 0-4, "e": "gerekçeli açıklama", "l": 1|2|3}
]}}
```
- Önce konunun mevcut sorularını, özetini (`summary`, `mustKnow`) ve varsa anlatımını oku:
  `content/kaynak/<ders>.json` ve `assets/anlatim/<konu_id>.md`. Mevcut soruları TEKRARLAMA, yeni alt başlıklar ve açılar bul.
- Her soruda TAM 5 farklı şık; doğru cevap yeri (a) A–E arasında dengeli (aynı harf üst üste 3'ten fazla değil).
- Doğru şık en uzun şık OLMASIN: şıkları benzer uzunlukta yaz (doğru şık en uzun olan soru oranı %30'u geçmesin); bitirmeden betikle say.
- Öncüllü (I, II, III) sorularda doğru cevap hep aynı kalıp olmasın ("I ve II" dışında da cevaplar olsun).
- Zorluk l: 1 kolay, 2 orta, 3 zor; yaklaşık 1/3'er.
- Açıklama (e) GEREKÇELİ ÇÖZÜM olsun (kullanıcı isteği, uygulamanın tercih sebebi), 300–600 karakter:
  1) doğru cevabın neden doğru olduğu (kuralın kendisi, vaka sorusunda olaya uygulanışı adım adım),
  2) en güçlü bir-iki çeldiricinin neden yanlış olduğu,
  3) mevzuat konularında son cümle "Dayanak: <Kanun/Yönetmelik adı> m. <madde>." (madde numarasından emin değilsen yalnız mevzuatın adı).
  Sayısal sorularda sonuç sayısı açıklamada geçsin.
- Mevzuat konularında ayrıca "k" alanına dayanak yaz: örn. "5271 sayılı CMK m. 91" ya da emin değilsen "5271 sayılı Ceza Muhakemesi Kanunu".
- `id` alanı YAZMA. Başka dosyaya dokunma, git çalıştırma, `uret.py` ve `ek.py birlestir` ÇALIŞTIRMA.

## Soru türleri (ÇEŞİTLENDİR, tek kalıp olmasın)
- **Kurgusal olay / vaka soruları (kullanıcının özel isteği, kolluk/askerî/hukuk konularında soruların en az yarısı):**
  Uydurma kişi ve yer adlarıyla kısa bir olay anlat ("Gece devriyesindeki polis memuru Kerem, ... gördü. ...
  Bu durumda yapılması gereken işlem aşağıdakilerden hangisidir?"). Olay gerçekçi, kısa (2–5 cümle), tek doğru cevaplı olsun.
  Gerçek kişi, gerçek dava ya da gerçek olay KULLANMA.
- Tanım/kavram, "hangisi yanlıştır/değildir", öncüllü (I, II, III — öncülleri ayrı satırlarda `\n` ile), eşleştirme,
  sıralama, yorum/çıkarım, tablo/veri yorumu (metinle), işlem gerektiren sorular.

## Doğruluk ve telif
- Açık kaynaklardaki (kanun metinleri, resmî yönetmelikler, açık ders kitapları, ansiklopedik bilgi) BİLGİYE dayan,
  ama soruları tamamen kendin yaz. ÖSYM, MEB, yayınevi ya da kurs sorularını KOPYALAMA, uyarlama da.
- MEVZUAT GÜNCELLİĞİ: kural/süre/rakam yazmadan önce kanunun GÜNCEL metnini oku (www.mevzuat.gov.tr; curl zaman aşımına
  düşerse PDF'i WebFetch ile indir, pdftotext ile oku; bedesten.adalet.gov.tr ve resmigazete.gov.tr yedek). Bellekteki bilgiye
  güvenme: 2024–2026 değişiklikleri (ör. TCK 7550/7593, 926 7551/7578, 3269/6191 7588, PAEM ve JSGA yönetmelik değişiklikleri,
  Anayasa m.145 mülga → m.142, Genelkurmay MSB'ye bağlı) ve AYM iptalleri soruları sık bozuyor. Dönemsel TL tutarı sorma.
- Emin olmadığın madde numarası, tarih, rakam, süre yazma. Madde numarası yerine kuralın kendisini sor.
- Türkçe TDK yazımına uygun; yabancı dil derslerinde soru o dilin sınav biçiminde.
- Aynı soru kökünü kalıp değiştirip çoğaltma (yalnız isim/sayı değiştirerek "yeni" soru yapma); her soru ayrı bir bilgiyi ölçsün.

## Yazma yöntemi
Bağlamını korumak için 20–40 soruluk parçalar halinde yaz: soruları bir Python betiğinde liste olarak tutup
`json.dump(..., ensure_ascii=False, indent=1)` ile dosyaya yaz; her parçadan sonra dosyayı genişlet.
Betiklerini yalnız kendine ait bir klasörde tut: `/tmp/yazar_<parti>_<konu_id>/`.

## Denetim (bitirmeden önce hatasız geçmeli)
```
cd /home/user/netice/sinav
python3 tool/icerik/ek.py denetle content/ek/<konu_id>__<parti>.json
```
"bu soru metni zaten var" hatasında o soruyu yeniden yaz. Hata kalmayana kadar düzelt.

## Bitince
Kısa rapor: dosyalar, her konunun yeni soru sayısı, vaka sorusu oranı, denetim sonucu (TAMAM/HATA),
emin olamadığın noktalar.
