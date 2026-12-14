#!/usr/bin/env python3
"""Tatoeba (CC BY 2.0 FR) cümle çiftlerinden çeviri soruları üretir.

  python3 tool/acik/tatoeba.py <veri_klasörü>

Veri klasöründe (https://downloads.tatoeba.org/exports/ adresinden indirilir):
  per_language/<dil>/<dil>_sentences_detailed.tsv.bz2  (her dil için)
  per_language/tur/tur-<dil>_links.tsv.bz2 ve per_language/eng/eng-<dil>_links.tsv.bz2
  user_languages.csv (user_languages.tar.bz2 içinden), users_sentences.csv
Hepsi aynı klasöre, adları değiştirilmeden konur.

Çıktı: content/kaynak/ceviri_<ders>.json (Türkçe ↔ hedef dil; YDS/YÖKDİL/YDT),
       content/kaynak/tatoeba_<dil>.json (İngilizce ↔ hedef dil; uluslararası sınavlar),
       assets/anlatim/<konu>.md (çözümlü örnekleri bu sorulardan alınan konu anlatımı).

Seçim: iki cümleden en az biri o dilin anadili konuşanına ait olan, kötü oy almamış,
3–18 kelimelik çiftler (Çince/Japoncada 4–30 karakter) tercih edilir. Çeldiriciler aynı
dil çiftinin başka cümlelerinin çevirileridir: doğru cevaba benzer uzunlukta, ortak kelimesi
olan ama soru cümlesinin aynısı/yakını olmayan cümleler seçilir. Her soruda iki cümlenin
Tatoeba numarası ve katkıcı adı dayanak satırında yazar.
"""
import bz2
import collections
import hashlib
import json
import os
import random
import re
import sys
import unicodedata

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..')
HERE = os.path.dirname(os.path.abspath(__file__))
LISANS = 'CC BY 2.0 FR'
ADRES = 'tatoeba.org'
SINIR = 5000  # ders başına en çok soru (2026-12: 400 → 1000 → 3000 → 5000; eski sorular yerinde kalır)
CJK = {'cmn', 'jpn'}

DILLER = json.load(open(os.path.join(HERE, 'tatoeba_diller.json'), encoding='utf-8'))


def norm(s):
    s = unicodedata.normalize('NFKC', s).lower()
    s = re.sub(r"[\"'’‘“”«»„.,!?;:¡¿()\[\]…—–\-。、！？，：；「」『』]", ' ', s)
    return ' '.join(s.split())


def toks(s, lang):
    n = norm(s)
    if lang in CJK:
        return set(n.replace(' ', ''))
    return set(n.split())


def size(s, lang):
    return len(norm(s).replace(' ', '')) if lang in CJK else len(norm(s).split())


def jac(a, b):
    return len(a & b) / max(1, len(a | b))


def load_sentences(d, lang, need=None):
    out = {}
    p = os.path.join(d, f'{lang}_sentences_detailed.tsv.bz2')
    with bz2.open(p, 'rt', encoding='utf-8') as f:
        for line in f:
            parts = line.rstrip('\n').split('\t')
            if len(parts) < 4:
                continue
            sid = int(parts[0])
            if need is not None and sid not in need:
                continue
            user = parts[3] if parts[3] != '\\N' else ''
            out[sid] = (parts[2].strip(), user)
    return out


def load_links(d, a, b):
    p = os.path.join(d, f'{a}-{b}_links.tsv.bz2')
    pairs = []
    with bz2.open(p, 'rt', encoding='utf-8') as f:
        for line in f:
            x, y = line.split('\t')[:2]
            pairs.append((int(x), int(y)))
    return pairs


def load_meta(d):
    native = collections.defaultdict(set)
    for line in open(os.path.join(d, 'user_languages.csv'), encoding='utf-8'):
        p = line.rstrip('\n').split('\t')
        if len(p) >= 3 and p[1] == '5':
            native[p[0]].add(p[2])
    bad, good = set(), collections.Counter()
    for line in open(os.path.join(d, 'users_sentences.csv'), encoding='utf-8'):
        p = line.split('\t')
        if len(p) > 2:
            if p[2] == '-1':
                bad.add(int(p[1]))
            elif p[2] == '1':
                good[int(p[1])] += 1
    return native, bad, good


def ok_text(s, lang):
    if not s or '\n' in s or len(s) > 160:
        return False
    n = size(s, lang)
    return (4 <= n <= 30) if lang in CJK else (3 <= n <= 18)


def level(s, lang):
    n = size(s, lang)
    if lang in CJK:
        return 1 if n <= 8 else 2 if n <= 15 else 3
    return 1 if n <= 5 else 2 if n <= 9 else 3


