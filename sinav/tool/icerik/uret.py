"""İçerik üretici: content/kaynak/*.json → lib/content/*.g.dart (const veri).

Kaynak biçimi (bir ders):
{
  "id": "tarih", "name": "Tarih", "color": "0xFFE8467C",
  "topics": [{
    "id": "osmanli_kurulus", "title": "...", "minutes": 5,
    "kaynak"?: "konu dayanağı (ör. 5237 sayılı Türk Ceza Kanunu)",
    "summary": [["Başlık", "Metin"], ...],
    "mustKnow": ["..."],
    "haps": [{"id"?: "...", "f": "ön", "b": "arka", "hot"?: true}],
    "questions": [{"id"?: "...", "q": "soru", "o": ["A", "B", ...], "a": 0, "e": "açıklama", "l"?: 1|2|3, "k"?: "dayanak", "sil"?: true}]
  }]
}
id verilmezse h_<konu>_<n> / q_<konu>_<n> üretilir (sıra değişmemeli: ilerleme kayıtları bu kimliklere bağlı).

Dayanak: sorunun "k" alanı yoksa metindeki madde atfından türetilir (tool/icerik/dayanak.py,
ör. "Anayasa m. 104"); o da yoksa uygulama konunun "kaynak" alanını gösterir.

Denetimler: benzersiz kimlikler, tam 5 şık, cevap aralıkta, boş metin yok, tekrar eden soru yok.
Program üretimli sorular (content/uretilen/<ders>.json, konu → soru listesi) konunun sonuna eklenir.
python3 tool/icerik/sayisal.py && python3 tool/icerik/uret.py
"""
import glob
import hashlib
import random
import re
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from dayanak import question_source  # noqa: E402

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..')
SRC = os.path.join(ROOT, 'content', 'kaynak')
OUT = os.path.join(ROOT, 'lib', 'content')
GEN = os.path.join(ROOT, 'content', 'uretilen')  # tool/icerik/sayisal.py çıktıları
HAP = os.path.join(ROOT, 'content', 'hap')  # ek hap kartları: <konu_id>.json = [{"f","b","hot"?}]

# Derslerin uygulamadaki sırası (listede olmayanlar sona, ada göre).
ORDER = ['tarih', 'cografya', 'vatandaslik', 'turkce', 'lgs_turkce', 'matematik', 'lgs_matematik', 'matematik_5', 'fen_5', 'sosyal_5', 'turkce_5', 'matematik_6', 'turkce_6', 'fen_6', 'sosyal_6', 'turkce_7', 'matematik_7', 'fen_7', 'sosyal_7', 'iktisat', 'maliye', 'isletme', 'muhasebe', 'calisma_ekonomisi', 'istatistik', 'kamu_yonetimi', 'uluslararasi_iliskiler', 'hukuk_alan', 'matematik_ayt', 'edebiyat', 'fizik', 'fizik_ayt', 'kimya', 'kimya_ayt', 'biyoloji', 'biyoloji_ayt', 'tarih_ayt', 'cografya_ayt', 'fen', 'inkilap', 'din', 'din_lise', 'din_ayt', 'kolluk', 'kmev_teskilat', 'kmev_yonetmelik', 'kmev_ceza', 'kmev_kamu', 'kmev_yabanci', 'kmev_trafik', 'kmev_personel', 'kmev_askeri', 'askeri', 'misyon', 'mulakat', 'hukuk', 'tip_temel', 'tus_anatomi', 'tus_histoloji_embriyoloji', 'tus_fizyoloji', 'tus_biyokimya', 'tus_mikrobiyoloji', 'tus_patoloji', 'tus_farmakoloji', 'tus_dahiliye', 'tus_pediatri', 'tus_cerrahi', 'tus_kucuk_stajlar', 'tus_kadin_dogum', 'dus_temel', 'dus_klinik', 'grammar', 'vocabulary', 'reading', 'almanca', 'fransizca', 'arapca', 'rusca', 'japonca', 'portekizce', 'farsca', 'yunanca', 'bulgarca', 'cince', 'korece', 'hollandaca', 'ispanyolca', 'italyanca', 'trafik', 'ilkyardim', 'motor', 'trafik_adabi']


def s(x):
    return "'" + str(x).replace('\\', '\\\\').replace("'", "\\'").replace('$', '\\$').replace('\n', '\\n') + "'"


EN_SUBJ = {'sat_math', 'sat_rw', 'gre_verbal', 'gmat', 'quant', 'ielts', 'toefl', 'gsm8k', 'us_civics', 'act', 'us_ged'}
# Ülke sınavı dersleri: ondalık nokta kullanan diller (İngilizce, Çince, Japonca, Korece).
EN_PREFIX = ('u_pte', 'u_det', 'u_cambridge', 'u_toeic', 'u_in_', 'u_lsat', 'u_mcat', 'u_ap', 'u_zh', 'u_ja', 'u_ko')


