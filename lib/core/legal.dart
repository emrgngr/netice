import 'dart:io' show Platform;

import '../l10n/l10n.dart';

/// iPhone, iPad ya da Mac: App Store kuralları gereği bu cihazlarda başka
/// platformlardan (Google Play, Android, Windows…) söz edilmez (Apple 2.3.10).
bool get applePlatform => Platform.isIOS || Platform.isMacOS;
/// Uygulama sürümü (pubspec.yaml ile aynı tutulur).
const appVersion = '1.0.26';

/// Geliştirici iletişim adresi. Mağazaya çıkmadan önce doldurulmalı; boşsa
/// metinlerde iletişim satırı gösterilmez.
const contactEmail = 'info@neticeoptik.com';

/// Mağaza bağlantıları. Uygulama yayımlanınca [storePublished] true yapılır;
/// o zamana kadar paylaşım metni bağlantısız gider, yıldızlar uygulamada kalır.
const storePublished = false;
const androidPackage = 'com.netice.netice';
/// App Store'da yayımlanınca doldurulur (ör. https://apps.apple.com/app/id123…).
const appStoreUrl = 'https://apps.apple.com/app/id6838423827';
const playStoreUrl = 'https://play.google.com/store/apps/details?id=$androidPackage';

/// App Store kaydı (iPhone, iPad ve Mac aynı kayıt). iPhone/iPad sürümü
/// 2026-11-28'de yayına girdi.
const appStoreLive = true;
/// Mac App Store sürümü 2026-12-08'de yayına girdi: Mac rozeti ve Mac'te
/// "Yıldız ver" App Store sayfasına gider.
const macAppStoreLive = true;
/// Google Play bağlantısı uygulamada ve belgelerde etkin (kapalı testteyken
/// test kullanıcıları açabilir; herkese açılınca da aynı adres).
const playStoreLive = true;
String get appStoreLink => appStoreUrl.isNotEmpty ? appStoreUrl : 'https://apps.apple.com/app/id6838423827';
/// App Store'da doğrudan "Değerlendir" (yorum yaz) sayfası.
String get appStoreReviewUrl => '$appStoreLink?action=write-review';
/// Mac App Store derlemesi (`--dart-define=MAC_APP_STORE=true`). Bu derlemede
/// güncelleme App Store'dan gelir; siteden kurulum dosyası indirmeye yönlendirilmez.
const macAppStore = bool.fromEnvironment('MAC_APP_STORE');

/// Microsoft Store sayfası (ör. https://apps.microsoft.com/detail/9N…).
/// Boşken rozet sitenin indirme sayfasına gider ve "Yakında" görünür.
const msStoreUrl = 'https://apps.microsoft.com/detail/9NWZCSG73NHL';

/// Karekodun ve "indir" bağlantılarının gittiği sayfa: her cihaz kendi
/// mağazasını orada bulur.
String get downloadPageUrl => '$websiteUrl/indir.html';

/// Belgelerin ve paylaşım mesajlarının altındaki indirme bağlantısı:
/// tanıtım sayfası varsa o, yoksa Google Play sayfası.
String get downloadUrl => websiteUrl.isNotEmpty ? websiteUrl : playStoreUrl;
String get downloadLabel => downloadUrl.replaceFirst(RegExp(r'^https?://'), '');

/// Mesajların sonuna eklenen kısa imza.
String get downloadSignature => tr('\n\n— Netice ile hazırlandı. Siz de deneyin: {0}', [downloadUrl]);

/// Kullanım koşulları: kendi sayfamız yayımlanana kadar Apple'ın standart
/// son kullanıcı lisans sözleşmesi (App Store'un da kabul ettiği metin).
const termsUrl = 'https://www.apple.com/legal/internet-services/itunes/dev/stdeula/';

/// Tanıtım sayfasının adresi.
const websiteUrl = 'https://www.neticeoptik.com';

String get shareText => tr('Optik kâğıtları telefonla okutup puan, analiz ve karneyi saniyeler içinde hazırlayan Netice\'yi kullanıyorum, sana da öneririm. Çevrimdışı çalışıyor, veriler telefonda kalıyor.\n\nİndir: {0}', [downloadUrl]);

String _contact(String prefix) => contactEmail.isEmpty ? '' : '\n\n$prefix $contactEmail';

/// Uygulama içi gizlilik politikası (mağazadaki metnin kısa hâli).
String get privacyPolicy => [_privacy, _privacyPromo, _privacyAdForm, applePlatform ? _privacyProApple : _privacyPro, _privacy2, applePlatform ? _privacyDeviceApple : _privacyDevice, _privacyNot, _privacy3, _privacyAi].map(tr).join('\n\n') +
    _contact(tr('İletişim:'));

