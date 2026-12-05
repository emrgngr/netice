"""Soru dayanağı (kaynak) türetme.

Sorunun kendi "k" alanı yoksa soru metni ve açıklamasında geçen madde
atıflarından ("m. 104", "md. 104", "madde 104", "104. madde",
"Anayasa'nın 104. maddesi", "TCK 21", "657 sayılı Kanunun 125. maddesi")
"Anayasa m. 104" gibi madde düzeyinde bir dayanak üretilir. Madde bulunamazsa
konunun "kaynak" alanı kullanılır (uygulamada konu dayanağı gösterilir).

Madde aramak yalnızca hukuk içerikli derslerde yapılır ("madde" kimyada
"madde" demektir). Kanunu belirtilmemiş çıplak madde atıfları yalnızca
varsayılan kanunu bilinen konularda (vatandaşlık → Anayasa, hukuk → konunun
kanunu) kullanılır.

Test: python3 tool/icerik/test_dayanak.py
"""
import re

# Madde aranan dersler.
LEGAL_SUBJECTS = {'vatandaslik', 'hukuk', 'kolluk', 'askeri', 'misyon', 'mulakat', 'trafik', 'trafik_adabi', 'ilkyardim'}

# Kısa ad → (görünen ad, kanun no, yaklaşık madde sayısı üst sınırı)
LAWS = {
    'Anayasa': ('Anayasa', 2709, 180),
    'TMK': ('TMK', 4721, 1030),
    'TBK': ('TBK', 6098, 649),
    'TCK': ('TCK', 5237, 345),
    'CMK': ('CMK', 5271, 334),
    'HMK': ('HMK', 6100, 452),
    'TTK': ('TTK', 6102, 1535),
    'İYUK': ('İYUK', 2577, 63),
    'DMK': ('DMK', 657, 237),
    'PVSK': ('PVSK', 2559, 30),
    'KTK': ('KTK', 2918, 140),
}
BY_NO = {v[1]: k for k, v in LAWS.items()}

# Konu → çıplak madde atıflarının varsayılan kanunu.
TOPIC_LAW = {
    'huk_medeni': 'TMK',
    'huk_borclar': 'TBK',
    'huk_ceza_genel': 'TCK',
    'huk_ceza_muhakemesi': 'CMK',
    'huk_idare': 'İYUK',
    'huk_anayasa': 'Anayasa',
    'huk_ticaret': 'TTK',
    'huk_usul': 'HMK',
    # Vatandaşlık "hukukun temel kavramları" Anayasa değildir.
    'hukuk_temel': None,
}
SUBJECT_LAW = {'vatandaslik': 'Anayasa'}

_L = r'[A-Za-zÇĞİÖŞÜçğıöşüâîû]'
# "Anayasa'nın", "Anayasanın", "TCK'nın", "TMK'ya" vb. ekler.
_SUFFIX = r"(?:" + _L + r"{0,3}['’]?" + _L + r"{0,5})?"
_ABBR = r'(?:TMK|TBK|TCK|CMK|HMK|TTK|İYUK|DMK|PVSK|KTK)'
_NUM = r'(?P<n>\d{1,4})'
_GECICI = r'(?P<g>[Gg]eçici\s+)?'
_MADDE_AFTER = r'\.\s*madde' + _L + r'*'  # "104. maddesi(ne)"
_MADDE_BEFORE = r'(?:m\.|md\.|madde)\s*'   # "m. 104", "md.104", "madde 104"

# Eski anayasalar (1876, 1921, 1924, 1961) güncel Anayasa değildir.
_OLD = re.compile(r'(1876|1921|1924|1961)\s*(?:tarihli\s+)?(?:Kanun-?[ıi]\s*Esasi|Teşkilat-?[ıi]\s*Esasiye|Anayasa)', re.I)

