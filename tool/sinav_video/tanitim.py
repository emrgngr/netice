#!/usr/bin/env python3
"""Netice Sınav tanıtım videoları.

  python3 tool/sinav_video/tanitim.py kisa|detay|kolluk|kolluk_kisa|kolluk_detay [--cihaz=mobil|masaustu] [--sessiz]
      kisa  = 30 sn tanıtım, detay = bölüm bölüm rehber,
      kolluk = Netice Kolluk tanıtımı (~2,5 dk), kolluk_kisa = Netice Kolluk 30 sn
      kolluk_detay = Netice Kolluk bölüm bölüm (senaryoda 'kolluk_bolumler') ve hepsi bir arada
      mobil = dikey 1080x1920, telefon ekranları ('ekran', 'kutu')
      masaustu = yatay 1920x1080, bilgisayar ekranları ('ekran_pc', 'kutu_pc')
  python3 tool/sinav_video/tanitim.py kisa --cihaz=masaustu --kare=k_ozet:2.5   tek kare (PNG) deneme

Girdi
  tool/sinav_video/senaryo_<dil>.json     sahneler, anlatım, işaretler
  sinav/build/ekranlar/<ad>_gece.png       cd sinav && flutter test tool/ekranlar_test.dart
  build/sinav_video/audio/<sahne>.mp3      seslendirme (seslendir.py --sinav); yoksa süre
                                           metin uzunluğundan tahmin edilir (--sessiz)
  build/video/muzik.mp3                    isteğe bağlı fon müziği (konuşmada kısılır)
Çıktı (build/sinav_video/<cihaz>/; yön = dikey | yatay)
  kisa:  netice_sinav_30sn_<yön>.mp4
  kolluk: netice_kolluk_tanitim_<yön>.mp4, kolluk_kisa: netice_kolluk_30sn_<yön>.mp4
  kolluk_detay: netice_kolluk_rehber_<yön>.mp4, bolumler/netice_kolluk_NN_<bölüm>_<yön>.mp4,
         kolluk_youtube_bolum_zamanlari.txt
  detay: netice_sinav_tanitim_detayli_<yön>.mp4, bolumler/netice_sinav_NN_<bölüm>_<yön>.mp4,
         youtube_bolum_zamanlari.txt
"""
import json
import math
import os
import re
import shutil
import subprocess
import sys
from multiprocessing import Pool

from PIL import Image, ImageDraw, ImageFilter, ImageFont

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
HERE = os.path.dirname(os.path.abspath(__file__))
MODE = sys.argv[1] if len(sys.argv) > 1 and not sys.argv[1].startswith('-') else 'kisa'
LANG = next((a.split('=', 1)[1] for a in sys.argv if a.startswith('--dil=')), 'tr')
SILENT = '--sessiz' in sys.argv
KARE = next((a.split('=', 1)[1] for a in sys.argv if a.startswith('--kare=')), None)
SHOTS = next((a.split('=', 1)[1] for a in sys.argv if a.startswith('--ekranlar=')), f'{ROOT}/sinav/build/ekranlar')
# Cihaz: mobil = dikey 9:16 telefon ekranlarıyla; masaustu = yatay 16:9 bilgisayar ekranlarıyla.
CIHAZ = next((a.split('=', 1)[1] for a in sys.argv if a.startswith('--cihaz=')), 'mobil')
ROOT_OUT = f'{ROOT}/build/sinav_video'
AUDIO = f'{ROOT_OUT}/audio'
OUT = f'{ROOT_OUT}/{CIHAZ}'
VERT = CIHAZ == 'mobil'
PC = not VERT
W, H, FPS = (1080, 1920, 30) if VERT else (1920, 1080, 30)
KISA = MODE in ('kisa', 'kolluk_kisa')   # 30 sn'lik videolar
KOLLUK = MODE.startswith('kolluk')   # Netice Kolluk tanıtımı: kalkan logolu
DETAY_KOLLUK = MODE == 'kolluk_detay'   # Netice Kolluk bölüm bölüm
TEK = MODE in ('kisa', 'kolluk_kisa', 'kolluk')   # bölümsüz, tek parça videolar (senaryodaki aynı adlı liste)
LEAD = 0.25 if KISA else 0.35   # sahne başında sesten önceki boşluk
TAIL = 0.3 if KISA else 0.75
LIMIT = 30.0 if KISA else None   # kısa video bu süreyi aşmaz (ses gerekirse biraz hızlanır)
FADE_IN, FADE_OUT = 0.35, 0.3

# Zümrüt Gece renkleri (sinav/lib/ui/theme.dart, gece).
BG1 = (8, 16, 42)
BG2 = (13, 24, 56)
CARD = (17, 29, 66)
INK = (255, 255, 255)
SUB = (183, 192, 221)
MUTE = (135, 146, 181)
TEAL = (45, 212, 191)
TEAL2 = (94, 234, 212)
EM = (16, 185, 129)
BTN = (5, 135, 95)     # zümrüt düğme: üzerindeki yazı her zaman beyaz
GOLD = (251, 191, 36)
KOLLUK_ALTIN = (243, 210, 122)  # sitedeki altın sarısı #F3D27A

FONTS = {
    'reg': f'{ROOT}/sinav/assets/fonts/PlusJakartaSans_500Medium.ttf',
    'semi': f'{ROOT}/sinav/assets/fonts/PlusJakartaSans_600SemiBold.ttf',
    'bold': f'{ROOT}/sinav/assets/fonts/PlusJakartaSans_700Bold.ttf',
    'xbold': f'{ROOT}/sinav/assets/fonts/PlusJakartaSans_800ExtraBold.ttf',
    'anton': f'{ROOT}/tool/magaza/fontlar/Anton-Regular.ttf',
    'bebas': f'{ROOT}/tool/magaza/fontlar/BebasNeue-Regular.ttf',
    'el': f'{ROOT}/tool/magaza/fontlar/Caveat-Variable.ttf',
    'serif': f'{ROOT}/tool/magaza/fontlar/DMSerifDisplay-Italic.ttf',
}
_fc = {}

# Latin dışı diller: her yazı türü için önce dilin Noto yazı tipi denenir (kök assets/pdf_fonts).
_PDF = f'{ROOT}/assets/pdf_fonts'
_NOTO = {
    'ar': (f'{_PDF}/NotoSansArabic-Regular.ttf', f'{_PDF}/NotoSansArabic-Bold.ttf'),
    'zh': (f'{_PDF}/NotoSansSC-Regular.ttf', f'{_PDF}/NotoSansSC-Regular.ttf'),
    'ja': (f'{_PDF}/NotoSansJP-Regular.ttf', f'{_PDF}/NotoSansJP-Regular.ttf'),
    'ko': (f'{_PDF}/NotoSansKR-Regular.ttf', f'{_PDF}/NotoSansKR-Regular.ttf'),
    'hi': (f'{_PDF}/NotoSansDevanagari-Regular.ttf', f'{_PDF}/NotoSansDevanagari-Regular.ttf'),
    'ru': (f'{_PDF}/NotoSans-Regular.ttf', f'{_PDF}/NotoSans-Bold.ttf'),
}
RTL = LANG == 'ar'
DIR = 'rtl' if RTL else None
NOSPACE = LANG in ('zh', 'ja')
_LAYOUT = {'layout_engine': ImageFont.Layout.RAQM} if LANG in ('ar', 'hi') else {}
_CHARS = set()   # senaryodaki tüm harfler (main() doldurur): yazı tipi bunları kapsamalı
_path_cache = {}


def _covers(path, chars):
    try:
        from fontTools.ttLib import TTFont
    except ImportError:  # fontTools yoksa yalnız dil eşlemesi kullanılır
        return True
    cmap = TTFont(path, lazy=True).getBestCmap()
    return all(ord(ch) in cmap for ch in chars)