const _privacyDevice = '''Cihaz sınırı (Netice Pro)
Bir öğretmen, bir lisans: Pro aboneliği aynı anda en fazla 1 telefon ya da tablet ve 1 bilgisayarda açık olur. Bunu denetlemek için, abonelik etkinken Netice'nin lisans sunucusuna yalnızca mağaza fişinin geri çevrilemez özeti, cihaza özel rastgele bir kimlik ve cihaz türü (Android, iPhone, Windows ya da Mac) gönderilir; sunucu son kullanım zamanını tutar. Ad, e-posta, mağaza hesabı ya da öğrenci bilgisi gönderilmez, IP adresi saklanmaz. Bir yıl kullanılmayan kayıtlar kendiliğinden silinir.''';

const _privacyDeviceApple = '''Cihaz sınırı (Netice Pro)
Bir öğretmen, bir lisans: Pro aboneliği aynı anda en fazla 1 telefon ya da tablet ve 1 bilgisayarda açık olur. Bunu denetlemek için, abonelik etkinken Netice'nin lisans sunucusuna yalnızca mağaza fişinin geri çevrilemez özeti, cihaza özel rastgele bir kimlik ve cihaz türü (iPhone, iPad ya da Mac) gönderilir; sunucu son kullanım zamanını tutar. Ad, e-posta, mağaza hesabı ya da öğrenci bilgisi gönderilmez, IP adresi saklanmaz. Bir yıl kullanılmayan kayıtlar kendiliğinden silinir.''';

const _privacyAi = '''Nottan soru üretme (isteğe bağlı)
Kütüphanede "Bu nottan soru üret" dediğinizde ve onay verdiğinizde, yalnızca o notun metni ve görselleri Netice'nin soru sunucusu üzerinden yapay zekâ hizmetine (Anthropic Claude) gönderilir. Netice notu ve üretilen soruları saklamaz; sunucuda yalnızca kota için cihaza özel rastgele bir kimlik ve aylık soru sayısı tutulur. Anthropic bu içeriği yapay zekâ eğitiminde kullanmaz. Öğrenci bilgisi içeren notları göndermeyin. Bu özelliği kullanmazsanız hiçbir içerik gönderilmez.''';

const _privacy = '''Netice, öğretmenlerin optik cevap kâğıtlarını okutup sonuçları analiz etmesi için tasarlanmıştır.

Çevrimdışı çalışır, veriler cihazınızda kalır
Netice internet bağlantısı olmadan çalışır. Girdiğiniz ve okuttuğunuz tüm bilgiler yalnızca uygulamayı kullandığınız telefonda (veya bilgisayarda), uygulamaya ait klasörde saklanır. Uygulama hesap açmayı zorunlu tutmaz ve hiçbir veriyi geliştiriciye ya da üçüncü kişilere göndermez.

İsteğe bağlı Google hesabı
Ayarlar > Hesap bölümünden dilerseniz Google hesabınızla giriş yapıp yedeğinizi kendi Google Drive alanınıza kaydedebilirsiniz. Bu özellik yalnızca siz açtığınızda internete bağlanır; yedek, Drive'ınızda yalnızca Netice'nin görebildiği gizli uygulama klasöründe tutulur ve geliştiriciye ulaşmaz. Kullanmazsanız uygulama tamamen çevrimdışı kalır.''';

const _privacyPromo = '''Tanıtımlar ve ürün önerileri
Netice'de üçüncü taraf reklam ve reklam ağı yoktur. Ücretsiz sürümde bazı sayfalarda yalnızca geliştiricinin kendi uygulamalarının, web sitelerinin ve mağazasının tanıtımları (görsel veya video) ile kapatılabilir bir ürün öneri kartı gösterilir; Netice Pro'da tanıtım gösterilmez. Reklam kimliği okunmaz ve kullanıcı izlenmez. Tanıtımların işe yarayıp yaramadığını görmek için yalnızca her tanıtımın günlük toplam görülme ve tıklanma sayısı kimliksiz olarak Netice'nin sayaç sunucusuna gönderilir; bu sayılarla birlikte cihaz kimliği, hesap, konum, öğrenci bilgisi ya da size ait başka bir bilgi gönderilmez ve IP adresi saklanmaz. İnternet varsa tanıtım ve ürün listeleri herkese açık bir adresten indirilip cihazda saklanır; bu isteklerde size ya da öğrencilerinize ait hiçbir bilgi bulunmaz. Bir tanıtıma veya ürüne dokunduğunuzda ilgili sayfa tarayıcınızda açılır ve o sitenin kendi kuralları geçerli olur.''';

const _privacyAdForm = '''Reklam başvuru formu
Boş tanıtım alanlarında "Burada reklamınız olsun" kartı çıkabilir. Bu karttaki formu doldurmak isteğe bağlıdır ve yalnızca reklam vermek isteyenler içindir. Formu gönderirseniz yazdığınız ad, firma, telefon, e-posta ve mesaj ile uygulama dili ve ülke kodu, size dönüş yapabilmek için Netice'nin sunucusuna iletilir. Bu bilgiler başka bir amaçla kullanılmaz, kimseyle paylaşılmaz, IP adresi saklanmaz ve en geç bir yıl içinde silinir; daha önce silinmesini istediğinizde bize yazabilirsiniz.''';

