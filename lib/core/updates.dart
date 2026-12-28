import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:in_app_update/in_app_update.dart';
import 'package:flutter/widgets.dart' show WidgetsBinding, WidgetsBindingObserver, AppLifecycleState;
import 'store_open.dart';

import '../l10n/l10n.dart';
import 'legal.dart';
import 'mevzuat_degisiklik.dart';

/// Güncellemeleri kullanıcıya duyurma:
/// * "Bu sürümde yenilikler" penceresi: yeni sürüm ilk açıldığında [releaseNotes]
///   listesindeki maddeler bir kez gösterilir.
/// * "Yeni sürüm hazır" uyarısı: mağazada daha yeni sürüm varsa ana sayfada
///   kart çıkar. Son sürüm bilgisi `reklamlar` dalındaki surum/surum.json
///   dosyasından okunur (reklam akışıyla aynı yer, internet yoksa sessizce atlanır).
///   Dosyayı "Mağaza sürümünü denetle" iş akışı 3 saatte bir kendiliğinden
///   yazar (App Store, Mac App Store, Microsoft Store); yeni sürümün yenilikleri
///   de 15 dilde oradadır. Android'de Google Play'in kendi denetimi kullanılır.

/// Bir sürümün yenilik maddesi. [platforms] boşsa her yerde gösterilir;
/// doluysa yalnız o platformlarda (android, ios, windows, macos).
class ReleaseItem {
  final String text;
  final Set<String> platforms;
  const ReleaseItem(this.text, [this.platforms = const {}]);
  bool get forThisPlatform => platforms.isEmpty || platforms.contains(currentPlatform);
}

class ReleaseNote {
  final String version;
  final List<ReleaseItem> items;
  const ReleaseNote(this.version, this.items);
}

String get currentPlatform => Platform.isAndroid
    ? 'android'
    : Platform.isIOS
        ? 'ios'
        : Platform.isMacOS
            ? 'macos'
            : Platform.isWindows
                ? 'windows'
                : 'linux';