def build_pairs(d, pivot, lang, meta, cache):
    """[(L_id, L_text, L_user, P_id, P_text, P_user, puan)] — her L cümlesi için bir çeviri."""
    native, bad, good = meta
    links = load_links(d, pivot, lang)
    if pivot not in cache:
        cache[pivot] = load_sentences(d, pivot)
    P = cache[pivot]
    L = load_sentences(d, lang, {y for _, y in links})
    by_l = collections.defaultdict(list)
    for x, y in links:
        if x in P and y in L:
            by_l[y].append(x)
    items = []
    for lid, pids in by_l.items():
        lt, lu = L[lid]
        if lid in bad or not ok_text(lt, lang):
            continue
        best = None
        for pid in pids:
            pt, pu = P[pid]
            if pid in bad or not ok_text(pt, pivot):
                continue
            sc = (lu in native[lang]) * 2 + (pu in native[pivot]) * 2 + min(2, good[lid]) + min(2, good[pid])
            if best is None or sc > best[-1]:
                best = (lid, lt, lu, pid, pt, pu, sc)
        if best:
            items.append(best)
    # aynı cümlenin yazım farklı kopyalarını ele
    seen, uniq = set(), []
    for it in sorted(items, key=lambda t: (-t[6], t[0])):
        k1, k2 = norm(it[1]), norm(it[4])
        if k1 in seen or k2 in seen:
            continue
        seen.add(k1)
        seen.add(k2)
        uniq.append(it)
    trans = collections.defaultdict(set)  # bir cümlenin bütün çevirileri (normalize)
    for x, y in links:
        if x in P and y in L:
            trans[('L', y)].add(norm(P[x][0]))
            trans[('P', x)].add(norm(L[y][0]))
    return uniq, trans