def font_path(kind):
    """Yazı türünün bu dilde kullanılacak dosyası: senaryodaki harflerin hepsini çizebilen ilk aday."""
    if kind in _path_cache:
        return _path_cache[kind]
    bold = kind in ('bold', 'xbold', 'anton', 'bebas', 'semi')
    cands = []
    if LANG in _NOTO:
        cands.append(_NOTO[LANG][1 if bold else 0])
    cands += [FONTS[kind], FONTS['xbold' if bold else 'reg'], f'{_PDF}/NotoSans-Bold.ttf' if bold else f'{_PDF}/NotoSans-Regular.ttf']
    chars = {ch for ch in _CHARS if not ch.isspace() and ord(ch) > 0x7F and not 0x2000 <= ord(ch) <= 0x2BFF and ord(ch) < 0x1F000}
    pick = next((c for c in cands if os.path.exists(c) and _covers(c, chars)), cands[0])
    _path_cache[kind] = pick
    return pick


def F(kind, size):
    k = (kind, size)
    if k not in _fc:
        path = font_path(kind)
        f = ImageFont.truetype(path, size, **_LAYOUT)
        if path != FONTS[kind]:
            kind = 'other'
        if kind == 'el':
            try:
                f.set_variation_by_axes([700])
            except Exception:  # noqa: BLE001
                pass
        _fc[k] = f
    return _fc[k]


def ease_out(x):
    x = max(0.0, min(1.0, x))
    return 1 - (1 - x) ** 3


def ease_back(x):
    x = max(0.0, min(1.0, x))
    c1 = 1.70158
    c3 = c1 + 1
    return 1 + c3 * (x - 1) ** 3 + c1 * (x - 1) ** 2


def clamp(x, a=0.0, b=1.0):
    return max(a, min(b, x))


def duration(path):
    out = subprocess.run(['ffprobe', '-v', 'error', '-show_entries', 'format=duration', '-of', 'csv=p=0', path],
                         capture_output=True, text=True).stdout.strip()
    return float(out or 0)


def tl(d, s, fnt):
    return d.textlength(s, font=fnt, direction=DIR)


def upper(s):
    """Büyük harf (Türkçe/Azericede i → İ)."""
    return s.replace('i', 'İ').upper() if LANG in ('tr', 'az') else s.upper()


def wrap(d, text, fnt, width):
    lines = []
    sep = '' if NOSPACE else ' '
    for para in text.split('\n'):
        cur = ''
        for w in (list(para) if NOSPACE else para.split(' ')):
            t = (cur + sep + w) if cur else w
            # Çince/Japoncada satır başına noktalama düşmez.
            if tl(d, t, fnt) <= width or not cur or (NOSPACE and w in '。、，．！？」』）)!?.,:;：；'):
                cur = t
            else:
                lines.append(cur)
                cur = w
        lines.append(cur)
    return lines


# ---------------------------------------------------------------- arka plan
def make_bg():
    import numpy as np
    yy, xx = np.mgrid[0:H, 0:W].astype(np.float32)
    k = np.clip(yy / H * 0.7 + xx / W * 0.3, 0, 1)[..., None]
    arr = np.array(BG2, np.float32) * (1 - k) + np.array(BG1, np.float32) * k
    bg = Image.fromarray(arr.astype(np.uint8), 'RGB').convert('RGBA')
    glow = Image.new('RGBA', (W, H), (0, 0, 0, 0))
    g = ImageDraw.Draw(glow)
    g.ellipse([W * 0.45, -H * 0.35, W * 1.3, H * 0.45], fill=TEAL + (52,))
    g.ellipse([-W * 0.35, H * 0.55, W * 0.45, H * 1.35], fill=EM + (44,))
    glow = glow.filter(ImageFilter.GaussianBlur(170))
    bg = Image.alpha_composite(bg, glow)
    tex = Image.new('RGBA', (W, H), (0, 0, 0, 0))
    t = ImageDraw.Draw(tex)
    step = 58
    for y in range(30, H, step):     # silik 4x4 ızgara dokusu (Netice logosu)
        for x in range(30, W, step):
            t.ellipse([x - 3, y - 3, x + 3, y + 3], fill=(255, 255, 255, 14))
    return Image.alpha_composite(bg, tex)


BG = None


def kolluk_logo(h):
    """Netice Kolluk yatay logosu: Netice ızgarası (kolluk_kalkan.png, kullanıcı kararı 2026-12-16) + "Netice" + KOLLUK."""
    key = ('kolluk', h)
    if key in _fc:
        return _fc[key]
    sh = Image.open(f'{HERE}/kolluk_kalkan.png').convert('RGBA')
    sh = sh.crop(sh.getbbox())
    sh = sh.resize((round(h * sh.width / sh.height), h), Image.LANCZOS)
    f1 = ImageFont.truetype(FONTS['xbold'], round(h * 0.40))
    # KOLLUK: sitedeki altın sarısı, N'nin altından başlar, "Netice" genişliğine tam oturur
    # (kullanıcı kararı 2026-12-15, seçenek C · Büyük KOLLUK; uygulamadaki KollukLockup ile aynı oran).
    f2 = ImageFont.truetype(FONTS['xbold'], round(h * 0.40 * 0.62))
    d0 = ImageDraw.Draw(Image.new('RGBA', (1, 1)))
    w1 = d0.textlength('Netice', font=f1)
    harf = [d0.textlength(ch, font=f2) for ch in 'KOLLUK']
    tw = round(max(w1, sum(harf)))
    gap = max(0, (tw - sum(harf)) / 5)
    im = Image.new('RGBA', (sh.width + round(h * 0.2) + tw + 4, h), (0, 0, 0, 0))
    im.alpha_composite(sh, (0, 0))
    d = ImageDraw.Draw(im)
    x0 = sh.width + round(h * 0.2)
    d.text((x0, h * 0.50), 'Netice', font=f1, fill=INK + (255,), anchor='ls')
    x = x0
    for ch, cw in zip('KOLLUK', harf):
        d.text((x, h * 0.84), ch, font=f2, fill=KOLLUK_ALTIN + (255,), anchor='ls')
        x += cw + gap
    _fc[key] = im
    return im


def logo(h):
    """Gece logosu (lacivert zemin saydamlaştırılır); Netice Kolluk videolarında kalkan logosu."""
    if KOLLUK:
        return kolluk_logo(h)
    key = ('logo', h)
    if key in _fc:
        return _fc[key]
    im = Image.open(f'{HERE}/logo_gece.png').convert('RGB')
    import numpy as np
    a = np.asarray(im).astype(np.int32)
    dist = np.abs(a - np.array([15, 27, 61])).sum(axis=2)
    alpha = np.clip((dist - 18) * 6, 0, 255).astype(np.uint8)
    rgba = Image.fromarray(np.dstack([a.astype(np.uint8), alpha]), 'RGBA')
    # Sağdaki ince dikey çizgiyi (kaynak dosyadaki kenar) at: boşlukla ayrılmış dar sütun grupları.
    cols = (alpha > 40).sum(axis=0)
    runs, x = [], 0
    while x < len(cols):
        if cols[x]:
            s0 = x
            while x < len(cols) and cols[x]:
                x += 1
            runs.append((s0, x))
        x += 1
    while runs and runs[-1][1] - runs[-1][0] < 8 and len(runs) > 1:
        runs.pop()
    bb = rgba.getbbox()
    rgba = rgba.crop((runs[0][0], bb[1], runs[-1][1], bb[3]))
    rgba = rgba.resize((round(h * rgba.width / rgba.height), h), Image.LANCZOS)
    _fc[key] = rgba
    return rgba


# ---------------------------------------------------------------- cihazlar
_dev = {}


# Netice Kolluk'un kendi ekranları (cd sinav && flutter test tool/kolluk/onizleme_test.dart
# --dart-define=NETICE_APP=kolluk): senaryoda 'kolluk:<ad>' diye yazılır.
KOLLUK_SHOTS = next((a.split('=', 1)[1] for a in sys.argv if a.startswith('--kolluk_ekranlar=')), f'{ROOT}/sinav/build/kolluk_uygulama')


