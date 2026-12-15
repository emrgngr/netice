#!/usr/bin/env python3
"""Arama kutusundaki otomatik tamamlama önerileri: assets/arama/oneriler.tsv

İçerikteki (sorular, şıklar, hap bilgiler, "Sınavda çıkar", özet başlıkları) en sık
geçen kelime ve ifadeleri (1–4 kelime) sayar; konu adları, ders adları ve hap
bilgi soruları da öneri olur. Uygulama kullanıcı yazmaya başlayınca bu listeden
en sık geçenleri ve kullanıcının kendi aramalarını önerir (lib/core/search_suggest.dart).

  cd sinav && python3 tool/arama/oneriler.py

Satır biçimi: ifade<TAB>sıklık<TAB>tür (k: konu, d: ders, h: hap bilgi sorusu, i: sık geçen ifade)
İçerik değişince (uret.py'den sonra) yeniden çalıştırılır; sinav-surum derlemesi de çalıştırır.
"""
import collections
import glob
import json
import math
import os
import re

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..')
SRC = os.path.join(ROOT, 'content', 'kaynak')
OUT = os.path.join(ROOT, 'assets', 'arama', 'oneriler.tsv')

# Yabancı dil cümle havuzları ve İngilizce sınav dersleri: Türkçe ifade sayımına girmez
# (konu adları yine öneri olur).
ATLA = re.compile(r'^(ceviri_|tatoeba_|gutenberg_)')
EN = {'sat_math', 'sat_rw', 'gre_verbal', 'gmat', 'quant', 'ielts', 'toefl', 'gsm8k', 'us_civics', 'grammar',
      'vocabulary', 'reading', 'deutsch'}

STOP = set('''
a acaba ait aittir ama ancak aracılığıyla arasında artık aslında aşağıda aşağıdaki aşağıdakilerden aşağıdakilerin
bazı belirli belirtilen beri bile bir biri birinin birisi birkaç bu buna bunda bundan bunlar bunları bunların bunu
bunun burada böyle bütün da daha dahil de değil değildir diye diğer doğru doğrudur durumda durumunda e en fakat
gibi göre hakkında hangi hangileri hangileridir hangisi hangisidir hangisinde hangisine hangisini hem henüz her
herhangi hiç i ii iii iv ile ilgili ise itibaren için ilk ki kadar kendi kendisi mi mı mu mü ne neden nedir o olan
olarak olduğu olduğunu olmak olmaz olsa olur olup on ona ondan onlar onu onun sadece sonra sonucu şu şunlardan
şöyle tarafından tek tüm ve veya verilen verilmiştir ya yalnız yalnızca yanlış yanlıştır yapılan yer yerine
yukarıda yukarıdaki zaman öncül öncüllerden söz konusu ifadelerden ifadelerinden bilgilerden yargılardan
seçeneklerden cümlelerden cümlelerinden durumlardan örneklerden açıklamalardan eşleştirmelerden şıklardan
the of and or to in a an is are was be for on with by as at from that this which what who
'''.split())

# Soru kalıbı sözcükleri: içinde geçen ifade öneri olmaz ("... aşağıdakilerden hangisini ifade").
BAN = set('aşağıdakilerden aşağıdakilerin aşağıdaki yukarıdaki yukarıda hangisi hangisidir hangisini hangisine hangisinde '
          'hangileri hangileridir verilenlerden verilen verilmiştir'.split())

WORD = re.compile(r"[0-9A-Za-zÇĞİÖŞÜÂÎÛçğıöşüâîûÀ-ÖØ-öø-ÿĀ-žƏə]+(?:['’][A-Za-zçğıöşüÇĞİÖŞÜ]+)?")


def low(w):
    return w.replace('İ', 'i').replace('I', 'ı').lower()


def tokens(text):
    return [m.group(0) for m in WORD.finditer(text)]


def ok_word(w):
    lw = low(w)
    if lw in STOP:
        return False
    if len(lw) < 3 and not lw.isdigit():
        return False
    if lw.isdigit() and len(lw) < 3:
        return False
    return True


