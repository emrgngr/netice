#!/usr/bin/env python3
"""content/yeni/<konu_id>.json dosyalarını (tek konulu ders biçimi, bkz. KONU_HARITASI_BRIEF.md)
content/kaynak/<ders>.json'a ekler ve yeni dosyayı siler. Ders yoksa oluşturur.

python3 tool/icerik/yeni_birlestir.py [konu_id ...]   (boşsa content/yeni altındakilerin hepsi)
Konular dosya adı sırasıyla değil, verilen sırayla eklenir; ardından sayisal.py && uret.py çalıştırılır.
"""
import glob
import json
import os
import sys

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..')
YENI = os.path.join(ROOT, 'content', 'yeni')
SRC = os.path.join(ROOT, 'content', 'kaynak')

ids = sys.argv[1:] or sorted(os.path.basename(p)[:-5] for p in glob.glob(os.path.join(YENI, '*.json')))
for tid in ids:
    p = os.path.join(YENI, tid + '.json')
    y = json.load(open(p, encoding='utf-8'))
    dp = os.path.join(SRC, y['id'] + '.json')
    if os.path.exists(dp):
        d = json.load(open(dp, encoding='utf-8'))
    else:
        d = {'id': y['id'], 'name': y['name'], 'color': y['color'], 'topics': []}
    have = {t['id'] for t in d['topics']}
    for t in y['topics']:
        if t['id'] in have:
            sys.exit(f'{t["id"]} zaten {y["id"]} dersinde var')
        d['topics'].append(t)
    with open(dp, 'w', encoding='utf-8') as f:
        json.dump(d, f, ensure_ascii=False, indent=1)
        f.write('\n')
    os.remove(p)
    print(f'{tid} → {y["id"]} ({len(d["topics"])} konu)')