def shot_path(name):
    if name.startswith('kolluk:'):
        return f'{KOLLUK_SHOTS}/{name[len("kolluk:"):]}_gece.png'
    return f'{SHOTS}/{name}_gece.png'


def phone(name, h):
    key = ('p', name, h)
    if key in _dev:
        return _dev[key]
    shot = Image.open(shot_path(name)).convert('RGB')
    w = round(h * shot.width / shot.height)
    bez, pad = 14, 70
    ow, oh = w + 2 * bez, h + 2 * bez
    lay = Image.new('RGBA', (ow + 2 * pad, oh + 2 * pad), (0, 0, 0, 0))
    sh = Image.new('RGBA', lay.size, (0, 0, 0, 0))
    ImageDraw.Draw(sh).rounded_rectangle([pad + 8, pad + 34, pad + ow - 8, pad + oh + 14], 64, fill=(0, 0, 0, 170))
    lay = Image.alpha_composite(lay, sh.filter(ImageFilter.GaussianBlur(30)))
    d = ImageDraw.Draw(lay)
    d.rounded_rectangle([pad, pad, pad + ow, pad + oh], 62, fill=(20, 26, 44, 255), outline=(78, 92, 130, 255), width=3)
    scr = shot.resize((w, h), Image.LANCZOS)
    m = Image.new('L', (w, h), 0)
    ImageDraw.Draw(m).rounded_rectangle([0, 0, w - 1, h - 1], 50, fill=255)
    lay.paste(scr, (pad + bez, pad + bez), m)
    d.rounded_rectangle([pad + ow / 2 - 50, pad + bez + 12, pad + ow / 2 + 50, pad + bez + 40], 14, fill=(6, 8, 16, 255))
    info = dict(img=lay, ox=pad + bez, oy=pad + bez, sw=w, sh=h, scale=w / 390.0)
    _dev[key] = info
    return info


def laptop(name, w):
    key = ('l', name, w)
    if key in _dev:
        return _dev[key]
    shot = Image.open(shot_path(name)).convert('RGB')
    h = round(w * shot.height / shot.width)
    bez, pad, base = 18, 60, 34
    ow, oh = w + 2 * bez, h + 2 * bez
    lay = Image.new('RGBA', (ow + 2 * pad + 120, oh + 2 * pad + base), (0, 0, 0, 0))
    cx0 = pad + 60
    sh = Image.new('RGBA', lay.size, (0, 0, 0, 0))
    ImageDraw.Draw(sh).rounded_rectangle([cx0 + 10, pad + 40, cx0 + ow - 10, pad + oh + base + 10], 30, fill=(0, 0, 0, 160))
    lay = Image.alpha_composite(lay, sh.filter(ImageFilter.GaussianBlur(30)))
    d = ImageDraw.Draw(lay)
    d.rounded_rectangle([cx0, pad, cx0 + ow, pad + oh], 26, fill=(20, 26, 44, 255), outline=(78, 92, 130, 255), width=3)
    lay.paste(shot.resize((w, h), Image.LANCZOS), (cx0 + bez, pad + bez))
    d.rounded_rectangle([cx0 - 60, pad + oh, cx0 + ow + 60, pad + oh + base], 14, fill=(52, 62, 92, 255))
    d.rounded_rectangle([cx0 + ow / 2 - 110, pad + oh, cx0 + ow / 2 + 110, pad + oh + 12], 6, fill=(34, 42, 66, 255))
    info = dict(img=lay, ox=cx0 + bez, oy=pad + bez, sw=w, sh=h, scale=w / 1366.0)
    _dev[key] = info
    return info


def place(frame, info, cx, top, zoom=1.0):
    """Cihazı yerleştirir; ekran içi mantıksal noktayı çerçeve noktasına çeviren fonksiyon döner."""
    img = info['img']
    if abs(zoom - 1) > 1e-3:
        img = img.resize((round(img.width * zoom), round(img.height * zoom)), Image.BILINEAR)
    x0 = round(cx - img.width / 2)
    y0 = round(top - (zoom - 1) * info['img'].height / 2)
    lay = Image.new('RGBA', frame.size, (0, 0, 0, 0))
    lay.paste(img, (x0, y0), img)
    frame.alpha_composite(lay)
    s = info['scale'] * zoom

    def to_frame(x, y):
        return x0 + info['ox'] * zoom + x * s, y0 + info['oy'] * zoom + y * s
    return to_frame


# ---------------------------------------------------------------- yazı ve işaret
def text(frame, xy, s, fnt, fill, a=1.0, anchor='la'):
    if a <= 0:
        return
    lay = Image.new('RGBA', frame.size, (0, 0, 0, 0))
    ImageDraw.Draw(lay).text(xy, s, font=fnt, fill=fill + (round(255 * a),), anchor=anchor, direction=DIR)
    frame.alpha_composite(lay)


def pill(frame, cx, cy, s, fnt, bg, fg=INK, a=1.0, pad=(26, 14), anchor='mm', scale=1.0):
    if a <= 0:
        return (0, 0, 0, 0)
    d = ImageDraw.Draw(frame)
    tw = tl(d, s, fnt)
    asc, desc = fnt.getmetrics()
    th = asc + desc
    w, h = tw + 2 * pad[0], th + 2 * pad[1]
    lay = Image.new('RGBA', (int(w) + 4, int(h) + 4), (0, 0, 0, 0))
    ld = ImageDraw.Draw(lay)
    ba = bg[3] if len(bg) > 3 else 255
    ld.rounded_rectangle([0, 0, w, h], h / 2, fill=bg[:3] + (round(ba * a),))
    ld.text((w / 2, h / 2), s, font=fnt, fill=fg + (round(255 * a),), anchor='mm', direction=DIR)
    if scale != 1.0:
        lay = lay.resize((max(1, round(lay.width * scale)), max(1, round(lay.height * scale))), Image.BILINEAR)
    x = cx - lay.width / 2 if anchor[0] == 'm' else (cx if anchor[0] == 'l' else cx - lay.width)
    y = cy - lay.height / 2
    frame.alpha_composite(lay, (round(x), round(y)))
    return (x, y, x + lay.width, y + lay.height)


def ring(frame, box, t, label=None):
    """Kutu işareti: parlayan zümrüt halka + el yazısıyla etiket (t: işaret çıktıktan sonraki saniye)."""
    if t < 0:
        return
    p = ease_back(t / 0.45)
    a = clamp(t / 0.2)
    x1, y1, x2, y2 = box
    cx, cy = (x1 + x2) / 2, (y1 + y2) / 2
    k = 1.25 - 0.25 * p
    x1, x2 = cx + (x1 - cx) * k - 8, cx + (x2 - cx) * k + 8
    y1, y2 = cy + (y1 - cy) * k - 8, cy + (y2 - cy) * k + 8
    pulse = 0.5 + 0.5 * math.sin(t * 4.0)
    lay = Image.new('RGBA', frame.size, (0, 0, 0, 0))
    d = ImageDraw.Draw(lay)
    d.rounded_rectangle([x1, y1, x2, y2], 22, outline=TEAL + (round(150 * a),), width=16)
    lay = lay.filter(ImageFilter.GaussianBlur(10 + 4 * pulse))
    d = ImageDraw.Draw(lay)
    # Parlama yalnız dışarıda kalır; halkanın içindeki yazı soluklaşmaz.
    d.rounded_rectangle([x1, y1, x2, y2], 20, fill=(0, 0, 0, 0))
    d.rounded_rectangle([x1, y1, x2, y2], 20, outline=TEAL2 + (round(255 * a),), width=6)
    frame.alpha_composite(lay)
    if label:
        la = clamp((t - 0.15) / 0.3)
        fnt = F('el', 58 if VERT else 50)
        ly = y1 - (46 if VERT else 40)
        if ly < 120:
            ly = y2 + (46 if VERT else 40)
        lx = clamp((x1 + x2) / 2, 220, W - 220) if VERT else (x1 + x2) / 2
        pill(frame, lx, ly, label, fnt, BTN, a=la, pad=(26, 4), scale=0.8 + 0.2 * ease_back(la))


