import 'package:material_ui/material_ui.dart';

import '../../core/app_info.dart';
import '../../core/app_state.dart';
import '../theme.dart';
import '../widgets.dart';
import 'shell.dart';

class SettingsPage extends StatefulWidget {
  final AppState s;
  const SettingsPage(this.s, {super.key});
  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  AppState get s => widget.s;
  late final org = TextEditingController(text: s.prefs.org);
  late final device = TextEditingController(text: s.prefs.device);
  late final person = TextEditingController(text: s.prefs.person);

  @override
  void dispose() {
    org.dispose();
    device.dispose();
    person.dispose();
    super.dispose();
  }

  void _store() {
    s.prefs
      ..org = org.text.trim()
      ..device = device.text.trim()
      ..person = person.text.trim();
    s.savePrefs();
  }

  @override
  Widget build(BuildContext context) {
    final c = C.of(context);
    Widget title(IconData i, String t) => Padding(
        padding: const EdgeInsets.only(bottom: 14),
        child: Row(children: [
          IconDisc(i, size: 42),
          const SizedBox(width: 13),
          Expanded(child: Text(t, style: ts(17, c.ink, FontWeight.w800))),
        ]));
    Widget field(String l, String hint, TextEditingController t) => Padding(
        padding: const EdgeInsets.only(top: 6, bottom: 14),
        child: TextField(controller: t, onChanged: (_) => _store(), style: ts(15, c.ink, FontWeight.w600),
            decoration: InputDecoration(labelText: l, helperText: hint, helperStyle: ts(12, c.sub))));
    return PageBody(children: [
      const Heading('Ayarlar', 'Değişiklikler hemen kaydedilir.'),
      CardGrid(minWidth: 400, maxColumns: 2, children: [
        Panel(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            title(Icons.contrast_rounded, 'Görünüm'),
            Wrap(spacing: 8, runSpacing: 8, children: [
              for (final e in const {'auto': 'Bilgisayarla aynı', 'gunduz': 'Gündüz', 'gece': 'Gece'}.entries)
                Choice(e.value, s.prefs.theme == e.key, () {
                  s.prefs.theme = e.key;
                  s.savePrefs();
                }),
            ]),
            const SizedBox(height: 18),
            Text('Açılış animasyonu', style: ts(14, c.sub, FontWeight.w700)),
            const SizedBox(height: 8),
            Wrap(spacing: 8, runSpacing: 8, children: [
              for (final e in const {true: 'Göster', false: 'Gösterme'}.entries)
                Choice(e.value, s.prefs.splash == e.key, () {
                  s.prefs.splash = e.key;
                  s.savePrefs();
                }),
            ]),
            if (s.prefs.splash) ...[
              const SizedBox(height: 18),
              Text('Açılış melodisi', style: ts(14, c.sub, FontWeight.w700)),
              const SizedBox(height: 8),
              Wrap(spacing: 8, runSpacing: 8, children: [
                for (final e in const {true: 'Çal', false: 'Çalma'}.entries)
                  Choice(e.value, s.prefs.melody == e.key, () {
                    s.prefs.melody = e.key;
                    s.savePrefs();
                  }),
              ]),
            ],
          ]),
        ),
        Panel(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            title(Icons.settings_backup_restore_rounded, 'Geri getirme kutusunda bekleme süresi'),
            Wrap(spacing: 8, runSpacing: 8, children: [
              for (final e in const {7: '7 gün', 30: '30 gün', 90: '90 gün', 0: 'Kendiliğinden silme'}.entries)
                Choice(e.value, s.prefs.keepDays == e.key, () {
                  s.prefs.keepDays = e.key;
                  s.savePrefs();
                }),
            ]),
            const SizedBox(height: 12),
            Text('Süresi dolan dosyalar program açıldığında kalıcı silinir.', style: ts(13, c.sub)),
          ]),
        ),
        Panel(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            title(Icons.event_repeat_rounded, 'Zamanlanmış bakım'),
            Wrap(spacing: 8, runSpacing: 8, children: [
              for (final e in const {'hafta': 'Her pazartesi', 'ay': 'Her ayın biri', '': 'Kapalı'}.entries)
                Choice(e.value, s.prefs.schedule == e.key, () async {
                  final ok = await s.setSchedule(e.key);
                  if (!context.mounted) return;
                  toast(context, !ok
                      ? 'Zamanlama kurulamadı. Kurumunuzun güvenlik ayarı engellemiş olabilir.'
                      : e.key.isEmpty ? 'Zamanlanmış bakım kapatıldı.' : 'Zamanlanmış bakım kuruldu.');
                }),
            ]),
            const SizedBox(height: 12),
            Text('Günü gelince saat 12.00\'de program açılır, bilgisayara bakar ve bulduklarını gösterir. Bilgisayar kapalıysa sonraki açılışta bakar. Kendiliğinden hiçbir şey silinmez.',
                style: ts(13, c.sub)),
          ]),
        ),
        Panel(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            title(Icons.account_balance_rounded, 'Rapor bilgileri'),
            field('Kurum adı', 'Raporun başında yazar, boş bırakılabilir', org),
            field('Bilgisayarın adı ya da yeri', 'Örnek: Bilgisayar laboratuvarı, 12 numara', device),
            field('İşlemi yapan', 'Raporun altındaki imza alanında yazar', person),
          ]),
        ),
        Panel(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            title(Icons.verified_user_rounded, 'Neye dokunmaz?'),
            for (final t in const [
              'Windows ve program dosyaları',
              'Kayıt defteri (yalnız siz bir başlangıç programını açıp kapatınca tek işaret yazılır)',
              'Şifreler ve tarayıcı geçmişi',
              'Açık oturumlar (yalnız siz bir sitenin çerezini seçip silerseniz kapanır)',
              'Yalnız bulutta duran dosyalar',
              'Taramadan sonra değişmiş dosyalar',
              'Bir dosyanın son kalan kopyası',
            ])
              Padding(
                padding: const EdgeInsets.only(bottom: 9),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Icon(Icons.check_circle_rounded, size: 19, color: c.em),
                  const SizedBox(width: 10),
                  Expanded(child: Text(t, style: ts(14.5, c.ink, FontWeight.w600))),
                ]),
              ),
            const SizedBox(height: 8),
            Text(privacyNote, style: ts(13, c.sub)),
            const SizedBox(height: 10),
            Text('$appName $appVersion · $appSite', style: ts(12.5, c.sub)),
          ]),
        ),
      ]),
    ]);
  }
}
