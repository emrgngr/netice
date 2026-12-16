# Yazar görevi: Netice Sınav ülke sınavı dersi (u_*)

Netice Sınav dünyanın her yerindeki öğrencilere kendi ülkelerinin sınavlarını da sunuyor (arayüz 15 dilde).
Bazı ülke sınavları listede "İçerik yakında" görünüyor; sen bunlardan birinin dersini yazıyorsun.

Önce şu iki dosyayı OKU, kuralları aynen geçerlidir:
1. `tool/icerik/YAZAR_BRIEF.md` — dosya biçimi, denetimler, yazma yöntemi, yasaklar (uret.py çalıştırma, git kullanma,
   başka dosyaya dokunma; birden çok yazar paralel çalışıyor).
2. `tool/icerik/ULUSLARARASI_BRIEF.md` — içerik SINAVIN DİLİNDE yazılır; kutu anahtar sözcükleri değişmez, başlıkları o dilde;
   telif ve doğruluk; 5 şık uyarlaması.
Aşağıdakiler bu görev için ek ya da farklı kurallardır.

## Dil
- Görevde yazan dilde yaz (ör. Rusça, Arapça, Çince basitleştirilmiş, Japonca, Korece, Endonezce, Azerbaycan Türkçesi
  Latin alfabesiyle, Portekizce (Brezilya), İspanyolca (Latin Amerika), İtalyanca, Fransızca, Almanca, İngilizce).
  O ülkenin öğrencisinin okulda gördüğü terimleri ve yazım kurallarını kullan; Türkçe kelime ya da Türkçe açıklama YOK.
- Kutu başlıklarını o dilde yaz (ör. Rusça `:::ornek Пример 3 — ...`, `:::dikkat Внимание`, `:::akilda Запомните`,
  `:::dayanak Источники`; Arapça `:::ornek مثال 3`, Çince `:::ornek 例题3`). Bölüm sonu ipucu cümlesi de o dilde
  ("Совет к экзамену:", "نصيحة للامتحان:", "考试提示：" gibi).
- Ders adı (`name`) o dilde, sonunda sınav adı olabilir (ör. "Физика (ЕГЭ)").

## Sınava uygunluk
- Yazmadan önce WebSearch / WebFetch ile sınavın GÜNCEL resmî biçimini ve konu listesini (müfredat/kodifikator/syllabus)
  kontrol et. Konu seçimini ve soru tarzını resmî konu listesine göre yap. Emin olmadığın sayı/süreyi/tarihi yazma.
- Resmî ya da çıkmış soruları, resmî metinleri KOPYALAMA, uyarlama da; tüm sorular ve metinler özgün.
- Vatandaşlık ve sürücü sınavlarında resmî soru havuzu kopyalanmaz; konuyu öğreten özgün sorular yaz.
- Hukuk/vatandaşlık konularında kuralı güncel resmî metinden doğrula ve "k" alanına dayanağı yaz (ör. "Grundgesetz Art. 20").

## Miktar
- Her konu: 30–35 soru (l: 1/2/3 yaklaşık eşit, gerekçeli açıklama 200–500 karakter), 8–10 mustKnow, 6 hap kartı,
  7–9 özet parçası.
- Anlatım: en az 1.800 kelime (hedef 2.500), en az 8 çözümlü `:::ornek`, en az 2 `:::dikkat`, özet tablo,
  "akılda kalsın" kutusu, sonda soru tipleri ve stratejiler bölümü, `:::dayanak`.
  (Çince/Japoncada denetim iki karakteri bir kelime sayar.)
- Matematik/fen sorularında her soruyu kendin çöz; cevap ile açıklamadaki sonuç birebir tutsun.
  Formülleri düz metinle yaz (x^2, √, π, ·, ≤ kullanılabilir; LaTeX yok).
- Konu kimlikleri görevde verilen önekle başlasın; hap kimliği de (`h_<önek>_...`). Başka derslerle çakışmasın.

## Denetim
```
cd /home/claude/netice/sinav
python3 tool/icerik/ders_denetle.py content/kaynak/<ders_id>.json
python3 tool/icerik/anlatim_denetle.py <konu_id_1> <konu_id_2> ...
```
İkisi de hatasız geçmeli. Bitince YAZAR_BRIEF'teki kısa raporu ver.
