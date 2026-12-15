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
