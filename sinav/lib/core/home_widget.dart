import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../l10n/l10n.dart';
import 'content.dart';
import 'progress.dart';

/// Ana ekran widget'ına (Android) veri gönderir: sınav adı, sınav günü, günün
/// hap bilgileri (widget her gün sıradakini gösterir), seri, günlük hedef.
class HomeWidget {
  HomeWidget._();
  static const _ch = MethodChannel('netice_sinav/widget');
  static String? _last;

  static Future<void> push(Progress p) async {
    if (kIsWeb || !Platform.isAndroid) return;
    final d = p.examDate(p.activeExam);
    final all = Content.hapsOf(p.activeExam);
    final hot = all.where((h) => h.hot).toList();
    final haps = (hot.length >= 5 ? hot : all).take(40);
    final data = jsonEncode({
      'exam': Content.exam(p.activeExam).name,
      'examEpochDay': DateTime.utc(d.year, d.month, d.day).millisecondsSinceEpoch ~/ 86400000,
      'daysLabel': tr('gün kaldı'),
      'hapLabel': tr('GÜNÜN HAP BİLGİSİ'),
      'empty': tr('Bu sınavın içeriği yakında geliyor.'),
      'haps': [for (final h in haps) {'f': h.front, 'b': h.back}],
      'streak': p.liveStreak,
      'goal': p.dailyGoal,
      'answered': p.today.answered,
      'day': dayKey(DateTime.now()),
    });
    if (data == _last) return;
    _last = data;
    try {
      await _ch.invokeMethod('update', {'data': data});
    } catch (_) {
      // Widget desteklenmiyorsa (eski sürüm, test) sessizce geç.
    }
  }
}
