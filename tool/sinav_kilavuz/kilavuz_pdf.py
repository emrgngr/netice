#!/usr/bin/env python3
"""Netice Sınav kullanım kılavuzu PDF'i (15 dil).

Önce ekran görüntüleri:  cd sinav && flutter test tool/ekranlar_test.dart [--dart-define=DIL=<dil>]
Sonra (depo kökünde):    python3 tool/sinav_kilavuz/kilavuz_pdf.py <dil> [çıktı.pdf]

Netice Kolluk kılavuzu (ayrı uygulama): sonuna --kolluk ekle. Bölümler kilavuz_tr.json'daki
'kolluk' yapısından gelir (tool/sinav_kilavuz/kolluk.py); uygulamaya özgü ekranlar
sinav/build/kolluk_uygulama/'dan (cd sinav && flutter test tool/kolluk/onizleme_test.dart
--dart-define=NETICE_APP=kolluk), yoksa Netice Sınav ekranları kullanılır.

Metin kaynağı tool/sinav_kilavuz/kilavuz_tr.json (Türkçe). Diğer diller uygulamanın
çeviri tablosundan gelir: sinav/assets/l10n/<dil>.json (Türkçe metin -> çeviri); PDF'e
özgü birkaç başlık sinav/tool/l10n/ek.json'dadır. Çeviri eksikse İngilizcesi, o da
yoksa Türkçesi yazılır ve uyarı verilir.
Gerekenler: pip install reportlab pillow (Arapça: arabic_reshaper python-bidi; Hintçe: uharfbuzz).
"""
import io
import json
import os
import sys
from datetime import date
from xml.sax.saxutils import escape

from PIL import Image
from reportlab.lib.colors import HexColor, white
from reportlab.lib.pagesizes import A4
from reportlab.lib.styles import ParagraphStyle
from reportlab.lib.utils import ImageReader
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.pdfgen import canvas
from reportlab.platypus import Paragraph

KOK = os.path.abspath(os.path.join(os.path.dirname(__file__), '..', '..'))
KOLLUK = '--kolluk' in sys.argv   # Netice Kolluk (üçüncü uygulama) kılavuzu
_arg = [a for a in sys.argv[1:] if not a.startswith('--')]
DIL = _arg[0] if _arg else 'tr'
AD = 'Netice Kolluk' if KOLLUK else 'Netice Sınav'
CIKTI = _arg[1] if len(_arg) > 1 else os.path.join(KOK, 'build', 'sinav_kilavuz', f'{AD.replace(" ", "_").replace("ı", "i")}_Kilavuzu_{DIL}.pdf')
EKRAN = os.path.join(KOK, 'sinav', 'build', 'ekranlar', '' if DIL == 'tr' else DIL)
EKRAN_KOLLUK = os.path.join(KOK, 'sinav', 'build', 'kolluk_uygulama')
SITE = 'www.neticeoptik.com/netice-kolluk' if KOLLUK else 'www.neticeoptik.com/sinav'
RTL = DIL == 'ar'
CJK = DIL in ('zh', 'ja')
VERI = json.load(open(os.path.join(os.path.dirname(__file__), 'kilavuz_tr.json'), encoding='utf-8'))
if KOLLUK:
    sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
    import kolluk as _kolluk
    VERI = _kolluk.cozumle(VERI)


def _tablo(d):
    p = os.path.join(KOK, 'sinav', 'assets', 'l10n', f'{d}.json')
    return json.load(open(p, encoding='utf-8')) if os.path.exists(p) else {}


_ceviri = {} if DIL == 'tr' else {**_tablo('en'), **_tablo(DIL)}
_kendi = {} if DIL == 'tr' else _tablo(DIL)
EKSIK = []


def T(s, *args):
    """Türkçe metnin bu dildeki karşılığı ({0}, {1} yer tutucuları doldurulur)."""
    if DIL != 'tr' and s not in _kendi:
        EKSIK.append(s)
    v = _ceviri.get(s, s)
    if KOLLUK:
        v = v.replace('Netice Sınav', 'Netice Kolluk')   # marka adı çevrilmez
    for i, a in enumerate(args):
        v = v.replace('{%d}' % i, str(a))
    return v


