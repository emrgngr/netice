#!/usr/bin/env python3
"""Netice Sınav tanıtım/rehber senaryosunu (senaryo_tr.json) başka bir dile çevirir.

  python3 tool/sinav_video/senaryo_cevir.py <dil>      (depo kökünde; ANTHROPIC_API_KEY gerekir)

Çıktı tool/sinav_video/senaryo_<dil>.json. Yalnız değişen ya da yeni sahneler çevrilir:
her sahnede '_kaynak' Türkçe metnin özetidir; Türkçe değişmediyse eski çeviri (ve
ElevenLabs önbelleğindeki sesi) aynen kalır. Ekran adları ve işaret kutuları her zaman
Türkçe senaryodan alınır.
"""
import hashlib
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
MODEL = os.environ.get('CEVIRI_MODEL') or 'claude-sonnet-5-5'
DIL_ADI = {
    'en': 'English', 'de': 'German', 'fr': 'French', 'es': 'Spanish (neutral, Latin American friendly)',
    'it': 'Italian', 'pt': 'Brazilian Portuguese', 'ru': 'Russian', 'ar': 'Modern Standard Arabic',
    'az': 'Azerbaijani (Latin script)', 'zh': 'Simplified Chinese', 'ja': 'Japanese', 'ko': 'Korean',
    'hi': 'Hindi (Devanagari)', 'id': 'Indonesian',
}
SISTEM = """You translate the video script of Netice Sınav, an exam preparation app for Turkish national exams
(KPSS, YKS, LGS, YDS, ALES, DGS, ÖABT, police and military exams, driving licence e-exam, TUS), from Turkish into {dil}.
The app menus are shown in {dil}; the lesson content itself stays Turkish because the exams are Turkish.
Rules:
- 'metin' is narration read aloud by a text-to-speech voice: natural, warm, spoken {dil}; address the viewer informally where
  {dil} allows. Write numbers the way they should be spoken in {dil} (words where a voice could misread digits). Keep it about
  as long as the Turkish so the video timing stays similar. Exam names: use the short Turkish acronym (KPSS, YKS, LGS, YDS,
  ALES, DGS, ÖABT) and, the first time in a scene, a short explanation in {dil} if the Turkish narration explains it.
  Keep the names Netice, Netice Sınav, ÖSYM, MEB, MEBİ, mevzuat.gov.tr, Instagram, WhatsApp, Ctrl, PDF, Word unchanged.
- App button and section names that appear in quotes or as capitalised phrases (e.g. "Devam et", "Tekrar et", "Podcast yap",
  "Yanlışımı açıkla", "Koda katıl", "Bu konuyu MEBİ'de çalış", "Yeni sürüm hazır") are UI labels: translate them as a {dil} app
  would label them, consistently.
- 'baslik' (scene/chapter titles), 'madde' (bullet points), 'yazi' (short callout labels): short, punchy, on-screen text.
- 'manset' is a big two-line headline in capitals: keep the line break (\\n) and write it in capitals where {dil} has them.
- 'rozet' is a short badge in capitals. Keep placeholders such as {{0}} (a chapter number) exactly.
- 'kelime': return the exact word or short phrase FROM YOUR TRANSLATED 'metin' of the same scene that matches the Turkish word
  (it times an on-screen highlight); it must appear verbatim in your translated narration.
- "hap bilgi" = bite-sized key fact card; "net" = Turkish exam net score; "deneme" = practice exam; "düello" = 10-question duel;
  "seri" = daily streak; "yanlış defteri" = mistakes notebook.
- Return every id exactly once."""


def ozet(*parts):
    return hashlib.sha1(json.dumps(parts, ensure_ascii=False, sort_keys=True).encode()).hexdigest()[:10]


def sahne_ozet(sc):
    return ozet(sc.get('baslik'), sc.get('maddeler'), sc.get('metin'), sc.get('manset'), sc.get('rozet'),
                [(m.get('yazi'), m.get('kelime')) for m in sc.get('isaretler', [])])


