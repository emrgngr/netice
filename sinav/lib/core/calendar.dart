import 'dart:io';

import 'package:path_provider/path_provider.dart';

/// Takvime ekleme: .ics dosyası (iCalendar). Hesap ya da internet gerekmez;
/// paylaşılan dosyayı telefonun ya da bilgisayarın takvim uygulaması açar ve
/// hatırlatıcıyla birlikte ekler (Google Takvim, Apple Takvim, Outlook...).
class CalEvent {
  final String uid;
  final String title;
  final String description;
  final DateTime start;

  /// Tüm gün etkinliği mi (sınav günü, başvuru son günü).
  final bool allDay;
  final int durationMinutes;

  /// Kaç dakika önce hatırlatılsın (birden çok olabilir).
  final List<int> alarms;

  /// Her gün tekrar (günlük çalışma hatırlatıcısı).
  final bool daily;

  const CalEvent({
    required this.uid,
    required this.title,
    required this.start,
    this.description = '',
    this.allDay = false,
    this.durationMinutes = 30,
    this.alarms = const [0],
    this.daily = false,
  });
}

class Calendar {
  Calendar._();

  static String _two(int v) => v.toString().padLeft(2, '0');
  static String _date(DateTime d) => '${d.year}${_two(d.month)}${_two(d.day)}';
  static String _dt(DateTime d) => '${_date(d)}T${_two(d.hour)}${_two(d.minute)}00';

  /// RFC 5545 metin kaçışları.
  static String _esc(String s) => s.replaceAll('\\', '\\\\').replaceAll(';', '\\;').replaceAll(',', '\\,').replaceAll('\n', '\\n');

  static String ics(List<CalEvent> events) {
    final now = DateTime.now().toUtc();
    final b = StringBuffer()
      ..write('BEGIN:VCALENDAR\r\n')
      ..write('VERSION:2.0\r\n')
      ..write('PRODID:-//Netice//Netice Sinav//TR\r\n')
      ..write('CALSCALE:GREGORIAN\r\n')
      ..write('METHOD:PUBLISH\r\n');
    for (final e in events) {
      b
        ..write('BEGIN:VEVENT\r\n')
        ..write('UID:${e.uid}@neticeoptik.com\r\n')
        ..write('DTSTAMP:${_dt(now)}Z\r\n');
      if (e.allDay) {
        b
          ..write('DTSTART;VALUE=DATE:${_date(e.start)}\r\n')
          ..write('DTEND;VALUE=DATE:${_date(e.start.add(const Duration(days: 1)))}\r\n');
      } else {
        b
          ..write('DTSTART:${_dt(e.start)}\r\n')
          ..write('DTEND:${_dt(e.start.add(Duration(minutes: e.durationMinutes)))}\r\n');
      }
      if (e.daily) b.write('RRULE:FREQ=DAILY\r\n');
      b
        ..write('SUMMARY:${_esc(e.title)}\r\n')
        ..write('DESCRIPTION:${_esc(e.description)}\r\n');
      for (final m in e.alarms) {
        b
          ..write('BEGIN:VALARM\r\n')
          ..write('ACTION:DISPLAY\r\n')
          ..write('DESCRIPTION:${_esc(e.title)}\r\n')
          ..write('TRIGGER:-PT${m}M\r\n')
          ..write('END:VALARM\r\n');
      }
      b.write('END:VEVENT\r\n');
    }
    b.write('END:VCALENDAR\r\n');
    return b.toString();
  }

  /// .ics dosyasını geçici klasöre yazar ve yolunu döner.
  static Future<File> write(String name, List<CalEvent> events) async {
    final dir = await getTemporaryDirectory();
    final f = File('${dir.path}${Platform.pathSeparator}$name.ics');
    await f.writeAsString(ics(events), flush: true);
    return f;
  }
}

/// Sınavların başvuru dönemi genellikle sınavdan kaç hafta önce (yaklaşık; kesin
/// tarih sınavı yapan kurumun takviminden girilir).
int applyWeeksBefore(String examId) => switch (examId) {
      'lgs' => 0, // LGS'ye okul üzerinden başvurulur
      'ehliyet' => 0,
      'yks_tyt' || 'yks_ayt' || 'yks_ydt' => 14,
      'tus' || 'dus' => 10,
      _ => 8,
    };