def ust(s):
    return s.replace('i', 'İ').upper() if DIL in ('tr', 'az') else s.upper()


# ------------------------------------------------------------------ renkler ve yazı tipleri
NAVY = HexColor('#0F1B3D')
NAVY2 = HexColor('#16255A')
NIGHT = HexColor('#08102A')
EM = HexColor('#059669')      # zümrüt: üzerindeki yazı her zaman beyaz
if KOLLUK:
    EM = HexColor('#A9781C')  # Netice Kolluk: koyu altın (rütbe şeridi); üzerindeki yazı beyaz
EM_L = HexColor('#10B981')
TEAL = HexColor('#F1D58C') if KOLLUK else HexColor('#5EEAD4')
PINK = HexColor('#E8467C')
INK = HexColor('#0F1B3D')
SUB = HexColor('#5A6383')
MUTE = HexColor('#8A92AD')
LINE = HexColor('#E6E9F2')
BG = HexColor('#F4F6FB')
AMBER_BG = HexColor('#FDF3DC')
AMBER = HexColor('#D97706')

_noto = {
    'ar': ('NotoSansArabic-Regular', 'NotoSansArabic-Bold'),
    'ru': ('NotoSans-Regular', 'NotoSans-Bold'),
    'zh': ('NotoSansSC-Regular', 'NotoSansSC-Regular'),
    'ja': ('NotoSansJP-Regular', 'NotoSansJP-Regular'),
    'ko': ('NotoSansKR-Regular', 'NotoSansKR-Regular'),
    'hi': ('NotoSansDevanagari-Regular', 'NotoSansDevanagari-Regular'),
}.get(DIL)
SHAPE = int(DIL == 'hi')
for ad, dosya in [('R', '500Medium'), ('B', '700Bold'), ('X', '800ExtraBold')]:
    if _noto:
        yol = os.path.join(KOK, 'assets', 'pdf_fonts', (_noto[0] if ad == 'R' else _noto[1]) + '.ttf')
    else:
        yol = os.path.join(KOK, 'sinav', 'assets', 'fonts', f'PlusJakartaSans_{dosya}.ttf')
    pdfmetrics.registerFont(TTFont(ad, yol))
# NETİCE marka işareti (başvuru sürdüğü için ™; tescil gelince '®'). Her dilde çizilebilsin diye Latin yazı tipi.
MARKA = '™'
pdfmetrics.registerFont(TTFont('MK', os.path.join(KOK, 'sinav', 'assets', 'fonts', 'PlusJakartaSans_800ExtraBold.ttf')))
pdfmetrics.registerFontFamily('R', normal='R', bold='B', italic='R', boldItalic='B')

W, H = A4
M = 42


def stil(ad, font='R', size=10, leading=None, renk=INK, hiza=0):
    s = ParagraphStyle(ad, fontName=font, fontSize=size, leading=leading or size * 1.38, textColor=renk,
                       alignment=2 if RTL and hiza == 0 else hiza, shaping=SHAPE)
    if CJK:
        s.wordWrap = 'CJK'
    return s


S_GOVDE = stil('g', size=10.2, renk=SUB)
S_ADIM = stil('a', size=10, leading=14, renk=INK)
S_KONU = stil('k', 'B', 12.5, 16, INK)
S_IPUCU = stil('i', size=9.4, leading=13, renk=INK)
S_BOLUM = stil('b', 'X', 21, 26, white)
S_BOLUM_GIRIS = stil('bg', size=11, leading=15.5, renk=HexColor('#C9D2EA'))
S_SSS_S = stil('ss', 'B', 10.6, 14, INK)
S_SSS_C = stil('sc', size=9.8, leading=13.6, renk=SUB)


def _gorsel(s):
    """Arapça: harfleri birleştir ve sağdan sola sıraya koy (tek satır)."""
    import arabic_reshaper
    from bidi.algorithm import get_display
    return get_display(arabic_reshaper.reshape(s))


def _rtl_satirlar(text, style, width):
    out = []
    for parca in text.split('\n'):
        cur = ''
        for w in parca.split(' '):
            dene = (cur + ' ' + w).strip()
            if cur and pdfmetrics.stringWidth(_gorsel(dene), style.fontName, style.fontSize) > width:
                out.append(cur)
                cur = w
            else:
                cur = dene
        out.append(cur)
    return out


