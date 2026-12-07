import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart' show defaultTargetPlatform;
import 'package:material_ui/material_ui.dart';

import '../bank/bank_store.dart';

import '../core/legal.dart';
import '../main.dart';
import 'onboarding_screen.dart';
import 'doc_badges_screen.dart';
import 'day_night.dart';
import 'download_links.dart';
import 'font_settings.dart';
import 'rate_share.dart';
import 'help_screen.dart';
import 'music_screen.dart';
import 'scan_feedback.dart';
import 'logo.dart';
import 'service_cards.dart';
import 'theme.dart';
import 'widgets.dart';
import 'template_screen.dart';
import 'grade_scale_screen.dart';
import '../core/report.dart';
import '../l10n/l10n.dart';
import '../core/ads.dart';
import 'ad_slot.dart';
import 'ad_admin_screen.dart';
import 'social_links.dart';
import 'sheet.dart';

/// Ayarlar: okul bilgileri, yedekleme, gizlilik metinleri, rehber, geri bildirim.
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  /// Gizli yönetici hareketi: logoya 4 saniye içinde 5 dokunuş.
  final _taps = <DateTime>[];

  void _secretTap() {
    final now = DateTime.now();
    _taps
      ..removeWhere((t) => now.difference(t) > const Duration(seconds: 4))
      ..add(now);
    if (_taps.length >= 5) {
      _taps.clear();
      openAdminGate(context);
    }
  }

  String _stamp(DateTime d) =>
      '${d.year}${d.month.toString().padLeft(2, '0')}${d.day.toString().padLeft(2, '0')}';

  Future<void> _export() async {
    final store = StoreScope.of(context);
    final path = await FilePicker.saveFile(
      dialogTitle: tr('Yedeği kaydet'),
      fileName: 'netice_yedek_${_stamp(DateTime.now())}.json',
      bytes: Uint8List.fromList(utf8.encode(store.exportBackup())),
    );
    if (!mounted) return;
    if (path != null || Platform.isAndroid || Platform.isIOS) {
      toast(context, tr('Yedek kaydedildi. Dosyayı diğer cihaza taşıyıp "Yedekten geri yükle" ile açabilirsiniz.'));
    }
  }

  Future<bool> _confirmRestore(String what) async =>
      await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(tr('Yedekten geri yüklensin mi?')),
          content: Text(tr('{0}\n\nBu cihazdaki mevcut veriler yedektekilerle değiştirilecek. Mevcut hâlin bir kopyası önce otomatik yedeklere eklenir.', [what])),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(tr('Vazgeç'))),
            FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(tr('Geri yükle'))),
          ],
        ),
      ) ??
      false;

  Future<void> _restoreText(String text, String what) async {
    if (!await _confirmRestore(what) || !mounted) return;
    final store = StoreScope.of(context);
    try {
      final r = await store.restoreBackup(text);
      if (!mounted) return;
      toast(context, tr('Geri yüklendi: {0} öğrenci, {1} sınav, {2} kâğıt.', [r.students, r.exams, r.sheets]));
      setState(() {});
    } on FormatException catch (e) {
      if (mounted) toast(context, tr(e.message));
    }
  }

  Future<void> _import() async {
    final files = await FilePicker.pickFiles(
      dialogTitle: tr('Netice yedeği seçin'),
      type: FileType.custom,
      allowedExtensions: ['json'],
    );
    if (files.isEmpty || !mounted) return;
    final f = files.first;
    final bytes = await f.readAsBytes();
    if (!mounted) return;
    await _restoreText(utf8.decode(bytes, allowMalformed: true), tr('Dosya: {0}', [f.name]));
  }

  Future<void> _feedback() async {
    final c = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(tr('Geri bildirim')),
        content: SizedBox(
          width: 420,
          child: TextField(
            controller: c,
            autofocus: true,
            minLines: 5,
            maxLines: 10,
            decoration: InputDecoration(
              hintText: tr('Ne iyi çalıştı, ne zorladı, ne eksik? Okunamayan bir kâğıt olduysa ne olduğunu yazın.'),
            ),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(tr('Vazgeç'))),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(tr('Dosya olarak kaydet'))),
        ],
      ),
    );
    if (ok != true || c.text.trim().isEmpty || !mounted) return;
    final store = StoreScope.of(context);
    final text = tr('Netice geri bildirim\nSürüm: {0} · {1}\nTarih: {2} {3}\nKayıtlar: {4} öğrenci, {5} sınav, {6} kâğıt\n\n{7}\n', [appVersion, Platform.operatingSystem, dmy(DateTime.now()), hm(DateTime.now()), store.students.length, store.exams.length, store.sheets.length, c.text.trim()]);
    await FilePicker.saveFile(
      dialogTitle: tr('Geri bildirimi kaydet'),
      fileName: 'netice_geri_bildirim_${_stamp(DateTime.now())}.txt',
      bytes: Uint8List.fromList(utf8.encode(text)),
    );
    if (mounted) toast(context, tr('Geri bildirim dosyası hazır. E-posta ya da WhatsApp ile iletebilirsiniz.'));
  }

  void _openText(String title, String text) => Navigator.of(context).push(MaterialPageRoute(
        builder: (_) => Scaffold(
          appBar: AppBar(title: Text(title)),
          body: SelectionArea(
            child: ListView(padding: EdgeInsets.fromLTRB(20, 8, 20, 40 + MediaQuery.paddingOf(context).bottom), children: [
              for (final para in text.split('\n\n'))
                Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: para.contains('\n')
                      ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(para.split('\n').first, style: const TextStyle(fontWeight: FontWeight.w800)),
                          const SizedBox(height: 4),
                          Text(para.split('\n').skip(1).join('\n'), style: const TextStyle(height: 1.45)),
                        ])
                      : Text(para, style: const TextStyle(height: 1.45)),
                ),
            ]),
          ),
        ),
      ));

  Future<void> _wipe() async {
    final store = StoreScope.of(context);
    var alsoBackups = false;
    var alsoBank = false;
    final typed = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, set) => AlertDialog(
          icon: const Icon(Icons.delete_forever_rounded, color: NColors.coral),
          title: Text(tr('Tüm veriler silinsin mi?')),
          content: SingleChildScrollView(
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(tr('Bu cihazdaki bütün öğrenciler, sınavlar, okutulan kâğıtlar ve okul bilgileri silinir. İsterseniz önce "Yedeği dosyaya kaydet" ile yedek alın.')),
              const SizedBox(height: 8),
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                value: alsoBackups,
                onChanged: (v) => set(() => alsoBackups = v ?? false),
                title: Text(tr('Otomatik yedekleri de sil')),
                subtitle: Text(alsoBackups
                    ? tr('Geri dönüş olmaz.')
                    : tr('Silmeden önceki hâl otomatik yedeklerde kalır; vazgeçerseniz geri yükleyebilirsiniz.')),
              ),
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                value: alsoBank,
                onChanged: (v) => set(() => alsoBank = v ?? false),
                title: Text(tr('Soru bankasını ve notları da sil')),
                subtitle: Text(tr('Kütüphanedeki sorular, notlar ve kitapçıklar. Geri dönüş olmaz.')),
              ),
              const SizedBox(height: 4),
              TextField(
                controller: typed,
                onChanged: (_) => set(() {}),
                decoration: InputDecoration(labelText: tr('Onaylamak için SİL yazın')),
              ),
            ]),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(tr('Vazgeç'))),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: NColors.coral),
              onPressed: typed.text.trim().toUpperCase() == tr('SİL') || typed.text.trim().toLowerCase() == 'sil'
                  ? () => Navigator.pop(ctx, true)
                  : null,
              child: Text(tr('Sil')),
            ),
          ],
        ),
      ),
    );
    typed.dispose();
    if (ok != true || !mounted) return;
    await store.wipeAll(backups: alsoBackups);
    if (alsoBank) await BankStore.instance.wipe();
    if (!mounted) return;
    toast(context, alsoBackups ? tr('Tüm veriler ve otomatik yedekler silindi.') : tr('Tüm veriler silindi. Önceki hâl otomatik yedeklerde duruyor.'));
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final t = Theme.of(context);
    final muted = t.colorScheme.onSurface.withValues(alpha: 0.6);
    final backups = store.autoBackups();

    Widget tile(IconData icon, Color color, String title, String sub, VoidCallback onTap) => ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          leading: IconBadge(icon, color: color),
          title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
          subtitle: Text(sub),
          trailing: const Icon(Icons.chevron_right),
          onTap: onTap,
        );

    return Scaffold(
      appBar: AppBar(title: Text(tr('Ayarlar'))),
      body: Watermark(
        child: SectionedList(padding: EdgeInsets.fromLTRB(16, 8, 16, 40 + MediaQuery.paddingOf(context).bottom), children: [
          SectionTitle(tr('Dil')),
          Card(
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              leading: const IconBadge(Icons.translate_rounded, color: NColors.emerald),
              title: Text(tr('Uygulama dili'), style: const TextStyle(fontWeight: FontWeight.w700)),
              subtitle: Text(store.language == null
                  ? tr('Cihazın dili: {0}', [AppLanguage.byCode(L10n.code).name])
                  : AppLanguage.byCode(L10n.code).name),
              trailing: Text(AppLanguage.byCode(L10n.code).flag, style: const TextStyle(fontSize: 22)),
              onTap: () => pickLanguage(context),
            ),
          ),
          SectionTitle(tr('Not sistemi')),
          Card(
            clipBehavior: Clip.antiAlias,
            child: tile(
              Icons.military_tech_rounded,
              NColors.emerald,
              tr('Not sistemi'),
              store.gradeScale?.name ?? tr('Uygulama dilinin sistemi: {0}', [Level.languageDefault.map((l) => l.name).join(' · ')]),
              () async {
                await GradeScaleScreen.open(context);
                if (mounted) setState(() {});
              },
            ),
          ),
          SectionTitle(tr('Görünüm')),
          Card(
            clipBehavior: Clip.antiAlias,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  const IconBadge(Icons.contrast_rounded, color: NColors.emerald),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(tr('Gece ve gündüz modu'), style: const TextStyle(fontWeight: FontWeight.w700)),
                      Text(
                          switch (store.themeMode) {
                            'system' => tr('Sistem: telefonun veya bilgisayarın koyu tema ayarına uyar'),
                            'light' => tr('Her zaman gündüz görünümü'),
                            'dark' => tr('Her zaman gece görünümü'),
                            _ => tr('Otomatik: {0}–{1} arası gündüz, diğer saatlerde gece',
                                [DayNight.hour(store.dayStartHour), DayNight.hour(store.nightStartHour)]),
                          },
                          style: TextStyle(fontSize: 13, color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6))),
                    ]),
                  ),
                ]),
                const SizedBox(height: 14),
                _ThemeModeGrid(
                  selected: store.themeMode,
                  onChanged: store.setThemeMode,
                  options: [
                    ('auto', Icons.schedule_rounded, tr('Otomatik')),
                    ('system', Icons.brightness_auto_rounded, tr('Sistem')),
                    ('light', Icons.light_mode_rounded, tr('Gündüz')),
                    ('dark', Icons.dark_mode_rounded, tr('Gece')),
                  ],
                ),
                // Otomatik: gündüzün ve gecenin başladığı saat seçilebilir.
                if (store.themeMode == 'auto') ...[
                  const SizedBox(height: 12),
                  Wrap(spacing: 16, runSpacing: 8, crossAxisAlignment: WrapCrossAlignment.center, children: [
                    _HourPick(
                      icon: Icons.light_mode_rounded,
                      label: tr('Gündüz başlar'),
                      value: store.dayStartHour,
                      onChanged: (h) => store.setDayNightHours(dayStart: h),
                    ),
                    _HourPick(
                      icon: Icons.dark_mode_rounded,
                      label: tr('Gece başlar'),
                      value: store.nightStartHour,
                      onChanged: (h) => store.setDayNightHours(nightStart: h),
                    ),
                  ]),
                ],
              ]),
            ),
          ),
          const SizedBox(height: 10),
          const FontSettingsCard(),
          SectionTitle(tr('Ses')),
          const MusicEntryCard(),
          const SizedBox(height: 10),
          Card(
            clipBehavior: Clip.antiAlias,
            child: SwitchListTile(
              secondary: const IconBadge(Icons.music_note_rounded, color: NColors.emerald),
              value: store.splashSound,
              onChanged: store.setSplashSound,
              title: Text(tr('Açılış melodisi'), style: const TextStyle(fontWeight: FontWeight.w700)),
              subtitle: Text(tr('Uygulama açılırken kısa bir melodi çalar')),
            ),
          ),
          const SizedBox(height: 10),
          Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SwitchListTile(
                  secondary: const IconBadge(Icons.notifications_active_outlined, color: NColors.emerald),
                  value: store.scanSound,
                  onChanged: (v) {
                    store.setScanSound(v);
                    if (v) ScanFeedback.play(store.scanMelody);
                  },
                  title: Text(tr('Okuma sesi'), style: const TextStyle(fontWeight: FontWeight.w700)),
                  subtitle: Text(tr('Her kâğıt okununca kısa bir melodi çalar')),
                ),
                if (store.scanSound)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          tr('Melodi seçin (dinlemek için dokunun)'),
                          style: TextStyle(fontSize: 12.5, color: Theme.of(context).colorScheme.onSurfaceVariant),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            for (final m in scanMelodies) ...[
                              if (m != scanMelodies.first) const SizedBox(width: 8),
                              Expanded(
                                child: _MelodyOption(
                                  key: Key('melodi_$m'),
                                  label: scanMelodyName(m),
                                  selected: store.scanMelody == m,
                                  onTap: () {
                                    store.setScanMelody(m);
                                    ScanFeedback.play(m);
                                  },
                                ),
                              ),
                            ],
                          ],
                        ),
                      ],
                    ),
                  ),
                // Kırmızı X (okunamayan kâğıt / tespit edilemeyen öğrenci) uyarı sesi.
                const Divider(height: 1),
                SwitchListTile(
                  key: const Key('uyari_sesi'),
                  secondary: const IconBadge(Icons.cancel_outlined, color: NColors.coral),
                  value: store.errorSound,
                  onChanged: (v) {
                    store.setErrorSound(v);
                    if (v) ScanFeedback.playError(store.errorMelody);
                  },
                  title: Text(tr('Okunamayan kâğıt uyarı sesi'), style: const TextStyle(fontWeight: FontWeight.w700)),
                  subtitle: Text(tr('Kırmızı X çıkınca (form okunamadı ya da öğrenci tespit edilemedi) kısa bir uyarı sesi çalar')),
                ),
                if (store.errorSound)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          tr('Uyarı sesi seçin (dinlemek için dokunun)'),
                          style: TextStyle(fontSize: 12.5, color: Theme.of(context).colorScheme.onSurfaceVariant),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            for (final m in errorMelodies) ...[
                              if (m != errorMelodies.first) const SizedBox(width: 8),
                              Expanded(
                                child: _MelodyOption(
                                  key: Key('uyari_$m'),
                                  label: errorMelodyName(m),
                                  selected: store.errorMelody == m,
                                  onTap: () {
                                    store.setErrorMelody(m);
                                    ScanFeedback.playError(m);
                                  },
                                ),
                              ),
                            ],
                          ],
                        ),
                      ],
                    ),
                  ),
                if (defaultTargetPlatform == TargetPlatform.android || defaultTargetPlatform == TargetPlatform.iOS) ...[
                  const Divider(height: 1),
                  SwitchListTile(
                    secondary: const IconBadge(Icons.vibration_rounded, color: NColors.emerald),
                    value: store.scanVibrate,
                    onChanged: (v) {
                      store.setScanVibrate(v);
                      if (v) ScanFeedback.vibrateSample();
                    },
                    title: Text(tr('Okuma titreşimi'), style: const TextStyle(fontWeight: FontWeight.w700)),
                    subtitle: Text(tr('Her kâğıt okununca telefon hafifçe titrer')),
                  ),
                ],
              ],
            ),
          ),
          SectionTitle(tr('Okuma')),
          Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ListTile(
                  leading: const IconBadge(Icons.dynamic_feed_rounded),
                  title: Text(tr('Birden çok sınıfa verilen sınavda Okut tuşu'), style: const TextStyle(fontWeight: FontWeight.w700)),
                  subtitle: Text(tr('Tüm sınıfların kâğıtları karışık okutulunca her kâğıt öğrenci numarasından doğru sınıfa yerleşir.')),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final (v, label) in [
                        ('ask', tr('Her seferinde sor')),
                        ('all', tr('Tüm sınıflar toplu')),
                        ('single', tr('Yalnız açık sınıf')),
                      ])
                        ChoiceChip(
                          key: Key('okut_$v'),
                          label: Text(label),
                          selected: store.bulkScanMode == v,
                          onSelected: (_) => store.setBulkScanMode(v),
                        ),
                    ],
                  ),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  secondary: const IconBadge(Icons.qr_code_2_rounded, color: Color(0xFF6C7FD8)),
                  value: store.bulkTrustCode,
                  onChanged: store.setBulkTrustCode,
                  title: Text(tr('Formlar her sınıf için ayrı yazdırıldı'), style: const TextStyle(fontWeight: FontWeight.w700)),
                  subtitle: Text(tr('Açıksa formun köşesindeki sınav kodu sınıfı belirler (aynı numara birden çok sınıfta olsa da). Tek formu fotokopiyle çoğalttıysanız kapalı bırakın.')),
                ),
              ],
            ),
          ),
          SectionTitle(tr('Belgeler')),
          const DocBadgesEntryCard(),
          // Netice Pro, hesap ve okul bilgileri Profil sekmesinde.
          SectionTitle(tr('Formlar')),
          Card(
            clipBehavior: Clip.antiAlias,
            child: tile(
              Icons.grid_on_rounded,
              NColors.emerald,
              tr('Başka firma formları'),
              store.templates.isEmpty ? tr('Yayınevi formları için şablon oluşturun') : tr('{0} şablon', [store.templates.length]),
              () async {
                await Navigator.of(context).push(MaterialPageRoute(builder: (_) => const TemplatesScreen()));
                if (mounted) setState(() {});
              },
            ),
          ),
          if (store.hasDemo) ...[
            SectionTitle(tr('Örnek veriler')),
            Card(
              clipBehavior: Clip.antiAlias,
              child: tile(Icons.cleaning_services_outlined, NColors.coral, tr('Örnek verileri sil'),
                  tr('Deneme için eklenen 9-A, 9-B sınıfları ve örnek sınavlar'), () async {
                final ok = await showDialog<bool>(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: Text(tr('Örnek veriler silinsin mi?')),
                    content: Text(tr('Örnek öğrenciler, örnek sınavlar ve kâğıtları silinir. Sizin eklediğiniz sınıf ve sınavlara dokunulmaz.')),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(tr('Vazgeç'))),
                      FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(tr('Sil'))),
                    ],
                  ),
                );
                if (ok != true || !context.mounted) return;
                store.clearDemo();
                toast(context, tr('Örnek veriler silindi.'));
                setState(() {});
              }),
            ),
          ],
          SectionTitle(tr('Yedekleme')),
          Card(
            clipBehavior: Clip.antiAlias,
            child: Column(children: [
              tile(Icons.save_alt_rounded, NColors.emerald, tr('Yedeği dosyaya kaydet'),
                  tr('Telefondan bilgisayara taşımak veya güvende tutmak için'), _export),
              const Divider(height: 1),
              tile(Icons.settings_backup_restore_rounded, NColors.ink, tr('Yedekten geri yükle'),
                  tr('Başka cihazdan getirdiğiniz yedek dosyasını açın'), _import),
            ]),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 12, 4, 6),
            child: Text(
              tr('Netice her gün ilk kayıtta otomatik bir yedek alır ve son 14 yedeği saklar. Otomatik yedekler bu cihazdadır; uygulamayı silmeden önce dosyaya yedek alın.'),
              style: TextStyle(color: muted, fontSize: 13),
            ),
          ),
          if (backups.isNotEmpty)
            Card(
              clipBehavior: Clip.antiAlias,
              child: Column(children: [
                for (final f in backups.take(5))
                  ListTile(
                    dense: true,
                    leading: const Icon(Icons.history_rounded),
                    title: Text(_backupLabel(f)),
                    trailing: TextButton(
                      onPressed: () async =>
                          _restoreText(await f.readAsString(), tr('Otomatik yedek: {0}', [_backupLabel(f)])),
                      child: Text(tr('Geri yükle')),
                    ),
                  ),
              ]),
            ),
          SectionTitle(tr('Verileri sil')),
          Card(
            clipBehavior: Clip.antiAlias,
            child: tile(Icons.delete_forever_rounded, NColors.coral, tr('Tüm verileri sil'),
                tr('Öğrenciler, sınavlar, kâğıtlar ve okul bilgileri bu cihazdan silinir'), _wipe),
          ),
          SectionTitle(tr('Netice\'yi yayın')),
          Card(
            clipBehavior: Clip.antiAlias,
            child: Column(children: [
              tile(Icons.share_rounded, NColors.emerald, tr('Uygulamayı paylaş'), tr('Meslektaşlarınıza WhatsApp veya e-postayla önerin'),
                  () => shareApp(context)),
              const Divider(height: 1),
              tile(Icons.qr_code_2_rounded, NColors.deepEmerald, tr('Netice\'yi indirin'), tr('Mağaza bağlantıları ve karekod'),
                  () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const DownloadScreen()))),
              const Divider(height: 1),
              tile(Icons.star_rounded, NColors.amber, tr('Yıldız ver'),
                  StoreScope.of(context).rating == 0 ? tr('Görüşünüz bizim için değerli') : tr('Verdiğiniz puan: {0} yıldız', [StoreScope.of(context).rating]),
                  () => showRateDialog(context, onFeedback: _feedback)),
            ]),
          ),
          const AdSlot.card(AdPage.settings, padding: EdgeInsets.only(top: 12)),
          SectionTitle(tr('Yardım ve gizlilik')),
          Card(
            clipBehavior: Clip.antiAlias,
            child: Column(children: [
              tile(Icons.menu_book_outlined, NColors.emerald, tr('Kullanma kılavuzu'), tr('Adım adım anlatım'),
                  () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const HelpScreen()))),
              const Divider(height: 1),
              tile(Icons.quiz_outlined, NColors.emerald, tr('Sık sorulan sorular'), tr('Aranabilir cevaplar'),
                  () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const HelpScreen(initialTab: 1)))),
              const Divider(height: 1),
              tile(Icons.play_circle_outline, NColors.ink, tr('Tanıtımı yeniden izle'), tr('Netice\'yi 4 adımda tanıyın'),
                  () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const OnboardingScreen()))),
              const Divider(height: 1),
              tile(Icons.lock_outline_rounded, NColors.ink, tr('Gizlilik politikası'),
                  tr('Veriler yalnızca bu cihazda'), () => _openText(tr('Gizlilik politikası'), privacyPolicy)),
              const Divider(height: 1),
              tile(Icons.gavel_rounded, NColors.ink, tr('KVKK aydınlatma metni'), tr('6698 sayılı Kanun kapsamında'),
                  () => _openText(tr('KVKK aydınlatma metni'), kvkkNotice)),
              const Divider(height: 1),
              tile(Icons.chat_bubble_outline_rounded, NColors.amber, tr('Geri bildirim'),
                  tr('Görüşlerinizi dosya olarak kaydedip iletin'), _feedback),
            ]),
          ),
          const SizedBox(height: 20),
          // Sosyal medya hesapları (adres girilmemişse hiçbir şey çıkmaz).
          const Padding(padding: EdgeInsets.only(bottom: 20), child: Center(child: SocialLinks())),
          // Yönetici girişi: logoya 4 saniye içinde 5 kez dokunmak (görünür bir iz bırakmaz), ardından PIN.
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: _secretTap,
            child: Center(
            child: Column(children: [
              // Gece modunda zıt renk: açık zemin üzerinde koyu logo.
              if (t.brightness == Brightness.dark)
                Container(
                  padding: const EdgeInsets.all(7),
                  decoration: BoxDecoration(color: const Color(0xFFF4F6FB), borderRadius: BorderRadius.circular(10)),
                  child: const NeticeMark(size: 30, ink: NColors.ink, showEmpty: false),
                )
              else
                const AppLogo(size: 40),
              const SizedBox(height: 6),
              Text(tr('Netice {0}', [appVersion]), style: const TextStyle(fontWeight: FontWeight.w700)),
              Text(tr('Kâğıttan sonuca, saniyeler içinde.'), style: TextStyle(color: muted, fontSize: 12)),
            ]),
          )),
        ]),
      ),
    );
  }

  String _backupLabel(File f) {
    final m = RegExp(r'(\d{4})(\d{2})(\d{2})_(\d{2})(\d{2})').firstMatch(f.uri.pathSegments.last);
    if (m == null) return f.uri.pathSegments.last;
    return '${m[3]}.${m[2]}.${m[1]} ${m[4]}:${m[5]}';
  }
}


