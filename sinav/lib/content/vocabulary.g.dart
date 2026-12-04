// Üretildi: tool/icerik/uret.py — elle değiştirme, content/kaynak/vocabulary.json dosyasını düzenle.
// ignore_for_file: constant_identifier_names
import '../core/models.dart';

const subject_vocabulary = Subject(id: 'vocabulary', name: 'Vocabulary', color: 0xFF14B8A6, topics: [
  Topic(id: 'academic_verbs', title: 'Akademik Fiiller 1', minutes: 3, summary: [
    SummaryPart('Neden önemli?', 'YDS ve YÖKDİL kelime sorularında akademik fiiller sık çıkar. Anlamı yakın fiilleri bağlamdan ayırt etmek gerekir.'),
    SummaryPart('Sık çıkanlar', 'enhance (geliştirmek, artırmak), undermine (zayıflatmak), derive (elde etmek, türemek), comprise (oluşmak), mitigate (hafifletmek), sustain (sürdürmek), allocate (tahsis etmek), assess (değerlendirmek).'),
  ], mustKnow: [
    'mitigate = alleviate = hafifletmek.',
    'undermine ≈ weaken (zayıflatmak); enhance ≈ improve.',
  ], haps: [
    Hap('h_voc_1', 'mitigate', 'hafifletmek (≈ alleviate, ease)', hot: true),
    Hap('h_voc_2', 'undermine', 'zayıflatmak, baltalamak (≈ weaken)', hot: true),
    Hap('h_voc_3', 'allocate', 'tahsis etmek, ayırmak (≈ assign)'),
    Hap('h_voc_4', 'comprise', 'oluşmak, içermek (≈ consist of)'),
  ], questions: [
    Question('q_voc_1', 'Planting trees along the river is expected to ---- the effects of seasonal flooding.', ['mitigate', 'comprise', 'derive', 'allocate', 'assess'], 0, '"Etkilerini hafifletmek" anlamı: mitigate.', level: 1),
    Question('q_voc_2', 'Repeated budget cuts may seriously ---- the quality of public education.', ['enhance', 'undermine', 'sustain', 'allocate', 'derive'], 1, 'Bütçe kesintileri kaliteyi zayıflatır: undermine.'),
    Question('q_voc_3', 'The committee will ---- additional funds to projects that support rural schools.', ['allocate', 'undermine', 'mitigate', 'comprise', 'resemble'], 0, 'Kaynak ayırmak: allocate.', level: 1),
  ]),
]);
