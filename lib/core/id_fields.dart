/// Optik formda öğrencinin daire karartarak kodlayacağı kimlik bilgileri.
///
/// Öğrenci numarası her formda vardır. Bunlara ek olarak ad soyad (harf
/// ızgarası), sınıf/şube ve kimlik numarası (T.C. kimlik no vb.) seçilebilir.
/// Hiçbiri seçilmezse form eski (klasik) yerleşimiyle basılır; böylece daha
/// önce basılmış formlar okunmaya devam eder.
class IdFields {
  /// Ad ve soyad harf ızgarası (her biri [nameColumns] harf).
  final bool name;

  /// Sınıf (iki hane: 1–12, hazırlık için 0) ve şube (harf).
  final bool group;

  /// Kimlik numarasının hane sayısı; 0 = kimlik no alanı yok.
  final int idDigits;

  /// Ad ızgarasının harfleri (form basıldığı andaki alfabe). Boşsa Türkçe.
  final String letters;

  /// Sıkı yerleşim: ad soyad alanı varken de 100 soruya kadar sığsın diye
  /// cevap daireleri biraz küçülür, satırlar sıklaşır ve 5 sütun kullanılır.
  final bool compact;

  const IdFields({this.name = false, this.group = false, this.idDigits = 0, this.letters = '', this.compact = false});

  static const none = IdFields();

  /// Ad ve soyad için ayrı ayrı kaç harflik kutu.
  static const nameColumns = 12;

  /// Kimlik no hane sayısı sınırları.
  static const minIdDigits = 5, maxIdDigits = 12;

  bool get any => name || group || idDigits > 0;

  static const turkishLetters = 'ABCÇDEFGĞHIİJKLMNOÖPRSŞTUÜVYZ';
  static const _latin = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';

  /// Uygulama diline göre ad ızgarasının alfabesi. Latin olmayan ve harf
  /// ızgarasına sığmayan yazılarda (Çince, Japonca, Korece, Hintçe) adlar
  /// Latin harfleriyle kodlanır.
  static String lettersFor(String lang) => switch (lang) {
        'tr' => turkishLetters,
        'az' => 'ABCÇDEƏFGĞHXIİJKQLMNOÖPRSŞTUÜVYZ',
        'de' => 'ABCDEFGHIJKLMNOPQRSTUVWXYZÄÖÜ',
        'es' => 'ABCDEFGHIJKLMNÑOPQRSTUVWXYZ',
        'ru' => 'АБВГДЕЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ',
        'ar' => 'ابتثجحخدذرزسشصضطظعغفقكلمنهوي',
        _ => _latin,
      };

  String get alphabet => letters.isEmpty ? turkishLetters : letters;

  /// Şube harfleri: alfabenin ilk 12 harfi (Latin alfabelerde yalnız A–L,
  /// Ç/Ğ gibi harfler şube adında kullanılmaz).
  String get groupLetters {
    final a = alphabet;
    if (a.contains('A') && a.contains('L')) return 'ABCDEFGHIJKL';
    return a.substring(0, a.length < 12 ? a.length : 12);
  }

  /// Ülke (unvan sistemi) koduna göre kimlik numarasının varsayılan hane
  /// sayısı: Türkiye'de T.C. kimlik no 11 hane; diğer ülkelerde 10 (öğretmen
  /// 5–12 arasında değiştirebilir).
  static int defaultIdDigits(String country) => country == 'tr' ? 11 : 10;

  IdFields copyWith({bool? name, bool? group, int? idDigits, String? letters, bool? compact}) => IdFields(
        name: name ?? this.name,
        group: group ?? this.group,
        idDigits: idDigits ?? this.idDigits,
        letters: letters ?? this.letters,
        compact: compact ?? this.compact,
      );

  Map<String, dynamic> toJson() => {
        if (name) 'name': true,
        if (group) 'group': true,
        if (idDigits > 0) 'idDigits': idDigits,
        if (letters.isNotEmpty) 'letters': letters,
        if (compact) 'compact': true,
      };

  factory IdFields.fromJson(Object? j) {
    if (j is! Map) return none;
    final d = (j['idDigits'] as num?)?.toInt() ?? 0;
    return IdFields(
      name: j['name'] == true,
      group: j['group'] == true,
      idDigits: d <= 0 ? 0 : d.clamp(minIdDigits, maxIdDigits),
      letters: j['letters'] as String? ?? '',
      compact: j['compact'] == true,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is IdFields && other.name == name && other.group == group && other.idDigits == idDigits && other.letters == letters && other.compact == compact;

  @override
  int get hashCode => Object.hash(name, group, idDigits, letters, compact);
}
