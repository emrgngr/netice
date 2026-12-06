import 'dart:math' as math;

import '../core/id_fields.dart';

/// Formdaki bir noktanın milimetre cinsinden konumu (A4: 210 × 297 mm).
class Pt {
  final double x;
  final double y;
  const Pt(this.x, this.y);
  @override
  String toString() => 'Pt(${x.toStringAsFixed(1)}, ${y.toStringAsFixed(1)})';
}

/// Netice A4 optik formunun geometrisi.
///
/// Form üreticisi (PDF) ve okuma motoru aynı yerleşimi kullanır; böylece
/// basılan her daire, okuma sırasında tam olarak aranan yerdedir.
class FormLayout {
  static const pageWidth = 210.0;
  static const pageHeight = 297.0;

  /// Köşe işaretlerinin kenar uzunluğu (mm).
  static const markerSize = 10.0;

  /// Köşe işaretlerinin sol üst köşeleri.
  static const _markerOrigins = [
    Pt(10, 10), // sol üst
    Pt(190, 10), // sağ üst
    Pt(190, 277), // sağ alt
    Pt(10, 277), // sol alt
  ];

  /// Köşe işaretlerinin merkezleri: sol üst, sağ üst, sağ alt, sol alt.
  static List<Pt> get markerCenters => _markerOrigins
      .map((p) => Pt(p.x + markerSize / 2, p.y + markerSize / 2))
      .toList();

  static List<Pt> get markerOrigins => _markerOrigins;

  /// Daire yarıçapı (mm).
  static const bubbleRadius = 2.4;

  /// Aynı sorudaki şıklar arası yatay mesafe (mm).
  static const choicePitch = 6.4;

  /// Soru satırları arası dikey mesafe (mm).
  static const rowPitch = 6.2;

  /// Bir sütundaki en fazla soru sayısı.
  static const questionsPerColumn = 25;

  /// Öğrenci numarası hane sayısı (eski formlar): 6.
  static const studentDigits = 6;

  /// Bu formdaki öğrenci numarası hane sayısı: 6 ya da 10.
  final int digits;

  final int questionCount;
  final int choiceCount;

  /// Kitapçık türü sayısı (1 = tek kitapçık). 2 ve üstünde formda kitapçık
  /// daireleri (A, B, C…) basılır ve okunur.
  final int booklets;

  /// Formda en fazla kaç kitapçık dairesi olabilir (A–H).
  static const maxBooklets = 8;

  /// Bir A4 formda en fazla soru. 100'e kadar klasik yerleşim (4 sütun × 25);
  /// fazlası geniş yerleşimle basılır ([dense]): 5 sütun, küçük daireler,
  /// 125'ten sonra satırlar sıklaşır (160'ta 32 satır, 4,8 mm aralık).
  static const maxQuestions = 160;

  /// Klasik yerleşimin en fazla soru sayısı.
  static const classicMax = 100;

  /// Öğrenci numarasına ek olarak kodlanan bilgiler (ad soyad, sınıf/şube,
  /// kimlik no). Biri bile seçiliyse form "kimlik bilgili" yerleşimle
  /// basılır: bu alanlar üstte küçük daireli ızgaralar olarak yer alır,
  /// cevaplar aşağı kayar. Hiçbiri yoksa yerleşim eskisiyle birebir aynıdır.
  final IdFields ids;

  FormLayout(
      {required this.questionCount, required this.choiceCount, this.booklets = 1, this.digits = 6, this.ids = IdFields.none}) {
    if (digits != 6 && digits != 10) {
      throw ArgumentError('Öğrenci numarası 6 ya da 10 hane olmalı');
    }
    if (questionCount < 1 || questionCount > maxQuestions) {
      throw ArgumentError('Soru sayısı 1–$maxQuestions arasında olmalı');
    }
    // 2–3 şık yalnız çocuk (ilkokul) sınavlarında; formun yerleşimi aynıdır.
    if (choiceCount < 2 || choiceCount > 5) {
      throw ArgumentError('Şık sayısı 2–5 arasında olmalı');
    }
    if (booklets < 1 || booklets > maxBooklets) {
      throw ArgumentError('Kitapçık sayısı 1–$maxBooklets arasında olmalı');
    }
    if (extended && questionCount > capacity) {
      throw ArgumentError('Bu kimlik alanlarıyla formda en fazla $capacity soru olabilir');
    }
  }