def rozet(frame, x, y, s, t, anchor='mm'):
    """Yenilik rozeti (ör. 'YENİ SÜRÜM 1.0.1'): zümrüt zemin, beyaz yazı."""
    a = ease_back((t - 0.25) / 0.45)
    if a > 0:
        pill(frame, x, y, s, F('bebas', 46 if VERT else 38), BTN, fg=INK, a=clamp(a), pad=(26, 8), anchor=anchor,
             scale=0.7 + 0.3 * a)


def check(frame, x, y, r, a):
    lay = Image.new('RGBA', frame.size, (0, 0, 0, 0))
    d = ImageDraw.Draw(lay)
    d.ellipse([x - r, y - r, x + r, y + r], fill=BTN + (round(255 * a),))
    d.line([(x - r * 0.45, y + r * 0.02), (x - r * 0.1, y + r * 0.38), (x + r * 0.5, y - r * 0.35)],
           fill=(255, 255, 255, round(255 * a)), width=max(3, round(r * 0.22)), joint='curve')
    frame.alpha_composite(lay)


# ---------------------------------------------------------------- zamanlama
def words_at(sc, word):
    """Sözcüğün anlatımdaki konumu (0–1, karakter oranı)."""
    m = sc['metin']
    i = m.find(word)
    if i < 0:
        i = m.lower().find(word.lower())
    return (i / max(1, len(m))) if i >= 0 else 0.3


def chunks(s, max_words):
    """Alt yazı parçaları: cümle ve virgülde bölünür, uzun parça sözcük sayısıyla."""
    if NOSPACE:
        # Çince/Japonca: boşluk yok; noktalamada bölünür, parça en çok ~2,5 sözcük boyu karakter.
        limit = max_words * 2 + 2
        out, cur = [], ''
        for part in re.split(r'(?<=[。！？；，、!?;,])', s.strip()):
            if cur and len(cur) + len(part) > limit:
                out.append(cur)
                cur = ''
            cur += part
            while len(cur) > limit + 4:
                out.append(cur[:limit])
                cur = cur[limit:]
        if cur:
            out.append(cur)
        return out
    out = []
    for part in re.split(r'(?<=[.!?;:])\s+', s.strip()):
        words = part.split()
        while len(words) > max_words:
            # Virgülde bölmeyi tercih et.
            cut = next((i + 1 for i in range(max_words - 1, 2, -1) if words[i].endswith(',')), max_words)
            out.append(' '.join(words[:cut]))
            words = words[cut:]
        if words:
            out.append(' '.join(words))
    return out


class Seg:
    """Tek sahne: süre, ses ve çizim için gerekenler."""

    def __init__(self, sc, idx, chapter=None, chapter_no=0, title_card=False):
        self.sc, self.idx, self.chapter, self.chapter_no, self.title_card = sc, idx, chapter, chapter_no, title_card
        self.audio = None
        self.tempo = 1.0
        if title_card:
            self.voice = 0.0
            self.dur = 2.4
            return
        a = f'{AUDIO}/{sc["id"]}.mp3'
        if not SILENT and os.path.exists(a):
            self.audio = a
            self.voice = duration(a)
        else:
            self.voice = max(1.5, len(sc['metin']) / (15.5 if VERT else 14.5))
        extra = 1.4 if sc['tur'] == 'kapanis' else 0
        self.dur = LEAD + self.voice + TAIL + extra
        c = chunks(sc['metin'], 6 if VERT else 11)
        total = sum(len(x) + 1 for x in c)
        self.subs, acc = [], 0
        for x in c:
            st = LEAD + self.voice * acc / total
            acc += len(x) + 1
            self.subs.append((st, LEAD + self.voice * acc / total, x))

    def at(self, word):
        return LEAD + self.voice * words_at(self.sc, word)


# ---------------------------------------------------------------- sahneler
def subtitle(frame, seg, t):
    if seg.title_card:
        return
    cur = next(((s, e, x) for s, e, x in seg.subs if s <= t < e + 0.15), None)
    if not cur:
        return
    s, e, x = cur
    a = clamp((t - s) / 0.15) * clamp((e + 0.15 - t) / 0.15) if t > e else clamp((t - s) / 0.15)
    fnt = F('bold', 48 if VERT else 36)
    d = ImageDraw.Draw(frame)
    tur = seg.sc.get('tur')
    # Yatayda telefonlu sahnede alt yazı sol sütunda kalır (telefonun üstüne binmez).
    cx, width, base = W / 2, W - (160 if VERT else 520), (H - 150 if VERT else H - 92)
    if PC and tur in ('ekran', 'pc'):
        base = H - 46
    lines = wrap(d, x, fnt, width)
    lh = (66 if VERT else 48)
    y0 = base - lh * (len(lines) - 1) / 2
    for i, ln in enumerate(lines):
        tw = tl(d, ln, fnt)
        lay = Image.new('RGBA', frame.size, (0, 0, 0, 0))
        ld = ImageDraw.Draw(lay)
        cy = y0 + i * lh
        ld.rounded_rectangle([cx - tw / 2 - 22, cy - lh / 2 - 2, cx + tw / 2 + 22, cy + lh / 2 + 2], 14,
                             fill=(4, 8, 22, round(200 * a)))
        ld.text((cx, cy), ln, font=fnt, fill=(255, 255, 255, round(255 * a)), anchor='mm', direction=DIR)
        frame.alpha_composite(lay)


_yer = {}


def isaret_yeri(ekran, bul):
    """'bul' yazısının ya da '#anahtar'ın ekrandaki kutusu (bolum_ekranlar_test.dart'ın yazdığı .json)."""
    if ekran not in _yer:
        _yer[ekran] = json.load(open(shot_path(ekran)[:-4] + '.json', encoding='utf-8'))
    v = _yer[ekran]
    if bul.startswith('#'):
        uyan = [x['r'] for x in v if x.get('k') == bul[1:]]
    else:
        # Tam eşleşen yazı, yoksa onunla başlayan, yoksa içinde geçen.
        uyan = ([x['r'] for x in v if x.get('t', '').strip() == bul] or [x['r'] for x in v if x.get('t', '').strip().startswith(bul)]
                or [x['r'] for x in v if bul in x.get('t', '')])
    if not uyan:
        raise SystemExit(f'işaret bulunamadı: {ekran}: {bul}')
    x1, y1, x2, y2 = uyan[0]
    ew, eh = (390, 844) if ':tel_' in ekran else (1366, 820)
    return max(4, x1 - 4), max(4, y1 - 4), min(ew - 4, x2 + 4), min(eh - 4, y2 + 4)


def marks(frame, seg, t, to_frame, second=False):
    for m in seg.sc.get('isaretler', []):
        if bool(m.get('ekran2')) != second:
            continue
        st = seg.at(m['kelime'])
        if DETAY_KOLLUK and any(st < seg.at(x['kelime']) <= t for x in seg.sc['isaretler'] if bool(x.get('ekran2')) == second):
            continue    # sonraki işaret gelince önceki kalkar: etiketler üst üste binmez
        if m.get('bul'):
            kutu = isaret_yeri(screen(seg.sc, 'ekran2' if second else 'ekran'), m['bul'])
        else:
            kutu = m['kutu_pc'] if PC else m['kutu']
        x1, y1 = to_frame(kutu[0], kutu[1])
        x2, y2 = to_frame(kutu[2], kutu[3])
        ring(frame, (x1, y1, x2, y2), t - st, m.get('yazi'))


def swap_time(seg):
    m2 = [m for m in seg.sc.get('isaretler', []) if m.get('ekran2')]
    return seg.at(m2[0]['kelime']) - 0.6 if m2 else seg.dur / 2