/// Yeni sürüm çıkarken buraya en üste bir giriş eklenir ve [appVersion]
/// (legal.dart) ile pubspec.yaml'daki sürüm birlikte artırılır.
/// Metinler Türkçe yazılır, tr() ile çevrilir (l10n akışı).
List<ReleaseNote> releaseNotes() => [
      ReleaseNote('1.0.37', [
        ReleaseItem(tr('Mevzuat değişince ana sayfada bilgi kartı çıkar; dokununca değişikliği okursunuz.')),
        ReleaseItem(tr('Menüye Netice ailesi eklendi: Netice Sınav ve Netice Kolluk bir dokunuş uzağınızda.')),
      ]),
      ReleaseNote('1.0.36', [
        ReleaseItem(tr('Açılış melodisi geri geldi; reklam geçişleri daha akıcı.')),
      ]),
      ReleaseNote('1.0.35', [
        ReleaseItem(tr('Pro denemesi artık 30 gün; yeni kurulumda süre ilk sınavınızla başlar.')),
      ]),
      ReleaseNote('1.0.34', [
        ReleaseItem(tr('Ekranlar yenilendi: sonuçlar önce, simgeler ve çizimler daha net.')),
      ]),
      ReleaseNote('1.0.33', [
        ReleaseItem(tr('Telefonda açılışta takılma ve animasyondaki titreme düzeltildi; uygulama yine hemen açılır.')),
      ]),
      ReleaseNote('1.0.32', [
        ReleaseItem(tr('Telefonda menü artık üstte: premium üst şerit; bilgisayarda Tüm menü en üstte.')),
        ReleaseItem(tr('Bilgisayarda açılış animasyonu melodiyle eş zamanlı.')),
      ]),
      ReleaseNote('1.0.31', [
        ReleaseItem(tr('NETİCE™ marka işareti: uygulamada, belgelerde ve kullanım kılavuzunda.')),
        ReleaseItem(tr('Menünün en altında "Diğer sitelerimiz" bölümü: görselli şerit.')),
        ReleaseItem(tr('Yarım kalan (…) yazılar düzeltildi: uzun başlıklar ve düğmeler artık tam okunur, küçük ekranlarda da.')),
        ReleaseItem(tr('Kullanım kılavuzunda kitapçık anahtarı ve kitapçık harfi anlatımı eklendi (15 dil).')),
        ReleaseItem(tr('Ana sayfadaki taşma düzeltildi; küçük düzeltmeler.')),
      ]),
      ReleaseNote('1.0.30', [
        ReleaseItem(tr('Yeni görünüm: Zümrüt Saray renkleri (zümrüt ve altın), telefonda ve bilgisayarda, gündüz ve gece.')),
        ReleaseItem(tr('Ana sayfa › Son sınavlar: Tümü, Sınıflar ya da Dersler görünümü; arama, sıralama ve süzgeçler (durum, zaman, sınıf, ders).')),
        ReleaseItem(tr('Kitapçıklar: her kitapçığın cevap anahtarı sınav ayarlarından yazılır ve düzeltilir; iki kitapçığın anahtarı aynıysa (ör. B = A) uyarı çıkar, anahtar girilince kâğıtlar yeniden okutmadan düzelir.')),
        ReleaseItem(tr('Sonradan eklenen ya da elle girilen kâğıt artık sessizce A sayılmaz: kitapçık seçilir, sonuç listesinde kitapçık harfi görünür ve Değiştir ile yeniden puanlanır.')),
        ReleaseItem(tr('Okunamayan kâğıtlar: nedeni, ölçülen değer, bulunan köşeler ve "Ne yapmalı" adımları açıkça gösterilir.')),
        ReleaseItem(tr('Toplu okuma daha doğru: kitapçık uyumu, aynı numaralı kâğıtlar ve yanlış derse yönlenen kâğıtlar düzeltildi.')),
        ReleaseItem(tr('Kontrol bekleyen ve eşleşmeyen kâğıtlarda düğmenin adı daha açık: "Form bu öğrenciye aittir".')),
      ]),
      ReleaseNote('1.0.29', [
        ReleaseItem(tr('Windows: program açılırken pencere hemen görünür; açılış daha hızlı ve akıcı.'), {'windows'}),
        ReleaseItem(tr('Açılış animasyonunu beklemek istemezseniz tıklayarak ya da bir tuşa basarak geçebilirsiniz.')),
        ReleaseItem(tr('Eşleşmeyen kâğıt: öğrenci numarası birden çok sınıfta kayıtlıysa nedeni ve kayıtlı olduğu sınıflar söylenir.')),
        ReleaseItem(tr('Alttaki şerit reklam artık sayfayı ve Okut düğmesini kapatmaz.'), {'windows', 'macos'}),
      ]),
      ReleaseNote('1.0.28', [
        ReleaseItem(tr('Ayarlar › Görünüm: gece ve gündüz modu artık dört bölmeli seçiciyle (Otomatik, Sistem, Gündüz, Gece) seçilir; seçimin açıklaması hemen altında görünür.')),
      ]),
      ReleaseNote('1.0.27', [
        ReleaseItem(tr('Okutulmayan kâğıt: başka sınıfın kâğıdı bu sınıfın sınavına okutulduysa artık söylenir ve "sınıfına taşı" ile doğru sınıfa geçer; numarası bir rakam farklı okunan kâğıtlar daha iyi eşleşir.')),
        ReleaseItem(tr('Okunamayan, eşleşmeyen ve kontrol bekleyen kâğıtlarda optik formun tamamı tam ekran açılır ve yakınlaştırılabilir.')),
      ]),
      ReleaseNote('1.0.26', [
        ReleaseItem(tr('Kütüphane › Sorular: çözümler artık numaralı adımlarla gösterilir (adım adım çözüm).')),
      ]),
      ReleaseNote('1.0.25', [
        ReleaseItem(tr('Notlar iki görünümde: Tek dosya ya da Bölüm bölüm. İstediğin bölümden sunum ve soru hazırla; sunumlar akademik dilde ve görsel slaytlarla.')),
        ReleaseItem(tr('Çalışma föyü: kanun metni gibi çok uzun notlarda oluşan çökme giderildi; bölüm ve madde seçimi, yazı boyutu ve not alanı eklendi.')),
        ReleaseItem(tr('Kütüphane › Sorular: soru kartı artık sorunun tamamını gösterir (okuma metni, şıklar, doğru cevap ve çözüm); Tam ya da Kısa görünüm seçilebilir.')),
      ]),
      ReleaseNote('1.0.24', [
        ReleaseItem(tr('Okuma metnine dayanan sorularda metin (yazma örneği, mektup, diyalog…) artık sorunun üstünde: yarışmada, ekrandan sınavda ve kitapçıkta.')),
        ReleaseItem(tr('"Out of Memory" hatası giderildi: çalışma föyü, kitapçık önizlemesi ve logo yükleme.')),
        ReleaseItem(tr('Okunamayan ve kontrol bekleyen kâğıtlar sınıf ve derse göre; toplu Excel analiz çıktısı (kişi, sınıf, ders ya da tümü).')),
        ReleaseItem(tr('Notlarda toplu seçim: seçili notlardan soru oluştur; Konudan sınava birden çok notla.')),
        ReleaseItem(tr('Telefonun alt tuş şeridi artık sayfaların altını örtmüyor; gece modunda şerit de koyu.')),
        ReleaseItem(tr('Eşit puanlı öğrenciler önce numaraya, sonra ad soyada göre sıralanır; aramadan sınıf açma, davet ve deneme ekranlarındaki hatalar düzeltildi.')),
        ReleaseItem(tr('Mac: Netice App Store\'da; mağaza bağlantıları ve değerlendirme etkin.'), {'macos'}),
        ReleaseItem(tr('Windows: Netice Pro artık Microsoft Store\'dan alınır.'), {'windows'}),
      ]),
      ReleaseNote('1.0.23', [
        ReleaseItem(tr('Okunamayan kâğıtlarda asıl neden ve çözümü: boş sayfa, düşük çözünürlük, karanlık, soluk, ışık yansıması, bulanık, kesik köşe… Okunamayan kâğıtlar ekranında nedenlere göre süzgeç.')),
        ReleaseItem(tr('Kitapçık türü boş ya da çift işaretli kâğıt artık A sayılmıyor: cevaplara en çok uyan kitapçık önerilir ve kâğıt kontrole düşer.')),
      ]),
      ReleaseNote('1.0.22', [
        ReleaseItem(tr('Konudan sınava: konu seç, yapay zekâ kaynakçalı ders notunu senin adınla hazırlasın; nottan sınav tarzında sorular, kitapçık, optik form, okuma ve analiz tek akışta.')),
        ReleaseItem(tr('Soru tarzı: 40 hazır sınav tarzı ya da kendi tarzın (Tarzlarım); gerektiğinde şekilli sorular.')),
        ReleaseItem(tr('Kılavuz, videolar ve Netice Akademi yeni özelliklerle güncellendi; eksik çeviriler tamamlandı.')),
      ]),
      ReleaseNote('1.0.21', [
        ReleaseItem(tr('MEBİ / ÖSYM denemesi: LGS, TYT, AYT, YDT ve KPSS için hazır düzenler; resmî kitapçığı indirip Netice formuyla okut, bölüm bölüm rapor al.')),
        ReleaseItem(tr('Tek optik formda 160 soruya kadar: TYT ve KPSS (120 soru) ile tüm AYT (160 soru) artık tek kâğıtta.')),
        ReleaseItem(tr('Fotoğraftan not eklerken ve cevap anahtarını fotoğraftan okurken oluşan çökme giderildi; alttan açılan pencereler telefonun alt tuşlarının arkasında kalmıyor.')),
      ]),
      ReleaseNote('1.0.20', [
        ReleaseItem(tr('Tüm menü: telefonda ana sayfanın sol üstünde, bilgisayarda yan menünün altında. Uygulamadaki her bölüm gruplu tek listede, menünün içinde arama.')),
        ReleaseItem(tr('Ders notundan sunum: internetsiz sunum daha düzgün (yıllar, kısaltmalar ve tekrarlar düzeldi), taşan maddeler sığar; taranmış PDF\'lerden de yapay zekâ ile sunum hazırlanır.')),
        ReleaseItem(tr('Sunum hazırlanırken çıkan "bad_device" hatası giderildi; yapay zekâ hakkı bitince internetsiz sunum düğmesi çıkar.')),
      ]),
      ReleaseNote('1.0.19', [
        ReleaseItem(tr('Kütüphanede belgeden bölünen ders notunun bölümüne dokununca belgenin başı değil, o bölümün sayfaları açılır.')),
        ReleaseItem(tr('Her not ve belgede "Bölümler" listesi: başlığa dokununca orijinal belgede o sayfaya, metinde o başlığa gidilir.')),
        ReleaseItem(tr('Bölüm kartlarında bölüm adı başta görünür; notta önceki ve sonraki bölüme geçiş düğmeleri var.')),
      ]),
      ReleaseNote('1.0.18', [
        ReleaseItem(tr('"Otomatik" görünüm artık saate göre değişir: gündüz açık, gece koyu. Telefonun ayarına uymak için "Sistem" seçeneği eklendi.')),
        ReleaseItem(tr('Neden Netice ekranındaki fiyat, Pro ekranındaki mağaza fiyatıyla aynı gösterilir.')),
      ]),
      ReleaseNote('1.0.17', [
        ReleaseItem(tr('Yeni Netice logosu: uygulama simgesi, açılış ekranı ve uygulama içindeki logolar yenilendi.')),
      ]),
      ReleaseNote('1.0.16', [
        ReleaseItem(tr('Ters ya da yan taranan formlar doğru yönde okunur: yön formun sol kenarındaki kare şeridinden bulunur (silik basılı formlarda da).')),
        ReleaseItem(tr('Köşesi katlanmış ya da kesik taranan kâğıt diğer üç köşeden okunur.')),
        ReleaseItem(tr('Silik işaretler boş sayılmaz: turuncu halka ve soru işaretiyle gösterilir, Kontrol listesine düşer. Açık kalemle net işaretler doğrudan okunur.')),
        ReleaseItem(tr('Numarasını tek hane yanlış kodlayan öğrenci sınıf listesinden bulunur.')),
        ReleaseItem(tr('Okunamayan kâğıtlar: döndürüp okuma, tümünü yeniden okuma; kırmızı görünen kâğıt görüntüsü düzeltildi.')),
        ReleaseItem(tr('Ana sayfadaki son sınavlar tümü ya da derslere göre gösterilir; sınav kartlarındaki okunan kâğıt sayısı düzeltildi.')),
        ReleaseItem(tr('Ders notundan sunum: yapay zekâ hizmetine ulaşılamazsa sunum not başlıklarından hazırlanır.')),
      ]),
      ReleaseNote('1.0.15', [
        ReleaseItem(tr('Ders sunumu: notlarınızdan hap bilgi, özet, anlatım ya da tekrar sunumu; yapay zekâ ile ya da internetsiz, başlıklardan.')),
        ReleaseItem(tr('20 sunum şablonu, renk, yazı tipi ve ekran oranı seçimi; sunan görünümü, PDF ve PowerPoint çıktısı.')),
        ReleaseItem(tr('Yarışmada avatar: katılımcılar takma adın yanında simge ve renk seçer.')),
        ReleaseItem(tr('Pro\'da sunuma kendi kurum logonuz ya da logosuz sunum; lansman fiyatı notu.')),
        ReleaseItem(tr('Düzeltmeler: bazı dillerde yapay zekânın Türkçe yanıt vermesi, "Tüm verileri sil"in logoları silmemesi.')),
      ]),
      ReleaseNote('1.0.14', [
        ReleaseItem(tr('Ekrandan sınav (kâğıtsız): öğrenciler sınavı aynı Wi-Fi\'da telefon ya da tabletten çözer; sonuçlar kâğıt sınavlarla aynı raporlarda.')),
        ReleaseItem(tr('Yarışma başlat: ders notlarından hazırlanan sorularla sınıfta canlı yarışma; her cevaptan sonra çözüm ve nottaki kaynak.')),
        ReleaseItem(tr('Yarışmanın soruları ders notlarından, kütüphaneye yüklenen soru belgelerinden, soru klasörlerinden ya da kitapçıklardan gelir.')),
        ReleaseItem(tr('Yarışmada ücretsiz 10, Pro\'da 300 kişiye kadar; sorular kütüphaneye kaydedilir, cevaplarıyla yazdırılır.')),
        ReleaseItem(tr('Netice Akademi\'ye 14. bölüm: Yarışma başlat, 15 dilde.')),
        ReleaseItem(tr('Gece/gündüz düğmesi şu anki modu gösterir; bazı dillerde Türkçe kalan yazılar çevrildi.')),
      ]),
      ReleaseNote('1.0.13', [
        ReleaseItem(tr('PDF, Word ve Excel\'den alınan ders notları belgenin kendi görünümüyle, sayfa sayfa okunur.')),
        ReleaseItem(tr('Kütüphane\'de iç içe klasörler (ders › ünite › hafta) ve arşiv.')),
        ReleaseItem(tr('Not ekranında "Bu nottan sınava": soru üret, kitapçık, sınav ve okuma adım adım.')),
        ReleaseItem(tr('Bazı PDF\'lerde harflerin aralıklı ya da eksik okunması düzeltildi.')),
      ]),
      ReleaseNote('1.0.12', [
        ReleaseItem(tr('Excel sınıf sonuç belgesi: okul başlıklı, biçimli; her sınıf ayrı sayfada.')),
        ReleaseItem(tr('Okunan optik formları ders ve sınıf seçerek toplu yazdırın.')),
        ReleaseItem(tr('Boş optik formlar ders başına ayrı PDF olarak tek ZIP dosyasında.')),
        ReleaseItem(tr('Yan taranmış formlar her yönde okunur; okunamayan kâğıtlar ayrı bölümde toplanır.')),
        ReleaseItem(tr('İnternetsiz bilgisayarda Akademi videoları dosyadan yüklenebilir.'), {'windows', 'macos'}),
      ]),
      ReleaseNote('1.0.11', [
        ReleaseItem(tr('Video rehberi artık yatay (16:9): Netice Akademi eğitiminin tamamı ve 13 bölüm videosu, 15 dilde.'), {'windows', 'macos'}),
        ReleaseItem(tr('Video listesi bütün rehber videolarını tek yerde gösterir.'), {'android', 'ios'}),
      ]),
      ReleaseNote('1.0.10', [
        ReleaseItem(tr('Müzik çalarda düğmelerin geç tepki vermesi düzeltildi.')),
      ]),
      ReleaseNote('1.0.9', [
        ReleaseItem(tr('Bazı Windows bilgisayarlarda müzik araması ve indirmelerdeki bağlantı hatası giderildi.'), {'windows'}),
      ]),
      ReleaseNote('1.0.8', [
        ReleaseItem(tr('Bazı bilgisayarlarda açılmayan rehber videoları ve müzik araması düzeltildi.')),
        ReleaseItem(tr('Küçük düzeltmeler ve hız iyileştirmeleri.')),
      ]),
      ReleaseNote('1.0.7', [
        ReleaseItem(tr('Sonuçlarım karekodu her cihazda hazırlanır; başında sıfır olan öğrenci numaraları da eşleşir.')),
        ReleaseItem(tr('Kılavuza Sonuçlarım bölümü eklendi; rehber videoları internetsiz de izlenebilir.')),
        ReleaseItem(tr('Müzik çalarken ses düzeyini çubukla ayarlayın.')),
        ReleaseItem(tr('Küçük düzeltmeler ve hız iyileştirmeleri.')),
      ]),
      ReleaseNote('1.0.6', [
        ReleaseItem(tr('Tüm sınıfları tek seferde okutun; karışık formlar kendiliğinden doğru sınıfa yerleşir.')),
        ReleaseItem(tr('Bilgisayarda "Telefondan al": telefonla okutun, sonuçlar bilgisayara gelsin.')),
        ReleaseItem(tr('Öğrenci belgelerini toplu çıktı alın: tek PDF ya da ZIP.')),
        ReleaseItem(tr('Sonuçlarım karekodu ve telefonsuz sonuç dağıtımı: Sonuç köşesi, tahta listesi, kapalı fiş.')),
        ReleaseItem(tr('Çok dersli denemeler: birden çok ders tek PDF\'te, daha hızlı okuma, ders başına zorluk.')),
        ReleaseItem(tr('Veliye gönder: WhatsApp, e-posta, SMS ya da Telegram seçimi; müzikte çalma listeleri.')),
        ReleaseItem(tr('Küçük düzeltmeler ve hız iyileştirmeleri.')),
      ]),
      ReleaseNote('1.0.5', [
        ReleaseItem(tr('Yeni ferah tasarım: telefonda ve bilgisayarda iç sayfalar kart görünümünde.')),
        ReleaseItem(tr('Kütüphanede klasörler, belge türüne göre bölümler ve birden çok PDF ekleme.')),
        ReleaseItem(tr('Kitapçıkta ve optik formda kurum logosu; yeni kitapçık kapakları.')),
        ReleaseItem(tr('Kitapçık oluşturucu ders notlarından soru hazırlar; zorluk yüzdesi seçilebilir.')),
        ReleaseItem(tr('Listelerde birden çok öğeyi seçip silme ve Geri al.')),
        ReleaseItem(tr('Yüzlerce yeni yazı tipi ve punto seçenekleri.')),
        ReleaseItem(tr('Rapor ve belgelerde yakınlaştırma düğmeleri; çalışırken dinlemek için müzik bölümü.')),
      ]),
      ReleaseNote('1.0.4', [
        ReleaseItem(tr('Yeni sürüm çıkınca uygulama kendiliğinden haber verir ve yenilikleri gösterir.')),
      ]),
      ReleaseNote('1.0.3', [
        ReleaseItem(tr('Açılış ekranı daha akıcı; program ve uygulama daha hızlı açılır.')),
      ]),
      ReleaseNote('1.0.2', [
        ReleaseItem(tr('Geri tuşu artık her sayfada bir önceki sayfaya döner.')),
        ReleaseItem(tr('Okunamayan öğrenciyi sınıf listesinden seçebilirsiniz; bulunamayan formlar kırmızı X ve uyarı sesiyle işaretlenir.')),
        ReleaseItem(tr('Yan taranmış optik formlar da okunur.')),
        ReleaseItem(tr('Bilgisayarda okuma sonucu ve analiz sayfaları yeni kart görünümünde.')),
        ReleaseItem(tr('Optik formda öğrenci numarasına ek olarak ad soyad, sınıf/şube ve kimlik numarası kodlatılabilir: T.C. kimlik no, yabancı kimlik no, harfli pasaport/belge no ya da 32 ülkenin kimlik biçimi; ad soyadlı formlar 100 soruya kadar basılabilir.')),
      ]),
      ReleaseNote('1.0.1', [
        ReleaseItem(tr('Pro artık bir telefonda ve bir bilgisayarda kullanılabilir; cihaz değiştirince Pro\'yu yeni cihaza taşıyabilirsiniz.')),
        ReleaseItem(tr('Fiyatlar ve kampanya indirimleri mağazadaki fiyatla aynı gösterilir.')),
        ReleaseItem(tr('Yardım bölümünden kullanım kılavuzunu PDF olarak indirip paylaşabilirsiniz.')),
        ReleaseItem(tr('Uygulama yeni sürüm çıktığında size haber verir; yenilikleri bu pencerede görürsünüz.')),
        ReleaseItem(tr('Küçük düzeltmeler ve hız iyileştirmeleri.')),
      ]),
    ];

