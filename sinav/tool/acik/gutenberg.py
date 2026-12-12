#!/usr/bin/env python3
"""Project Gutenberg'deki kamu malı eserlerden okuma parçası soruları üretir.

  python3 tool/acik/gutenberg.py <metin_klasörü>

Metin klasöründe her kitap <numara>.txt adıyla bulunur
(https://www.gutenberg.org/cache/epub/<numara>/pg<numara>.txt).
Parçalar ve sorular: tool/acik/gutenberg_parcalar.json (parça metni kitaptan AYNEN alınır:
başlangıç ifadesi + paragraf sayısı, isteğe bağlı bitiş ifadesi; dipnot işaretleri [66] silinir).
Sorular ve konu anlatımları Netice Sınav'ın özgün yazımıdır; eserlerin kendisi kamu malıdır
(yazarlar 1925'ten önce ölmüştür). Project Gutenberg lisans metni ve marka kullanılmaz;
kaynak satırında yalnız e-kitap numarası anılır.

Çıktı: content/kaynak/gutenberg_<dil>.json ve assets/anlatim/<konu>.md
"""
import json
import os
import random
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.join(HERE, '..', '..')


def paragraphs(d, book):
    t = open(os.path.join(d, f'{book}.txt'), encoding='utf-8-sig').read().replace('\r', '')
    s, e = t.find('*** START'), t.find('*** END')
    t = t[t.find('\n', s) + 1:e]
    ps = [re.sub(r'\s+', ' ', p).strip() for p in t.split('\n\n')]
    return [p for p in ps if p and not re.match(r'^\[\d+\]', p)]


def passage(d, spec):
    ps = paragraphs(d, spec['book'])
    i = next(i for i, p in enumerate(ps) if spec['start'] in p)
    part = ps[i:i + spec['n']]
    if i and spec['start'] not in part[0][:len(spec['start']) + 5]:
        part[0] = part[0][part[0].index(spec['start']):]
    part = [p for p in part if not any(o in p for o in spec.get('omit', []))]
    text = '\n\n'.join(part)
    if spec.get('end'):
        k = text.index(spec['end'])
        text = text[:k + len(spec['end'])]
    text = re.sub(r'\[\d+\]', '', text)
    text = re.sub(r'(?<!_)_(\w[^_]*?)_(?!_)', r'\1', text)  # _vurgu_ → düz
    text = text.replace('--', '—').replace(' — ', ' — ')
    return text.strip()


def main(d):
    spec = json.load(open(os.path.join(HERE, 'gutenberg_parcalar.json'), encoding='utf-8'))
    meta = json.load(open(os.path.join(HERE, 'gutenberg_konular.json'), encoding='utf-8'))
    books = spec['libros']
    topics = {}
    for p in spec['parcalar']:
        tid = p['topic']
        lang = meta[tid]['lang']
        L = meta['_dil'][lang]
        author, title, year, part = books[p['book']]
        text = passage(d, p)
        cite = f'{author}, {title} ({year})'
        src = f'{cite}, {part}; {L["pd"]}; Project Gutenberg #{p["book"]}'
        entry = {'text': text, 'cite': cite, 'questions': []}
        for q in p['questions']:
            entry['questions'].append({
                'q': f'{L["intro"]}\n\n{text}\n\n— {cite}\n\n{q["q"]}',
                'o': q['o'], 'a': 0, 'e': q['e'], 'l': q['l'], 'k': src, '_soru': q['q']})
        topics.setdefault(tid, []).append(entry)

    by_subject = {}
    for tid, entries in topics.items():
        m = meta[tid]
        by_subject.setdefault(m['ders'], []).append((tid, entries))
    for sid, lst in by_subject.items():
        m0 = meta[lst[0][0]]
        out = {'id': sid, 'name': m0['ders_adi'], 'color': m0['renk'], 'topics': []}
        for tid, entries in lst:
            m = meta[tid]
            qs = [{k: v for k, v in q.items() if k != '_soru'} for e in entries for q in e['questions']]
            out['topics'].append({'id': tid, 'title': m['title'], 'minutes': 8, 'kaynak': m['kaynak'],
                                  'summary': m['summary'], 'mustKnow': m['mustKnow'],
                                  'haps': [dict(h, id=f'h_{tid}_{i + 1}', **({'hot': True} if i < 2 else {}))
                                           for i, h in enumerate(m['haps'])],
                                  'questions': qs})
            lesson(tid, m, meta['_dil'][m['lang']], entries)
        json.dump(out, open(os.path.join(ROOT, 'content', 'kaynak', sid + '.json'), 'w', encoding='utf-8'),
                  ensure_ascii=False, indent=1)
        print(sid, {t: sum(len(e['questions']) for e in en) for t, en in lst})


def lesson(tid, m, L, entries):
    A = m['anlatim']
    out = [':::bilgi ' + L['bilgi_baslik']] + ['- ' + x for x in A['bilgi']] + [':::', '']
    n = 0
    for sec in A['bolumler']:
        n += 1
        out += [f'## {n}. {sec["baslik"]}', '']
        for b in sec['govde']:
            if isinstance(b, list):  # tablo
                out += ['| ' + ' | '.join(b[0]) + ' |', '|' + '---|' * len(b[0])]
                out += ['| ' + ' | '.join(r) + ' |' for r in b[1:]] + ['']
            elif b.startswith(':::'):
                head, body = b.split('|', 1)
                out += [head, body, ':::', '']
            else:
                out += [b, '']
        if sec.get('ornekler'):
            rng = random.Random(tid)
            shown = {}
            for i in range(6):
                e = entries[i % len(entries)]
                q = e['questions'][(i // len(entries)) % len(e['questions'])]
                o = list(q['o'])
                right = o[0]
                rng.shuffle(o)
                letter = 'ABCDE'[o.index(right)]
                out += [f':::ornek {L["ornek"]} {i + 1} — {L["ornek_tur"]}']
                if id(e) in shown:
                    out += [L['ayni_parca'].replace('{N}', str(shown[id(e)])), '']
                else:
                    shown[id(e)] = i + 1
                    out += [e['text'], '', f'— {e["cite"]}', '']
                out += [q['_soru'], '']
                out += [f'{"ABCDE"[j]}) {x}' for j, x in enumerate(o)]
                out += ['---', L['dogru'].replace('{H}', letter) + ' ' + q['e'], ':::', '']
    out += [':::akilda ' + L['akilda']] + ['- ' + x for x in A['akilda']] + [':::', '']
    out += [':::dayanak ' + L['dayanak_baslik'], A['dayanak'], ':::', '']
    open(os.path.join(ROOT, 'assets', 'anlatim', tid + '.md'), 'w', encoding='utf-8').write('\n'.join(out))


if __name__ == '__main__':
    main(sys.argv[1])