def screen(sc, key='ekran'):
    """Sahnenin bu cihazdaki ekran görüntüsü (masaüstünde bilgisayar ekranı; yoksa telefon ekranı)."""
    if PC and sc['tur'] == 'ekran' and sc.get('ekran_pc'):
        return sc.get(key + '_pc') or sc.get(key)
    return sc.get(key)


def phone_only(sc):
    """Masaüstü videosunda bilgisayar ekranı olmayan sahne: telefon gösterilir."""
    return PC and sc['tur'] == 'ekran' and not sc.get('ekran_pc')


def device(sc, name, size):
    if phone_only(sc):
        return phone(name, size)
    return laptop(name, size) if (PC or sc['tur'] == 'pc') else phone(name, size)


def draw_phone(frame, seg, t, cx, top, h):
    """Cihazı (telefon ya da bilgisayar) çizer; h telefonda yükseklik, bilgisayarda genişliktir."""
    sc = seg.sc
    zoom = 1.0 + 0.035 * ease_out(t / seg.dur)
    e1, e2 = screen(sc), screen(sc, 'ekran2')
    if e2:
        ts = swap_time(seg)
        k = clamp((t - ts) / 0.5)
        if k < 1:
            f1 = Image.new('RGBA', frame.size, (0, 0, 0, 0))
            tf = place(f1, device(sc, e1, h), cx, top + 40 * ease_out(k), zoom)
            marks(f1, seg, t, tf)
            if k > 0:
                f1.putalpha(f1.getchannel('A').point(lambda v: round(v * (1 - k))))
            frame.alpha_composite(f1)
        if k > 0:
            f2 = Image.new('RGBA', frame.size, (0, 0, 0, 0))
            tf = place(f2, device(sc, e2, h), cx, top + 40 * (1 - ease_out(k)), zoom)
            marks(f2, seg, t, tf, second=True)
            if k < 1:
                f2.putalpha(f2.getchannel('A').point(lambda v: round(v * k)))
            frame.alpha_composite(f2)
        return
    # Telefon aşağıdan kayarak gelir.
    rise = 1 - ease_out(t / 0.6)
    tf = place(frame, device(sc, e1, h), cx, top + 120 * rise, zoom)
    marks(frame, seg, t, tf)


def scene_vertical_screen(frame, seg, t):
    sc = seg.sc
    if sc.get('manset'):
        # Manşet: iki satır, ikincisi turkuaz.
        if sc.get('rozet'):
            rozet(frame, W / 2, 192, sc['rozet'], t)
        lines = sc['manset'].split('\n')
        fnt = F('anton', 120)
        for i, ln in enumerate(lines):
            k = ease_out((t - 0.08 * i) / 0.5)
            text(frame, (W / 2, 300 + i * 138 + 40 * (1 - k)), ln, fnt, INK if i == 0 else TEAL2, a=k, anchor='mm')
        top = 560
    else:
        # Bölüm videosu: bölüm etiketi + sahne başlığı.
        ch = seg.chapter
        k = ease_out(t / 0.4)
        if ch:
            tag = f'{bolum_no(seg.chapter_no)} · {upper(ch["baslik"])}' if seg.chapter_no else upper(ch['baslik'])
            pill(frame, W / 2, 215, tag, F('bebas', 44), (45, 212, 191, 40), fg=TEAL2, a=k, pad=(24, 8))
        d = ImageDraw.Draw(frame)
        tf = F('xbold', 64)
        lines = wrap(d, sc.get('baslik', ''), tf, W - 140)[:2]
        for i, ln in enumerate(lines):
            k = ease_out((t - 0.1 - 0.06 * i) / 0.5)
            text(frame, (W / 2, 300 + i * 78 + 24 * (1 - k)), ln, tf, INK, a=k, anchor='mm')
        top = 300 + 78 * len(lines) + 10
    if sc['tur'] == 'pc':
        draw_phone(frame, seg, t, W / 2, top + 260, 860)
    else:
        draw_phone(frame, seg, t, W / 2, top, min(1080, H - 330 - top))


def scene_pc(frame, seg, t):
    """Yatay (masaüstü) sahne: üstte bölüm etiketi ve başlık, ortada bilgisayar ekranı ve işaretler."""
    sc = seg.sc
    ch = seg.chapter
    k = ease_out(t / 0.5)
    if ch and seg.chapter_no:
        pill(frame, W / 2, 70, f'{bolum_no(seg.chapter_no)} · {upper(ch["baslik"])}', F('bebas', 36), (45, 212, 191, 40),
             fg=TEAL2, a=k, pad=(22, 6))
    if sc.get('manset'):
        if sc.get('rozet'):
            rozet(frame, 60, 152, sc['rozet'], t, anchor='lm')
        parts = sc['manset'].split('\n')
        fnt = F('anton', 72)
        d = ImageDraw.Draw(frame)
        widths = [tl(d, x, fnt) for x in parts]
        x = W / 2 - (sum(widths) + 30 * (len(parts) - 1)) / 2
        for i, (ln, w) in enumerate(zip(parts, widths)):
            ki = ease_out((t - 0.08 * i) / 0.5)
            text(frame, (x, 112 + 20 * (1 - ki)), ln, fnt, INK if i == 0 else TEAL2, a=ki, anchor='lm')
            x += w + 30
    else:
        text(frame, (W / 2, 140 + 20 * (1 - k)), sc.get('baslik', ''), F('xbold', 58), INK, a=k, anchor='mm')
    if phone_only(sc):
        draw_phone(frame, seg, t, W / 2, 110, 790)
    else:
        draw_phone(frame, seg, t, W / 2, 150, 1120)


# Yazılar (senaryodaki '_ui' ile dile göre değişir).
UI = {
    'bolum': 'BÖLÜM {0}',
    'kapak_alt': 'Tanıtım ve kullanım rehberi',
    'kapak_rozet': '265.000+ SORU',
    'slogan': 'Oku. Çöz. Neticeyi gör.',
    'maddeler': ['Ücretsiz indir', 'Hesap gerekmez', 'Verilerin cihazında'],
    # Karşılaştırma tablosu sütunları: rakipler marka adıyla değil grup olarak anılır.
    'kars_sutunlar': ['Netice Sınav', 'Büyük platformlar', 'Küçük uygulamalar', 'Yabancı uygulamalar'],
    'kars_not': ['var', 'kısmen', 'yok'],
}

def bolum_no(n):
    b = UI['bolum']
    return b.replace('{0}', str(n)) if '{0}' in b else f'{b} {n}'


EXAMS = ['KPSS', 'YKS', 'YDS', 'YÖKDİL', 'ALES', 'DGS', 'LGS', 'Ehliyet', 'TUS', 'DUS', 'ÖABT', 'HMGS', 'EKPSS',
         'Polis Akademisi', 'Jandarma', 'MSÜ']


def scene_cover(frame, seg, t):
    k = ease_back(t / 0.8)
    lg = logo(230 if not VERT else 260)
    if k > 0:
        s = 0.85 + 0.15 * k
        im = lg.resize((round(lg.width * s), round(lg.height * s)), Image.LANCZOS)
        a = clamp(t / 0.4)
        im.putalpha(im.getchannel('A').point(lambda v: round(v * a)))
        frame.alpha_composite(im, (round(W / 2 - im.width / 2), round(H * (0.30 if VERT else 0.28) - im.height / 2)))
    k2 = ease_out((t - 0.6) / 0.6)
    alt = seg.sc.get('baslik') or UI['kapak_alt']
    fs = 64
    while fs > 40 and tl(ImageDraw.Draw(frame), alt, F('serif', fs)) > W - 140:
        fs -= 2
    text(frame, (W / 2, H * (0.30 if VERT else 0.28) + 190), alt, F('serif', fs), TEAL2, a=k2, anchor='mm')
    # Sürüm rozeti: 10.000+ özgün soru.
    rozet(frame, W / 2, H * (0.30 if VERT else 0.28) - (230 if VERT else 190), seg.sc.get('rozet') or UI['kapak_rozet'], t - 0.4)
    # Sınav etiketleri sırayla belirir.
    fnt = F('bold', 36)
    d = ImageDraw.Draw(frame)
    rows, cur, maxw = [], [], W - 360
    for e in seg.sc.get('maddeler') or EXAMS:
        test_row = cur + [e]
        wsum = sum(tl(d, x, fnt) + 70 for x in test_row)
        if wsum > maxw and cur:
            rows.append(cur)
            cur = [e]
        else:
            cur = test_row
    rows.append(cur)
    y = H * (0.30 if VERT else 0.28) + 300
    n = 0
    for row in rows:
        widths = [tl(d, x, fnt) + 52 for x in row]
        x = W / 2 - (sum(widths) + 18 * (len(row) - 1)) / 2
        for e, w in zip(row, widths):
            a = ease_back((t - 1.0 - 0.12 * n) / 0.4)
            if a > 0:
                pill(frame, x + w / 2, y, e, fnt, CARD + (255,), fg=INK, a=clamp(a), pad=(26, 10), scale=0.7 + 0.3 * a)
            x += w + 18
            n += 1
        y += 84


