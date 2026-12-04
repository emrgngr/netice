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
    Question('q_academic_verbs_4', 'The new evidence ---- the theory that the disease spreads through water.', ['refuses', 'forbids', 'delays', 'supports', 'ignores'], 3, 'support = desteklemek; kanıt bir teoriyi destekler.'),
    Question('q_academic_verbs_5', 'Scientists are trying to ---- the causes of the sudden climate change.', ['abandon', 'postpone', 'neglect', 'identify', 'oppose'], 3, 'identify = belirlemek, tespit etmek.'),
    Question('q_academic_verbs_6', 'The company had to ---- 200 workers due to financial problems.', ['recruit', 'reward', 'train', 'promote', 'dismiss'], 4, 'Mali sorun → işten çıkarmak: dismiss.'),
    Question('q_academic_verbs_7', 'Regular exercise can significantly ---- the risk of heart disease.', ['reduce', 'create', 'cause', 'raise', 'ignore'], 0, 'Egzersiz riski azaltır: reduce.', level: 1),
    Question('q_academic_verbs_8', 'The researchers failed to ---- their findings because of the small sample size.', ['deny', 'avoid', 'damage', 'refuse', 'verify'], 4, 'Küçük örneklem → bulguları doğrulayamamak: verify.'),
    Question('q_academic_verbs_9', 'Many species are struggling to ---- to rapidly changing environments.', ['attend', 'attach', 'adopt', 'adapt', 'admit'], 3, 'adapt to = uyum sağlamak; adopt = benimsemek.'),
    Question('q_academic_verbs_10', 'The government plans to ---- a new law to protect endangered animals.', ['reduce', 'seduce', 'deduce', 'introduce', 'produce'], 3, 'introduce a law = yasa getirmek.'),
  ]),
  Topic(id: 'en_adj_adv', title: 'Sıfat, zarf ve isimler', minutes: 5, summary: [
    SummaryPart('Kelime türü', 'Fiili ya da sıfatı zarf (-ly) niteler: completely different. İsmi sıfat niteler: a serious problem. Artikel ve \'of\'tan önce isim gelir: the effectiveness of...'),
    SummaryPart('Sık akademik sıfatlar', 'essential (vazgeçilmez), sufficient / insufficient (yeterli/yetersiz), enormous (çok büyük), contradictory (çelişkili), consistent (tutarlı).'),
    SummaryPart('Sık zarflar', 'severely (ağır biçimde), barely / hardly (zar zor, neredeyse hiç), significantly (önemli ölçüde), gradually (giderek).'),
  ], mustKnow: [
    'barely/hardly olumsuz anlam taşır.',
    'sufficient ↔ insufficient.',
    'consistent ↔ contradictory.',
    'Boşluk türünü (isim/sıfat/zarf) önce belirle.',
  ], haps: [
    Hap('h_en_adj_adv_1', 'barely ne demektir?', 'Zar zor, neredeyse hiç.', hot: true),
    Hap('h_en_adj_adv_2', 'essential ne demektir?', 'Vazgeçilmez, temel.', hot: true),
    Hap('h_en_adj_adv_3', 'contradictory ne demektir?', 'Çelişkili.'),
  ], questions: [
    Question('q_en_adj_adv_1', 'The results were ---- different from what the scientists had expected.', ['completed', 'completing', 'complete', 'completely', 'completion'], 3, 'Sıfatı (different) zarf niteler: completely.', level: 1),
    Question('q_en_adj_adv_2', 'The bridge was ---- damaged in the storm and had to be closed.', ['hardly', 'severely', 'merely', 'barely', 'rarely'], 1, 'Kapatılacak kadar ağır hasar: severely.'),
    Question('q_en_adj_adv_3', 'There is ---- evidence that the drug works; more research is needed.', ['plenty', 'abundant', 'conclusive', 'overwhelming', 'insufficient'], 4, 'Daha fazla araştırma gerekiyorsa kanıt yetersizdir: insufficient.'),
    Question('q_en_adj_adv_4', 'Rainforests are home to an ---- variety of plant and animal species.', ['enormous', 'idle', 'invisible', 'ignorant', 'empty'], 0, 'enormous variety = çok büyük çeşitlilik.'),
    Question('q_en_adj_adv_5', 'The professor\'s explanation was so ---- that even beginners could understand it.', ['confusing', 'complex', 'obscure', 'vague', 'clear'], 4, 'Yeni başlayanlar bile anladıysa açıklama nettir: clear.', level: 1),
    Question('q_en_adj_adv_6', 'Water is ---- for all living things.', ['essential', 'optional', 'rare', 'harmful', 'useless'], 0, 'essential = vazgeçilmez.', level: 1),
    Question('q_en_adj_adv_7', 'The ---- of the new vaccine was tested on thousands of volunteers.', ['effecting', 'effective', 'effectiveness', 'affect', 'effectively'], 2, 'the ... of → isim gerekir: effectiveness.'),
    Question('q_en_adj_adv_8', 'He was ---- able to walk after the accident; he needed help.', ['highly', 'barely', 'greatly', 'fully', 'deeply'], 1, 'Yardıma ihtiyaç duydu → zar zor: barely.'),
    Question('q_en_adj_adv_9', 'Air pollution has become a ---- problem in large cities.', ['serial', 'serious', 'seriousness', 'seriously', 'series'], 1, 'İsmi (problem) sıfat niteler: serious.', level: 1),
    Question('q_en_adj_adv_10', 'The two studies reached ---- conclusions: one supported the theory, the other rejected it.', ['similar', 'parallel', 'consistent', 'contradictory', 'identical'], 3, 'Biri destekliyor, öbürü reddediyor → çelişkili: contradictory.'),
  ]),
  Topic(id: 'en_phrasal', title: 'Phrasal verbs ve edatlar', minutes: 5, summary: [
    SummaryPart('Sık phrasal verbs', 'call off / put off (iptal etmek / ertelemek), carry out (yürütmek), give up (bırakmak), look up (sözlükte bakmak), look after (bakmak), look into (incelemek).'),
    SummaryPart('Fiil + edat', 'depend on, cope with, interested in, responsible for, result in, consist of.'),
    SummaryPart('YDS ipucu', 'Phrasal verb sorularında boşluktan sonraki nesneye ve cümlenin anlamına bak; aynı fiilin farklı edatları seçeneklerde birlikte verilir.'),
  ], mustKnow: [
    'call off = iptal etmek.',
    'carry out = (deney, araştırma) yürütmek.',
    'look into = araştırmak.',
    'cope with = başa çıkmak.',
  ], haps: [
    Hap('h_en_phrasal_1', 'carry out ne demektir?', 'Yürütmek, gerçekleştirmek (deney, araştırma).', hot: true),
    Hap('h_en_phrasal_2', 'look into ne demektir?', 'İncelemek, araştırmak.', hot: true),
    Hap('h_en_phrasal_3', 'cope ---- ?', 'cope with: başa çıkmak.'),
  ], questions: [
    Question('q_en_phrasal_1', 'The meeting was ---- because the manager was ill.', ['called off', 'called for', 'called on', 'called up', 'called in'], 0, 'call off = iptal etmek.'),
    Question('q_en_phrasal_2', 'Scientists are ---- a new experiment to test the theory.', ['carrying out', 'putting off', 'giving up', 'carrying on', 'turning down'], 0, 'carry out an experiment = deney yürütmek.'),
    Question('q_en_phrasal_3', 'She ---- smoking last year and feels much healthier now.', ['looked up', 'gave up', 'took up', 'put up', 'gave in'], 1, 'give up = bırakmak.'),
    Question('q_en_phrasal_4', 'I\'ll ---- the word in the dictionary.', ['look for', 'look up', 'look after', 'look into', 'look forward'], 1, 'look up = sözlükte bakmak.', level: 1),
    Question('q_en_phrasal_5', 'Who will ---- the children while you are at work?', ['put off', 'look up', 'look after', 'give in', 'take off'], 2, 'look after = bakmak, ilgilenmek.', level: 1),
    Question('q_en_phrasal_6', 'The police are ---- the cause of the accident.', ['giving away', 'putting on', 'looking into', 'looking up', 'looking after'], 2, 'look into = incelemek, soruşturmak.'),
    Question('q_en_phrasal_7', 'Many people find it hard to ---- with stress at work.', ['handle', 'solve', 'cope', 'tackle', 'overcome'], 2, 'Yalnız \'cope\' with ile kullanılır: cope with.'),
    Question('q_en_phrasal_8', 'The success of the project depends ---- teamwork.', ['at', 'in', 'with', 'to', 'on'], 4, 'depend on.', level: 1),
    Question('q_en_phrasal_9', 'She is interested ---- modern art.', ['on', 'at', 'in', 'with', 'for'], 2, 'interested in.', level: 1),
    Question('q_en_phrasal_10', 'The flight was ---- because of the heavy fog.', ['put out', 'put through', 'put on', 'put off', 'put up'], 3, 'put off = ertelemek.'),
  ]),
]);
