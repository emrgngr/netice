"""assets/mevzuat_degisiklik/degisiklikler.json denetimi (yayından önce ve testte).

Yeni kayıt ekleme: listenin başına yaz. "kisa" telefonda görünen bildirim
cümlesidir. "eski" yalnız önceki metin resmî kaynaktan doğrulandıysa yazılır.
Dosya ilk-surum dalına girince kullanıcılara kendiliğinden duyurulur.
"""
import datetime
import json
import os
import re

YOL = os.path.join(os.path.dirname(__file__), '../../assets/mevzuat_degisiklik/degisiklikler.json')
UYGULAMALAR = {'sinav', 'kolluk', 'netice'}


def hatalar(d):
    out, ids = [], set()
    for k in d.get('degisiklikler', []):
        i = k.get('id', '?')
        if not re.fullmatch(r'[a-z0-9-]{4,60}', i) or i in ids:
            out.append(f'{i}: kimlik geçersiz ya da tekrar ediyor')
        ids.add(i)
        try:
            datetime.date.fromisoformat(k['yururluk'])
        except (KeyError, ValueError):
            out.append(f'{i}: yururluk yyyy-aa-gg olmalı')
        for alan, sinir in (('baslik', 80), ('kisa', 160), ('ozet', 500)):
            if not 0 < len(k.get(alan, '').strip()) <= sinir:
                out.append(f'{i}: {alan} boş ya da {sinir} harften uzun')
        if not k.get('uygulamalar') or not set(k['uygulamalar']) <= UYGULAMALAR:
            out.append(f'{i}: uygulamalar {sorted(UYGULAMALAR)} içinden olmalı')
        if not k.get('maddeler'):
            out.append(f'{i}: maddeler boş')
        for m in k.get('maddeler', []):
            if not m.get('ad') or not m.get('yeni') or bool(m.get('kanun')) != bool(m.get('no')):
                out.append(f'{i}: maddede ad ve yeni zorunlu; kanun ile no birlikte yazılır')
        if not k.get('kaynak', '').startswith('https://'):
            out.append(f'{i}: kaynak https:// ile başlamalı')
    return out


if __name__ == '__main__':
    h = hatalar(json.load(open(YOL, encoding='utf-8')))
    if h:
        raise SystemExit('\n'.join(h))
    print('tamam')
