# Yazar görevi: Netice Sınav uluslararası sınav dersi

Önce `tool/icerik/YAZAR_BRIEF.md` dosyasını OKU: dosya biçimi, denetimler, dosya yazma yöntemi ve
yasaklar (uret.py çalıştırma, git kullanma, başka dosyaya dokunma) aynen geçerlidir. Aşağıdakiler
bu görev için FARKLI olan kurallardır ve YAZAR_BRIEF'teki çelişen maddelerin yerine geçer.

## Dil
- Netice Sınav artık dünyanın her yerindeki kullanıcılara uluslararası sınavlar da sunuyor
  (arayüz 15 dilde). Uluslararası sınav içeriği SINAVIN DİLİNDE yazılır:
  IELTS, TOEFL, SAT, ACT, GRE, GMAT → İngilizce (akademik, açık, ana dili İngilizce olmayan adayın anlayacağı düzeyde);
  Goethe / TestDaF / telc / DSH / ÖSD → Almanca (açıklamalar anlaşılır B2 Almancası; zor terimlerde parantez içinde kısa İngilizce karşılık olabilir).
- Konu başlığı, özet, mustKnow, hap kartları, soru kökleri, şıklar, açıklamalar ve konu anlatımı (.md) baştan sona o dilde.
  Türkçe çeviri YOK (YAZAR_BRIEF'teki "Türkçeden çeviri" ve "TDK" maddeleri bu görevde geçersiz).
- Anlatım dosyasındaki kutu ANAHTAR SÖZCÜKLERİ değişmez (`:::ornek`, `:::dikkat`, `:::bilgi`, `:::akilda`, `:::dayanak`),
  ama kutu başlıkları sınavın dilinde yazılır: `:::ornek Example 3 — Sentence Equivalence`, `:::dikkat Common trap`,
  `:::bilgi What you will learn`, `:::akilda Key takeaways`, `:::dayanak Sources and references`
  (Almancada `Beispiel 3 — ...`, `Achtung`, `Das lernen Sie`, `Merke`, `Quellen`). Bölüm sonu ipucu: "Exam tip:" / "Prüfungstipp:".

## Telif ve doğruluk
- ETS, College Board, ACT, GMAC, IDP/British Council/Cambridge, Goethe-Institut, g.a.s.t. (TestDaF) vb. kurumların
  resmî sorularını, okuma metinlerini, örnek cevaplarını, band tanımlarını KELİMESİ KELİMESİNE KOPYALAMA. Tüm sorular ve metinler özgün.
  Puanlama ölçütlerini kendi cümlelerinle özetle.
- Sınav biçimleri son yıllarda değişti (ör. TOEFL iBT Ocak 2026 yeni biçim ve 1–6 puan ölçeği, dijital SAT, kısa GRE,
  GMAT Focus Edition, dijital TestDaF). Biçim hakkında yazmadan önce WebSearch / WebFetch ile resmî siteden güncel bilgiyi
  kontrol et (ets.org, collegeboard.org, mba.com, ielts.org, goethe.de, testdaf.de). Emin olmadığın sayı/süreyi yazma;
  "check the current official guide" de. Dayanak kutusunda resmî kaynakların ADLARINI ver (bağlantı biçimi kullanma).

## Uygulamaya uyum
- Uygulama her soruda TAM 5 şık (A–E) ister. Resmî sınavda 4 şık olan soru tiplerinde (SAT, TOEFL, IELTS) 5. şıkkı da
  inandırıcı bir çeldirici olarak yaz. Açık uçlu görevler (Writing, Speaking, IELTS form/note completion, GRE Numeric Entry,
  Quantitative Comparison) 5 şıklı çoktan seçmeliye uyarlanır: ör. "Which response best completes the note?",
  "Which statement about Quantity A and Quantity B is true?" (A) A is greater (B) B is greater (C) equal (D) cannot be determined
  (E) uygun beşinci şık, ör. "A is exactly twice B" gibi denetlenebilir bir ifade), "Which sentence would score highest
  for Task Response?", "Which is the best way to organise this paragraph?".
- Dinleme bölümleri: uygulama ses çalmaz; dinleme sorularında kısa bir "Transcript:" metni (konuşma dökümü) ver ve
  stratejiyi öğret (anahtar kelime, eş anlamlı ifade, tuzak). Konuşma bölümünde örnek cevaplar ve değerlendirme.
- Her konuda 30–35 soru (l: 1/2/3 yaklaşık eşit), 8–10 mustKnow, 6 hap kartı, 7–9 özet parçası.
- Anlatım: dil/sözel derslerinde en az 1.800 kelime (hedef 2.500+), sayısal derslerde (sat_math, quant) en az 2.500;
  en az 10 çözümlü `:::ornek` (çeşitli soru tipleri), en az 2 `:::dikkat`, özet tablo, "Akılda kalsın", sonda
  "Question types and strategies" bölümü ve `:::dayanak`.
- Matematikte cevap ile açıklamadaki sonuç birebir tutmalı (uret.py sayısal uyumu denetler); her soruyu kendin çöz ve doğrula.
- Konu ve hap kimlikleri ders önekiyle başlasın (ör. `ielts_reading`, hap `h_ielts_r_1`); başka derslerle çakışmasın.
