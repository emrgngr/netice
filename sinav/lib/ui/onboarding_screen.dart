import 'package:material_ui/material_ui.dart';

import '../core/content.dart';
import '../core/progress.dart';
import 'profile_screen.dart';
import 'exam_picker.dart';
import 'scope.dart';
import 'theme.dart';
import 'widgets.dart';
import '../core/flavor.dart';
import '../l10n/l10n.dart';

/// İlk açılış: sınav seçimi, tarih, hedef ve günlük soru hedefi.
/// Hesap gerekmez; takma ad isteğe bağlıdır.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int step = 0;
  final Set<String> selected = {};
  String? active;
  DateTime? date;
  double target = 70;
  int goal = 40;
  final name = TextEditingController();

  @override
  void dispose() {
    name.dispose();
    super.dispose();
  }

  void _finish() {
    final p = ProgressScope.read(context);
    final a = active ?? selected.first;
    p.finishOnboarding(
      selected: [a, ...selected.where((e) => e != a)],
      active: a,
      date: date == null ? null : dayKey(date!),
      target: target.round(),
      goal: goal,
      name: name.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final pages = [_welcome(c), _exams(c), _plan(c)];
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 620),
            child: Column(children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                child: Row(children: [
                  for (var i = 0; i < 3; i++)
                    Expanded(
                      child: Container(
                        height: 5,
                        margin: const EdgeInsets.symmetric(horizontal: 3),
                        decoration: BoxDecoration(color: i <= step ? c.acc : c.line, borderRadius: BorderRadius.circular(4)),
                      ),
                    ),
                  // İlk açılışta dil seçimi (yabancı öğrenciler için).
                  const SizedBox(width: 8),
                  TextButton(
                    onPressed: () => ProfileScreen.pickLanguage(context),
                    child: Text('${AppLanguage.byCode(L10n.code).flag} ${L10n.code.toUpperCase()}'),
                  ),
                ]),
              ),
              Expanded(child: AnimatedSwitcher(duration: const Duration(milliseconds: 250), child: KeyedSubtree(key: ValueKey(step), child: pages[step]))),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 18),
                child: Row(children: [
                  if (step > 0)
                    OutlinedButton(onPressed: () => setState(() => step--), child: Text(tr('Geri'))),
                  if (step > 0) const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton(
                      onPressed: step == 1 && selected.isEmpty
                          ? null
                          : () {
                              if (step < 2) {
                                setState(() => step++);
                              } else {
                                _finish();
                              }
                            },
                      child: Text(step == 0 ? tr('Başlayalım') : step == 1 ? tr('Devam') : tr('Hazırım')),
                    ),
                  ),
                ]),
              ),
            ]),
          ),
        ),
      ),
    );
  }

  Widget _welcome(SinavColors c) => ListView(padding: const EdgeInsets.all(24), children: [
        const SizedBox(height: 30),
        const Center(child: BrandLockup(height: 64)),
        const SizedBox(height: 36),
        Text(AppFlavor.kolluk ? tr('Sahada doğru karar, sınavda net başarı.') : tr('Oku. Çöz. Neticeyi gör.'), textAlign: TextAlign.center, style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: c.ink)),
        const SizedBox(height: 12),
        Text(tr('Konu özetleri, hap bilgiler, denemeler ve yanlış defteri tek yerde. Hesap açman gerekmez; verilerin cihazında kalır.'),
            textAlign: TextAlign.center, style: TextStyle(fontSize: 15.5, color: c.sub, height: 1.45)),
        const SizedBox(height: 28),
        TileGrid(phone: 2, wide: 4, minTile: 130, children: [
          for (final (i, t, tint) in [
            (Icons.menu_book_outlined, tr('3–5 dakikalık konu özetleri'), c.acc),
            (Icons.medication_outlined, tr('Sınavda çıkan hap bilgiler'), const Color(0xFF7C3AED)),
            (Icons.timer_outlined, tr('Gerçek süreli denemeler ve net hesabı'), c.em),
            (Icons.sports_kabaddi_outlined, tr('Arkadaşınla 10 soruluk düello'), const Color(0xFFF59E0B)),
          ])
            FeatureTile(icon: i, title: t, tint: tint),
        ]),
      ]);

  Widget _exams(SinavColors c) {
    Widget chips(ExamGroup g) => Wrap(spacing: 8, runSpacing: 8, children: [
          for (final e in g.exams)
            FilterChip(
              label: Text(e.name),
              selected: selected.contains(e.id),
              showCheckmark: false,
              selectedColor: c.btn,
              backgroundColor: c.card,
              side: BorderSide(color: selected.contains(e.id) ? c.btn : c.line),
              labelStyle: TextStyle(fontWeight: FontWeight.w700, color: selected.contains(e.id) ? Colors.white : c.ink),
              onSelected: (v) => setState(() {
                if (v) {
                  selected.add(e.id);
                  active ??= e.id;
                } else {
                  selected.remove(e.id);
                  if (active == e.id) active = selected.firstOrNull;
                }
              }),
            ),
        ]);
    return ListView(padding: const EdgeInsets.all(20), children: [
      Text(tr('Hangi sınava hazırlanıyorsun?'), style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: c.ink)),
      const SizedBox(height: 6),
      Text(tr('Birden çok seçebilirsin. Sonra da değiştirebilirsin.'), style: TextStyle(color: c.sub)),
      for (final s in Content.sectionsFor(L10n.code))
        if (s.groups.isNotEmpty) ...[
          SectionHeader(section: s),
          if (s.key == 'diger')
            for (final g in s.groups)
              Theme(
                data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                child: ExpansionTile(
                  tilePadding: const EdgeInsets.symmetric(horizontal: 4),
                  initiallyExpanded: g.exams.any((e) => selected.contains(e.id)),
                  iconColor: c.ink,
                  collapsedIconColor: c.sub,
                  title: Text(groupTitle(g, inOthers: true), style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
                  childrenPadding: const EdgeInsets.only(bottom: 10),
                  expandedAlignment: Alignment.centerLeft,
                  children: [chips(g)],
                ),
              )
          else
            for (final g in s.groups) ...[SectionTitle(groupTitle(g)), chips(g)],
        ],
    ]);
  }

  Widget _plan(SinavColors c) {
    final a = active ?? selected.firstOrNull ?? 'kpss_lisans';
    final p = ProgressScope.read(context);
    final shown = date ?? p.examDate(a);
    return ListView(padding: const EdgeInsets.all(20), children: [
      Text(tr('Planını kuralım'), style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: c.ink)),
      const SizedBox(height: 6),
      Text(tr('Ana sınavın: {0}', [Content.exam(a).name]), style: TextStyle(color: c.sub)),
      if (selected.length > 1) ...[
        const SizedBox(height: 10),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final id in selected)
            ChoiceChip(
              label: Text(Content.exam(id).name),
              selected: id == a,
              showCheckmark: false,
              selectedColor: c.accSoft,
              labelStyle: TextStyle(fontWeight: FontWeight.w700, color: id == a ? c.accInk : c.sub),
              onSelected: (_) => setState(() {
                active = id;
                date = null;
              }),
            ),
        ]),
      ],
      const SizedBox(height: 18),
      SCard(
        onTap: () async {
          final now = DateTime.now();
          final d = await showDatePicker(
            context: context,
            initialDate: shown,
            firstDate: DateTime(now.year, now.month, now.day),
            lastDate: DateTime(now.year + 3, 12, 31),
            cancelText: tr('Vazgeç'),
            confirmText: tr('Seç'),
          );
          if (d != null) setState(() => date = d);
        },
        child: Row(children: [
          Icon(Icons.event_outlined, color: c.accInk),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(tr('Sınav tarihi'), style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
              Text(date == null ? tr('Tahmini: {0} (dokunup değiştir)', [fmtDate(shown)]) : fmtDate(shown), style: TextStyle(color: c.sub, fontSize: 13)),
            ]),
          ),
        ]),
      ),
      const SizedBox(height: 12),
      SCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(tr('Hedef başarı: %{0}', [target.round()]), style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
          Slider(value: target, min: 10, max: 100, divisions: 18, activeColor: c.btn, onChanged: (v) => setState(() => target = v)),
          Text(tr('Denemelerde netlerin bu orana ulaşsın.'), style: TextStyle(color: c.sub, fontSize: 13)),
        ]),
      ),
      const SizedBox(height: 12),
      SCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(tr('Günlük soru hedefi'), style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
          const SizedBox(height: 10),
          Wrap(spacing: 8, children: [
            for (final g in const [20, 40, 60, 100, 150])
              ChoiceChip(
                label: Text('$g'),
                selected: goal == g,
                showCheckmark: false,
                selectedColor: c.btn,
                labelStyle: TextStyle(fontWeight: FontWeight.w700, color: goal == g ? Colors.white : c.ink),
                onSelected: (_) => setState(() => goal = g),
              ),
          ]),
        ]),
      ),
      const SizedBox(height: 12),
      TextField(
        controller: name,
        textCapitalization: TextCapitalization.words,
        decoration: InputDecoration(
          labelText: tr('Takma ad (isteğe bağlı)'),
          helperText: tr('Düellolarda ve paylaşılan kartlarda görünür.'),
          filled: true,
          fillColor: c.card,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
    ]);
  }
}
