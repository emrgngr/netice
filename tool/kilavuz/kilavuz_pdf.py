"""Netice kullanım kılavuzu PDF'i.

Önce görüntüler: flutter test tool/kilavuz_pdf_test.dart --dart-define=KILAVUZ_DIL=<dil>
Sonra:          python3 tool/kilavuz/kilavuz_pdf.py <dil> [çıktı.pdf]
Metinler icerik.py'de Türkçedir; diğer diller tool/kilavuz/ceviri/<dil>.json
(Türkçe metin -> çeviri) dosyasından gelir.
"""
import json
import math
import os
import sys
from datetime import date

from reportlab.lib.colors import HexColor, white, Color
from reportlab.lib.pagesizes import A4
from reportlab.lib.styles import ParagraphStyle
from reportlab.lib.utils import ImageReader
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.platypus import Paragraph

sys.path.insert(0, os.path.dirname(__file__))
from icerik import BOLUMLER, SAYFALAR  # noqa: E402
sys.path.insert(0, os.path.join(os.path.dirname(__file__), '..', 'brand'))
from bolum_simgeleri import KILAVUZ, SIMGELER, hepsi as simgeleri_hazirla  # noqa: E402

KOK = os.path.abspath(os.path.join(os.path.dirname(__file__), '..', '..'))
DIL = sys.argv[1] if len(sys.argv) > 1 else 'tr'
# Yalnız bazı dillerde görünen sayfalar (ör. MEBİ / ÖSYM yalnız Türkçede).
SAYFALAR = [s for s in SAYFALAR if DIL in s.get('diller', [DIL])]
KARE = os.path.join(KOK, 'build', 'kilavuz', DIL, 'frames')
CIKTI = sys.argv[2] if len(sys.argv) > 2 else os.path.join(KOK, 'build', 'kilavuz', f'Netice_Kullanim_Kilavuzu_{DIL}.pdf')
RTL = DIL == 'ar'
CJK = DIL in ('zh', 'ja')

_ceviri = {}
if DIL != 'tr':
    _ceviri = json.load(open(os.path.join(os.path.dirname(__file__), 'ceviri', f'{DIL}.json'), encoding='utf-8'))


def T(s):
    """Türkçe metnin bu dildeki karşılığı."""
    if DIL == 'tr':
        return s
    if s not in _ceviri:
        raise SystemExit(f'çeviri eksik ({DIL}): {s}')
    return _ceviri[s]


def gorsel(s):
    """Arapça: harfleri birleştir ve sağdan sola sıraya koy (tek satır)."""
    if not RTL:
        return s
    import arabic_reshaper
    from bidi.algorithm import get_display
    return get_display(arabic_reshaper.reshape(s))


def ust(s):
    return s.replace('i', 'İ').upper() if DIL in ('tr', 'az') else s.upper()

INK = HexColor('#0F1B3D')
INK2 = HexColor('#1E2E60')
EMERALD = HexColor('#10B981')
EMERALD_D = HexColor('#047857')
MINT = HexColor('#D1FAE5')
IVORY = HexColor('#F6F3EC')
AMBER = HexColor('#F2B33D')
AMBER_BG = HexColor('#FDF3DC')
MUTED = HexColor('#55607A')
LINE = HexColor('#E3E6EE')

_noto = {
    'ar': ('NotoSansArabic-Regular', 'NotoSansArabic-Bold'),
    'ru': ('NotoSans-Regular', 'NotoSans-Bold'),
    'zh': ('NotoSansSC-Regular', 'NotoSansSC-Regular'),
    'ja': ('NotoSansJP-Regular', 'NotoSansJP-Regular'),
    'ko': ('NotoSansKR-Regular', 'NotoSansKR-Regular'),
    'hi': ('NotoSansDevanagari-Regular', 'NotoSansDevanagari-Regular'),
}.get(DIL)
# Devanagari harf birleştirmesi (uharfbuzz gerekir: pip install uharfbuzz).
SHAPE = DIL == 'hi'
for ad, dosya in [('J', '400Regular'), ('J5', '500Medium'), ('J6', '600SemiBold'), ('J7', '700Bold'), ('J8', '800ExtraBold')]:
    if _noto:
        yol = os.path.join(KOK, 'assets', 'pdf_fonts', (_noto[0] if ad in ('J', 'J5') else _noto[1]) + '.ttf')
    else:
        yol = os.path.join(KOK, 'assets', 'fonts', f'PlusJakartaSans_{dosya}.ttf')
    pdfmetrics.registerFont(TTFont(ad, yol))
pdfmetrics.registerFontFamily('J', normal='J', bold='J7', italic='J', boldItalic='J7')
# NETİCE marka işareti (başvuru sürdüğü için ™; tescil gelince '®'). Her dilde çizilebilsin diye Latin yazı tipi.
MARKA = '™'
pdfmetrics.registerFont(TTFont('MK', os.path.join(KOK, 'assets', 'fonts', 'PlusJakartaSans_800ExtraBold.ttf')))


def marka(c, x, y, ad, font, boy):
    """(x, y)'den başlayan marka adının sağ üstüne küçük ™ koyar."""
    c.saveState()
    c.setFont('MK', boy * 0.42)
    c.drawString(x + pdfmetrics.stringWidth(ad, font, boy) + boy * 0.05, y + boy * 0.42, MARKA)
    c.restoreState()

W, H = A4
M = 40  # kenar boşluğu
SW, SH = 360.0, 760.0  # ekran görüntüsünün mantıksal boyutu
hedefler = json.load(open(os.path.join(KARE, 'hedefler.json'), encoding='utf-8'))