def _num(x, en=False):
    """Şık başındaki sayıyı okur. Türkçe: 1.200 binlik, 2,5 ondalık;
    İngilizce derslerde: 1,200 binlik, 7.5 ondalık."""
    m = re.match(r'^[-−]?[0-9][0-9.,/]*', x.strip())
    if not m:
        return 0.0
    v = m.group(0).replace('−', '-').split('/')[0].rstrip('.,')
    if en:
        v = v.replace(',', '')
    elif v.count('.') == 1 and ',' not in v and len(v.split('.')[1]) != 3:
        pass  # 7.5 gibi: nokta ondalık
    else:
        v = v.replace('.', '').replace(',', '.')
    try:
        return float(v)
    except ValueError:
        return 0.0


def arrange(qid, o, a, fixed, en=False):
    """Şıkları dengeler: sayısal şıklar küçükten büyüğe dizilir; diğerleri
    soru kimliğiyle tohumlanmış karıştırılır (her derlemede aynı sonuç), böylece
    doğru cevaplar A–E arasında dengeli dağılır. Elle kimlik verilmiş eski
    sorular ve "sabit" işaretliler olduğu gibi kalır."""
    if fixed:
        return o, a
    right = o[a]
    roma = {'I': 1, 'II': 2, 'III': 3, 'IV': 4, 'V': 5, 'VI': 6, 'VII': 7}
    if all(re.sub(r'[()\s.]', '', x) in roma for x in o):
        # (I)–(V) cümle numaraları: karıştırılmaz, sırayla dizilir
        o2 = sorted(o, key=lambda x: roma[re.sub(r'[()\s.]', '', x)])
        return o2, o2.index(right)
    if all(re.match(r'^[-−]?[0-9]', x.strip()) for x in o):
        o2 = sorted(o, key=lambda x: _num(x, en))
        return o2, o2.index(right)
    rnd = random.Random(int(hashlib.md5(qid.encode()).hexdigest(), 16))
    o2 = list(o)
    rnd.shuffle(o2)
    return o2, o2.index(right)


def _mentions(text, opt):
    text, opt = text.replace('−', '-'), opt.replace('−', '-')
    return re.search(r'(?<![\d,.])' + re.escape(opt.strip()) + r'(?![\d,])', text) is not None


def warn_numeric(qid, q):
    """Sayısal şıklarda açıklama başka bir şıkkı cevap gibi anıyor, doğru şıkkı hiç anmıyorsa durdurur
    (yanlış 'a' değerini yakalamak için)."""
    o, a, e = q['o'], q['a'], q.get('e', '')
    if not all(re.match(r'^[-−]?[0-9][0-9.,/]*$', x.strip()) for x in o):
        return
    if not (0 <= a < len(o)):
        return
    if not _mentions(e, o[a]) and any(_mentions(e, x) for i, x in enumerate(o) if i != a):
        fail('%s: açıklama doğru şıkkı (%s) anmıyor; cevap (a) yanlış olabilir' % (qid, o[a]))


def fail(msg):
    print('HATA:', msg)
    sys.exit(1)


