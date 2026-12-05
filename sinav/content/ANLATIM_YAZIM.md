# Konu anlatımı yazım kılavuzu

Her konunun ayrıntılı anlatımı `sinav/assets/anlatim/<konu_kimliği>.md` dosyasındadır
(konu kimliği `content/kaynak/<ders>.json` içindeki `topics[].id`). Dosya varsa uygulama
konuyu "Konu anlatımı" sekmesiyle açar; eski kısa özet "Kısa özet" sekmesinde kalır.
Örnek: `assets/anlatim/islamiyet_oncesi.md`.

## Biçim (yalnız bunlar desteklenir)
- `## 1. Bölüm başlığı` — içindekilerde görünür (numaralandır). `### Alt başlık`.
- Paragraf: boş satırla ayrılan düz metin. Satır içi `**kalın**`, `*eğik*`.
- `- madde`, `1. madde` listeleri.
- Tablo: `| Başlık | Başlık |` + `|---|---|` + satırlar. 2–3 sütun ideal (telefonda dar).
- Kutular (`:::tür Başlık` … `:::`):
  - `:::bilgi` (giriş "Bu konuda neler öğreneceksiniz?", Biliyor muydunuz?)
  - `:::ornek Örnek N — tür` soru; `A) …` … `E) …` şıkları ayrı satırlarda; sonra tek başına `---` satırı, ardından çözüm (çözüm "Çözümü göster" düğmesinin arkasında). Açık uçlu örnekte şık olmayabilir.
  - `:::dikkat Sık yapılan hata`, `:::akilda Akılda kalsın`, `:::dayanak Kaynak ve dayanak` (en sonda).
- Başka Markdown (görsel, bağlantı, kod, iç içe liste, `>` alıntı, `#` tek başlık) kullanma.

## İçerik standardı
- Akademik ama anlaşılır eğitim dili; 2.500–4.500 kelime (dil derslerinde örnek cümle ağırlıklı olabilir).
- Yapı: bilgi kutusu (kazanımlar) → kavramlar/tanımlar → alt konular tek tek, ayrıntılı açıklama →
  en az 5 çözümlü örnek (çoğu 5 şıklı, sınav tarzı, çözüm gerekçeli; şıkları neden yanlış açıkla) →
  en az 2 "dikkat" kutusu (sık hatalar/karıştırılanlar) → özet tablo → "Akılda kalsın" →
  "Sınava hazırlık: soru tipleri ve stratejiler" → dayanak kutusu.
- Konu başlığının MEB/ÖSYM kapsamındaki TÜM alt konularını kapsa; konu dar başlıklıysa ilgili kapsamı genişlet.
- Matematik/fen: kurallar + formüller düz metinle (ör. `a² − b² = (a − b)(a + b)`, üst simge karakterleri kullan), adım adım çözümler, en az 8 örnek.
- Dil dersleri: kural açıklaması Türkçe, örnek cümleler hedef dilde + Türkçe çevirisi.
- Mevzuat (Anayasa, kanunlar): madde numarası ver, değişebilecek bilgide dayanağı yaz (ör. "2709 sayılı Anayasa m. 104").
- ÖSYM/MEB/yayınevi metnini KOPYALAMA, özgün yaz. Emin olmadığın rakam/tarih/madde yazma;
  tartışmalı bilgide "kaynaklara göre farklılık gösterir" de.
- Türkçe yazım: TDK kurallarına uy (ki/de ayrımı, büyük harf, kesme işareti).
