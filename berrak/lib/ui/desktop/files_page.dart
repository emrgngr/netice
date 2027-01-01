import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;

import '../../core/app_state.dart';
import '../../core/files.dart';
import '../../core/format.dart';
import '../../core/native.dart';
import '../../core/places.dart';
import '../../core/restore_box.dart';
import '../theme.dart';
import '../widgets.dart';
import 'shell.dart';

class FilesPage extends StatefulWidget {
  final AppState s;
  final ValueChanged<int> go;
  final int initialTab;
  const FilesPage(this.s, this.go, {super.key, this.initialTab = 0});
  @override
  State<FilesPage> createState() => _FilesPageState();
}

class _FilesPageState extends State<FilesPage> {
  late int tab = widget.initialTab;
  int shown = 60;
  final selected = <String>{};
  AppState get s => widget.s;

  void _toggle(String path) => setState(() => selected.contains(path) ? selected.remove(path) : selected.add(path));

  Future<void> _addFolder() async {
    // Yalnız bilgisayarda kullanılır; orada düz yol gerekir.
    // ignore: deprecated_member_use
    final d = await FilePicker.getDirectoryPath(dialogTitle: 'Taranacak klasörü seçin');
    if (d == null || !mounted) return;
    final no = Guard(s.places).refuseRoot(d);
    if (no != null) return toast(context, no);
    s.folders.add(d);
    if (!s.places.personal.containsValue(d) && !s.prefs.extraFolders.contains(d)) s.prefs.extraFolders.add(d);
    s.savePrefs();
  }

  Future<void> _scan() async {
    selected.clear();
    await s.scanFiles();
    if (mounted && s.files != null) setState(() => shown = 60);
  }

  /// Çöp belgelerde seçili tür; boşsa hepsi.
  String kind = '';
  List<FoundFile> _list(FileScan f) =>
      tab == 1 ? f.large : tab == 2 ? f.old : [for (final d in f.junkDocs) if (kind.isEmpty || d.kind == kind) d.file];

  int get _size {
    final f = s.files!;
    final list = tab == 0 ? f.duplicates.expand((d) => d.files) : _list(f);
    return list.where((x) => selected.contains(x.path)).fold(0, (a, b) => a + b.size);
  }

  Future<void> _move() async {
    final f = s.files!;
    final n = selected.length;
    final keep = s.prefs.keepDays;
    final ok = await confirm(context,
        title: '${count(n)} dosya kutuya taşınsın mı?',
        lines: [
          'Dosyalar silinmez, geri getirme kutusuna taşınır. İstediğiniz an eski yerine koyabilirsiniz.',
          keep > 0
              ? 'Kutudaki dosyalar $keep gün sonra kalıcı silinir. Diskte yer o zaman ya da kutuyu siz boşaltınca açılır.'
              : 'Diskte yer, kutuyu boşalttığınızda açılır.',
        ],
        ok: 'Kutuya taşı');
    if (!ok || !mounted) return;
    final MoveResult r = tab == 0
        ? s.moveCopies(selected)
        : s.moveFiles([for (final x in _list(f)) if (selected.contains(x.path)) x],
            tab == 1 ? 'Büyük dosyalar' : tab == 2 ? 'Eski indirilenler' : 'Çöp belgeler');
    setState(selected.clear);
    toast(context,
        '${count(r.moved)} dosya kutuya taşındı (${bytes(r.size)}).'
        '${r.failed.isEmpty ? '' : ' ${count(r.failed.length)} dosya açık ya da taramadan sonra değişmiş olduğu için yerinde bırakıldı.'}');
  }

  void _selectCopies() => setState(() {
        selected
          ..clear()
          ..addAll([for (final d in s.files!.duplicates) for (final x in d.files.skip(1)) x.path]);
      });

