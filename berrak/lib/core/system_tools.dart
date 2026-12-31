import 'dart:convert';
import 'dart:io';
import 'dart:isolate';

import 'package:path/path.dart' as p;

import 'native.dart';

/// Bilgisayar açılınca kendiliğinden başlayan program.
class StartupItem {
  final String name, publisher, command, place;
  final bool on;

  /// Bütün kullanıcılar için kurulmuş olanı değiştirmek yönetici ister;
  /// Berrak yönetici olarak çalışmaz, o yüzden yalnız gösterilir.
  final bool locked;
  const StartupItem(this.name, this.command, this.place, {this.publisher = '', this.on = true, this.locked = false});
}

class Program {
  final String name, publisher, version, uninstall;
  final int size;
  final DateTime? installed;
  const Program(this.name, this.uninstall, {this.publisher = '', this.version = '', this.size = 0, this.installed});
}

class Proc {
  final String name;
  final int memory;
  const Proc(this.name, this.memory);
}

class PcStatus {
  final String system, cpu;
  final int ram, ramFree;
  final int? battery;
  final Duration up;
  final List<Proc> top;
  const PcStatus(this.system, this.cpu, this.ram, this.ramFree, this.up, {this.battery, this.top = const []});
}

/// Klasör ağacı; harita için toplam boyutlar.
class Folder {
  final String path;
  final int size, files;
  final List<Folder> sub;

  /// Klasörün doğrudan içindeki dosyaların toplamı.
  final int own;
  const Folder(this.path, this.size, this.files, this.own, this.sub);
  String get name => p.basename(path).isEmpty ? path : p.basename(path);
}

/// Kaldırma komutunu program ve parametrelerine ayırır. Anlaşılmayan komut
/// çalıştırılmaz (null).
({String exe, String args})? parseUninstall(String s) {
  s = s.trim();
  final msi = RegExp(r'^"?(?:.*\\)?msiexec(?:\.exe)?"?\s+/[ix]\s*(\{[0-9a-f-]{36}\})', caseSensitive: false).firstMatch(s);
  if (msi != null) return (exe: 'msiexec.exe', args: '/X${msi[1]}');
  final m = RegExp(r'^"([^"]+\.exe)"\s*(.*)$', caseSensitive: false).firstMatch(s) ??
      RegExp(r'^([a-z]:\\.*?\.exe)(?=\s|$)\s*(.*)$', caseSensitive: false).firstMatch(s);
  if (m == null || !RegExp(r'^[a-z]:\\', caseSensitive: false).hasMatch(m[1]!)) return null;
  return (exe: m[1]!, args: m[2]!);
}

/// Windows ve Mac'in kendi araçlarından okunan bilgiler. Testte sahtesi verilir.
abstract class SystemTools {
  Future<List<StartupItem>> startup();
  Future<bool> setStartup(StartupItem i, bool on);
  Future<List<Program>> programs();
  Future<bool> uninstall(Program x);
  Future<PcStatus?> status();
}

class RealSystemTools implements SystemTools {
  static const _run = r'Software\Microsoft\Windows\CurrentVersion\Run';
  static const _ok = r'Software\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved';

  /// PowerShell'e değerler yalnız ortam değişkeniyle verilir; metne karıştırılmaz.
  static Future<dynamic> _ps(String script, [Map<String, String> env = const {}]) async {
    final code = '\$ErrorActionPreference="SilentlyContinue";[Console]::OutputEncoding=[Text.Encoding]::UTF8;$script';
    final bytes = [for (final u in code.codeUnits) ...[u & 255, u >> 8]];
    final exe = p.join(Platform.environment['SystemRoot'] ?? r'C:\Windows', 'System32', 'WindowsPowerShell', 'v1.0', 'powershell.exe');
    final r = await Process.run(exe, ['-NoProfile', '-NonInteractive', '-EncodedCommand', base64Encode(bytes)],
            environment: env, stdoutEncoding: utf8)
        .timeout(const Duration(seconds: 60));
    final o = r.stdout.toString().replaceFirst('\uFEFF', '').trim();
    return o.isEmpty ? null : jsonDecode(o);
  }

