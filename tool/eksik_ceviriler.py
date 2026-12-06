"""Türkçe kaynağı değişen eğitim içeriklerinin eksik çevirilerini Claude API ile tamamlar.

python3 tool/eksik_ceviriler.py <dil> [--akademi]

Kapsam (yalnız eksik ya da boş bırakılmış metinler çevrilir, var olanlara dokunulmaz):
  * Uygulama metinleri: l10n/_kaynak.json'da olup l10n/<dil>.json'da olmayanlar
    -> l10n/work/ek_<dil>.json (sonra tool/l10n_merge.py ve tool/l10n.py çalıştırılır)
  * Kılavuz PDF'i: tool/kilavuz/icerik.py metinleri -> tool/kilavuz/ceviri/<dil>.json
  * Rehber ve bölüm videolarının anlatımı: tool/video/anlatim_<dil>.json ve
    kilavuz_anlatim_<dil>.json (değeri "" olan ya da hiç olmayan sahneler). Çevrilen
    sahnenin sesi ses_<dil>.json / kilavuz_ses_<dil>.json'da "elevenlabs" yapılır.
  * --akademi: Netice Akademi senaryosu tool/video/akademi_tr.json -> akademi_<dil>.json
    (yalnız yeni ya da Türkçesi değişen sahneler).
  * Eğitim ve tanıtım videosu (tool/video/egitim_<dil>.json) bu araçla çevrilmez; yeni sahne
    15 dilin dosyasına elle eklenir.

Düğme ve ekran adları uygulamanın kendi çevirisiyle aynı yazılsın diye her istekte
l10n/<dil>.json'dan bir sözlük gönderilir. Gerekenler: ANTHROPIC_API_KEY.
"""
import copy
import hashlib
import json
import os
import re
import sys

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..'))
sys.path.insert(0, os.path.join(ROOT, 'tool', 'kilavuz'))
# Maliyet (2026-12-04): çeviri en ucuz modelle (Haiku 5.5, Opus'tan ~40 kat ucuz) ve düşük
# "düşünme" ile yapılır. Daha yüksek kalite gerekirse GitHub'da CEVIRI_MODEL değişkeni
# claude-sonnet-5-5 yapılabilir.
MODEL = os.environ.get('CEVIRI_MODEL') or 'claude-haiku-5-5'


def model_ek(model=None):
    """Sunucu taraflı yedek model (fallback) yalnız Sonnet/Opus'ta var; Haiku'da gönderilmez."""
    model = model or MODEL
    if 'haiku' in model:
        return {}
    return {'betas': ['server-side-fallback-2026-07-01'], 'fallbacks': 'default'}

DIL_ADI = {
    'en': 'English', 'de': 'German', 'fr': 'French', 'es': 'Spanish (neutral, Latin American friendly)',
    'it': 'Italian', 'pt': 'Brazilian Portuguese', 'ru': 'Russian', 'ar': 'Modern Standard Arabic',
    'az': 'Azerbaijani (Latin script)', 'zh': 'Simplified Chinese', 'ja': 'Japanese', 'ko': 'Korean',
    'hi': 'Hindi (Devanagari)', 'id': 'Indonesian',
}

SISTEM = """You translate the user interface, the user guide and the narration of Netice,
an optical mark recognition (bubble sheet) and exam analysis app for teachers, from Turkish into {dil}.
Rules:
- Natural, friendly, plain {dil} as a native teacher would write; short sentences; no marketing fluff.
- Button, menu and screen names: use EXACTLY the app's own translation from the glossary below when the
  Turkish text names them (with or without quotes). Keep the quote style of the source.
- Keep placeholders such as {{0}}, {{1}}, line breaks (\\n), numbers, keyboard keys (Ctrl, Delete, Esc, ⌘),
  file types (PDF, Excel, Word, ZIP, PNG, JPG), brand names (Netice, Netice Pro, Google Classroom, Moodle,
  WhatsApp, Wi-Fi, e-Okul) unchanged. Turkish-only terms like e-Okul may stay as they are.
- Never use the word "POMEM"; say police academy.
- Fields marked as narration are read aloud by a voice: write numbers as they should be spoken in
  {dil}, no symbols such as % or ›, no parentheses.
- Turkey-specific official terms (Resmî Yazışma Yönetmeliği, valilik, il millî eğitim) only where the
  source mentions them; otherwise keep the text universal.
{ek}
Glossary (Turkish -> app's {dil}):
{sozluk}"""


