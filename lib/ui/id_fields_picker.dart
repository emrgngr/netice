import 'package:material_ui/material_ui.dart';
import 'widgets.dart';

import '../core/models.dart';
import '../l10n/l10n.dart';
import '../main.dart';
import '../omr/form_layout.dart';

/// Formda kodlanacak bilgilerin kısa özeti: "Öğrenci no · Ad soyad · …".
String idFieldsSummary(IdFields ids, SchoolInfo school) => [
      tr('Öğrenci no'),
      if (ids.name) tr('Ad soyad'),
      if (ids.group) tr('{0} / şube', [school.group]),
      if (ids.idDigits > 0) idKindLabel(ids, school),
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
    // Ad soyad ya da harfli (pasaport) kimlik no yer kaplar; sığmazsa sıkı yerleşim.
    final roomy = value.name || value.idAlnum;
    final normalCap = _cap(value.copyWith(compact: false));
    final tightCap = _cap(value.copyWith(compact: true));
    final kindValue = value.preset != null ? 'p:${value.preset!.code}' : 'k:${value.idKind}';
    // Okulun ülkesi listenin başında; diğerleri ülke adına göre sıralı.
    // Türkiye'de ilk seçenek zaten T.C. kimlik no olduğundan listede tekrar edilmez.
    final home = country == 'tr' ? null : IdPreset.forCountry(country);
    final presets = [
      ?home,
      ...([...IdPreset.all]..sort((a, b) => tr(a.country).compareTo(tr(b.country))))
          .where((p) => p != home && !(country == 'tr' && p.code == 'tr')),
    ];
    IdFields fit(IdFields v) {
      final needs = v.name || v.idAlnum;
      if (!needs) return v.copyWith(compact: false);
      if (questionCount > _cap(v.copyWith(compact: false))) return v.copyWith(compact: true);
      return v;
    }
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
        onTap: nameFits ? (v) => onChanged(fit(v ? withName : value.copyWith(name: false))) : null,
        icon: Icons.badge_outlined,
        title: tr('Ad soyad (harf harf)'),
        subtitle: nameFits
            ? tr('Ad için {0}, soyad için {0} kutu; her kutuya bir harf yazılıp daire karartılır. Formda en fazla {1} soru olur.',
                [IdFields.nameColumns, value.name && value.compact ? compactCap : nameCap])
            : tr('Bu sınavda {0} soru var; ad soyad alanıyla formda en fazla {1} soru olabilir.', [questionCount, compactCap]),
      ),
      if (roomy)
        SwitchListTile(
          contentPadding: const EdgeInsets.only(left: 72, right: 16),
          value: value.compact,
          onChanged: !value.compact || questionCount <= normalCap ? (v) => onChanged(value.copyWith(compact: v)) : null,
          title: Text(tr('Sıkı yerleşim: {0} soruya kadar', [tightCap]), style: const TextStyle(fontWeight: FontWeight.w700)),
          subtitle: Text(tr('Cevap daireleri biraz küçülür, sorular 5 sütuna dizilir. Kapalıyken en fazla {0} soru sığar.', [normalCap])),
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
        onTap: (v) => onChanged(fit(!v
            ? value.copyWith(idDigits: 0)
            : value.preset != null
                ? value.withPreset(value.preset!)
                : value.idKind == IdFields.national && home != null
                    ? value.withPreset(home)
                    : value.copyWith(idDigits: value.idKind == IdFields.passport ? 9 : IdFields.defaultIdDigits(country)))),
        icon: Icons.fingerprint_rounded,
        title: tr('Kimlik numarası'),
        subtitle: tr('Numara okunamazsa öğrenci kimlik numarasından bulunur (öğrenci listesinde kayıtlıysa). Yabancı öğrenciler için de seçilebilir.'),
      ),
      if (value.idDigits > 0) ...[
        Padding(
          padding: const EdgeInsets.fromLTRB(72, 0, 16, 8),
          child: DropdownButtonFormField<String>(
            key: ValueKey('kind-$kindValue'),
            initialValue: kindValue,
            isExpanded: true,
            menuMaxHeight: 420,
            decoration: InputDecoration(labelText: tr('Kimlik türü / ülke')),
            items: [
              for (final k in IdFields.idKinds)
                DropdownMenuItem(
                  value: 'k:$k',
                  child: FitText(
                    switch (k) {
                      IdFields.national => idNumberLabel(school),
                      IdFields.mixed => tr('{0} (yerli ve yabancı öğrenci)', [idKindLabel(value.copyWith(idKind: k, idPreset: ''), school)]),
                      IdFields.passport => tr('Pasaport / belge no (harf ve rakam)'),
                      _ => tr('Başka bir ad ver'),
                    },
                    maxLines: 1,
                  ),
                ),
              for (final p in presets)
                DropdownMenuItem(
                  value: 'p:${p.code}',
                  child: FitText('${tr(p.country)}: ${p.labelFor(L10n.code)}', maxLines: 1),
                ),
            ],
            onChanged: (k) {
              if (k == null || k == kindValue) return;
              if (k.startsWith('p:')) {
                onChanged(fit(value.withPreset(IdPreset.byCode(k.substring(2))!)));
                return;
              }
              final kind = k.substring(2);
              final digits = kind == IdFields.passport
                  ? 9
                  : (value.idAlnum ? IdFields.defaultIdDigits(country) : value.idDigits);
              onChanged(fit(value.copyWith(idKind: kind, idDigits: digits, idPreset: '')));
            },
          ),
        ),
        if (value.preset == null && value.idKind == IdFields.custom)
          Padding(
            padding: const EdgeInsets.fromLTRB(72, 0, 16, 8),
            child: TextFormField(
              initialValue: value.idLabel,
              maxLength: 28,
              decoration: InputDecoration(labelText: tr('Formda görünecek ad'), hintText: tr('Ör. Öğrenci belge no'), hintMaxLines: 8),
              onChanged: (t) => onChanged(value.copyWith(idLabel: t.trim())),
            ),
          ),
        Padding(
          padding: const EdgeInsets.fromLTRB(72, 0, 16, 4),
          child: Text(
            switch (value.preset != null ? '' : value.idKind) {
              _ when value.preset != null => value.idAlnum
                  ? tr('{0} için {1} karakterlik, harf ve rakamlı ızgara hazırlandı. Gerekirse karakter sayısını değiştirebilirsiniz.', [tr(value.preset!.country), value.idDigits])
                  : tr('{0} için {1} haneli ızgara hazırlandı. Gerekirse hane sayısını değiştirebilirsiniz.', [tr(value.preset!.country), value.idDigits]),
              IdFields.mixed => tr('T.C. kimlik no ya da yabancı kimlik no (99 ile başlayan) aynı kutulara kodlanır; ikisi de yalnız rakamdır.'),
              IdFields.passport => tr('Rakamların altında A–Z harfleri de bulunur; pasaport ve yabancı belge numaraları kodlanabilir. Kısa numaralar soldan yazılır.'),
              _ => tr('Yalnız rakam kodlanır.'),
            },
            style: small,
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(72, 0, 16, 8),
          child: DropdownButtonFormField<int>(
            key: ValueKey('digits-${value.idKind}-${value.idDigits}'),
            initialValue: value.idDigits,
            isExpanded: true,
            decoration: InputDecoration(labelText: value.idAlnum ? tr('En fazla karakter') : tr('Hane sayısı')),
            items: [
              for (var d = IdFields.minIdDigits; d <= IdFields.maxIdDigits; d++)
                DropdownMenuItem(value: d, child: Text(value.idAlnum ? tr('{0} karakter', [d]) : tr('{0} hane', [d]))),
            ],
            onChanged: (d) => onChanged(fit(value.copyWith(idDigits: d ?? value.idDigits))),
          ),
        ),
      ],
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
