#!/usr/bin/env python3
"""Netice Sınav kodundan üçüncü uygulamayı (Netice Kolluk) derlemeye hazırlar.

Kullanım (sinav/ içinde, yalnız derleme makinesinde; değişiklikler depoya
gönderilmez):
    python3 tool/kolluk/kimlik.py
    flutter build apk --release --dart-define=NETICE_APP=kolluk
Yalnız ders listesini denetlemek için (dosya değiştirmez):
    python3 tool/kolluk/kimlik.py --denetle

Değiştirdikleri: Android uygulama kimliği ve adı, iOS/macOS paket kimliği ve
adı, Windows program adı ve pencere başlığı, MSIX (Microsoft Store) kimliği,
tüm platformların simgeleri (assets/brand/kolluk_simge_1024.png'den).
Uygulamanın içindeki ad ve içerik ise lib/core/flavor.dart'tan gelir
(--dart-define=NETICE_APP=kolluk).
"""
import glob
import os
import re
import sys

# --- Üçüncü uygulamanın kimliği (lib/core/flavor.dart ile aynı tutulur) ---
AD = 'Netice Kolluk'
AD_ASCII = 'Netice Kolluk'  # Windows sürüm bilgisi (yalnız ASCII)
KIMLIK = 'com.netice.kolluk'  # Play / App Store / Mac App Store kimliği
DOSYA = 'netice_kolluk'  # Windows .exe adı
MSIX_KIMLIK = 'EmineEbruGNGR.NeticeKolluk'  # Partner Center > Ürün kimliği'nden kesinleşir
SIMGE = 'assets/brand/kolluk_simge_1024.png'


def degistir(yol, eski, yeni, sayi=None, regex=False):
    s = open(yol, encoding='utf-8').read()
    n = len(re.findall(eski, s)) if regex else s.count(eski)
    if n == 0:
        sys.exit(f'{yol}: "{eski}" bulunamadı')
    if sayi is not None and n != sayi:
        sys.exit(f'{yol}: "{eski}" {n} kez var, {sayi} bekleniyordu')
    s = re.sub(eski, yeni, s) if regex else s.replace(eski, yeni)
    open(yol, 'w', encoding='utf-8').write(s)


def yuvarlak(im, oran=0.2237):
    from PIL import Image, ImageDraw

    im = im.convert('RGBA')
    w = im.size[0]
    buyuk = Image.new('L', (w * 4, w * 4), 0)
    ImageDraw.Draw(buyuk).rounded_rectangle([0, 0, w * 4 - 1, w * 4 - 1], radius=int(w * 4 * oran), fill=255)
    im.putalpha(buyuk.resize((w, w), Image.LANCZOS))
    return im


def konu_dersleri(konular):
    """Verilen konuları içeren gerçek dersler (lib/content/<ders>.g.dart)."""
    kalan, dersler = set(konular), set()
    for yol in sorted(glob.glob('lib/content/*.g.dart')):
        bulunan = kalan & set(re.findall(r"\bid: '(\w+)'", open(yol, encoding='utf-8').read()))
        if bulunan:
            dersler.add(os.path.basename(yol)[: -len('.g.dart')])
            kalan -= bulunan
    if kalan:
        sys.exit(f'lib/content içinde bulunamayan konular: {sorted(kalan)}')
    return dersler


def icerik(yaz=True):
    """lib/content/all.g.dart'ı yalnız kolluk sınavlarının dersleriyle yeniden yazar.

    Netice Sınav'ın 120'yi aşkın dersi derlemeye girmez; uygulama boyutu küçülür.
    Hangi derslerin kalacağı lib/core/content.dart'taki 'Güvenlik' grubu
    sınavlarının subjectIds listelerinden okunur (Content.exams ile aynı süzgeç).
    Seçme derslerin (Content.secmeDersler) kendi dosyası yoktur; konularını
    aldıkları dersler derlemede kalır. yaz=False yalnız denetler.
    """
    src = open('lib/core/content.dart', encoding='utf-8').read()
    sabit = {m.group(1): re.findall(r"'([^']+)'", m.group(2)) for m in re.finditer(r"static const (_\w+) = \[([^\]]*)\];", src)}
    ids = set()
    for m in re.finditer(r"Exam\((.*?)\),\n", src):
        e = m.group(1)
        if "group: 'Güvenlik'" not in e:
            continue
        liste = re.search(r"subjectIds: \[([^\]]*)\]", e).group(1)
        ids |= set(re.findall(r"'([^']+)'", liste))
        for ad in re.findall(r"\.\.\.(_\w+)", liste):
            ids |= set(sabit[ad])
    blok = re.search(r"static const secmeDersler = .*?\{\n(.*?)\n  \};", src, re.S).group(1)
    secme = {m.group(1): re.findall(r"'(\w+)'", m.group(2)) for m in re.finditer(r"^    '(\w+)': \(.*\[([^\]]*)\]\),$", blok, re.M)}
    konular = {k for ad in ids & set(secme) for k in secme[ad]}
    ids = (ids - set(secme)) | konu_dersleri(konular)
    yol = 'lib/content/all.g.dart'
    satirlar = open(yol, encoding='utf-8').read().split('\n')
    tum = [l for l in satirlar if re.fullmatch(r"  subject_\w+,", l)]
    kalan = []
    for l in satirlar:
        m = re.fullmatch(r"import '(\w+)\.g\.dart';", l)
        if m and m.group(1) not in ids:
            continue
        m = re.fullmatch(r"  subject_(\w+),", l)
        if m and m.group(1) not in ids:
            continue
        kalan.append(l)
    yok = ids - {re.fullmatch(r"  subject_(\w+),", l).group(1) for l in tum}
    if yok:
        sys.exit(f'all.g.dart içinde bulunamayan dersler: {sorted(yok)}')
    if yaz:
        open(yol, 'w', encoding='utf-8').write('\n'.join(kalan))
    print(f'İçerik: {len(ids)} / {len(tum)} ders derlemeye giriyor')