st_giris = ParagraphStyle('giris', fontName='J', fontSize=10.5, leading=15, textColor=MUTED, shaping=int(SHAPE))
st_adim_b = ParagraphStyle('ab', fontName='J7', fontSize=10.5, leading=13.5, textColor=INK, shaping=int(SHAPE))
st_adim = ParagraphStyle('a', fontName='J', fontSize=9.2, leading=12.8, textColor=MUTED, shaping=int(SHAPE))
st_ipucu = ParagraphStyle('ip', fontName='J', fontSize=9.4, leading=13.2, textColor=INK, shaping=int(SHAPE))
st_kapak = ParagraphStyle('k', fontName='J', fontSize=12, leading=18, textColor=HexColor('#C9D2EA'), shaping=int(SHAPE))


if CJK:
    for _st in (st_giris, st_adim_b, st_adim, st_ipucu, st_kapak):
        _st.wordWrap = 'CJK'


def _rtl_satirlar(text, style, width):
    import re
    text = re.sub(r'<[^>]+>', '', text)
    satirlar = []
    for parca in text.split('\n'):
        cur = ''
        for w in parca.split(' '):
            dene = (cur + ' ' + w).strip()
            if cur and pdfmetrics.stringWidth(gorsel(dene), style.fontName, style.fontSize) > width:
                satirlar.append(cur)
                cur = w
            else:
                cur = dene
        satirlar.append(cur)
    return satirlar


def para(c, text, style, x, y_top, width):
    if RTL:
        satirlar = _rtl_satirlar(text, style, width)
        c.setFillColor(style.textColor)
        c.setFont(style.fontName, style.fontSize)
        for i, sat in enumerate(satirlar):
            c.drawRightString(x + width, y_top - style.fontSize - i * style.leading, gorsel(sat))
        return len(satirlar) * style.leading
    p = Paragraph(text, style)
    _, h = p.wrap(width, 1000)
    p.drawOn(c, x, y_top - h)
    return h


def para_h(text, style, width):
    if RTL:
        return len(_rtl_satirlar(text, style, width)) * style.leading
    return Paragraph(text, style).wrap(width, 1000)[1]


def yaz(c, x, y, s, sag=False, orta=False):
    """Tek satır yazı (Arapçada şekillendirilmiş)."""
    s = gorsel(s)
    if SHAPE:
        from reportlab.pdfbase.ttfonts import shapeStr
        s = shapeStr(s, c._fontname, c._fontsize, force=True)
    if orta:
        c.drawCentredString(x, y, s)
    elif sag:
        c.drawRightString(x, y, s)
    else:
        c.drawString(x, y, s)


def rozet(c, x, y, n, r=10, renk=EMERALD_D, yazi=white):  # yeşil üstünde daima beyaz (kullanıcı kuralı)
    c.setFillColor(white)
    c.circle(x, y, r + 1.6, stroke=0, fill=1)
    c.setFillColor(renk)
    c.circle(x, y, r, stroke=0, fill=1)
    c.setFillColor(yazi)
    c.setFont('J8', r * 1.05)
    c.drawCentredString(x, y - r * 0.37, str(n))


def ok(c, x1, y1, x2, y2):
    """x1,y1'den x2,y2'ye ok; koyu zeminde de görünsün diye beyaz kenarlı."""
    ang = math.atan2(y2 - y1, x2 - x1)
    L = 8.5
    # gövde
    for renk, kal in [(white, 4.2), (EMERALD_D, 2.0)]:
        c.setStrokeColor(renk)
        c.setLineWidth(kal)
        c.setLineCap(1)
        bx, by = x2 - (L - 1) * math.cos(ang), y2 - (L - 1) * math.sin(ang)
        c.line(x1, y1, bx, by)
    # uç
    p = c.beginPath()
    p.moveTo(x2, y2)
    p.lineTo(x2 - L * math.cos(ang - 0.45), y2 - L * math.sin(ang - 0.45))
    p.lineTo(x2 - L * math.cos(ang + 0.45), y2 - L * math.sin(ang + 0.45))
    p.close()
    c.setStrokeColor(white)
    c.setLineWidth(1.2)
    c.setFillColor(EMERALD_D)
    c.drawPath(p, stroke=1, fill=1)



def _ekran_jpeg(kaynak, en=720):
    """Ekran görüntüsünü küçültüp JPEG olarak gömer: PNG'ler PDF'i 25 MiB'ı aştırıyordu
    (site Cloudflare sınırı). 720 px genişlik telefon çerçevesinde ~250 dpi eder."""
    import io
    from PIL import Image
    im = (Image.open(kaynak) if isinstance(kaynak, str) else kaynak).convert('RGB')
    if im.width > en:
        im = im.resize((en, round(im.height * en / im.width)), Image.LANCZOS)
    b = io.BytesIO()
    im.save(b, 'JPEG', quality=88, optimize=True)
    b.seek(0)
    return ImageReader(b)

def telefon(c, ekran, x, y_top, w):
    """Telefon çerçevesi içinde ekran görüntüsü. Dönüş: (ölçek, sol, üst)."""
    h = w * SH / SW
    bez = w * 0.045
    c.saveState()
    c.setFillColor(Color(0.06, 0.1, 0.24, alpha=0.18))
    c.roundRect(x - bez + 3, y_top - h - bez - 6, w + 2 * bez, h + 2 * bez, w * 0.12, stroke=0, fill=1)
    c.setFillColor(INK)
    c.roundRect(x - bez, y_top - h - bez, w + 2 * bez, h + 2 * bez, w * 0.12, stroke=0, fill=1)
    p = c.beginPath()
    p.roundRect(x, y_top - h, w, h, w * 0.085)
    c.clipPath(p, stroke=0)
    c.drawImage(_ekran_jpeg(os.path.join(KARE, ekran + '.png')), x, y_top - h, w, h)
    c.restoreState()
    return w / SW, x, y_top