/// "1.2.10" > "1.2.9" karşılaştırması (sayı sayı).
int compareVersions(String a, String b) {
  List<int> parts(String v) => [for (final p in v.split('+').first.split('.')) int.tryParse(p.trim()) ?? 0];
  final x = parts(a), y = parts(b);
  for (var i = 0; i < 3; i++) {
    final d = (i < x.length ? x[i] : 0) - (i < y.length ? y[i] : 0);
    if (d != 0) return d.sign;
  }
  return 0;
}

/// [from] sürümünden sonra gelen ve [to] dahil sürümlerin bu platforma ait maddeleri.
List<ReleaseItem> notesBetween(String from, String to, [List<ReleaseNote>? notes]) => [
      for (final n in notes ?? releaseNotes())
        if (compareVersions(n.version, from) > 0 && compareVersions(n.version, to) <= 0)
          for (final i in n.items)
            if (i.forThisPlatform) i,
    ];

class UpdateService extends ChangeNotifier with WidgetsBindingObserver {
  UpdateService._();
  static final instance = UpdateService._();

  static const feedUrl = 'https://raw.githubusercontent.com/emrgngr/netice/reklamlar/surum/surum.json';

  /// Mağazadaki en yeni sürüm (bu platform için); bilinmiyorsa null.
  String? latest;

