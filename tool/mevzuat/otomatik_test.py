#!/usr/bin/env python3
"""otomatik.py denetimi: python3 tool/mevzuat/otomatik_test.py (ağ gerekmez)."""
import datetime
import os
import re
import sys
import tempfile
import unittest
from unittest import mock

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import otomatik as o  # noqa: E402

GUN = '2026-12-29'
BUGUN = datetime.date.fromisoformat(GUN)
K = {'id': 'km_x', 'ad': 'Örnek Kanunu', 'kisa': 'ÖK', 'no': 1234, 'tur': 1, 'tertip': 5, 'mid': '1',
     'kut': {'id': 'km_x', 'ad': 'Örnek Kanunu', 'gun': '2026-12-16'}, 'konular': {'km_tck'}, 'uygulamalar': {'kolluk', 'sinav'}, 'izle': []}


def metin(m2='Para cezası 1.250 liradır.[4]', ek='', satir='7590\n\n2\n\n1/6/2026', son=''):
    return '\n\n'.join(['ÖRNEK KANUNU', 'Amaç', 'MADDE 1- (1) Bu Kanunun amacı örnektir. ' + 'x' * 300, 'Ceza', 'MADDE 2- (1) (Değişik: 5/5/2026-7590/2 md.) ' + m2,
                        '(2) İkinci fıkra aynen kalır.', *([ek] if ek else []), 'MADDE 8- Bu Kanun yayımı tarihinde yürürlüğe girer.',
                        'MADDE 9- Bu Kanunu Cumhurbaşkanı yürütür.', *([son] if son else []),
                        '1234 SAYILI KANUNA EK VE DEĞİŞİKLİK GETİREN MEVZUATIN YÜRÜRLÜĞE GİRİŞ TARİHLERİNİ GÖSTERİR TABLO', satir])


def kayit(*a, **k):
    return o.kayda_cevir(K, metin(*a, **k), '2026-12-16')


def denet(eski, bed, gov='', **k):
    return o.denetle(K, eski, GUN, {'bedesten': lambda _: bed, 'mevzuat.gov.tr': lambda _: gov}, **k)


class Sade(unittest.TestCase):
    def test_dipnot_kaymasi_fark_degil(self):
        for a, b in [('yürütür.(1)', 'yürütür.'), ('Bir.\n1554\n1570-2\nİki.', 'Bir.\nİki.'), ('gösterilir.[9]', 'gösterilir.'), ('(…)44 fen', '(…)45 fen'), ('karara geçirilir.50', 'karara geçirilir.49'),
                     ('cevabını verebilir. 116', 'cevabını verebilir. 115'), ('yararlandırılmayan,50\nb', 'yararlandırılmayan,49\nb'),
                     ('Kanunî  “süre”', 'KANUNİ "süre"')]:
            self.assertEqual(o.sade(a), o.sade(b), (a, b))

    def test_sayi_ve_kelime_farki_farktir(self):
        for a, b in [('1.250 Türk lirası (17.957 TL)', '1.250 Türk lirası (22.954 TL)'), ('iki yıl', 'üç yıl'), ('en çok 9 yıl', 'en çok 7 yıl'),
                     ('verilir', 'verilmez'), ('1.250 lira', '12.50 lira'), ('%25 indirim', '%20 indirim'), ('3 ay', '6 ay')]:
            self.assertNotEqual(o.sade(a), o.sade(b), (a, b))