def para_h(text, style, width):
    if RTL:
        return len(_rtl_satirlar(text, style, width)) * style.leading
    p = Paragraph(escape(text).replace('\n', '<br/>'), style)
    return p.wrap(width, 10000)[1]


def para(c, text, style, x, y_top, width):
    """Paragrafı (x, y_top) sol üst köşesinden yazar; yüksekliğini döndürür."""
    if RTL:
        satirlar = _rtl_satirlar(text, style, width)
        c.setFont(style.fontName, style.fontSize)
        c.setFillColor(style.textColor)
        for i, s in enumerate(satirlar):
            y = y_top - style.fontSize - i * style.leading
            if style.alignment == 1:
                c.drawCentredString(x + width / 2, y, _gorsel(s))
            else:
                c.drawRightString(x + width, y, _gorsel(s))
        return len(satirlar) * style.leading
    p = Paragraph(escape(text).replace('\n', '<br/>'), style)
    _, h = p.wrap(width, 10000)
    p.drawOn(c, x, y_top - h)
    return h


def tek(c, x, y, s, font, size, renk, hiza='l'):
    """Tek satır yazı (Hintçe/Arapça şekillendirmeli)."""
    if SHAPE or RTL:
        st = stil('t', font, size, size * 1.25, renk, {'l': 0, 'c': 1, 'r': 2}[hiza])
        w = max(pdfmetrics.stringWidth(s, font, size) * 1.3, 40)
        x0 = x if hiza == 'l' else (x - w / 2 if hiza == 'c' else x - w)
        if RTL and hiza == 'l':
            st.alignment = 0
            c.setFont(font, size)
            c.setFillColor(renk)
            c.drawString(x, y, _gorsel(s))
            return
        para(c, s, st, x0, y + size * 0.95, w)
        return
    c.setFont(font, size)
    c.setFillColor(renk)
    {'l': c.drawString, 'c': c.drawCentredString, 'r': c.drawRightString}[hiza](x, y, s)


# ------------------------------------------------------------------ çizim yardımcıları
_img_cache = {}


def _ekran_yolu(ad):
    if ad.startswith('kolluk:'):
        # Netice Kolluk uygulamasının kendi ekranı (o dilde, Türkçede kök klasörde); yoksa Netice Sınav ekranı.
        kad, yedek = ad[len('kolluk:'):].partition('|')[::2]
        for y in [os.path.join(EKRAN_KOLLUK, '' if DIL == 'tr' else DIL, f'{kad}_gunduz.png')]:
            if os.path.exists(y):
                return y
        if not yedek:
            return ''
        ad = yedek
    yol = os.path.join(EKRAN, f'{ad}_gunduz.png')
    if not os.path.exists(yol):
        yol = os.path.join(KOK, 'sinav', 'build', 'ekranlar', f'{ad}_gunduz.png')   # dilde yoksa Türkçesi
    return yol


def ekran(ad):
    """Ekran görüntüsü (gündüz); JPEG'e çevrilip küçültülür (PDF boyutu)."""
    if ad in _img_cache:
        return _img_cache[ad]
    yol = _ekran_yolu(ad)
    if not os.path.exists(yol):
        print('UYARI ekran yok:', ad)
        _img_cache[ad] = None
        return None
    im = Image.open(yol).convert('RGB')
    im = im.resize((560, round(560 * im.height / im.width)), Image.LANCZOS)
    b = io.BytesIO()
    im.save(b, 'JPEG', quality=82, optimize=True)
    b.seek(0)
    _img_cache[ad] = (ImageReader(b), im.width, im.height)
    return _img_cache[ad]


def telefon(c, ad, x, y_top, w):
    """Telefon çerçevesi içinde ekran görüntüsü; yüksekliğini döndürür."""
    e = ekran(ad)
    if not e:
        return 0
    img, iw, ih = e
    bez = 5
    sw = w - 2 * bez
    sh = sw * ih / iw
    h = sh + 2 * bez
    y = y_top - h
    c.setFillColor(HexColor('#E3E7F0'))
    c.roundRect(x + 3, y - 4, w, h, 20, stroke=0, fill=1)
    c.setFillColor(HexColor('#1B2440'))
    c.roundRect(x, y, w, h, 20, stroke=0, fill=1)
    c.saveState()
    p = c.beginPath()
    p.roundRect(x + bez, y + bez, sw, sh, 16)
    c.clipPath(p, stroke=0, fill=0)
    c.drawImage(img, x + bez, y + bez, sw, sh)
    c.restoreState()
    return h