  static List<Map<String, dynamic>> _list(dynamic v) => switch (v) {
        final List<dynamic> l => [for (final x in l) x as Map<String, dynamic>],
        final Map<String, dynamic> m => [m],
        _ => const [],
      };

  @override
  Future<List<StartupItem>> startup() async {
    if (!Platform.isWindows) return const [];
    final r = await _ps('''
function Exe(\$c){ \$c=[Environment]::ExpandEnvironmentVariables(\$c); if(\$c -match '^"([^"]+)"'){\$matches[1]}elseif(\$c -match '^(.+?\\.exe)'){\$matches[1]}else{\$c} }
\$out=@()
foreach(\$x in @(@('HKCU:\\$_run','HKCU:\\$_ok\\Run',\$false),@('HKLM:\\$_run','HKLM:\\$_ok\\Run',\$true),@('HKLM:\\Software\\WOW6432Node\\Microsoft\\Windows\\CurrentVersion\\Run','HKLM:\\$_ok\\Run32',\$true))){
 \$k=Get-Item \$x[0]; if(!\$k){continue}; \$a=Get-Item \$x[1]
 foreach(\$n in \$k.GetValueNames()){ if(!\$n){continue}
  \$cmd=[string]\$k.GetValue(\$n); \$b=\$null; if(\$a){\$b=\$a.GetValue(\$n)}; \$on=\$true; if(\$b -is [byte[]] -and \$b.Length -gt 0){\$on=(\$b[0] -band 1) -eq 0}
  \$v=(Get-Item -LiteralPath (Exe \$cmd)).VersionInfo
  \$out+=[pscustomobject]@{name=\$n;desc=[string]\$v.FileDescription;pub=[string]\$v.CompanyName;cmd=\$cmd;place='Run';on=\$on;locked=\$x[2]} } }
\$a=Get-Item 'HKCU:\\$_ok\\StartupFolder'
foreach(\$f in Get-ChildItem -LiteralPath ([Environment]::GetFolderPath('Startup')) -File){ if(\$f.Name -eq 'desktop.ini'){continue}
 \$b=\$null; if(\$a){\$b=\$a.GetValue(\$f.Name)}; \$on=\$true; if(\$b -is [byte[]] -and \$b.Length -gt 0){\$on=(\$b[0] -band 1) -eq 0}
 \$out+=[pscustomobject]@{name=\$f.Name;desc=\$f.BaseName;pub='';cmd=\$f.FullName;place='StartupFolder';on=\$on;locked=\$false} }
ConvertTo-Json -Compress -InputObject @(\$out)''');
    return [
      for (final m in _list(r))
        StartupItem(m['name'] as String, m['cmd'] as String? ?? '', m['place'] as String,
            publisher: [m['desc'], m['pub']].whereType<String>().where((s) => s.trim().isNotEmpty).toSet().join(' · '),
            on: m['on'] as bool, locked: m['locked'] as bool)
    ]..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
  }

  /// Görev Yöneticisi'nin yaptığı işaretin aynısı: program silinmez, komutu
  /// değişmez, yalnız "başlangıçta açma" notu yazılır ve geri alınabilir.
  @override
  Future<bool> setStartup(StartupItem i, bool on) async {
    if (!Platform.isWindows || i.locked) return false;
    final r = await _ps('''
\$k='HKCU:\\$_ok\\'+\$env:BERRAK_PLACE; if(!(Test-Path \$k)){New-Item -Path \$k -Force|Out-Null}
\$b=New-Object byte[] 12; if(\$env:BERRAK_ON -eq '1'){\$b[0]=2}else{\$b[0]=3; [BitConverter]::GetBytes([DateTime]::UtcNow.ToFileTimeUtc()).CopyTo(\$b,4)}
[Microsoft.Win32.Registry]::SetValue('HKEY_CURRENT_USER\\$_ok\\'+\$env:BERRAK_PLACE,\$env:BERRAK_NAME,\$b,[Microsoft.Win32.RegistryValueKind]::Binary)
\$v=(Get-Item \$k).GetValue(\$env:BERRAK_NAME); ConvertTo-Json (\$v -is [byte[]] -and \$v[0] -eq \$b[0])''',
        {'BERRAK_PLACE': i.place, 'BERRAK_NAME': i.name, 'BERRAK_ON': on ? '1' : '0'});
    return r == true;
  }

