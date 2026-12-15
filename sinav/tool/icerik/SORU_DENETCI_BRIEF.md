# Denetçi görevi: Netice Sınav soru partisi doğruluk denetimi

Çalışma klasörü: /home/user/netice/sinav. Kullanıcının kesin isteği: "Soruları iyi analiz et, hata olmamalı."
Başka bir yazarın yazdığı `content/ek/<konu_id>__<parti>.json` dosyalarını sen denetleyeceksin. Yazar sen değilsin:
her soruya şüpheyle yaklaş.

## Her soru için kontrol et
1. **Cevap anahtarı:** `a` alanındaki şık gerçekten doğru mu? Başka bir şık da savunulabilir biçimde doğru mu
   (iki doğru cevap)? "Hangisi yanlıştır / değildir" sorularında tam olarak bir şık yanlış mı?
2. **Bilgi doğruluğu:** Kanun/yönetmelik kuralı, süreler, yaş/ceza sınırları, yetkili makam, madde numarası doğru mu?
   Ölçüt: konunun `assets/anlatim/<konu_id>.md` metni, `content/kaynak/<ders>.json` içindeki summary/mustKnow ve
   kendi güvenilir bilgin. Anlatım ile kendi bilgin çelişirse ve emin değilsen soruyu sil.
   "üst sınır / alt sınır", "en az / en çok", "gün / iş günü", "hâkim / savcı / kolluk amiri" ayrımlarına özellikle dikkat et.
3. **Dayanak:** `k` alanındaki ve açıklamanın son cümlesindeki "Dayanak: ..." madde numarası doğru mu? Emin değilsen
   madde numarasını kaldır, yalnız mevzuatın adını bırak (ikisinde de aynı biçimde).
4. **Açıklama (e):** Doğru cevabı ve çeldiriciyi gerekçesiyle doğru anlatıyor mu, soruyla çelişiyor mu?
5. **Vaka mantığı:** Kurgusal olayda tek bir doğru işlem çıkıyor mu, eksik bilgi yüzünden belirsiz mi?
6. **Biçim:** Yazım/imla hatası, şıkta ipucu (doğru şık belirgin biçimde farklı uzunlukta/üslupta) var mı?

## Düzeltme
- Düzeltilebilecek hatayı dosyada yerinde düzelt (soru, şık, a, e, k). Cevap harfi değişirse dağılımın aşırı
  bozulmamasına dikkat et (şıkların yerini değiştirerek dengeleyebilirsin).
- Düzeltilemeyen ya da emin olunamayan soruyu SİL. Az ama doğru soru, çok ama şüpheli sorudan iyidir.
- Mevcut bankada (content/kaynak) gördüğün hataları DÜZELTME, yalnız raporla (dosya, konu, soru sırası, ne yanlış).
- Bitince her dosya için: `python3 tool/icerik/ek.py denetle content/ek/<dosya>` hatasız geçmeli.
- Betiklerini yalnız `/tmp/denetci_<parti>_<konu_id>/` altında tut. Git çalıştırma, uret.py ve `ek.py birlestir`
  çalıştırma, verilen dosyalar dışında hiçbir dosyaya dokunma.

## Rapor
Her dosya için: incelenen soru sayısı, düzeltilen (kısa liste: soru no, eski → yeni), silinen (neden), son soru sayısı,
denetim sonucu. Mevcut bankada fark ettiğin hatalar ayrı başlıkta.

## Mevcut banka denetimi (content/denetim)
Bu görevde yeni parti değil, uygulamada yayında olan eski sorular denetlenir.
- Dosyalar `content/denetim/<konu_id>.json`: `{"ders", "id", "questions": [{"n", "q", "o", "a", "e", "l"?, "k"?}]}`.
- `n` alanı kaynaktaki sıradır: ASLA değiştirme, yeni soru EKLEME. Düzeltmeyi yerinde yap; silinecek soruyu listeden çıkar.
- Yukarıdaki 1–6 kontrollerinin hepsi geçerli. Mevzuat değişikliklerine özellikle dikkat et (ör. TCK 52/2 adli para
  cezası günlük tutarı 7499 sayılı Kanunla 2024'ten beri 100–500 TL; 5651 m. 9 AYM'ce iptal edildi). Güncel olduğundan
  emin olmadığın bir sayı/süre sorunun doğru cevabıysa ve anlatımla da doğrulanamıyorsa soruyu sil.
- Aynı konudaki iki sorunun birbiriyle çeliştiğini görürsen doğru olanı bırak, yanlışı düzelt.
- Açıklaması kısa (300 karakterden az) ama doğru olan soruya dokunmak zorunda değilsin; yanlış ya da eksik gerekçeli ise
  gerekçeyi düzeltirken genişletebilirsin.
- Konunun anlatımında (`assets/anlatim/<konu_id>.md`) hata görürsen düzeltme, raporla.
- Bitince: `python3 tool/icerik/denetim.py denetle` hatasız geçmeli. `denetim.py geri` ÇALIŞTIRMA.
- Rapor: her konu için incelenen, düzeltilen (n: eski → yeni, kısaca), silinen (n: neden), anlatımda görülen hatalar.
- Doğrulama için güncel kanun metnini www.mevzuat.gov.tr'den (izinli) okuyabilirsin; emin olamadığın sayı ve madde numaralarında önce oraya bak.
