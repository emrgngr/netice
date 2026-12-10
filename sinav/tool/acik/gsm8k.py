#!/usr/bin/env python3
"""GSM8K (OpenAI, MIT lisansı) matematik problemlerini Netice Sınav dersine çevirir.

python3 tool/acik/gsm8k.py <train.jsonl> <test.jsonl>  → content/kaynak/gsm8k.json

Kaynak: https://github.com/openai/grade-school-math (MIT License, Copyright (c) 2021 OpenAI).
Uyarlama: soru metni aynen; çözüm adımlarındaki <<hesap>> notları çıkarıldı; 4 çeldirici
(çözümün ara sonuçları ve yakın değerler) eklendi; şıklar küçükten büyüğe dizildi.
"""
import json, re, sys

def fmt(x):
    x = round(x, 2)
    return str(int(x)) if abs(x - round(x)) < 1e-9 else ('%.2f' % x).rstrip('0').rstrip('.')

def num(s):
    return float(s.replace(',', '').replace('$', ''))

TOPICS = [
    ('gsm_short', 'Word problems: one or two steps', 1, lambda n: n <= 2),
    ('gsm_medium', 'Word problems: three steps', 2, lambda n: n == 3),
    ('gsm_long', 'Word problems: four or more steps', 3, lambda n: n >= 4),
]

def convert(rows):
    topics = {t[0]: [] for t in TOPICS}
    skipped = 0
    for split, i, d in rows:
        ans = d['answer']
        m = re.search(r'####\s*([-0-9.,$]+)\s*$', ans.strip())
        if not m:
            skipped += 1; continue
        try:
            right = num(m.group(1))
        except ValueError:
            skipped += 1; continue
        steps = re.findall(r'<<[^=>]*=([-0-9.,]+)>>', ans)
        mids = []
        for s in steps:
            try:
                v = num(s)
            except ValueError:
                continue
            if abs(v - right) > 1e-9 and v >= 0 and fmt(v) not in mids:
                mids.append(fmt(v))
        cand = list(mids[-3:])
        for v in (right + 1, right - 1, right * 2, right / 2, right * 1.1, right * 0.9, right + 10, right - 10, right + 5, right + 2):
            if v >= 0 and abs(v - right) > 1e-9:
                cand.append(fmt(v))
        opts = []
        for c in cand:
            if c != fmt(right) and c not in opts:
                opts.append(c)
            if len(opts) == 4:
                break
        if len(opts) < 4:
            skipped += 1; continue
        opts.append(fmt(right))
        opts.sort(key=float)
        a = opts.index(fmt(right))
        body = re.sub(r'<<[^>]*>>', '', ans[:m.start()]).strip()
        body = re.sub(r'\s*\n\s*', ' ', body)
        e = f'{body} Answer: {fmt(right)}.'
        n = len(steps)
        tid = next(t[0] for t in TOPICS if t[3](n))
        lvl = next(t[2] for t in TOPICS if t[0] == tid)
        topics[tid].append({"q": re.sub(r"\s+", " ", d["question"]).strip(), 'o': opts, 'a': a, 'e': e, 'l': lvl, 'sabit': True,
                            'k': f'GSM8K ({split} #{i + 1}), OpenAI, MIT lisansı'})
    return topics, skipped

def main(train, test):
    rows = []
    for split, p in (('train', train), ('test', test)):
        for i, line in enumerate(open(p, encoding='utf-8')):
            rows.append((split, i, json.loads(line)))
    topics, skipped = convert(rows)
    meta = json.load(open('tool/acik/gsm8k_konular.json', encoding='utf-8'))
    out = {'id': 'gsm8k', 'name': 'Math Word Problems (GSM8K)', 'color': '0xFF7C2D12', 'topics': []}
    for tid, title, _, _ in TOPICS:
        t = dict(meta[tid])
        t.update({'id': tid, 'title': title, 'kaynak': 'GSM8K (OpenAI, github.com/openai/grade-school-math), MIT lisansı',
                  'questions': topics[tid]})
        out['topics'].append(t)
    json.dump(out, open('content/kaynak/gsm8k.json', 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
    print({k: len(v) for k, v in topics.items()}, 'atlanan', skipped)

if __name__ == '__main__':
    main(*sys.argv[1:3])
