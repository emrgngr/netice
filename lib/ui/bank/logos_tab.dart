// Kütüphane > Logolar: okul, kurs, akademi logolarını yükleme; kitapçık
// kapağında ve optik formda kullanılacak logoyu seçme.

import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../../bank/bank_models.dart';
import '../../core/image_shrink.dart';
import '../../l10n/l10n.dart';
import '../../main.dart';
import '../service_cards.dart' show ChunkedList;
import '../theme.dart';
import '../widgets.dart';
import 'bank_widgets.dart';

/// PNG / JPG logo seçtirir; büyük görselleri 800 px'e küçültür (PNG
/// saydamlığı korunur). İptal ya da hata durumunda null.
Future<(Uint8List, String)?> pickLogoFile(BuildContext context) async {
  try {
    final files = await FilePicker.pickFiles(
      dialogTitle: tr('Kurum logosu seçin'),
      type: FileType.custom,
      allowedExtensions: ['png', 'jpg', 'jpeg', 'webp'],
    );
    if (files.isEmpty) return null;
    final f = files.first;
    var bytes = await f.readAsBytes();
    // Telefonun çözücüsüyle küçültülerek açılır (büyük fotoğraflar tam
    // boyut açılınca "Out of Memory" veriyordu).
    final im = await decodeScaled(bytes, 800);
    if (im == null) {
      if (context.mounted) toast(context, tr('Görsel açılamadı.'));
      return null;
    }
    final atLimit = (im.width >= im.height ? im.width : im.height) >= 800;
    final scaled = await () async {
      try {
        final d = await im.toByteData(format: ui.ImageByteFormat.png);
        return d?.buffer.asUint8List();
      } finally {
        im.dispose();
      }
    }();
    final isPng = bytes.length > 4 && bytes[0] == 0x89 && bytes[1] == 0x50;
    final isJpg = bytes.length > 2 && bytes[0] == 0xFF && bytes[1] == 0xD8;
    // Büyük ya da PNG/JPG dışı (WEBP…) görseller küçültülmüş PNG olarak saklanır.
    if (scaled != null && (atLimit || bytes.length > 600 * 1024 || (!isPng && !isJpg))) bytes = scaled;
    var name = f.name;
    if (name.contains('.')) name = name.substring(0, name.lastIndexOf('.'));
    return (bytes, name.replaceAll(RegExp(r'[_-]+'), ' ').trim());
  } catch (e) {
    if (context.mounted) toast(context, tr('Açılamadı: {0}', [errorText(e)]));
    return null;
  }
}

/// Dosyadan logo seçip kütüphaneye ekler.
Future<BankLogo?> addLogoFromFile(BuildContext context) async {
  final school = StoreScope.of(context).reportSchool.name.trim();
  final r = await pickLogoFile(context);
  if (r == null) return null;
  return bank.addLogo(r.$1, r.$2.isNotEmpty ? r.$2 : (school.isNotEmpty ? school : tr('Logo')));
}

/// Kütüphanedeki logolar ızgarası.
class LogosTab extends StatelessWidget {
  const LogosTab({super.key});

