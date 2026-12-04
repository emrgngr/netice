// Üretildi: tool/icerik/uret.py — elle değiştirme, content/kaynak/almanca.json dosyasını düzenle.
// ignore_for_file: constant_identifier_names
import '../core/models.dart';

const subject_almanca = Subject(id: 'almanca', name: 'Almanca', color: 0xFFB45309, topics: [
  Topic(id: 'de_kasus', title: 'Artikel, haller ve edatlar', minutes: 6, summary: [
    SummaryPart('Dört hal (Kasus)', 'Nominativ (özne: der/die/das), Akkusativ (nesne: den/die/das), Dativ (-e hali: dem/der/dem, çoğulda den + -n), Genitiv (-in hali: des/der/des; eril ve nötr isim -s/-es alır).'),
    SummaryPart('Edatların istediği hal', 'Hep Akkusativ: durch, für, gegen, ohne, um. Hep Dativ: aus, bei, mit, nach, seit, von, zu, gegenüber. Genitiv: trotz, wegen, während, statt, innerhalb.'),
    SummaryPart('İki yönlü edatlar', 'an, auf, hinter, in, neben, über, unter, vor, zwischen: \'Wohin?\' (hareket, yön) → Akkusativ; \'Wo?\' (durum, yer) → Dativ. Er legt das Buch auf den Tisch / Das Buch liegt auf dem Tisch.'),
    SummaryPart('Sıfat çekimi', 'Belirli artikelden sonra çoğunlukla -e/-en (der neue Wagen, den neuen Wagen); belirsiz artikelde sıfat cinsiyeti gösterir (ein neuer Wagen, ein neues Auto). Akkusativ eril her zaman -en: einen neuen Wagen.'),
  ], mustKnow: [
    'helfen, danken, gefallen, gehören fiilleri Dativ ister.',
    'Şehir ve ülke adına gidiş: nach Berlin; kişiye ya da yere: zum Arzt, zur Schule.',
    'Wechselpräpositionen: wohin → Akk, wo → Dat.',
    'Dativ çoğulda isim -n alır: mit den Kindern.',
  ], haps: [
    Hap('h_de_kasus_1', 'Hep Akkusativ isteyen edatlar?', 'durch, für, gegen, ohne, um (kısaca: DOGFU).', hot: true),
    Hap('h_de_kasus_2', 'Hep Dativ isteyen edatlar?', 'aus, bei, mit, nach, seit, von, zu.', hot: true),
    Hap('h_de_kasus_3', 'trotz / wegen hangi hali ister?', 'Genitiv: trotz des Regens, wegen des Streiks.'),
  ], questions: [
    Question('q_de_kasus_1', 'Ich helfe ---- alten Mann beim Einsteigen.', ['das', 'dem', 'des', 'den', 'der'], 1, 'helfen Dativ ister; Mann eril → dem alten Mann.', level: 1),
    Question('q_de_kasus_2', 'Wir fahren morgen ---- Berlin.', ['in', 'bei', 'nach', 'an', 'zu'], 2, 'Artikelsiz şehir ve ülke adlarına gidişte \'nach\' kullanılır.', level: 1),
    Question('q_de_kasus_3', 'Trotz ---- schlechten Wetters fand das Konzert statt.', ['dem', 'des', 'die', 'den', 'der'], 1, 'trotz Genitiv ister; Wetter nötr → des schlechten Wetters.'),
    Question('q_de_kasus_4', 'Er legt das Buch auf ---- Tisch.', ['den', 'des', 'die', 'dem', 'der'], 0, 'legen hareket bildirir (Wohin?) → Akkusativ: auf den Tisch.'),
    Question('q_de_kasus_5', 'Das Buch liegt auf ---- Tisch.', ['die', 'des', 'dem', 'den', 'der'], 2, 'liegen durum bildirir (Wo?) → Dativ: auf dem Tisch.'),
    Question('q_de_kasus_6', 'Ich habe einen ---- Wagen gekauft.', ['neuem', 'neuen', 'neues', 'neuer', 'neue'], 1, 'Akkusativ eril, belirsiz artikel: einen neuen Wagen.'),
    Question('q_de_kasus_7', 'Das ist das Auto ---- Lehrerin.', ['den', 'der', 'die', 'des', 'dem'], 1, 'Sahiplik Genitiv; Lehrerin dişil → der Lehrerin.'),
    Question('q_de_kasus_8', 'Sie wartet schon seit ---- Stunde auf den Bus.', ['ein', 'eines', 'eine', 'einen', 'einer'], 4, 'seit Dativ ister; Stunde dişil → seit einer Stunde.'),
    Question('q_de_kasus_9', 'Ohne ---- Hilfe hätte ich es nicht geschafft.', ['dein', 'deine', 'deiner', 'deinem', 'deinen'], 1, 'ohne Akkusativ ister; Hilfe dişil → ohne deine Hilfe.'),
    Question('q_de_kasus_10', 'Mit ---- Kindern spielt der Vater im Garten.', ['der', 'des', 'die', 'dem', 'den'], 4, 'mit Dativ ister; Dativ çoğul → mit den Kindern.', level: 1),
  ]),
  Topic(id: 'de_verben', title: 'Fiiller: zamanlar, edilgen, kip', minutes: 6, summary: [
    SummaryPart('Perfekt ve Präteritum', 'Konuşmada geçmiş çoğunlukla Perfekt: haben/sein + Partizip II. Hareket ve durum değişikliği fiilleri (gehen, fahren, kommen, abfahren, sterben) \'sein\' ile kurulur.'),
    SummaryPart('Plusquamperfekt', 'Geçmişteki bir olaydan daha önce olanı anlatır: hatte/war + Partizip II. \'nachdem\' çoğunlukla bu zamanla gelir.'),
    SummaryPart('Passiv', 'werden + Partizip II: Das Haus wird gebaut. Geçmiş: wurde gebaut. Kip fiiliyle: muss gemacht werden.'),
    SummaryPart('Konjunktiv II ve I', 'Gerçek dışı dilek ve şart: hätte, wäre, würde + mastar (Wenn ich Zeit hätte, würde ich reisen). Dolaylı anlatımda Konjunktiv I: Er sagte, er sei krank.'),
  ], mustKnow: [
    'dürfen = izinli olmak; nicht dürfen = yasak.',
    'müssen = zorunluluk; nicht müssen = gerek yok.',
    'Edatlı fiiller: sich freuen auf (gelecek), sich freuen über (olmuş), warten auf, denken an.',
    'Yan cümlede çekimli fiil sona gider.',
  ], haps: [
    Hap('h_de_verben_1', 'gehen, fahren, kommen Perfekt\'te hangi yardımcı fiili alır?', 'sein: ich bin gegangen.', hot: true),
    Hap('h_de_verben_2', 'Edilgen (Passiv) nasıl kurulur?', 'werden + Partizip II (geçmişte: wurde).', hot: true),
    Hap('h_de_verben_3', 'sich freuen auf / über farkı?', 'auf: beklenen gelecek; über: olmuş, sahip olunan şey.'),
  ], questions: [
    Question('q_de_verben_1', 'Gestern ---- ich ins Kino gegangen.', ['hatte', 'war', 'bin', 'wurde', 'habe'], 2, 'gehen hareket fiilidir; Perfekt \'sein\' ile: ich bin gegangen.', level: 1),
    Question('q_de_verben_2', 'Als ich ankam, ---- der Zug schon abgefahren.', ['hat', 'ist', 'hatte', 'war', 'wurde'], 3, 'Geçmişten daha önce: Plusquamperfekt; abfahren \'sein\' alır → war abgefahren.'),
    Question('q_de_verben_3', 'Das Haus ---- im Jahr 1900 gebaut.', ['wird', 'hatte', 'wurde', 'worden', 'hat'], 2, 'Geçmiş zamanda edilgen: wurde + Partizip II.'),
    Question('q_de_verben_4', 'Wenn ich mehr Zeit ----, würde ich eine neue Sprache lernen.', ['hat', 'hätte', 'habe', 'hatte', 'haben'], 1, 'Gerçek dışı şart: Konjunktiv II → hätte.'),
    Question('q_de_verben_5', 'Hier ---- man nicht rauchen. Es ist verboten.', ['muss', 'möchte', 'will', 'mag', 'darf'], 4, 'Yasak \'nicht dürfen\' ile anlatılır.', level: 1),
    Question('q_de_verben_6', 'Die Briefe müssen heute noch ---- werden.', ['geschickt', 'schickt', 'schickend', 'schicken', 'geschickten'], 0, 'Kip fiilli edilgen: müssen + Partizip II + werden.'),
    Question('q_de_verben_7', 'Er sagte, er ---- krank.', ['seien', 'sein', 'gewesen', 'sei', 'seid'], 3, 'Dolaylı anlatımda Konjunktiv I: er sei.'),
    Question('q_de_verben_8', 'Sie hat das Fenster ----, weil es kalt war.', ['schließen', 'schloss', 'geschlossen', 'geschliessen', 'geschlosst'], 2, 'schließen düzensizdir: Partizip II \'geschlossen\'.', level: 1),
    Question('q_de_verben_9', 'Nachdem er gegessen ----, ging er spazieren.', ['habe', 'war', 'hat', 'ist', 'hatte'], 4, 'nachdem + Plusquamperfekt; essen \'haben\' alır → hatte gegessen.'),
    Question('q_de_verben_10', 'Ich freue mich schon ---- das nächste Wochenende.', ['mit', 'an', 'auf', 'für', 'über'], 2, 'Gelecekte beklenen şey için \'sich freuen auf\'.'),
  ]),
  Topic(id: 'de_satz', title: 'Bağlaçlar, yan cümle, kelime ve çeviri', minutes: 6, summary: [
    SummaryPart('Yan cümle bağlaçları', 'weil (çünkü), obwohl (-e rağmen), damit (-sın diye), dass (-dığını), ob (-ıp -madığını), als (geçmişte bir kez -dığında), wenn (her -dığında / -ırsa). Çekimli fiil sona gider.'),
    SummaryPart('Bağlaç zarfları', 'deshalb/deswegen (bu yüzden), trotzdem (yine de), dann (sonra): kendinden sonra fiil gelir (Er war müde, trotzdem arbeitete er).'),
    SummaryPart('İlgi zamirleri', 'der/die/das, Dativ\'de dem/der/dem, çoğul Dativ denen, Genitiv dessen/deren. Hal, ilgi cümlesindeki görevine göre seçilir.'),
    SummaryPart('Okuma ve çeviri', 'YDS\'de anlamca en yakın Türkçe cümle aranır: önce bağlacı (obwohl, weil, damit) ve zamanı belirle, sonra olumsuzluk ve karşılaştırmaya bak.'),
  ], mustKnow: [
    'als: geçmişte tek olay; wenn: tekrar eden ya da şart.',
    'ob: dolaylı soru (Ich weiß nicht, ob...).',
    'trotzdem / deshalb\'tan sonra özne-fiil yer değiştirir.',
    'Çeviride bağlacın anlamı cevabı belirler.',
  ], haps: [
    Hap('h_de_satz_1', 'weil ile denn farkı?', 'İkisi de \'çünkü\'; weil yan cümle (fiil sonda), denn ana cümle (fiil ikinci).', hot: true),
    Hap('h_de_satz_2', 'als / wenn farkı?', 'als: geçmişte bir kez; wenn: her seferinde ya da şart.'),
    Hap('h_de_satz_3', 'obwohl ile trotzdem farkı?', 'obwohl yan cümle bağlacı; trotzdem ana cümlede zarf (fiil hemen ardından).'),
  ], questions: [
    Question('q_de_satz_1', 'Ich bleibe zu Hause, ---- ich krank bin.', ['damit', 'trotzdem', 'deshalb', 'obwohl', 'weil'], 4, 'Neden bildirir: weil (çünkü).', level: 1),
    Question('q_de_satz_2', '---- es regnet, gehen wir spazieren.', ['Damit', 'Obwohl', 'Weil', 'Deshalb', 'Denn'], 1, 'Yağmura rağmen yürüyüş: zıtlık bağlacı obwohl.'),
    Question('q_de_satz_3', 'Er spart Geld, ---- er sich ein Auto kaufen kann.', ['damit', 'weil', 'ob', 'obwohl', 'als'], 0, 'Amaç bildirir: damit (-sın diye).'),
    Question('q_de_satz_4', 'Ich weiß nicht, ---- er morgen kommt.', ['weil', 'dass', 'wenn', 'ob', 'als'], 3, 'Dolaylı evet-hayır sorusu: ob (-ıp -mayacağını).'),
    Question('q_de_satz_5', '---- ich ein Kind war, wohnten wir in Hamburg.', ['Seit', 'Ob', 'Wann', 'Wenn', 'Als'], 4, 'Geçmişte tek bir dönem: als.'),
    Question('q_de_satz_6', 'Das ist der Mann, ---- ich gestern geholfen habe.', ['der', 'dem', 'die', 'den', 'dessen'], 1, 'helfen Dativ ister; eril ilgi zamiri Dativ → dem.'),
    Question('q_de_satz_7', 'Er war müde; ---- arbeitete er weiter.', ['obwohl', 'weil', 'deshalb', 'trotzdem', 'damit'], 3, 'Yorgun olmasına rağmen devam etti: trotzdem (ardından fiil).'),
    Question('q_de_satz_8', 'Das Gegenteil von „billig“ ist ----.', ['kostenlos', 'preiswert', 'arm', 'teuer', 'günstig'], 3, 'billig = ucuz; zıttı teuer = pahalı. günstig ve preiswert eş anlamlıdır.', level: 1),
    Question('q_de_satz_9', '„Die Ursache“ kelimesinin Türkçesi hangisidir?', ['amaç', 'çözüm', 'sonuç', 'deney', 'neden'], 4, 'die Ursache = neden, sebep. Sonuç: die Folge / das Ergebnis.', level: 1),
    Question('q_de_satz_10', '„Obwohl die Forschung viel Geld kostete, brachte sie keine Ergebnisse.“ cümlesinin en uygun Türkçe karşılığı hangisidir?', ['Araştırma az paraya mal olmasına rağmen sonuç getirdi.', 'Araştırma çok paraya mal olsaydı sonuç getirirdi.', 'Araştırma sonuç getirmediği için çok paraya mal oldu.', 'Araştırma çok paraya mal olduğu için sonuç getirmedi.', 'Araştırma çok paraya mal olmasına rağmen sonuç getirmedi.'], 4, 'obwohl = -e rağmen; keine Ergebnisse = sonuç yok.', level: 3),
  ]),
]);
