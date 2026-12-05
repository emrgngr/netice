"""Ek soru/hap paketleri: content/ek/<ad>.json → content/kaynak/<ders>.json

Biçim: {"<konu kimliği>": {"questions": [{"q","o":[5 şık],"a","e","l"?,"sabit"?}], "haps": [{"f","b","hot"?}]}}
Kimlik verme: sorular konunun sonuna eklenir, kimlikleri uret.py sıraya göre verir.

python3 tool/icerik/ek.py denetle content/ek/x.json   → yalnız denetler
python3 tool/icerik/ek.py birlestir                     → tüm ek dosyalarını kaynağa ekler ve siler
"""
import glob
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import uret  # noqa: E402

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..')
SRC = os.path.join(ROOT, 'content', 'kaynak')
EK = os.path.join(ROOT, 'content', 'ek')


def load_src():
    subjects = {}
    for p in sorted(glob.glob(os.path.join(SRC, '*.json'))):
        subjects[p] = json.load(open(p, encoding='utf-8'))
    return subjects


def topic_index(subjects):
    idx = {}
    for p, d in subjects.items():
        for t in d['topics']:
            idx[t['id']] = (p, t)
    return idx


def existing_texts(subjects):
    return {q['q'].strip().lower() for d in subjects.values() for t in d['topics'] for q in t.get('questions', [])}


def check(path, subjects, texts):
    errs = []
    idx = topic_index(subjects)
    try:
        d = json.load(open(path, encoding='utf-8'))
    except Exception as e:  # noqa
        return ['%s: JSON okunamadı: %s' % (path, e)], 0
    n = 0
    for tid, body in d.items():
        if tid not in idx:
            errs.append('bilinmeyen konu: %s' % tid)
            continue
        for i, q in enumerate(body.get('questions', [])):
            where = '%s soru %d' % (tid, i + 1)
            o = q.get('o', [])
            if not isinstance(q.get('q'), str) or not q['q'].strip():
                errs.append(where + ': soru metni yok')
            if len(o) != 5 or len(set(o)) != 5 or any(not str(x).strip() for x in o):
                errs.append(where + ': tam 5 farklı, boş olmayan şık gerekir')
            if not isinstance(q.get('a'), int) or not 0 <= q['a'] < 5:
                errs.append(where + ': a 0–4 arası olmalı')
            if not str(q.get('e', '')).strip():
                errs.append(where + ': açıklama (e) yok')
            if q.get('l', 2) not in (1, 2, 3):
                errs.append(where + ': l 1, 2 ya da 3 olmalı')
            try:
                uret.warn_numeric(where, q)
            except SystemExit:
                errs.append(where + ': sayısal cevap açıklamayla uyuşmuyor')
            if 'id' in q:
                errs.append(where + ': id verme')
            k = str(q.get('q', '')).strip().lower()
            if k in texts:
                errs.append(where + ': bu soru metni zaten var')
            texts.add(k)
            n += 1
        for i, h in enumerate(body.get('haps', [])):
            if not str(h.get('f', '')).strip() or not str(h.get('b', '')).strip() or 'id' in h:
                errs.append('%s hap %d: f ve b gerekli, id verme' % (tid, i + 1))
    return errs, n


def main():
    cmd = sys.argv[1] if len(sys.argv) > 1 else 'denetle'
    subjects = load_src()
    texts = existing_texts(subjects)
    files = sys.argv[2:] if len(sys.argv) > 2 else sorted(glob.glob(os.path.join(EK, '*.json')))
    total, bad = 0, False
    for f in files:
        errs, n = check(f, subjects, texts)
        total += n
        for e in errs[:40]:
            print('HATA', os.path.basename(f), e)
        bad = bad or bool(errs)
    print('%d dosya, %d yeni soru%s' % (len(files), total, '' if not bad else ' — HATALI'))
    if bad:
        sys.exit(1)
    if cmd == 'birlestir':
        idx = topic_index(subjects)
        changed = set()
        for f in files:
            for tid, body in json.load(open(f, encoding='utf-8')).items():
                p, t = idx[tid]
                changed.add(p)
                t.setdefault('questions', []).extend(body.get('questions', []))
                t.setdefault('haps', []).extend(body.get('haps', []))
            os.remove(f)
        for p, d in subjects.items():
            if p not in changed:
                continue
            json.dump(d, open(p, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
        print('birleştirildi')


if __name__ == '__main__':
    main()