def hedef_kutusu(c, olcek, sol, ust, r):
    x = sol + r[0] * olcek
    y = ust - (r[1] + r[3]) * olcek
    w, h = r[2] * olcek, r[3] * olcek
    pad = 2.5
    c.setStrokeColor(white)
    c.setLineWidth(3.6)
    c.roundRect(x - pad, y - pad, w + 2 * pad, h + 2 * pad, 6, stroke=1, fill=0)
    c.setStrokeColor(EMERALD)
    c.setLineWidth(2)
    c.roundRect(x - pad, y - pad, w + 2 * pad, h + 2 * pad, 6, stroke=1, fill=0)
    return x - pad, y - pad, w + 2 * pad, h + 2 * pad


_SIMGE = {}


def bolum_simgesi(c, bolum, x, y, boyut):
    """Bölümün renkli simge kutusu (uygulamadaki bölüm simgeleriyle aynı)."""
    if not _SIMGE:
        _SIMGE.update(simgeleri_hazirla(os.path.join(KOK, 'build', 'bolum_simgeleri')))
    c.drawImage(ImageReader(_SIMGE[KILAVUZ[bolum]]), x, y, boyut, boyut, mask='auto')


def bolum_rengi(bolum, koyu=False):
    return HexColor(SIMGELER[KILAVUZ[bolum]][2 if koyu else 1])


def ust_bant(c, bolum, baslik, sayfa_no):
    c.setFillColor(IVORY)
    c.rect(0, 0, W, H, stroke=0, fill=1)
    # bölüm rengiyle ince üst şerit
    c.setFillColor(bolum_rengi(bolum))
    c.rect(0, H - 6, W, 6, stroke=0, fill=1)
    ad = T(dict(BOLUMLER)[bolum])
    bolum_simgesi(c, bolum, W - M - 30 if RTL else M - 3, H - 52, 30)
    c.setFillColor(bolum_rengi(bolum, koyu=True))
    c.setFont('J7', 8.5)
    etiket = f'第{bolum}章' if CJK else f'{ust(T("BÖLÜM"))} {bolum}'
    yaz(c, W - M - 34 if RTL else M + 34, H - 41, f'{etiket}  ·  {ust(ad)}', sag=RTL)
    c.setFillColor(INK)
    c.setFont('J8', 22)
    yaz(c, W - M if RTL else M, H - 70, T(baslik), sag=RTL)
    # alt bilgi
    c.setStrokeColor(LINE)
    c.setLineWidth(0.8)
    c.line(M, 34, W - M, 34)
    c.setFillColor(MUTED)
    c.setFont('J5', 8)
    yaz(c, M, 22, 'Netice · ' + T('Kullanım kılavuzu'))
    c.drawRightString(W - M, 22, str(sayfa_no))


def ipucu_kutusu(c, metin, x, y_top, w):
    ic = w - 46
    h = para_h('<b>' + T('İpucu:') + ' </b>' + metin, st_ipucu, ic) + 22
    c.setFillColor(AMBER_BG)
    c.roundRect(x, y_top - h, w, h, 10, stroke=0, fill=1)
    c.setFillColor(AMBER)
    c.roundRect(x, y_top - h, 5, h, 2.5, stroke=0, fill=1)
    # ampul
    c.setFillColor(AMBER)
    c.circle(x + 24, y_top - 20, 8, stroke=0, fill=1)
    c.setFillColor(INK)
    c.setFont('J8', 10)
    c.drawCentredString(x + 24, y_top - 23.5, '!')
    para(c, '<b>' + T('İpucu:') + ' </b>' + metin, st_ipucu, x + 40, y_top - 11, ic)
    return h


def cevir(s):
    s = dict(s)
    if DIL != 'tr' and 'adimlar_diger' in s:
        s['giris'], s['adimlar'] = s['giris_diger'], s['adimlar_diger']
    s['giris'] = T(s['giris'])
    s['adimlar'] = [(k, T(b), T(m)) for k, b, m in s['adimlar']]
    if s.get('ipucu'):
        s['ipucu'] = T(s['ipucu'])
    return s


def menu_sayfasi(c, s, no):
    ust_bant(c, s['bolum'], s['baslik'], no)
    gh = para(c, s['giris'], st_giris, M, H - 84, W - 2 * M)
    tel_w = 190
    olcek, sol, ust = telefon(c, s['ekran'], (W - tel_w) / 2, H - 84 - gh - 20, tel_w)
    tel_alt = ust - SH * olcek
    # Alt menünün büyütülmüş hâli.
    from PIL import Image
    im = Image.open(os.path.join(KARE, s['ekran'] + '.png'))
    k = im.width / SW
    y0, y1 = 676, 752
    kirp = im.crop((0, int(y0 * k), im.width, int(y1 * k)))
    bw = W - 2 * M
    bh = bw * (y1 - y0) / SW
    by = tel_alt - 30 - bh
    c.saveState()
    p = c.beginPath()
    p.roundRect(M, by, bw, bh, 14)
    c.clipPath(p, stroke=0)
    c.drawImage(_ekran_jpeg(kirp, en=1400), M, by, bw, bh)
    c.restoreState()
    c.setStrokeColor(LINE)
    c.roundRect(M, by, bw, bh, 14, stroke=1, fill=0)
    # Telefondaki menüden büyütmeye kılavuz çizgileri.
    c.setStrokeColor(EMERALD)
    c.setDash(3, 3)
    c.setLineWidth(1)
    c.line(sol + 4, tel_alt + 12 * olcek, M + 6, by + bh)
    c.line(sol + SW * olcek - 4, tel_alt + 12 * olcek, W - M - 6, by + bh)
    c.setDash()
    rects = hedefler.get(s['ekran'], {})
    kw = (bw - 4 * 8) / 5
    ky = by - 26
    for i, (anahtar, bas, met) in enumerate(s['adimlar']):
        r = rects.get(anahtar)
        kx = M + i * (kw + 8)
        if r:
            cx = M + (r[0] + r[2] / 2) / SW * bw
            rozet(c, cx, by + bh - 8, i + 1, r=9)
            ok(c, kx + kw / 2, ky + 2, cx, by + 6)
        h = para_h(bas, st_adim_b, kw - 16) + 4 + para_h(met, st_adim, kw - 16) + 18
        c.setFillColor(white)
        c.setStrokeColor(LINE)
        c.roundRect(kx, ky - h, kw, h, 10, stroke=1, fill=1)
        hb = para(c, bas, st_adim_b, kx + 8, ky - 9, kw - 16)
        para(c, met, st_adim, kx + 8, ky - 9 - hb - 4, kw - 16)


