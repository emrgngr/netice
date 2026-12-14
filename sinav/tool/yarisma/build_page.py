"""Canlı yarışma oyuncu sayfasını Dart dosyasına gömer.

Kullanım (sinav/ klasöründe): python3 tool/yarisma/build_page.py
"""
import json
import os

d = os.path.dirname(__file__)
page = open(os.path.join(d, 'page.html'), encoding='utf-8').read()
i18n = json.dumps(json.load(open(os.path.join(d, 'i18n.json'), encoding='utf-8')), ensure_ascii=False, separators=(',', ':'))
page = page.replace('__I18N__', i18n)
assert "'''" not in page
out = os.path.join(d, '..', '..', 'lib', 'core', 'live_race_page.dart')
with open(out, 'w', encoding='utf-8') as f:
    f.write("// Canlı yarışma oyuncu sayfası (tarayıcıda açılır, 15 dil gömülü).\n"
            "// Kaynak: tool/yarisma/page.html + i18n.json → python3 tool/yarisma/build_page.py\n\n"
            "const liveRacePage = r'''" + page + "''';\n")
print('tamam')