def main(dil):
    tr = json.load(open(f'{HERE}/senaryo_tr.json', encoding='utf-8'))
    p = f'{HERE}/senaryo_{dil}.json'
    eski = json.load(open(p, encoding='utf-8')) if os.path.exists(p) else {}
    eski_sahne = {s['id']: s for s in eski.get('kisa', []) + [s for b in eski.get('bolumler', []) for s in b['sahneler']]
                  + eski.get('kolluk_kisa', []) + eski.get('kolluk', [])}
    eski_bolum = {b['id']: b for b in eski.get('bolumler', [])}

    # Çevrilecek parçalar: (anahtar, tür, Türkçe)
    istek = []
    tum = tr['kisa'] + [s for b in tr['bolumler'] for s in b['sahneler']] + tr.get('kolluk_kisa', []) + tr.get('kolluk', [])
    yeniden = {s['id'] for s in tum if eski_sahne.get(s['id'], {}).get('_kaynak') != sahne_ozet(s)}
    for s in tum:
        if s['id'] not in yeniden:
            continue
        i = s['id']
        for alan in ('metin', 'baslik', 'manset', 'rozet'):
            if s.get(alan):
                istek.append({'id': f'{i}|{alan}', 'tur': alan, 'turkce': s[alan]})
        for k, m in enumerate(s.get('maddeler', [])):
            istek.append({'id': f'{i}|madde|{k}', 'tur': 'madde', 'turkce': m})
        for k, m in enumerate(s.get('isaretler', [])):
            if m.get('yazi'):
                istek.append({'id': f'{i}|yazi|{k}', 'tur': 'yazi', 'turkce': m['yazi']})
            if m.get('kelime'):
                istek.append({'id': f'{i}|kelime|{k}', 'tur': 'kelime', 'turkce': m['kelime'], 'sahne_metni': s['metin']})
    bolum_yeni = {b['id'] for b in tr['bolumler'] if eski_bolum.get(b['id'], {}).get('_kaynak') != ozet(b['baslik'])}
    for b in tr['bolumler']:
        if b['id'] in bolum_yeni:
            istek.append({'id': f'bolum|{b["id"]}', 'tur': 'baslik', 'turkce': b['baslik']})
    ui_eski = eski.get('_ui', {})
    ui_yeni = ui_eski.get('_kaynak') != ozet(tr.get('_ui'))
    if ui_yeni:
        for k, v in tr.get('_ui', {}).items():
            if k.startswith('_'):
                continue
            if isinstance(v, list):
                for j, x in enumerate(v):
                    istek.append({'id': f'ui|{k}|{j}', 'tur': 'madde', 'turkce': x})
            else:
                istek.append({'id': f'ui|{k}', 'tur': 'rozet' if k in ('bolum', 'kapak_rozet') else 'baslik', 'turkce': v})

    print(f'{dil}: {len(yeniden)} sahne, {len(bolum_yeni)} bölüm başlığı, {len(istek)} parça çevrilecek')
    cevrilen = {}
    if istek:
        import anthropic
        client = anthropic.Anthropic(max_retries=6)
        sema = {'type': 'object', 'additionalProperties': False, 'required': ['ceviriler'],
                'properties': {'ceviriler': {'type': 'array', 'items': {
                    'type': 'object', 'additionalProperties': False, 'required': ['id', 'metin'],
                    'properties': {'id': {'type': 'string'}, 'metin': {'type': 'string'}}}}}}
        # Sahneler bölünmesin diye parçalar sahne sırasıyla, ~120'lik gruplarla gönderilir.
        grup, gruplar = [], []
        for x in istek:
            if len(grup) >= 120 and x['id'].split('|')[0] != grup[-1]['id'].split('|')[0]:
                gruplar.append(grup)
                grup = []
            grup.append(x)
        if grup:
            gruplar.append(grup)
        for g in gruplar:
            with client.beta.messages.stream(
                model=MODEL, max_tokens=64000,
                **({} if 'haiku' in MODEL else {'betas': ['server-side-fallback-2026-07-01'], 'fallbacks': 'default'}),
                system=SISTEM.format(dil=DIL_ADI[dil]),
                output_config={'effort': 'low', 'format': {'type': 'json_schema', 'schema': sema}},
                messages=[{'role': 'user', 'content': 'Translate every item; return the same ids. For tur=kelime, '
                           'answer with the matching words from your own translation of that scene\'s metin.\n'
                           + json.dumps(g, ensure_ascii=False, indent=1)}],
            ) as stream:
                msg = stream.get_final_message()
            if msg.stop_reason in ('refusal', 'max_tokens'):
                raise SystemExit(f'{dil}: çeviri tamamlanamadı ({msg.stop_reason})')
            for c in json.loads(next(b.text for b in msg.content if b.type == 'text'))['ceviriler']:
                cevrilen[c['id']] = c['metin'].strip()
        eksik = [x['id'] for x in istek if not cevrilen.get(x['id'])]
        if eksik:
            raise SystemExit(f'{dil}: çevrilmeyen parça var: {eksik[:8]}')

    def sahne(s):
        if s['id'] not in yeniden:
            e = dict(eski_sahne[s['id']])
            # Ekran ve kutular her zaman Türkçeden.
            for k in ('tur', 'ekran', 'ekran2', 'ekran_pc', 'ekran2_pc', 'degerler'):
                if k in s:
                    e[k] = s[k]
                else:
                    e.pop(k, None)
            if 'isaretler' in s:
                e['isaretler'] = [{**m, **{k: v for k, v in em.items() if k in ('yazi', 'kelime')}}
                                  for m, em in zip(s['isaretler'], e.get('isaretler', s['isaretler']))]
            return e
        i = s['id']
        o = json.loads(json.dumps(s, ensure_ascii=False))
        for alan in ('metin', 'baslik', 'manset', 'rozet'):
            if s.get(alan):
                o[alan] = cevrilen[f'{i}|{alan}']
        if s.get('maddeler'):
            o['maddeler'] = [cevrilen[f'{i}|madde|{k}'] for k in range(len(s['maddeler']))]
        for k, m in enumerate(o.get('isaretler', [])):
            if m.get('yazi'):
                m['yazi'] = cevrilen[f'{i}|yazi|{k}']
            if m.get('kelime'):
                w = cevrilen[f'{i}|kelime|{k}']
                if w not in o['metin'] and w.lower() not in o['metin'].lower():
                    print(f'{dil}: UYARI {i}: işaret sözcüğü anlatımda yok: {w!r}')
                m['kelime'] = w
        o['_kaynak'] = sahne_ozet(s)
        return o

    out = {'_not': f'OTOMATİK ÇEVİRİ ({DIL_ADI[dil]}): python3 tool/sinav_video/senaryo_cevir.py {dil}. '
                   'Kaynak senaryo_tr.json; elle düzeltilen sahne, Türkçesi değişene kadar korunur.'}
    if ui_yeni:
        ui = {}
        for k, v in tr.get('_ui', {}).items():
            if k.startswith('_'):
                continue
            ui[k] = [cevrilen[f'ui|{k}|{j}'] for j in range(len(v))] if isinstance(v, list) else cevrilen[f'ui|{k}']
        ui['_kaynak'] = ozet(tr.get('_ui'))
        out['_ui'] = ui
    else:
        out['_ui'] = ui_eski
    out['kisa'] = [sahne(s) for s in tr['kisa']]
    out['bolumler'] = []
    for b in tr['bolumler']:
        baslik = cevrilen[f'bolum|{b["id"]}'] if b['id'] in bolum_yeni else eski_bolum[b['id']]['baslik']
        out['bolumler'].append({'id': b['id'], 'baslik': baslik, '_kaynak': ozet(b['baslik']),
                                'sahneler': [sahne(s) for s in b['sahneler']]})
    for k in ('kolluk_kisa', 'kolluk'):   # Netice Kolluk tanıtım videoları
        if k in tr:
            out[k] = [sahne(s) for s in tr[k]]
    json.dump(out, open(p, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
    print(p, sum(len(s['metin']) for s in out['kisa'] + [s for b in out['bolumler'] for s in b['sahneler']]), 'karakter anlatım')


if __name__ == '__main__':
    main(sys.argv[1])
