import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../l10n/l10n.dart';
import 'content.dart';
import 'flavor.dart';
import 'hap_calisma.dart';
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
    if (data != _last) {
      _last = data;
      try {
        await _ch.invokeMethod('update', {'data': data});
      } catch (_) {
        // Widget desteklenmiyorsa (eski sürüm, test) sessizce geç.
      }
    }
    await _hapKart(p);
  }

  static String? _hapAnahtar;

  /// "Hap kartı" widget'ı: bugünün kartları (vadesi gelenler + bugünün yeni
  /// kartları). Widget kartı 30 dakikada bir kendiliğinden değiştirir, "Sonraki"
  /// ile elle geçilir, "Göster" cevabı açar. Gün ya da ayar değişince yenilenir.
  static Future<void> _hapKart(Progress p) async {
    final a = p.hapCalisma;
    final anahtar = [bugunNo, p.activeExam, a.kapsam, a.turler.join(','), a.yalnizSik, a.dersler.join(','), p.kollukRol, p.language, a.kutu.length ~/ 25].join('|');
    if (anahtar == _hapAnahtar) return;
    _hapAnahtar = anahtar;
    final kartlar = HapDeste.widgetKartlari(p);
    final data = jsonEncode({
      'app': AppFlavor.name,
      'title': tr('HAP KARTI'),
      'show': tr('Göster'),
      'hide': tr('Gizle'),
      'next': tr('Sonraki'),
      'empty': tr('Uygulamayı aç, hap kart çalışmasını başlat.'),
      // Netice Kolluk altın, Netice Sınav turkuaz vurgu.
      'accent': AppFlavor.kolluk ? '#F8E2A0' : '#5EEAD4',
      'bg': AppFlavor.kolluk ? 'kolluk' : 'sinav',
      'cards': [
        for (final k in kartlar)
          {
            'f': k.on,
            'b': k.arka,
            't': k.konu == null ? k.tur.ad : '${k.tur.ad} · ${k.konu}',
          },
      ],
    });
    try {
      await _ch.invokeMethod('hapKart', {'data': data});
    } catch (_) {}
  }

  /// Widget'a dokunulunca açılacak ekran ('hap': hap kart çalışması).
  static void dinle(void Function(String hedef) ac) {
    if (kIsWeb || !Platform.isAndroid) return;
    _ch.setMethodCallHandler((call) async {
      if (call.method == 'ac' && call.arguments is String) ac(call.arguments as String);
      return null;
    });
    _ch.invokeMethod<String>('acilisHedefi').then((h) {
      if (h != null && h.isNotEmpty) ac(h);
    }).catchError((_) => null);
  }
}
