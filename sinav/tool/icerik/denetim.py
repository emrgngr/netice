"""Mevcut soru bankasının denetimi: konu sorularını ayrı dosyaya çıkar, denetçi düzeltsin, geri yaz.

python3 tool/icerik/denetim.py cikar km_tck km_infaz   → content/denetim/<konu>.json
python3 tool/icerik/denetim.py geri                      → düzeltmeleri kaynağa yazar, dosyaları siler

Denetim dosyası: {"ders": "kmev_ceza", "id": "km_tck", "questions": [{"n": 0, "q", "o", "a", "e", "l"?, "k"?}]}
"n" kaynaktaki sıradır, değiştirilmez. Listeden çıkarılan soru kaynakta "sil": true olur (kimlikler kaymaz).
"""
import glob
import json
import os
import sys

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..')
SRC = os.path.join(ROOT, 'content', 'kaynak')
OUT = os.path.join(ROOT, 'content', 'denetim')
FIELDS = ('q', 'o', 'a', 'e', 'l', 'k')


def index():
    idx = {}
    for p in sorted(glob.glob(os.path.join(SRC, '*.json'))):
        d = json.load(open(p, encoding='utf-8'))
        for t in d['topics']:
            idx[t['id']] = os.path.basename(p)[:-5]
    return idx


def cikar(tids):
    os.makedirs(OUT, exist_ok=True)
    idx = index()
    for tid in tids:
        if os.path.exists(os.path.join(OUT, tid + '.json')):
            print(tid, 'zaten çıkarılmış, atlandı (önce geri yazın)')
            continue
        ders = idx[tid]
        d = json.load(open(os.path.join(SRC, ders + '.json'), encoding='utf-8'))
        t = next(t for t in d['topics'] if t['id'] == tid)
        qs = [dict({'n': i}, **{k: q[k] for k in FIELDS if k in q}) for i, q in enumerate(t['questions']) if not q.get('sil')]
        json.dump({'ders': ders, 'id': tid, 'questions': qs}, open(os.path.join(OUT, tid + '.json'), 'w', encoding='utf-8'),
                  ensure_ascii=False, indent=1)
        print(tid, len(qs))


def check(q, where):
    o = q.get('o', [])
    if not isinstance(q.get('q'), str) or not q['q'].strip():
        return where + ': soru metni yok'
    if len(o) != 5 or len(set(o)) != 5 or any(not str(x).strip() for x in o):
        return where + ': tam 5 farklı şık gerekir'
    if not isinstance(q.get('a'), int) or not 0 <= q['a'] < 5:
        return where + ': cevap 0–4 olmalı'
    if not str(q.get('e', '')).strip():
        return where + ': açıklama yok'
    return None


def geri(yalniz_denetle=False):
    files = sorted(glob.glob(os.path.join(OUT, '*.json')))
    errs, by_ders = [], {}
    for f in files:
        try:
            d = json.load(open(f, encoding='utf-8'))
        except Exception as e:  # noqa
            errs.append('%s: JSON okunamadı: %s' % (f, e))
            continue
        seen = set()
        for q in d['questions']:
            if q.get('n') in seen:
                errs.append('%s: n=%s iki kez' % (f, q.get('n')))
            seen.add(q.get('n'))
            e = check(q, '%s n=%s' % (d['id'], q.get('n')))
            if e:
                errs.append(e)
        by_ders.setdefault(d['ders'], []).append((f, d))
    if errs:
        print('\n'.join(errs))
        sys.exit(1)
    if yalniz_denetle:
        print(len(files), 'dosya hatasız')
        return
    for ders, items in by_ders.items():
        p = os.path.join(SRC, ders + '.json')
        src = json.load(open(p, encoding='utf-8'))
        for f, d in items:
            t = next(t for t in src['topics'] if t['id'] == d['id'])
            new = {q['n']: q for q in d['questions']}
            ch = sil = 0
            for i, q in enumerate(t['questions']):
                if q.get('sil'):
                    continue
                if i not in new:
                    q['sil'] = True
                    sil += 1
                    continue
                n = new[i]
                for k in FIELDS:
                    if k in n:
                        if q.get(k) != n[k]:
                            q[k] = n[k]
                            ch += 1
                    elif k in q and k in ('k',):
                        del q[k]
            print('%s: %d alan değişti, %d silindi' % (d['id'], ch, sil))
        json.dump(src, open(p, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
    for f, _ in [x for v in by_ders.values() for x in v]:
        os.remove(f)


if __name__ == '__main__':
    cmd = sys.argv[1] if len(sys.argv) > 1 else ''
    if cmd == 'cikar':
        cikar(sys.argv[2:])
    elif cmd == 'geri':
        geri()
    elif cmd == 'denetle':
        geri(True)
    else:
        print(__doc__)
