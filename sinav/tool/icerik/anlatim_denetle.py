"""Konu anlatımlarını denetler: python3 tool/icerik/anlatim_denetle.py [konu_kimliği ...]

Kurallar (content/ANLATIM_YAZIM.md): dosya adı bilinen bir konu kimliği, kutular kapalı,
örneklerde çözüm ('---') var, şıklı örneklerde tam 5 şık (A–E), en az 5 örnek, en az 2 dikkat
kutusu, dayanak kutusu, en az 3 '##' bölüm, kelime sınırı (dil derslerinde daha düşük).
Ek olarak konusu olup anlatımı olmayanları listeler.
"""
import glob
import json
import os
import re
import sys

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..')
DIL = {'almanca', 'fransizca', 'arapca', 'rusca', 'japonca', 'portekizce', 'farsca', 'yunanca', 'bulgarca',
       'cince', 'korece', 'hollandaca', 'grammar', 'vocabulary', 'reading',
       'arnavutca', 'bosnakca', 'danimarkaca', 'ermenice', 'gurcuce', 'lehce', 'macarca', 'rumence', 'sirpca', 'ukraynaca',
       # Uluslararası sınav dersleri (içerik sınavın dilinde, bkz. tool/icerik/ULUSLARARASI_BRIEF.md)
       'ielts', 'toefl', 'sat_rw', 'gre_verbal', 'gmat', 'deutsch'}
# Açık kaynak dil dersleri (tool/acik/tatoeba.py, tool/acik/gutenberg.py)
DIL |= {sid for sid in (os.path.basename(p)[:-5] for p in glob.glob(os.path.join(ROOT, 'content', 'kaynak', '*.json')))
        if sid.startswith(('ceviri_', 'tatoeba_', 'gutenberg_', 'u_'))}
# u_*: ülke sınavı dersleri (sınavın dilinde, bkz. tool/icerik/ULKE_BRIEF.md).
KISA = {'motor', 'trafik', 'trafik_adabi', 'ilkyardim'}

topics = {}
# content/yeni/*.json: henüz derse eklenmemiş konu dosyaları (tek konulu ders biçimi, bkz. KONU_HARITASI_BRIEF.md)
for p in glob.glob(os.path.join(ROOT, 'content', 'kaynak', '*.json')) + glob.glob(os.path.join(ROOT, 'content', 'yeni', '*.json')):
    d = json.load(open(p, encoding='utf-8'))
    for t in d['topics']:
        topics[t['id']] = d['id']

want = set(sys.argv[1:])
errors = 0
done = 0
for path in sorted(glob.glob(os.path.join(ROOT, 'assets', 'anlatim', '*.md'))):
    tid = os.path.basename(path)[:-3]
    if want and tid not in want:
        continue
    done += 1
    src = open(path, encoding='utf-8').read()
    errs = []
    if tid not in topics:
        errs.append('bilinmeyen konu kimliği')
    lines = src.split('\n')
    stack = None
    examples = dikkat = dayanak = sections = 0
    opts = []
    has_sol = False
    for n, raw in enumerate(lines, 1):
        t = raw.strip()
        if t.startswith(':::') and len(t) > 3:
            if stack:
                errs.append('%d: kutu kapanmadan yeni kutu' % n)
            kind = t[3:].split(' ')[0]
            if kind not in ('ornek', 'dikkat', 'bilgi', 'akilda', 'dayanak'):
                errs.append('%d: bilinmeyen kutu %s' % (n, kind))
            stack = kind
            opts, has_sol = [], False
            examples += kind == 'ornek'
            dikkat += kind == 'dikkat'
            dayanak += kind == 'dayanak'
        elif t == ':::':
            if not stack:
                errs.append('%d: açılmamış kutu kapanıyor' % n)
            elif stack == 'ornek':
                if not has_sol:
                    errs.append('%d: örnekte çözüm (---) yok' % n)
                if opts and opts != list('ABCDE'):
                    errs.append('%d: şıklar A–E değil: %s' % (n, ''.join(opts)))
            stack = None
        elif t == '---':
            if stack == 'ornek':
                has_sol = True
            else:
                errs.append('%d: kutu dışında ---' % n)
        elif stack == 'ornek' and not has_sol and re.match(r'^[A-E]\) ', t):
            opts.append(t[0])
        elif t.startswith('## '):
            sections += 1
        elif re.match(r'^(#{4,}|> |!\[|```)', t):
            errs.append('%d: desteklenmeyen biçim' % n)
    if stack:
        errs.append('son kutu kapanmadı')
    # Çince/Japonca boşluksuz yazılır: iki CJK karakteri bir kelime sayılır.
    cjk = len(re.findall(r'[\u3040-\u30ff\u3400-\u9fff]', src))
    words = len(re.sub(r'[\u3040-\u30ff\u3400-\u9fff]', ' ', src).split()) + cjk // 2
    sid = topics.get(tid)
    low = 1200 if sid in KISA else 1800 if sid in DIL else 2500
    if words < low:
        errs.append('kelime %d < %d' % (words, low))
    if examples < 5:
        errs.append('örnek %d < 5' % examples)
    if dikkat < 2:
        errs.append('dikkat kutusu %d < 2' % dikkat)
    if not dayanak:
        errs.append('dayanak kutusu yok')
    if sections < 3:
        errs.append('bölüm %d < 3' % sections)
    print('%-28s %5d kelime %2d örnek %s' % (tid, words, examples, 'TAMAM' if not errs else 'HATA'))
    for e in errs:
        print('   - ' + e)
    errors += len(errs)

if not want:
    have = {os.path.basename(p)[:-3] for p in glob.glob(os.path.join(ROOT, 'assets', 'anlatim', '*.md'))}
    print('\n%d/%d konunun anlatımı var.' % (len(have & set(topics)), len(topics)))
sys.exit(1 if errors else 0)
