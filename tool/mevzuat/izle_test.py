#!/usr/bin/env python3
"""izle.py için küçük denetim: python3 tool/mevzuat/izle_test.py (ağ gerekmez)."""
import json
import os
import sys
import unittest

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import izle  # noqa: E402

KANUN = {'id': 'anayasa', 'ad': 'Türkiye Cumhuriyeti Anayasası', 'no': 2709, 'tur': 1, 'tertip': 5,
         'konular': ['anayasa_temel']}
METIN = 'Başlangıç ' + 'x ' * 300 + 'MADDE 1- Türkiye Devleti bir Cumhuriyettir.'


class Sadelestir(unittest.TestCase):
    def test_bosluk_ve_bicim_farki_ayni_ozet(self):
        a = '<html><head><title>T</title><style>p{}</style></head><body><p>MADDE&nbsp;1-  Türkiye\nDevleti</p>' \
            '<script>var t=Date.now()</script><p>bir   Cumhuriyettir.</p></body></html>'
        b = '<div>MADDE 1-\tTürkiye Devleti</div><div>bir Cumhuriyettir.​</div>'
        self.assertEqual(izle.ozet(izle.metin_cikar(a)), izle.ozet(izle.metin_cikar(b)))
        self.assertNotIn('Date.now', izle.metin_cikar(a))
        self.assertNotIn('p{}', izle.metin_cikar(a))
        self.assertEqual(izle.sadelestir(izle.metin_cikar(b)), 'MADDE 1- Türkiye Devleti bir Cumhuriyettir.')
        # NFC: ayrışık "ü" ile birleşik "ü" aynı özet.
        self.assertEqual(izle.ozet('Türkiye'), izle.ozet('Türkiye'))
        self.assertEqual(izle.ozet(' a\n\n b '), izle.ozet('a b'))
        self.assertNotEqual(izle.ozet('a b'), izle.ozet('a c'))
        self.assertEqual(len(izle.ozet('x')), 64)

    def test_kanun_metni_mi(self):
        self.assertTrue(izle.kanun_metni_mi(METIN))
        self.assertFalse(izle.kanun_metni_mi('MADDE 1- kısa'))
        self.assertFalse(izle.kanun_metni_mi('x ' * 500))
        self.assertTrue(izle.kanun_metni_mi('y ' * 300 + 'Madde 1 - Polis'))


class Durum(unittest.TestCase):
    def test_ilk_kontrol_degisim_sayilmaz(self):
        k, d = izle.guncelle(None, KANUN, True, METIN, '2026-12-05')
        self.assertFalse(d)
        self.assertEqual(k['hash'], izle.ozet(METIN))
        self.assertIsNone(k['son_degisim'])
        self.assertTrue(k['url_ok'])
        self.assertEqual(k['son_kontrol'], '2026-12-05')

    def test_degisim(self):
        eski, _ = izle.guncelle(None, KANUN, True, METIN, '2026-11-28')
        ayni, d = izle.guncelle(eski, KANUN, True, METIN.replace(' ', '  '), '2026-12-05')
        self.assertFalse(d)
        yeni, d = izle.guncelle(ayni, KANUN, True, METIN + ' MADDE 2- yeni', '2026-12-05')
        self.assertTrue(d)
        self.assertEqual(yeni['son_degisim'], '2026-12-05')
        sonra, d = izle.guncelle(yeni, KANUN, True, METIN + ' MADDE 2- yeni', '2026-12-12')
        self.assertFalse(d)
        self.assertEqual(sonra['son_degisim'], '2026-12-05')

    def test_acilmazsa_eski_ozet_kalir(self):
        eski, _ = izle.guncelle(None, KANUN, True, METIN, '2026-11-28')
        k, d = izle.guncelle(eski, KANUN, False, '', '2026-12-05', 'HTTP 503')
        self.assertFalse(d)
        self.assertFalse(k['url_ok'])
        self.assertEqual(k['hash'], eski['hash'])
        self.assertEqual(k['hata'], 'HTTP 503')


class Ag(unittest.TestCase):
    def test_iframe_ve_hata(self):
        sayfa = '<html><iframe src="/anasayfa/MevzuatFihristDetayIframe?MevzuatTur=1&amp;MevzuatNo=2709&amp;MevzuatTertip=5"></iframe></html>'
        istenen = []

        def sahte(url):
            istenen.append(url)
            if 'Iframe' in url:
                return 200, f'<p>{METIN}</p>', ''
            return 200, sayfa, ''
        ok, metin, hata = izle.kanun_getir(KANUN, _getir=sahte, _uyu=lambda s: None)
        self.assertTrue(ok, hata)
        self.assertEqual(istenen[0], 'https://www.mevzuat.gov.tr/mevzuat?MevzuatNo=2709&MevzuatTur=1&MevzuatTertip=5')
        self.assertEqual(istenen[1], 'https://www.mevzuat.gov.tr/anasayfa/MevzuatFihristDetayIframe?MevzuatTur=1&MevzuatNo=2709&MevzuatTertip=5')
        ok, _, hata = izle.kanun_getir(KANUN, _getir=lambda u: (404, '', 'HTTP 404'), _uyu=lambda s: None)
        self.assertFalse(ok)
        self.assertEqual(hata, 'HTTP 404')
        ok, _, hata = izle.kanun_getir(KANUN, _getir=lambda u: (200, '<p>Bulunamadı</p>', ''), _uyu=lambda s: None)
        self.assertFalse(ok)
        self.assertIn('bulunamadı', hata)


class Kayit(unittest.TestCase):
    def test_kanunlar_json(self):
        ks = izle.kanunlari_oku()
        self.assertEqual(len({k['id'] for k in ks}), len(ks))
        for k in ks:
            self.assertTrue(k['ad'] and isinstance(k['no'], int) and k['tur'] == 1 and k['tertip'] in (1, 2, 3, 4, 5))
            self.assertTrue(k['konular'])

    def test_dart_guncel(self):
        s = open(izle.DART, encoding='utf-8').read()
        self.assertIn(izle.dart_listesi(izle.kanunlari_oku()), s,
                      'mevzuat_kaynak.dart eski: python3 tool/mevzuat/izle.py --dart-yaz')

    def test_issue_govdesi(self):
        k, _ = izle.guncelle(None, KANUN, True, METIN, '2026-12-05')
        k['son_degisim'] = '2026-12-05'
        g = izle.issue_govdesi(KANUN, k)
        self.assertIn('`anayasa_temel`', g)
        self.assertIn('MevzuatNo=2709', g)
        json.dumps(g)


if __name__ == '__main__':
    unittest.main(verbosity=1)
