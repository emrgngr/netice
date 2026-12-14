import 'package:flutter_test/flutter_test.dart';
import 'package:netice_sinav/core/official_calendar.dart';
import 'package:netice_sinav/core/progress.dart';

void main() {
  tearDown(() => OfficialCalendar.instance.debugSet({}, version: 0));

  test('OfficialDate.fromJson: bozuk girişler atlanır', () {
    final d = OfficialDate.fromJson({
      'ad': '2027-ALES/1',
      'tarih': '2027-05-09',
      'basvuru': ['2027-03-31', '2027-04-08'],
      'gec': '2027-04-15',
      'sonuc': '2027-05-21',
    })!;
    expect(d.date, DateTime(2027, 5, 9));
    expect(d.applyStart, DateTime(2027, 3, 31));
    expect(d.applyEnd, DateTime(2027, 4, 8));
    expect(d.late, DateTime(2027, 4, 15));
    expect(d.result, DateTime(2027, 5, 21));
    expect(OfficialDate.fromJson({'ad': 'x'}), isNull);
    expect(OfficialDate.fromJson({'tarih': 'bozuk'}), isNull);
    final b = OfficialDate.fromJson({'tarih': '2027-01-01', 'basvuru': 'x'})!;
    expect(b.applyStart, isNull);
  });

  test('resmî tarih: kullanıcı tarihi önce gelir, geçmiş resmî tarih kullanılmaz', () {
    final p = Progress(persist: false);
    final next = DateTime.now().add(const Duration(days: 40));
    final day = DateTime(next.year, next.month, next.day);
    OfficialCalendar.instance.debugSet({
      'ales': OfficialDate(name: 'ALES', date: day, applyStart: day.subtract(const Duration(days: 30)), applyEnd: day.subtract(const Duration(days: 22)), late: day.subtract(const Duration(days: 15))),
      'dgs': OfficialDate(name: 'DGS', date: DateTime(2020, 1, 1)),
    });
    expect(p.examDate('ales'), day);
    expect(p.examDateOfficial('ales'), isTrue);
    expect(p.examDateEstimated('ales'), isFalse);
    expect(p.applyDatesOf('ales')!.last, dayKey(day.subtract(const Duration(days: 15))));
    expect(p.examDateOfficial('dgs'), isFalse);
    expect(p.examDate('dgs').isAfter(DateTime.now()), isTrue);

    p.examDates['ales'] = '2030-01-02';
    expect(p.examDate('ales'), DateTime(2030, 1, 2));
    expect(p.examDateOfficial('ales'), isFalse);
    p.clearExamDate('ales');
    expect(p.examDate('ales'), day);
  });

  test('bilgi kartı: yalnız kullanıcının sınavları, kapatınca gizlenir', () {
    final c = OfficialCalendar.instance;
    c.debugSet({
      'ales': OfficialDate(name: 'ALES', date: DateTime(2027, 5, 9)),
      'dgs': OfficialDate(name: 'DGS', date: DateTime(2027, 7, 19)),
    }, version: 3, changed: ['ales', 'dgs', 'tus']);
    expect(c.changedFor(['ales', 'tus']), ['ales']);
    c.dismiss();
    expect(c.changedFor(['ales']), isEmpty);
  });

  test('diğer kurumlar: kurum, resmî sayfa, taslak, sürekli sınav; ÖSYM önce gelir', () {
    final c = OfficialCalendar.instance;
    c.debugSet({'ales': OfficialDate(name: 'ALES', date: DateTime(2027, 5, 9))}, version: 2);
    c.dismiss();
    c.debugApplyOther({
      'surum': 4,
      'degisenler': ['lgs', 'ru_ege'],
      'sinavlar': {
        'lgs': {'ad': '2027 LGS', 'tarih': '2027-06-13', 'kurum': 'MEB', 'url': 'https://odsgm.meb.gov.tr/', 'durum': 'kesin'},
        'ru_ege': {'ad': 'ЕГЭ', 'tarih': '2027-06-01', 'kurum': 'Рособрнадзор', 'url': 'https://obrnadzor.gov.ru/', 'durum': 'taslak'},
        'ales': {'ad': 'yanlış', 'tarih': '2030-01-01', 'kurum': 'X', 'url': 'https://x.org/'},
        'kotu': {'tarih': '2027-01-01', 'kurum': 'Y', 'url': 'http://guvensiz'},
      },
      'surekli': {
        'ielts_academic': {'kurum': 'IELTS', 'url': 'https://ielts.org/'},
        'bozuk': {'kurum': 'Z', 'url': 'javascript:alert(1)'},
      },
    });
    expect(c.of('lgs')!.source, 'MEB');
    expect(c.of('lgs')!.url, 'https://odsgm.meb.gov.tr/');
    expect(c.of('lgs')!.draft, isFalse);
    expect(c.of('ru_ege')!.draft, isTrue);
    expect(c.of('ales')!.source, 'ÖSYM', reason: 'ÖSYM dosyası önce gelir');
    expect(c.of('kotu')!.url, OfficialCalendar.sourceUrl, reason: 'https olmayan adres açılmaz');
    expect(c.continuousOf('ielts_academic')!.source, 'IELTS');
    expect(c.continuousOf('bozuk'), isNull);
    // ÖSYM kartı kapatılmıştı; diğer kurumların değişikliği yine kart çıkarır.
    expect(c.changedFor(['lgs', 'ales']), ['lgs']);
    c.dismiss();
    expect(c.changedFor(['lgs']), isEmpty);
  });
}