  @override
  Widget build(BuildContext context) {
    final c = C.of(context);
    final f = s.files;
    return PageBody(
      bar: f == null || s.filesBusy || selected.isEmpty
          ? null
          : ActionBar2(title: '${bytes(_size)} seçili', sub: '${count(selected.length)} dosya', actions: [
              OutlinedButton(onPressed: () => setState(selected.clear), child: const Text('Seçimi kaldır')),
              FilledButton.icon(onPressed: _move, icon: const Icon(Icons.inventory_2_rounded, size: 20),
                  label: const Text('Kutuya taşı')),
            ]),
      children: [
        const Heading('Dosyalarım', 'Yer kaplayan dosyaları bulur. Kararı siz verirsiniz, program kendiliğinden bir şey kaldırmaz.'),
        Panel(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Nerelere bakılsın?', style: ts(16, c.ink, FontWeight.w800)),
            const SizedBox(height: 12),
            Wrap(spacing: 9, runSpacing: 9, crossAxisAlignment: WrapCrossAlignment.center, children: [
              for (final e in s.places.personal.entries) _folder(e.key, e.value),
              for (final d in s.prefs.extraFolders)
                Tooltip(message: d, child: _folder(p.basename(d).isEmpty ? d : p.basename(d), d, extra: true)),
              OutlinedButton.icon(onPressed: s.filesBusy ? null : _addFolder,
                  icon: const Icon(Icons.add_rounded, size: 19), label: const Text('Klasör ekle')),
            ]),
            const SizedBox(height: 18),
            Wrap(spacing: 30, runSpacing: 16, crossAxisAlignment: WrapCrossAlignment.end, children: [
              _options('Büyük dosya sınırı', const {50: '50 MB', 100: '100 MB', 500: '500 MB', 1024: '1 GB'},
                  s.prefs.largeMb, (v) => s.prefs.largeMb = v),
              _options('Eski indirilen', const {30: '1 ay', 90: '3 ay', 180: '6 ay', 365: '1 yıl'},
                  s.prefs.oldDays, (v) => s.prefs.oldDays = v),
              if (!s.filesBusy)
                FilledButton.icon(
                    onPressed: s.folders.isEmpty ? null : _scan, icon: const Icon(Icons.search_rounded),
                    label: Text(f == null ? 'Dosyaları tara' : 'Yeniden tara')),
            ]),
            if (s.filesBusy) ...[
              const SizedBox(height: 20),
              const LinearProgressIndicator(),
              const SizedBox(height: 12),
              Row(children: [
                Expanded(child: Text(s.note, style: ts(14, c.sub, FontWeight.w600))),
                OutlinedButton(onPressed: s.cancelScan, child: const Text('Durdur')),
              ]),
            ],
          ]),
        ),
        if (f != null && !s.filesBusy) ..._results(c, f),
      ],
    );
  }

  Widget _folder(String name, String path, {bool extra = false}) => Choice(name, s.folders.contains(path),
      s.filesBusy ? null : () => setState(() => s.folders.contains(path) ? s.folders.remove(path) : s.folders.add(path)),
      onRemove: !extra || s.filesBusy
          ? null
          : () {
              s.folders.remove(path);
              s.prefs.extraFolders.remove(path);
              s.savePrefs();
            });

  Widget _options(String title, Map<int, String> m, int value, ValueChanged<int> set) =>
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: ts(13.5, C.of(context).sub, FontWeight.w700)),
        const SizedBox(height: 8),
        Wrap(spacing: 7, runSpacing: 7, children: [
          for (final e in m.entries)
            Choice(e.value, value == e.key, s.filesBusy ? null : () {
              set(e.key);
              s.savePrefs();
            }),
        ]),
      ]);

  List<Widget> _results(C c, FileScan f) {
    int sum(List<FoundFile> l) => l.fold(0, (a, b) => a + b.size);
    final tabs = [
      ('Aynı dosyalar', f.duplicates.length, f.duplicates.fold(0, (a, b) => a + b.waste)),
      ('Büyük dosyalar', f.large.length, sum(f.large)),
      ('Eski indirilenler', f.old.length, sum(f.old)),
      ('Çöp belgeler', f.junkDocs.length, sum([for (final d in f.junkDocs) d.file])),
      ('Boş klasörler', f.emptyDirs.length, 0),
    ];
    return [
      const SizedBox(height: 20),
      CardGrid(minWidth: 190, maxColumns: 5, children: [
        for (var i = 0; i < 5; i++)
          Panel(
            selected: tab == i, padding: const EdgeInsets.all(18),
            onTap: () => setState(() {
              tab = i;
              shown = 60;
              kind = '';
              selected.clear();
            }),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(tabs[i].$1, style: ts(14.5, tab == i ? c.em : c.sub, FontWeight.w700)),
              const SizedBox(height: 4),
              Text(i == 4 ? count(tabs[i].$2) : bytes(tabs[i].$3), style: ts(24, c.ink, FontWeight.w800, 1.2)),
              Text(i == 0 ? '${count(tabs[i].$2)} dosyanın fazla kopyası' : i == 4 ? 'klasör' : '${count(tabs[i].$2)} dosya',
                  style: ts(13, c.sub)),
            ]),
          ),
      ]),
      const SizedBox(height: 14),
      Text(
          '${count(f.scanned)} dosyaya bakıldı.'
          '${f.cloudSkipped > 0 ? ' Yalnız bulutta duran ${count(f.cloudSkipped)} dosya atlandı.' : ''}',
          style: ts(13, c.sub)),
      const SizedBox(height: 14),
      ...switch (tab) {
        0 => _copies(c, f),
        1 => _files(f.large, 'Bu boyutta dosya yok', 'Sınırı küçültüp yeniden tarayabilirsiniz.'),
        2 => _files(f.old, 'Eski indirilen yok', 'İndirilenler klasörünüz güncel görünüyor.'),
        3 => _junkDocs(c, f),
        _ => _emptyDirs(c, f),
      },
    ];
  }

  Widget _more(int total) => total <= shown
      ? const SizedBox()
      : Padding(
          padding: const EdgeInsets.only(top: 18),
          child: Center(
              child: OutlinedButton(
                  onPressed: () => setState(() => shown += 60),
                  child: Text('Daha fazla göster (${count(total - shown)} tane daha)'))));

  List<Widget> _copies(C c, FileScan f) {
    if (f.duplicates.isEmpty) {
      return const [EmptyNote('geri', Icons.check_circle_rounded, 'Fazla kopya yok', 'Bu klasörlerde birbirinin aynısı olan dosya bulunmadı.')];
    }
    return [
      Panel(
        color: c.emSoft, padding: const EdgeInsets.all(18),
        child: Row(children: [
          Expanded(
              child: Text('İçeriği bire bir aynı olan dosyalar. Her dosyadan en az bir kopya her zaman kalır.',
                  style: ts(14.5, c.ink, FontWeight.w600))),
          const SizedBox(width: 14),
          FilledButton(onPressed: _selectCopies, child: const Text('Fazla kopyaları seç')),
        ]),
      ),
      const SizedBox(height: 14),
      CardGrid(minWidth: 430, maxColumns: 2, children: [
        for (final d in f.duplicates.take(shown))
          Panel(
            padding: const EdgeInsets.fromLTRB(20, 18, 14, 12),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Expanded(child: Text(d.files.first.name, style: ts(15.5, c.ink, FontWeight.w800, 1.3))),
                const SizedBox(width: 8),
                Pill('${d.files.length} kopya, her biri ${bytes(d.size)}'),
              ]),
              const SizedBox(height: 8),
              for (final x in d.files) _copyRow(c, d, x),
            ]),
          ),
      ]),
      _more(f.duplicates.length),
    ];
  }

  Widget _copyRow(C c, DuplicateSet d, FoundFile x) {
    final on = selected.contains(x.path);
    // Seçili olmayan son kopya seçilemez.
    final last = !on && d.files.where((y) => !selected.contains(y.path)).length == 1;
    return Row(children: [
      last
          ? Padding(padding: const EdgeInsets.all(11), child: Icon(Icons.lock_rounded, size: 19, color: c.em, semanticLabel: 'Bu kopya kalır'))
          : Checkbox(value: on, onChanged: (_) => _toggle(x.path), semanticLabel: x.path),
      Expanded(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 5),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(x.name, style: ts(13.5, c.ink, FontWeight.w600, 1.3)),
            Text('${_short(x.folder)} · ${day(x.modified)}', style: ts(12.5, c.sub, FontWeight.w500, 1.3)),
          ]),
        ),
      ),
      if (last) Pill('Kalacak') else const SizedBox(),
      _open(x.path),
    ]);
  }

  Widget _open(String path) => IconButton(
      tooltip: 'Klasörde göster', onPressed: () => Native.reveal(path),
      icon: Icon(Icons.folder_open_rounded, size: 20, color: C.of(context).sub));

  String _short(String folder) =>
      p.isWithin(s.places.home, folder) ? p.relative(folder, from: s.places.home) : folder;

  List<Widget> _junkDocs(C c, FileScan f) {
    if (f.junkDocs.isEmpty) {
      return const [EmptyNote('cop', Icons.check_circle_rounded, 'Çöp belge yok', 'Kurulum artığı, yarım kalmış indirme ya da boş belge bulunmadı.')];
    }
    final kinds = [for (final k in JunkDoc.names.keys) if (f.junkDocs.any((d) => d.kind == k)) k];
    final list = _list(f);
    return [
      Panel(
        color: c.emSoft, padding: const EdgeInsets.all(18),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('İşi bitmiş görünen dosyalar. Saklamak istediğiniz bir kurulum dosyası varsa işaretlemeyin. Seçtikleriniz önce geri getirme kutusuna gider.',
              style: ts(14.5, c.ink, FontWeight.w600)),
          const SizedBox(height: 14),
          Wrap(spacing: 9, runSpacing: 9, crossAxisAlignment: WrapCrossAlignment.center, children: [
            for (final k in ['', ...kinds])
              Choice(k.isEmpty ? 'Hepsi' : '${JunkDoc.names[k]} (${count(f.junkDocs.where((d) => d.kind == k).length)})', kind == k,
                  () => setState(() {
                        kind = k;
                        selected.clear();
                      })),
            FilledButton(
                onPressed: () => setState(() => selected
                  ..clear()
                  ..addAll([for (final x in list) x.path])),
                child: const Text('Listedekileri seç')),
          ]),
        ]),
      ),
      const SizedBox(height: 14),
      ..._files(list, '', '', {for (final d in f.junkDocs) d.file.path: d.kind}),
    ];
  }

  List<Widget> _files(List<FoundFile> list, String none, String noneText, [Map<String, String> why = const {}]) {
    final c = C.of(context);
    if (list.isEmpty) return [EmptyNote('geri', Icons.check_circle_rounded, none, noneText)];
    return [
      CardGrid(minWidth: 380, maxColumns: 3, children: [
        for (final x in list.take(shown))
          Panel(
            padding: const EdgeInsets.fromLTRB(16, 16, 8, 16),
            selected: selected.contains(x.path), onTap: () => _toggle(x.path),
            child: Row(children: [
              IconDisc(fileIcon(x.name), size: 46),
              const SizedBox(width: 14),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
                  Text(x.name, style: ts(14.5, c.ink, FontWeight.w700, 1.3)),
                  const SizedBox(height: 3),
                  Text(_short(x.folder), style: ts(12.5, c.sub, FontWeight.w500, 1.3)),
                  const SizedBox(height: 3),
                  Text('${bytes(x.size)} · ${day(x.modified)}', style: ts(13, c.em, FontWeight.w800)),
                  if (why[x.path] case final k?) ...[
                    const SizedBox(height: 7),
                    Pill(JunkDoc.names[k]!, color: c.goldInk, bg: c.goldSoft),
                    const SizedBox(height: 4),
                    Text(JunkDoc.why[k]!, style: ts(12.5, c.sub, FontWeight.w500, 1.3)),
                  ],
                ]),
              ),
              Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                Checkbox(value: selected.contains(x.path), onChanged: (_) => _toggle(x.path), semanticLabel: x.name),
                _open(x.path),
              ]),
            ]),
          ),
      ]),
      _more(list.length),
    ];
  }

  List<Widget> _emptyDirs(C c, FileScan f) {
    if (f.emptyDirs.isEmpty) {
      return const [EmptyNote('geri', Icons.check_circle_rounded, 'Boş klasör yok', 'Bu klasörlerde içi boş klasör bulunmadı.')];
    }
    return [
      Panel(
        color: c.emSoft, padding: const EdgeInsets.all(18),
        child: Row(children: [
          Expanded(child: Text('İçinde hiç dosya olmayan klasörler. Yer kaplamazlar, yalnız kalabalık yaparlar.',
              style: ts(14.5, c.ink, FontWeight.w600))),
          const SizedBox(width: 14),
          FilledButton(
              onPressed: () async {
                final n = f.emptyDirs.length;
                if (!await confirm(context, title: '${count(n)} boş klasör silinsin mi?',
                    lines: ['Yalnız içi boş olanlar silinir. Bu arada içine dosya konmuş bir klasör varsa ona dokunulmaz.'],
                    ok: 'Sil')) {
                  return;
                }
                final k = s.removeEmpty();
                if (mounted) toast(context, '${count(k)} boş klasör silindi.');
              },
              child: const Text('Boş klasörleri sil')),
        ]),
      ),
      const SizedBox(height: 14),
      CardGrid(minWidth: 330, maxColumns: 3, children: [
        for (final d in f.emptyDirs.take(shown))
          Panel(
            padding: const EdgeInsets.all(16),
            child: Row(children: [
              const IconDisc(Icons.folder_off_rounded, size: 42),
              const SizedBox(width: 13),
              Expanded(child: Text(_short(d), style: ts(13.5, c.ink, FontWeight.w600))),
            ]),
          ),
      ]),
      _more(f.emptyDirs.length),
    ];
  }
}

IconData fileIcon(String name) => switch (p.extension(name).toLowerCase()) {
      '.mp4' || '.mkv' || '.avi' || '.mov' || '.wmv' || '.webm' => Icons.movie_rounded,
      '.jpg' || '.jpeg' || '.png' || '.heic' || '.webp' || '.gif' || '.psd' => Icons.image_rounded,
      '.mp3' || '.wav' || '.flac' || '.m4a' || '.ogg' => Icons.music_note_rounded,
      '.zip' || '.rar' || '.7z' || '.tar' || '.gz' => Icons.folder_zip_rounded,
      '.exe' || '.msi' || '.dmg' || '.apk' || '.iso' => Icons.install_desktop_rounded,
      '.pdf' => Icons.picture_as_pdf_rounded,
      '.xls' || '.xlsx' || '.csv' => Icons.table_chart_rounded,
      '.ppt' || '.pptx' => Icons.slideshow_rounded,
      _ => Icons.description_rounded,
    };