  @override
  Future<List<Program>> programs() async {
    if (Platform.isMacOS) return Isolate.run(_macApps);
    if (!Platform.isWindows) return const [];
    const u = r'Software\Microsoft\Windows\CurrentVersion\Uninstall\*';
    final r = await _ps('''
\$o=Get-ItemProperty 'HKLM:\\$u','HKLM:\\${u.replaceFirst('Software', r'Software\WOW6432Node')}','HKCU:\\$u' | Where-Object { \$_.DisplayName -and \$_.UninstallString -and \$_.SystemComponent -ne 1 -and !\$_.ParentKeyName -and \$_.ReleaseType -notmatch 'Update|Hotfix' } | ForEach-Object { [pscustomobject]@{name=[string]\$_.DisplayName;pub=[string]\$_.Publisher;ver=[string]\$_.DisplayVersion;kb=[long]\$_.EstimatedSize;date=[string]\$_.InstallDate;un=[string]\$_.UninstallString} }
ConvertTo-Json -Compress -InputObject @(\$o)''');
    final seen = <String>{};
    return [
      for (final m in _list(r))
        if (seen.add('${m['name']}|${m['ver']}'))
          Program((m['name'] as String).trim(), m['un'] as String,
              publisher: (m['pub'] as String? ?? '').trim(), version: m['ver'] as String? ?? '',
              size: (m['kb'] as int? ?? 0) * 1024, installed: _date(m['date'] as String? ?? ''))
    ]..sort((a, b) => b.size.compareTo(a.size));
  }

  static DateTime? _date(String s) => RegExp(r'^\d{8}$').hasMatch(s) ? DateTime.tryParse(s) : null;

  static List<Program> _macApps() {
    final out = <Program>[];
    for (final root in ['/Applications', p.join(Platform.environment['HOME'] ?? '/', 'Applications')]) {
      try {
        for (final d in Directory(root).listSync(followLinks: false)) {
          if (d is! Directory || !d.path.endsWith('.app')) continue;
          out.add(Program(p.basenameWithoutExtension(d.path), d.path, size: measure(d.path).size, installed: d.statSync().changed));
        }
      } catch (_) {}
    }
    return out..sort((a, b) => b.size.compareTo(a.size));
  }

  /// Windows'ta programın kendi kaldırma penceresi açılır (yönetici onayını
  /// Windows ister). Mac'te uygulama Finder'da gösterilir.
  @override
  Future<bool> uninstall(Program x) async {
    if (Platform.isMacOS) {
      await Native.reveal(x.uninstall);
      return true;
    }
    final c = parseUninstall(x.uninstall);
    if (c == null) return false;
    final r = await _ps(r'''
$a=@{FilePath=$env:BERRAK_EXE}; if($env:BERRAK_ARGS){$a.ArgumentList=$env:BERRAK_ARGS}
try{Start-Process @a -ErrorAction Stop; 'true'}catch{'false'}''', {'BERRAK_EXE': c.exe, 'BERRAK_ARGS': c.args});
    return r == true;
  }

  @override
  Future<PcStatus?> status() async {
    if (Platform.isMacOS) return _macStatus();
    if (!Platform.isWindows) return null;
    final m = await _ps(r'''
$o=Get-CimInstance Win32_OperatingSystem; $c=@(Get-CimInstance Win32_Processor)[0]; $b=@(Get-CimInstance Win32_Battery)[0]
$t=@(Get-Process | Group-Object ProcessName | ForEach-Object { [pscustomobject]@{n=$_.Name;m=[long]($_.Group | Measure-Object WorkingSet64 -Sum).Sum} } | Sort-Object m -Descending | Select-Object -First 8)
ConvertTo-Json -Compress -Depth 4 -InputObject ([pscustomobject]@{os=[string]$o.Caption;cpu=[string]$c.Name;ram=[long]$o.TotalVisibleMemorySize;free=[long]$o.FreePhysicalMemory;up=[long]((Get-Date)-$o.LastBootUpTime).TotalMinutes;bat=if($b){[int]$b.EstimatedChargeRemaining}else{$null};top=$t})''');
    if (m is! Map<String, dynamic> || (m['ram'] as int? ?? 0) == 0) return null;
    return PcStatus((m['os'] as String).replaceFirst('Microsoft ', '').trim(), (m['cpu'] as String).trim(),
        (m['ram'] as int) * 1024, (m['free'] as int) * 1024, Duration(minutes: m['up'] as int),
        battery: m['bat'] as int?, top: [for (final t in _list(m['top'])) Proc(t['n'] as String, t['m'] as int)]);
  }

