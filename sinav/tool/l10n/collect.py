#!/usr/bin/env python3
"""Koddaki tr('...') çağrılarını toplar: tool/l10n/_kaynak.json (sinav/ içinde çalıştırılır).
--tohum: Netice'nin çevirilerinde (../l10n/<dil>.json) aynı Türkçe metin varsa
assets/l10n/<dil>.json'a eksik olarak ekler (reklam paneli gibi ortak metinler)."""
import glob, json, os, re, sys
sys.path.insert(0, os.path.dirname(__file__))
from wrap import scan, evaluate  # noqa: E402

LANGS = ['en', 'az', 'de', 'ar', 'es', 'ru', 'it', 'fr', 'zh', 'ja', 'pt', 'hi', 'id', 'ko']

keys = set()
for f in glob.glob('lib/**/*.dart', recursive=True):
    s = open(f, encoding='utf-8').read()
    for st, en, raw, isr, q in scan(s):
        if isr or not re.search(r'\btr\(\s*$', s[max(0, st - 200):st]):
            continue
        v, _ = evaluate(raw[len(q):-len(q)], q)
        keys.add(v)
    # Başka bir metnin içinde (${tr('...')}) geçen çağrılar.
    for m in re.finditer(r"\$\{tr\('((?:[^'\\$]|\\.)*)'", s):
        keys.add(m.group(1).replace("\\'", "'"))
# Değişkenden çevrilen metinler (ör. podcast uzunluk adları).
keys |= set(json.load(open('tool/l10n/ek.json', encoding='utf-8')))
json.dump(sorted(keys), open('tool/l10n/_kaynak.json', 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
print(len(keys), 'metin')

if '--tohum' in sys.argv:
    os.makedirs('assets/l10n', exist_ok=True)
    for lang in LANGS:
        p = f'assets/l10n/{lang}.json'
        own = json.load(open(p, encoding='utf-8')) if os.path.exists(p) else {}
        net = f'../l10n/{lang}.json'
        seed = json.load(open(net, encoding='utf-8')) if os.path.exists(net) else {}
        added = 0
        for k in sorted(keys):
            if k not in own and k in seed:
                own[k] = seed[k]
                added += 1
        # Koddan kalkan metinler silinir.
        own = {k: v for k, v in sorted(own.items()) if k in keys}
        json.dump(own, open(p, 'w', encoding='utf-8'), ensure_ascii=False, indent=0)
        print(lang, len(own), f'(+{added} Netice\'den)', 'eksik', len(keys) - len(own))