def scene_title(frame, seg, t):
    ch = seg.chapter
    k = ease_out(t / 0.5)
    text(frame, (W / 2, H / 2 - 110 + 30 * (1 - k)), f'{seg.chapter_no:02d}', F('anton', 190), TEAL2, a=k, anchor='mm')
    k2 = ease_out((t - 0.2) / 0.5)
    satir = wrap(ImageDraw.Draw(frame), ch['baslik'], F('xbold', 76), W - 120)
    for i, ln in enumerate(satir):
        text(frame, (W / 2, H / 2 + 60 + i * 92), ln, F('xbold', 76), INK, a=k2, anchor='mm')
    ek = 92 * (len(satir) - 1)
    w = 320 * ease_out((t - 0.4) / 0.6)
    if w > 0:
        ImageDraw.Draw(frame).rounded_rectangle([W / 2 - w / 2, H / 2 + 130 + ek, W / 2 + w / 2, H / 2 + 138 + ek], 4, fill=EM)
    names = [s.get('baslik') for s in ch['sahneler'] if s.get('baslik')]
    k3 = ease_out((t - 0.7) / 0.5)
    if names:
        d = ImageDraw.Draw(frame)
        for i, ln in enumerate(wrap(d, ' · '.join(names), F('semi', 34), W - 160)):
            text(frame, (W / 2, H / 2 + 200 + ek + i * 50), ln, F('semi', 34), SUB, a=k3, anchor='mm')


def scene_end(frame, seg, t):
    lg = logo(240 if VERT else 200)
    k = ease_back(t / 0.8)
    a = clamp(t / 0.4)
    s = 0.85 + 0.15 * k
    im = lg.resize((round(lg.width * s), round(lg.height * s)), Image.LANCZOS)
    im.putalpha(im.getchannel('A').point(lambda v: round(v * a)))
    cy = H * (0.30 if VERT else 0.27)
    frame.alpha_composite(im, (round(W / 2 - im.width / 2), round(cy - im.height / 2)))
    k2 = ease_out((t - 0.5) / 0.6)
    text(frame, (W / 2, cy + (200 if VERT else 170) + 20 * (1 - k2)), seg.sc.get('baslik') or UI['slogan'], F('serif', 92 if VERT else 80), TEAL2,
         a=k2, anchor='mm')
    items = seg.sc.get('maddeler') or UI['maddeler']
    fnt = F('bold', 44 if VERT else 38)
    if VERT:
        for i, it in enumerate(items):
            a3 = ease_back((t - 1.0 - 0.25 * i) / 0.45)
            if a3 > 0:
                pill(frame, W / 2, cy + 380 + i * 120, it, fnt, BTN if i == 0 else CARD + (255,), a=clamp(a3), pad=(40, 18),
                     scale=0.7 + 0.3 * a3)
        ys = cy + 780
    else:
        d = ImageDraw.Draw(frame)
        widths = [tl(d, x, fnt) + 80 for x in items]
        x = W / 2 - (sum(widths) + 30 * 2) / 2
        for i, (it, w) in enumerate(zip(items, widths)):
            a3 = ease_back((t - 1.0 - 0.25 * i) / 0.45)
            if a3 > 0:
                pill(frame, x + w / 2, cy + 330, it, fnt, BTN if i == 0 else CARD + (255,), a=clamp(a3), pad=(40, 16),
                     scale=0.7 + 0.3 * a3)
            x += w + 30
        ys = cy + 470
    a4 = ease_out((t - 2.0) / 0.6)
    text(frame, (W / 2, ys), 'App Store  ·  Google Play  ·  Microsoft Store  ·  Mac', F('semi', 36 if VERT else 34), SUB, a=a4, anchor='mm')
    text(frame, (W / 2, ys + (80 if VERT else 64)), 'neticeoptik.com/netice-kolluk' if KOLLUK else 'neticeoptik.com/sinav', F('xbold', 52 if VERT else 44), INK, a=a4, anchor='mm')


def _mark(d, cx, cy, r, v, on_green, a):
    """Tablo işareti: ✓ var, ◐ kısmen, ✕ yok (yazı tipine bağlı kalmadan çizilir)."""
    al = round(255 * a)
    if v == '✓':
        fill = (255, 255, 255, al) if on_green else EM + (al,)
        d.ellipse([cx - r, cy - r, cx + r, cy + r], fill=fill)
        col = BTN + (al,) if on_green else (255, 255, 255, al)
        w = max(4, round(r * .28))
        d.line([(cx - r * .45, cy + r * .02), (cx - r * .1, cy + r * .38), (cx + r * .5, cy - r * .35)], fill=col, width=w, joint='curve')
    elif v == '◐':
        d.ellipse([cx - r, cy - r, cx + r, cy + r], outline=GOLD + (al,), width=max(3, round(r * .16)))
        d.pieslice([cx - r, cy - r, cx + r, cy + r], 90, 270, fill=GOLD + (al,))
    else:
        w = max(4, round(r * .22))
        k = r * .5
        col = (248, 113, 113, round(al * .9))
        d.line([(cx - k, cy - k), (cx + k, cy + k)], fill=col, width=w)
        d.line([(cx - k, cy + k), (cx + k, cy - k)], fill=col, width=w)


