import 'package:material_ui/material_ui.dart';

import '../core/models.dart';
import '../l10n/l10n.dart';
import '../main.dart';
import '../omr/form_layout.dart';

/// Formda kodlanacak bilgilerin kısa özeti: "Öğrenci no · Ad soyad · …".
String idFieldsSummary(IdFields ids, SchoolInfo school) => [
      tr('Öğrenci no'),
      if (ids.name) tr('Ad soyad'),
      if (ids.group) tr('{0} / şube', [school.group]),
      if (ids.idDigits > 0) idNumberLabel(school),
    ].join(' · ');

/// Optik formda öğrencinin daire karartarak kodlayacağı bilgilerin seçimi:
/// öğrenci numarası (her zaman), ad soyad, sınıf/şube ve kimlik no.
class IdFieldsPicker extends StatelessWidget {
  final IdFields value;
  final ValueChanged<IdFields> onChanged;
  final int questionCount;
  final int digits;
  final int booklets;
  final SchoolInfo school;

  const IdFieldsPicker({
    super.key,
    required this.value,
    required this.onChanged,
    required this.questionCount,
    required this.school,
    this.digits = 10,
    this.booklets = 1,
  });

  int _cap(IdFields ids) => FormLayout.capacityFor(ids, digits: digits, booklets: booklets);

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final small = t.textTheme.bodySmall;
    final named = value.copyWith(name: true, letters: value.letters.isEmpty ? IdFields.lettersFor(L10n.code) : null);
    final nameCap = _cap(named.copyWith(compact: false));
    final compactCap = _cap(named.copyWith(compact: true));
    // Soru sayısı normal yerleşime sığmıyorsa ad soyad sıkı yerleşimle açılır.
    final withName = questionCount > nameCap ? named.copyWith(compact: true) : named;
    final nameFits = value.name || questionCount <= compactCap;
    final cap = _cap(value);
    final country = idCountry(school);
    Widget tile({
      required bool checked,
      required ValueChanged<bool>? onTap,
      required IconData icon,
      required String title,
      required String subtitle,
    }) =>
        CheckboxListTile(
          value: checked,
          onChanged: onTap == null ? null : (v) => onTap(v ?? false),
          secondary: Icon(icon),
          title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
          subtitle: Text(subtitle),
          controlAffinity: ListTileControlAffinity.trailing,
        );

    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
      tile(
        checked: true,
        onTap: null,
        icon: Icons.pin_outlined,
        title: tr('Öğrenci numarası'),
        subtitle: tr('Her formda bulunur; öğrenci {0} haneli numarasını kodlar.', [digits]),
      ),
      tile(
        checked: value.name,
        onTap: nameFits ? (v) => onChanged(v ? withName : value.copyWith(name: false)) : null,
        icon: Icons.badge_outlined,
        title: tr('Ad soyad (harf harf)'),
        subtitle: nameFits
            ? tr('Ad için {0}, soyad için {0} kutu; her kutuya bir harf yazılıp daire karartılır. Formda en fazla {1} soru olur.',
                [IdFields.nameColumns, value.name && value.compact ? compactCap : nameCap])
            : tr('Bu sınavda {0} soru var; ad soyad alanıyla formda en fazla {1} soru olabilir.', [questionCount, compactCap]),
      ),
      if (value.name)
        SwitchListTile(
          contentPadding: const EdgeInsets.only(left: 72, right: 16),
          value: value.compact,
          onChanged: !value.compact || questionCount <= nameCap ? (v) => onChanged(value.copyWith(compact: v)) : null,
          title: Text(tr('Sıkı yerleşim: {0} soruya kadar', [compactCap]), style: const TextStyle(fontWeight: FontWeight.w700)),
          subtitle: Text(tr('Cevap daireleri biraz küçülür, sorular 5 sütuna dizilir. Kapalıyken en fazla {0} soru sığar.', [nameCap])),
        ),
      tile(
        checked: value.group,
        onTap: (v) => onChanged(value.copyWith(group: v)),
        icon: Icons.groups_2_outlined,
        title: tr('{0} / şube', [school.group]),
        subtitle: tr('İki haneli {0} ve şube harfi (A–L). Boş formlar doğru şubenin sınavına kaydedilir.', [school.group.toLowerCase()]),
      ),
      tile(
        checked: value.idDigits > 0,
        onTap: (v) => onChanged(value.copyWith(idDigits: v ? IdFields.defaultIdDigits(country) : 0)),
        icon: Icons.fingerprint_rounded,
        title: idNumberLabel(school),
        subtitle: tr('Numara okunamazsa öğrenci kimlik numarasından bulunur (öğrenci listesinde kayıtlıysa).'),
      ),
      if (value.idDigits > 0)
        Padding(
          padding: const EdgeInsets.fromLTRB(72, 0, 16, 8),
          child: DropdownButtonFormField<int>(
            initialValue: value.idDigits,
            isExpanded: true,
            decoration: InputDecoration(labelText: tr('{0} hane sayısı', [idNumberLabel(school)])),
            items: [
              for (var d = IdFields.minIdDigits; d <= IdFields.maxIdDigits; d++)
                DropdownMenuItem(value: d, child: Text(tr('{0} hane', [d]))),
            ],
            onChanged: (d) => onChanged(value.copyWith(idDigits: d ?? value.idDigits)),
          ),
        ),
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
        child: Text(
          value.any
              ? (questionCount <= cap
                  ? tr('Seçtiğiniz bilgiler formun üstünde ızgara olarak yer alır; cevaplar aşağı kayar. Formda en fazla {0} soru olur.', [cap])
                  : tr('Bu seçimle formda en fazla {0} soru olabilir; sınavda {1} soru olduğu için form klasik düzende basılır.', [cap, questionCount]))
              : tr('Yalnız öğrenci numarası kodlanır (klasik form).'),
          style: small,
        ),
      ),
    ]);
  }
}

/// Seçimi pencerede gösterir ve sınava (ortak sınavın diğer şubelerine de)
/// kaydeder. Değişiklik olduysa true döner.
Future<bool> editExamIdFields(BuildContext context, Exam exam) async {
  final store = StoreScope.of(context);
  var ids = exam.idFields;
  final ok = await showDialog<bool>(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, set) => AlertDialog(
        title: Text(tr('Formda kodlanacak bilgiler')),
        contentPadding: const EdgeInsets.fromLTRB(0, 16, 0, 0),
        content: SizedBox(
          width: 460,
          child: SingleChildScrollView(
            child: IdFieldsPicker(
              value: ids,
              onChanged: (v) => set(() => ids = v),
              questionCount: exam.questionCount,
              digits: exam.numberDigits,
              booklets: exam.bookletCount,
              school: store.reportSchool,
            ),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(tr('Vazgeç'))),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(tr('Kaydet'))),
        ],
      ),
    ),
  );
  if (ok != true || ids == exam.idFields) return false;
  store.setIdFields(exam, ids);
  return true;
}
