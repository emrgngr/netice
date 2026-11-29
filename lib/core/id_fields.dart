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

  /// Kimlik numarasının türü: [national] (T.C. / ülkenin kimlik no),
  /// [mixed] (T.C. ya da yabancı kimlik no; ikisi de rakam), [passport]
  /// (pasaport / yabancı belge no; harf ve rakam), [custom] (adı [idLabel]).
  final String idKind;

  /// [custom] türde formda görünecek ad (ör. "Öğrenci belge no").
  final String idLabel;

  /// Ülkeye göre hazır kimlik biçimi ([IdPreset.code]); boşsa [idKind] geçerli.
  final String idPreset;

  static const national = 'national', mixed = 'mixed', passport = 'passport', custom = 'custom';
  static const idKinds = [national, mixed, passport, custom];

  const IdFields(
      {this.name = false,
      this.group = false,
      this.idDigits = 0,
      this.letters = '',
      this.compact = false,
      this.idKind = national,
      this.idLabel = '',
      this.idPreset = ''});

  /// Seçili ülke biçimi (yoksa null).
  IdPreset? get preset => IdPreset.byCode(idPreset);

  /// Kimlik no harf de içerebilir mi (pasaport)? Izgara rakamlar + A–Z olur.
  bool get idAlnum => idKind == passport && idDigits > 0;

  /// Kimlik no ızgarasının satırları: rakamlar, pasaportta ardından A–Z.
  List<String> get idChars => [
        for (var d = 0; d < 10; d++) '$d',
        if (idAlnum) for (var c = 65; c <= 90; c++) String.fromCharCode(c),
      ];

  /// Kimlik numarasını karşılaştırmak için: büyük harf, yalnız harf ve rakam.
  static String normalizeId(String s) => s.toUpperCase().replaceAll(RegExp(r'[^0-9A-Z]'), '');

  static const none = IdFields();

  /// Ad ve soyad için ayrı ayrı kaç harflik kutu.
  static const nameColumns = 12;

  /// Kimlik no hane sayısı sınırları.
  static const minIdDigits = 5, maxIdDigits = 18;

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

  IdFields copyWith({bool? name, bool? group, int? idDigits, String? letters, bool? compact, String? idKind, String? idLabel, String? idPreset}) =>
      IdFields(
        name: name ?? this.name,
        group: group ?? this.group,
        idDigits: idDigits ?? this.idDigits,
        letters: letters ?? this.letters,
        compact: compact ?? this.compact,
        idKind: idKind ?? this.idKind,
        idLabel: idLabel ?? this.idLabel,
        idPreset: idPreset ?? this.idPreset,
      );

  /// Ülke biçimini uygular: hane sayısı ve harf/rakam düzeni gelir.
  IdFields withPreset(IdPreset p) =>
      copyWith(idPreset: p.code, idDigits: p.length, idKind: p.alnum ? passport : national, idLabel: '');

  Map<String, dynamic> toJson() => {
        if (name) 'name': true,
        if (group) 'group': true,
        if (idDigits > 0) 'idDigits': idDigits,
        if (letters.isNotEmpty) 'letters': letters,
        if (compact) 'compact': true,
        if (idKind != national) 'idKind': idKind,
        if (idLabel.isNotEmpty) 'idLabel': idLabel,
        if (idPreset.isNotEmpty) 'idPreset': idPreset,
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
      idKind: idKinds.contains(j['idKind']) ? j['idKind'] as String : national,
      idLabel: j['idLabel'] as String? ?? '',
      idPreset: IdPreset.byCode(j['idPreset'] as String?)?.code ?? '',
    );
  }

  @override
  bool operator ==(Object other) =>
      other is IdFields && other.name == name && other.group == group && other.idDigits == idDigits && other.letters == letters &&
      other.compact == compact &&
      other.idKind == idKind &&
      other.idLabel == idLabel &&
      other.idPreset == idPreset;

  @override
  int get hashCode => Object.hash(name, group, idDigits, letters, compact, idKind, idLabel, idPreset);
}

/// Ülkelere göre kimlik numarası biçimi: belgenin adı, uzunluğu ve harf
/// içerip içermediği. Ad, o ülkenin kendi dilinde ([native]) tutulur; formun
/// dili o yazıyla basılmıyorsa Latin harfli adı ([latin]) kullanılır.
class IdPreset {
  final String code;
  final String flag;

  /// Ülke adı (Türkçe anahtar; ekranda çevrilir).
  final String country;
  final String native;
  final String latin;

  /// [native] adın yazıldığı dil (o dilde basılan formda kullanılır).
  final String script;
  final int length;
  final bool alnum;

  const IdPreset(this.code, this.flag, this.country, this.native, this.length,
      {this.alnum = false, this.latin = '', this.script = ''});