def main():
    os.makedirs(OUT, exist_ok=True)
    for old in glob.glob(os.path.join(OUT, '*.g.dart')):
        os.remove(old)
    ids = set()
    qtexts = {}
    subjects = []
    stats = []
    src_count = {'elle': 0, 'madde': 0, 'hesap': 0, 'konu': 0, None: 0}
    hap_files = {os.path.basename(p)[:-5] for p in glob.glob(os.path.join(HAP, '*.json'))}
    for path in sorted(glob.glob(os.path.join(SRC, '*.json'))):
        d = json.load(open(path, encoding='utf-8'))
        sid = d['id']
        lines = [
            '// Üretildi: tool/icerik/uret.py — elle değiştirme, content/kaynak/%s.json dosyasını düzenle.' % sid,
            '// ignore_for_file: constant_identifier_names',
            "import '../core/models.dart';",
            '',
            'const subject_%s = Subject(id: %s, name: %s, color: %s, topics: [' % (sid, s(sid), s(d['name']), d['color']),
        ]
        nq = nh = 0
        gen_path = os.path.join(GEN, '%s.json' % sid)
        gen = json.load(open(gen_path, encoding='utf-8')) if os.path.exists(gen_path) else {}
        for t in d['topics']:
            t['questions'] = t.get('questions', []) + gen.pop(t['id'], [])
            tid = t['id']
            if tid in ids:
                fail('tekrar eden kimlik ' + tid)
            ids.add(tid)
            if not t.get('summary') or not t.get('title'):
                fail('özet/başlık yok: ' + tid)
            tsrc = (t.get('kaynak') or '').strip()
            lines.append('  Topic(id: %s, title: %s, minutes: %d%s, summary: [' % (
                s(tid), s(t['title']), int(t.get('minutes', 5)), ', source: %s' % s(tsrc) if tsrc else ''))
            for h, b in t['summary']:
                lines.append('    SummaryPart(%s, %s),' % (s(h), s(b)))
            lines.append('  ], mustKnow: [')
            for m in t.get('mustKnow', []):
                lines.append('    %s,' % s(m))
            lines.append('  ], haps: [')
            base = t.get('haps', [])
            hap_path = os.path.join(HAP, '%s.json' % tid)
            extra = json.load(open(hap_path, encoding='utf-8')) if os.path.exists(hap_path) else []
            hap_files.discard(tid)
            seen_f = {h['f'].strip().lower() for h in base}
            for i, h in enumerate(extra):
                if h['f'].strip().lower() in seen_f:
                    fail('tekrar eden hap başlığı %s: %s' % (tid, h['f']))
                seen_f.add(h['f'].strip().lower())
            for i, h in enumerate(base + [dict(h, id=h.get('id') or 'h_%s_e%d' % (tid, i + 1)) for i, h in enumerate(extra)]):
                hid = h.get('id') or 'h_%s_%d' % (tid, i + 1)
                if hid in ids:
                    fail('tekrar eden kimlik ' + hid)
                ids.add(hid)
                if not h['f'].strip() or not h['b'].strip():
                    fail('boş hap ' + hid)
                lines.append('    Hap(%s, %s, %s%s),' % (s(hid), s(h['f']), s(h['b']), ', hot: true' if h.get('hot') else ''))
                nh += 1
            lines.append('  ], questions: [')
            for i, q in enumerate(t.get('questions', [])):
                if q.get('sil'):  # denetimde silinen soru: sırası korunur ki sonraki kimlikler kaymasın
                    continue
                qid = q.get('id') or 'q_%s_%d' % (tid, i + 1)
                if qid in ids:
                    fail('tekrar eden kimlik ' + qid)
                ids.add(qid)
                warn_numeric(qid, q)
                o, ans = arrange(qid, q['o'], q['a'], bool(q.get('id')) or q.get('sabit'), sid in EN_SUBJ or sid.startswith(EN_PREFIX))
                if len(o) != 5:
                    fail('%s: şık sayısı %d' % (qid, len(o)))
                if len(set(o)) != len(o):
                    fail('%s: aynı şık iki kez' % qid)
                if not (0 <= ans < len(o)):
                    fail('%s: cevap aralık dışında' % qid)
                key = q['q'].strip().lower()
                if key in qtexts:
                    fail('%s: soru tekrar ediyor (%s)' % (qid, qtexts[key]))
                qtexts[key] = qid
                if not q.get('e', '').strip():
                    fail('%s: açıklama yok' % qid)
                lvl = int(q.get('l', 2))
                qsrc, kind = question_source(q, qid, sid, tid)
                src_count[kind if kind else ('konu' if tsrc else None)] += 1
                lines.append('    Question(%s, %s, [%s], %d, %s%s%s),' % (
                    s(qid), s(q['q']), ', '.join(s(x) for x in o), ans, s(q['e']), '' if lvl == 2 else ', level: %d' % lvl,
                    ', source: %s' % s(qsrc) if qsrc else ''))
                nq += 1
            lines.append('  ]),')
        if gen:
            fail('%s: üretilen sorularda bilinmeyen konu %s' % (sid, ', '.join(gen)))
        lines.append(']);')
        lines.append('')
        open(os.path.join(OUT, '%s.g.dart' % sid), 'w', encoding='utf-8').write('\n'.join(lines))
        subjects.append(sid)
        stats.append((sid, len(d['topics']), nh, nq))
    if hap_files:
        fail('content/hap içinde konusu olmayan dosya: ' + ', '.join(sorted(hap_files)))
    subjects.sort(key=lambda x: (ORDER.index(x) if x in ORDER else 99, x))
    allf = ['// Üretildi: tool/icerik/uret.py', "import '../core/models.dart';"]
    allf += ["import '%s.g.dart';" % x for x in subjects]
    allf += ['', '/// Uygulamadaki tüm dersler.', 'const allSubjects = <Subject>[']
    allf += ['  subject_%s,' % x for x in subjects]
    allf += ['];', '']
    open(os.path.join(OUT, 'all.g.dart'), 'w', encoding='utf-8').write('\n'.join(allf))
    for sid, nt, nh, nq in stats:
        print('%-14s %3d konu %4d hap %4d soru' % (sid, nt, nh, nq))
    print('TOPLAM %d konu, %d hap, %d soru' % (sum(x[1] for x in stats), sum(x[2] for x in stats), sum(x[3] for x in stats)))
    print('DAYANAK madde %d, elle %d, hesap %d, konu %d, yok %d' % (
        src_count['madde'], src_count['elle'], src_count['hesap'], src_count['konu'], src_count[None]))
    # Arama kutusunun otomatik tamamlama önerileri içerikle birlikte yenilenir.
    import subprocess
    subprocess.run([sys.executable, os.path.join(ROOT, 'tool', 'arama', 'oneriler.py')], check=False)


if __name__ == '__main__':
    main()