  /// Kimlik bilgili (genişletilmiş) yerleşim mi?
  bool get extended => ids.any && !mini;

  /// Bu kimlik alanlarıyla A4 formda en fazla kaç soru olur.
  static int capacityFor(IdFields ids, {int digits = 10, int booklets = 1}) {
    if (!ids.any) return maxQuestions;
    return FormLayout(questionCount: 1, choiceCount: 5, digits: digits, booklets: booklets, ids: ids).capacity;
  }

  /// Forma basılacak kimlik alanları: seçilenler bu soru sayısına sığmıyorsa
  /// (soru sayısı sonradan artırıldıysa) hiçbiri, form klasik basılır.
  static IdFields fittingIds(IdFields ids, {required int questions, int digits = 10, int booklets = 1}) =>
      ids.any && questions <= capacityFor(ids, digits: digits, booklets: booklets) ? ids : IdFields.none;

  /// Bu yerleşimde en fazla kaç soru basılabilir.
  int get capacity => extended ? math.min(classicMax, perColumn * (compact ? 5 : 4)) : maxQuestions;

  /// Geniş yerleşim: kimlik alanı olmayan, 100'den çok sorulu form. Sıkı
  /// yerleşimin daire ölçüleriyle 5 sütuna dizilir. 100 soruya kadar formlar
  /// eskisiyle birebir aynıdır (basılmış formlar okunmaya devam eder).
  bool get dense => !extended && !mini && questionCount > classicMax;

  /// Küçük daireli yerleşim (sıkı ya da geniş).
  bool get small => compact || dense;

  // ---- Kimlik bilgili yerleşimin ızgaraları ----

  /// Küçük kimlik dairelerinin yarıçapı (mm).
  static const idBubbleR = 1.5;
  static const _idPitchX = 3.8, _namePitchX = 3.9, _idPitchY = 3.6;

  /// Izgaralar bandının üstü (tek satır yazılı bilgi alanının altı).
  static const idBandTop = 34.0;

  /// Bir ızgara kutusunda ilk daire satırının kutunun üstüne uzaklığı
  /// (üstte başlık ve öğrencinin karakterleri yazacağı kutucuklar).
  static const _head = 13.0, _pad = 3.5;

  late final IdGeometry _geo = IdGeometry._(this);

  /// Kimlik bilgili yerleşimin kutuları; klasik formda null.
  IdGeometry? get idGeometry => extended ? _geo : null;

  bool get hasBooklets => booklets > 1;

  /// Bu yerleşimdeki (cevap) dairelerin yarıçapı (form birimiyle).
  double get bubbleR => small ? 1.8 : bubbleRadius;

  /// Sıkı yerleşim: ad soyadlı (ya da pasaport no'lu) formda 100 soruya kadar
  /// (5 sütun, küçük daireler).
  bool get compact => extended && ids.compact && (ids.name || ids.idAlnum);

  /// Kimlik no dairelerinin yarıçapı: pasaportta (36 satır) biraz küçük.
  double get idCharR => ids.idAlnum ? 1.25 : idBubbleR;

  /// Cevap şıkları arası yatay mesafe.
  double get answerChoicePitch => small ? 5.1 : choicePitch;

  /// Soru numarası ile ilk şık arasındaki pay.
  double get _labelOffset => small ? 9.0 : 10.0;

  /// Cevap satırları arası dikey mesafe: sıkı yerleşimde 20 satır sığacak kadar.
  double get rowStep {
    if (compact) return math.min(rowPitch, (_answersBottom - answerTop) / 19);
    if (dense) return math.min(rowPitch, (_answersBottom - answerTop) / (perColumn - 1));
    return rowPitch;
  }

  /// Çeyrek A4 kısa quiz formu mu?
  bool get mini => false;

  // ---- Öğrenci numarası alanı ----

