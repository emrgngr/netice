# Sosyal medya post görselleri

Netice ve Netice Sınav özelliklerini anlatan paylaşım görselleri: 15 dil × kare 1080, dikey 1080×1350 (karusel), hikâye 1080×1920.

1. `bash tool/sosyal_post/hazirla.sh` (pip: qrcode, pillow; Node + Playwright)
2. Ekranlar: `bash tool/sosyal_post/shots.sh` (Netice: masaustu_tum_sayfalar_test PHONE/NOSCROLL/LANG_SHOT; Sınav: ekranlar_test DIL)
3. `bash tool/sosyal_post/build.sh [dil ...]` → /mnt/project-files/netice/sosyal-post/{netice,netice-sinav}/<dil>/{kare,dikey,hikaye}/*.jpg

Metinler `texts/<dil>.json` (`*vurgu*` yeşil yazılır), sıra ve ekran eşleşmesi `posts.json`.
Mağaza rozetleri: Netice Google Play ve tüm Netice Sınav rozetleri "YAKINDA" (gen.js `badges`); mağazalar açılınca orayı değiştirip yeniden üretin.
Uzun metinler kendiliğinden küçültülür; sığmazsa çıktıda `TASMA` yazar.