def scene_compare(frame, seg, t):
    """Karşılaştırma tablosu: satırlar ('maddeler') sırayla gelir; Netice Sınav sütunu zümrüt zeminde, işaretler beyaz."""
    sc = seg.sc
    ch = seg.chapter
    k = ease_out(t / 0.5)
    rows = sc.get('maddeler', [])
    vals = sc.get('degerler', [])
    cols = UI['kars_sutunlar']
    if VERT:
        if sc.get('rozet'):
            rozet(frame, W / 2, 192, sc['rozet'], t)
        d = ImageDraw.Draw(frame)
        tf = F('xbold', 62)
        lines = wrap(d, sc.get('baslik', ''), tf, W - 140)[:2]
        for i, ln in enumerate(lines):
            ki = ease_out((t - 0.1 - 0.06 * i) / 0.5)
            text(frame, (W / 2, 300 + i * 76 + 24 * (1 - ki)), ln, tf, INK, a=ki, anchor='mm')
        top = 300 + 76 * len(lines) + 20
        left, right, bottom = 50, W - 50, H - 300
        label_w = 372
        hf, lf, hh = F('bold', 22), F('bold', 31), 120
    else:
        if ch and seg.chapter_no:
            pill(frame, W / 2, 70, f'{bolum_no(seg.chapter_no)} · {upper(ch["baslik"])}', F('bebas', 36), (45, 212, 191, 40),
                 fg=TEAL2, a=k, pad=(22, 6))
        if sc.get('rozet'):
            rozet(frame, 60, 152, sc['rozet'], t, anchor='lm')
        text(frame, (W / 2, 140 + 20 * (1 - k)), sc.get('baslik', ''), F('xbold', 54), INK, a=k, anchor='mm')
        top = 200
        left, right, bottom = 180, W - 180, H - 150
        label_w = 640
        hf, lf, hh = F('bold', 26), F('bold', 30), 92
    n = max(1, len(rows))
    rh = min(112 if VERT else 74, (bottom - top - hh) / n)
    cw = (right - left - label_w) / len(cols)
    # Az satırlı tablo dikeyde ortalanır.
    top += max(0, ((bottom - top) - (hh + rh * n)) / 2 - 20)
    # Katmanlar: satır şeritleri → zümrüt sütun → yazı ve işaretler (ImageDraw üst üste boyamaz, yerine yazar).
    zebra = Image.new('RGBA', frame.size, (0, 0, 0, 0))
    zd = ImageDraw.Draw(zebra)
    col = Image.new('RGBA', frame.size, (0, 0, 0, 0))
    lay = Image.new('RGBA', frame.size, (0, 0, 0, 0))
    d = ImageDraw.Draw(lay)
    # Netice Sınav sütunu: zümrüt zemin (üzerindeki her şey beyaz).
    gx1 = left + label_w + 6
    ka = ease_out((t - 0.2) / 0.5)
    tbl_bottom = top + hh + rh * n + 10
    ImageDraw.Draw(col).rounded_rectangle([gx1, top - 6, gx1 + cw - 12, tbl_bottom], 26, fill=BTN + (round(255 * ka),))
    # Diğer sütunlar: koyu kart zemin.
    zd.rounded_rectangle([left - 14, top - 6, right + 14, tbl_bottom], 30, outline=(255, 255, 255, round(30 * ka)), width=2)
    for j, name in enumerate(cols):
        cx = left + label_w + cw * j + cw / 2 - (6 if j == 0 else 0)
        ls = wrap(d, name, hf, cw - 22)[:3]
        lh = 32
        y0 = top + hh / 2 - lh * (len(ls) - 1) / 2
        for i, ln in enumerate(ls):
            fill = (255, 255, 255, round(255 * ka)) if j == 0 else SUB + (round(255 * ka),)
            d.text((cx, y0 + i * lh), ln, font=hf, fill=fill, anchor='mm', direction=DIR)
    # Satırlar anlatım boyunca sırayla belirir.
    span = max(0.6, seg.voice * 0.85)
    for i, lab in enumerate(rows):
        st = LEAD + 0.3 + span * i / n
        a = clamp((t - st) / 0.35)
        if a <= 0:
            continue
        y = top + hh + rh * i
        cy = y + rh / 2
        if i % 2 == 0:
            zd.rounded_rectangle([left - 4, y + 3, right + 4, y + rh - 3], 16, fill=(255, 255, 255, round(12 * a)))
        ls = wrap(d, lab, lf, label_w - 30)[:2]
        lh = lf.size + 6
        ly = cy - lh * (len(ls) - 1) / 2
        dx = 30 * (1 - ease_out(a))
        for m, ln in enumerate(ls):
            d.text((left + 10 + dx, ly + m * lh), ln, font=lf, fill=(255, 255, 255, round(255 * a)), anchor='lm', direction=DIR)
        v = vals[i] if i < len(vals) else ''
        for j in range(len(cols)):
            mv = v[j] if j < len(v) else '✕'
            cx = left + label_w + cw * j + cw / 2 - (6 if j == 0 else 0)
            r = (24 if VERT else 20) * (0.6 + 0.4 * ease_back(a))
            _mark(d, cx, cy, r, mv, j == 0, a)
    ka2 = ease_out((t - LEAD - span) / 0.5)
    if ka2 > 0:
        nf = F('semi', 28 if VERT else 24)
        r = 13 if VERT else 11
        items = list(zip(['✓', '◐', '✕'], UI['kars_not']))
        widths = [2 * r + 12 + tl(d, x, nf) for _, x in items]
        x = W / 2 - (sum(widths) + 40 * (len(items) - 1)) / 2
        y = tbl_bottom + (44 if VERT else 34)
        for (mv, lab), w in zip(items, widths):
            _mark(d, x + r, y, r, mv, False, ka2)
            d.text((x + 2 * r + 12, y), lab, font=nf, fill=SUB + (round(255 * ka2),), anchor='lm', direction=DIR)
            x += w + 40
    frame.alpha_composite(zebra)
    frame.alpha_composite(col)
    frame.alpha_composite(lay)


def chrome(frame, seg, t, gstart, total):
    """Üstte ilerleme çubuğu; yatayda köşede logo ve bölüm adı."""
    p = clamp((gstart + t) / total)
    d = ImageDraw.Draw(frame)
    if VERT:
        d.rectangle([0, 0, W * p, 10], fill=TEAL)
        if seg.sc.get('tur') not in ('kapanis', 'kapak'):
            lg = logo(84)
            frame.alpha_composite(lg, (round(W / 2 - lg.width / 2), 70))
    else:
        d.rectangle([0, H - 8, W * p, H], fill=TEAL)
        if seg.sc.get('tur') not in ('kapanis', 'kapak') and not seg.title_card:
            lg = logo(64)
            frame.alpha_composite(lg, (60, 50))


def render_frame(seg, t, gstart, total):
    frame = BG.copy()
    tur = 'bolum' if seg.title_card else seg.sc['tur']
    if tur in ('ekran', 'pc'):
        (scene_vertical_screen if VERT else scene_pc)(frame, seg, t)
    elif tur == 'karsilastirma':
        scene_compare(frame, seg, t)
    elif tur == 'kapak':
        scene_cover(frame, seg, t)
    elif tur == 'kapanis':
        scene_end(frame, seg, t)
    elif tur == 'bolum':
        scene_title(frame, seg, t)
    subtitle(frame, seg, t)
    # Sahne geçişi: içerik zeminden belirir ve kaybolur.
    a = clamp(t / FADE_IN) * clamp((seg.dur - t) / FADE_OUT)
    if a < 1:
        frame = Image.blend(BG, frame, a)
    chrome(frame, seg, t, gstart, total)
    return frame.convert('RGB')


def frame_at(seg, t, gstart, total):
    return render_frame(seg, t, gstart, total)


# ---------------------------------------------------------------- akış
def build_segments(data):
    segs = []
    if TEK:
        for i, sc in enumerate(data[MODE]):
            segs.append(Seg(sc, i))
        return segs, []
    chapters = []
    if DETAY_KOLLUK:
        # Kapak + bölümler + kapanış; kapanış her bölüm videosunun da sonuna eklenir.
        segs.append(Seg(data['kolluk'][0], 0))
        for ci, ch in enumerate(data['kolluk_bolumler'], 1):
            start = len(segs)
            segs.append(Seg({'id': f'kb_baslik_{ch["id"]}', 'tur': 'bolum', 'metin': ''}, len(segs), ch, ci, title_card=True))
            for sc in ch['sahneler']:
                segs.append(Seg(sc, len(segs), ch, ci))
            chapters.append((ci, ch, start, len(segs)))
        segs.append(Seg(data['kolluk_son'], len(segs)))
        return segs, chapters
    for ci, ch in enumerate(data['bolumler']):
        start = len(segs)
        if ci > 0:
            segs.append(Seg({'id': f'baslik_{ch["id"]}', 'tur': 'bolum', 'metin': ''}, len(segs), ch, ci, title_card=True))
        for sc in ch['sahneler']:
            segs.append(Seg(sc, len(segs), ch, ci))
        chapters.append((ci, ch, start, len(segs)))
    return segs, chapters


def init_worker():
    global BG
    BG = make_bg()


