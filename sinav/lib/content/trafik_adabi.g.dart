// Üretildi: tool/icerik/uret.py — elle değiştirme, content/kaynak/trafik_adabi.json dosyasını düzenle.
// ignore_for_file: constant_identifier_names
import '../core/models.dart';

const subject_trafik_adabi = Subject(id: 'trafik_adabi', name: 'Trafik adabı', color: 0xFF0D9488, topics: [
  Topic(id: 'trafik_adabi', title: 'Trafik adabı', minutes: 5, summary: [
    SummaryPart('Temel değerler', 'Saygı, sabır, hoşgörü, empati ve sorumluluk. Trafik adabı, kurallara uymanın ötesinde diğer insanlara karşı nazik ve anlayışlı olmaktır.'),
    SummaryPart('Doğru davranışlar', 'Yayaya ve özellikle yaşlı, engelli ve çocuklara öncelik vermek; gereksiz korna ve selektörden kaçınmak; gece karşılaşmalarda yakını gösteren farı kullanmak; emniyet şeridini yalnız acil durumda kullanmak.'),
    SummaryPart('Öfke ve dikkat', 'Öfkeli sürücü tartışmaya girmemeli, sakinleşmelidir. Araç kullanırken telefonla mesajlaşmak dikkati dağıtır ve kaza riskini artırır.'),
  ], mustKnow: [
    'Empati: kendini başkasının yerine koymak.',
    'Emniyet şeridi acil durum araçları içindir.',
    'Gece karşılaşmada yakını gösteren far.',
    'Sürüşte telefon dikkati dağıtır.',
  ], haps: [
    Hap('h_trafik_adabi_1', 'Trafikte empati nedir?', 'Kendini diğer sürücü ve yayaların yerine koymak.', hot: true),
    Hap('h_trafik_adabi_2', 'Emniyet şeridi kimin içindir?', 'Arızalı araçlar ve acil durum araçları.', hot: true),
    Hap('h_trafik_adabi_3', 'Öfkelenince ne yapılmalı?', 'Sakinleşmek, tartışmaya girmemek.'),
  ], questions: [
    Question('q_trafik_adabi_1', 'Trafikte empati ne demektir?', ['Kendini diğer sürücü ve yayaların yerine koyarak onları anlamaya çalışmak', 'Kurallara yalnız görevli varken uymak', 'Diğer sürücülerle yarışmak', 'Her durumda haklı olduğunu savunmak', 'Korna ile uyarı yapmak'], 0, 'Empati, karşındakinin duygu ve düşüncesini anlamaya çalışmaktır.', level: 1),
    Question('q_trafik_adabi_2', 'Aşağıdakilerden hangisi trafikte saygılı bir davranıştır?', ['Emniyet şeridini kullanmak', 'Arkadaki aracı sıkıştırmak', 'Selektörle sürekli uyarmak', 'Gereksiz yere korna çalmak', 'Yayaya yol vermek'], 4, 'Yayaya yol vermek saygının göstergesidir.', level: 1),
    Question('q_trafik_adabi_3', 'Trafikte öfkelenen bir sürücünün yapması gereken en doğru davranış hangisidir?', ['Sürekli korna çalmak', 'Hızlanarak takip etmek', 'Aracını onun önüne kırmak', 'Sakinleşmeye çalışmak ve tartışmaya girmemek', 'Karşı sürücüyle tartışmak'], 3, 'Öfke kontrolü kazaları ve tartışmaları önler.'),
    Question('q_trafik_adabi_4', 'Yağmurlu havada su birikintisinin yanından geçerken yayaları ıslatmamaya özen göstermek hangi değerin göstergesidir?', ['Bencillik', 'Acelecilik', 'Saygı ve nezaket', 'Öfke', 'Sorumsuzluk'], 2, 'Başkalarını düşünmek saygı ve nezakettir.'),
    Question('q_trafik_adabi_5', 'Gece karşı yönden araç gelirken uzağı gösteren farları yakını gösterene çevirmek neden önemlidir?', ['Karşıdaki sürücünün gözünün kamaşmasını önlemek için', 'Far ampulünü korumak için', 'Yakıt tasarrufu sağlamak için', 'Aküyü korumak için', 'Hızı artırmak için'], 0, 'Uzun far karşıdaki sürücünün görüşünü engeller.'),
    Question('q_trafik_adabi_6', 'Emniyet şeridinin keyfi olarak kullanılmasının en önemli sakıncası nedir?', ['Lastikleri aşındırması', 'Yakıt tüketimini artırması', 'Acil durum araçlarının geçişini engellemesi', 'Gürültü yapması', 'Farları bozması'], 2, 'Emniyet şeridi ambulans, itfaiye gibi araçların geçişi içindir.'),
    Question('q_trafik_adabi_7', 'Aşağıdakilerden hangisi trafik adabına uygun değildir?', ['Gereksiz korna çalmamak', 'Yaya geçidinde durmak', 'Şerit değiştirirken sinyal vermek', 'Takip mesafesine uymak', 'Yaşlı ve engelli yayalara karşı sabırsız davranmak'], 4, 'Yaşlı ve engelli yayalara sabır göstermek trafik adabının gereğidir.'),
    Question('q_trafik_adabi_8', 'Sürücünün araç kullanırken cep telefonuyla mesajlaşması hangi sonuca yol açabilir?', ['Motorun daha iyi çalışması', 'Trafiğin hızlanması', 'Dikkatin dağılması ve kaza riskinin artması', 'Fren mesafesinin kısalması', 'Yakıt tüketiminin azalması'], 2, 'Telefonla mesajlaşmak gözü ve dikkati yoldan uzaklaştırır.', level: 1),
    Question('q_trafik_adabi_9', 'Kavşakta geçiş hakkı diğer sürücüde olduğu hâlde ona yol verilmemesi hangi tutumu yansıtır?', ['Nezaket', 'Sabır', 'Empati', 'Bencillik ve kurallara saygısızlık', 'Hoşgörü'], 3, 'Başkasının hakkına saygı göstermemek bencilliktir.'),
    Question('q_trafik_adabi_10', 'Trafikte hoşgörü en iyi hangi davranışla örneklenir?', ['Hata yapan sürücüye bağırmak', 'Hata yapan bir sürücüye karşı anlayışlı davranmak', 'Hata yapan sürücünün önünü kesmek', 'Hata yapan sürücüyle yarışmak', 'Hata yapan sürücüyü korna ile cezalandırmak'], 1, 'Hoşgörü, başkalarının hatalarına anlayışla yaklaşmaktır.'),
  ]),
]);