const _privacyPro = '''Netice Pro aboneliği
Okuma ve temel sonuçlar ücretsizdir. Dönem raporu, karneler, veliye gönderme, Google Drive yedeği, gelişmiş grafikler ve resmi yazı başlığı Netice Pro aboneliğiyle açılır; ilk kurulumda 14 gün ücretsiz denenebilir, kart bilgisi istenmez. Ödeme Google Play tarafından alınır; kart ve ödeme bilgileriniz geliştiriciye ulaşmaz. Abonelik dönem sonunda kendiliğinden yenilenir ve Google Play > Abonelikler bölümünden istediğiniz zaman iptal edilebilir.''';

const _privacyProApple = '''Netice Pro aboneliği
Okuma ve temel sonuçlar ücretsizdir. Dönem raporu, karneler, veliye gönderme, Google Drive yedeği, gelişmiş grafikler ve resmi yazı başlığı Netice Pro aboneliğiyle açılır; ilk kurulumda 14 gün ücretsiz denenebilir, kart bilgisi istenmez. Ödeme App Store tarafından alınır; kart ve ödeme bilgileriniz geliştiriciye ulaşmaz. Abonelik dönem sonunda kendiliğinden yenilenir ve App Store > Abonelikler bölümünden istediğiniz zaman iptal edilebilir.''';

const _privacy2 = '''Tutulan bilgiler
Öğrenci adı, soyadı, okul numarası ve sınıfı; sınav adı, tarihi, cevap anahtarı ve kazanımları; okutulan kâğıtlardaki işaretler, puanlar ve istatistikler; okul ve öğretmen bilgileri. Bu bilgiler yalnızca bu cihazda, uygulamaya ait klasörde saklanır; hiçbir sunucuya yüklenmez.

Kamera ve fotoğraflar
Kamera yalnızca siz izin verdiğinizde, cevap kâğıtlarını okumak için kullanılır. Görüntüler cihazda işlenir. Okunan her kâğıdın düzleştirilmiş görüntüsü, işaretli kâğıdı sonradan görebilmeniz için yalnızca bu cihazda saklanır; hiçbir yere gönderilmez ve sınavı veya verileri sildiğinizde silinir.

Paylaşım ve yedek
Rapor, liste ve yedek dosyalarını paylaşmayı siz seçersiniz. Paylaştığınız dosya, seçtiğiniz uygulamanın (e-posta, bulut, yazıcı) kurallarına tabidir. Yedek dosyaları öğrenci bilgisi içerir; güvenli bir yerde saklayın.''';

const _privacyNot = '''Toplanmayan veriler
Konum, rehber, cihaz kimliği, kullanım istatistiği, çökme raporu ve reklam kimliği toplanmaz. Tanıtımlar için yalnızca yukarıda anlatılan kimliksiz toplam sayılar gönderilir.''';

const _privacy3 = '''Silme
Öğrenci, sınav ve kâğıtları tek tek ya da Ayarlar > "Tüm verileri sil" ile bir seferde silebilirsiniz; otomatik yedekleri de birlikte silmeyi seçebilirsiniz. Google Drive yedeği kullanıyorsanız onu da Ayarlar > Hesap bölümünden silebilirsiniz. Uygulama kaldırıldığında tüm veriler cihazdan silinir.''';

/// KVKK aydınlatma metni.
String get kvkkNotice => tr(_kvkk) + _contact(tr('Uygulama ile ilgili sorular:'));

const _kvkk = '''6698 sayılı Kişisel Verilerin Korunması Kanunu kapsamında bilgilendirme

Veri sorumlusu
Uygulamaya öğrenci bilgilerini giren öğretmen ve bağlı olduğu okul veri sorumlusudur. Uygulama geliştiricisi bu verilere erişmez ve onları işlemez.

İşlenen veriler
Öğrenci adı, soyadı, okul numarası, sınıfı; sınav cevapları, puanları ve başarı istatistikleri.

Amaç ve hukuki sebep
Sınavların değerlendirilmesi, öğrenci başarısının izlenmesi ve sonuç raporlarının hazırlanması (KVKK m. 5/2-ç ve 5/2-f; eğitim-öğretim hizmetinin yürütülmesi).

Saklama ve aktarım
Uygulama çevrimdışı çalışır. Veriler yalnızca öğretmenin kullandığı telefonda (veya bilgisayarda) saklanır; uygulama tarafından yurt içinde veya yurt dışında hiçbir sunucuya ya da üçüncü kişiye aktarılmaz. Öğretmen isterse yedeğini kendi Google Drive hesabına kaydedebilir; bu durumda aktarım öğretmenin kendi tercihi ve Google'ın koşullarıyla yapılır. Öğretmenin kendi isteğiyle paylaştığı rapor ve yedeklerin sorumluluğu öğretmene aittir.

Toplama yöntemi
Elle giriş, Excel listesinden aktarım ve cevap kâğıtlarının kamerayla okunması.

Saklama süresi
Öğretmen silene veya uygulamayı kaldırana kadar.

Haklar
Öğrenciler ve velileri KVKK m. 11'deki haklarını veri sorumlusu olan öğretmene veya okula başvurarak kullanır.''';