def render_segment(args):
    seg, gstart, total, path = args
    n = max(1, round(seg.dur * FPS))
    seg.dur = n / FPS
    cmd = ['ffmpeg', '-y', '-loglevel', 'error', '-f', 'rawvideo', '-pix_fmt', 'rgb24', '-s', f'{W}x{H}', '-r', str(FPS), '-i', '-']
    if seg.audio:
        tempo = f'atempo={seg.tempo:.4f},' if seg.tempo != 1.0 else ''
        cmd += ['-i', seg.audio, '-filter_complex', f'[1:a]{tempo}adelay={int(LEAD * 1000)}:all=1,apad,atrim=0:{seg.dur:.3f},'
                'aformat=sample_rates=44100:channel_layouts=stereo[a]', '-map', '0:v', '-map', '[a]']
    else:
        cmd += ['-f', 'lavfi', '-t', f'{seg.dur:.3f}', '-i', 'anullsrc=r=44100:cl=stereo', '-map', '0:v', '-map', '1:a']
    cmd += ['-c:v', 'libx264', '-preset', 'medium', '-crf', '19', '-pix_fmt', 'yuv420p', '-c:a', 'aac', '-b:a', '192k',
            '-shortest', path]
    p = subprocess.Popen(cmd, stdin=subprocess.PIPE)
    for i in range(n):
        p.stdin.write(frame_at(seg, i / FPS, gstart, total).tobytes())
    p.stdin.close()
    p.wait()
    if p.returncode:
        raise SystemExit(f'ffmpeg hata: {path}')
    return path


def concat(parts, out, music):
    lst = out + '.txt'
    with open(lst, 'w') as f:
        for p in parts:
            f.write(f"file '{p}'\n")
    raw = out + '.raw.mp4'
    subprocess.run(['ffmpeg', '-y', '-loglevel', 'error', '-f', 'concat', '-safe', '0', '-i', lst, '-c', 'copy', raw], check=True)
    total = duration(raw)
    if music and os.path.exists(music):
        fc = (f'[1:a]volume=0.20,afade=t=in:d=1,afade=t=out:st={max(0, total - 2.5):.2f}:d=2.5[m];'
              '[0:a]asplit=2[v][sc];[m][sc]sidechaincompress=threshold=0.02:ratio=10:attack=20:release=400[md];'
              '[v][md]amix=inputs=2:duration=first:normalize=0,loudnorm=I=-14:TP=-1.5:LRA=11[a]')
        subprocess.run(['ffmpeg', '-y', '-loglevel', 'error', '-i', raw, '-stream_loop', '-1', '-i', music, '-filter_complex', fc,
                        '-map', '0:v', '-map', '[a]', '-c:v', 'copy', '-c:a', 'aac', '-b:a', '192k', '-ar', '48000', '-t', f'{total:.3f}',
                        '-movflags', '+faststart', out], check=True)
    else:
        subprocess.run(['ffmpeg', '-y', '-loglevel', 'error', '-i', raw, '-af', 'loudnorm=I=-14:TP=-1.5:LRA=11', '-c:v', 'copy',
                        '-c:a', 'aac', '-b:a', '192k', '-ar', '48000', '-movflags', '+faststart', out], check=True)
    os.remove(raw)
    os.remove(lst)


def fmt(t):
    t = int(t)
    return f'{t // 60}:{t % 60:02d}'


def main():
    global BG
    data = json.load(open(f'{HERE}/senaryo_{LANG}.json', encoding='utf-8'))
    UI.update(data.get('_ui', {}))
    _CHARS.update(json.dumps(data, ensure_ascii=False))
    _CHARS.update(''.join(EXAMS) + UI['bolum'] + '0123456789' + ''.join(UI['kars_sutunlar']) + ''.join(UI['kars_not']))
    segs, chapters = build_segments(data)
    if LIMIT:
        over = sum(s.dur for s in segs) - LIMIT
        voice = sum(s.voice for s in segs)
        if over > 0:
            tempo = min(1.15, voice / max(1.0, voice - over))
            print(f'kısa video {over:.1f} sn uzun: anlatım {tempo:.3f} kat hızlandırılıyor')
            for s in segs:
                s.tempo = tempo
                s.dur -= s.voice - s.voice / tempo
                s.voice /= tempo
                k = 1 / tempo
                s.subs = [(LEAD + (a - LEAD) * k, LEAD + (b - LEAD) * k, x) for a, b, x in s.subs]
    for s in segs:
        s.dur = max(1, round(s.dur * FPS)) / FPS
    total = sum(s.dur for s in segs)
    starts, acc = [], 0
    for s in segs:
        starts.append(acc)
        acc += s.dur
    toplam = [total] * len(segs)
    cubuk = list(starts)
    if DETAY_KOLLUK:
        # Bölüm videoları tek başına da izlenir: ilerleme çubuğu bölümün kendisini gösterir.
        for _, _, a, b in chapters:
            for i in range(a, b):
                cubuk[i], toplam[i] = starts[i] - starts[a], starts[b] - starts[a]
        cubuk[-1], toplam[-1] = 1, 1
        if not SILENT:
            eksik = [s.sc['id'] for s in segs if not s.title_card and not s.audio]
            if eksik and not KARE:
                raise SystemExit(f'sesi olmayan sahneler: {eksik}')
        for s in segs:      # işaretler çizimden önce denetlenir
            for m in s.sc.get('isaretler', []):
                if m['kelime'].lower() not in s.sc['metin'].lower():
                    raise SystemExit(f'{s.sc["id"]}: "{m["kelime"]}" anlatımda yok')
                if m.get('bul'):
                    isaret_yeri(screen(s.sc, 'ekran2' if m.get('ekran2') else 'ekran'), m['bul'])
    if KARE:
        BG = make_bg()
        sid, sec = KARE.split(':')
        i = next(i for i, s in enumerate(segs) if s.sc['id'] == sid)
        os.makedirs(OUT, exist_ok=True)
        p = f'{OUT}/kare_{sid}_{sec}.png'
        frame_at(segs[i], float(sec), cubuk[i], toplam[i]).save(p)
        print(p)
        return
    tmp = f'{OUT}/parca_{MODE}'
    os.makedirs(OUT, exist_ok=True)
    shutil.rmtree(tmp, ignore_errors=True)
    os.makedirs(tmp, exist_ok=True)
    jobs = [(s, cubuk[i], toplam[i], f'{tmp}/{i:03d}.mp4') for i, s in enumerate(segs)]
    with Pool(max(1, (os.cpu_count() or 2)), initializer=init_worker) as pool:
        parts = pool.map(render_segment, jobs, chunksize=1)
    music = f'{ROOT}/build/video/muzik.mp3'
    yon = 'dikey' if VERT else 'yatay'
    if TEK:
        out = f'{OUT}/' + {'kisa': 'netice_sinav_30sn', 'kolluk_kisa': 'netice_kolluk_30sn',
                           'kolluk': 'netice_kolluk_tanitim'}[MODE] + f'_{yon}.mp4'
        concat(parts, out, music)
        print(out, round(duration(out), 1), 'sn')
    else:
        ad = 'netice_kolluk' if DETAY_KOLLUK else 'netice_sinav'
        out = f'{OUT}/netice_kolluk_rehber_{yon}.mp4' if DETAY_KOLLUK else f'{OUT}/netice_sinav_tanitim_detayli_{yon}.mp4'
        concat(parts, out, music)
        print(out, round(duration(out), 1), 'sn')
        os.makedirs(f'{OUT}/bolumler', exist_ok=True)
        lines = ['0:00 Giriş'] if DETAY_KOLLUK else []
        for ci, ch, a, b in chapters:
            lines.append(f'{fmt(starts[a])} {ch["baslik"]}')
            co = f'{OUT}/bolumler/{ad}_{ci:02d}_{ch["id"]}_{yon}.mp4'
            concat(parts[a:b] + (parts[-1:] if DETAY_KOLLUK else []), co, music)
            print(co, round(duration(co), 1), 'sn')
        with open(f'{OUT}/{"kolluk_" if DETAY_KOLLUK else ""}youtube_bolum_zamanlari.txt', 'w', encoding='utf-8') as f:
            f.write('\n'.join(lines) + '\n')
    shutil.rmtree(tmp, ignore_errors=True)


if __name__ == '__main__':
    main()