def adim_sayfasi(c, s, no):
    s = cevir(s)
    if s.get('menu'):
        return menu_sayfasi(c, s, no)
    ust_bant(c, s['bolum'], s['baslik'], no)
    gh = para(c, s['giris'], st_giris, M, H - 84, W - 2 * M)
    tel_w = 240
    tel_x = M + 10
    tel_ust = H - 84 - gh - 24
    olcek, sol, ust = telefon(c, s['ekran'], tel_x, tel_ust, tel_w)
    tel_alt = ust - SH * olcek

    sag_x = tel_x + tel_w + 46
    sag_w = W - M - sag_x
    rects = hedefler.get(s['ekran'], {})
    adimlar = s['adimlar']

    # Kartların yükseklikleri ve hedeflere göre istenen dikey konumları.
    kartlar = []
    for i, (anahtar, bas, met) in enumerate(adimlar):
        h = para_h(bas, st_adim_b, sag_w - 34) + 4 + para_h(met, st_adim, sag_w - 34) + 18
        r = rects.get(anahtar)
        hy = ust - (r[1] + r[3] / 2) * olcek if r else None
        kartlar.append(dict(i=i + 1, anahtar=anahtar, bas=bas, met=met, h=h, r=r, hy=hy))
    # Kartları hedefin hizasına koy; çakışanları aşağı it, taşanları yukarı çek.
    bosluk = 10
    y = tel_ust
    for k in kartlar:
        istenen = (k['hy'] + 14) if k['hy'] is not None else y
        k['ust'] = min(y, istenen)
        y = k['ust'] - k['h'] - bosluk
    alt_sinir = tel_alt
    if kartlar and kartlar[-1]['ust'] - kartlar[-1]['h'] < alt_sinir:
        fark = alt_sinir - (kartlar[-1]['ust'] - kartlar[-1]['h'])
        for k in reversed(kartlar):
            k['ust'] += fark
            onceki = [x for x in kartlar if x['i'] == k['i'] - 1]
            if onceki and onceki[0]['ust'] - onceki[0]['h'] - bosluk >= k['ust']:
                break
            if onceki:
                fark = k['ust'] + bosluk - (onceki[0]['ust'] - onceki[0]['h'])
                if fark <= 0:
                    break
    # Hedef kutuları ve numaralar (ekran üstünde).
    for k in kartlar:
        if not k['r']:
            continue
        bx, by, bw, bh = hedef_kutusu(c, olcek, sol, ust, k['r'])
        k['hedef'] = (bx, by, bw, bh)
    # Kartlar ve oklar.
    for k in kartlar:
        kx, ky = sag_x, k['ust']
        c.setFillColor(white)
        c.setStrokeColor(LINE)
        c.setLineWidth(0.8)
        c.roundRect(kx, ky - k['h'], sag_w, k['h'], 10, stroke=1, fill=1)
        rozet(c, kx + 17, ky - 17, k['i'], r=9.5)
        hb = para(c, k['bas'], st_adim_b, kx + 32, ky - 9, sag_w - 42)
        para(c, k['met'], st_adim, kx + 32, ky - 9 - hb - 4, sag_w - 42)
        if 'hedef' in k:
            bx, by, bw, bh = k['hedef']
            tx = bx + bw
            ty = by + bh / 2
            # Hedef sağ kenarı ekranın dışına taşıyorsa (geniş düğme) kutunun içine bak.
            tx = min(tx, sol + SW * olcek - 4)
            ok(c, kx - 2, ky - 17, tx + 3, ty)
            rozet(c, max(bx - 6, sol + 2), by + bh + 2, k['i'], r=7.5)
    alt = min(tel_alt, min((k['ust'] - k['h'] for k in kartlar), default=tel_alt))
    if s.get('ipucu'):
        ipucu_kutusu(c, s['ipucu'], M, alt - 26, W - 2 * M)


def _parilti(c, x, y, r0):
    for i, a in enumerate([0.05, 0.05, 0.06, 0.07]):
        c.setFillColor(Color(0.06, 0.73, 0.5, alpha=a))
        c.circle(x, y, r0 - i * r0 / 5, stroke=0, fill=1)


ROZET_ORAN = 3.4  # dört rozet aynı en/boyda (dile göre değişmez)
APP_STORE_URL = 'https://apps.apple.com/app/id6838423827'
PLAY_URL = 'https://play.google.com/store/apps/details?id=com.netice.netice'
INDIR_URL = 'https://www.neticeoptik.com/indir.html'
_ROZET_DIR = os.path.join(KOK, 'assets', 'badges')


def _rozet_dosyasi(ad, uzanti):
    yol = os.path.join(_ROZET_DIR, f'{ad}_{DIL}.{uzanti}')
    return yol if os.path.exists(yol) else os.path.join(_ROZET_DIR, f'{ad}_en.{uzanti}')


def _rozet_zemini(c, x, y, w, h):
    c.setFillColor(HexColor('#000000'))
    c.setStrokeColor(HexColor('#A6A6A6'))
    c.setLineWidth(h * 0.025)
    c.roundRect(x, y, w, h, h * 0.18, stroke=1, fill=1)