  static Future<PcStatus?> _macStatus() async {
    Future<String> sh(String e, List<String> a) async {
      try {
        return (await Process.run(e, a)).stdout.toString();
      } catch (_) {
        return '';
      }
    }

    final [sys, vm, ps, bat, ver] = await Future.wait([
      sh('/usr/sbin/sysctl', ['-n', 'hw.memsize', 'machdep.cpu.brand_string', 'kern.boottime']),
      sh('/usr/bin/vm_stat', []), sh('/bin/ps', ['-axo', 'rss=,comm=']), sh('/usr/bin/pmset', ['-g', 'batt']),
      sh('/usr/bin/sw_vers', ['-productVersion']),
    ]);
    final l = sys.split('\n');
    final ram = int.tryParse(l.first.trim()) ?? 0;
    if (ram == 0 || l.length < 3) return null;
    final page = int.tryParse(RegExp(r'page size of (\d+)').firstMatch(vm)?[1] ?? '') ?? 4096;
    int pages(String k) => int.tryParse(RegExp('$k:\\s+(\\d+)').firstMatch(vm)?[1] ?? '') ?? 0;
    final boot = int.tryParse(RegExp(r'sec = (\d+)').firstMatch(l[2])?[1] ?? '') ?? 0;
    final use = <String, int>{};
    for (final x in ps.split('\n')) {
      final m = RegExp(r'^\s*(\d+)\s+(.+)$').firstMatch(x);
      if (m == null) continue;
      final app = RegExp(r'/([^/]+)\.app/').firstMatch(m[2]!)?[1] ?? p.basename(m[2]!);
      use[app] = (use[app] ?? 0) + int.parse(m[1]!) * 1024;
    }
    final top = use.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
    return PcStatus('macOS ${ver.trim()}', l[1].trim(), ram,
        (pages('Pages free') + pages('Pages inactive') + pages('Pages speculative')) * page,
        boot == 0 ? Duration.zero : DateTime.now().difference(DateTime.fromMillisecondsSinceEpoch(boot * 1000)),
        battery: int.tryParse(RegExp(r'(\d+)%').firstMatch(bat)?[1] ?? ''),
        top: [for (final e in top.take(8)) Proc(e.key, e.value)]);
  }
}

/// Klasörü ölçer. Kısayolların içine girilmez, okunamayan yer atlanır, yalnız
/// bulutta duran dosya sayılmaz. Hiçbir şey değiştirilmez.
Folder measure(String root, {bool Function(String dir)? enter, void Function(int files, String dir)? progress}) {
  var seen = 0;
  Folder walk(String dir, int depth) {
    var own = 0, files = 0, total = 0;
    final sub = <Folder>[];
    List<FileSystemEntity> list;
    try {
      list = Directory(dir).listSync(followLinks: false);
    } catch (_) {
      list = const [];
    }
    for (final e in list) {
      try {
        if (e is File) {
          if (Native.cloudOnly(e.path)) continue;
          own += e.lengthSync();
          files++;
          if (++seen % 2000 == 0) progress?.call(seen, dir);
        } else if (e is Directory && depth < 60 && (enter == null || enter(e.path))) {
          final f = walk(e.path, depth + 1);
          total += f.size;
          files += f.files;
          if (f.size > 0) sub.add(f);
        }
      } catch (_) {}
    }
    sub.sort((a, b) => b.size.compareTo(a.size));
    // Küçük dallar bellekte tutulmaz; toplamları klasörün içinde kalır.
    final keep = [for (final s in sub.take(60)) if (s.size >= 1 << 20 || depth == 0) s];
    return Folder(dir, total + own, files, own, keep);
  }

  return walk(root, 0);
}
