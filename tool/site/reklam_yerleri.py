#!/usr/bin/env python3
"""Reklam Merkezi önizleme ekranları: PNG'leri küçültüp web-sitesi/yonetim/yer/ içine WebP olarak yazar.

Kaynaklar (yalnız var olanlar işlenir, ötekilerin yayındaki hâli kalır):
  build/screenshots/yer/   flutter test tool/reklam_yerleri_test.dart [--dart-define=PHONE=true]
  sinav/build/yer/         sinav/ içinde aynı test [--dart-define=NETICE_APP=kolluk]
  berrak/build/yer/        berrak/ içinde aynı test (telefon ve bilgisayar birlikte)
  build/yer_cook/          node tool/site/cook_yerleri.mjs <tel|pc>
  build/yer_site/          node tool/site/site_yerleri.mjs <tel|pc>
Reklam yeri eklenince ya da sayfa tasarımı değişince yeniden çalıştırın.
"""
import json, re, shutil, time
from pathlib import Path
from PIL import Image

KOK = Path(__file__).resolve().parents[2]
CIKTI = KOK / 'web-sitesi/yonetim/yer'
BICIM = {'card': 'kart', 'banner': 'serit', 'fullscreen': 'tam_ekran', 'native': 'hap_kart'}


def main():
    CIKTI.mkdir(exist_ok=True)
    dizin = CIKTI / 'index.js'
    veri = json.loads(re.search(r'= (\{.*\});', dizin.read_text(), re.S).group(1)) if dizin.exists() else {}
    for kaynak in ('build/screenshots/yer', 'sinav/build/yer', 'berrak/build/yer', 'build/yer_cook', 'build/yer_site'):
        for j in sorted((KOK / kaynak).glob('*_*.json')):
            proje, cihaz = j.stem.rsplit('_', 1)
            for anahtar, yer in json.loads(j.read_text()).items():
                sayfa, _, b = anahtar.partition('/')
                alan = f'{sayfa}/{BICIM[b]}' if b else anahtar
                im = Image.open(j.parent / f"{j.stem}_{anahtar.replace('/', '_')}.png").convert('RGB')
                en = 620 if cihaz == 'tel' else 1280
                im = im.resize((en, round(im.height * en / im.width)), Image.LANCZOS)
                im.save(CIKTI / f"{j.stem}_{alan.replace('/', '_')}.webp", quality=72, method=6)
                veri.setdefault(proje, {}).setdefault(cihaz, {})[alan] = [round(x, 4) for x in yer]
    # Çook'un Ramazan bölümü yalnız Ramazan ayında var: ana sayfadaki en yakın yer (35) gösterilir (not: merkez-onizle.js).
    for cihaz, alanlar in veri.get('cook', {}).items():
        if '37' not in alanlar and '35' in alanlar:
            alanlar['37'] = alanlar['35']
            shutil.copy(CIKTI / f'cook_{cihaz}_35.webp', CIKTI / f'cook_{cihaz}_37.webp')
    veri['surum'] = int(time.time() / 60)
    dizin.write_text('/* Kendiliğinden üretilir: python3 tool/site/reklam_yerleri.py. Elle değiştirmeyin. */\nwindow.ReklamYerleri = ' + json.dumps(veri, ensure_ascii=False, separators=(',', ':')) + ';\n')
    for p, c in veri.items():
        if p != 'surum':
            print(p, {k: len(v) for k, v in c.items()})
    print(f'{sum(f.stat().st_size for f in CIKTI.iterdir()) / 1e6:.1f} MB')


if __name__ == '__main__':
    main()