def rakam(c, x, y, n, r=9):
    c.setFillColor(EM)   # yeşil zeminde beyaz rakam
    c.circle(x, y, r, stroke=0, fill=1)
    c.setFillColor(white)
    c.setFont('B', r * 1.05)
    c.drawCentredString(x, y - r * 0.36, str(n))


def logo(c, x, y, boy):
    if KOLLUK:
        # Netice ızgarası + altın varaklı KOLLUK (kullanıcı kararı 2026-12-16), köşeleri yuvarlatılmış.
        c.saveState()
        p = c.beginPath()
        p.roundRect(x, y, boy, boy, boy * 0.22)
        c.clipPath(p, stroke=0, fill=0)
        c.drawImage(ImageReader(os.path.join(KOK, 'sinav', 'assets', 'brand', 'kolluk_simge_1024.png')), x, y, boy, boy)
        c.restoreState()
        return
    yol = os.path.join(KOK, 'sinav', 'assets', 'brand', 'sinav_simge_yuvarlak_1024.png')
    if not os.path.exists(yol):
        yol = os.path.join(KOK, 'sinav', 'assets', 'brand', 'sinav_simge_1024.png')
    c.drawImage(ImageReader(yol), x, y, boy, boy, mask='auto')


def alt_bilgi(c, no):
    c.setStrokeColor(LINE)
    c.setLineWidth(0.6)
    c.line(M, 34, W - M, 34)
    tek(c, M, 20, T('Netice Sınav kullanım kılavuzu'), 'R', 8, MUTE)
    tek(c, W - M, 20, str(no), 'B', 8.5, INK, 'r')