def _svg_ici(yol, sec):
    """SVG rozetinden çerçeveyi atıp yalnız sec(sınırlar, genişlik) ile seçilen parçaları bırakır."""
    from svglib.svglib import svg2rlg
    from reportlab.graphics.shapes import Group
    d = svg2rlg(yol)
    yapraklar = []

    def topla(g):
        for k in g.contents:
            if isinstance(k, Group):
                topla(k)
            else:
                yapraklar.append(k.getBounds())
    topla(d)
    genislik = max(b[2] for b in yapraklar) - min(b[0] for b in yapraklar)

    def suz(g):
        yeni = []
        for k in g.contents:
            if isinstance(k, Group):
                suz(k)
                if k.contents:
                    yeni.append(k)
            elif sec(k.getBounds(), genislik):
                yeni.append(k)
        g.contents = yeni
    suz(d)
    return d


def _svg_ortala(c, d, x, y, w, h, yukseklik):
    """Çizimi yukseklik ölçeğiyle (svg boyu = yukseklik) rozetin ortasına koyar."""
    from reportlab.graphics import renderPDF
    k = yukseklik / d.height
    bx0, by0, bx1, by1 = d.getBounds()
    ox = x + (w - (bx1 - bx0) * k) / 2 - bx0 * k
    oy = y + (h - yukseklik) / 2
    d.scale(k, k)
    renderPDF.draw(d, c, ox, oy)


def _elma(c, x, y, boy):
    """Apple logosu (resmi rozetten); sol alt köşesi (x, y), yüksekliği boy."""
    from reportlab.graphics import renderPDF
    d = _svg_ici(os.path.join(_ROZET_DIR, 'app_store_en.svg'), lambda b, W: b[2] < W * 0.25 and b[2] - b[0] < W * 0.5)
    bx0, by0, bx1, by1 = d.getBounds()
    k = boy / (by1 - by0)
    d.scale(k, k)
    renderPDF.draw(d, c, x - bx0 * k, y - by0 * k)


def _rozet_yazi(c, x, y, w, h, ust_satir, alt_satir):
    c.setFillColor(white)
    c.setFont('J5', h * 0.2)
    yaz(c, x + h * 0.95, y + h * 0.6, ust_satir)
    c.setFont('J7', h * 0.4)
    yaz(c, x + h * 0.95, y + h * 0.2, alt_satir)


def rozet_ciz(c, tur, x, y, h):
    """Aynı ölçüde indirme rozeti: 'play', 'appstore', 'windows', 'mac'."""
    w = h * ROZET_ORAN
    _rozet_zemini(c, x, y, w, h)
    if tur == 'appstore':
        d = _svg_ici(_rozet_dosyasi('app_store', 'svg'), lambda b, W: b[2] - b[0] < W * 0.8)
        _svg_ortala(c, d, x, y, w, h, h)
        url = APP_STORE_URL
    elif tur == 'play':
        from PIL import Image
        im = Image.open(_rozet_dosyasi('google_play', 'png')).convert('RGBA')
        im = im.crop(im.getbbox())
        # Gri çerçevenin içindeki siyah alanı bul; ortak çerçeve kullanılır.
        orta_y, orta_x = im.height // 2, im.width // 2

        def koyu(px):
            return px[3] > 200 and sum(px[:3]) < 60
        sol = next(i for i in range(im.width) if koyu(im.getpixel((i, orta_y))))
        ust_ = next(i for i in range(im.height) if koyu(im.getpixel((orta_x, i))))
        pay = 3
        im = im.crop((sol + pay, ust_ + pay, im.width - sol - pay, im.height - ust_ - pay))
        ih = h * 0.84
        iw = ih * im.width / im.height
        if iw > w * 0.96:
            iw = w * 0.96
            ih = iw * im.height / im.width
        c.drawImage(ImageReader(im), x + (w - iw) / 2, y + (h - ih) / 2, iw, ih, mask='auto')
        url = PLAY_URL
    elif tur == 'mac':
        _elma(c, x + h * 0.33, y + h * 0.22, h * 0.56)
        _rozet_yazi(c, x, y, w, h, T('Bilgisayara indirin'), 'Mac')
        url = INDIR_URL
    else:
        s = h * 0.19  # Windows logosu: dört kare
        lx, ly = x + h * 0.32, y + h / 2 - s - h * 0.015
        c.setFillColor(white)
        for dx in (0, 1):
            for dy in (0, 1):
                c.rect(lx + dx * (s + h * 0.03), ly + dy * (s + h * 0.03), s, s, stroke=0, fill=1)
        _rozet_yazi(c, x, y, w, h, T('Bilgisayara indirin'), 'Windows')
        url = INDIR_URL
    c.linkURL(url, (x, y, x + w, y + h), relative=0)
    return w


