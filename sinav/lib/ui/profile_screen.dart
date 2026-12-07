import 'package:material_ui/material_ui.dart';
import '../ads/ad_slot.dart';
import '../ads/ad_admin_screen.dart';
import '../ads/ads.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/badges.dart';
import '../core/content.dart';
import 'day_night.dart';
import 'exam_picker.dart';
import 'guide_screens.dart';
import 'pro_screen.dart';
import '../core/pro.dart';
import '../core/updates.dart' show appVersion;
import 'report.dart';
import 'scope.dart';
import 'share_card.dart';
import 'tools_screen.dart';
import 'social_links.dart';
import 'theme.dart';
import 'widgets.dart';
import '../l10n/l10n.dart';

/// Profil: istatistik, rozetler ve ayarlar. Hesap yok; veriler cihazda.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<void> _editName(BuildContext context) async {
    final p = ProgressScope.read(context);
    final ctrl = TextEditingController(text: p.nickname);
    final v = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(tr('Takma ad')),
        content: TextField(controller: ctrl, autofocus: true, maxLength: 24, textCapitalization: TextCapitalization.words),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(tr('Vazgeç'))),
          FilledButton(onPressed: () => Navigator.pop(ctx, ctrl.text), child: Text(tr('Kaydet'))),
        ],
      ),
    );
    if (v != null) p.setNickname(v);
  }

  /// Arayüz dili. Ders içerikleri (özet, hap, soru) Türkiye'deki sınavlara ait olduğu için Türkçe kalır.
  static Future<void> pickLanguage(BuildContext context) async {
    final p = ProgressScope.read(context);
    final v = await showDialog<String>(
      context: context,
      builder: (ctx) => SimpleDialog(
        title: Text(tr('Dil')),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
            child: Text(tr('Ders içerikleri Türkçedir; menüler ve düğmeler seçtiğin dilde görünür.'),
                style: TextStyle(color: ctx.c.sub, fontSize: 13, height: 1.35)),
          ),
          SimpleDialogOption(
            onPressed: () => Navigator.pop(ctx, ''),
            child: Text('📱  ${tr('Cihazın dili')}${p.language.isEmpty ? '  ✓' : ''}', style: const TextStyle(fontSize: 16)),
          ),
          for (final l in AppLanguage.all)
            SimpleDialogOption(
              onPressed: () => Navigator.pop(ctx, l.code),
              child: Text('${l.flag}  ${l.name}${p.language == l.code ? '  ✓' : ''}', style: const TextStyle(fontSize: 16)),
            ),
        ],
      ),
    );
    if (v == null) return;
    await L10n.use(v);
    p.setLanguage(v);
  }

  Future<void> _goal(BuildContext context) async {
    final p = ProgressScope.read(context);
    final v = await showDialog<int>(
      context: context,
      builder: (ctx) => SimpleDialog(
        title: Text(tr('Günlük soru hedefi')),
        children: [
          for (final g in const [10, 20, 40, 60, 100, 150, 200])
            SimpleDialogOption(
              onPressed: () => Navigator.pop(ctx, g),
              child: Text(tr('{0} soru{1}', [g, g == p.dailyGoal ? '  ✓' : '']), style: const TextStyle(fontSize: 16)),
            ),
        ],
      ),
    );
    if (v != null) p.setDailyGoal(v);
  }

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final c = context.c;
    return Scaffold(
      appBar: AppBar(title: Text(tr('Profil'))),
      body: PageBody(children: [
        SCard(
          child: Row(children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: c.accSoft,
              child: Text(p.nickname.isEmpty ? '🙂' : p.nickname.characters.first.toUpperCase(),
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: c.accInk)),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(p.nickname.isEmpty ? tr('Takma ad ekle') : p.nickname, style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800, color: c.ink)),
                const SizedBox(height: 2),
                Text(tr('Hesap gerekmez · verilerin cihazında'), style: TextStyle(color: c.sub, fontSize: 13)),
              ]),
            ),
            IconButton(onPressed: () => _editName(context), icon: Icon(Icons.edit_outlined, color: c.sub)),
          ]),
        ),
        const SizedBox(height: 12),
        Row(children: [
          Expanded(child: _Stat('🔥', '${p.liveStreak}', tr('seri'))),
          const SizedBox(width: 8),
          Expanded(child: _Stat('🏅', '${p.bestStreak}', tr('en uzun'))),
          const SizedBox(width: 8),
          Expanded(child: _Stat('✏️', '${p.totalAnswered}', tr('soru'))),
          const SizedBox(width: 8),
          Expanded(child: _Stat('🎧', (p.totalFocus / 60).toStringAsFixed(1).replaceAll('.', ','), tr('saat'))),
        ]),
        const SizedBox(height: 12),
        const _BadgesMenu(),
        const AdSlot.card(AdPage.profile, padding: EdgeInsets.only(top: 14)),
        SectionTitle(tr('Ayarlar')),
        _Setting(icon: Icons.school_outlined, title: tr('Sınavlarım'), value: p.exams.map((e) => Content.exam(e).name).join(', '), onTap: () => ExamPicker.open(context)),
        _Setting(
          icon: Icons.event_outlined,
          title: tr('Sınav tarihi'),
          value: '${fmtDate(p.examDate(p.activeExam))}${p.examDateEstimated(p.activeExam) ? ' (${tr('tahmini')})' : ''}',
          onTap: () => ExamPicker.pickDate(context, p.activeExam),
        ),
        _Setting(
          icon: Icons.flag_outlined,
          title: tr('Hedef başarı'),
          value: p.targets[p.activeExam] == null ? tr('Belirlenmedi') : '%${p.targets[p.activeExam]}',
          onTap: () => ExamPicker.pickTarget(context, p.activeExam),
        ),
        _Setting(
          icon: Icons.translate_rounded,
          title: tr('Dil'),
          value: '${AppLanguage.byCode(L10n.code).flag}  ${AppLanguage.byCode(L10n.code).name}',
          onTap: () => pickLanguage(context),
        ),
        _Setting(icon: Icons.track_changes_outlined, title: tr('Günlük soru hedefi'), value: tr('{0} soru', [p.dailyGoal]), onTap: () => _goal(context)),
        _Setting(
          icon: Icons.text_fields_rounded,
          title: tr('Okuma ve ses'),
          value: ReadingSettingsScreen.fonts.firstWhere((f) => f.$1 == p.font, orElse: () => ReadingSettingsScreen.fonts.first).$2,
          onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ReadingSettingsScreen())),
        ),
        _Setting(
          icon: Icons.family_restroom_outlined,
          title: tr('Haftalık özet'),
          value: tr('Veline ya da öğretmenine gönder'),
          onTap: () => ShareCardScreen.open(context, ShareKind.weekly),
        ),
        _Setting(
          icon: Icons.apps_rounded,
          title: tr('Araçlar'),
          value: tr('Puan hesaplama, takvim, kelime oyunları ve daha fazlası'),
          onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ToolsScreen())),
        ),
        SCard(
          padding: const EdgeInsets.all(14),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Icon(Icons.dark_mode_outlined, color: c.accInk),
              const SizedBox(width: 12),
              Text(tr('Görünüm'), style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
            ]),
            const SizedBox(height: 10),
            _ThemeModeGrid(selected: p.themeMode, onChanged: p.setTheme),
            const SizedBox(height: 8),
            Text(
              switch (p.themeMode) {
                'system' => tr('Sistem: telefonun veya bilgisayarın koyu tema ayarına uyar'),
                'light' => tr('Her zaman gündüz görünümü'),
                'dark' => tr('Her zaman gece görünümü'),
                _ => tr('Otomatik: {0}–{1} arası gündüz, diğer saatlerde gece',
                    [DayNight.hour(p.dayStartHour), DayNight.hour(p.nightStartHour)]),
              },
              style: TextStyle(fontSize: 12.5, color: c.sub),
            ),
            if (p.themeMode == 'auto')
              Wrap(spacing: 16, crossAxisAlignment: WrapCrossAlignment.center, children: [
                for (final (night, label, value) in [
                  (false, tr('Gündüz başlar'), p.dayStartHour),
                  (true, tr('Gece başlar'), p.nightStartHour),
                ])
                  Row(mainAxisSize: MainAxisSize.min, children: [
                    Icon(night ? Icons.dark_mode_rounded : Icons.light_mode_rounded, size: 18, color: c.accInk),
                    const SizedBox(width: 6),
                    Flexible(child: Text(label, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(fontWeight: FontWeight.w600, color: c.ink))),
                    const SizedBox(width: 8),
                    DropdownButton<int>(
                      value: value,
                      underline: const SizedBox(),
                      borderRadius: BorderRadius.circular(12),
                      items: [for (var h = 0; h < 24; h++) DropdownMenuItem(value: h, child: Text(DayNight.hour(h)))],
                      onChanged: (h) {
                        if (h == null) return;
                        night ? p.setDayNightHours(nightStart: h) : p.setDayNightHours(dayStart: h);
                      },
                    ),
                  ]),
              ]),
            const SizedBox(height: 14),
            Text(tr('Yazı boyutu'), style: TextStyle(fontWeight: FontWeight.w700, color: c.ink)),
            Slider(value: p.textScale, min: .85, max: 1.4, divisions: 11, activeColor: c.btn, label: '%${(p.textScale * 100).round()}', onChanged: p.setTextScale),
          ]),
        ),
        SectionTitle(tr('Netice Sınav')),
        ListenableBuilder(
          listenable: SinavPro.instance,
          builder: (context, _) => _Setting(
            icon: Icons.workspace_premium_rounded,
            title: tr('Netice Sınav Pro'),
            value: SinavPro.instance.plan?.title ?? tr('Reklamsız kullanım, daha çok yapay zekâ'),
            onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ProScreen())),
          ),
        ),
        _Setting(
          icon: Icons.fact_check_outlined,
          title: tr('Sorularımız nasıl hazırlanır'),
          value: tr('Özgün sorular, dayanaklar ve denetimler'),
          onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const QuestionMethodScreen())),
        ),
        _Setting(
          icon: Icons.history_edu_rounded,
          title: tr('Resmî çıkmış sorular'),
          value: tr('ÖSYM ve MEB sitelerinde açılır'),
          onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const OfficialPapersScreen())),
        ),
        _Setting(
          icon: Icons.flag_outlined,
          title: tr('Bildirdiklerim'),
          value: p.reports.isEmpty ? tr('Henüz bildirim yok') : tr('{0} bildirim', [p.reports.length]),
          onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const MyReportsScreen())),
        ),
        _Setting(
          icon: Icons.mail_outline_rounded,
          title: tr('Bize yaz'),
          value: 'info@neticeoptik.com',
          onTap: () => launchUrl(Uri.parse('mailto:info@neticeoptik.com?subject=Netice%20S%C4%B1nav')),
        ),
        _Setting(
          icon: Icons.language_rounded,
          title: tr('Web sitesi'),
          value: 'www.neticeoptik.com/sinav',
          onTap: () => launchUrl(Uri.parse('https://www.neticeoptik.com/sinav'), mode: LaunchMode.externalApplication),
        ),
        const SizedBox(height: 18),
        const SocialLinks(),
        const SizedBox(height: 18),
        // Gizli yönetici hareketi: logoya 4 sn içinde 5 dokunuş → Reklam yönetimi (PIN ile).
        const Center(child: SecretAdminTap(child: BrandLockup(height: 34))),
        const SizedBox(height: 8),
        Text(tr('Sürüm {0} · Netice ailesinden', [appVersion]), textAlign: TextAlign.center, style: TextStyle(color: c.mute, fontSize: 12.5)),
      ]),
    );
  }
}