  /// Android: Google Play "güncelleme var" dedi (sürüm adı bilinmese de).
  /// Değer Play'deki sürüm kodudur.
  int? playVersionCode;

  /// Sürüm dosyasındaki yenilik maddeleri (ham); dil değişince yeniden okunur.
  Object? _rawNotes;
  Map<String, List<ReleaseItem>>? _debugNotes;

  /// Sürüm dosyasındaki yenilik maddeleri: sürüm → maddeler (etkin dilde).
  Map<String, List<ReleaseItem>> get remoteNotes => _debugNotes ?? parseRemoteNotes(_rawNotes, L10n.code);

  /// Testler ve önizleme için.
  void debugSetLatest(String? v, {int? playCode, Map<String, List<ReleaseItem>>? notes}) {
    latest = v;
    playVersionCode = playCode;
    _debugNotes = notes;
    notifyListeners();
  }

  bool get _newerKnown => latest != null && compareVersions(latest!, appVersion) > 0;

  bool get updateAvailable => _newerKnown || playVersionCode != null;

  /// Kartta gösterilen sürüm adı; Android'de Play adı vermezse null.
  String? get latestLabel => _newerKnown ? latest : null;

  /// Kullanıcı kartı kapatınca saklanan anahtar: bir sonraki sürümde kart yine çıkar.
  String? get dismissKey => latestLabel ?? (playVersionCode != null ? 'play:$playVersionCode' : null);