def magaza_rozetleri(c, x, y, h=30, sutun=4, bosluk=8):
    """Google Play, App Store, Windows ve Mac rozetleri; hepsi aynı ölçüde,
    her biri indirme sayfasına bağlantılı. sutun=2 ise iki satır."""
    w = h * ROZET_ORAN
    for i, tur in enumerate(('play', 'appstore', 'windows', 'mac')):
        sx = x + (i % sutun) * (w + bosluk)
        sy = y - (i // sutun) * (h + bosluk)
        rozet_ciz(c, tur, sx, sy, h)
    return min(4, sutun) * (w + bosluk) - bosluk


def karekod(c, url, x, y, boyut):
    from reportlab.graphics.barcode.qr import QrCodeWidget
    from reportlab.graphics.shapes import Drawing
    from reportlab.graphics import renderPDF
    q = QrCodeWidget(url, barLevel='M')
    b = q.getBounds()
    w, h = b[2] - b[0], b[3] - b[1]
    d = Drawing(boyut, boyut, transform=[boyut / w, 0, 0, boyut / h, 0, 0])
    d.add(q)
    renderPDF.draw(d, c, x, y)


def cip(c, x, y, metin, renk=EMERALD_D, yazi=white, boy=10):
    """Dolu, yuvarlak köşeli etiket (yeşil zeminde yazı beyaz). Dönüş: genişlik."""
    c.setFont('J7', boy)
    w = pdfmetrics.stringWidth(gorsel(metin), 'J7', boy) + 24
    c.setFillColor(renk)
    c.roundRect(x, y, w, boy + 13, (boy + 13) / 2, stroke=0, fill=1)
    c.setFillColor(yazi)
    yaz(c, x + w / 2, y + 7, metin, orta=True)
    return w


st_slogan = ParagraphStyle('sl', fontName='J8', fontSize=24, leading=30, textColor=white, shaping=int(SHAPE))
st_kart_b = ParagraphStyle('kb', fontName='J7', fontSize=11, leading=14, textColor=white, shaping=int(SHAPE))
st_kart = ParagraphStyle('kt', fontName='J', fontSize=9, leading=12.5, textColor=HexColor('#C9D2EA'), shaping=int(SHAPE))
st_pro_b = ParagraphStyle('pb', fontName='J8', fontSize=13, leading=17, textColor=HexColor('#3A2800'), shaping=int(SHAPE))
st_pro = ParagraphStyle('pt', fontName='J', fontSize=9.5, leading=13, textColor=HexColor('#3A2800'), shaping=int(SHAPE))
if CJK:
    for _st in (st_slogan, st_kart_b, st_kart, st_pro_b, st_pro):
        _st.wordWrap = 'CJK'

SITE = 'www.neticeoptik.com'
EPOSTA = 'info@neticeoptik.com'


def kapak(c):
    """Ön kapak: tanıtım odaklı (slogan, öne çıkan özellikler, mağaza rozetleri)."""
    c.setFillColor(INK)
    c.rect(0, 0, W, H, stroke=0, fill=1)
    _parilti(c, W * 0.88, H * 0.36, 300)
    _parilti(c, -40, H - 40, 160)
    logo = os.path.join(KOK, 'assets', 'icon', 'netice_icon_rounded_1024.png')
    c.setFillColor(white)
    c.roundRect(M, H - 130, 64, 64, 17, stroke=0, fill=1)
    if os.path.exists(logo):
        c.drawImage(ImageReader(logo), M + 5, H - 125, 54, 54, mask='auto')
    c.setFillColor(EMERALD)
    c.setFont('J7', 11)
    yaz(c, M + 80, H - 92, ust(T('Kullanım kılavuzu')))
    c.setFillColor(white)
    c.setFont('J8', 22)
    yaz(c, M + 80, H - 116, 'Netice')
    marka(c, M + 80, H - 116, 'Netice', 'J8', 22)

    # Slogan ve kısa tanıtım
    y = H - 175
    y -= para(c, T('Kâğıttan sonuca, saniyeler içinde.'), st_slogan, M, y, 300)
    y -= 12
    y -= para(c, T('Optik formları telefonla okuyun; puan, analiz, karne ve raporlar kendiliğinden hazırlansın. '
                   'Bu kılavuz, ilk açılıştan rapor almaya kadar her adımı gösterir.'), st_kapak, M, y, 290)

    # Öne çıkan dört özellik
    y -= 26
    for m in ('Telefonla optik okuma', 'Otomatik analiz ve karne', 'İnternetsiz çalışır', 'Kayıt gerekmez'):
        cip(c, M, y - 23, T(m))
        y -= 33

    telefon(c, '13_sonuclar', W - M - 300, 470, 140)
    telefon(c, '02_ana', W - M - 160, 520, 160)

    # Alt şerit: indirme çağrısı
    c.setFillColor(INK2)
    c.rect(0, 0, W, 118, stroke=0, fill=1)
    c.setFillColor(white)
    c.setFont('J8', 13)
    yaz(c, M, 88, T('Ücretsiz indirin'))
    c.setFillColor(EMERALD)
    c.setFont('J7', 12)
    yaz(c, W - M, 88, SITE, sag=True)
    rh = (W - 2 * M - 3 * 8) / 4 / ROZET_ORAN
    magaza_rozetleri(c, M, 44, rh)
    c.setFillColor(HexColor('#8C97B8'))
    c.setFont('J5', 8.5)
    yaz(c, M, 20, T('Telefon, tablet ve bilgisayarda'))
    yaz(c, W - M, 20, T('Sürüm') + ' ' + date.today().strftime('%d.%m.%Y') + ' · ' + EPOSTA, sag=True)


ARKA_KARTLAR = [
    ('scan', 'Saniyeler içinde okuma', 'Kamerayı kâğıda tutun; cevaplar anında puana dönüşür.'),
    ('report', 'Hazır raporlar', 'Öğrenci karnesi, sınıf analizi ve resmi rapor tek dokunuşla PDF olur.'),
    ('compare', 'Derin analiz', 'Soru, kazanım ve sınıf bazında güçlü ve zayıf yönleri görün.'),
    ('parents', 'Velilerle paylaşım', 'Karneleri velilere WhatsApp veya e-postayla gönderin.'),
    ('offline', 'İnternetsiz çalışır', 'Verileriniz cihazınızda kalır; hesap açmanız gerekmez.'),
    ('language', '15 dil, her kurum', 'Okul, üniversite, akademi ve kurslar için; ülkenize uygun not sistemi.'),
]


def arka_kapak(c):
    """Bitiş sayfası: neden Netice, Pro denemesi, karekod ve iletişim."""
    if not _SIMGE:
        _SIMGE.update(simgeleri_hazirla(os.path.join(KOK, 'build', 'bolum_simgeleri')))
    c.setFillColor(INK)
    c.rect(0, 0, W, H, stroke=0, fill=1)
    _parilti(c, W + 30, H - 60, 260)
    _parilti(c, 40, 160, 180)

    y = H - 70
    c.setFillColor(EMERALD)
    c.setFont('J7', 11)
    yaz(c, M, y, ust(T('Neden Netice?')))
    y -= 12
    y -= para(c, T('Sınav kâğıtlarını okumaya bugün başlayın.'), st_slogan, M, y, W - 2 * M - 40)
    y -= 8
    y -= para(c, T('Kâğıtları okutun, gerisini Netice\'ye bırakın: puanlar, analizler ve raporlar kendiliğinden hazırlanır.'),
              st_kapak, M, y, W - 2 * M - 40)

    # 2 x 3 özellik kartı
    y -= 22
    kw = (W - 2 * M - 14) / 2
    kh = 76
    for i, (simge, baslik, metin) in enumerate(ARKA_KARTLAR):
        x = M + (i % 2) * (kw + 14)
        ky = y - (i // 2) * (kh + 12) - kh
        c.setFillColor(INK2)
        c.roundRect(x, ky, kw, kh, 14, stroke=0, fill=1)
        c.drawImage(ImageReader(_SIMGE[simge]), x + 14, ky + kh - 50, 36, 36, mask='auto')
        ty = ky + kh - 14
        ty -= para(c, T(baslik), st_kart_b, x + 62, ty, kw - 76)
        para(c, T(metin), st_kart, x + 62, ty - 3, kw - 76)
    y -= 3 * (kh + 12) + 8

    # Pro denemesi (altın zemin, koyu yazı)
    ph = 74
    c.setFillColor(HexColor('#F7D774'))
    c.roundRect(M, y - ph, W - 2 * M, ph, 14, stroke=0, fill=1)
    c.drawImage(ImageReader(_SIMGE['pro']), M + 14, y - ph + 19, 36, 36, mask='auto')
    ty = y - 14
    ty -= para(c, T('Netice Pro\'yu 30 gün ücretsiz deneyin'), st_pro_b, M + 62, ty, W - 2 * M - 76)
    para(c, T('Dönem raporu, kazanım takibi, gelişmiş grafikler ve daha fazlası. Kredi kartı gerekmez.'),
         st_pro, M + 62, ty - 2, W - 2 * M - 76)

    # Alt bölüm: karekod + mağazalar + iletişim
    c.setFillColor(white)
    c.roundRect(M, 52, 110, 110, 12, stroke=0, fill=1)
    karekod(c, 'https://' + SITE, M + 8, 60, 94)
    c.setFillColor(HexColor('#8C97B8'))
    c.setFont('J5', 8.5)
    yaz(c, M + 55, 38, T('Kamerayla okutun'), orta=True)

    x = M + 132
    c.setFillColor(white)
    c.setFont('J8', 13)
    yaz(c, x, 150, T('Ücretsiz indirin'))
    magaza_rozetleri(c, x, 104, 36, sutun=2)
    c.setFillColor(EMERALD)
    c.setFont('J7', 12)
    yaz(c, x, 46, SITE)
    c.setFillColor(HexColor('#C9D2EA'))
    c.setFont('J5', 9.5)
    yaz(c, W - M, 46, T('İletişim:') + ' ' + EPOSTA, sag=True)
    c.setFillColor(EMERALD)
    c.setFont('J7', 10)
    yaz(c, W - M, 22, T('Kâğıttan sonuca, saniyeler içinde.'), sag=True)


def bolum_kapagi(c, no, sayfa_baslari, sayfa_no):
    """Her bölümün başında koyu zeminli, büyük simgeli kapak sayfası."""
    ad = T(dict(BOLUMLER)[no])
    acik, koyu = bolum_rengi(no), bolum_rengi(no, koyu=True)
    c.setFillColor(INK)
    c.rect(0, 0, W, H, stroke=0, fill=1)
    # bölüm renginde yumuşak ışıma
    for i, a in enumerate([0.05, 0.06, 0.07, 0.09, 0.11]):
        c.setFillColor(Color(acik.red, acik.green, acik.blue, alpha=a))
        c.circle(W * 0.82, H * 0.70, 330 - i * 60, stroke=0, fill=1)
    # optik form esintisi: köşede küçük daire ızgarası
    c.setStrokeColor(Color(1, 1, 1, alpha=0.10))
    c.setLineWidth(1)
    for r_ in range(6):
        for k in range(5):
            x = (M + 8 + k * 16) if not RTL else (W - M - 8 - k * 16)
            y = 70 + r_ * 16
            if (r_ * 5 + k) % 7 == 3:
                c.setFillColor(Color(acik.red, acik.green, acik.blue, alpha=0.55))
                c.circle(x, y, 5, stroke=0, fill=1)
            else:
                c.circle(x, y, 5, stroke=1, fill=0)
    # büyük simge
    sx = W - M - 150 if RTL else M - 10
    bolum_simgesi(c, no, sx, H - 300, 160)
    # dev bölüm numarası (arka planda)
    c.setFillColor(Color(1, 1, 1, alpha=0.06))
    c.setFont('J8', 260)
    if RTL:
        c.drawString(M - 10, H - 330, no)
    else:
        c.drawRightString(W - M + 10, H - 330, no)
    c.setFillColor(acik)
    c.setFont('J7', 12)
    etiket = f'第{no}章' if CJK else f'{ust(T("BÖLÜM"))} {no}'
    yaz(c, W - M if RTL else M, H - 345, etiket, sag=RTL)
    c.setFillColor(white)
    st = ParagraphStyle('bk', fontName='J8', fontSize=34, leading=40, textColor=white,
                        alignment=2 if RTL else 0, shaping=int(SHAPE))
    alt = H - 360 - para(c, ad, st, M, H - 360, W - 2 * M)
    c.setStrokeColor(acik)
    c.setLineWidth(3)
    c.line(W - M - 56 if RTL else M, alt - 18, W - M if RTL else M + 56, alt - 18)
    # konular
    y = alt - 52
    sira = [i for i, s in enumerate(SAYFALAR) if s['bolum'] == no]
    for j, i in enumerate(sira):
        s = SAYFALAR[i]
        c.setFillColor(Color(1, 1, 1, alpha=0.06))
        c.roundRect(M, y - 12, W - 2 * M, 30, 10, stroke=0, fill=1)
        c.setFillColor(acik)
        c.setFont('J8', 11)
        num = f'{j + 1:02d}'
        c.setFillColor(white)
        c.setFont('J6', 12)
        if RTL:
            c.setFillColor(acik)
            c.setFont('J8', 11)
            c.drawRightString(W - M - 14, y, num)
            c.setFillColor(white)
            c.setFont('J6', 12)
            yaz(c, W - M - 46, y, T(s['baslik']), sag=True)
            c.setFillColor(HexColor('#8C97B8'))
            c.setFont('J7', 11)
            c.drawString(M + 14, y, str(sayfa_baslari['_s'][i]))
        else:
            c.setFillColor(acik)
            c.setFont('J8', 11)
            c.drawString(M + 14, y, num)
            c.setFillColor(white)
            c.setFont('J6', 12)
            yaz(c, M + 46, y, T(s['baslik']))
            c.setFillColor(HexColor('#8C97B8'))
            c.setFont('J7', 11)
            c.drawRightString(W - M - 14, y, str(sayfa_baslari['_s'][i]))
        y -= 38
        if y < 150:
            break
    c.setFillColor(HexColor('#8C97B8'))
    c.setFont('J5', 8)
    yaz(c, M, 22, 'Netice · ' + T('Kullanım kılavuzu'))
    c.drawRightString(W - M, 22, str(sayfa_no))


def icindekiler(c, sayfa_baslari):
    c.setFillColor(IVORY)
    c.rect(0, 0, W, H, stroke=0, fill=1)
    c.setFillColor(INK)
    c.setFont('J8', 26)
    yaz(c, W - M if RTL else M, H - 80, T('İçindekiler'), sag=RTL)
    y = H - 120
    for no, ad in BOLUMLER:
        c.setFillColor(white)
        c.setStrokeColor(LINE)
        c.roundRect(M, y - 32, W - 2 * M, 42, 12, stroke=1, fill=1)
        bolum_simgesi(c, no, M + 8, y - 30, 38)
        c.setFillColor(INK)
        c.setFont('J7', 13)
        yaz(c, M + 52, y - 8, f'{no}. ' + T(ad))
        konular = [T(s['baslik']) for s in SAYFALAR if s['bolum'] == no]
        c.setFillColor(MUTED)
        c.setFont('J', 8.5)
        satir = '  ·  '.join(konular)
        while pdfmetrics.stringWidth(gorsel(satir), 'J', 8.5) > W - 2 * M - 110 and len(konular) > 1:
            konular = konular[:-1]
            satir = '  ·  '.join(konular) + '  …'
        yaz(c, M + 50, y - 22, satir)
        c.setFillColor(EMERALD_D)
        c.setFont('J8', 13)
        c.drawRightString(W - M - 16, y - 16, str(sayfa_baslari[no]))
        y -= 50
    # Hızlı başlangıç
    y -= 14
    c.setFillColor(INK)
    c.setFont('J8', 16)
    yaz(c, W - M if RTL else M, y, T('Beş adımda ilk sınavınız'), sag=RTL)
    y -= 18
    adim = [T(a) for a in ['Öğrencileri\nekleyin', 'Sınavı\noluşturun', 'Formu\nyazdırın', 'Kâğıtları\nokutun', 'Raporu\nalın']]
    bw = (W - 2 * M - 4 * 22) / 5
    for i, a in enumerate(adim):
        x = M + i * (bw + 22)
        c.setFillColor(INK if i % 2 == 0 else INK2)
        c.roundRect(x, y - 78, bw, 70, 12, stroke=0, fill=1)
        bolum_simgesi(c, ['2', '3', '4', '5', '6'][i], x + bw / 2 - 15, y - 22, 30)
        c.setFillColor(white)
        c.setFont('J7', 10)
        for j, satir in enumerate(a.split('\n')):
            yaz(c, x + bw / 2, y - 46 - j * 13, satir, orta=True)
        if i < 4:
            ok(c, x + bw + 3, y - 43, x + bw + 19, y - 43)


def main():
    from reportlab.pdfgen import canvas
    os.makedirs(os.path.dirname(CIKTI), exist_ok=True)
    c = canvas.Canvas(CIKTI, pagesize=A4)
    c.setTitle('Netice · ' + T('Kullanım kılavuzu'))
    c.setAuthor('Netice')
    # sayfa numaraları: kapak 1, içindekiler 2, bölüm sayfaları 3'ten başlar
    # Her bölümün önüne bir kapak sayfası gelir. basi[bölüm] = kapak sayfası,
    # basi['_s'][i] = i. konunun sayfası.
    basi = {'_s': {}}
    no = 3
    for i, s in enumerate(SAYFALAR):
        if s['bolum'] not in basi:
            basi[s['bolum']] = no
            no += 1
        basi['_s'][i] = no
        no += 1
    kapak(c)
    c.showPage()
    icindekiler(c, basi)
    c.showPage()
    for i, s in enumerate(SAYFALAR):
        if basi[s['bolum']] == basi['_s'][i] - 1:
            bolum_kapagi(c, s['bolum'], basi, basi[s['bolum']])
            c.showPage()
        adim_sayfasi(c, s, basi['_s'][i])
        c.showPage()
    arka_kapak(c)
    c.showPage()
    c.save()
    print(CIKTI, no, 'sayfa')


if __name__ == '__main__':
    main()