  Future<void> _rename(BuildContext context, BankLogo l) async {
    final c = TextEditingController(text: l.name);
    final v = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(tr('Logonun adı')),
        content: TextField(controller: c, autofocus: true, decoration: InputDecoration(hintText: tr('Örn. Atatürk Anadolu Lisesi'))),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(tr('Vazgeç'))),
          FilledButton(onPressed: () => Navigator.pop(ctx, c.text), child: Text(tr('Kaydet'))),
        ],
      ),
    );
    if (v != null && v.trim().isNotEmpty) bank.renameLogo(l.id, v);
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final list = bank.logos;
    if (list.isEmpty) {
      return ListView(children: [
        BankEmpty(
          icon: Icons.shield_outlined,
          title: tr('Kurum logonuzu ekleyin'),
          text: tr('Okulunuzun, kursunuzun ya da akademinizin logosunu (PNG, JPG) bir kez yükleyin; kitapçık kapağına ve isterseniz optik forma basılır.'),
          actions: [
            FilledButton.icon(
              onPressed: () => addLogoFromFile(context),
              icon: const Icon(Icons.upload_rounded),
              label: Text(tr('Logo yükle')),
            ),
          ],
        ),
      ]);
    }
    final def = bank.defaultLogo?.id;
    return ChunkedList(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 96),
      itemCount: list.length,
      minItemWidth: 360,
      itemBuilder: (context, i) {
        final l = list[i];
        final bytes = bank.imageBytes(l.imageId);
        final isDef = l.id == def;
        return Card(
          margin: const EdgeInsets.only(bottom: 10),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(children: [
              Container(
                width: 72,
                height: 72,
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: t.dividerColor),
                ),
                child: bytes == null ? const Icon(Icons.broken_image_outlined) : Image.memory(bytes, fit: BoxFit.contain),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(l.name.isEmpty ? tr('Logo') : l.name, style: t.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
                  const SizedBox(height: 6),
                  if (isDef)
                    Pill(tr('Varsayılan logo'), icon: Icons.star_rounded)
                  else
                    TextButton.icon(
                      style: TextButton.styleFrom(padding: EdgeInsets.zero, visualDensity: VisualDensity.compact),
                      onPressed: () => bank.setDefaultLogo(l.id),
                      icon: const Icon(Icons.star_outline_rounded, size: 18),
                      label: Text(tr('Varsayılan yap')),
                    ),
                ]),
              ),
              PopupMenuButton<String>(
                onSelected: (v) {
                  if (v == 'rename') _rename(context, l);
                  if (v == 'delete') {
                    bank.removeLogo(l.id);
                    toast(context, tr('Logo silindi. Daha önce basılmış kitapçıklar etkilenmez.'));
                  }
                },
                itemBuilder: (_) => [
                  PopupMenuItem(value: 'rename', child: Text(tr('Adını değiştir'))),
                  PopupMenuItem(value: 'delete', child: Text(tr('Sil'), style: const TextStyle(color: NColors.coral))),
                ],
              ),
            ]),
          ),
        );
      },
    );
  }
}

/// Kitapçık oluşturucuda logo seçimi: "Logo yok", kütüphanedeki logolar ve
/// yeni logo yükleme. [selectedImageId] seçili logonun görsel kimliği.
class LogoPicker extends StatelessWidget {
  final String? selectedImageId;
  final ValueChanged<String?> onChanged;
  const LogoPicker({super.key, required this.selectedImageId, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    Widget tile({required bool selected, required VoidCallback onTap, required Widget child, required String label}) => SizedBox(
          width: 92,
          child: Column(children: [
            Material(
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: BorderSide(color: selected ? t.colorScheme.primary : t.dividerColor, width: selected ? 2.5 : 1),
              ),
              clipBehavior: Clip.antiAlias,
              child: InkWell(onTap: onTap, child: SizedBox(width: 72, height: 72, child: Padding(padding: const EdgeInsets.all(8), child: child))),
            ),
            const SizedBox(height: 4),
            Text(label, maxLines: 1, overflow: TextOverflow.ellipsis, textAlign: TextAlign.center, style: t.textTheme.bodySmall),
          ]),
        );
    // Kütüphanede olmayan (eski) bir logo seçiliyse o da gösterilir.
    final known = {for (final l in bank.logos) l.imageId};
    final orphan = selectedImageId != null && !known.contains(selectedImageId) ? bank.imageBytes(selectedImageId) : null;
    return SizedBox(
      height: 104,
      child: ListView(scrollDirection: Axis.horizontal, children: [
        tile(
          selected: selectedImageId == null,
          onTap: () => onChanged(null),
          child: Icon(Icons.hide_image_outlined, color: t.colorScheme.onSurfaceVariant),
          label: tr('Logo yok'),
        ),
        if (orphan != null)
          tile(selected: true, onTap: () {}, child: Image.memory(orphan, fit: BoxFit.contain), label: tr('Bu kitapçıkta')),
        for (final l in bank.logos)
          if (bank.imageBytes(l.imageId) case final b?)
            tile(
              selected: selectedImageId == l.imageId,
              onTap: () => onChanged(l.imageId),
              child: Image.memory(b, fit: BoxFit.contain),
              label: l.name.isEmpty ? tr('Logo') : l.name,
            ),
        tile(
          selected: false,
          onTap: () async {
            final l = await addLogoFromFile(context);
            if (l != null) onChanged(l.imageId);
          },
          child: Icon(Icons.add_photo_alternate_outlined, color: t.colorScheme.primary),
          label: tr('Yeni yükle'),
        ),
      ]),
    );
  }
}