def main():
    df = collections.Counter()  # küçük harfli ifade -> kaç metinde geçti
    forms = collections.defaultdict(collections.Counter)  # yazılış biçimleri
    special = {}  # ifade -> (tür, ağırlık)

    def add_special(text, kind, weight):
        text = re.sub(r'\s+', ' ', text).strip()
        if not text or len(text) > 80:
            return
        k = low(text)
        old = special.get(k)
        if old is None or old[2] < weight:
            special[k] = (text, kind, weight)

    def count(text):
        toks = tokens(text)
        seen = set()
        for n in (1, 2, 3, 4):
            for i in range(len(toks) - n + 1):
                g = toks[i:i + n]
                if not ok_word(g[0]) or not ok_word(g[-1]):
                    continue
                if n > 1 and any(low(x) in BAN for x in g):
                    continue
                if n == 1 and g[0].isdigit():
                    continue
                k = ' '.join(low(x) for x in g)
                if k in seen:
                    continue
                seen.add(k)
                df[k] += 1
                # Cümle başı büyük harf yazılışı sayılmaz (özel adlar büyük kalsın).
                if i > 0 or g[0][:1].islower() or n > 1:
                    forms[k][' '.join(g)] += 1

    for path in sorted(glob.glob(os.path.join(SRC, '*.json'))):
        d = json.load(open(path, encoding='utf-8'))
        sid = d['id']
        add_special(d['name'], 'd', 60)
        for t in d['topics']:
            nq = len(t.get('questions', []))
            add_special(t['title'], 'k', 40 + min(nq, 1000) / 50)
            for h in t.get('haps', []):
                f = h.get('f', '')
                if 8 <= len(f) <= 70:
                    add_special(f, 'h', 8 + (6 if h.get('hot') else 0))
            if ATLA.match(sid) or sid in EN:
                continue
            for h in t.get('haps', []):
                count(h.get('f', '') + ' . ' + h.get('b', ''))
            for m in t.get('mustKnow', []):
                count(m)
            for part in t.get('summary', []):
                count(part[0])
            for q in t.get('questions', []):
                count(q.get('q', ''))
                for o in q.get('o', []):
                    count(o)

    rows = []
    for k, (text, kind, w) in special.items():
        rows.append((text, w + math.log1p(df.get(k, 0)) * 6, kind))
    taken = set(special)
    limits = {1: 12, 2: 6, 3: 5, 4: 5}
    for k, n in df.items():
        if k in taken:
            continue
        words = k.count(' ') + 1
        if n < limits[words]:
            continue
        f = forms[k].most_common(1)[0][0] if forms[k] else k
        # Uzun ifadeler daha anlamlı: aynı sıklıkta biraz önde.
        score = math.log1p(n) * 6 + words * 2
        # Çekim ekli tek kelime ("gözaltına", "ifadesinin") kökünden daha az sıksa geride kalır.
        if words == 1:
            for cut in range(3, len(k)):
                root = k[:cut]
                if len(k) - cut <= 6 and df.get(root, 0) > n:
                    score *= .8
                    break
        rows.append((f, score, 'i'))
    # Bir ifadenin daha uzun bir öneri içinde aynı sıklıkla geçen parçaları elenmez:
    # kullanıcı kısa ifadeyi de yazabilir. Sınır: en sık 40.000 ifade.
    rows.sort(key=lambda r: -r[1])
    rows = rows[:40000]
    os.makedirs(os.path.dirname(OUT), exist_ok=True)
    with open(OUT, 'w', encoding='utf-8') as fp:
        for text, score, kind in rows:
            fp.write('%s\t%d\t%s\n' % (text.replace('\t', ' '), round(score * 10), kind))
    kinds = collections.Counter(r[2] for r in rows)
    print(len(rows), 'öneri', dict(kinds), '%.0f KB' % (os.path.getsize(OUT) / 1024))


if __name__ == '__main__':
    main()
