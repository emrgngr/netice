# Görev: Sınav sınav güncel müfredat haritası (konu listesi + mevcut içerikle karşılaştırma)

Kullanıcı isteği (2026-12-16): "Netice Sınav içindeki tüm sınavları ayrı ayrı güncel müfredatlarına göre konularını
çıkart; konuları profesyonel, akademik, sınava yönelik eğitim veren bir eğitimci gibi düşünerek yaz; konulara hap bilgi
ve bol sayıda çözümlü soru yaz." Bu görev ilk adım: HARİTA. İçerik yazmıyorsun.

Girdi: `/tmp/harita/mevcut.json` — uygulamadaki sınavlar (`exams`: id, name, group, subjects) ve dersler
(`subjects`: ders → konular [id, title, soru sayısı]). `_kpss` = tarih, cografya, vatandaslik, turkce, matematik.
Konu anlatımları `/home/user/netice/sinav/assets/anlatim/<konu_id>.md` (gerekirse bakarak kapsamını anla).

Yapacağın: Sana verilen HER sınav için
1. WebSearch/WebFetch ile GÜNCEL resmî kapsamı bul (ÖSYM kılavuzu ve sınav konu listeleri, MEB öğretim programı
   kazanımları, kurumun yönetmeliği; yabancı sınavlarda resmî syllabus/content outline). Sınavın yapısını yaz
   (testler, soru sayısı, süre) yalnız doğrulayabildiysen. Bulamadığında ikincil kaynağı açıkça "ikincil" diye işaretle.
2. Profesyonel bir sınav eğitimcisinin konu listesini çıkar: ders → ünite/konu → alt konular. Konu ayrıntısı, bir
   konu anlatımı + 40 soruluk bir uygulama konusuna denk gelecek büyüklükte olsun (çok geniş başlığı böl, çok küçükleri
   birleştir). Sınavdaki ağırlığını (yüksek/orta/düşük) ver.
3. Her konuyu mevcut konularla eşleştir: `mevcut` = karşılayan konu kimlikleri; `durum`:
   `tam` (mevcut konu bu kapsamı ve düzeyi karşılıyor), `zayif` (var ama kapsam/düzey eksik ya da başka konuya sıkışmış),
   `eksik` (hiç yok). Düzey uyumsuzluğunu da yakala (ör. 8. sınıf sınavında lise konusu, lise sınavında ÖABT konusu).
4. Önerilen yeni konular için konu kimliği öner (önek kuralı: ders kısaltması_konu, ör. `ayt_fiz_cembersel`,
   `kpssa_iktisat_mikro`), sınava özgü yeni ders gerekiyorsa ders kimliği öner (ör. `fizik_ayt`, `iktisat`).

Çıktı: `/tmp/harita/<görev_adı>.json` — liste:
```
[{"exam_id": "...", "exam_name": "...", "kaynak": ["resmî/ikincil URL ve adı"], "yapi": "testler, soru, süre (doğrulandıysa)",
  "konular": [{"ders": "Matematik", "konu": "Türev", "alt": ["...", "..."], "agirlik": "yüksek",
               "mevcut": ["ayt_turev"], "durum": "tam|zayif|eksik", "oneri_id": "ayt_turev", "oneri_ders": "matematik_ayt", "not": "..."}]}]
```
Aynı içerikli sınavlarda (ör. KPSS lisans/önlisans/ortaöğretim) farkları "not" alanında yaz; tekrar etme ama her
sınav kendi kaydına sahip olsun (konular aynıysa `"ayni": "<exam_id>"` ve yalnız farkları ver).
Dosyaya, dizine yalnız kendi çıktın için yaz; başka dosyaya dokunma; git kullanma.

Bitince kısa rapor: sınav başına toplam konu / tam / zayıf / eksik sayısı ve en kritik 5 eksik.