class _Stat extends StatelessWidget {
  final String emoji, value, label;
  const _Stat(this.emoji, this.value, this.label);

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return SCard(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
      child: Column(children: [
        Text(emoji, style: const TextStyle(fontSize: 20)),
        const SizedBox(height: 4),
        FittedBox(child: Text(value, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: c.ink))),
        Text(label, style: TextStyle(fontSize: 12, color: c.sub, fontWeight: FontWeight.w600)),
      ]),
    );
  }
}

/// Rozetler: açılır kapanır menü. Kapalıyken başlıkta kazanılan sayısı,
/// ilerleme çubuğu ve son kazanılan rozetler görünür; açılınca rozetler
/// gruplara (Seri, Soru, Öğrenme...) ayrılır, her grup da ayrıca açılıp kapanır.
class _BadgesMenu extends StatefulWidget {
  const _BadgesMenu();

  @override
  State<_BadgesMenu> createState() => _BadgesMenuState();
}

class _BadgesMenuState extends State<_BadgesMenu> {
  // Uygulama açık kaldıkça hatırlanır (profilden çıkıp girince aynı kalır).
  static bool _open = false;
  static final Set<String> _openGroups = {};

  @override
  Widget build(BuildContext context) {
    final p = ProgressScope.of(context);
    final c = context.c;
    final all = Badges.all;
    final earned = all.where((b) => p.badges.containsKey(b.id)).toList()
      ..sort((a, b) => (p.badges[b.id] ?? '').compareTo(p.badges[a.id] ?? ''));
    final groups = <String, List<BadgeDef>>{};
    for (final b in all) {
      groups.putIfAbsent(b.group, () => []).add(b);
    }
    final ratio = all.isEmpty ? 0.0 : earned.length / all.length;
    return SCard(
      padding: EdgeInsets.zero,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () => setState(() => _open = !_open),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 13, 10, 13),
            child: Row(children: [
              Container(
                width: 42,
                height: 42,
                alignment: Alignment.center,
                decoration: BoxDecoration(color: c.accSoft, borderRadius: BorderRadius.circular(13)),
                child: const Text('🏅', style: TextStyle(fontSize: 22)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    Text(tr('Rozetler'), style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: c.ink)),
                    const SizedBox(width: 8),
                    Text('${earned.length} / ${all.length}', style: TextStyle(fontWeight: FontWeight.w700, color: c.accInk)),
                  ]),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(value: ratio, minHeight: 5, color: c.btn, backgroundColor: c.line),
                  ),
                ]),
              ),
              if (!_open && earned.isNotEmpty) ...[
                const SizedBox(width: 10),
                Text(earned.take(3).map((b) => b.emoji).join(' '), style: const TextStyle(fontSize: 17)),
              ],
              const SizedBox(width: 4),
              AnimatedRotation(
                turns: _open ? 0.5 : 0,
                duration: const Duration(milliseconds: 220),
                child: Icon(Icons.expand_more_rounded, color: c.mute),
              ),
            ]),
          ),
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 260),
          curve: Curves.easeOutCubic,
          alignment: Alignment.topCenter,
          child: !_open
              ? const SizedBox(width: double.infinity)
              : Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  Divider(height: 1, color: c.line),
                  for (final e in groups.entries) _group(context, e.key, e.value, p.badges),
                  const SizedBox(height: 6),
                ]),
        ),
      ]),
    );
  }

  Widget _group(BuildContext context, String name, List<BadgeDef> list, Map<String, String> got) {
    final c = context.c;
    final n = list.where((b) => got.containsKey(b.id)).length;
    final open = _openGroups.contains(name);
    // Grubun simgesi: kazanılan son rozetin, yoksa ilk rozetin simgesi.
    final icon = list.lastWhere((b) => got.containsKey(b.id), orElse: () => list.first).emoji;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      InkWell(
        onTap: () => setState(() => open ? _openGroups.remove(name) : _openGroups.add(name)),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 11, 12, 11),
          child: Row(children: [
            Opacity(opacity: n > 0 ? 1 : .4, child: Text(icon, style: const TextStyle(fontSize: 20))),
            const SizedBox(width: 12),
            Expanded(child: Text(name, style: TextStyle(fontWeight: FontWeight.w700, color: c.ink))),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: n == list.length ? c.accSoft : c.bg,
                borderRadius: BorderRadius.circular(99),
              ),
              child: Text('$n / ${list.length}',
                  style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: n > 0 ? c.accInk : c.sub)),
            ),
            const SizedBox(width: 4),
            AnimatedRotation(
              turns: open ? 0.25 : 0,
              duration: const Duration(milliseconds: 200),
              child: Icon(Icons.chevron_right_rounded, color: c.mute),
            ),
          ]),
        ),
      ),
      AnimatedSize(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        alignment: Alignment.topCenter,
        child: !open
            ? const SizedBox(width: double.infinity)
            : Padding(
                padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                child: LayoutBuilder(builder: (context, box) {
                  final cols = box.maxWidth > 600 ? 6 : 4;
                  final w = (box.maxWidth - (cols - 1) * 8) / cols;
                  return Wrap(spacing: 8, runSpacing: 8, children: [
                    for (final b in list) SizedBox(width: w, child: _BadgeTile(id: b.id, earned: got.containsKey(b.id))),
                  ]);
                }),
              ),
      ),
    ]);
  }
}