PATTERNS = [
    # "Anayasa'nın (geçici) 104. maddesi", "TCK'nın 21. maddesi"
    re.compile(r"(?P<law>Anayasa|" + _ABBR + r")" + _SUFFIX + r"\s+" + _GECICI + _NUM + _MADDE_AFTER),
    # "657 sayılı Kanunun 125. maddesi", "5237 sayılı Türk Ceza Kanunu'nun 21. maddesi"
    re.compile(r"(?P<no>\d{3,4})\s+sayılı\s+(?:" + _L + r"+\s+){0,6}?" + _L + r"*[Kk]anun" + _SUFFIX + r"\s+" + _GECICI + _NUM + _MADDE_AFTER),
    # "Anayasa m. 104", "TCK md. 21", "TMK madde 2"
    re.compile(r"(?P<law>Anayasa|" + _ABBR + r")" + _SUFFIX + r"\s*\(?\s*" + _GECICI + _MADDE_BEFORE + _NUM + r"\b"),
    # "TCK 21", "TMK 2:" (Anayasa hariç: "Anayasa 2017" gibi yıllar)
    re.compile(r"\b(?P<law>" + _ABBR + r")\s+" + _NUM + r"(?![\d.,])"),
]
BARE = [
    # "83 ve 85. maddeler" → ilk madde
    re.compile(r"(?<![\w.])" + _GECICI + _NUM + r"(?:\s*(?:,|ve|ile|-)\s*\d{1,3})+" + _MADDE_AFTER),
    re.compile(r"(?<![\w.])" + _GECICI + _NUM + _MADDE_AFTER),
    re.compile(r"(?<![\w])" + _GECICI + r"(?:m\.|md\.|[Mm]adde)\s*" + _NUM + r"\b"),
]


# Çıplak atıftan hemen önce başka bir belge anılıyorsa ("NATO Antlaşmasının 5. maddesi",
# "2547 sayılı Kanunun 4. maddesi") varsayılan kanun kullanılmaz.
_OTHER_DOC = re.compile(r"(Antlaşma|Anlaşma|Sözleşme|Şart|Kanun|Yasa|Yönetmeli|Tüzü|Bildirge|Protokol|Kararname|Misak|Esasi|Beyanname|Statü|Yönerge|Genelge)" + _L + r"*['’]?" + _L + r"*\s*$", re.I)


def _fmt(law, n, gecici):
    name, no, top = LAWS[law]
    n = int(n)
    if n < 1 or n > top:
        return None
    pre = '%d sayılı ' % no if law in ('DMK', 'PVSK', 'KTK') else ''
    return '%s%s %sm. %d' % (pre, name, 'geçici ' if gecici else '', n)


def _old_constitution_before(text, pos):
    """Atıftan hemen önce eski bir anayasa anılıyor mu (aynı cümlede)."""
    start = max(text.rfind('.', 0, max(pos - 1, 0)) + 1, pos - 60, 0)
    return _OLD.search(text[start:pos + 12]) is not None


def article_in(text, subject_id, topic_id):
    """Metindeki ilk madde atfını "Kanun m. N" biçiminde döndürür (yoksa None)."""
    if not text or subject_id not in LEGAL_SUBJECTS:
        return None
    best = None
    for p in PATTERNS:
        for m in p.finditer(text):
            if _old_constitution_before(text, m.start()):
                continue
            gd = m.groupdict()
            if gd.get('law'):
                law = gd['law']
            else:
                law = BY_NO.get(int(gd['no']))
                if law is None:
                    continue
            r = _fmt(law, gd['n'], gd.get('g'))
            if r and (best is None or m.start() < best[0]):
                best = (m.start(), r)
            break
    if best:
        return best[1]
    law = TOPIC_LAW[topic_id] if topic_id in TOPIC_LAW else SUBJECT_LAW.get(subject_id)
    if not law:
        return None
    for p in BARE:
        for m in p.finditer(text):
            if _old_constitution_before(text, m.start()) or _OTHER_DOC.search(text[max(0, m.start() - 40):m.start()]):
                continue
            r = _fmt(law, m.group('n'), m.group('g'))
            if r:
                if best is None or m.start() < best[0]:
                    best = (m.start(), r)
                break
    return best[1] if best else None


def derive(q, subject_id, topic_id):
    """Sorunun madde düzeyindeki dayanağı: önce soru metni, sonra açıklama."""
    return article_in(q.get('q', ''), subject_id, topic_id) or article_in(q.get('e', ''), subject_id, topic_id)


def question_source(q, qid, subject_id, topic_id):
    """(kaynak, tür) — tür: 'elle' | 'madde' | 'hesap' | None (konu dayanağına düşer)."""
    k = (q.get('k') or '').strip()
    if k:
        return k, 'elle'
    a = derive(q, subject_id, topic_id)
    if a:
        return a, 'madde'
    if qid.startswith('q_g_'):
        return 'Hesaplanarak doğrulandı', 'hesap'
    return None, None