def simgeler():
    from PIL import Image

    kaynak = Image.open(SIMGE).convert('RGB')
    if kaynak.size != (1024, 1024):
        sys.exit(f'{SIMGE} 1024×1024 olmalı')
    hedefler = []
    for kok, _, dosyalar in os.walk('android/app/src/main/res'):
        if os.path.basename(kok).startswith('mipmap'):
            hedefler += [(os.path.join(kok, f), 'yuvarlak') for f in dosyalar if f.endswith('.png')]
    for kok, tur in [('ios/Runner/Assets.xcassets/AppIcon.appiconset', 'kare'), ('macos/Runner/Assets.xcassets/AppIcon.appiconset', 'yuvarlak')]:
        hedefler += [(os.path.join(kok, f), tur) for f in os.listdir(kok) if f.endswith('.png')]
    for yol, tur in hedefler:
        boyut = Image.open(yol).size
        im = kaynak.resize(boyut, Image.LANCZOS)
        if tur == 'yuvarlak':
            im = yuvarlak(im)
        im.save(yol)
    ico = yuvarlak(kaynak)
    ico.save('windows/runner/resources/app_icon.ico', sizes=[(16, 16), (24, 24), (32, 32), (48, 48), (64, 64), (128, 128), (256, 256)])
    print(len(hedefler) + 1, 'simge yazıldı')


def main():
    # Windows konsolu (cp1252) Türkçe harfleri basamıyor.
    if hasattr(sys.stdout, 'reconfigure'):
        sys.stdout.reconfigure(encoding='utf-8')
    if not os.path.exists('pubspec.yaml') or 'netice_sinav' not in open('pubspec.yaml', encoding='utf-8').read():
        sys.exit('sinav/ klasöründe çalıştırın')
    if '--denetle' in sys.argv:
        icerik(yaz=False)
        return
    # Android
    degistir('android/app/build.gradle.kts', 'applicationId = "com.netice.sinav"', f'applicationId = "{KIMLIK}"', 1)
    degistir('android/app/src/main/AndroidManifest.xml', 'android:label="Netice Sınav"', f'android:label="{AD}"')
    # iOS
    degistir('ios/Runner.xcodeproj/project.pbxproj', 'PRODUCT_BUNDLE_IDENTIFIER = com.netice.sinav;', f'PRODUCT_BUNDLE_IDENTIFIER = {KIMLIK};')
    degistir('ios/Runner.xcodeproj/project.pbxproj', 'com.netice.neticeSinav.RunnerTests', f'{KIMLIK}.RunnerTests')
    degistir('ios/Runner/Info.plist', '<string>Netice Sınav</string>', f'<string>{AD}</string>')
    degistir('ios/Runner/Info.plist', '<string>netice_sinav</string>', f'<string>{DOSYA}</string>')
    # macOS
    degistir('macos/Runner/Configs/AppInfo.xcconfig', 'PRODUCT_NAME = Netice Sınav', f'PRODUCT_NAME = {AD}', 1)
    degistir('macos/Runner/Configs/AppInfo.xcconfig', 'PRODUCT_BUNDLE_IDENTIFIER = com.netice.sinav', f'PRODUCT_BUNDLE_IDENTIFIER = {KIMLIK}', 1)
    # Mac App Store otomatik denetimi Kolluk'ta yerel sunucu iznini kabul etmedi; canlı yarışma kurma Mac'te gizli.
    for ent in ('macos/Runner/Release.entitlements', 'macos/Runner/DebugProfile.entitlements'):
        degistir(ent, '\t<key>com.apple.security.network.server</key>\n\t<true/>\n', '', 1)
    # Windows
    degistir('windows/runner/Runner.rc', '"Netice Sinav"', f'"{AD_ASCII}"')
    degistir('windows/runner/Runner.rc', 'netice_sinav', DOSYA)
    degistir('windows/runner/main.cpp', 'L"Netice S\\u0131nav"', 'L"' + AD.replace('ı', '\\u0131').replace('Ü', '\\u00dc').replace('ö', '\\u00f6') + '"', 1)
    degistir('windows/CMakeLists.txt', 'set(BINARY_NAME "netice_sinav")', f'set(BINARY_NAME "{DOSYA}")', 1)
    # Pencere ilk karede açılış sahnesinin zemin rengiyle görünür (Kolluk: gece lacivert, gündüz fildişi).
    degistir('windows/runner/win32_window.cpp', 'RGB(0x0B, 0x10, 0x26) : RGB(0xF4, 0xF6, 0xFB)', 'RGB(0x06, 0x0C, 0x22) : RGB(0xF4, 0xF0, 0xE6)', 1)
    # Microsoft Store (MSIX)
    degistir('pubspec.yaml', 'display_name: Netice Sınav', f'display_name: {AD}', 1)
    degistir('pubspec.yaml', 'identity_name: EmineEbruGNGR.NeticeSnav', f'identity_name: {MSIX_KIMLIK}', 1)
    degistir('pubspec.yaml', 'logo_path: assets/brand/sinav_simge_1024.png', f'logo_path: {SIMGE}', 1)
    icerik()
    simgeler()
    print(f'{AD} ({KIMLIK}) için hazır. Derlerken: --dart-define=NETICE_APP=kolluk')


if __name__ == '__main__':
    main()
