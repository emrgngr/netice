#!/usr/bin/env python3
"""osym.py denetimi: python3 tool/takvim/osym_test.py"""
import json
import os
import sys
import tempfile

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import osym  # noqa: E402

HTML = """
<html><body>
<table class="tablo">
<tr><th>Sınav Adı</th><th>Sınav Tarihi</th><th>Başvuru Tarihleri</th><th>Geç Başvuru Günü</th><th>Sonuç Açıklanma Tarihi</th></tr>
<tr><td>2027-ALES/1</td><td>09.05.2027</td><td>31.03.2027-08.04.2027</td><td>15.04.2027</td><td>21.05.2027</td></tr>
<tr><td>2027-ALES/2</td><td>25.07.2027</td><td>16.06.2027-24.06.2027</td><td>01.07.2027</td><td>06.08.2027</td></tr>
<tr><td>2027-YKS</td><td>19-20 Haziran 2027</td><td>05.02.2027-01.03.2027</td><td>11.03.2027</td><td>16.07.2027</td></tr>
<tr><td>2027-KPSS Lisans (Genel Yetenek-Genel Kültür, Eğitim Bilimleri)</td><td>25.07.2027</td><td>05.05.2027<br>14.05.2027</td><td>21.05.2027</td><td>19.08.2027</td></tr>
<tr><td>2027-KPSS Lisans (Alan Bilgisi)</td><td>01.08.2027</td><td>05.05.2027-14.05.2027</td><td></td><td>27.08.2027</td></tr>
<tr><td>2027-e-YDS/3 İngilizce</td><td>20.02.2027</td><td>01.02.2027-05.02.2027</td><td></td><td>23.02.2027</td></tr>
<tr><td>2027-YDS/1</td><td>04.04.2027</td><td>17.02.2027-25.02.2027</td><td></td><td>21.04.2027</td></tr>
<tr><td>2027-MSÜ</td><td>07.03.2027</td><td>05.01.2027-15.01.2027</td><td></td><td>01.04.2027</td></tr>
<tr><td>2026-DGS</td><td>19.07.2026</td><td>10.06.2026-18.06.2026</td><td></td><td>05.08.2026</td></tr>
<tr><td>2027-EKPSS</td><td>18.04.2027</td><td>03.02.2027-11.02.2027</td><td></td><td>07.05.2027</td></tr>
</table>
</body></html>
"""


def main():
    assert osym.tarihler('19-20 Haziran 2027') == ['2027-06-19']
    assert osym.tarihler('31.03.2027-08.04.2027') == ['2027-03-31', '2027-04-08']
    assert osym.eslestir('2027-KPSS Lisans (Genel Yetenek-Genel Kültür)') == ['kpss_lisans']
    assert osym.eslestir('2027-KPSS Lisans (Alan Bilgisi)') == ['kpss_a']
    assert osym.eslestir('2027-KPSS Ortaöğretim') == ['kpss_ortaogretim']
    assert osym.eslestir('2027-KPSS Ön Lisans') == ['kpss_onlisans']
    assert osym.eslestir('2027-KPSS ÖABT') == ['kpss_oabt']
    assert osym.eslestir('2027-e-YDS İngilizce') == []
    assert 'yds_japonca' in osym.eslestir('2027-YDS/1')
    assert osym.eslestir('2027-EKPSS') == ['ekpss']
    assert osym.eslestir('2027-TUS 1. Dönem') == ['tus']
    assert osym.eslestir('2027-DUS') == ['dus']
    assert osym.eslestir('Hâkim ve Savcı Yardımcılığı Sınavı (HMGS)') == ['hmgs']

    rows = osym.satirlar(HTML)
    assert len(rows) == 10, rows
    t = osym.takvim(rows, '2027-05-10')
    assert t['ales']['tarih'] == '2027-07-25', t['ales']  # ALES/1 geçti, ALES/2 alındı
    assert t['ales']['basvuru'] == ['2027-06-16', '2027-06-24']
    assert t['yks_tyt']['tarih'] == '2027-06-19'
    assert t['kpss_lisans']['basvuru'] == ['2027-05-05', '2027-05-14']
    assert t['kpss_a']['tarih'] == '2027-08-01'
    assert 'dgs' not in t and 'guv_msu' not in t and 'yds' not in t
    assert 'yds' not in t

    with tempfile.TemporaryDirectory() as d:
        sayfa = os.path.join(d, 'takvim.html')
        open(sayfa, 'w', encoding='utf-8').write(HTML)
        cikti = os.path.join(d, 'surum', 'sinav_takvimi.json')
        osym.main(['--dosya', sayfa, '--cikti', cikti, '--bugun', '2027-01-01'])
        j = json.load(open(cikti, encoding='utf-8'))
        assert j['surum'] == 1 and 'ales' in j['degisenler'] and j['sinavlar']['ales']['tarih'] == '2027-05-09'
        osym.main(['--dosya', sayfa, '--cikti', cikti, '--bugun', '2027-01-01'])
        j2 = json.load(open(cikti, encoding='utf-8'))
        assert j2['surum'] == 1, 'değişiklik yoksa sürüm artmaz'
        osym.main(['--dosya', sayfa, '--cikti', cikti, '--bugun', '2027-05-10'])
        j3 = json.load(open(cikti, encoding='utf-8'))
        assert j3['surum'] == 2 and j3['degisenler'] == ['ales'], j3['degisenler']
        # Boş sayfa önceki dosyayı bozmaz.
        open(sayfa, 'w').write('<html></html>')
        osym.main(['--dosya', sayfa, '--cikti', cikti, '--bugun', '2027-05-10'])
        assert json.load(open(cikti, encoding='utf-8')) == j3
    print('osym_test: tamam')


if __name__ == '__main__':
    main()
