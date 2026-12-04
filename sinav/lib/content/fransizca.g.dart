// Üretildi: tool/icerik/uret.py — elle değiştirme, content/kaynak/fransizca.json dosyasını düzenle.
// ignore_for_file: constant_identifier_names
import '../core/models.dart';

const subject_fransizca = Subject(id: 'fransizca', name: 'Fransızca', color: 0xFF1D4ED8, topics: [
  Topic(id: 'fr_articles', title: 'Artikeller, edatlar ve zamirler', minutes: 6, summary: [
    SummaryPart('Artikeller', 'Belirli: le, la, l\', les. Belirsiz: un, une, des. Parçalı (bir miktar): du, de la, de l\', des (du pain, de la viande). Olumsuzda belirsiz ve parçalı artikel \'de\' olur: Je n\'ai pas de voiture.'),
    SummaryPart('Yer edatları', 'Şehir: à Paris. Dişil ülke: en France; eril ülke: au Japon; çoğul ülke: aux États-Unis. \'chez\' kişinin yanında/evinde demektir.'),
    SummaryPart('Nesne zamirleri', 'Doğrudan nesne (COD): le, la, les. Dolaylı nesne (à + kişi, COI): lui, leur. \'y\' à + yer/şey yerine, \'en\' de + şey ve miktar yerine geçer.'),
    SummaryPart('Karşılaştırma', 'plus/moins/aussi + sıfat + que. \'bon\' → meilleur, \'bien\' → mieux. Üstünlük: le/la/les plus + sıfat.'),
  ], mustKnow: [
    'Olumsuzda un/une/du/de la/des → de.',
    'en + dişil ülke, au + eril ülke, aux + çoğul.',
    'parler à qn → lui/leur; aller à un endroit → y; vouloir des pommes → en.',
    'Zarf karşılaştırması: plus vite, mieux.',
  ], haps: [
    Hap('h_fr_articles_1', 'Je n\'ai pas ---- voiture boşluğuna ne gelir?', 'de (olumsuzlukta belirsiz artikel de olur).', hot: true),
    Hap('h_fr_articles_2', '\'y\' ve \'en\' zamirleri neyin yerine geçer?', 'y: à + yer/şey; en: de + şey ya da miktar.', hot: true),
    Hap('h_fr_articles_3', 'Ülke adlarında edat?', 'en France (dişil), au Canada (eril), aux États-Unis (çoğul).'),
  ], questions: [
    Question('q_fr_articles_1', 'Je voudrais ---- pain, s\'il vous plaît.', ['des', 'du', 'de l\'', 'de la', 'le'], 1, 'Bir miktar ekmek: parçalı artikel; pain eril → du.', level: 1),
    Question('q_fr_articles_2', 'Elle n\'a pas ---- voiture.', ['du', 'des', 'de', 'la', 'une'], 2, 'Olumsuz cümlede belirsiz artikel \'de\' olur.', level: 1),
    Question('q_fr_articles_3', 'Nous allons ---- Paris demain.', ['dans', 'chez', 'au', 'à', 'en'], 3, 'Şehir adlarıyla \'à\' kullanılır.', level: 1),
    Question('q_fr_articles_4', 'Il habite ---- France depuis dix ans.', ['aux', 'en', 'à', 'chez', 'au'], 1, 'France dişil ülke → en France.'),
    Question('q_fr_articles_5', 'Ils sont allés ---- États-Unis.', ['au', 'en', 'des', 'à', 'aux'], 4, 'Çoğul ülke adı → aux États-Unis.'),
    Question('q_fr_articles_6', 'Tu connais Marie ? — Oui, je ---- connais bien.', ['lui', 'y', 'leur', 'le', 'la'], 4, 'connaître doğrudan nesne alır; Marie dişil → la.'),
    Question('q_fr_articles_7', 'Tu as parlé à Paul ? — Oui, je ---- ai parlé hier.', ['lui', 'le', 'leur', 'la', 'y'], 0, 'parler à + kişi → dolaylı nesne, tekil → lui.'),
    Question('q_fr_articles_8', 'Tu vas à la bibliothèque ? — Oui, j\'---- vais cet après-midi.', ['lui', 'y', 'le', 'en', 'la'], 1, 'à + yer yerine \'y\' gelir.'),
    Question('q_fr_articles_9', 'Tu veux des pommes ? — Oui, j\'---- veux trois.', ['y', 'en', 'lui', 'les', 'leur'], 1, 'Miktar bildiren de/des + isim yerine \'en\' gelir.'),
    Question('q_fr_articles_10', 'C\'est la ---- maison de la rue.', ['mieux', 'plus bien', 'plus beau', 'plus belle', 'belle plus'], 3, 'Üstünlük: la plus + sıfat; maison dişil → la plus belle.'),
  ]),
  Topic(id: 'fr_temps', title: 'Zamanlar, subjonctif, şart ve edilgen', minutes: 6, summary: [
    SummaryPart('Passé composé ve imparfait', 'Passé composé: belli, bitmiş olay (Hier, je suis allé...). Imparfait: geçmişteki alışkanlık, süreç, betimleme (Quand j\'étais petit, j\'allais...). Hareket fiilleri ve dönüşlü fiiller être ile kurulur.'),
    SummaryPart('Plus-que-parfait ve futur', 'Plus-que-parfait (avait/était + participe): geçmişten daha önce. Futur simple: irai, ferai, réussirai.'),
    SummaryPart('Si\'li şart cümleleri', 'Si + présent → futur (Si tu travailles, tu réussiras). Si + imparfait → conditionnel présent (Si j\'avais de l\'argent, j\'achèterais...).'),
    SummaryPart('Subjonctif ve edilgen', 'il faut que, vouloir que, bien que, pour que, douter que → subjonctif (que tu fasses, qu\'il ait). Edilgen: être + participe passé (Le pont a été construit).'),
  ], mustKnow: [
    'aller, venir, arriver, partir, naître → être ile passé composé.',
    'Si + imparfait → conditionnel; si\'den sonra futur/conditionnel gelmez.',
    'il faut que / bien que / pour que → subjonctif.',
    'bien (zarf) → mieux; vite (zarf) → plus vite.',
  ], haps: [
    Hap('h_fr_temps_1', 'Si + imparfait\'ten sonra ne gelir?', 'Conditionnel présent: Si j\'avais..., j\'achèterais.', hot: true),
    Hap('h_fr_temps_2', '\'Il faut que\' ne ister?', 'Subjonctif: il faut que tu fasses.', hot: true),
    Hap('h_fr_temps_3', 'Passé composé mi imparfait mi?', 'Bitmiş tek olay → passé composé; alışkanlık/betimleme → imparfait.'),
  ], questions: [
    Question('q_fr_temps_1', 'Hier, nous ---- au cinéma.', ['irons', 'irions', 'avons allé', 'allons', 'sommes allés'], 4, 'Belli geçmiş olay: passé composé; aller \'être\' alır → sommes allés.', level: 1),
    Question('q_fr_temps_2', 'Quand j\'étais petit, je ---- souvent chez mes grands-parents.', ['irais', 'suis allé', 'irai', 'vais', 'allais'], 4, 'Geçmişteki alışkanlık imparfait ile anlatılır: j\'allais.'),
    Question('q_fr_temps_3', 'Il faut que tu ---- tes devoirs.', ['fais', 'as fait', 'feras', 'ferais', 'fasses'], 4, 'il faut que → subjonctif: que tu fasses.'),
    Question('q_fr_temps_4', 'Si j\'avais de l\'argent, j\'---- une maison.', ['achète', 'achèterais', 'achèterai', 'achetais', 'aie acheté'], 1, 'Si + imparfait → conditionnel présent: j\'achèterais.'),
    Question('q_fr_temps_5', 'Si tu travailles bien, tu ---- l\'examen.', ['avais réussi', 'réussissais', 'réussirais', 'réussiras', 'réussisses'], 3, 'Si + présent → futur simple: tu réussiras.'),
    Question('q_fr_temps_6', 'Le pont ---- construit en 1890.', ['est', 'a', 'avait', 'sera', 'a été'], 4, 'Geçmişte edilgen: a été + participe passé.'),
    Question('q_fr_temps_7', 'Je doute qu\'il ---- raison.', ['a', 'aura', 'aurait', 'avait', 'ait'], 4, 'douter que → subjonctif: qu\'il ait.'),
    Question('q_fr_temps_8', 'Quand elle est arrivée, le film ---- déjà commencé.', ['avait', 'ait', 'a', 'commençait', 'aura'], 0, 'Geçmişteki olaydan önce olan: plus-que-parfait → avait commencé.'),
    Question('q_fr_temps_9', 'Demain, nous ---- à la plage.', ['allâmes', 'irions', 'irons', 'sommes allés', 'allions'], 2, 'Gelecek: futur simple → nous irons.', level: 1),
    Question('q_fr_temps_10', 'Elle parle ---- que son frère.', ['plus rapide', 'mieux vite', 'plus vite', 'meilleure', 'plus bonne'], 2, 'Fiili niteleyen zarf karşılaştırılır: plus vite.'),
  ]),
  Topic(id: 'fr_phrase', title: 'Bağlaçlar, ilgi zamirleri, kelime ve çeviri', minutes: 6, summary: [
    SummaryPart('Bağlaçlar', 'parce que / puisque (çünkü), bien que + subjonctif (-e rağmen), pour que + subjonctif (-sın diye), donc (bu yüzden), pourtant / cependant (yine de, ancak).'),
    SummaryPart('İlgi zamirleri', 'qui (özne), que (nesne), où (yer/zaman), dont (de ile kurulan fiil ya da isim: parler de → dont).'),
    SummaryPart('Sık kelimeler', 'augmenter ↔ diminuer, la santé (sağlık), l\'environnement (çevre), grâce à (sayesinde), à cause de (yüzünden), malgré (rağmen).'),
    SummaryPart('Çeviri tekniği', 'Önce bağlacı ve olumlu/olumsuz yapıyı bul; grâce à = sayesinde, malgré = rağmen. Anlamı ters çeviren şıkları ele.'),
  ], mustKnow: [
    'qui özne, que nesne yerine geçer.',
    'parler de / avoir besoin de → dont.',
    'bien que ve pour que subjonctif ister.',
    'grâce à (olumlu sebep), à cause de (olumsuz sebep).',
  ], haps: [
    Hap('h_fr_phrase_1', 'dont ne zaman kullanılır?', 'Fiil ya da sıfat \'de\' ile kurulduğunda: le livre dont je parle.', hot: true),
    Hap('h_fr_phrase_2', 'bien que hangi kipi ister?', 'Subjonctif: bien qu\'il pleuve.'),
    Hap('h_fr_phrase_3', 'grâce à / à cause de farkı?', 'grâce à: sayesinde (olumlu); à cause de: yüzünden (olumsuz).'),
  ], questions: [
    Question('q_fr_phrase_1', 'Je reste à la maison ---- je suis malade.', ['bien que', 'pourtant', 'pour que', 'parce que', 'donc'], 3, 'Neden: parce que (çünkü).', level: 1),
    Question('q_fr_phrase_2', '---- il pleuve, nous sortirons.', ['Donc', 'Puisqu\'', 'Bien qu\'', 'Parce qu\'', 'Comme'], 2, 'pleuve subjonctiftir; zıtlık: bien que (-e rağmen).'),
    Question('q_fr_phrase_3', 'Je parle lentement ---- tu comprennes.', ['si', 'pour que', 'parce que', 'quand', 'bien que'], 1, 'Amaç: pour que + subjonctif.'),
    Question('q_fr_phrase_4', 'C\'est le livre ---- je t\'ai parlé.', ['que', 'qui', 'dont', 'où', 'lequel'], 2, 'parler de → ilgi zamiri dont.'),
    Question('q_fr_phrase_5', 'La ville ---- je suis né est petite.', ['qui', 'laquelle', 'où', 'que', 'dont'], 2, 'Yer bildiren ilgi zamiri: où.'),
    Question('q_fr_phrase_6', 'L\'homme ---- parle est mon professeur.', ['que', 'dont', 'lequel', 'où', 'qui'], 4, 'İlgi cümlesinin öznesi: qui.', level: 1),
    Question('q_fr_phrase_7', 'Le contraire de « augmenter » est ----.', ['accroître', 'ajouter', 'élever', 'diminuer', 'grandir'], 3, 'augmenter = artmak; zıttı diminuer = azalmak.', level: 1),
    Question('q_fr_phrase_8', '« Pourtant » kelimesinin Türkçe karşılığı hangisidir?', ['bu yüzden', 'ayrıca', 'çünkü', 'yine de', 'örneğin'], 3, 'pourtant = yine de, buna rağmen.'),
    Question('q_fr_phrase_9', '« La santé » kelimesinin anlamı hangisidir?', ['mutluluk', 'eğitim', 'kalabalık', 'sağlık', 'güvenlik'], 3, 'la santé = sağlık.', level: 1),
    Question('q_fr_phrase_10', '« Grâce aux nouvelles technologies, les médecins peuvent diagnostiquer les maladies plus tôt. » cümlesinin en uygun Türkçe karşılığı hangisidir?', ['Yeni teknolojiler sayesinde doktorlar hastalıkları daha erken teşhis edebiliyor.', 'Doktorlar yeni teknolojiler sayesinde hastalıkları daha geç teşhis ediyor.', 'Doktorlar, hastalıkları erken teşhis etmek için yeni teknolojiler geliştiriyor.', 'Yeni teknolojilere rağmen doktorlar hastalıkları daha erken teşhis edemiyor.', 'Yeni teknolojiler, doktorların hastalıkları tedavi etmesini zorlaştırıyor.'], 0, 'grâce à = sayesinde; plus tôt = daha erken; peuvent = -ebiliyor.', level: 3),
  ]),
]);
