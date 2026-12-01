#!/usr/bin/env python3
"""lib/core/akademi_chapters.dart'ı akademi_<dil>.json bölüm adlarından üretir."""
import json
import os

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..', '..'))
LANGS = 'tr en de fr es it pt ru ar az zh ja ko hi id'.split()


def main():
    out = ["// Netice Akademi bölüm adları (tool/video/akademi_<dil>.json'dan üretildi:",
           "// python3 tool/video/akademi_bolumler_dart.py). Bilgisayardaki video listesinde gösterilir.",
           "", "/// Dil -> 13 bölüm adı (1'den başlayarak sırayla).",
           "const akademiChapterNames = <String, List<String>>{"]
    data = {l: json.load(open(f'{ROOT}/tool/video/akademi_{l}.json', encoding='utf-8')) for l in LANGS}
    for l, d in data.items():
        names = [b['ad'] for b in sorted(d['bolumler'], key=lambda b: b['no'])]
        out.append(f"  '{l}': {json.dumps(names, ensure_ascii=False)},")
    out += ['};', '', "/// Dil -> Akademi'nin adı ve alt başlığı.", 'const akademiTitles = <String, List<String>>{']
    for l, d in data.items():
        out.append(f"  '{l}': {json.dumps([d['ad'], d['alt_baslik']], ensure_ascii=False)},")
    out.append('};')
    open(f'{ROOT}/lib/core/akademi_chapters.dart', 'w', encoding='utf-8').write('\n'.join(out) + '\n')


if __name__ == '__main__':
    main()
