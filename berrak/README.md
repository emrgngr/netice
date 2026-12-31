# Netice Berrak

Bilgisayar (Windows, Mac) ve telefon (Android, iPhone) temizlik uygulaması.

- `lib/core/`: motor. Kural: hiçbir şey onaysız silinmez; kişisel dosya önce geri getirme kutusuna taşınır;
  sistem klasörleri, kayıt defteri, şifre, geçmiş ve yalnız bulutta duran dosyalara dokunulmaz.
- `lib/ui/desktop/`, `lib/ui/phone/`: ekranlar.
- `lib/ads/`: Netice'nin kendi reklamları; Reklam Merkezi'nden yönetilir. Yer değişirse `tool/reklam_yerleri_test.dart`,
  `python3 tool/site/reklam_alanlari.py` ve `python3 tool/site/reklam_yerleri.py`. Silme ve onay ekranlarına reklam konmaz.
- Ekran önizlemesi: `flutter test tool/onizleme_test.dart --dart-define=CIKTI=/tmp/berrak`
- Simge ve çizim: `tool/icon/` (Node + Playwright, Python + Pillow).
- Kurulum dosyaları: `.github/workflows/berrak-surum.yml`.
