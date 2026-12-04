# Netice Sınav

KPSS, YDS/YÖKDİL, ALES, DGS, YKS, LGS, ehliyet, TUS ve diğer sınavlar için
konu özeti, hap bilgi, deneme ve yanlış defteri. Netice ailesinin ikinci
uygulaması; aynı depoda, ayrı uygulama olarak (`com.netice.sinav`).

- Renk ailesi: Zümrüt Gece (gündüz pembe vurgu, gece turkuaz; dolu yeşil düğmede yazı beyaz).
- Hesap gerekmez; ilerleme cihazda tek JSON dosyasında (`lib/core/progress.dart`).
- İlk içerik: KPSS GY-GK (Tarih, Coğrafya, Vatandaşlık, Türkçe, Matematik) ve YDS (Grammar, Vocabulary).
  Sorular özgündür; ÖSYM/MEB soruları kopyalanmaz.

## Çalıştırma

```
cd sinav
flutter pub get
flutter run
flutter test                         # birim + açılış testleri
flutter test tool/ekranlar_test.dart # build/ekranlar/*.png ekran görüntüleri
```

## Yapı

- `lib/core/content.dart` sınav kataloğu ve içerik
- `lib/core/progress.dart` ilerleme, seri (ayda 2 dondurma), yanlış defteri, net hesabı
- `lib/core/badges.dart` 55 rozet + sınav günü listesi
- `lib/core/duel.dart` sunucusuz 10 soruluk düello kodu (XXXX-XXXX-XX)
- `lib/ui/` ekranlar: ana sayfa, çalış, konu özeti, hap bilgi, soru/deneme/sonuç,
  defter, profil, odak modu, 5 dakikalık günlük paket, düello, sınav günü
