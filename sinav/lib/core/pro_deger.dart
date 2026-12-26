/// Netice Sınav Pro'nun değeri: Netice Kolluk Akademi adı ve sloganı,
/// benzer çözümlerle karşılaştırma (özellik + fiyat), Pro ile açılanlar ve
/// Pro'dan bu yana "Kazandıkların" özeti.
///
/// Rakipler marka adıyla değil grup olarak gösterilir (Netice'deki "Neden
/// Netice?" kuralı). Fiyatlar Aralık 2026'da mağaza, kitapçı ve kurs
/// sayfalarından derlenmiştir; aralık olarak verilir.
library;

import '../l10n/l10n.dart';
import 'progress.dart';

/// Netice Kolluk bölümünün öğrenme alanının adı ve sloganı.
/// Menü ve sekme adı "Netice Kolluk" olarak kalır.
String get kollukAkademiAdi => tr('Netice Kolluk Akademi');
String get kollukAkademiSlogan => tr('Sahada doğru karar, sınavda net başarı.');

/// Pro fiyat güvencesi: şimdi abone olan, aboneliği sürdükçe aynı fiyatı öder.
/// Mağazalarda zam yapılırsa mevcut abonelere eski fiyat korunmalıdır
/// (Play: "mevcut aboneleri eski fiyatta tut", App Store: "Preserve prices").
const bool proFiyatGuvencesi = true;

/// Karşılaştırma hücresi.
enum Var { evet, kismen, yok }

class ProKarsilastirma {
  final String ozellik;

  /// Sıra: Netice Sınav Pro, tek sınav uygulamaları, basılı kitap setleri,
  /// online video kursları.
  final List<Var> hucreler;
  const ProKarsilastirma(this.ozellik, this.hucreler);
}

/// Sütun başlıkları (uzun ve dar ekran için kısa).
List<String> get proKarsilastirmaBasliklari => [
      tr('Netice Sınav Pro'),
      tr('Tek sınav uygulamaları'),
      tr('Basılı kitap setleri'),
      tr('Online video kursları'),
    ];

List<String> get proKarsilastirmaKisa => [tr('Netice'), tr('Uygulama'), tr('Kitap'), tr('Kurs')];

List<ProKarsilastirma> proKarsilastirma() => [
      ProKarsilastirma(tr('185 sınav tek abonelikte'), const [Var.evet, Var.yok, Var.yok, Var.kismen]),
      ProKarsilastirma(tr('Kolluk mevzuatı madde dayanaklı, resmî metne bağlantılı'), const [Var.evet, Var.kismen, Var.kismen, Var.kismen]),
      ProKarsilastirma(tr('Mevzuat değişince bilgi kartı, eskiyen soru kalkar'), const [Var.evet, Var.yok, Var.yok, Var.kismen]),
      ProKarsilastirma(tr('Teşkilatlar, sahada ve masada hatalar, doğru bilinen yanlışlar'), const [Var.evet, Var.yok, Var.yok, Var.yok]),
      ProKarsilastirma(tr('Kolluk sözlüğü, her terim dayanağıyla'), const [Var.evet, Var.yok, Var.kismen, Var.yok]),
      ProKarsilastirma(tr('Her soruda gerekçeli cevap'), const [Var.evet, Var.kismen, Var.kismen, Var.kismen]),
      ProKarsilastirma(tr('Adım adım çözüm yolu ve kademeli ipucu'), const [Var.evet, Var.yok, Var.kismen, Var.kismen]),
      ProKarsilastirma(tr('Yanlışlarından kişisel tekrar ve çözüm defteri'), const [Var.evet, Var.kismen, Var.yok, Var.kismen]),
      ProKarsilastirma(tr('Stüdyo sesli konu podcastleri'), const [Var.evet, Var.yok, Var.yok, Var.kismen]),
      ProKarsilastirma(tr('Fiziki yeterlilik kronometresi ve mülakat provası'), const [Var.evet, Var.yok, Var.kismen, Var.kismen]),
      ProKarsilastirma(tr('Yapay zekâ: yanlışımı açıkla, fotoğraftan soru'), const [Var.evet, Var.yok, Var.yok, Var.yok]),
      ProKarsilastirma(tr('Konu, hap bilgi ve testleri PDF olarak alma'), const [Var.evet, Var.kismen, Var.evet, Var.kismen]),
      ProKarsilastirma(tr('İnternetsiz çalışma'), const [Var.evet, Var.kismen, Var.evet, Var.yok]),
      ProKarsilastirma(tr('Hesap açmadan, verilerin cihazında'), const [Var.evet, Var.kismen, Var.evet, Var.yok]),
      ProKarsilastirma(tr('Yeni sorular ve güncellemeler ücretsiz gelir'), const [Var.evet, Var.kismen, Var.yok, Var.kismen]),
    ];

