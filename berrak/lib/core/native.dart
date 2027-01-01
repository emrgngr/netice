import 'dart:ffi';
import 'dart:io';

import 'package:ffi/ffi.dart';

/// Windows'un hazır işlevleri (disk doluluğu, geri dönüşüm kutusu, dosya
/// nitelikleri). Diğer sistemlerde güvenli boş karşılık döner.
class DiskInfo {
  final String root;
  final int total, free;
  const DiskInfo(this.root, this.total, this.free);
  int get used => total - free;
  double get ratio => total == 0 ? 0 : used / total;
}

class BinInfo {
  final int size, count;
  const BinInfo(this.size, this.count);
}

// SHQUERYRBINFO (64 bit): DWORD cbSize + 4 boşluk, __int64 boyut, __int64 adet.
final class _RbInfo extends Struct {
  @Uint32()
  external int cbSize;
  @Int64()
  external int size;
  @Int64()
  external int items;
}

class Native {
  static final _k32 = DynamicLibrary.open('kernel32.dll');
  static final _shell = DynamicLibrary.open('shell32.dll');

  static final _attrs = _k32.lookupFunction<Uint32 Function(Pointer<Utf16>),
      int Function(Pointer<Utf16>)>('GetFileAttributesW');
  static final _space = _k32.lookupFunction<
      Int32 Function(Pointer<Utf16>, Pointer<Uint64>, Pointer<Uint64>, Pointer<Uint64>),
      int Function(Pointer<Utf16>, Pointer<Uint64>, Pointer<Uint64>,
          Pointer<Uint64>)>('GetDiskFreeSpaceExW');
  static final _drives =
      _k32.lookupFunction<Uint32 Function(), int Function()>('GetLogicalDrives');
  static final _type = _k32.lookupFunction<Uint32 Function(Pointer<Utf16>),
      int Function(Pointer<Utf16>)>('GetDriveTypeW');
  static final _query = _shell.lookupFunction<
      Int32 Function(Pointer<Utf16>, Pointer<_RbInfo>),
      int Function(Pointer<Utf16>, Pointer<_RbInfo>)>('SHQueryRecycleBinW');
  static final _empty = _shell.lookupFunction<
      Int32 Function(IntPtr, Pointer<Utf16>, Uint32),
      int Function(int, Pointer<Utf16>, int)>('SHEmptyRecycleBinW');

  /// Yalnız bulutta duran dosya mı (OneDrive "yalnızca çevrimiçi")? Böyle bir
  /// dosyayı okumak onu indirir, silmek buluttan da siler; bu yüzden atlanır.
  static bool cloudOnly(String path) {
    if (!Platform.isWindows) return false;
    final p = path.toNativeUtf16();
    try {
      final a = _attrs(p);
      if (a == 0xFFFFFFFF) return false;
      // OFFLINE | RECALL_ON_OPEN | RECALL_ON_DATA_ACCESS
      return a & (0x1000 | 0x40000 | 0x400000) != 0;
    } finally {
      malloc.free(p);
    }
  }

  static Future<List<DiskInfo>> disks() async {
    if (Platform.isWindows) {
      final out = <DiskInfo>[];
      final mask = _drives();
      for (var i = 0; i < 26; i++) {
        if (mask & (1 << i) == 0) continue;
        final root = '${String.fromCharCode(65 + i)}:\\';
        final p = root.toNativeUtf16();
        final avail = malloc<Uint64>(), total = malloc<Uint64>(), free = malloc<Uint64>();
        try {
          if (_type(p) != 3) continue; // yalnız sabit diskler
          if (_space(p, avail, total, free) != 0 && total.value > 0) {
            out.add(DiskInfo(root, total.value, avail.value));
          }
        } finally {
          malloc
            ..free(p)
            ..free(avail)
            ..free(total)
            ..free(free);
        }
      }
      return out;
    }
    if (Platform.isMacOS || Platform.isLinux) {
      try {
        final home = Platform.environment['HOME'] ?? '/';
        final r = await Process.run('df', ['-Pk', home]);
        final c = r.stdout.toString().trim().split('\n').last.split(RegExp(r'\s+'));
        final total = int.parse(c[1]) * 1024, free = int.parse(c[3]) * 1024;
        return [DiskInfo('/', total, free)];
      } catch (_) {}
    }
    return const [];
  }

  static BinInfo recycleBin() {
    if (!Platform.isWindows) return const BinInfo(0, 0);
    final i = calloc<_RbInfo>();
    try {
      i.ref.cbSize = sizeOf<_RbInfo>();
      if (_query(nullptr, i) != 0) return const BinInfo(0, 0);
      return BinInfo(i.ref.size, i.ref.items);
    } finally {
      calloc.free(i);
    }
  }

  /// Onay penceresi, ilerleme ve ses kapalı (onayı programın kendisi alır).
  static bool emptyRecycleBin() => Platform.isWindows && _empty(0, nullptr, 1 | 2 | 4) == 0;

  /// Açık programların küçük harfli adları (ör. chrome.exe).
  static Future<Set<String>> running() async {
    try {
      if (Platform.isWindows) {
        final r = await Process.run('tasklist', ['/FO', 'CSV', '/NH']);
        return {
          for (final l in r.stdout.toString().split('\n'))
            if (l.startsWith('"')) l.substring(1, l.indexOf('"', 1)).toLowerCase()
        };
      }
      final r = await Process.run('ps', ['-axco', 'command']);
      return {for (final l in r.stdout.toString().split('\n')) l.trim().toLowerCase()};
    } catch (_) {
      return {};
    }
  }

  static Future<void> reveal(String path) async {
    if (Platform.isWindows) {
      await Process.start('explorer.exe', ['/select,', path]);
    } else if (Platform.isMacOS) {
      await Process.start('open', ['-R', path]);
    }
  }

  static Future<void> openFile(String path) async {
    if (Platform.isWindows) {
      await Process.start('explorer.exe', [path]);
    } else if (Platform.isMacOS) {
      await Process.start('open', [path]);
    }
  }

  /// Microsoft Store sürümü mü? Mağaza paketinin kayıt defteri yazıları Windows'a
  /// yansımaz; bu yüzden başlangıç ve kaldırma işleri Windows ayarında yapılır.
  static bool packaged = Platform.isWindows && Platform.resolvedExecutable.contains(r'\WindowsApps\');

  static Future<void> windowsSettings(String page) async {
    if (Platform.isWindows) await Process.start('explorer.exe', ['ms-settings:$page']);
  }
}
