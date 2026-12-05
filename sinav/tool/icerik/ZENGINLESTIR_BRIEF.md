# Görev: Mevcut konu anlatımlarını örnekle zenginleştir

Çalışma klasörü: /home/claude/netice/sinav. Kullanıcı isteği: "Yabancı diller ve tüm konular akademik bir dille ancak
amaca yönelik sınava hazırlık şeklinde detaylı ve bol örnekli olmalı; örnekleri çeşitlendir."

Sana verilen her `assets/anlatim/<konu_id>.md` dosyasını oku, sonra:
1. Çözümlü `:::ornek` sayısını hedefe çıkar: dil konularında en az 11, diğer konularda en az 9.
   Yeni örnekleri ilgili bölümün içine (konuyla ilgili yere) yerleştir; hepsini sona yığma.
2. Örnek TÜRLERİNİ çeşitlendir; dosyada zaten olan kalıbı tekrar etme. Dil: boşluk doldurma, eş/zıt anlam, cümle tamamlama,
   iki yönlü çeviri, paragraf tamamlama, anlamı bozan cümle, diyalog tamamlama, ek/edat seçimi, hatalı cümleyi bulma.
   Diğer: kavram eşleştirme, vaka/senaryo, olumsuz kök, öncüllü (I, II, III satırları ayrı satırda ve aralarında boş satır),
   yorum/çıkarım, tablo yorumu (metinle), işlem.
3. Her `## ` bölümün sonunda yoksa kısa bir "**Sınav ipucu:** ..." paragrafı ekle.
4. Var olan doğru içeriği silme; yalnız açık hata görürsen düzelt.

Biçim: `content/ANLATIM_YAZIM.md`. Örnek kutusu:
```
:::ornek Örnek N — tür
Soru kökü
A) ...
B) ...
C) ...
D) ...
E) ...
---
Çözüm: doğru şık ve neden; çeldiriciler neden yanlış.
:::
```
Örnek numaralarını dosya içinde baştan sona sıralı tut (yeniden numaralandır). Doğru cevap harfleri dengeli olsun.
ÖSYM/MEB sorusu kopyalama; özgün yaz; emin olmadığın bilgi/biçim kullanma.

Yalnız sana verilen .md dosyalarına dokun. JSON'lara, git'e, uret.py'ye dokunma.
Her dosyadan sonra: `python3 tool/icerik/anlatim_denetle.py <konu_id>` TAMAM olmalı.
Bitince kısa rapor: dosya başına önce/sonra örnek sayısı, denetim sonucu.

Yardımcı betikleri scratchpad içinde YALNIZ KENDİNE ait, benzersiz adlı bir alt klasörde tut (ör. scratchpad/<görev_adı>/); başka ajanlar aynı klasörü kullanıyor.
