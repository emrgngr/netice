// Üretildi: tool/icerik/uret.py — elle değiştirme, content/kaynak/vatandaslik.json dosyasını düzenle.
// ignore_for_file: constant_identifier_names
import '../core/models.dart';

const subject_vatandaslik = Subject(id: 'vatandaslik', name: 'Vatandaşlık', color: 0xFF8B5CF6, topics: [
  Topic(id: 'anayasa_temel', title: '1982 Anayasası Temel İlkeler', minutes: 4, summary: [
    SummaryPart('Değiştirilemez maddeler', 'Anayasanın ilk üç maddesi değiştirilemez ve değiştirilmesi teklif edilemez (4. madde). 1. madde: Türkiye Devleti bir Cumhuriyettir. 2. madde: Cumhuriyetin nitelikleri. 3. madde: Devletin bütünlüğü, resmî dili (Türkçe), bayrağı, millî marşı (İstiklal Marşı) ve başkenti (Ankara).'),
    SummaryPart('Cumhuriyetin nitelikleri', '2. maddeye göre Türkiye Cumhuriyeti; toplumun huzuru, millî dayanışma ve adalet anlayışı içinde, insan haklarına saygılı, Atatürk milliyetçiliğine bağlı, başlangıçta belirtilen temel ilkelere dayanan, demokratik, laik ve sosyal bir hukuk Devletidir.'),
    SummaryPart('Yasama', 'TBMM 600 milletvekilinden oluşur. Seçimler beş yılda bir yapılır. 18 yaşını dolduran her Türk milletvekili seçilebilir (diğer şartlar saklıdır).'),
  ], mustKnow: [
    'Değiştirilemez: 1, 2 ve 3. maddeler (4. madde güvencesiyle).',
    'TBMM: 600 milletvekili, seçim 5 yılda bir.',
    'Milletvekili seçilme yaşı: 18.',
  ], haps: [
    Hap('h_vat_1', 'Anayasanın hangi maddeleri değiştirilemez?', 'İlk üç madde; güvencesi 4. maddededir.', hot: true),
    Hap('h_vat_2', 'TBMM kaç milletvekilinden oluşur?', '600.'),
    Hap('h_vat_3', 'Başkent, bayrak ve millî marş Anayasanın hangi maddesindedir?', '3. madde.'),
  ], questions: [
    Question('q_vat_1', '1982 Anayasası\'na göre aşağıdakilerden hangisi değiştirilemez hükümler arasında yer almaz?', ['Devletin şeklinin Cumhuriyet olması', 'Cumhuriyetin nitelikleri', 'Başkentin Ankara olması', 'Resmî dilin Türkçe olması', 'Seçimlerin beş yılda bir yapılması'], 4, 'Seçimlerin süresi değiştirilemez hükümler arasında değildir; nitekim 2017\'de 4 yıldan 5 yıla çıkarılmıştır.', level: 1),
    Question('q_vat_2', 'Türkiye Büyük Millet Meclisi kaç milletvekilinden oluşur?', ['450', '500', '550', '600', '650'], 3, '2017 Anayasa değişikliği ile milletvekili sayısı 550\'den 600\'e çıkarılmıştır.', level: 1),
    Question('q_vat_3', 'İlk üç maddenin değiştirilemeyeceğini ve değiştirilmesinin teklif edilemeyeceğini düzenleyen madde hangisidir?', ['2. madde', '4. madde', '5. madde', '6. madde', '10. madde'], 1, 'Anayasanın 4. maddesi ilk üç maddeyi güvence altına alır.'),
  ]),
]);