/// Dil seçici. "Cihazın dili" seçilirse telefonun dili kullanılır.
Future<void> pickLanguage(BuildContext context) async {
  final store = StoreScope.of(context);
  final picked = await showSheet<String>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (ctx) => SafeArea(
      child: ListView(shrinkWrap: true, children: [
        ListTile(
          leading: const Icon(Icons.phone_android_rounded),
          title: Text(tr('Cihazın dili')),
          trailing: store.language == null ? const Icon(Icons.check_rounded, color: NColors.emerald) : null,
          onTap: () => Navigator.pop(ctx, ''),
        ),
        for (final l in AppLanguage.all)
          ListTile(
            leading: Text(l.flag, style: const TextStyle(fontSize: 22)),
            title: Text(l.name),
            trailing: store.language == l.code ? const Icon(Icons.check_rounded, color: NColors.emerald) : null,
            onTap: () => Navigator.pop(ctx, l.code),
          ),
      ]),
    ),
  );
  if (picked == null) return;
  store.setLanguage(picked.isEmpty ? null : picked);
}

/// Okuma melodisi seçeneği: dokununca seçilir ve çalınır.
class _MelodyOption extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const _MelodyOption({super.key, required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final fg = selected ? (dark ? Colors.white : NColors.emerald) : scheme.onSurface;
    return Material(
      color: selected ? NColors.emerald.withValues(alpha: dark ? 0.28 : 0.12) : Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: selected ? NColors.emerald : scheme.outlineVariant, width: selected ? 1.6 : 1),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(selected ? Icons.check_circle_rounded : Icons.play_circle_outline_rounded, size: 22, color: selected ? (dark ? const Color(0xFF6EE7B7) : NColors.emerald) : scheme.onSurfaceVariant),
              const SizedBox(height: 4),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5, color: fg),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


/// Otomatik görünümde saat seçici (00:00–23:00).
/// Gece/gündüz seçimi: büyük, okunur kutucuklar. Telefonda 2×2, geniş
/// ekranda 4 yan yana; simge üstte, yazı altta (16 punto, kalın).
/// Seçili kutu dolu yeşil + beyaz yazı (yeşil üstünde lacivert yok).
class _ThemeModeGrid extends StatelessWidget {
  final String selected;
  final ValueChanged<String> onChanged;
  final List<(String, IconData, String)> options;
  const _ThemeModeGrid({required this.selected, required this.onChanged, required this.options});

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final scheme = Theme.of(context).colorScheme;
    return LayoutBuilder(builder: (context, box) {
      final cols = box.maxWidth >= 520 ? 4 : 2;
      return Column(mainAxisSize: MainAxisSize.min, children: [
        for (var i = 0; i < options.length; i += cols) ...[
          if (i > 0) const SizedBox(height: 10),
          IntrinsicHeight(
            child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              for (var j = i; j < i + cols; j++) ...[
                if (j > i) const SizedBox(width: 10),
                Expanded(child: j < options.length ? _tile(options[j], dark, scheme) : const SizedBox()),
              ],
            ]),
          ),
        ],
      ]);
    });
  }

  Widget _tile((String, IconData, String) o, bool dark, ColorScheme scheme) {
    final (value, icon, label) = o;
    final on = value == selected;
    final fg = on ? NColors.onGreen : scheme.onSurface;
    final style = TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: fg, height: 1.2);
    return Semantics(
      selected: on,
      button: true,
      child: Material(
        color: on ? NColors.buttonBg(dark) : scheme.surfaceContainerHighest.withValues(alpha: dark ? 0.35 : 0.55),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: on ? NColors.buttonBg(dark) : scheme.outlineVariant, width: 1.4),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => onChanged(value),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 76),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
              child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                Icon(icon, size: 26, color: on ? fg : NColors.readable(NColors.emerald, dark: dark)),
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
}

class _HourPick extends StatelessWidget {
  final IconData icon;
  final String label;
  final int value;
  final ValueChanged<int> onChanged;
  const _HourPick({required this.icon, required this.label, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Row(mainAxisSize: MainAxisSize.min, children: [
      Icon(icon, size: 18, color: NColors.on(context, NColors.emerald)),
      const SizedBox(width: 6),
      Flexible(child: Text(label, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w600))),
      const SizedBox(width: 8),
      DropdownButton<int>(
        value: value,
        underline: const SizedBox(),
        borderRadius: BorderRadius.circular(12),
        items: [for (var h = 0; h < 24; h++) DropdownMenuItem(value: h, child: Text(DayNight.hour(h)))],
        onChanged: (h) => h == null ? null : onChanged(h),
      ),
    ]);
  }
}