  /// Numara ızgarasının sol üst dairesinin merkezi (6 haneli formda).
  /// 10 haneli formda ızgara sola uzar, sütunlar biraz sıklaşır; sağ kenar
  /// aynı kalır.
  static const studentOrigin = Pt(140, 40);
  static const digitPitchX = 7.0;
  static const digitPitchY = 6.2;

  bool get wideNumber => digits == 10;
  double get _digitPitch => wideNumber ? 6.0 : digitPitchX;
  double get _studentLeft => wideNumber ? 126.0 : studentOrigin.x;

  /// Bilgi alanlarının (ad, sınıf…) sağ kenarı: numara kutusunun solu.
  double get infoRight => wideNumber ? 116.0 : 128.0;

  /// [digit] numaralı hanenin (0 = en soldaki) [value] değerinin dairesi.
  Pt studentBubble(int digit, int value) {
    if (extended) {
      final b = _geo.number;
      return Pt(b.x0 + _pad + digit * _idPitchX, b.y0 + _head + value * _idPitchY);
    }
    return Pt(
      _studentLeft + digit * _digitPitch,
      studentOrigin.y + value * digitPitchY,
    );
  }

  /// Numara dairelerinin yarıçapı.
  double get numberR => extended ? idBubbleR : bubbleR;

  /// Kitapçık dairelerinin yarıçapı.
  double get bookletR => extended ? idBubbleR : bubbleR;

  // ---- Kitapçık türü (A, B, C…) ----

  /// Kitapçık dairelerinin sütun sayısı: 4'e kadar tek satır, fazlası iki satır.
  int get bookletColumns => booklets <= 4 ? booklets : (booklets / 2).ceil();
  int get bookletRows => booklets <= 4 ? 1 : 2;

  /// Kitapçık dairesinin merkezi (0 = A, 1 = B, 2 = C…).
  ///
  /// İki kitapçıkta yerleşim eski formlarla aynıdır (basılmış A/B formları
  /// okunmaya devam eder). Daha fazlasında daireler sıkışık bir ızgaraya dizilir.
  Pt bookletBubble(int b) {
    if (extended) {
      final k = _geo.booklet!;
      return Pt(k.x0 + k.w / 2, k.y0 + _head + b * _idPitchY);
    }
    // 10 haneli formda numara kutusu genişlediği için daireler sola kayar.
    final shift = wideNumber ? -16.0 : 0.0;
    if (booklets <= 2) return Pt(113.5 + shift + b * 9.0, 88.6);
    final cols = bookletColumns;
    final col = b % cols, row = b ~/ cols;
    final x = 116.5 + shift + (col - (cols - 1) / 2) * 6.6;
    final y = bookletRows == 1 ? 88.6 : 86.8 + row * 6.3;
    return Pt(x, y);
  }

  // ---- Cevap alanı ----

  static const answersTop = 110.0;
  static const answersLeft = 24.0;

  /// Son soru satırının en alt konumu (alt bilgi yazısının üstü).
  static const _answersBottom = 258.8;

  /// Bu yerleşimde cevap alanının ilk satırı.
  double get answerTop => extended ? _geo.bottom + 16 : answersTop;

  /// Bir sütundaki soru sayısı (klasik formda 25).
  int get perColumn => extended
      ? math.min(questionsPerColumn, ((_answersBottom - answerTop) / rowStep + 1e-9).floor() + 1)
      : dense
          ? math.max(questionsPerColumn, (questionCount / 5).ceil())
          : questionsPerColumn;

  int get columnCount => (questionCount / perColumn).ceil();

  /// Sütunlar arası mesafe, kullanılabilir genişliğe yayılır.
  double get columnPitch {
    if (small) {
      // Numara + şıklar + sağ pay; sütunlar sayfanın genişliğine yayılır.
      final span = _labelOffset + (choiceCount - 1) * answerChoicePitch + 2.9;
      if (columnCount <= 1) return span;
      return math.min(span + 6, (187 - answersLeft - span) / (columnCount - 1));
    }
    final blockWidth = (choiceCount - 1) * choicePitch + 12;
    if (columnCount <= 1) return blockWidth;
    final usable = 186 - answersLeft - blockWidth;
    return math.max(blockWidth + 4, usable / (columnCount - 1));
  }

