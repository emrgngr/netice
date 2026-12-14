#!/usr/bin/env python3
"""resmi.py denetimi: python3 tool/takvim/resmi_test.py"""
import json
import os
import re
import sys
import tempfile

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import resmi  # noqa: E402

KOK = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))


def main():
    kaynak = json.load(open(resmi.KAYNAKLAR, encoding='utf-8'))
    # Her kimlik uygulamadaki bir sınav olmalı, adresler https, tarihler ISO.
    ids = set(re.findall(r"Exam\(id: '([a-z0-9_]+)'", open(os.path.join(KOK, 'sinav/lib/core/content.dart'), encoding='utf-8').read()))
    for k, v in list(kaynak['sinavlar'].items()) + list(kaynak['surekli'].items()):
        assert k in ids, f'bilinmeyen sınav: {k}'
        assert v['url'].startswith('https://'), k
        assert v['kurum'], k
    for k, v in kaynak['sinavlar'].items():
        assert v.get('durum', 'kesin') in ('kesin', 'taslak'), k
        assert v['oturumlar'], k
        for o in v['oturumlar']:
            assert re.fullmatch(r'\d{4}-\d{2}-\d{2}', o['tarih']), (k, o)
    assert not set(kaynak['sinavlar']) & set(kaynak['surekli'])

    # Sonraki oturum seçimi.
    s = kaynak['sinavlar']['sat']['oturumlar']
    assert resmi.sonraki(s, '2027-03-07')['tarih'] == '2027-05-01'
    assert resmi.sonraki(s, '2027-03-06')['tarih'] == '2027-03-06'
    assert resmi.sonraki(s, '2027-07-01') is None
    yeni, surekli, gecmis = resmi.takvim(kaynak, '2027-07-01')
    assert 'sat' in gecmis and 'sat' not in yeni
    assert yeni['kr_suneung']['tarih'] == '2027-11-18' and yeni['kr_suneung']['kurum']
    assert 'ielts_academic' in surekli

    # Değişiklik tespiti.
    a, _, _ = resmi.takvim(kaynak, '2026-12-14')
    b = json.loads(json.dumps(a))
    assert resmi.degisenler(a, b) == []
    b['lgs']['tarih'] = '2027-06-20'
    assert resmi.degisenler(a, b) == ['lgs']

    # Sayfa izi: tarih ifadelerinin sırası değişse de aynı, yeni tarih eklenince farklı.
    h1, n1 = resmi.iz('<p>Sınav 13 Haziran 2027</p><p>June 5, 2027 · 2027年1月16日</p>')
    h2, _ = resmi.iz('<div>2027年1月16日</div> <b>June 5, 2027</b> Sınav 13 Haziran 2027 <script>x="1.1.2000"</script>')
    h3, _ = resmi.iz('<p>Sınav 20 Haziran 2027</p><p>June 5, 2027 · 2027年1月16日</p>')
    assert n1 == 3 and h1 == h2 and h1 != h3

    # Uçtan uca (sayfa açmadan): ikinci çalışmada sürüm artmaz.
    with tempfile.TemporaryDirectory() as d:
        c = os.path.join(d, 'resmi_takvim.json')
        resmi.main(['--cikti', c, '--bugun', '2026-12-14', '--sayfasiz'])
        j = json.load(open(c, encoding='utf-8'))
        assert j['surum'] == 1 and j['sinavlar']['lgs']['tarih'] == '2027-06-13' and j['sinavlar']['lgs']['kurum'] == 'MEB'
        resmi.main(['--cikti', c, '--bugun', '2026-12-14', '--sayfasiz'])
        assert json.load(open(c, encoding='utf-8'))['surum'] == 1
        # Bir oturum geçince sonraki seçilir ve sürüm artar.
        u = os.path.join(d, 'uyari.md')
        resmi.main(['--cikti', c, '--bugun', '2027-03-07', '--sayfasiz', '--uyari', u])
        j = json.load(open(c, encoding='utf-8'))
        assert j['surum'] == 2 and j['sinavlar']['sat']['tarih'] == '2027-05-01' and 'sat' in j['degisenler']
        # LSAT 2027-01-13 geçti ama sonraki oturumlar var: uyarı yok; jp_kyotsu'nun oturumu kalmadı: uyarı var.
        assert 'jp_kyotsu' in open(u, encoding='utf-8').read()
    print('resmi.py denetimi tamam')


if __name__ == '__main__':
    main()
