"""Netice Berrak App Store sayfası: metin, görsel, inceleme bilgisi, derleme bağlama.

python3 tool/apple/sayfa.py <görsel klasörü>. Adımlar sinav/tool/apple/sayfa.py'dendir;
burada yalnız Berrak'ın metinleri ve adresleri verilir. İncelemeye göndermez.
"""
import os
import re
import sys

BERRAK = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
sys.path.insert(0, os.path.join(os.path.dirname(BERRAK), 'sinav', 'tool', 'apple'))
os.environ.update(BUNDLE='com.netice.berrak', UYG='kolluk')  # 'kolluk': yalnız Türkçe sayfa
import sayfa as s  # noqa: E402

raw = open(os.path.join(BERRAK, 'tool', 'magaza', 'metinler_tr.txt'), encoding='utf-8').read()


def bolum(ad):
    return re.search(r'^=== ' + re.escape(ad) + r'[^\n]*\n(.*?)(?=\n\n===|\Z)', raw, re.S | re.M).group(1).strip()


s.AD = 'Netice Berrak'
s.SITE = 'https://www.neticeoptik.com/berrak'
s.PRIVACY = 'https://www.neticeoptik.com/berrak-gizlilik'
s.REVIEW_NOTE_KOLLUK = bolum('APPLE İNCELEME NOTU')
texts = {'tr': {'subtitle': bolum('APPLE ALT BAŞLIK'), 'keywords': bolum('APPLE ANAHTAR'),
                'promotionalText': bolum('APPLE TANITIM'), 'description': s.apple_clean(bolum('APPLE UZUN'))}}

if __name__ == '__main__':
    want = re.search(r'^version:\s*([\d.]+)', open(os.path.join(BERRAK, 'pubspec.yaml')).read(), re.M).group(1)
    apps = s.call('GET', f'/apps?filter[bundleId]={s.BUNDLE}')['data']
    if not apps:
        sys.exit('App Store kaydı yok')
    s.app_info(apps[0]['id'], texts)
    v = s.version(apps[0]['id'], 'IOS', want)
    if v:
        s.fill_version(v, 'IOS', texts, sys.argv[1])
        s.review(v)
        s.link_build(apps[0]['id'], v, 'IOS', want)
