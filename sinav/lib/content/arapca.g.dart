// Üretildi: tool/icerik/uret.py — elle değiştirme, content/kaynak/arapca.json dosyasını düzenle.
// ignore_for_file: constant_identifier_names
import '../core/models.dart';

const subject_arapca = Subject(id: 'arapca', name: 'Arapça', color: 0xFF7C3AED, topics: [
  Topic(id: 'ar_isim', title: 'İsim: i\'râb, tamlama, sıfat, işaret', minutes: 6, summary: [
    SummaryPart('İ\'râb (hal)', 'Merfû (-u): özne, mübteda, haber. Mansûb (-a): nesne, kâne\'nin haberi, inne\'nin ismi. Mecrûr (-i): harf-i cerden sonra ve tamlamada muzâfun ileyh.'),
    SummaryPart('İsim tamlaması (izâfet)', 'Tamlanan (muzâf) \'el\' almaz ve tenvin almaz; tamlayan (muzâfun ileyh) mecrûr olur: كِتَابُ الطَّالِبِ (öğrencinin kitabı).'),
    SummaryPart('Sıfat tamlaması', 'Sıfat; belirlilik, cinsiyet, sayı ve i\'râbda mevsufa uyar: بِنْتًا جَمِيلَةً, الْبَيْتُ الْكَبِيرُ.'),
    SummaryPart('Kâne ve inne', 'كَانَ ve kardeşleri: ismi merfû, haberi mansûb (كَانَ الْجَوُّ بَارِدًا). إِنَّ ve kardeşleri: ismi mansûb, haberi merfû (إِنَّ الطَّالِبَ مُجْتَهِدٌ).'),
    SummaryPart('Sayı ve çoğul', 'İkil (tesniye) merfû -âni, mansûb/mecrûr -ayni. Eril sağlam çoğul -ûne / -îne. 3–10 sayıları sayılan isimle cinsiyet bakımından ters olur: ثَلَاثَةُ كُتُبٍ.'),
  ], mustKnow: [
    'Harf-i cerden sonraki isim mecrûr olur.',
    'Muzâf el ve tenvin almaz.',
    'Kâne haberi mansûb, inne ismi mansûb.',
    '3–10 sayıları sayılana ters cinsiyette, sayılan çoğul ve mecrûr.',
  ], haps: [
    Hap('h_ar_isim_1', 'كَانَ ismini ve haberini nasıl etkiler?', 'İsmi merfû kalır, haberi mansûb olur.', hot: true),
    Hap('h_ar_isim_2', 'إِنَّ ismini ve haberini nasıl etkiler?', 'İsmi mansûb olur, haberi merfû kalır.', hot: true),
    Hap('h_ar_isim_3', '\'Üç kitap\' nasıl söylenir?', 'ثَلَاثَةُ كُتُبٍ (kitap eril → sayı dişil biçimde).'),
  ], questions: [
    Question('q_ar_isim_1', 'ذَهَبْتُ إِلَى ---- .', ['مَدْرَسَتَانِ', 'الْمَدْرَسَةَ', 'الْمَدْرَسَةِ', 'مَدْرَسَةٌ', 'الْمَدْرَسَةُ'], 2, 'إِلَى harf-i cerdir; ardından gelen isim mecrûr olur: إِلَى الْمَدْرَسَةِ.', level: 1),
    Question('q_ar_isim_2', 'هٰذَا كِتَابُ ---- .', ['الطَّالِبِ', 'طَالِبٌ', 'الطَّالِبُ', 'الطَّالِبَ', 'طَالِبًا'], 0, 'İsim tamlamasında tamlayan (muzâfun ileyh) mecrûr olur.', level: 1),
    Question('q_ar_isim_3', 'رَأَيْتُ بِنْتًا ---- .', ['جَمِيلَةٌ', 'جَمِيلٍ', 'جَمِيلَةً', 'الْجَمِيلَةَ', 'جَمِيلًا'], 2, 'Sıfat mevsufa uyar: belirsiz, dişil, mansûb → جَمِيلَةً.'),
    Question('q_ar_isim_4', 'إِنَّ ---- مُجْتَهِدٌ.', ['الطَّالِبِ', 'طَالِبٍ', 'طَالِبٌ', 'الطَّالِبُ', 'الطَّالِبَ'], 4, 'إِنَّ ismini mansûb yapar: إِنَّ الطَّالِبَ.'),
    Question('q_ar_isim_5', 'كَانَ الْجَوُّ ---- .', ['بَارِدًا', 'بَارِدٍ', 'الْبَارِدُ', 'بَارِدٌ', 'بَارِدَةٌ'], 0, 'كَانَ haberini mansûb yapar: بَارِدًا.'),
    Question('q_ar_isim_6', '„İki öğrenci geldi.“ anlamındaki cümlede boşluğa ne gelir? جَاءَ ---- .', ['الطَّالِبَيْنِ', 'الطَّالِبَانِ', 'الطَّالِبَتَيْنِ', 'الطَّالِبُ', 'الطُّلَّابُ'], 1, 'Özne merfû; ikil (tesniye) merfûda -âni eki alır: الطَّالِبَانِ.'),
    Question('q_ar_isim_7', '„Öğretmenler (erkek) geldi.“ anlamındaki cümlede boşluğa ne gelir? جَاءَ ---- .', ['الْمُعَلِّمَاتُ', 'الْمُعَلِّمُ', 'الْمُعَلِّمَانِ', 'الْمُعَلِّمِينَ', 'الْمُعَلِّمُونَ'], 4, 'Eril sağlam çoğul merfûda -ûne alır: الْمُعَلِّمُونَ.'),
    Question('q_ar_isim_8', '„Onun (kadının) kitabı“ hangisidir?', ['كِتَابِي', 'كِتَابُهَا', 'كِتَابُكِ', 'كِتَابُهُ', 'كِتَابُهُمْ'], 1, 'هَا eki \'onun (dişil)\' anlamındadır: كِتَابُهَا.', level: 1),
    Question('q_ar_isim_9', '„Masanın üstünde“ anlamındaki ifade hangisidir?', ['تَحْتَ الطَّاوِلَةِ', 'عَلَى الطَّاوِلَةِ', 'أَمَامَ الطَّاوِلَةِ', 'خَلْفَ الطَّاوِلَةِ', 'بِجَانِبِ الطَّاوِلَةِ'], 1, 'عَلَى = üstünde; تَحْتَ altında, أَمَامَ önünde, خَلْفَ arkasında, بِجَانِبِ yanında.', level: 1),
    Question('q_ar_isim_10', '---- الْبِنْتُ ذَكِيَّةٌ.', ['هٰذِهِ', 'هٰذَا', 'ذٰلِكَ', 'هٰؤُلَاءِ', 'هٰذَانِ'], 0, 'الْبِنْتُ tekil dişil; yakın işaret zamiri هٰذِهِ.', level: 1),
  ]),
  Topic(id: 'ar_fiil', title: 'Fiil: mâzî, muzâri, nasb, cezm, edilgen', minutes: 6, summary: [
    SummaryPart('Mâzî ve muzâri', 'Mâzî geçmişi (كَتَبْتُ yazdım), muzâri şimdiki/geniş zamanı anlatır (أَكْتُبُ). سَـ / سَوْفَ ile gelecek olur: سَأَكْتُبُ.'),
    SummaryPart('Nasb ve cezm edatları', 'أَنْ, لَنْ, كَيْ, حَتَّى muzâriyi mansûb yapar (لَنْ أَذْهَبَ). لَمْ ve emir lâmı cezm eder (لَمْ أَفْهَمْ = anlamadım).'),
    SummaryPart('Emir ve olumsuz emir', 'اِقْرَأْ / اُكْتُبْ (erkeğe), اِقْرَئِي (kadına). Olumsuz emir: لَا + meczûm muzâri (لَا تَقْرَأْ).'),
    SummaryPart('Edilgen (meçhûl)', 'Mâzîde ilk harf ötre, sondan önceki esre: فَتَحَ → فُتِحَ (açıldı). Nâib-i fâil merfû olur: فُتِحَ الْبَابُ.'),
    SummaryPart('Türemiş isimler', 'Masdar: كِتَابَةٌ (yazma). İsm-i fâil (yapan): كَاتِبٌ, دَارِسٌ. İsm-i mef\'ûl (yapılan): مَكْتُوبٌ.'),
  ], mustKnow: [
    'لَنْ + mansûb muzâri = gelecekte olumsuz.',
    'لَمْ + meczûm muzâri = geçmişte olumsuz.',
    'أَنْ + mansûb muzâri = mastar anlamı (-mek).',
    'فَاعِلٌ kalıbı yapanı, مَفْعُولٌ kalıbı yapılanı gösterir.',
  ], haps: [
    Hap('h_ar_fiil_1', 'لَنْ ve لَمْ farkı?', 'لَنْ: gelecekte olumsuz, nasb eder. لَمْ: geçmişte olumsuz, cezm eder.', hot: true),
    Hap('h_ar_fiil_2', 'Edilgen mâzî nasıl yapılır?', 'İlk harf ötre, sondan önceki esre: كُتِبَ, فُتِحَ.', hot: true),
    Hap('h_ar_fiil_3', 'İsm-i fâil kalıbı?', 'فَاعِلٌ: كَاتِبٌ (yazan), دَارِسٌ (okuyan).'),
  ], questions: [
    Question('q_ar_fiil_1', 'أَمْسِ ---- الرِّسَالَةَ. (Dün mektubu yazdım.)', ['اُكْتُبْ', 'كَتَبَ', 'كَتَبْتُ', 'أَكْتُبُ', 'سَأَكْتُبُ'], 2, 'Geçmiş + 1. tekil şahıs: mâzî كَتَبْتُ.', level: 1),
    Question('q_ar_fiil_2', 'لَنْ ---- إِلَى السُّوقِ غَدًا.', ['اِذْهَبْ', 'ذَهَبْتُ', 'أَذْهَبْ', 'أَذْهَبُ', 'أَذْهَبَ'], 4, 'لَنْ muzâriyi mansûb yapar: لَنْ أَذْهَبَ (gitmeyeceğim).'),
    Question('q_ar_fiil_3', 'لَمْ ---- الدَّرْسَ.', ['أَفْهَمَ', 'سَأَفْهَمُ', 'أَفْهَمْ', 'أَفْهَمُ', 'فَهِمْتُ'], 2, 'لَمْ muzâriyi cezm eder ve geçmiş olumsuz anlam verir: لَمْ أَفْهَمْ (anlamadım).'),
    Question('q_ar_fiil_4', '„Kapı açıldı.“ cümlesinin Arapçası hangisidir?', ['فَتَحْتُ الْبَابَ', 'يَفْتَحُ الْبَابَ', 'فَتَحَ الْبَابَ', 'اِفْتَحِ الْبَابَ', 'فُتِحَ الْبَابُ'], 4, 'Edilgen mâzî فُتِحَ; nâib-i fâil merfû: الْبَابُ.'),
    Question('q_ar_fiil_5', '„Kitabı oku!“ (bir erkeğe) cümlesinin Arapçası hangisidir?', ['اِقْرَئِي الْكِتَابَ', 'اِقْرَأِ الْكِتَابَ', 'لَا تَقْرَأِ الْكِتَابَ', 'قَرَأَ الْكِتَابَ', 'يَقْرَأُ الْكِتَابَ'], 1, 'Erkeğe emir اِقْرَأْ; اِقْرَئِي kadına emirdir, لَا تَقْرَأْ olumsuz emirdir.', level: 1),
    Question('q_ar_fiil_6', '„Onlar (kadınlar) yazıyor.“ cümlesinin Arapçası hangisidir?', ['هُنَّ يَكْتُبْنَ', 'هُمْ يَكْتُبُونَ', 'هُمَا يَكْتُبَانِ', 'أَنْتُنَّ تَكْتُبْنَ', 'هِيَ تَكْتُبُ'], 0, 'Dişil çoğul 3. şahıs: هُنَّ يَكْتُبْنَ.'),
    Question('q_ar_fiil_7', '„Yarın gideceğiz.“ cümlesinin Arapçası hangisidir?', ['اِذْهَبُوا غَدًا', 'ذَهَبُوا غَدًا', 'ذَهَبْنَا غَدًا', 'سَنَذْهَبُ غَدًا', 'لَمْ نَذْهَبْ غَدًا'], 3, 'Gelecek zaman: سَـ + muzâri → سَنَذْهَبُ.', level: 1),
    Question('q_ar_fiil_8', 'أُرِيدُ أَنْ ---- الْعَرَبِيَّةَ.', ['أَتَعَلَّمُ', 'تَعَلَّمَ', 'أَتَعَلَّمَ', 'تَعَلَّمْتُ', 'أَتَعَلَّمْ'], 2, 'أَنْ muzâriyi mansûb yapar: أَنْ أَتَعَلَّمَ (öğrenmek).'),
    Question('q_ar_fiil_9', '„كَتَبَ“ fiilinin masdarı hangisidir?', ['كَاتِبٌ', 'كُتُبٌ', 'مَكْتُوبٌ', 'كِتَابَةٌ', 'مَكْتَبٌ'], 3, 'Masdar (yazma): كِتَابَةٌ. كَاتِبٌ yazan, مَكْتُوبٌ yazılmış, مَكْتَبٌ büro.'),
    Question('q_ar_fiil_10', '„دَرَسَ“ fiilinden „ders çalışan“ anlamındaki ism-i fâil hangisidir?', ['دِرَاسَةٌ', 'مَدْرُوسٌ', 'مَدْرَسَةٌ', 'دُرُوسٌ', 'دَارِسٌ'], 4, 'İsm-i fâil فَاعِلٌ kalıbındadır: دَارِسٌ.'),
  ]),
  Topic(id: 'ar_cumle', title: 'İlgi zamiri, bağlaçlar, kelime ve çeviri', minutes: 6, summary: [
    SummaryPart('İlgi zamirleri (ism-i mevsûl)', 'الَّذِي (eril tekil), الَّتِي (dişil tekil), الَّذِينَ (eril çoğul), اللَّاتِي/اللَّوَاتِي (dişil çoğul), اللَّذَانِ / اللَّتَانِ (ikil). Belirli bir isimden sonra gelir.'),
    SummaryPart('Bağlaçlar', 'لِأَنَّ (çünkü), لٰكِنَّ (ama), ثُمَّ (sonra), أَوْ (veya), حَتَّى (-e kadar / -sın diye), إِذَا (-dığında, eğer). لِأَنَّ ve لٰكِنَّ, inne gibi ismini mansûb yapar.'),
    SummaryPart('Sık kelimeler', 'مُسْتَشْفَى hastane, اِقْتِصَادٌ ekonomi, سِيَاسَةٌ siyaset, تَعْلِيمٌ eğitim, صِحَّةٌ sağlık, كَبِيرٌ ↔ صَغِيرٌ.'),
    SummaryPart('Karşılaştırma ve çeviri', 'أَفْعَلُ مِنْ kalıbı \'daha ...\': أَكْبَرُ مِنْ (daha büyük). يَجِبُ عَلَى ... أَنْ = ...-mesi gerekir.'),
  ], mustKnow: [
    'İlgi zamiri önceki isimle cinsiyet ve sayıda uyar.',
    'لِأَنَّ / لٰكِنَّ\'den sonra isim mansûb ya da bitişik zamir gelir.',
    'أَفْعَلُ مِنْ = -den daha ...',
    'يَجِبُ عَلَى = zorunludur, gerekir.',
  ], haps: [
    Hap('h_ar_cumle_1', 'الَّذِي / الَّتِي / الَّذِينَ farkı?', 'Eril tekil / dişil tekil / eril çoğul ilgi zamiri.', hot: true),
    Hap('h_ar_cumle_2', '\'Daha büyük\' nasıl söylenir?', 'أَكْبَرُ مِنْ (أَفْعَلُ مِنْ kalıbı).', hot: true),
    Hap('h_ar_cumle_3', 'يَجِبُ عَلَى ne anlatır?', 'Zorunluluk: ...-mesi gerekir.'),
  ], questions: [
    Question('q_ar_cumle_1', 'جَاءَ الرَّجُلُ ---- رَأَيْتُهُ أَمْسِ.', ['الَّذِي', 'اللَّاتِي', 'اللَّذَانِ', 'الَّتِي', 'الَّذِينَ'], 0, 'الرَّجُلُ eril tekil → الَّذِي.', level: 1),
    Question('q_ar_cumle_2', 'زَارَتْنَا الْمُعَلِّمَةُ ---- تُدَرِّسُ الْكِيمِيَاءَ.', ['اللَّتَانِ', 'الَّذِي', 'الَّذِينَ', 'الَّتِي', 'اللَّذَانِ'], 3, 'الْمُعَلِّمَةُ dişil tekil → الَّتِي.'),
    Question('q_ar_cumle_3', 'لَمْ أَذْهَبْ إِلَى الْعَمَلِ ---- كُنْتُ مَرِيضًا.', ['لِأَنَّنِي', 'أَوْ', 'حَتَّى', 'لٰكِنَّنِي', 'ثُمَّ'], 0, 'Neden bildirir: لِأَنَّنِي (çünkü ben).'),
    Question('q_ar_cumle_4', 'دَرَسَ كَثِيرًا ---- لَمْ يَنْجَحْ.', ['لِأَنَّهُ', 'لٰكِنَّهُ', 'حَتَّى', 'إِذَا', 'كَيْ'], 1, 'Çok çalıştı ama başaramadı: zıtlık لٰكِنَّهُ.'),
    Question('q_ar_cumle_5', '„مُسْتَشْفَى“ kelimesinin anlamı hangisidir?', ['pazar', 'hastane', 'havalimanı', 'okul', 'kütüphane'], 1, 'مُسْتَشْفَى = hastane (شِفَاء: şifa kökünden).', level: 1),
    Question('q_ar_cumle_6', '„كَبِيرٌ“ kelimesinin zıt anlamlısı hangisidir?', ['صَغِيرٌ', 'قَدِيمٌ', 'كَثِيرٌ', 'جَدِيدٌ', 'طَوِيلٌ'], 0, 'كَبِيرٌ büyük; zıttı صَغِيرٌ küçük.', level: 1),
    Question('q_ar_cumle_7', '„اِقْتِصَادٌ“ kelimesinin anlamı hangisidir?', ['sağlık', 'siyaset', 'toplum', 'eğitim', 'ekonomi'], 4, 'اِقْتِصَادٌ = ekonomi (iktisat).'),
    Question('q_ar_cumle_8', '„يَجِبُ عَلَى الطُّلَّابِ أَنْ يَقْرَؤُوا كَثِيرًا.“ cümlesinin Türkçesi hangisidir?', ['Öğrenciler çok okumak istemez.', 'Öğrencilerin okuması yasaktır.', 'Öğrencilerin çok okuması gerekir.', 'Öğretmenler öğrencilere çok okur.', 'Öğrenciler çok az okur.'], 2, 'يَجِبُ عَلَى = gerekir; كَثِيرًا = çok.'),
    Question('q_ar_cumle_9', '„Bu ev, o evden daha büyüktür.“ cümlesinin Arapçası hangisidir?', ['هٰذَا الْبَيْتُ أَكْبَرُ الْبُيُوتِ', 'هٰذَا الْبَيْتُ كَبِيرٌ مِثْلَ ذٰلِكَ الْبَيْتِ', 'هٰذَا الْبَيْتُ أَكْبَرُ مِنْ ذٰلِكَ الْبَيْتِ', 'هٰذَا الْبَيْتُ أَصْغَرُ مِنْ ذٰلِكَ الْبَيْتِ', 'ذٰلِكَ الْبَيْتُ أَكْبَرُ مِنْ هٰذَا الْبَيْتِ'], 2, 'أَكْبَرُ مِنْ = -den daha büyük; هٰذَا bu, ذٰلِكَ o.', level: 3),
    Question('q_ar_cumle_10', '„Üç kitap“ ifadesinin doğru söylenişi hangisidir?', ['ثَلَاثُ كُتُبٍ', 'ثَلَاثَةُ كِتَابٍ', 'ثَلَاثَةُ كِتَابَانِ', 'ثَلَاثُ كِتَابٍ', 'ثَلَاثَةُ كُتُبٍ'], 4, '3–10 sayıları sayılana ters cinsiyettedir; كِتَابٌ eril olduğundan ثَلَاثَةُ, sayılan çoğul ve mecrûr: كُتُبٍ.', level: 3),
  ]),
]);