  /// Bu cihazdaki sürümden sonra gelen yenilikler (en yeni önce, bu platform için).
  List<ReleaseItem> get pendingNotes {
    final out = <ReleaseItem>[];
    final versions = remoteNotes.keys.toList()..sort((a, b) => compareVersions(b, a));
    for (final v in versions) {
      if (compareVersions(v, appVersion) <= 0) continue;
      if (latestLabel != null && compareVersions(v, latestLabel!) > 0) continue;
      out.addAll(remoteNotes[v]!.where((i) => i.forThisPlatform));
    }
    return out;
  }

  /// Güncellemenin yapılacağı yer: mağaza sayfası, bilgisayarda indirme sayfası.
  static String get updateUrl => switch (currentPlatform) {
        'android' => playStoreUrl,
        'ios' => appStoreLink,
        'macos' when macAppStore => appStoreLink,
        'windows' when msStoreUrl.isNotEmpty => msStoreUrl,
        _ => '$websiteUrl/indir.html',
      };

  /// "Güncelle" düğmesi. Android'de Google Play güncellemeyi uygulamanın
  /// içinde yapar (mağazaya gitmeden); olmazsa mağaza sayfası açılır.
  Future<void> startUpdate() async {
    if (Platform.isAndroid && playVersionCode != null) {
      try {
        final r = await InAppUpdate.performImmediateUpdate();
        if (r != AppUpdateResult.inAppUpdateFailed) return;
      } catch (_) {}
    }
    await openStoreLink(updateUrl);
  }

