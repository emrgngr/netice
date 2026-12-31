# Netice Berrak

Bilgisayar (Windows, Mac) ve telefon (Android, iPhone) temizlik uygulaması.

- `lib/core/`: motor. Kural: hiçbir şey onaysız silinmez; kişisel dosya önce geri getirme kutusuna taşınır;
  sistem klasörleri, şifre, geçmiş ve yalnız bulutta duran dosyalara dokunulmaz. Kayıt defteri temizlenmez; tek yazma,
  kullanıcı bir başlangıç programını açıp kapatınca Görev Yöneticisi'nin de kullandığı `StartupApproved` işaretidir.
- `lib/ui/desktop/`, `lib/ui/phone/`: ekranlar.
- `lib/ads/`: Netice'nin kendi reklamları; Reklam Merkezi'nden yönetilir. Yer değişirse `tool/reklam_yerleri_test.dart`,
  `python3 tool/site/reklam_alanlari.py` ve `python3 tool/site/reklam_yerleri.py`. Silme ve onay ekranlarına reklam konmaz.
- Ekran önizlemesi: `flutter test tool/onizleme_test.dart --dart-define=CIKTI=/tmp/berrak`
- Simge ve çizim: `tool/icon/` (Node + Playwright, Python + Pillow).
- Kurulum dosyaları: `.github/workflows/berrak-surum.yml`.

## Kılavuz ve tanıtım videoları

- Kılavuz (PDF): `node tool/kilavuz/kilavuz.js` (ekran görüntülerini `tool/onizleme_test.dart` üretir).
- Videolar: metin `tool/tanitim/senaryo.json`, ses `berrak-ses.yml` iş akışı, ekranlar `tool/tanitim/ekranlar_test.dart`, film `node tool/tanitim/video.js`, özgün müzik `tool/tanitim/muzik.py` (varsayılan: piyanolu "umut"; `--goruntu=` yalnız sesi yeniler). Ayrıntılı kullanım dosyaların başında yazar.