def yukle(p, vars=None):
    return json.load(open(p, encoding='utf-8')) if os.path.exists(p) else (vars if vars is not None else {})


def yaz(p, obj, indent=1):
    json.dump(obj, open(p, 'w', encoding='utf-8'), ensure_ascii=False, indent=indent)
    open(p, 'a', encoding='utf-8').write('\n')


def sozluk(uyg, metinler, en_fazla=400):
    hepsi = '\n'.join(metinler)
    adaylar = [(k, v) for k, v in uyg.items() if 3 <= len(k) <= 48 and '{' not in k and k in hepsi]
    adaylar.sort(key=lambda kv: -len(kv[0]))
    return '\n'.join(f'{k} -> {v}' for k, v in adaylar[:en_fazla])


def cevir(dil, uyg, ogeler, ek=''):
    """ogeler: [(kimlik, türkçe, not)] -> {kimlik: çeviri}. 60'arlık parçalar hâlinde."""
    import anthropic
    client = anthropic.Anthropic(max_retries=6)
    out = {}
    for i in range(0, len(ogeler), 60):
        parca = ogeler[i:i + 60]
        sistem = SISTEM.format(dil=DIL_ADI[dil], ek=ek, sozluk=sozluk(uyg, [t for _, t, _ in parca]))
        sema = {'type': 'object', 'additionalProperties': False, 'required': ['ceviriler'],
                'properties': {'ceviriler': {'type': 'array', 'items': {
                    'type': 'object', 'additionalProperties': False, 'required': ['id', 'metin'],
                    'properties': {'id': {'type': 'string'}, 'metin': {'type': 'string'}}}}}}
        istek = [{'id': k, 'turkce': t, **({'not': n} if n else {})} for k, t, n in parca]
        with client.beta.messages.stream(
            model=MODEL, max_tokens=64000,
            **model_ek(),
            system=sistem,
            output_config={'effort': 'low', 'format': {'type': 'json_schema', 'schema': sema}},
            messages=[{'role': 'user', 'content': 'Translate every item; return the same ids.\n'
                       + json.dumps(istek, ensure_ascii=False, indent=1)}],
        ) as stream:
            msg = stream.get_final_message()
        if msg.stop_reason in ('refusal', 'max_tokens'):
            raise SystemExit(f'{dil}: çeviri tamamlanamadı ({msg.stop_reason})')
        gelen = json.loads(next(b.text for b in msg.content if b.type == 'text'))['ceviriler']
        for g in gelen:
            out[g['id']] = g['metin'].replace('POMEM', '').strip()
        eksik = [k for k, _, _ in parca if not out.get(k)]
        if eksik:
            raise SystemExit(f'{dil}: çevrilmeyen öğeler: {eksik[:5]}')
        print(f'{dil}: {len(out)}/{len(ogeler)} çevrildi')
    return out


def uygulama(dil, uyg):
    kaynak = yukle(f'{ROOT}/l10n/_kaynak.json', [])
    ekp = f'{ROOT}/l10n/work/ek_{dil}.json'
    ek = yukle(ekp)
    eksik = [k for k in kaynak if k not in uyg and k not in ek]
    if not eksik:
        return
    tr = cevir(dil, uyg, [(str(i), k, 'app UI text') for i, k in enumerate(eksik)])
    for i, k in enumerate(eksik):
        ek[k] = tr[str(i)]
        uyg[k] = tr[str(i)]
    yaz(ekp, ek, indent=0)


def kilavuz(dil, uyg):
    from eksik_ceviri import gerekli
    yol = f'{ROOT}/tool/kilavuz/ceviri/{dil}.json'
    out = yukle(yol)
    gerek = list(dict.fromkeys(gerekli()))
    eksik = []
    for k in gerek:
        if k not in out:
            if k in uyg:
                out[k] = uyg[k]
            else:
                eksik.append(k)
    if eksik:
        tr = cevir(dil, uyg, [(str(i), k, 'printed user guide') for i, k in enumerate(eksik)])
        for i, k in enumerate(eksik):
            out[k] = tr[str(i)]
    out = {k: v for k, v in out.items() if k in set(gerek)}
    json.dump(out, open(yol, 'w', encoding='utf-8'), ensure_ascii=False, indent=1, sort_keys=True)


