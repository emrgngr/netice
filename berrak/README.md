# Netice Berrak

Bilgisayar (Windows, Mac) ve telefon (Android, iPhone) temizlik uygulaması.

- `lib/core/`: motor. Kural: hiçbir şey onaysız silinmez; kişisel dosya önce geri getirme kutusuna taşınır;
  sistem klasörleri, kayıt defteri, şifre, geçmiş ve yalnız bulutta duran dosyalara dokunulmaz.
- `lib/ui/desktop/`, `lib/ui/phone/`: ekranlar.
- Ekran önizlemesi: `flutter test tool/onizleme_test.dart --dart-define=CIKTI=/tmp/berrak`
- Simge ve çizim: `tool/icon/` (Node + Playwright, Python + Pillow).
- Kurulum dosyaları: `.github/workflows/berrak-surum.yml`.