  DateTime? _lastCheck;
  Timer? _timer;
  bool _observing = false;

  /// Açılışta, uygulamaya her dönüşte ve açık kaldıkça 6 saatte bir denetler.
  Future<void> check() async {
    if (!_observing) {
      _observing = true;
      WidgetsBinding.instance.addObserver(this);
      _timer = Timer.periodic(const Duration(hours: 6), (_) => check());
    }
    if (_lastCheck != null && DateTime.now().difference(_lastCheck!) < const Duration(hours: 1)) return;
    _lastCheck = DateTime.now();
    MevzuatService.instance.check().ignore();
    await Future.wait([_checkFeed(), if (Platform.isAndroid) _checkPlay()]);
    notifyListeners();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) check();
  }

  @override
  void dispose() {
    _timer?.cancel();
    if (_observing) WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  Future<void> _checkFeed() async {
    try {
      final r = await http
          .get(Uri.parse('$feedUrl?t=${DateTime.now().millisecondsSinceEpoch ~/ 3600000}'))
          .timeout(const Duration(seconds: 8));
      if (r.statusCode != 200) return;
      final j = jsonDecode(utf8.decode(r.bodyBytes));
      if (j is! Map) return;
      final v = j[currentPlatform] ?? j['hepsi'];
      latest = v is String && v.isNotEmpty ? v : null;
      _rawNotes = j['notlar'];
    } catch (_) {
      // İnternet yok: uyarı gösterilmez.
    }
  }

  /// Google Play'in kendi denetimi: mağaza sürümü onaylayıp yayımladığı an
  /// "güncelleme var" der. Play'den kurulmamış uygulamada hata verir, atlanır.
  Future<void> _checkPlay() async {
    try {
      final info = await InAppUpdate.checkForUpdate().timeout(const Duration(seconds: 10));
      playVersionCode = info.updateAvailability == UpdateAvailability.updateAvailable &&
              info.immediateUpdateAllowed
          ? info.availableVersionCode ?? 0
          : null;
    } catch (_) {
      playVersionCode = null;
    }
  }
}

/// surum.json içindeki "notlar": {"1.0.3": [{"p": ["ios"], "tr": "…", "en": "…"}]}
/// Bu dilde çeviri yoksa İngilizce, o da yoksa Türkçe metin alınır.
Map<String, List<ReleaseItem>> parseRemoteNotes(Object? raw, String lang) {
  if (raw is! Map) return const {};
  final out = <String, List<ReleaseItem>>{};
  raw.forEach((version, list) {
    if (version is! String || list is! List) return;
    final items = <ReleaseItem>[];
    for (final e in list) {
      if (e is! Map) continue;
      final text = e[lang] ?? e['en'] ?? e['tr'];
      if (text is! String || text.isEmpty) continue;
      final p = e['p'];
      items.add(ReleaseItem(text, {if (p is List) ...p.whereType<String>()}));
    }
    if (items.isNotEmpty) out[version] = items;
  });
  return out;
}
