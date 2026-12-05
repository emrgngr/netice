#!/usr/bin/env python3
"""Tek dersi (content/kaynak/<ders>.json) uret.py kurallarına göre denetler, hiçbir dosya yazmaz.

python3 tool/icerik/ders_denetle.py content/kaynak/rehberlik.json [...]

Denetimler: id/ad/renk, konu başlığı-özet, kimlik çakışması (tüm derslerle), tam 5 farklı şık,
cevap 0–4, açıklama dolu, soru metni tüm derslerde tekrar etmiyor, hap ön/arka dolu.
Paralel yazarlar uret.py'yi çalıştırmaz (ortak çıktıları siler); bunu kullanır.
"""
import glob
import json
import os
import sys

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..')


def main(paths):
    paths = [os.path.abspath(p) for p in paths]
    others_ids, others_q = {}, {}
    for p in glob.glob(os.path.join(ROOT, 'content', 'kaynak', '*.json')):
        if os.path.abspath(p) in paths:
            continue
        try:
            d = json.load(open(p, encoding='utf-8'))
        except Exception:  # noqa: BLE001 (başka yazar o an yazıyor olabilir)
            continue
        for t in d.get('topics', []):
            others_ids[t['id']] = d['id']
            for q in t.get('questions', []):
                others_q[q['q'].strip().lower()] = t['id']
    bad = 0
    for p in paths:
        errs = []
        try:
            d = json.load(open(p, encoding='utf-8'))
        except Exception as e:  # noqa: BLE001
            print(f'{p}: JSON okunamadı: {e}')
            bad += 1
            continue
        for k in ('id', 'name', 'color', 'topics'):
            if k not in d:
                errs.append(f'"{k}" yok')
        if not str(d.get('color', '')).startswith('0xFF'):
            errs.append('renk 0xFFRRGGBB olmalı')
        seen_q = {}
        nq = nh = 0
        for t in d.get('topics', []):
            tid = t.get('id', '?')
            if tid in others_ids:
                errs.append(f'{tid}: kimlik başka derste var ({others_ids[tid]})')
            if not t.get('title') or not t.get('summary'):
                errs.append(f'{tid}: başlık/özet yok')
            for part in t.get('summary', []):
                if not (isinstance(part, list) and len(part) == 2 and all(isinstance(x, str) and x.strip() for x in part)):
                    errs.append(f'{tid}: özet parçası ["Başlık","Metin"] olmalı')
                    break
            for h in t.get('haps', []):
                nh += 1
                if not h.get('f', '').strip() or not h.get('b', '').strip():
                    errs.append(f'{tid}: boş hap')
            for i, q in enumerate(t.get('questions', []), 1):
                nq += 1
                o = q.get('o', [])
                if len(o) != 5 or len(set(o)) != 5 or not all(isinstance(x, str) and x.strip() for x in o):
                    errs.append(f'{tid} soru {i}: tam 5 farklı, dolu şık olmalı')
                if not isinstance(q.get('a'), int) or not 0 <= q['a'] < 5:
                    errs.append(f'{tid} soru {i}: cevap 0–4 olmalı')
                if not q.get('e', '').strip() or not q.get('q', '').strip():
                    errs.append(f'{tid} soru {i}: soru/açıklama boş')
                key = q.get('q', '').strip().lower()
                if key in seen_q or key in others_q:
                    errs.append(f'{tid} soru {i}: soru metni tekrar ediyor')
                seen_q[key] = tid
                if q.get('l', 2) not in (1, 2, 3):
                    errs.append(f'{tid} soru {i}: l 1, 2 ya da 3 olmalı')
        name = os.path.basename(p)
        if errs:
            bad += 1
            print(f'{name}: {len(errs)} hata')
            for e in errs[:40]:
                print('  -', e)
        else:
            print(f'{name}: tamam ({len(d["topics"])} konu, {nh} hap, {nq} soru)')
    return 1 if bad else 0


if __name__ == '__main__':
    sys.exit(main(sys.argv[1:]))