/// Fiyat karşılaştırması: grup, fiyat, açıklama.
class ProFiyatGrubu {
  final String ad, fiyat, birim, not;
  final bool netice;
  const ProFiyatGrubu(this.ad, this.fiyat, this.birim, this.not, {this.netice = false});
}

List<ProFiyatGrubu> proFiyatGruplari(String yillikFiyat) => [
      ProFiyatGrubu(tr('Netice Sınav Pro'), yillikFiyat, yillikFiyat.contains('/') ? '' : tr('/ yıl'),
          tr('Günde 1 TL\'den az. 185 sınav, Netice Kolluk Akademi dahil her şey tek Pro\'da; ayrı kolluk paketi yok.'),
          netice: true),
      ProFiyatGrubu(tr('Basılı kitap setleri'), tr('1.000–1.900 TL'), tr('/ set'),
          tr('Tek sınav, tek baskı. Mevzuat değişince kitap eskir; soru bankası ayrıca 300–850 TL.')),
      ProFiyatGrubu(tr('Online video kursları'), tr('3.000–12.000 TL'), tr('/ yıl'),
          tr('Video ve PDF ağırlıklı; çoğu hesap ve internet ister, kolluk mevzuatı sınırlı.')),
      ProFiyatGrubu(tr('Tek sınav uygulamaları'), tr('200–350 TL'), tr('/ sınav'),
          tr('Yalnız bir sınav; çoğunda çözüm yolu, sözlük ve güncelleme takibi yok.')),
    ];

/// Pro ile açılanlar (hoş geldin ekranı).
class ProAcilan {
  final String baslik, metin;
  final int simge; // Icons kod noktası değil; ekranda eşlenir.
  const ProAcilan(this.simge, this.baslik, this.metin);
}

List<ProAcilan> proAcilanlar(int aiLimit) => [
      ProAcilan(0, tr('Hiç reklam yok'), tr('Çalışırken, test arasında ve hap kartlarında reklam çıkmaz.')),
      ProAcilan(1, tr('Her soruda çözüm yolu'), tr('Takıldığın soru adım adım, şık şık anlatılır; derin çözüm ve 2.000 anlatımlık çözüm defteri.')),
      ProAcilan(2, kollukAkademiAdi, tr('Teşkilatlar, sık yapılan hatalar ve doğru bilinen yanlışlar; mevzuat podcastleri stüdyo sesiyle.')),
      ProAcilan(3, tr('Stüdyo sesli podcastler'), tr('Konuları profesyonel seslendirme sanatçılarının sesiyle sınırsız dinle.')),
      ProAcilan(4, tr('Daha çok yapay zekâ'), tr('Ayda {0} hak: yanlışımı açıkla, fotoğraftan soru çöz, haftalık plan.', [aiLimit])),
      ProAcilan(6, tr('Sınırsız PDF'), tr('Konu anlatımı, hap bilgi ve testleri istediğin kadar PDF olarak al ve paylaş.')),
      ProAcilan(5, tr('Pro rozeti'), tr('Profilinde ve ana sayfanda Pro rozetin görünür.')),
    ];

/// Pro'dan bu yana (ya da Pro başlangıcı bilinmiyorsa tüm zamanlar) özet.
class ProKazanc {
  final int soru, dogru, dakika, konu, hap, gun;
  const ProKazanc({required this.soru, required this.dogru, required this.dakika, required this.konu, required this.hap, required this.gun});

  /// Soru başına maliyet (kuruş), Pro yıllık fiyatına göre; soru yoksa null.
  int? soruBasinaKurus(double yillikTl) => soru == 0 ? null : (yillikTl * 100 / soru).ceil();

  static ProKazanc hesapla(Progress p, DateTime? baslangic, {DateTime? simdi, DateTime? bitis}) {
    final bas = baslangic == null ? null : dayKey(baslangic);
    final son = bitis == null ? null : dayKey(bitis);
    var soru = 0, dogru = 0, dakika = 0, konu = 0, hap = 0;
    for (final e in p.days.entries) {
      if (bas != null && e.key.compareTo(bas) < 0) continue;
      if (son != null && e.key.compareTo(son) > 0) continue;
      soru += e.value.answered;
      dogru += e.value.correct;
      dakika += e.value.focusMinutes;
      konu += e.value.topicsRead;
      hap += e.value.hapsSeen;
    }
    final now = simdi ?? DateTime.now();
    final gun = baslangic == null ? 0 : now.difference(baslangic).inDays + 1;
    return ProKazanc(soru: soru, dogru: dogru > soru ? soru : dogru, dakika: dakika, konu: konu, hap: hap, gun: gun);
  }
}