def video(dil, uyg):
    V = f'{ROOT}/tool/video'
    # Rehber videosu: sıra sesleri de belirler (ses_<dil>.json konumla eşleşir).
    tr_a = yukle(f'{V}/anlatim_tr.json')
    ap = f'{V}/anlatim_{dil}.json'
    a = yukle(ap)
    sp = f'{V}/ses_{dil}.json'
    ses = yukle(sp, [])
    isler = [(f'a:{k}', t, 'narration') for k, t in tr_a.items() if not a.get(k)]
    # Bölüm videoları.
    tr_k = yukle(f'{V}/kilavuz_anlatim_tr.json')
    kp = f'{V}/kilavuz_anlatim_{dil}.json'
    k = yukle(kp)
    ksp = f'{V}/kilavuz_ses_{dil}.json'
    kses = yukle(ksp)
    for key, t in tr_k['_baslik'].items():
        if not k.get('_baslik', {}).get(key):
            isler.append((f'b:{key}', t, 'chapter title shown on screen'))
    yalniz_tr = set(yukle(f'{V}/kilavuz.json').get('yalniz_tr', []))
    for key, t in tr_k.items():
        if key != '_baslik' and key not in yalniz_tr and not k.get(key):
            isler.append((f'k:{key}', t, 'narration'))
    if not isler:
        return
    tr = cevir(dil, uyg, isler)
    yeni_a = {}
    for key in tr_a:  # Türkçe sırası korunur
        yeni_a[key] = tr.get(f'a:{key}') or a[key]
    for i, key in enumerate(tr_a):
        if f'a:{key}' in tr and i < len(ses):
            ses[i] = 'elevenlabs'
    yaz(ap, yeni_a)
    if ses:
        yaz(sp, ses)
    k.setdefault('_baslik', {})
    for key in tr_k['_baslik']:
        if f'b:{key}' in tr:
            k['_baslik'][key] = tr[f'b:{key}']
    for key in tr_k:
        if f'k:{key}' in tr:
            k[key] = tr[f'k:{key}']
            kses[key] = 'elevenlabs'
    yaz(kp, k)
    yaz(ksp, kses)


def _ozet(sc):
    return hashlib.sha1(json.dumps(sc, ensure_ascii=False, sort_keys=True).encode()).hexdigest()[:10]


def _bul(uyg, s):
    """Rapor PDF'inde aranacak Türkçe başlığın bu dildeki karşılığı."""
    if s in uyg:
        return uyg[s]
    for k, v in uyg.items():
        if k.upper().replace('I', 'I') == s or k.replace('i', 'İ').upper() == s:
            return v.upper()
    return None


