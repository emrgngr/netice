// Üretildi: tool/icerik/uret.py — elle değiştirme, content/kaynak/matematik.json dosyasını düzenle.
// ignore_for_file: constant_identifier_names
import '../core/models.dart';

const subject_matematik = Subject(id: 'matematik', name: 'Matematik', color: 0xFF10B981, topics: [
  Topic(id: 'temel_kavramlar', title: 'Temel Kavramlar', minutes: 5, summary: [
    SummaryPart('Sayı kümeleri', 'Doğal sayılar 0, 1, 2, ... Tam sayılar negatifleri de içerir. Rasyonel sayılar a/b (b ≠ 0) biçiminde yazılabilir.'),
    SummaryPart('Asal sayılar', 'Yalnız 1\'e ve kendisine bölünebilen 1\'den büyük doğal sayılardır. En küçük asal sayı 2\'dir ve çift olan tek asal sayıdır. 1 asal değildir.'),
    SummaryPart('Tek ve çift', 'Tek + tek = çift, tek × tek = tek; çarpanlardan biri çiftse çarpım çifttir. Sıfır çift sayıdır.'),
    SummaryPart('Ardışık sayılar', 'n\'den başlayan ardışık k terimin toplamı: k × (ilk + son) / 2. 1\'den n\'ye kadar toplam n(n+1)/2\'dir.'),
  ], mustKnow: [
    '1 asal değildir; 2 tek çift asaldır.',
    '0 çift sayıdır.',
    '1 + 2 + ... + n = n(n+1)/2.',
  ], haps: [
    Hap('h_mat_1', '1\'den 20\'ye kadar doğal sayıların toplamı kaçtır?', '20 × 21 / 2 = 210.', hot: true),
    Hap('h_mat_2', 'Çift olan tek asal sayı hangisidir?', '2.'),
    Hap('h_mat_3', '0 tek mi çift mi?', 'Çift.'),
  ], questions: [
    Question('q_mat_1', '1\'den 30\'a kadar olan doğal sayıların toplamı kaçtır?', ['435', '450', '465', '480', '496'], 2, '30 × 31 / 2 = 465.', level: 1),
    Question('q_mat_2', 'a, b ve c birer tam sayı olmak üzere a × b tek ve b + c çift ise aşağıdakilerden hangisi kesinlikle tektir?', ['a + c', 'a × c', 'a + b', 'b × c + 1', 'a + b + c + 1'], 1, 'a × b tek ise a ve b tektir. b + c çift ve b tek olduğundan c de tektir. Tek × tek = tek, dolayısıyla a × c tektir.', level: 3),
    Question('q_mat_3', '10 ile 30 arasında kaç tane asal sayı vardır?', ['4', '5', '6', '7', '8'], 2, '11, 13, 17, 19, 23, 29: toplam 6 asal sayı.'),
  ]),
]);