  /// Soru [index] (0'dan başlar), şık [choice] (0 = A) dairesinin merkezi.
  Pt answerBubble(int index, int choice) {
    final col = index ~/ perColumn;
    final row = index % perColumn;
    return Pt(
      answersLeft + col * columnPitch + _labelOffset + choice * answerChoicePitch,
      answerTop + row * rowStep,
    );
  }

  /// Soru numarasının yazılacağı nokta (dairelerin solunda).
  Pt questionLabel(int index) {
    final b = answerBubble(index, 0);
    return Pt(b.x - 10, b.y);
  }
}

/// Kimlik bilgili formda bir ızgara kutusu (mm).
class IdBox {
  final double x0, y0, w, h;
  const IdBox(this.x0, this.y0, this.w, this.h);
  double get x1 => x0 + w;
  double get y1 => y0 + h;
}

/// Kimlik bilgili formun ızgara yerleşimi: ad soyad solda (seçildiyse),
/// numara, sınıf/şube, kimlik no ve kitapçık sağda satır satır dizilir.
class IdGeometry {
  final FormLayout _l;
  late final IdBox? name;
  late final IdBox number;
  late final IdBox? group;
  late final IdBox? nationalId;
  late final IdBox? booklet;

  /// Izgaraların en alt kenarı.
  late final double bottom;

  IdGeometry._(this._l) {
    final ids = _l.ids;
    const top = FormLayout.idBandTop, gap = 2.0, right = 186.0;
    const p = FormLayout._pad, h0 = FormLayout._head, py = FormLayout._idPitchY;
    double digitsW(int n) => 2 * p + (n - 1) * FormLayout._idPitchX;
    double rowsH(int n) => h0 + (n - 1) * py + p;
    var left = 24.0;
    if (ids.name) {
      final w = 2 * p + (2 * IdFields.nameColumns - 1) * FormLayout._namePitchX + _nameGap;
      name = IdBox(left, top, w, h0 + (ids.alphabet.length - 1) * _nameStepY + p);
      left += w + 2.5;
    } else {
      name = null;
    }
    // Sağdaki kutular raf raf dizilir.
    // Ad ızgarasının yanına sığmayan geniş kutu (uzun harfli kimlik no) adın
    // altına, sayfanın solundan başlayan yeni rafa iner.
    var x = left, y = top, rowH = 0.0;
    IdBox place(double w, double h) {
      if (x + w > right && left > 24 && w > right - left) {
        y = math.max(y + rowH, name!.y1) + gap;
        left = 24;
        x = left;
        rowH = 0;
      } else if (x > left && x + w > right) {
        x = left;
        y += rowH + gap;
        rowH = 0;
      }
      final b = IdBox(x, y, w, h);
      x += w + gap;
      rowH = math.max(rowH, h);
      return b;
    }

    number = place(digitsW(_l.digits), rowsH(10));
    group = ids.group ? place(2 * p + FormLayout._idPitchX + _groupGap, rowsH(math.max(10, ids.groupLetters.length))) : null;
    nationalId = ids.idDigits > 0
        ? place(digitsW(ids.idDigits), h0 + (ids.idChars.length - 1) * _idStepY + p)
        : null;
    booklet = _l.booklets > 1 ? place(9, rowsH(_l.booklets)) : null;
    bottom = [
      if (name != null) name!.y1,
      for (final b in [number, group, nationalId, booklet])
        if (b != null) b.y1,
    ].reduce(math.max);
  }

  static const _nameGap = 2.6, _groupGap = 4.6;

  /// Ad (part 0) ya da soyad (part 1) ızgarasında [col]. sütunun [row]. harfi.
  Pt nameBubble(int part, int col, int row) {
    final b = name!;
    final c = part * IdFields.nameColumns + col;
    return Pt(b.x0 + FormLayout._pad + c * FormLayout._namePitchX + (part == 1 ? _nameGap : 0),
        b.y0 + FormLayout._head + row * _nameStepY);
  }

