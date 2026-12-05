"""python3 tool/icerik/test_dayanak.py"""
import os
import sys
import unittest

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from dayanak import article_in, derive, question_source  # noqa: E402


class DayanakTest(unittest.TestCase):
    def a(self, text, sid='vatandaslik', tid='yasama'):
        return article_in(text, sid, tid)

    def test_anayasa_genitive(self):
        self.assertEqual(self.a("Anayasa'nın 104. maddesine göre Cumhurbaşkanı devletin başıdır."), 'Anayasa m. 104')
        self.assertEqual(self.a('Anayasanın 176. maddesi'), 'Anayasa m. 176')

    def test_short_forms(self):
        self.assertEqual(self.a('Bkz. m. 104'), 'Anayasa m. 104')
        self.assertEqual(self.a('md. 87 uyarınca'), 'Anayasa m. 87')
        self.assertEqual(self.a('madde 10 eşitlik ilkesidir'), 'Anayasa m. 10')
        self.assertEqual(self.a('(m.175) değişiklik'), 'Anayasa m. 175')
        self.assertEqual(self.a('Cumhuriyetin nitelikleri 2. maddede sayılır.'), 'Anayasa m. 2')
        self.assertEqual(self.a('83 ve 85. maddelere göre'), 'Anayasa m. 83')
        self.assertEqual(self.a('Geçici 1. maddeye göre'), 'Anayasa geçici m. 1')

    def test_named_law_wins(self):
        self.assertEqual(self.a('657 sayılı Kanunun 125. maddesinde cezalar sayılır.', tid='idare'), '657 sayılı DMK m. 125')
        self.assertEqual(self.a("5237 sayılı Türk Ceza Kanunu'nun 21. maddesi", 'hukuk', 'huk_medeni'), 'TCK m. 21')
        self.assertEqual(self.a('TMK 2: herkes haklarını kullanırken dürüst davranmalıdır.', 'hukuk', 'huk_medeni'), 'TMK m. 2')
        self.assertEqual(self.a("TCK'nın 24. maddesi", 'kolluk', 'kol_yetki_kavram'), 'TCK m. 24')

    def test_topic_default_law(self):
        self.assertEqual(self.a('Bu durum 49. maddede düzenlenir.', 'hukuk', 'huk_borclar'), 'TBK m. 49')
        # varsayılan kanunu olmayan konuda çıplak madde kullanılmaz
        self.assertIsNone(self.a('Bu durum 5. maddede düzenlenir.', 'kolluk', 'kol_iletisim'))

    def test_no_false_positives(self):
        self.assertIsNone(self.a('1982 Anayasası 2017 yılında değişti.'))
        self.assertIsNone(self.a("1921 Anayasası'nın 1. maddesi egemenliği millete verir."))
        self.assertIsNone(self.a('Kolektif savunma NATO Antlaşmasının 5. maddesinde düzenlenmiştir.', tid='idare'))
        self.assertIsNone(self.a('2547 sayılı Kanunun 4. maddesi', tid='idare'))
        self.assertIsNone(self.a('Bu ilke 3. maddede yer alır.', tid='hukuk_temel'))
        self.assertIsNone(article_in('2. madde suda çözünür.', 'kimya', 'k_cozelti'))
        self.assertIsNone(article_in('TTK 1931 yılında kuruldu.', 'tarih', 'ataturk_inkilaplari'))
        self.assertIsNone(self.a('Anayasa m. 999'))

    def test_question_first(self):
        q = {'q': 'Anayasanın 3. maddesinde hangisi yoktur?', 'e': 'Cumhuriyetin nitelikleri 2. maddededir.'}
        self.assertEqual(derive(q, 'vatandaslik', 'anayasa_temel'), 'Anayasa m. 3')

    def test_question_source(self):
        self.assertEqual(question_source({'q': 'x', 'e': 'y', 'k': 'TDK Yazım Kılavuzu'}, 'q_a_1', 'turkce', 'yazim_noktalama'), ('TDK Yazım Kılavuzu', 'elle'))
        self.assertEqual(question_source({'q': 'x', 'e': 'Anayasa m. 104'}, 'q_a_1', 'vatandaslik', 'yurutme'), ('Anayasa m. 104', 'madde'))
        self.assertEqual(question_source({'q': '2+2?', 'e': '4'}, 'q_g_temel_1', 'matematik', 'temel_kavramlar'), ('Hesaplanarak doğrulandı', 'hesap'))
        self.assertEqual(question_source({'q': 'x', 'e': 'y'}, 'q_a_1', 'tarih', 'osmanli_19'), (None, None))


if __name__ == '__main__':
    unittest.main()