  /// Formda basılacak ad: uygulama dili [script] değilse Latin harfli ad.
  String labelFor(String lang) => latin.isEmpty || script == lang ? native : latin;

  static IdPreset? byCode(String? c) {
    if (c == null || c.isEmpty) return null;
    for (final p in all) {
      if (p.code == c) return p;
    }
    return null;
  }

  /// Uygulama diline (ülkeye) göre önerilen biçim.
  static IdPreset? forCountry(String lang) => byCode(switch (lang) {
        'ar' => 'sa',
        'zh' => 'cn',
        'ja' => 'jp',
        'pt' => 'br',
        'hi' => 'in',
        'ko' => 'kr',
        'en' => null,
        final c => c,
      });

  static const all = [
    IdPreset('tr', '🇹🇷', 'Türkiye', 'T.C. Kimlik No', 11),
    IdPreset('az', '🇦🇿', 'Azerbaycan', 'FİN kod', 7, alnum: true),
    IdPreset('de', '🇩🇪', 'Almanya', 'Steuer-ID', 11),
    IdPreset('fr', '🇫🇷', 'Fransa', 'INE', 11, alnum: true),
    IdPreset('es', '🇪🇸', 'İspanya', 'DNI / NIE', 9, alnum: true),
    IdPreset('it', '🇮🇹', 'İtalya', 'Codice fiscale', 16, alnum: true),
    IdPreset('gb', '🇬🇧', 'Birleşik Krallık', 'UPN', 13, alnum: true),
    IdPreset('us', '🇺🇸', 'ABD', 'SSN', 9),
    IdPreset('ru', '🇷🇺', 'Rusya', 'СНИЛС', 11, latin: 'SNILS', script: 'ru'),
    IdPreset('ua', '🇺🇦', 'Ukrayna', 'РНОКПП', 10, latin: 'RNOKPP', script: 'ru'),
    IdPreset('kz', '🇰🇿', 'Kazakistan', 'ЖСН / ИИН', 12, latin: 'IIN', script: 'ru'),
    IdPreset('uz', '🇺🇿', 'Özbekistan', 'JShShIR', 14),
    IdPreset('tm', '🇹🇲', 'Türkmenistan', 'Şahsy belgi', 10),
    IdPreset('kg', '🇰🇬', 'Kırgızistan', 'ПИН', 14, latin: 'PIN', script: 'ru'),
    IdPreset('ge', '🇬🇪', 'Gürcistan', 'Piradi nomeri', 11),
    IdPreset('bg', '🇧🇬', 'Bulgaristan', 'ЕГН', 10, latin: 'EGN', script: 'ru'),
    IdPreset('gr', '🇬🇷', 'Yunanistan', 'AMKA', 11),
    IdPreset('sy', '🇸🇾', 'Suriye', 'الرقم الوطني', 11, latin: 'National No', script: 'ar'),
    IdPreset('iq', '🇮🇶', 'Irak', 'رقم البطاقة الوطنية', 12, latin: 'National ID', script: 'ar'),
    IdPreset('ir', '🇮🇷', 'İran', 'کد ملی', 10, latin: 'Code Melli', script: 'ar'),
    IdPreset('af', '🇦🇫', 'Afganistan', 'تذکره', 13, latin: 'Tazkira', script: 'ar'),
    IdPreset('sa', '🇸🇦', 'Suudi Arabistan', 'رقم الهوية / الإقامة', 10, latin: 'National ID / Iqama', script: 'ar'),
    IdPreset('eg', '🇪🇬', 'Mısır', 'الرقم القومي', 14, latin: 'National ID', script: 'ar'),
    IdPreset('ae', '🇦🇪', 'Birleşik Arap Emirlikleri', 'رقم الهوية', 15, latin: 'Emirates ID', script: 'ar'),
    IdPreset('pk', '🇵🇰', 'Pakistan', 'CNIC / B-Form', 13),
    IdPreset('in', '🇮🇳', 'Hindistan', 'Aadhaar', 12),
    IdPreset('cn', '🇨🇳', 'Çin', '身份证号', 18, alnum: true, latin: 'Shenfenzheng', script: 'zh'),
    IdPreset('jp', '🇯🇵', 'Japonya', 'マイナンバー', 12, latin: 'My Number', script: 'ja'),
    IdPreset('kr', '🇰🇷', 'Güney Kore', '주민등록번호', 13, latin: 'RRN', script: 'ko'),
    IdPreset('id', '🇮🇩', 'Endonezya', 'NISN', 10),
    IdPreset('br', '🇧🇷', 'Brezilya', 'CPF', 11),
    IdPreset('mx', '🇲🇽', 'Meksika', 'CURP', 18, alnum: true),
  ];
}
