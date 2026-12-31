import 'ads.dart';

const _months = [
  'Ocak', 'Şubat', 'Mart', 'Nisan', 'Mayıs', 'Haziran', //
  'Temmuz', 'Ağustos', 'Eylül', 'Ekim', 'Kasım', 'Aralık',
];

String _iso(DateTime d) => d.toIso8601String().substring(0, 10);

/// Reklam istatistiği dönemi. Sayaç günleri UTC tutar; hafta pazartesi başlar.
/// Dönem, ilk gününün tarihiyle (YYYY-AA-GG) anılır.
enum AdPeriod {
  day('Günlük', 'Bugün', 'dün', 30),
  week('Haftalık', 'Bu hafta', 'geçen hafta', 12),
  month('Aylık', 'Bu ay', 'geçen ay', 12),
  year('Yıllık', 'Bu yıl', 'geçen yıl', 3);

  final String label;
  final String current;
  final String previous;

  /// Grafikteki çubuk sayısı.
  final int bars;
  const AdPeriod(this.label, this.current, this.previous, this.bars);

  DateTime _start(DateTime d) => switch (this) {
    day => DateTime.utc(d.year, d.month, d.day),
    week => DateTime.utc(d.year, d.month, d.day - (d.weekday - 1)),
    month => DateTime.utc(d.year, d.month),
    year => DateTime.utc(d.year),
  };

  DateTime _shift(DateTime d, int n) => switch (this) {
    day => DateTime.utc(d.year, d.month, d.day + n),
    week => DateTime.utc(d.year, d.month, d.day + 7 * n),
    month => DateTime.utc(d.year, d.month + n),
    year => DateTime.utc(d.year + n),
  };

  /// [isoDay] gününün ait olduğu dönem.
  String keyOf(String isoDay) => _iso(_start(DateTime.parse('${isoDay}T00:00:00Z')));

  String name(String key) {
    final a = DateTime.parse('${key}T00:00:00Z');
    String d(DateTime x, {bool year = true}) => '${x.day} ${_months[x.month - 1]}${year ? ' ${x.year}' : ''}';
    if (this == week) {
      final b = _shift(a, 1).subtract(const Duration(days: 1));
      return '${d(a, year: a.year != b.year)} – ${d(b)}';
    }
    return switch (this) {
      month => '${_months[a.month - 1]} ${a.year}',
      year => '${a.year}',
      _ => d(a),
    };
  }

  /// Eskiden yeniye dönemler; sonuncusu içinde bulunulan dönemdir.
  List<(String, AdCounts)> series(Map<String, AdCounts> daily, {DateTime? now, int? count}) {
    final last = _start((now ?? DateTime.now()).toUtc());
    final sums = <String, AdCounts>{
      for (var i = (count ?? bars) - 1; i >= 0; i--) _iso(_shift(last, -i)): const AdCounts(),
    };
    for (final e in daily.entries) {
      final k = keyOf(e.key);
      if (sums[k] case final s?) sums[k] = s + e.value;
    }
    return [for (final e in sums.entries) (e.key, e.value)];
  }

  /// [key] dönemindeki toplam.
  AdCounts sum(Map<String, AdCounts> daily, String key) =>
      daily.entries.where((e) => keyOf(e.key) == key).fold(const AdCounts(), (s, e) => s + e.value);
}