def pick_distractors(rng, ans, ans_lang, q_src, q_lang, pool, index, forbidden):
    """pool: [(metin, kaynak_metin)] ans_lang dilinde; index: kelime → pool sırası."""
    at = toks(ans, ans_lang)
    qt = toks(q_src, q_lang)
    n = size(ans, ans_lang)
    cand = collections.Counter()
    for w in at:
        for i in index.get(w, ())[:400]:
            cand[i] += 1
    scored = []
    for i, _ in cand.most_common(300):
        t, src = pool[i]
        if norm(t) in forbidden or norm(t) == norm(ans):
            continue
        tt = toks(t, ans_lang)
        j = jac(at, tt)
        if j > 0.6 or jac(qt, toks(src, q_lang)) > 0.5:
            continue
        m = size(t, ans_lang)
        if not (0.6 * n - 1 <= m <= 1.5 * n + 1):
            continue
        scored.append((-j - rng.random() * 0.15, i))
    scored.sort()
    out, used = [], {norm(ans)}
    for _, i in scored:
        t = pool[i][0]
        k = norm(t)
        if k in used or any(jac(toks(t, ans_lang), toks(o, ans_lang)) > 0.7 for o in out):
            continue
        out.append(t)
        used.add(k)
        if len(out) == 4:
            break
    tries = 0
    while len(out) < 4 and tries < 2000:  # yedek: benzer uzunlukta rastgele cümle
        tries += 1
        t, src = pool[rng.randrange(len(pool))]
        k = norm(t)
        if k in used or k in forbidden or jac(qt, toks(src, q_lang)) > 0.5:
            continue
        if abs(size(t, ans_lang) - n) <= max(2, n // 3):
            out.append(t)
            used.add(k)
    return out if len(out) == 4 else None


def ref(lid, lu, pid, pu):
    def one(i, u):
        return f'#{i}' + (f' ({u})' if u else '')
    return f'Tatoeba {one(lid, lu)} ↔ {one(pid, pu)}, {LISANS}'


def make_questions(items, trans, pivot, lang, info, seed):
    rng = random.Random(seed)
    tr_pivot = pivot == 'tur'
    # dengeli seçim: düzey başına eşit pay, yüksek puanlılar önce
    by_lvl = collections.defaultdict(list)
    for it in items:
        by_lvl[level(it[1], lang)].append(it)
    chosen = []
    per = SINIR // 3
    for lv in (1, 2, 3):
        lst = by_lvl[lv]
        lst.sort(key=lambda t: (-t[6], int(hashlib.md5(str(t[0]).encode()).hexdigest(), 16)))
        chosen += lst[:per]
    rest = [it for lv in (1, 2, 3) for it in by_lvl[lv][per:]]
    rest.sort(key=lambda t: (-t[6], t[0]))
    chosen += rest[:max(0, SINIR - len(chosen))]
    chosen.sort(key=lambda t: (level(t[1], lang), t[0]))

    pool_p = [(it[4], it[1]) for it in items]
    pool_l = [(it[1], it[4]) for it in items]

    def index(pool, lg):
        ix = collections.defaultdict(list)
        for i, (t, _) in enumerate(pool):
            for w in toks(t, lg):
                ix[w].append(i)
        return ix
    ix_p, ix_l = index(pool_p, pivot), index(pool_l, lang)
    pname = 'Türkçe' if tr_pivot else 'English'
    lname = info['tr'] if tr_pivot else info['en']
    meaning = {norm(it[1]): it[4] for it in items}
    meaning_l = {norm(it[4]): it[1] for it in items}
    qs = []
    for n, it in enumerate(chosen):
        lid, lt, lu, pid, pt, pu, _ = it
        to_pivot = n % 2 == 0
        if to_pivot:  # hedef dil cümlesi → pivot dilde karşılık
            src, ans = lt, pt
            dis = pick_distractors(rng, pt, pivot, lt, lang, pool_p, ix_p, trans[('L', lid)])
            if tr_pivot:
                q = f'Aşağıdaki cümlenin Türkçe karşılığı hangisidir?\n\n{lt}'
            else:
                q = f'Choose the correct English translation.\n\n{lt}'
        else:  # pivot cümle → hedef dilde karşılık
            src, ans = pt, lt
            dis = pick_distractors(rng, lt, lang, pt, pivot, pool_l, ix_l, trans[('P', pid)])
            if tr_pivot:
                q = f'Aşağıdaki cümlenin {lname} karşılığı hangisidir?\n\n{pt}'
            else:
                q = f'Choose the correct {lname} translation.\n\n{pt}'
        if not dis:
            continue
        if tr_pivot:
            if to_pivot:
                e = f'"{lt}" cümlesinin doğru karşılığı: "{pt}". Diğer şıklar başka {lname} cümlelerinin çevirisidir; anlamı, zamanı ya da öznesi farklıdır.'
            else:
                gl = '; '.join(f'"{x}" = "{meaning.get(norm(x), "?")}"' for x in dis if norm(x) in meaning)
                e = f'"{pt}" cümlesinin {lname} karşılığı: "{lt}". Çeldiricilerin anlamı: {gl}.' if gl else f'"{pt}" cümlesinin {lname} karşılığı: "{lt}".'
        else:
            if to_pivot:
                e = f'"{lt}" means "{pt}". The other options translate different {lname} sentences: the meaning, tense or subject does not match.'
            else:
                gl = '; '.join(f'"{x}" = "{meaning.get(norm(x), "?")}"' for x in dis if norm(x) in meaning)
                e = f'The {lname} for "{pt}" is "{lt}". The distractors mean: {gl}.' if gl else f'The {lname} for "{pt}" is "{lt}".'
        qs.append({'q': q, 'o': [ans] + dis, 'a': 0, 'e': e, 'l': level(lt, lang), 'k': ref(lid, lu, pid, pu)})
    return qs


# ---------------------------------------------------------------- konu anlatımı

def lesson(topic_id, subj_name, info, qs, pivot):
    tr = pivot == 'tur'
    T = json.load(open(os.path.join(HERE, 'tatoeba_anlatim.json'), encoding='utf-8'))['tr' if tr else 'en']
    lname = info['tr'] if tr else info['en']
    notes = info['notlar_tr'] if tr else info['notes_en']
    f = lambda s: s.replace('{DIL}', lname).replace('{ADET}', str(len(qs)))  # noqa: E731
    out = [':::bilgi ' + f(T['bilgi_baslik'])] + ['- ' + f(x) for x in T['bilgi']] + [':::', '']
    out += ['## 1. ' + f(T['s1_baslik']), ''] + [f(p) + '\n' for p in T['s1']]
    out += ['## 2. ' + f(T['s2_baslik']), ''] + [f(p) for p in T['s2_liste']] + ['']
    out += [f(p) + '\n' for p in T['s2']]
    out += [':::dikkat ' + f(T['dikkat1_baslik']), f(T['dikkat1']), ':::', '']
    out += ['## 3. ' + f(T['s3_baslik']), ''] + [p + '\n' for p in notes['paragraflar']]
    out += ['| ' + T['tablo_baslik'][0] + ' | ' + T['tablo_baslik'][1] + ' |', '|---|---|']
    out += ['| ' + a + ' | ' + b + ' |' for a, b in notes['tablo']] + ['']
    out += ['## 4. ' + f(T['s4_baslik']), ''] + [f(p) for p in T['s4_liste']] + [''] + [f(p) + '\n' for p in T['s4']]
    out += [':::dikkat ' + f(T['dikkat2_baslik']), f(T['dikkat2']), ':::', '']
    out += ['## 5. ' + f(T['s5_baslik']), '', f(T['s5']), '']
    rng = random.Random(topic_id)
    ex = [q for q in qs if q['l'] == 1][:4] + [q for q in qs if q['l'] == 2][:3] + [q for q in qs if q['l'] == 3][:3]
    ex += [q for q in qs if q not in ex][:10 - len(ex)]
    for i, q in enumerate(ex, 1):
        o = list(q['o'])
        right = o[0]
        rng.shuffle(o)
        letter = 'ABCDE'[o.index(right)]
        title = q['q'].split('\n\n')
        out += [f':::ornek {T["ornek"]} {i} — {T["ornek_tur"]}', title[0], '', title[1], '']
        out += [f'{"ABCDE"[j]}) {x}' for j, x in enumerate(o)]
        out += ['---', T['dogru'].replace('{H}', letter) + ' ' + q['e'], ':::', '']
    out += ['## 6. ' + f(T['s6_baslik']), '', '| ' + T['ozet_baslik'][0] + ' | ' + T['ozet_baslik'][1] + ' |', '|---|---|']
    out += ['| ' + f(a) + ' | ' + f(b) + ' |' for a, b in T['ozet']] + ['']
    out += [':::akilda ' + f(T['akilda_baslik'])] + ['- ' + f(x) for x in T['akilda']] + [':::', '']
    out += ['## 7. ' + f(T['s7_baslik']), ''] + [f(p) + '\n' for p in T['s7']]
    out += [':::dayanak ' + T['dayanak_baslik'], f(T['dayanak']), ':::', '']
    path = os.path.join(ROOT, 'assets', 'anlatim', topic_id + '.md')
    open(path, 'w', encoding='utf-8').write('\n'.join(out))


def main(d):
    meta = load_meta(d)
    cache = {}
    konular = json.load(open(os.path.join(HERE, 'tatoeba_konular.json'), encoding='utf-8'))
    for code, info in DILLER.items():
        for pivot in ('tur', 'eng'):
            sid = info.get('ders_tr') if pivot == 'tur' else info.get('ders_en')
            if not sid:
                continue
            items, trans = build_pairs(d, pivot, code, meta, cache)
            tid = f'tat_{code}_{"tr" if pivot == "tur" else "en"}'
            qs = make_questions(items, trans, pivot, code, info, tid)
            # Önceki sürümün soruları aynı sırada başta kalır (kimlikler sıraya göre verilir,
            # kullanıcıların ilerleme kayıtları bozulmasın); yeniler sona eklenir.
            old_path = os.path.join(ROOT, 'content', 'kaynak', sid + '.json')
            if os.path.exists(old_path):
                old = [q for t in json.load(open(old_path, encoding='utf-8'))['topics'] for q in t.get('questions', [])]
                seen = {q['q'].strip().lower() for q in old}
                qs = (old + [q for q in qs if q['q'].strip().lower() not in seen])[:max(SINIR, len(old))]
            if pivot == 'tur':
                name = f'{info["tr"]} çeviri (Tatoeba)'
                title = f'{info["tr"]} ↔ Türkçe çeviri cümleleri'
                kaynak = f'Tatoeba ({ADRES}) cümle çiftleri, {LISANS}'
            else:
                name = f'{info["en"]} ↔ English sentences (Tatoeba)'
                title = f'{info["en"]} ↔ English translation sentences'
                kaynak = f'Tatoeba ({ADRES}) sentence pairs, {LISANS}'
            k = konular['tr' if pivot == 'tur' else 'en']
            fill = lambda x: x.replace('{DIL}', info['tr'] if pivot == 'tur' else info['en'])  # noqa: E731
            topic = {'id': tid, 'title': title, 'minutes': 6, 'kaynak': kaynak,
                     'summary': [[fill(a), fill(b)] for a, b in k['summary']],
                     'mustKnow': [fill(x) for x in k['mustKnow']] + info['mustKnow_tr' if pivot == 'tur' else 'mustKnow_en'],
                     'haps': [{'id': f'h_{tid}_{i + 1}', 'f': h[0], 'b': h[1], **({'hot': True} if i < 2 else {})}
                              for i, h in enumerate(info['haps_tr' if pivot == 'tur' else 'haps_en'])],
                     'questions': qs}
            out = {'id': sid, 'name': name, 'color': info['renk'], 'topics': [topic]}
            json.dump(out, open(os.path.join(ROOT, 'content', 'kaynak', sid + '.json'), 'w', encoding='utf-8'),
                      ensure_ascii=False, indent=1)
            lesson(tid, name, info, qs, pivot)
            print(sid, len(items), 'çift →', len(qs), 'soru', flush=True)


if __name__ == '__main__':
    main(sys.argv[1])
