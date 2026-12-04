// Üretildi: tool/icerik/uret.py — elle değiştirme, content/kaynak/turkce.json dosyasını düzenle.
// ignore_for_file: constant_identifier_names
import '../core/models.dart';

const subject_turkce = Subject(id: 'turkce', name: 'Türkçe', color: 0xFFF59E0B, topics: [
  Topic(id: 'sozcukte_anlam', title: 'Sözcükte Anlam', minutes: 4, summary: [
    SummaryPart('Gerçek anlam', 'Sözcüğün akla gelen ilk ve temel anlamıdır. "Ağacın dalı kırıldı." cümlesinde "dal" gerçek anlamdadır.'),
    SummaryPart('Yan anlam', 'Gerçek anlamla ilgisi koparılmadan kazanılan yeni anlamdır. "Masanın ayağı", "kapının kolu" yan anlama örnektir.'),
    SummaryPart('Mecaz anlam', 'Gerçek anlamından tamamen uzaklaşan kullanımdır. "Bu konuda çok kırıldım." cümlesinde "kırılmak" üzülmek anlamında mecazdır.'),
    SummaryPart('Terim anlam', 'Bir bilim, sanat ya da meslek alanına özgü anlamdır. "Açı" geometride terimdir; "Konuya farklı bir açıdan bak." cümlesinde ise terim değildir.'),
  ], mustKnow: [
    'Yan anlamda gerçek anlamla bağ kopmaz; mecazda kopar.',
    'Terim, yalnız o alanın bağlamında kullanılınca terimdir.',
  ], haps: [
    Hap('h_tur_1', '"Masanın ayağı" hangi anlama örnektir?', 'Yan anlam (benzetme yoluyla, bağ kopmadan).', hot: true),
    Hap('h_tur_2', 'Yan anlam ile mecaz anlamı ayıran temel fark nedir?', 'Yan anlamda gerçek anlamla ilgi sürer; mecazda tamamen kopar.'),
  ], questions: [
    Question('q_tur_1', 'Aşağıdaki cümlelerin hangisinde altı çizili sözcük yan anlamda kullanılmıştır? (altı çizili sözcükler tırnak içindedir)', ['Bahçedeki "ağaç" çok yaşlıydı.', 'Bu "soğuk" tavrına anlam veremedim.', 'Dolabın "kapağı" yine açık kalmış.', 'Çocuk "tatlı" sözlerle herkesi güldürdü.', 'Toplantıda "ağır" bir dil kullandı.'], 2, '"Kapak" dolaba benzetme yoluyla aktarılmıştır, temel anlamla bağı sürer: yan anlam. B, D ve E mecazdır; A gerçek anlamdır.'),
    Question('q_tur_2', 'Aşağıdaki cümlelerin hangisinde "açı" sözcüğü terim anlamıyla kullanılmıştır?', ['Olaya onun açısından bakmalısın.', 'Dik üçgende iki dar açının toplamı 90 derecedir.', 'Bu konuda farklı açılar ortaya kondu.', 'Fotoğrafı güzel bir açıdan çekmiş.', 'Bu bakış açısını paylaşmıyorum.'], 1, 'Geometri bağlamında "açı" terimdir; diğerlerinde bakış yönü anlamındadır.', level: 1),
  ]),
]);
