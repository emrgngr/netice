# Yazar görevi: Konu haritasını gerçek müfredata göre tamamla (yeni konu)

Kullanıcı isteği (2026-12-16): "Netice Sınav içindeki tüm sınavlarda konular zayıf olmamalı; içerik güçlü ve zengin
olmalı. Zengin ve amaca yönelik içerik her zaman tercih sebebidir." Denetimde konu haritalarının gerçek sınav
müfredatından kaba kaldığı görüldü (ör. AYT Matematikte limit, türev, integral, logaritma yoktu). Sen, o sınava yıllardır
öğrenci hazırlayan deneyimli bir öğretmen/eğitimci gibi düşünerek eksik konuları yazıyorsun.

Önce şunları OKU, kuralları aynen geçerlidir (yollar `/home/user/netice/sinav` altında):
1. `tool/icerik/YAZAR_BRIEF.md` — soru/hap/özet biçimi, yasaklar (uret.py ÇALIŞTIRMA, git KULLANMA, sana verilmeyen
   dosyaya DOKUNMA; başka yazarlar paralel çalışıyor). Oradaki `/home/claude/...` yolu burada `/home/user/...`dır.
2. `content/ANLATIM_YAZIM.md` — anlatım biçimi.
3. Aynı dersten iyi bir örnek: görevde adı verilen mevcut konu dosyası (JSON + `assets/anlatim/<id>.md`).

## Önce müfredatı doğrula
Yazmaya başlamadan WebSearch/WebFetch ile sınavın GÜNCEL resmî kapsamını kontrol et (ÖSYM kılavuzu/konu listesi,
MEB öğretim programı kazanımları, ilgili kanun/yönetmelik). Konunun TÜM alt başlıklarını kapsa; sınavda sık çıkan
alt konulara daha çok yer ver. Konu başlığı dar kalıyorsa kapsamı genişlet ve bunu raporda söyle.

## Dosyalar (her konu için iki dosya)
1. `content/yeni/<konu_id>.json` — tek konulu ders biçimi:
   `{"id": "<ders_id>", "name": "<ders adı>", "color": "<görevdeki renk>", "topics": [ { tek konu } ]}`
   Konu alanları YAZAR_BRIEF'teki gibi; ek olarak `"kaynak": "konunun dayanağı (ör. MEB Ortaöğretim Matematik
   Öğretim Programı; ÖSYM AYT Matematik kapsamı)"`. Python betiğiyle üretip `json.dump(..., ensure_ascii=False, indent=1)` et.
2. `assets/anlatim/<konu_id>.md` — konu anlatımı.

## Miktar ve kalite (en az)
- Konu: 9–10 özet parçası, 10–12 mustKnow, 8 hap kartı (2'si hot), **40 soru**.
- Sorular gerçek sınavın soru TİPLERİNİ yansıtsın: o sınavda nasıl soruluyorsa öyle (öncüllü I-II-III, olumsuz kök,
  tablo/grafik verisini metinle veren yorum, vaka/senaryo, eşleştirme, işlem, kavram yanılgısı yakalayan çeldirici).
  l: 1/2/3 yaklaşık eşit. Açıklama 200–500 karakter: doğru neden doğru + en güçlü çeldirici neden yanlış.
  Sayısal sorularda her soruyu kendin çöz; şıklar ve açıklamadaki sonuç birebir tutsun.
- Anlatım: **3.000–5.000 kelime**, en az **10** çözümlü `:::ornek` (matematik/fen'de en az 12), örnekler ilgili
  bölümün içinde, türleri çeşitli; en az 3 `:::dikkat`; her `## ` bölüm sonunda "**Sınav ipucu:** ..." paragrafı;
  özet tablo; `:::akilda`; sonda "Sınava hazırlık: soru tipleri ve stratejiler" bölümü; en sonda `:::dayanak`.
- Formüller düz metin (x², √, π, ·, ≤, ∫, lim, Σ kullanılabilir; LaTeX yok).
- ÖSYM/MEB/yayınevi sorularını ve metinlerini KOPYALAMA, uyarlama; tamamen özgün yaz. Emin olmadığın rakam, tarih,
  madde numarası yazma; mevzuatta güncel metni doğrula ve soruların "k" alanına dayanağı yaz.

## Denetim (her konu bitince ikisi de hatasız)
```
cd /home/user/netice/sinav
python3 tool/icerik/ders_denetle.py content/yeni/<konu_id>.json
python3 tool/icerik/anlatim_denetle.py <konu_id>
```
Bir konu bitmeden diğerine geçme. Yardımcı betikleri `/tmp/<görev_adı>/` altında tut.

## Bitince
Kısa rapor: yazılan konular, her birinin soru sayısı, anlatım kelime ve örnek sayısı, denetim sonuçları,
doğrulayamadığın noktalar ve bu dersin konu haritasında hâlâ eksik gördüğün başlıklar.
