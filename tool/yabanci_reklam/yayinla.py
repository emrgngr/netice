#!/usr/bin/env python3
"""Yabancı dil tanıtımlarını `reklamlar` dalının çalışma kopyasına yazar.

    node tool/yabanci_reklam/uret.js /tmp/yr
    git worktree add /tmp/reklamlar origin/reklamlar
    python3 tool/yabanci_reklam/yayinla.py /tmp/yr /tmp/reklamlar

Her dil için bir kart ve bir şerit slider'ı ekler (kimlik yd_<biçim>_<dil>).
Yalnız kendi kimliklerini yeniler; öteki reklamlara ve ayarlara dokunmaz.
Commit ve push elle yapılır.
"""
import datetime, hashlib, io, json, sys
from pathlib import Path
from PIL import Image

KAYNAK, DAL = Path(sys.argv[1]), Path(sys.argv[2])
HAM = 'https://raw.githubusercontent.com/emrgngr/netice/reklamlar/'
SITE = 'https://www.neticeoptik.com/'
KLASOR = 'reklam/yabanci'  # panelin temizlediği medya klasörlerinin dışında
DILLER = {'en': 'İngilizce', 'de': 'Almanca', 'az': 'Azerbaycanca', 'ar': 'Arapça', 'es': 'İspanyolca',
          'ru': 'Rusça', 'it': 'İtalyanca', 'fr': 'Fransızca', 'zh': 'Çince', 'ja': 'Japonca',
          'pt': 'Portekizce', 'hi': 'Hintçe', 'id': 'Endonezce', 'ko': 'Korece'}
SAYFA = {'netice': 'netice', 'yz': 'ozellikler#konudan-sinava', 'pro': 'ozellikler#pro', 'sinav': 'sinav',
         'duello': 'sinav#duello', 'davet': 'reklam-ver', 'davet_sinav': 'reklam-ver'}
LISTE = {'reklamlar.json': ['pro', 'sinav', 'yz', 'davet'],
         'sinav_reklamlar.json': ['netice', 'duello', 'davet_sinav']}

(DAL / KLASOR).mkdir(parents=True, exist_ok=True)
kullanilan = set()


def gorsel(tanitim, bicim, dil):
    b = io.BytesIO()
    im = Image.open(KAYNAK / f'{tanitim}_{bicim}_{dil}.png').convert('RGB')
    if bicim == 'kart':  # eski sürümler bütün dillerin görselini indirir: dosya küçük kalsın
        im = im.resize((1120, 630), Image.LANCZOS)
    im.save(b, 'WEBP', quality=74, method=6)
    ad = f'{tanitim}_{bicim}_{dil}_{hashlib.sha1(b.getvalue()).hexdigest()[:8]}.webp'
    (DAL / KLASOR / ad).write_bytes(b.getvalue())
    kullanilan.add(ad)
    return f'{HAM}{KLASOR}/{ad}'


for dosya, tanitimlar in LISTE.items():
    p = DAL / 'reklam' / dosya
    j = json.loads(p.read_text('utf8'))
    yeni = []
    for dil, ad in DILLER.items():
        for bicim, etiket in (('kart', 'kart'), ('serit', 'şerit')):
            g = [gorsel(t, bicim, dil) for t in tanitimlar]
            yeni.append({
                'id': f'yd_{bicim}_{dil}', 'ad': f'Yabancı dil · {ad} · {etiket}', 'tur': 'slider',
                'dosya': g[0], 'gorseller': g, 'gecis': 'sol',
                'baglantilar': [f'{SITE}{dil}/{SAYFA[t]}' for t in tanitimlar],
                'baglanti': f'{SITE}{dil}/', 'bicim': bicim, 'sayfalar': ['hepsi'], 'aktif': True,
                'sure': 6, 'diller': [dil],
            })
    j['reklamlar'] = [a for a in j['reklamlar'] if not a['id'].startswith('yd_')] + yeni
    j['guncelleme'] = datetime.datetime.now(datetime.timezone.utc).strftime('%Y-%m-%dT%H:%M:%S.%fZ')
    p.write_text(json.dumps(j, ensure_ascii=False, indent=2), 'utf8')

for f in (DAL / KLASOR).iterdir():
    if f.name not in kullanilan:
        f.unlink()
boy = sum(f.stat().st_size for f in (DAL / KLASOR).iterdir())
print(len(kullanilan), 'görsel', boy // 1024, 'KB')
