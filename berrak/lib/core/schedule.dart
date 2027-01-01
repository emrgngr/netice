import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;

import 'native.dart';

/// Zamanlanmış bakım: günü gelince program açılır ve genel bakımı çalıştırır.
/// Hiçbir şey kendiliğinden silinmez. Windows Görev Zamanlayıcı ve Mac'in
/// kullanıcı görevi kullanılır; yönetici izni gerekmez.
class Schedule {
  static const flag = '--bakim', task = 'Netice Berrak Bakim', label = 'com.netice.berrak.bakim';

  /// [every]: 'hafta' | 'ay' | '' (kapalı)
  static String xml(String exe, String every, DateTime now) {
    String two(int v) => v.toString().padLeft(2, '0');
    String esc(String s) => const HtmlEscape(HtmlEscapeMode.element).convert(s);
    final when = every == 'ay'
        ? '<ScheduleByMonth><DaysOfMonth><Day>1</Day></DaysOfMonth><Months>${[
            'January', 'February', 'March', 'April', 'May', 'June', 'July', 'August', 'September', 'October', 'November', 'December'
          ].map((m) => '<$m/>').join()}</Months></ScheduleByMonth>'
        : '<ScheduleByWeek><WeeksInterval>1</WeeksInterval><DaysOfWeek><Monday/></DaysOfWeek></ScheduleByWeek>';
    return '<?xml version="1.0" encoding="UTF-16"?>'
        '<Task version="1.2" xmlns="http://schemas.microsoft.com/windows/2004/02/mit/task">'
        '<Triggers><CalendarTrigger><StartBoundary>${now.year}-${two(now.month)}-${two(now.day)}T12:00:00</StartBoundary>'
        '<Enabled>true</Enabled>$when</CalendarTrigger></Triggers>'
        '<Settings><MultipleInstancesPolicy>IgnoreNew</MultipleInstancesPolicy>'
        '<DisallowStartIfOnBatteries>false</DisallowStartIfOnBatteries><StopIfGoingOnBatteries>false</StopIfGoingOnBatteries>'
        '<StartWhenAvailable>true</StartWhenAvailable><ExecutionTimeLimit>PT0S</ExecutionTimeLimit></Settings>'
        '<Actions><Exec><Command>${esc(exe)}</Command><Arguments>$flag</Arguments></Exec></Actions></Task>';
  }

  static String plist(String exe, String every) => '<?xml version="1.0" encoding="UTF-8"?>\n'
      '<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">\n'
      '<plist version="1.0"><dict><key>Label</key><string>$label</string>'
      '<key>ProgramArguments</key><array><string>${const HtmlEscape(HtmlEscapeMode.element).convert(exe)}</string><string>$flag</string></array>'
      '<key>StartCalendarInterval</key><dict><key>${every == 'ay' ? 'Day' : 'Weekday'}</key><integer>1</integer>'
      '<key>Hour</key><integer>12</integer><key>Minute</key><integer>0</integer></dict></dict></plist>';

  /// Görevi kurar ya da kaldırır; olduysa true.
  static Future<bool> set(String every, {String? exe, String name = task}) async {
    exe ??= Platform.resolvedExecutable;
    if (Native.packaged) {
      // Mağaza sürümünün klasörü her güncellemede değişir; kısayol adı sabittir.
      exe = p.join(Platform.environment['LOCALAPPDATA']!, 'Microsoft', 'WindowsApps', 'netice-berrak.exe');
    }
    try {
      if (Platform.isWindows) {
        if (every.isEmpty) {
          final has = await Process.run('schtasks', ['/Query', '/TN', name]);
          return has.exitCode != 0 || (await Process.run('schtasks', ['/Delete', '/F', '/TN', name])).exitCode == 0;
        }
        final d = Directory.systemTemp.createTempSync('berrak');
        try {
          final f = File(p.join(d.path, 'gorev.xml'));
          final x = xml(exe, every, DateTime.now());
          f.writeAsBytesSync([0xFF, 0xFE, for (final u in x.codeUnits) ...[u & 255, u >> 8]]); // UTF-16
          return (await Process.run('schtasks', ['/Create', '/F', '/TN', name, '/XML', f.path])).exitCode == 0;
        } finally {
          d.deleteSync(recursive: true);
        }
      }
      if (Platform.isMacOS) {
        final f = File(p.join(Platform.environment['HOME']!, 'Library', 'LaunchAgents', '$label.plist'));
        if (f.existsSync()) {
          await Process.run('launchctl', ['unload', f.path]);
          f.deleteSync();
        }
        if (every.isEmpty) return true;
        f.parent.createSync(recursive: true);
        f.writeAsStringSync(plist(exe, every));
        return (await Process.run('launchctl', ['load', f.path])).exitCode == 0;
      }
    } catch (_) {}
    return false;
  }
}