  /// Ad ızgarasında harf satırları arası: sıkı yerleşimde biraz daha sık.
  double get _nameStepY => _l.ids.compact ? 3.3 : FormLayout._idPitchY;

  /// Sınıf/şube: sütun 0–1 sınıfın iki hanesi (0–9), sütun 2 şube harfi.
  Pt groupBubble(int col, int row) {
    final b = group!;
    final dx = switch (col) { 0 => 0.0, 1 => FormLayout._idPitchX, _ => FormLayout._idPitchX + _groupGap };
    return Pt(b.x0 + FormLayout._pad + dx, b.y0 + FormLayout._head + row * FormLayout._idPitchY);
  }

  /// Kimlik numarasının [digit]. hanesinin [value] dairesi.
  Pt idBubble(int digit, int value) {
    final b = nationalId!;
    return Pt(b.x0 + FormLayout._pad + digit * FormLayout._idPitchX, b.y0 + FormLayout._head + value * _idStepY);
  }

  /// Kimlik no satırları arası: pasaportta (rakam + harf) daha sık.
  double get _idStepY => _l.ids.idAlnum ? 2.9 : FormLayout._idPitchY;

  /// Bir ızgara kutusunda yazma kutucuklarının üst ve alt kenarı (kutunun üstünden).
  static const writeTop = 5.0, writeBottom = 10.2;
}

/// Çeyrek A4 (A6) kısa quiz formu. Bir A4 kâğıda dört tane basılır, kesilip
/// dağıtılır.
///
/// Koordinatlar A4 formuyla aynı çerçevede (210 × 297 birim) tutulur ve
/// basılırken yarı ölçeğe küçültülür (A serisi kâğıtlar aynı orandadır). Böylece
/// köşe kareleri, kenardaki makine kodu ve düzleştirme A4 formuyla birebir
/// aynıdır; yalnızca daireler başka yerdedir ve kâğıtta küçülmesinler diye
/// biraz daha büyük çizilir. Okuma motoru iki yerleşimi de dener ve daire
/// çemberleri hangisine uyuyorsa onu seçer.
class MiniFormLayout extends FormLayout {
  MiniFormLayout({required super.questionCount, required super.choiceCount, super.digits = 6}) : super(booklets: 1) {
    if (questionCount > maxQuestionsFor(digits)) {
      throw ArgumentError('Kısa quiz formunda en fazla ${maxQuestionsFor(digits)} soru olabilir');
    }
  }

  /// Kısa formdaki en fazla soru sayısı (10 haneli numarada alan daralır).
  static int maxQuestionsFor(int digits) => digits == 10 ? 14 : 20;

  /// Basılı ölçek: form birimi × [printScale] = mm.
  static const printScale = 0.5;

  @override
  bool get mini => true;

  @override
  double get bubbleR => 4.2;

  /// Öğrenci numarası: her hane bir satır, değerler 0–9 soldan sağa.
  static const numberTop = 78.0;
  static const numberLeft = 66.0;
  static const numberPitchX = 12.6;
  double get numberPitchY => wideNumber ? 10.6 : 12.2;

  @override
  Pt studentBubble(int digit, int value) => Pt(numberLeft + value * numberPitchX, numberTop + digit * numberPitchY);

  /// Cevap alanı: iki sütun.
  int get rowsPerColumn => wideNumber ? 7 : 10;
  double get answerRowPitch => wideNumber ? 11.6 : 11.8;
  @override
  double get answerTop => studentBubble(digits - 1, 0).y + 22;
  static const answerPitchX = 14.0;
  static const _columnLeft = [45.0, 123.0];

  @override
  int get columnCount => (questionCount / rowsPerColumn).ceil();

  @override
  Pt answerBubble(int index, int choice) {
    final col = (index ~/ rowsPerColumn).clamp(0, 1);
    final row = index % rowsPerColumn;
    return Pt(_columnLeft[col] + choice * answerPitchX, answerTop + row * answerRowPitch);
  }

  @override
  Pt questionLabel(int index) {
    final b = answerBubble(index, 0);
    return Pt(b.x - 11, b.y);
  }
}