class Denetle(unittest.TestCase):
    def test_ayni(self):
        self.assertEqual(denet(kayit(), metin(m2='Para cezası 1.250 liradır.[5]'))['durum'], 'ayni')

    def test_degisti_ve_duyuru(self):
        y = metin(m2='Para cezası 2.500 liradır.', ek='Ek\n\nMADDE 2/A- (Ek: 20/12/2026-7601/3 md.) Yeni kural.', satir='7590\n\n2\n\n1/6/2026\n\n7601\n\n2, 2/A\n\n24/12/2026')
        e = kayit()
        r = denet(e, y)
        self.assertEqual(r['durum'], 'degisti')
        d = o.duyuru(K, e, r['yeni'], r['farklar'], GUN)
        self.assertEqual(d['kisa'], 'ÖK: m. 2 değişti, m. 2/A eklendi.')
        self.assertEqual((d['yururluk'], d['kanun'], d['tespit']), ('2026-12-24', '7601 sayılı Kanun', GUN))
        m = d['maddeler'][0]
        self.assertIn('1.250', m['eski'])
        self.assertIn('2.500', m['yeni'])
        self.assertNotIn('İkinci fıkra', m['eski'] + m['yeni'])
        self.assertNotIn('[4]', m['eski'])
        self.assertEqual((m['kutuphane'], m['madde']), ('km_x', '2'))
        self.assertNotIn('kanun', m)  # eski sürümler kendi eski metnini açmasın
        self.assertRegex(d['id'], r'^[a-z0-9-]{4,60}$')

    def test_yururluk_uydurulmaz(self):
        e = kayit()
        r = denet(e, metin(m2='Para cezası 2.500 liradır.'))
        self.assertNotIn('yururluk', o.duyuru(K, e, r['yeni'], r['farklar'], GUN))

    def test_eski_metin_veren_kaynak_yok_sayilir(self):
        e = kayit()
        eski = metin(m2='Para cezası 900 liradır.', satir='7001\n\n2\n\n1/6/2019').replace('5/5/2026-7590', '5/5/2019-7001')
        self.assertEqual(denet(e, eski)['durum'], 'eski')
        self.assertEqual(denet(e, eski, metin())['durum'], 'ayni')

    def test_yarim_metin_duyurulmaz(self):
        yarim = 'Amaç\n\nMADDE 1- (1) Bu Kanunun amacı örnektir. (Ek: 20/12/2026-7601/3 md.) ' + 'x' * 300
        self.assertEqual(denet(kayit(), yarim)['durum'], 'supheli')

    def test_ikinci_indirme_dogrulamazsa_duyurulmaz(self):
        s = iter([metin(m2='Para cezası 2.500 liradır.'), metin()])
        r = o.denetle(K, kayit(), GUN, {'bedesten': lambda _: next(s)})
        self.assertEqual(r['durum'], 'yok')

    def test_gecikmis_metin_sessizce_tazelenir(self):
        y = metin(m2='Para cezası 2.500 liradır.', satir='7590\n\n2\n\n1/6/2026\n\n7595\n\n2\n\n4/7/2026')
        self.assertEqual(denet(kayit(), y, ilk=True)['durum'], 'tazelendi')
        self.assertEqual(denet(kayit(), y)['durum'], 'degisti')

    def test_ekli_tablo_ve_yazim(self):
        e = kayit(son='Ceza tablosu 2026: 100 TL')
        f = denet(e, metin(son='Ceza tablosu 2027: 130 TL'))['farklar']
        self.assertEqual([(x[0], x[2]) for x in f], [(4, 'degisti')])
        f = denet(kayit(m2='Kararnamemeler çıkarılır.'), metin(m2='Kararnameler çıkarılır.'))['farklar']
        self.assertEqual(f[0][2], 'yazim')
        self.assertEqual(denet(kayit(m2='Ceza verilir.'), metin(m2='Ceza verilmez.'))['farklar'][0][2], 'degisti')

    def test_kaynak_acilmazsa(self):
        self.assertEqual(denet(kayit(), '')['durum'], 'yok')


class Butun(unittest.TestCase):
    def test_uctan_uca(self):
        """Değişiklik bir kez duyurulur; metin, dizin, izleme ve uygulama listesi yazılır."""
        yeni = metin(m2='Para cezası 2.500 liradır.', satir='7601\n\n2\n\n24/12/2026')
        x = {**K, 'kut': kayit(), 'izle': [{'id': 'ok', 'ad': 'Örnek Kanunu', 'no': 1234, 'tur': 1, 'tertip': 5}]}
        with tempfile.TemporaryDirectory() as d, mock.patch.object(o, 'izlenecekler', lambda: [x]), \
                mock.patch.object(o, 'KAYNAK', {'bedesten': lambda _: yeni}), mock.patch('builtins.print'):
            oku = lambda a: o._oku(os.path.join(d, 'surum', a))  # noqa: E731
            self.assertEqual(o.main(['--d', d]), 0)
            self.assertEqual(o.main(['--d', d]), 0)
            oto = oku('mevzuat_otomatik.json')['degisiklikler']
            self.assertEqual(len(oto), 1)
            el = o._oku(o.EL_LISTESI)['degisiklikler']
            hepsi = oku('mevzuat_degisiklik.json')['degisiklikler']
            self.assertEqual([h['id'] for h in hepsi], [oto[0]['id']] + [h['id'] for h in el])
            self.assertEqual(list(oku('mevzuat_metin/dizin.json')), ['km_x'])
            self.assertIn('2.500', oku('mevzuat_metin/km_x.json')['m'][1]['x'])
            self.assertIsNotNone(oku('mevzuat_izleme.json')['ok']['son_degisim'])


class Listeler(unittest.TestCase):
    def test_kutuphanedeki_her_metin_izlenir(self):
        L = o.izlenecekler()
        self.assertGreaterEqual(sum(1 for k in L if k['kut']), 263)
        self.assertEqual(len({k['id'] for k in L}), len(L))
        self.assertTrue(all(re.fullmatch(r'\w+', k['id']) and k['uygulamalar'] for k in L))
        self.assertGreater(sum(1 for k in L if 'netice' in k['uygulamalar']), 10)


if __name__ == '__main__':
    unittest.main(verbosity=1)