# ------------------------------------------------------------------ sayfalar
def kapak(c):
    c.setFillColor(NIGHT)
    c.rect(0, 0, W, H, stroke=0, fill=1)
    c.setFillColor(NAVY2)
    c.circle(W * 0.95, H * 0.92, 230, stroke=0, fill=1)
    c.setFillColor(HexColor('#0B2A3A'))
    c.circle(W * 0.02, H * 0.08, 200, stroke=0, fill=1)
    # Silik 4x4 nokta dokusu (logo).
    c.setFillColor(HexColor('#1A2650'))
    for yy in range(60, int(H), 34):
        for xx in range(30, int(W), 34):
            c.circle(xx, yy, 1.6, stroke=0, fill=1)
    logo(c, W / 2 - 80, H - 330, 160)
    # "Netice" kelimesinin sağ üstüne küçük marka işareti (işarete yer açmak için ek boşluk).
    _ad = AD.replace('Netice ', 'Netice    ', 1)
    tek(c, W / 2, H - 395, _ad, 'X', 40, white, 'c')
    _x0 = W / 2 - pdfmetrics.stringWidth(_ad, 'X', 40) / 2
    c.setFillColor(white)
    c.setFont('MK', 13)
    c.drawString(_x0 + pdfmetrics.stringWidth('Netice', 'X', 40) + 1, H - 395 + 18, MARKA)
    tek(c, W / 2, H - 432, T('Kullanım kılavuzu'), 'B', 20, TEAL, 'c')
    st = stil('kg', size=12, leading=18, renk=HexColor('#C9D2EA'), hiza=1)
    para(c, T('İlk açılıştan sınav gününe, adım adım. Her bölümün sesli videosu var.'), st, W / 2 - 200, H - 456, 400)
    # Bölüm etiketleri.
    adlar = [T(b['baslik']) for b in VERI['bolumler']]
    y = H - 530
    st2 = stil('kb', 'B', 10, 13, white, 1)
    sutun = 3
    gw = (W - 2 * M - (sutun - 1) * 10) / sutun
    # Bölüm sayısı arttıkça satır aralığı daralır; etiketler alttaki site adresine binmez.
    satir = -(-len(adlar) // sutun)
    ara = min(40, (y - 118) / max(1, satir))
    kh = min(32, ara - 5)
    for i, a in enumerate(adlar):
        cx = M + (i % sutun) * (gw + 10)
        cy = y - (i // sutun) * ara
        c.setFillColor(HexColor('#15224A'))
        c.roundRect(cx, cy - kh + 2, gw, kh, 10, stroke=0, fill=1)
        rakam(c, cx + 16, cy - kh / 2 + 2, i + 1, 8)
        iki = para_h(a, stil('kb2', 'B', 8.6, 10.5, white), gw - 36) > 12
        para(c, a, stil('kb2', 'B', 8.6, 10.5, white), cx + 30, cy - kh / 2 + 2 + (10 if iki else 5), gw - 36)
    tek(c, W / 2, 92, SITE, 'B', 13, white, 'c')
    tek(c, W / 2, 72, T('Android, iPhone, Windows ve Mac'), 'R', 10, HexColor('#9AA6C8'), 'c')
    tek(c, W / 2, 54, date.today().strftime('%m/%Y'), 'R', 8.5, HexColor('#6B78A0'), 'c')
    del st2


def icindekiler(c, baslar, no):
    c.setFillColor(BG)
    c.rect(0, 0, W, H, stroke=0, fill=1)
    tek(c, M, H - 80, T('İçindekiler'), 'X', 26, INK)
    y = H - 120
    for i, b in enumerate(VERI['bolumler']):
        c.setFillColor(white)
        c.roundRect(M, y - 34, W - 2 * M, 30, 10, stroke=0, fill=1)
        rakam(c, M + 20, y - 19, i + 1, 9)
        tek(c, M + 38, y - 23, T(b['baslik']), 'B', 11, INK)
        tek(c, W - M - 14, y - 23, str(baslar.get(b['id'], '')), 'B', 11, EM, 'r')
        y -= 36
    c.setFillColor(white)
    c.roundRect(M, y - 34, W - 2 * M, 30, 10, stroke=0, fill=1)
    tek(c, M + 38, y - 23, T('Sık sorulan sorular'), 'B', 11, INK)
    tek(c, W - M - 14, y - 23, str(baslar.get('sss', '')), 'B', 11, EM, 'r')
    y -= 60
    st = stil('v', size=10, leading=14.5, renk=SUB)
    kutu_h = para_h(T('Her bölümün sesli videosu uygulamada: Menü > Kullanım kılavuzu > Videoyu izle. Videoları indirip paylaşabilirsin.'), st, W - 2 * M - 60) + 26
    c.setFillColor(HexColor('#FBF3DE') if KOLLUK else HexColor('#E3F8EF'))
    c.roundRect(M, y - kutu_h, W - 2 * M, kutu_h, 12, stroke=0, fill=1)
    c.setFillColor(EM)
    c.circle(M + 24, y - kutu_h / 2, 11, stroke=0, fill=1)
    c.setFillColor(white)
    p = c.beginPath()
    p.moveTo(M + 21, y - kutu_h / 2 - 5)
    p.lineTo(M + 21, y - kutu_h / 2 + 5)
    p.lineTo(M + 29, y - kutu_h / 2)
    p.close()
    c.drawPath(p, stroke=0, fill=1)
    para(c, T('Her bölümün sesli videosu uygulamada: Menü > Kullanım kılavuzu > Videoyu izle. Videoları indirip paylaşabilirsin.'), st,
         M + 46, y - 13, W - 2 * M - 60)
    alt_bilgi(c, no)


def bolum_basi(c, i, b, y):
    """Bölüm başlığı bandı; altındaki ilk y'yi döndürür."""
    giris = T(b['giris'])
    gh = para_h(giris, S_BOLUM_GIRIS, W - 2 * M - 90)
    th = para_h(T(b['baslik']), S_BOLUM, W - 2 * M - 90)
    h = 30 + th + 8 + gh + 22
    c.setFillColor(NAVY)
    c.roundRect(M, y - h, W - 2 * M, h, 16, stroke=0, fill=1)
    c.setFillColor(NAVY2)
    c.circle(W - M - 30, y - 18, 60, stroke=0, fill=0)
    c.setFillColor(EM)
    c.circle(M + 36, y - h / 2, 20, stroke=0, fill=1)
    c.setFillColor(white)
    c.setFont('X', 16)
    c.drawCentredString(M + 36, y - h / 2 - 5.5, str(i + 1))
    tek(c, M + 70, y - 22, ust(T('Bölüm')) + f' {i + 1}', 'B', 8.5, TEAL)
    para(c, T(b['baslik']), S_BOLUM, M + 70, y - 28, W - 2 * M - 90)
    para(c, giris, S_BOLUM_GIRIS, M + 70, y - 28 - th - 6, W - 2 * M - 90)
    return y - h - 18


def konu_yukseklik(k, metin_w):
    h = para_h(T(k['baslik']), S_KONU, metin_w) + 10
    for a in k['adimlar']:
        h += max(para_h(T(a), S_ADIM, metin_w - 28), 16) + 7
    if k.get('ipucu'):
        h += para_h(T(k['ipucu']), S_IPUCU, metin_w - 40) + 24
    return h


TEL_W = 128


def konu(c, k, y):
    """Bir konu kartı: solda başlık, adımlar ve ipucu; sağda telefon ekranı."""
    resim = ekran(k['ekran']) if k.get('ekran') else None
    kart_w = W - 2 * M
    metin_w = kart_w - 36 - (TEL_W + 18 if resim else 0)
    th = konu_yukseklik(k, metin_w)
    tel_h = (TEL_W - 10) * resim[2] / resim[1] + 10 if resim else 0
    h = max(th, tel_h) + 32
    c.setFillColor(white)
    c.setStrokeColor(LINE)
    c.setLineWidth(0.8)
    c.roundRect(M, y - h, kart_w, h, 14, stroke=1, fill=1)
    tx = M + 18 if not RTL or not resim else M + 18 + TEL_W + 18
    if resim:
        telefon(c, k['ekran'], (M + kart_w - 18 - TEL_W) if not RTL else M + 18, y - 16, TEL_W)
    yy = y - 16
    yy -= para(c, T(k['baslik']), S_KONU, tx, yy, metin_w) + 10
    for n, a in enumerate(k['adimlar'], 1):
        ah = para(c, T(a), S_ADIM, tx + (0 if RTL else 28), yy, metin_w - 28)
        rakam(c, (tx + metin_w - 10) if RTL else tx + 10, yy - 8, n)
        yy -= max(ah, 16) + 7
    if k.get('ipucu'):
        ih = para_h(T(k['ipucu']), S_IPUCU, metin_w - 40) + 16
        yy -= 4
        c.setFillColor(AMBER_BG)
        c.roundRect(tx, yy - ih, metin_w, ih, 10, stroke=0, fill=1)
        c.setFillColor(AMBER)
        cx = (tx + metin_w - 16) if RTL else tx + 16
        c.circle(cx, yy - 15, 7, stroke=0, fill=1)
        c.setFillColor(white)
        c.setFont('B', 9)
        c.drawCentredString(cx, yy - 18.2, '!')
        para(c, T(k['ipucu']), S_IPUCU, tx + (8 if RTL else 30), yy - 8, metin_w - 40)
    return y - h - 14, h + 14


def sss_sayfalari(c, no):
    c.showPage()
    no += 1
    sayfa = [no]
    c.setFillColor(BG)
    c.rect(0, 0, W, H, stroke=0, fill=1)
    tek(c, M, H - 80, T('Sık sorulan sorular'), 'X', 24, INK)
    y = H - 110
    kat = None
    for f in VERI['sss']:
        h = para_h(T(f['s']), S_SSS_S, W - 2 * M - 30) + para_h(T(f['c']), S_SSS_C, W - 2 * M - 30) + 26
        ek = 26 if f['k'] != kat else 0
        if y - h - ek < 50:
            alt_bilgi(c, no)
            c.showPage()
            no += 1
            c.setFillColor(BG)
            c.rect(0, 0, W, H, stroke=0, fill=1)
            y = H - 60
        if f['k'] != kat:
            kat = f['k']
            tek(c, M + 4, y - 14, ust(T(kat)), 'B', 9, MUTE)
            y -= 24
        c.setFillColor(white)
        c.roundRect(M, y - h, W - 2 * M, h, 12, stroke=0, fill=1)
        sh = para(c, T(f['s']), S_SSS_S, M + 15, y - 12, W - 2 * M - 30)
        para(c, T(f['c']), S_SSS_C, M + 15, y - 12 - sh - 4, W - 2 * M - 30)
        y -= h + 8
    alt_bilgi(c, no)
    return no, sayfa[0]


def arka_kapak(c):
    c.showPage()
    c.setFillColor(NIGHT)
    c.rect(0, 0, W, H, stroke=0, fill=1)
    logo(c, W / 2 - 55, H / 2 + 60, 110)
    tek(c, W / 2, H / 2 + 20, AD, 'X', 28, white, 'c')
    tek(c, W / 2, H / 2 - 10, T('Sahada doğru karar, sınavda net başarı.' if KOLLUK else 'Oku. Çöz. Neticeyi gör.'), 'B', 14, TEAL, 'c')
    st = stil('ak', size=11, leading=16, renk=HexColor('#C9D2EA'), hiza=1)
    para(c, T('Ücretsiz indir. Hesap gerekmez. Verilerin cihazında kalır.'), st, W / 2 - 200, H / 2 - 34, 400)
    c.setFillColor(EM)
    c.roundRect(W / 2 - 130, H / 2 - 120, 260, 40, 20, stroke=0, fill=1)
    tek(c, W / 2, H / 2 - 105, SITE, 'B', 13, white, 'c')
    tek(c, W / 2, H / 2 - 150, 'App Store  ·  Google Play  ·  Microsoft Store  ·  Mac', 'R', 10, HexColor('#9AA6C8'), 'c')
    tek(c, W / 2, H / 2 - 172, 'info@neticeoptik.com', 'R', 10, HexColor('#9AA6C8'), 'c')


def ciz(c, baslar):
    """Tüm belgeyi çizer; bölümlerin başladığı sayfaları döndürür."""
    kapak(c)
    c.showPage()
    no = 2
    icindekiler(c, baslar, no)
    yeni = {}
    for i, b in enumerate(VERI['bolumler']):
        c.showPage()
        no += 1
        yeni[b['id']] = no
        c.setFillColor(BG)
        c.rect(0, 0, W, H, stroke=0, fill=1)
        y = bolum_basi(c, i, b, H - 46)
        for k in b['konular']:
            resim = ekran(k['ekran']) if k.get('ekran') else None
            metin_w = W - 2 * M - 36 - (TEL_W + 18 if resim else 0)
            tel_h = (TEL_W - 10) * resim[2] / resim[1] + 10 if resim else 0
            gerek = max(konu_yukseklik(k, metin_w), tel_h) + 46
            if y - gerek < 46:
                alt_bilgi(c, no)
                c.showPage()
                no += 1
                c.setFillColor(BG)
                c.rect(0, 0, W, H, stroke=0, fill=1)
                y = H - 46
            y, _ = konu(c, k, y)
        alt_bilgi(c, no)
    no, sss = sss_sayfalari(c, no)
    yeni['sss'] = sss
    arka_kapak(c)
    return yeni


def main():
    os.makedirs(os.path.dirname(CIKTI) or '.', exist_ok=True)
    # İki geçiş: önce sayfa numaraları bulunur, sonra içindekilerle birlikte yazılır.
    baslar = ciz(canvas.Canvas(io.BytesIO(), pagesize=A4), {})
    EKSIK.clear()
    c = canvas.Canvas(CIKTI, pagesize=A4)
    c.setTitle(f"{AD} · {T('Kullanım kılavuzu')}")
    c.setAuthor('Netice')
    c.setSubject(T('Netice Sınav kullanım kılavuzu'))
    ciz(c, baslar)
    c.save()
    eksik = sorted(set(EKSIK))
    if eksik:
        print(f'UYARI {DIL}: {len(eksik)} metnin bu dilde çevirisi yok (İngilizcesi ya da Türkçesi yazıldı), ör. {eksik[:3]}')
    print(CIKTI, os.path.getsize(CIKTI) // 1024, 'KB')


if __name__ == '__main__':
    main()
