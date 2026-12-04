// Üretildi: tool/icerik/uret.py — elle değiştirme, content/kaynak/rusca.json dosyasını düzenle.
// ignore_for_file: constant_identifier_names
import '../core/models.dart';

const subject_rusca = Subject(id: 'rusca', name: 'Rusça', color: 0xFFDC2626, topics: [
  Topic(id: 'ru_padezhi', title: 'Haller (падежи) ve edatlar', minutes: 6, summary: [
    SummaryPart('Altı hal', 'Именительный (özne), родительный (-in, yokluk: нет брата), дательный (-e, kime: другу), винительный (nesne, yön: в Москву), творительный (ile: ручкой), предложный (hakkında, -de: о книге, в Москве).'),
    SummaryPart('Yer ve yön', 'в/на + предложный: nerede? (в Москве, в университете). в/на + винительный: nereye? (в Москву, на море).'),
    SummaryPart('Sık kalıplar', 'У меня есть / нет + родительный. Мне двадцать лет (yaş dativ ile). Интересоваться + творительный.'),
    SummaryPart('Zamir ve sıfat uyumu', 'Sıfat ve iyelik zamiri isimle uyar: моя сестра → люблю мою сестру (винительный, dişil).'),
  ], mustKnow: [
    'нет + родительный: нет брата.',
    'Yaş: кому? + лет: Ей двадцать лет.',
    'в + предложный = içinde; в + винительный = içine.',
    'о + предложный: говорить о книге.',
  ], haps: [
    Hap('h_ru_padezhi_1', '\'Moskova\'da\' ve \'Moskova\'ya\' farkı?', 'в Москве (предложный) / в Москву (винительный).', hot: true),
    Hap('h_ru_padezhi_2', '\'Bende yok\' kalıbı hangi hali ister?', 'Родительный: у меня нет брата.', hot: true),
    Hap('h_ru_padezhi_3', 'Yaş nasıl söylenir?', 'Dativ + yaş: Мне двадцать лет.'),
  ], questions: [
    Question('q_ru_padezhi_1', 'Я живу в ---- .', ['Москву', 'Москва', 'Москвой', 'Москве', 'Москвы'], 3, 'Nerede? → в + предложный: в Москве.', level: 1),
    Question('q_ru_padezhi_2', 'Я еду в ---- .', ['Москва', 'Москвой', 'Москвы', 'Москву', 'Москве'], 3, 'Nereye? → в + винительный: в Москву.', level: 1),
    Question('q_ru_padezhi_3', 'У меня нет ---- .', ['брату', 'брате', 'братом', 'брат', 'брата'], 4, 'нет + родительный: брата.'),
    Question('q_ru_padezhi_4', 'Я дал книгу ---- .', ['другу', 'друг', 'друга', 'другом', 'друге'], 0, 'Kime? → дательный: другу.'),
    Question('q_ru_padezhi_5', 'Я пишу ---- . (kalemle)', ['ручки', 'ручкой', 'ручка', 'ручку', 'ручке'], 1, 'Araç bildiren \'ile\' → творительный: ручкой.'),
    Question('q_ru_padezhi_6', 'Мы говорим о ---- .', ['книга', 'книгу', 'книге', 'книг', 'книгой'], 2, 'о + предложный: о книге.'),
    Question('q_ru_padezhi_7', 'Это машина моего ---- .', ['отец', 'отцу', 'отцом', 'отце', 'отца'], 4, 'Sahiplik → родительный: моего отца.'),
    Question('q_ru_padezhi_8', 'Я люблю ---- сестру.', ['моё', 'моя', 'моей', 'мой', 'мою'], 4, 'Nesne (винительный), dişil: мою сестру.'),
    Question('q_ru_padezhi_9', 'Студенты учатся в ---- .', ['университет', 'университетом', 'университете', 'университету', 'университета'], 2, 'Nerede? → в + предложный: в университете.', level: 1),
    Question('q_ru_padezhi_10', '„Onun (kadının) yirmi yaşı var.“ ---- двадцать лет.', ['Ею', 'Она', 'Ей', 'Ней', 'Её'], 2, 'Yaş, дательный ile söylenir: Ей двадцать лет.'),
  ]),
  Topic(id: 'ru_glagoly', title: 'Fiiller: görünüş, zaman, hareket', minutes: 6, summary: [
    SummaryPart('Fiil görünüşü (вид)', 'Несовершенный (bitmemiş, süreç, tekrar): писал, буду писать. Совершенный (tamamlanmış, sonuç): написал, напишу. Совершенный fiilin şimdiki zamanı yoktur; çekimi gelecek anlatır.'),
    SummaryPart('Hareket fiilleri', 'Tek yön, şu an: идти / ехать (иду, еду). Çok yön, düzenli: ходить / ездить (хожу, езжу). Yaya: идти/ходить; araçla: ехать/ездить.'),
    SummaryPart('Dönüşlü fiiller ve şart', '-ся ekli fiiller: начинаться, интересоваться (+ творительный). Gerçek dışı şart: если бы ... + geçmiş + бы (я пошёл бы).'),
    SummaryPart('Emir ve \'bilmek\'', 'Emir: пиши (sen), пишите (siz). уметь = bir beceriyi bilmek (умею плавать); знать + isim/bilgi (знаю ответ).'),
  ], mustKnow: [
    'весь вечер, часто, каждый день → несовершенный.',
    'уже, наконец, sonuç → совершенный.',
    'Düzenli gidip gelme → ходить/ездить.',
    'интересоваться + творительный.',
  ], haps: [
    Hap('h_ru_glagoly_1', 'писал ve написал farkı?', 'писал: yazıyordum (süreç); написал: yazdım, bitirdim (sonuç).', hot: true),
    Hap('h_ru_glagoly_2', 'идти / ходить farkı?', 'идти: şu an tek yönde; ходить: düzenli, gidip gelme.', hot: true),
    Hap('h_ru_glagoly_3', 'Gerçek dışı şart nasıl kurulur?', 'если бы + geçmiş, ... geçmiş + бы.'),
  ], questions: [
    Question('q_ru_glagoly_1', 'Вчера я весь вечер ---- письмо.', ['написал', 'писал', 'пишу', 'напишу', 'буду писать'], 1, '\'весь вечер\' süreç bildirir → несовершенный вид: писал.'),
    Question('q_ru_glagoly_2', 'Я уже ---- письмо, теперь можно отдохнуть.', ['буду писать', 'написал', 'писал', 'напишу', 'пишу'], 1, '\'уже\' ve sonuç → совершенный вид: написал.'),
    Question('q_ru_glagoly_3', 'Завтра я ---- тебе.', ['позвонила', 'звонить', 'позвоню', 'звонил', 'позвонил'], 2, 'Gelecekte tek ve tamamlanacak eylem: позвоню.', level: 1),
    Question('q_ru_glagoly_4', 'Каждый день я ---- в школу пешком.', ['еду', 'пойду', 'иду', 'хожу', 'езжу'], 3, 'Düzenli ve yaya → ходить: хожу.'),
    Question('q_ru_glagoly_5', 'Смотри, вон ---- автобус!', ['сходит', 'идёт', 'ходил', 'ездит', 'ходит'], 1, 'Şu an tek yönde hareket: идёт (otobüs için de kullanılır).'),
    Question('q_ru_glagoly_6', 'Урок ---- в девять часов.', ['начинается', 'начат', 'начинаю', 'начинать', 'начинает'], 0, 'Ders kendiliğinden başlar: dönüşlü начинается.', level: 1),
    Question('q_ru_glagoly_7', 'Если бы у меня было время, я ---- в кино.', ['пойду', 'пошёл', 'пошёл бы', 'иду', 'ходил'], 2, 'Gerçek dışı şart: если бы ..., geçmiş + бы → пошёл бы.'),
    Question('q_ru_glagoly_8', '„Lütfen yazın!“ (siz) cümlesinin Rusçası hangisidir?', ['Пишите, пожалуйста!', 'Писали, пожалуйста!', 'Пиши, пожалуйста!', 'Пишет, пожалуйста!', 'Писать, пожалуйста!'], 0, 'Siz\'e emir: пишите; пиши \'sen\' içindir.', level: 1),
    Question('q_ru_glagoly_9', 'Я ---- читать по-русски. (Rusça okumayı biliyorum.)', ['умею', 'понимаю', 'изучаю', 'знаю', 'учу'], 0, 'Bir beceriyi bilmek: уметь + mastar → умею читать.'),
    Question('q_ru_glagoly_10', 'Я интересуюсь ---- .', ['музыка', 'музыке', 'музыки', 'музыкой', 'музыку'], 3, 'интересоваться творительный ister: музыкой.'),
  ]),
  Topic(id: 'ru_predlozhenie', title: 'Bağlaçlar, ilgi zamiri, kelime ve çeviri', minutes: 6, summary: [
    SummaryPart('Bağlaçlar', 'потому что / так как (çünkü), хотя (-e rağmen), чтобы (-sın diye, + mastar ya da geçmiş), поэтому (bu yüzden), если (eğer), однако (ancak).'),
    SummaryPart('который', 'İlgi zamiri isimle cinsiyet ve sayıda uyar, hali ise yan cümledeki görevinden gelir: девушка, которую я видел; дом, в котором я живу.'),
    SummaryPart('Soru sözcükleri', 'где (nerede), куда (nereye), откуда (nereden), когда (ne zaman). Dolaylı soruda da aynısı: Я знаю, где он живёт.'),
    SummaryPart('Sık kelimeler', 'больница hastane, дешёвый ↔ дорогой, благодаря (sayesinde, + дательный), из-за (yüzünden, + родительный).'),
  ], mustKnow: [
    'который: cinsiyet/sayı isimden, hal yan cümleden.',
    'чтобы + mastar: amaç.',
    'благодаря + дательный = sayesinde.',
    'жить где? / ехать куда?',
  ], haps: [
    Hap('h_ru_predlozhenie_1', 'который\'un hali nasıl seçilir?', 'Yan cümledeki görevine göre: в котором (nerede), которую (nesne, dişil).', hot: true),
    Hap('h_ru_predlozhenie_2', 'благодаря / из-за farkı?', 'благодаря: sayesinde (olumlu); из-за: yüzünden (olumsuz).', hot: true),
    Hap('h_ru_predlozhenie_3', 'хотя ne demektir?', '-e rağmen, gerçi.'),
  ], questions: [
    Question('q_ru_predlozhenie_1', 'Я не пришёл, ---- был болен.', ['чтобы', 'если', 'хотя', 'поэтому', 'потому что'], 4, 'Neden bildirir: потому что (çünkü).', level: 1),
    Question('q_ru_predlozhenie_2', '---- шёл дождь, мы пошли гулять.', ['Так как', 'Потому что', 'Чтобы', 'Поэтому', 'Хотя'], 4, 'Yağmura rağmen yürüyüşe çıktık: хотя.'),
    Question('q_ru_predlozhenie_3', 'Я пришёл, ---- помочь тебе.', ['потому что', 'чтобы', 'если', 'хотя', 'поэтому'], 1, 'Amaç: чтобы + mastar.'),
    Question('q_ru_predlozhenie_4', 'Это девушка, ---- я вчера видел.', ['которой', 'которую', 'которая', 'который', 'которые'], 1, 'девушка dişil; yan cümlede nesne (винительный) → которую.'),
    Question('q_ru_predlozhenie_5', 'Это дом, в ---- я живу.', ['которым', 'котором', 'которому', 'которого', 'который'], 1, 'в + предложный (nerede), дом eril → в котором.'),
    Question('q_ru_predlozhenie_6', '„Больница“ kelimesinin anlamı hangisidir?', ['hastane', 'istasyon', 'mağaza', 'kütüphane', 'okul'], 0, 'больница = hastane.', level: 1),
    Question('q_ru_predlozhenie_7', '„Дешёвый“ kelimesinin zıt anlamlısı hangisidir?', ['плохой', 'большой', 'старый', 'новый', 'дорогой'], 4, 'дешёвый ucuz; zıttı дорогой pahalı.', level: 1),
    Question('q_ru_predlozhenie_8', '„Однако“ kelimesinin anlamı hangisidir?', ['örneğin', 'bu yüzden', 'çünkü', 'ancak', 'ayrıca'], 3, 'однако = ancak, fakat.'),
    Question('q_ru_predlozhenie_9', '„Благодаря интернету люди могут учиться дома.“ cümlesinin Türkçesi hangisidir?', ['İnternet yüzünden insanlar evde kalıyor.', 'İnsanlar evde internet olmadan öğreniyor.', 'İnternet sayesinde insanlar evde öğrenebiliyor.', 'İnternete rağmen insanlar evde öğrenemiyor.', 'İnsanlar interneti evde kullanmayı öğreniyor.'], 2, 'благодаря = sayesinde; могут учиться = öğrenebilirler.', level: 3),
    Question('q_ru_predlozhenie_10', 'Я знаю, ---- он живёт.', ['откуда', 'где', 'чтобы', 'куда', 'который'], 1, 'жить \'nerede\' sorusuna cevap verir: где.'),
  ]),
]);
