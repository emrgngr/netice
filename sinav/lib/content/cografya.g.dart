// Üretildi: tool/icerik/uret.py — elle değiştirme, content/kaynak/cografya.json dosyasını düzenle.
// ignore_for_file: constant_identifier_names
import '../core/models.dart';

const subject_cografya = Subject(id: 'cografya', name: 'Coğrafya', color: 0xFF0EA5E9, topics: [
  Topic(id: 'turkiye_konum', title: 'Türkiye\'nin Coğrafi Konumu', minutes: 4, summary: [
    SummaryPart('Matematik (mutlak) konum', 'Türkiye 36°–42° kuzey enlemleri ile 26°–45° doğu boylamları arasındadır. Kuzey yarım kürede ve orta kuşaktadır; dört mevsim belirgin yaşanır. Güneşten gelen ışınlar yıl boyunca öğle vakti güneyden gelir, bu yüzden dağların güney yamaçları daha sıcaktır.'),
    SummaryPart('Boylam farkı ve saat', 'En batı ile en doğu arasında 19 boylam fark vardır. Her boylam 4 dakikalık yerel saat farkı yarattığından iki uç arasında 76 dakika fark oluşur. Güneş Türkiye\'de önce doğuda doğar. Ülke genelinde tek ortak saat (UTC+3) kullanılır.'),
    SummaryPart('Göreceli (özel) konum', 'Asya ile Avrupa arasında köprüdür; üç tarafı denizlerle çevrilidir. Boğazlar sayesinde Karadeniz ile Akdeniz arasında geçiş noktasıdır. Enerji koridorları ve ticaret yolları üzerinde olması jeopolitik önemini artırır.'),
  ], mustKnow: [
    'Enlem: 36°–42° K. Boylam: 26°–45° D.',
    'Yerel saat farkı: 19 boylam × 4 dk = 76 dk.',
    'Güney yamaçlar daha sıcak: ışınlar güneyden gelir (matematik konum).',
  ], haps: [
    Hap('h_cog_1', 'Türkiye\'nin en doğusu ile en batısı arasında kaç dakika yerel saat farkı vardır?', '76 dakika (19 boylam × 4 dakika).', hot: true),
    Hap('h_cog_2', 'Türkiye hangi enlemler arasındadır?', '36° ve 42° kuzey enlemleri.'),
    Hap('h_cog_3', 'Dağların güney yamaçlarının daha sıcak olmasının nedeni hangi konum özelliğidir?', 'Matematik konum: Türkiye Yengeç Dönencesi\'nin kuzeyindedir, ışınlar güneyden gelir.'),
  ], questions: [
    Question('q_cog_1', 'Türkiye\'nin en doğusu ile en batısı arasındaki yerel saat farkı kaç dakikadır?', ['60', '64', '72', '76', '80'], 3, '45 − 26 = 19 boylam farkı vardır. 19 × 4 = 76 dakika.', level: 1),
    Question('q_cog_2', 'Türkiye\'de dağların güney yamaçlarının kuzey yamaçlarına göre daha sıcak olması aşağıdakilerden hangisiyle açıklanır?', ['Üç tarafının denizlerle çevrili olmasıyla', 'Kuzey yarım kürede ve Yengeç Dönencesi\'nin kuzeyinde olmasıyla', 'Ortalama yükseltinin fazla olmasıyla', 'Doğu yarım kürede olmasıyla', 'Asya ile Avrupa arasında olmasıyla'], 1, 'Türkiye Yengeç Dönencesi\'nin kuzeyinde olduğundan öğle güneşi yıl boyunca güneyden gelir; güney yamaçlar daha çok ışık alır.'),
    Question('q_cog_3', 'Aşağıdakilerden hangisi Türkiye\'nin göreceli (özel) konumunun bir sonucudur?', ['Dört mevsimin belirgin yaşanması', 'Doğu ile batı arasında saat farkı olması', 'Boğazlar sayesinde stratejik öneme sahip olması', 'Gölge boyunun kuzeye doğru uzaması', 'Kuzeye gidildikçe sıcaklığın azalması'], 2, 'Boğazlar ve kıtalar arası köprü olma özel konumla ilgilidir; diğer seçenekler matematik konumun sonuçlarıdır.'),
  ]),
]);
