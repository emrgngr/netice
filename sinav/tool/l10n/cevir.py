#!/usr/bin/env python3
"""Netice Sınav arayüz metinlerinin eksik çevirilerini Claude API ile tamamlar.

  cd sinav && python3 tool/l10n/cevir.py <dil>

tool/l10n/_kaynak.json'da olup assets/l10n/<dil>.json'da olmayan metinler çevrilir;
var olan çevirilere dokunulmaz. Gerekenler: ANTHROPIC_API_KEY (pip install anthropic).
"""
import json
import os
import re
import sys

# Maliyet: çeviri en ucuz modelle ve düşük çabayla yapılır (Netice'deki çeviri betikleriyle aynı);
# daha yüksek kalite gerekirse GitHub'da CEVIRI_MODEL değişkeni (ör. claude-sonnet-5-5).
MODEL = os.environ.get('CEVIRI_MODEL') or 'claude-haiku-5-5'
DIL_ADI = {
    'en': 'English', 'de': 'German', 'fr': 'French', 'es': 'Spanish (neutral, Latin American friendly)',
    'it': 'Italian', 'pt': 'Brazilian Portuguese', 'ru': 'Russian', 'ar': 'Modern Standard Arabic',
    'az': 'Azerbaijani (Latin script)', 'zh': 'Simplified Chinese', 'ja': 'Japanese', 'ko': 'Korean',
    'hi': 'Hindi (Devanagari)', 'id': 'Indonesian',
}
SISTEM = """You translate the user interface of Netice Sınav, an exam preparation app for students
(Turkish national exams such as KPSS, YKS, YDS, ALES, DGS, LGS, driving licence e-exam, TUS), from Turkish into {dil}.
Rules:
- Short, natural, friendly {dil} as a native app would write; address the student informally where {dil} allows.
- Keep placeholders {{0}}, {{1}}… exactly, plus line breaks (\\n), numbers, emoji, symbols (·, ›, ✓) and spacing at the
  start or end of the text.
- Keep brand and exam names unchanged: Netice, Netice Sınav, Netice Optik, KPSS, YKS, TYT, AYT, YDS, YÖKDİL, ALES, DGS,
  LGS, TUS, DUS, HMGS, EKPSS, ÖABT, ÖSYM, MEB, PDF, Word.
- "hap bilgi" means a bite-sized key fact card ("key fact" / "quick fact"); "net" is the Turkish exam net score
  (correct minus a fraction of wrong answers): translate as "net" (or "net score" where needed) and keep the word short.
- "deneme" is a practice exam / mock test; "düello" is a 10-question duel between friends; "seri" is a daily streak;
  "yanlış defteri" is the mistakes notebook.
- Turkish percent "%20" becomes the {dil} convention (e.g. "20%").
- Return exactly one translation per id."""


def main(dil):
    src = json.load(open('tool/l10n/_kaynak.json', encoding='utf-8'))
    p = f'assets/l10n/{dil}.json'
    own = json.load(open(p, encoding='utf-8')) if os.path.exists(p) else {}
    todo = [k for k in src if k not in own]
    print(f'{dil}: {len(todo)} eksik metin')
    if not todo:
        return
    import anthropic
    client = anthropic.Anthropic(max_retries=6)
    sema = {'type': 'object', 'additionalProperties': False, 'required': ['ceviriler'],
            'properties': {'ceviriler': {'type': 'array', 'items': {
                'type': 'object', 'additionalProperties': False, 'required': ['id', 'metin'],
                'properties': {'id': {'type': 'string'}, 'metin': {'type': 'string'}}}}}}
    for i in range(0, len(todo), 80):
        parca = todo[i:i + 80]
        istek = [{'id': str(i + j), 'turkce': t} for j, t in enumerate(parca)]
        with client.beta.messages.stream(
            model=MODEL, max_tokens=64000,
            # Sunucu taraflı yedek model yalnız Sonnet/Opus'ta var; Haiku'da gönderilmez.
            **({} if 'haiku' in MODEL else {'betas': ['server-side-fallback-2026-07-01'], 'fallbacks': 'default'}),
            system=SISTEM.format(dil=DIL_ADI[dil]),
            output_config={'effort': 'low', 'format': {'type': 'json_schema', 'schema': sema}},
            messages=[{'role': 'user', 'content': 'Translate every item; return the same ids.\n'
                       + json.dumps(istek, ensure_ascii=False, indent=1)}],
        ) as stream:
            msg = stream.get_final_message()
        if msg.stop_reason in ('refusal', 'max_tokens'):
            raise SystemExit(f'{dil}: çeviri tamamlanamadı ({msg.stop_reason})')
        gelen = {g['id']: g['metin'] for g in json.loads(next(b.text for b in msg.content if b.type == 'text'))['ceviriler']}
        for j, t in enumerate(parca):
            v = gelen.get(str(i + j), '').strip('\n')
            # Hatalı tek metin bütün dili durdurmaz: atlanır, sonraki çalıştırmada yeniden denenir.
            if not v:
                print(f'{dil}: UYARI çevrilmeyen metin atlandı: {t!r}')
                continue
            # Yer tutucular korunmalı.
            if sorted(re.findall(r'\{\d+\}', v)) != sorted(re.findall(r'\{\d+\}', t)):
                print(f'{dil}: UYARI yer tutucu uyuşmuyor, atlandı: {t!r} -> {v!r}')
                continue
            # Baştaki/sondaki boşluk kaynakla aynı olsun.
            lead = t[:len(t) - len(t.lstrip(' '))]
            tail = t[len(t.rstrip(' ')):]
            own[t] = lead + v.strip(' ') + tail
        print(f'{dil}: {min(i + 80, len(todo))}/{len(todo)}')
    # Koddan kalkmış metinler atılır (l10n_test 'koddan kalkmış metin' hatası vermesin).
    own = {k: v for k, v in own.items() if k in src}
    json.dump(dict(sorted(own.items())), open(p, 'w', encoding='utf-8'), ensure_ascii=False, indent=0)


if __name__ == '__main__':
    main(sys.argv[1])
