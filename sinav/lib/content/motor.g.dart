// Üretildi: tool/icerik/uret.py — elle değiştirme, content/kaynak/motor.json dosyasını düzenle.
// ignore_for_file: constant_identifier_names
import '../core/models.dart';

const subject_motor = Subject(id: 'motor', name: 'Araç tekniği', color: 0xFF64748B, topics: [
  Topic(id: 'motor_temel', title: 'Motor ve araç tekniği', minutes: 6, summary: [
    SummaryPart('Sistemler', 'Soğutma sistemi (radyatör, termostat, su pompası, antifriz) motoru aşırı ısınmadan korur. Yağlama sistemi sürtünmeyi azaltır. Ateşleme sistemi benzinli motorda bujiyle karışımı ateşler. Şarj sistemi (alternatör) aküyü doldurur.'),
    SummaryPart('Egzoz dumanı', 'Mavi duman: motor yağ yakıyor. Siyah duman: fazla yakıt (zengin karışım). Beyaz ve yoğun duman: soğutma suyu yanma odasına karışıyor olabilir.'),
    SummaryPart('İkaz lambaları', 'Yağ basınç lambası yanarsa araç güvenle durdurulup motor stop edilir. Hararet yükselirse sıcak motorda radyatör kapağı açılmaz: basınçlı buhar yanığa yol açar.'),
    SummaryPart('Güvenlik', 'ABS frenlemede tekerleklerin kilitlenmesini önler, direksiyon hâkimiyetini korur. Otomobillerde lastik diş derinliği en az 1,6 mm olmalıdır.'),
  ], mustKnow: [
    'Mavi duman = yağ yakma.',
    'Siyah duman = fazla yakıt.',
    'Sıcak motorda radyatör kapağı açılmaz.',
    'Lastik diş derinliği en az 1,6 mm.',
  ], haps: [
    Hap('h_motor_temel_1', 'Egzozdan mavi duman?', 'Motor yağ yakıyor.', hot: true),
    Hap('h_motor_temel_2', 'Akünün şarjını sağlayan parça?', 'Alternatör.', hot: true),
    Hap('h_motor_temel_3', 'ABS ne işe yarar?', 'Frenlemede tekerlek kilitlenmesini önler.'),
  ], questions: [
    Question('q_motor_temel_1', 'Motorun aşırı ısınmasını önleyen sistem hangisidir?', ['Şarj sistemi', 'Fren sistemi', 'Ateşleme sistemi', 'Direksiyon sistemi', 'Soğutma sistemi'], 4, 'Soğutma sistemi motor sıcaklığını çalışma değerinde tutar.', level: 1),
    Question('q_motor_temel_2', 'Kışın soğutma suyunun donmasını önlemek için ne katılır?', ['Saf alkol', 'Motor yağı', 'Benzin', 'Antifriz', 'Fren hidroliği'], 3, 'Antifriz donmayı ve paslanmayı önler.', level: 1),
    Question('q_motor_temel_3', 'Benzinli motorlarda yakıt-hava karışımını ateşleyen parça hangisidir?', ['Enjektör', 'Alternatör', 'Radyatör', 'Termostat', 'Buji'], 4, 'Benzinli motorda ateşlemeyi buji yapar.'),
    Question('q_motor_temel_4', 'Akünün şarj edilmesini sağlayan parça hangisidir?', ['Radyatör', 'Distribütör', 'Alternatör', 'Marş motoru', 'Debriyaj'], 2, 'Alternatör motor çalışırken elektrik üretir ve aküyü şarj eder.'),
    Question('q_motor_temel_5', 'Egzozdan mavi duman çıkması genellikle neyi gösterir?', ['Karışımın zengin olduğunu', 'Motorun normal çalıştığını', 'Lastik basıncının düşük olduğunu', 'Motorun yağ yaktığını', 'Fren balatalarının bittiğini'], 3, 'Mavi duman yağın yanma odasında yandığını gösterir.'),
    Question('q_motor_temel_6', 'Egzozdan yoğun siyah duman çıkması genellikle neyi gösterir?', ['Akünün zayıf olduğunu', 'Motorun yağ yaktığını', 'Soğutma suyunun yandığını', 'Hararetin düşük olduğunu', 'Fazla yakıt püskürtüldüğünü'], 4, 'Siyah duman yakıtın tam yanmadığını, karışımın zengin olduğunu gösterir.'),
    Question('q_motor_temel_7', 'Seyir hâlindeyken yağ basınç ikaz lambası yanarsa ne yapılmalıdır?', ['Araç güvenli yerde durdurulup motor stop ettirilmeli ve yağ kontrol edilmelidir', 'Yola devam edilmelidir', 'Lastik basıncı kontrol edilmelidir', 'Radyatöre su eklenmelidir', 'Hız artırılmalıdır'], 0, 'Yağsız çalışma motora ağır hasar verir; hemen durulmalıdır.'),
    Question('q_motor_temel_8', 'Otomobillerde lastik diş derinliği en az kaç mm olmalıdır?', ['0,8', '1', '1,6', '2,5', '3'], 0, 'Otomobillerde en az diş derinliği 1,6 mm\'dir.'),
    Question('q_motor_temel_9', 'Frenleme sırasında tekerleklerin kilitlenmesini önleyerek direksiyon hâkimiyetini koruyan sistem hangisidir?', ['Hidrolik direksiyon', 'ABS', 'Turbo', 'Klima', 'Hız sabitleyici'], 1, 'ABS (kilitlenme önleyici fren sistemi) tekerleklerin kilitlenmesini önler.'),
    Question('q_motor_temel_10', 'Hararet yükselmiş sıcak bir motorda radyatör kapağı neden hemen açılmamalıdır?', ['Motor yağı boşalır', 'Far ampulleri yanar', 'Basınçlı sıcak su ve buhar fışkırıp yanığa yol açabilir', 'Akü boşalır', 'Frenler kilitlenir'], 2, 'Sistem basınçlıdır; kapak açılırsa kaynar su fışkırır.'),
  ]),
]);
