import 'package:material_ui/material_ui.dart';
import '../ads/ad_slot.dart';
import '../ads/ad_admin_screen.dart';
import '../ads/ads.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/badges.dart';
import '../core/content.dart';
import 'exam_picker.dart';
import 'scope.dart';
import 'social_links.dart';
import 'theme.dart';
import 'widgets.dart';

/// Profil: istatistik, rozetler ve ayarlar. Hesap yok; veriler cihazda.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<void> _editName(BuildContext context) async {
    final p = ProgressScope.read(context);
    final ctrl = TextEditingController(text: p.nickname);
    final v = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Takma ad'),
        content: TextField(controller: ctrl, autofocus: true, maxLength: 24, textCapitalization: TextCapitalization.words),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Vazgeç')),
          FilledButton(onPressed: () => Navigator.pop(ctx, ctrl.text), child: const Text('Kaydet')),
        ],
      ),
    );
    if (v != null) p.setNickname(v);
  }

  Future<void> _goal(BuildContext context) async {
    final p = ProgressScope.read(context);
    final v = await showDialog<int>(
      context: context,
      builder: (ctx) => SimpleDialog(
        title: const Text('Günlük soru hedefi'),
        children: [
          for (final g in const [10, 20, 40, 60, 100, 150, 200])
            SimpleDialogOption(
              onPressed: () => Navigator.pop(ctx, g),
              child: Text('$g soru${g == p.dailyGoal ? '  ✓' : ''}', style: const TextStyle(fontSize: 16)),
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
    final earned = Badges.all.where((b) => p.badges.containsKey(b.id)).length;
    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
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
                Text(p.nickname.isEmpty ? 'Takma ad ekle' : p.nickname, style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800, color: c.ink)),
                const SizedBox(height: 2),
                Text('Hesap gerekmez · verilerin cihazında', style: TextStyle(color: c.sub, fontSize: 13)),
              ]),
            ),
            IconButton(onPressed: () => _editName(context), icon: Icon(Icons.edit_outlined, color: c.sub)),
          ]),
        ),
        const SizedBox(height: 12),
        Row(children: [
          Expanded(child: _Stat('🔥', '${p.liveStreak}', 'seri')),
          const SizedBox(width: 8),
          Expanded(child: _Stat('🏅', '${p.bestStreak}', 'en uzun')),
          const SizedBox(width: 8),
          Expanded(child: _Stat('✏️', '${p.totalAnswered}', 'soru')),
          const SizedBox(width: 8),
          Expanded(child: _Stat('🎧', (p.totalFocus / 60).toStringAsFixed(1).replaceAll('.', ','), 'saat')),
        ]),
        SectionTitle('Rozetler', action: '$earned / ${Badges.all.length}'),
        LayoutBuilder(builder: (context, box) {
          final cols = box.maxWidth > 600 ? 6 : 4;
          final w = (box.maxWidth - (cols - 1) * 8) / cols;
          return Wrap(spacing: 8, runSpacing: 8, children: [
            for (final b in Badges.all)
              SizedBox(width: w, child: _BadgeTile(id: b.id, earned: p.badges.containsKey(b.id))),
          ]);
        }),
        const AdSlot.card(AdPage.profile, padding: EdgeInsets.only(top: 14)),
        const SectionTitle('Ayarlar'),
        _Setting(icon: Icons.school_outlined, title: 'Sınavlarım', value: p.exams.map((e) => Content.exam(e).name).join(', '), onTap: () => ExamPicker.open(context)),
        _Setting(
          icon: Icons.event_outlined,
          title: 'Sınav tarihi',
          value: '${fmtDate(p.examDate(p.activeExam))}${p.examDateEstimated(p.activeExam) ? ' (tahmini)' : ''}',
          onTap: () => ExamPicker.pickDate(context, p.activeExam),
        ),
        _Setting(
          icon: Icons.flag_outlined,
          title: 'Hedef başarı',
          value: p.targets[p.activeExam] == null ? 'Belirlenmedi' : '%${p.targets[p.activeExam]}',
          onTap: () => ExamPicker.pickTarget(context, p.activeExam),
        ),
        _Setting(icon: Icons.track_changes_outlined, title: 'Günlük soru hedefi', value: '${p.dailyGoal} soru', onTap: () => _goal(context)),
        SCard(
          padding: const EdgeInsets.all(14),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Icon(Icons.dark_mode_outlined, color: c.accInk),
              const SizedBox(width: 12),
              Text('Görünüm', style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)),
            ]),
            const SizedBox(height: 10),
            SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'system', label: Text('Sistem')),
                ButtonSegment(value: 'light', label: Text('Gündüz')),
                ButtonSegment(value: 'dark', label: Text('Gece')),
              ],
              selected: {p.themeMode},
              showSelectedIcon: false,
              style: ButtonStyle(
                backgroundColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? c.btn : c.card),
                foregroundColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? Colors.white : c.ink),
              ),
              onSelectionChanged: (s) => p.setTheme(s.first),
            ),
            const SizedBox(height: 14),
            Text('Yazı boyutu', style: TextStyle(fontWeight: FontWeight.w700, color: c.ink)),
            Slider(value: p.textScale, min: .85, max: 1.4, divisions: 11, activeColor: c.btn, label: '%${(p.textScale * 100).round()}', onChanged: p.setTextScale),
          ]),
        ),
        const SectionTitle('Netice Sınav'),
        _Setting(
          icon: Icons.mail_outline_rounded,
          title: 'Bize yaz',
          value: 'info@neticeoptik.com',
          onTap: () => launchUrl(Uri.parse('mailto:info@neticeoptik.com?subject=Netice%20S%C4%B1nav')),
        ),
        _Setting(
          icon: Icons.language_rounded,
          title: 'Web sitesi',
          value: 'www.neticeoptik.com/sinav',
          onTap: () => launchUrl(Uri.parse('https://www.neticeoptik.com/sinav'), mode: LaunchMode.externalApplication),
        ),
        const SizedBox(height: 18),
        const SocialLinks(),
        const SizedBox(height: 18),
        // Gizli yönetici hareketi: logoya 4 sn içinde 5 dokunuş → Reklam yönetimi (PIN ile).
        const Center(child: SecretAdminTap(child: BrandLockup(height: 34))),
        const SizedBox(height: 8),
        Text('Sürüm 1.0.0 · Netice ailesinden', textAlign: TextAlign.center, style: TextStyle(color: c.mute, fontSize: 12.5)),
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
