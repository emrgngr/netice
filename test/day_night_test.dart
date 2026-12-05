import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:netice/ui/day_night.dart';

void main() {
  test('Otomatik görünüm saate göre: 07–19 gündüz', () {
    DateTime at(int h) => DateTime(2026, 12, 5, h, 30);
    expect(DayNight.resolve('auto', dayStart: 7, nightStart: 19, now: at(10)), ThemeMode.light);
    expect(DayNight.resolve('auto', dayStart: 7, nightStart: 19, now: at(6)), ThemeMode.dark);
    expect(DayNight.resolve('auto', dayStart: 7, nightStart: 19, now: at(19)), ThemeMode.dark);
    expect(DayNight.resolve('system', dayStart: 7, nightStart: 19, now: at(10)), ThemeMode.system);
    expect(DayNight.resolve('dark', dayStart: 7, nightStart: 19, now: at(10)), ThemeMode.dark);
    // Gece yarısını aşan gündüz aralığı.
    expect(DayNight.isDay(at(23), 20, 6), isTrue);
    expect(DayNight.isDay(at(12), 20, 6), isFalse);
  });
}
