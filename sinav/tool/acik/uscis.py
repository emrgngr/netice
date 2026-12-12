#!/usr/bin/env python3
"""ABD vatandaşlık sınavı (USCIS 2025 Civics Test, Form M-1778) sorularını Netice Sınav dersine çevirir.

  python3 tool/acik/uscis.py <uscis-2025-128.json>

Kaynak: USCIS "2025 Civics Test: 128 Civics Questions and Answers" (M-1778, 09/25), ABD federal
hükümet eseri, kamu malı (17 U.S.C. § 105). Makine okunur kopya: github.com/ByKite/uscis-civics-test-dataset
(CC0, data/json/uscis-2025-128.json); uscis.gov otomatik indirmeyi engellediği için bu kopya kullanılır.
Uyarlama: açık uçlu sorular 5 şıklı soruya çevrildi; doğru şık resmî kabul edilen cevaplardan biri,
4 çeldirici tool/acik/uscis_celdirici.json dosyasında elle yazıldı. Kişiye/eyalete göre değişen 4 soru
(23, 29, 61, 62) alınmadı. Açıklamada resmî listedeki bütün kabul edilen cevaplar yazar.
"""
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.join(HERE, '..', '..')
KAYNAK = 'USCIS 2025 Civics Test (Form M-1778), kamu malı'
GUNCEL = 'December 2026'
COK = {'10', '48', '65', '67', '69', '126'}  # birden çok öğe isteyen sorular


def main(src):
    d = json.load(open(src, encoding='utf-8'))
    cel = json.load(open(os.path.join(HERE, 'uscis_celdirici.json'), encoding='utf-8'))
    meta = json.load(open(os.path.join(HERE, 'uscis_konular.json'), encoding='utf-8'))
    topics = {'civics_government': [], 'civics_history': []}
    for q in d['questions']:
        n = str(q['number'])
        if n not in cel:
            continue
        right, dis = cel[n][0], cel[n][1]
        text = cel[n][2] if len(cel[n]) > 2 else q['question']
        acc = '; '.join(q['acceptedAnswers'])
        e = f'Accepted answers on the official USCIS list (question {n}): {acc}.'
        if q.get('dynamicField'):
            e += f' This answer changes with elections and appointments; it is correct as of {GUNCEL}. Check uscis.gov/citizenship/testupdates before your interview.'
        if q['is6520Exempt']:
            e += ' This question is on the special 65/20 list (applicants aged 65 or older with 20 or more years as a permanent resident).'
        if text != q['question']:
            e += f' Official wording: "{q["question"]}"'
        lvl = 1 if q['is6520Exempt'] else 3 if n in COK else 2
        tid = 'civics_government' if q['category'] == 'AMERICAN GOVERNMENT' else 'civics_history'
        topics[tid].append({'q': text, 'o': [right] + dis, 'a': 0, 'e': e, 'l': lvl,
                            'k': f'USCIS 2025 Civics Test, question {n} (Form M-1778), public domain'})
    out = {'id': 'us_civics', 'name': 'U.S. Citizenship Test: Civics (USCIS)', 'color': '0xFF1E3A8A', 'topics': []}
    for tid, qs in topics.items():
        t = dict(meta[tid])
        t.update({'id': tid, 'kaynak': KAYNAK, 'questions': qs})
        out['topics'].append(t)
    json.dump(out, open(os.path.join(ROOT, 'content', 'kaynak', 'us_civics.json'), 'w', encoding='utf-8'),
              ensure_ascii=False, indent=1)
    print({k: len(v) for k, v in topics.items()})


if __name__ == '__main__':
    main(sys.argv[1])
