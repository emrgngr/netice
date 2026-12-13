#!/usr/bin/env python3
"""Mağazalardaki yayımlanmış sürümleri bulup surum/surum.json dosyasını günceller.

"Mağaza sürümünü denetle" iş akışı (surum-denetle.yml) bunu birkaç saatte bir
çalıştırır; böylece mağaza yeni sürümü onaylayıp yayımlayınca uygulamadaki
"Yeni sürüm hazır" kartı kendiliğinden çıkar, elle duyuru gerekmez.

Kaynaklar:
  * iPhone/iPad: App Store arama servisi (itunes.apple.com/lookup)
  * Mac: aynı servis, Mac yazılımı olarak
  * Windows: Microsoft Store ürün kataloğu (Store kimliği biliniyorsa)
  * Android: Google Play'in kendi güncelleme denetimi cihazda yapılır
    (in_app_update); burada yalnız elle duyurulan sürüm korunur.

Yenilik maddeleri lib/core/updates.dart içindeki releaseNotes() listesinden,
çevirileri l10n/<dil>.json dosyalarından alınır; eski sürümdeki uygulama
yeni sürümün yeniliklerini bu dosyadan okur.

Kullanım: surum_denetle.py <depo kökü> <surum.json yolu> [--uygulama sinav]
--uygulama sinav: Netice Sınav için (com.netice.sinav, sinav/ klasörü,
surum/sinav.json). Windows için Store kimliği SINAV_MS_STORE_ID değişkeninden.
Sürüm yalnız ileri gider; mağazadan okunamayan platform olduğu gibi kalır.
"""
import json
import os
import re
import sys
import urllib.request

APP_ID = '6838423827'
BUNDLE_ID = 'com.netice.netice'
# Netice Sınav ise main() bunları değiştirir.
SINAV = False
UA = {'User-Agent': 'Mozilla/5.0 (surum-denetle)'}


def get_json(url):
    req = urllib.request.Request(url, headers=UA)
    with urllib.request.urlopen(req, timeout=20) as r:
        return json.loads(r.read().decode('utf-8'))


def norm(v):
    """'1.0.3.0' → '1.0.3'; geçersizse None."""
    if not isinstance(v, str):
        return None
    m = re.match(r'^\s*(\d+)(?:\.(\d+))?(?:\.(\d+))?', v)
    if not m:
        return None
    return '.'.join(p or '0' for p in m.groups())


def cmp(a, b):
    pa = [int(x) for x in a.split('.')]
    pb = [int(x) for x in b.split('.')]
    return (pa > pb) - (pa < pb)


def apple(entity=None):
    for country in ('tr', 'us'):
        q = f'https://itunes.apple.com/lookup?bundleId={BUNDLE_ID}&country={country}'
        if entity:
            q += f'&entity={entity}'
        try:
            res = get_json(q).get('results', [])
        except Exception as e:  # ağ hatası: bu platform atlanır
            print(f'App Store ({entity or "ios"}, {country}): {e}')
            continue
        for r in res:
            kind = r.get('kind', '')
            if entity == 'macSoftware' and kind != 'mac-software':
                continue
            if entity is None and kind == 'mac-software':
                continue
            v = norm(r.get('version'))
            if v:
                return v
    return None


def ms_store_id(root):
    sid = os.environ.get('SINAV_MS_STORE_ID' if SINAV else 'MS_STORE_ID', '').strip()
    if sid:
        return sid
    if SINAV:
        return None
    try:
        legal = open(os.path.join(root, 'lib/core/legal.dart'), encoding='utf-8').read()
    except OSError:
        return None
    m = re.search(r"msStoreUrl\s*=\s*'[^']*?/(9[A-Z0-9]{11})", legal)
    return m.group(1) if m else None


def windows(root):
    sid = ms_store_id(root)
    if not sid:
        print('Windows: Microsoft Store kimliği yok, atlandı')
        return None
    try:
        j = get_json(f'https://displaycatalog.mp.microsoft.com/v7.0/products?bigIds={sid}&market=TR&languages=tr-TR')
    except Exception as e:
        print(f'Windows: {e}')
        return None
    best = None
    for p in j.get('Products', []):
        for s in p.get('DisplaySkuAvailabilities', []):
            for pk in (s.get('Sku', {}).get('Properties', {}) or {}).get('Packages', []) or []:
                name = pk.get('PackageFullName', '')
                m = re.search(r'_(\d+\.\d+\.\d+)(?:\.\d+)?_', name)
                if m and (best is None or cmp(m.group(1), best) > 0):
                    best = m.group(1)
    return best


def dart_str(s):
    return s.replace("\\'", "'").replace('\\n', '\n').replace('\\\\', '\\')


def release_notes(root):
    """updates.dart → [(sürüm, [(metin, [platform…])])]."""
    rel = 'sinav/lib/core/updates.dart' if SINAV else 'lib/core/updates.dart'
    src = open(os.path.join(root, rel), encoding='utf-8').read()
    body = src[src.index('List<ReleaseNote> releaseNotes()'):]
    body = body[:body.index('];\n')]
    out = []
    parts = re.split(r"ReleaseNote\('([^']+)'", body)[1:]
    for ver, chunk in zip(parts[0::2], parts[1::2]):
        items = []
        for m in re.finditer(r"ReleaseItem\(tr\('((?:[^'\\]|\\.)*)'\)(?:\s*,\s*\{([^}]*)\})?", chunk):
            plats = re.findall(r"'(\w+)'", m.group(2) or '')
            items.append((dart_str(m.group(1)), plats))
        out.append((ver, items))
    return out


def translations(root):
    d = os.path.join(root, 'sinav/assets/l10n' if SINAV else 'l10n')
    out = {}
    for f in sorted(os.listdir(d)):
        if f.endswith('.json') and not f.startswith('_'):
            try:
                out[f[:-5]] = json.load(open(os.path.join(d, f), encoding='utf-8'))
            except Exception:
                pass
    return out


def main():
    global SINAV, BUNDLE_ID
    args = sys.argv[1:]
    if '--uygulama' in args:
        i = args.index('--uygulama')
        if args[i + 1] == 'sinav':
            SINAV, BUNDLE_ID = True, 'com.netice.sinav'
        del args[i:i + 2]
    root, path = args[0], args[1]
    try:
        data = json.load(open(path, encoding='utf-8'))
    except (OSError, ValueError):
        data = {}

    found = {'ios': apple(), 'macos': apple('macSoftware'), 'windows': windows(root)}
    for k, v in found.items():
        print(f'{k}: mağazada {v or "-"} (kayıtlı {data.get(k) or "-"})')
        if v and (not norm(data.get(k)) or cmp(v, norm(data[k])) > 0):
            data[k] = v

    langs = translations(root)
    notes = {}
    for ver, items in release_notes(root):
        notes[ver] = [
            {'p': plats, 'tr': text, **{l: t[text] for l, t in langs.items() if t.get(text)}}
            for text, plats in items
        ]
    data['notlar'] = notes

    os.makedirs(os.path.dirname(path) or '.', exist_ok=True)
    with open(path, 'w', encoding='utf-8') as f:
        json.dump(data, f, ensure_ascii=False, indent=1, sort_keys=True)
    print(json.dumps({k: v for k, v in data.items() if k != 'notlar'}, indent=1))


if __name__ == '__main__':
    main()