class _BadgeTile extends StatelessWidget {
  final String id;
  final bool earned;
  const _BadgeTile({required this.id, required this.earned});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final b = Badges.byId(id)!;
    return Tooltip(
      message: b.detail,
      triggerMode: TooltipTriggerMode.tap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
        decoration: BoxDecoration(
          color: earned ? c.accSoft : c.card,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: earned ? c.acc.withValues(alpha: .5) : c.line),
        ),
        child: Column(children: [
          Opacity(opacity: earned ? 1 : .28, child: Text(b.emoji, style: const TextStyle(fontSize: 24))),
          const SizedBox(height: 4),
          Text(b.title,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: earned ? c.ink : c.mute, height: 1.2)),
        ]),
      ),
    );
  }
}

class _Setting extends StatelessWidget {
  final IconData icon;
  final String title, value;
  final VoidCallback onTap;
  const _Setting({required this.icon, required this.title, required this.value, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: SCard(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        onTap: onTap,
        child: Row(children: [
          Icon(icon, color: c.accInk),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
              Text(value, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: c.sub, fontSize: 13)),
            ]),
          ),
          Icon(Icons.chevron_right_rounded, color: c.mute),
        ]),
      ),
    );
  }
}

/// Gece/gündüz seçimi: büyük, okunur kutucuklar. Telefonda 2×2, geniş
/// ekranda 4 yan yana; simge üstte, yazı altta (16 punto, kalın).
/// Seçili kutu dolu yeşil + beyaz yazı.
class _ThemeModeGrid extends StatelessWidget {
  final String selected;
  final ValueChanged<String> onChanged;
  const _ThemeModeGrid({required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final options = [
      ('auto', Icons.schedule_rounded, tr('Otomatik')),
      ('system', Icons.brightness_auto_rounded, tr('Sistem')),
      ('light', Icons.light_mode_rounded, tr('Gündüz')),
      ('dark', Icons.dark_mode_rounded, tr('Gece')),
    ];
    Widget tile((String, IconData, String) o) {
      final (value, icon, label) = o;
      final on = value == selected;
      final fg = on ? Colors.white : c.ink;
      final style = TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: fg, height: 1.2);
      return Semantics(
        selected: on,
        button: true,
        child: Material(
          color: on ? c.btn : c.bg2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: on ? c.btn : c.line, width: 1.4),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () => onChanged(value),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 76),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Icon(icon, size: 26, color: on ? fg : c.accInk),
                  const SizedBox(height: 6),
                  // Tek kelime bölünmez: sığmazsa yalnız o kelime biraz küçülür.
                  label.contains(' ')
                      ? Text(label, maxLines: 2, textAlign: TextAlign.center, overflow: TextOverflow.ellipsis, style: style)
                      : FittedBox(fit: BoxFit.scaleDown, child: Text(label, maxLines: 1, softWrap: false, style: style)),
                ]),
              ),
            ),
          ),
        ),
      );
    }

    return LayoutBuilder(builder: (context, box) {
      final cols = box.maxWidth >= 520 ? 4 : 2;
      return Column(mainAxisSize: MainAxisSize.min, children: [
        for (var i = 0; i < options.length; i += cols) ...[
          if (i > 0) const SizedBox(height: 10),
          IntrinsicHeight(
            child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              for (var j = i; j < i + cols; j++) ...[
                if (j > i) const SizedBox(width: 10),
                Expanded(child: j < options.length ? tile(options[j]) : const SizedBox()),
              ],
            ]),
          ),
        ],
      ]);
    });
  }
}
