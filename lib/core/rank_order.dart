import 'models.dart';
import 'scoring.dart';

/// Eşit puan alan öğrencilerin sırası (kullanıcı kuralı, 2026-12-08):
/// önce sicil / öğrenci numarası (küçükten büyüğe), numara da aynıysa ya da
/// yoksa ad ve soyada göre alfabetik. Sıra numarası (1, 2, 2, 4) değişmez;
/// yalnız listelerdeki yerleri belirlenir.
class RankOrder {
  /// Öğrenci kimliği → öğrenci (uygulamada AppStore.load bağlar).
  static Map<String, Student> Function()? source;

  /// Sonuçlar için eşitlik bozucu; öğrenci haritası bir kez alınır.
  static Comparator<Result> results([Map<String, Student>? students]) {
    final m = students ?? source?.call() ?? const <String, Student>{};
    return (a, b) => compare(m[a.sheet.studentId], m[b.sheet.studentId], ra: a, rb: b);
  }

  /// Puana göre (yüksekten düşüğe), eşitlikte numara ve alfabe.
  static Comparator<T> byScore<T>(double Function(T) score, Result Function(T) result, [Map<String, Student>? students]) {
    final tie = results(students);
    return (a, b) {
      final c = score(b).compareTo(score(a));
      return c != 0 ? c : tie(result(a), result(b));
    };
  }

  /// İki öğrencinin eşitlikteki sırası. Öğrenci bulunamadıysa kâğıttan
  /// okunan numara ve ad kullanılır; kimliği olmayan kâğıt sona.
  static int compare(Student? a, Student? b, {Result? ra, Result? rb}) {
    final na = a?.number ?? ra?.sheet.readNumber ?? '', nb = b?.number ?? rb?.sheet.readNumber ?? '';
    final c = compareNumbers(na, nb);
    if (c != 0) return c;
    final fa = a?.firstName ?? ra?.sheet.readName ?? '', fb = b?.firstName ?? rb?.sheet.readName ?? '';
    final c2 = compareText(fa, fb);
    if (c2 != 0) return c2;
    return compareText(a?.lastName ?? '', b?.lastName ?? '');
  }

  /// Numara: sayıysa sayı olarak (12 < 101), değilse yazı olarak; boş sona.
  static int compareNumbers(String a, String b) {
    a = a.trim();
    b = b.trim();
    if (a.isEmpty || b.isEmpty) return a.isEmpty == b.isEmpty ? 0 : (a.isEmpty ? 1 : -1);
    final x = int.tryParse(a), y = int.tryParse(b);
    if (x != null && y != null) return x.compareTo(y);
    if ((x == null) != (y == null)) return x != null ? -1 : 1;
    return compareText(a, b);
  }

  /// Alfabetik karşılaştırma (Türk alfabesi: C < Ç, G < Ğ, I < İ, O < Ö, S < Ş, U < Ü).
  static int compareText(String a, String b) {
    final x = _key(a), y = _key(b);
    final n = x.length < y.length ? x.length : y.length;
    for (var i = 0; i < n; i++) {
      final c = x[i].compareTo(y[i]);
      if (c != 0) return c;
    }
    return x.length.compareTo(y.length);
  }

  static const _tr = 'aâbcçdefgğhıiîjklmnoöpqrsştuûüvwxyz';

  static List<int> _key(String s) {
    final out = <int>[];
    for (final r in s.runes) {
      var ch = String.fromCharCode(r);
      ch = switch (ch) { 'I' => 'ı', 'İ' => 'i', _ => ch.toLowerCase() };
      final i = _tr.indexOf(ch);
      // Türk alfabesindeki harfler önce, sırasıyla; diğerleri kod sırasıyla arkadan.
      out.add(i >= 0 ? i : 1000 + ch.codeUnitAt(0));
    }
    return out;
  }
}