def akademi(dil, uyg):
    V = f'{ROOT}/tool/video'
    tr = yukle(f'{V}/akademi_tr.json')
    yol = f'{V}/akademi_{dil}.json'
    eski = yukle(yol)
    eski_s = {s['id']: s for s in eski.get('sahneler', [])}
    ozetler = eski.get('_kaynak_ozet', {})
    kimlik = [sc['id'] for sc in tr['sahneler']]
    ayni = sorted({k for k in kimlik if kimlik.count(k) > 1})
    if ayni:  # aynı kimlik ses dosyalarını ve çeviri eşleşmesini karıştırır
        raise SystemExit(f'akademi_tr.json: aynı sahne kimliği birden çok kez: {ayni}')
    isler = []
    for sc in tr['sahneler']:
        if sc['id'] in eski_s and ozetler.get(sc['id']) == _ozet(sc):
            continue
        if sc.get('pdf') == 'eokul_listesi':  # e-Okul yalnız Türkçede; aşağıda zaten çıkarılıyor
            continue
        if sc.get('diller') and dil not in sc['diller']:  # yalnız bazı dillerde olan sahne
            continue
        for alan in ('metin', 'baslik', 'alt', 'sinav', 'ogrenci'):
            if isinstance(sc.get(alan), str) and sc[alan]:
                isler.append((f'{sc["id"]}|{alan}', sc[alan], 'narration' if alan == 'metin' else 'on-screen text'))
        for alan in ('adimlar', 'ipuclari', 'etiketler', 'faydalar'):
            for i, t in enumerate(sc.get(alan) or []):
                if isinstance(t, str):
                    isler.append((f'{sc["id"]}|{alan}|{i}', t, 'short on-screen bullet'))
        for i, m in enumerate(sc.get('isaretler') or []):
            isler.append((f'{sc["id"]}|isaret|{i}', m['not'], 'short on-screen note'))
    genel = {'ad': tr['ad'], 'alt_baslik': tr['alt_baslik'], 'album_baslik': tr.get('album_baslik', ''),
             'album_alt': tr.get('album_alt', '')}
    if not eski or eski.get('_genel_ozet') != _ozet([genel, tr['bolumler'], tr.get('sunum'), tr.get('album')]):
        for k, t in genel.items():
            if t:
                isler.append((f'_|{k}', t, 'title'))
        for b in tr['bolumler']:
            isler.append((f'_b|{b["no"]}|ad', b['ad'], 'chapter title'))
            for i, t in enumerate(b['ogrenecekler']):
                isler.append((f'_b|{b["no"]}|o|{i}', t, 'short bullet'))
        for k, t in (tr.get('sunum') or {}).items():
            isler.append((f'_s|{k}', t, 'short label'))
        for i, a in enumerate(tr.get('album') or []):
            # [rapor, başlık] çiftleri
            isler.append((f'_a|{i}', a[1], 'short label: report name'))
    if not isler:
        print(f'{dil}: Akademi güncel')
        return
    c = cevir(dil, uyg, isler, ek='- This is the script of a long training video (Netice Akademi).')
    out = copy.deepcopy(tr)
    out['dil'] = dil
    for k in genel:
        if f'_|{k}' in c:
            out[k] = c[f'_|{k}']
        elif k in eski:
            out[k] = eski[k]
    for b in out['bolumler']:
        eb = next((x for x in eski.get('bolumler', []) if x['no'] == b['no']), {})
        b['ad'] = c.get(f'_b|{b["no"]}|ad') or eb.get('ad', b['ad'])
        b['ogrenecekler'] = [c.get(f'_b|{b["no"]}|o|{i}') or (eb.get('ogrenecekler') or b['ogrenecekler'])[i]
                             for i in range(len(b['ogrenecekler']))]
    if tr.get('sunum'):
        out['sunum'] = {k: c.get(f'_s|{k}') or eski.get('sunum', {}).get(k, v) for k, v in tr['sunum'].items()}
    eski_album = {x[0]: x[1] for x in eski.get('album') or []}  # e-Okul süzüldüğü için sıra değil rapor adıyla
    for i, a in enumerate(out.get('album') or []):
        if f'_a|{i}' in c:
            a[1] = c[f'_a|{i}']
        elif a[0] in eski_album:
            a[1] = eski_album[a[0]]
    yeni = []
    for sc in out['sahneler']:
        sid = sc['id']
        if not any(key.startswith(f'{sid}|') for key in c):
            yeni.append(eski_s.get(sid, sc))
            continue
        for alan in ('metin', 'baslik', 'alt', 'sinav', 'ogrenci'):
            if f'{sid}|{alan}' in c:
                sc[alan] = c[f'{sid}|{alan}']
        for alan in ('adimlar', 'ipuclari', 'etiketler', 'faydalar'):
            for i in range(len(sc.get(alan) or [])):
                if f'{sid}|{alan}|{i}' in c:
                    sc[alan][i] = c[f'{sid}|{alan}|{i}']
        for i, m in enumerate(sc.get('isaretler') or []):
            m['not'] = c.get(f'{sid}|isaret|{i}', m['not'])
            if 'bul' in m:
                b = _bul(uyg, m['bul'])
                if b:
                    m['bul'] = b
                else:
                    # Ad soyad gibi dile göre değişen metinler: ilk sözcüğün çevirisiyle aranır,
                    # bulunamazsa akademi.py sayfanın ortasını gösterir.
                    m['bul'] = _bul(uyg, m['bul'].split(' ')[0]) or m['bul']
        yeni.append(sc)
    # e-Okul yalnız Türkiye'de: başka dillerde örnek raporu üretilmez, sahnesi de olmaz.
    out['sahneler'] = [sc for sc in yeni if sc.get('pdf') != 'eokul_listesi' and dil in sc.get('diller', [dil])]
    out['album'] = [x for x in out.get('album') or [] if x[0] != 'eokul_listesi']
    out['_kaynak_ozet'] = {sc['id']: _ozet(sc) for sc in tr['sahneler']}
    out['_genel_ozet'] = _ozet([genel, tr['bolumler'], tr.get('sunum'), tr.get('album')])
    yaz(yol, out)


def main():
    dil = sys.argv[1]
    if dil == 'tr':
        return
    uyg = yukle(f'{ROOT}/l10n/{dil}.json')
    if '--akademi' in sys.argv:
        akademi(dil, uyg)
        return
    uygulama(dil, uyg)
    kilavuz(dil, uyg)
    video(dil, uyg)


if __name__ == '__main__':
    main()
