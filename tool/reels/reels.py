#!/usr/bin/env python3
"""Netice Reels: "Pazar gecesi 23:47" (9:16, 1080x1920, 30 fps, ~30 sn).

Gece, masada 120 optik form ve tik tak eden saat. Telefon çıkar, Netice ile
kâğıtlar hızla okunur (uygulamanın gerçek okuma görünümü ve sonuç ekranı),
saat 23:52'yi gösterir, ışık kapanır: "5 dakika. Gerisi uyku." + logo.

Kullanım: python3 tool/reels/reels.py <dil> [pazar_gecesi] [--onizleme=SANIYE]
Girdi:
  tool/reels/<senaryo>_<dil>.json        yazılar ve seslendirme metinleri
  tool/reels/img/*.jpg                   gerçek uygulama görüntüleri (okunan/işaretli kâğıt, sonuçlar)
  build/reels/audio/<dil>/<senaryo>_<id>.mp3   seslendirme (seslendir.py <dil> --reels=<senaryo>);
                                         yoksa sessiz anlatımla, süre tahminiyle üretilir
Çıktı: build/reels/<senaryo>_<dil>.mp4
Ses tasarımı (saat tikleri, gece fonu, okuma melodisi, lamba düğmesi) burada sentezlenir;
okuma sesi uygulamanın kendi assets/sounds/okuma_kristal.mp3 dosyasıdır.
"""
import json
import math
import os
import subprocess
import sys
import wave

import numpy as np
from PIL import Image, ImageDraw, ImageFilter, ImageFont

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
sys.path.insert(0, os.path.join(ROOT, 'tool', 'video'))
from compose import font as cfont, wrap  # noqa: E402

args = [a for a in sys.argv[1:] if not a.startswith('--')]
LANG = args[0] if args else 'tr'
SEN = args[1] if len(args) > 1 else 'pazar_gecesi'
PREVIEW = next((float(a.split('=', 1)[1]) for a in sys.argv if a.startswith('--onizleme=')), None)
W, H, FPS = 1080, 1920, 30
SR = 44100

NAVY = (15, 27, 61)
NAVY_D = (6, 11, 28)
EMERALD = (16, 185, 129)
EMERALD_D = (5, 150, 105)
GOLD = (233, 196, 106)
WHITE = (255, 255, 255)
SOFT = (185, 195, 226)
CORAL = (232, 97, 60)

D = json.load(open(os.path.join(ROOT, f'tool/reels/{SEN}_{LANG}.json'), encoding='utf-8'))
T = D['yazi']
AUD = os.path.join(ROOT, f'build/reels/audio/{LANG}')
OUT = os.path.join(ROOT, f'build/reels/{SEN}_{LANG}.mp4')
LATIN = LANG not in ('ar', 'zh', 'ja', 'ru', 'hi', 'ko')


def F(size, w=700):
    if LATIN:
        p = {500: 'PlusJakartaSans_500Medium', 600: 'PlusJakartaSans_600SemiBold', 700: 'PlusJakartaSans_700Bold',
             800: 'PlusJakartaSans_800ExtraBold'}[w]
        return ImageFont.truetype(os.path.join(ROOT, f'assets/fonts/{p}.ttf'), size)
    return cfont(LANG, size, bold=w >= 700)


def ease(x):
    x = max(0.0, min(1.0, x))
    return x * x * (3 - 2 * x)


def ease_out(x):
    x = max(0.0, min(1.0, x))
    return 1 - (1 - x) ** 3


def ease_back(x):
    x = max(0.0, min(1.0, x))
    c = 1.70158
    return 1 + (c + 1) * (x - 1) ** 3 + c * (x - 1) ** 2


# ------------------------------------------------------------------ zamanlama
def load_mp3(path):
    raw = subprocess.run(['ffmpeg', '-v', 'error', '-i', path, '-f', 's16le', '-ac', '1', '-ar', str(SR), '-'],
                         capture_output=True, check=True).stdout
    return np.frombuffer(raw, np.int16).astype(np.float32) / 32768


_VOA = {}


def vo_audio(i):
    """Seslendirme (baştaki ve sondaki sessizlik kırpılmış); yoksa None."""
    if i in _VOA:
        return _VOA[i]
    p = os.path.join(AUD, f'{SEN}_{i}.mp3')
    v = None
    if os.path.exists(p):
        v = load_mp3(p)
        idx = np.nonzero(np.abs(v) > 0.012)[0]
        if len(idx):
            v = v[max(0, idx[0] - int(0.03 * SR)):min(len(v), idx[-1] + int(0.08 * SR))]
    _VOA[i] = v
    return v


def adur(i):
    v = vo_audio(i)
    return None if v is None else len(v) / SR


VO = {s['id']: s['metin'] for s in D['ses']}
VODUR = {k: (adur(k) or max(1.2, len(v) / 14.5)) for k, v in VO.items()}
HAS_VO = all(adur(k) for k in VO)

# sahne: (ad, süre, seslendirme kimliği, sesin sahne içindeki başlangıcı)
SC = [
    ('gece', max(5.0, VODUR['gece'] + 1.0), 'gece', 0.5),
    ('telefon', max(3.0, VODUR['telefon'] + 0.6), 'telefon', 0.4),
    ('okut', 7.6, 'okut', 0.3),
    ('bitti', max(3.2, VODUR['bitti'] + 0.5), 'bitti', 0.25),
    ('isik', 2.0, None, 0),
    ('uyku', max(2.4, VODUR['uyku'] + 0.6), 'uyku', 0.3),
    ('son', max(3.6, VODUR['slogan'] + 1.2), 'slogan', 0.45),
]
START = {}
acc = 0.0
for name, dur, _, _ in SC:
    START[name] = acc
    acc += dur
TOTAL = acc
DUR = {n: d for n, d, _, _ in SC}
SCAN_A = 3            # ayrıntılı gösterilen kâğıt sayısı
SCAN_A_T = 1.4        # her birinin süresi
LAMP_OFF = START['isik'] + 1.05


def scene_at(t):
    for name, dur, _, _ in SC:
        if t < START[name] + dur:
            return name, t - START[name]
    return SC[-1][0], t - START[SC[-1][0]]


def clock_seconds(t):
    """Duvar saatinin gösterdiği zaman (23:47:00'dan saniye)."""
    base = 23 * 3600 + 47 * 60 + 12
    s3, d3 = START['okut'], DUR['okut']
    if t < s3:
        return base + t
    if t < s3 + d3:
        u = (t - s3) / d3
        target = 23 * 3600 + 52 * 60 + 2
        a = base + s3
        return a + (target - a) * (u ** 1.6)
    return 23 * 3600 + 52 * 60 + 2 + (t - s3 - d3)


def scanned_at(t):
    """t anında okunmuş kâğıt sayısı (0..120) ve ayrıntılı aşamadaki konum."""
    s3 = START['okut']
    if t < s3:
        return 0
    lt = t - s3
    if lt < SCAN_A * SCAN_A_T:
        return int(lt // SCAN_A_T) + (1 if (lt % SCAN_A_T) > 0.78 else 0)
    rest = DUR['okut'] - SCAN_A * SCAN_A_T - 0.5
    u = min(1.0, (lt - SCAN_A * SCAN_A_T) / rest)
    return min(120, SCAN_A + int(117 * (u ** 1.35) + 0.0001) + (1 if u >= 1 else 0))


# ------------------------------------------------------------------ yardımcılar
def rgrad(size, c0, c1, vertical=True):
    w, h = size
    a = np.linspace(0, 1, h if vertical else w)[:, None] if vertical else np.linspace(0, 1, w)[None, :]
    c0, c1 = np.array(c0, float), np.array(c1, float)
    arr = c0[None, None, :] * (1 - a[..., None]) + c1[None, None, :] * a[..., None]
    arr = np.broadcast_to(arr, (h, w, 3))
    return Image.fromarray(arr.astype(np.uint8), 'RGB')


def radial(size, center, radius, color, alpha, sx=1.0, sy=1.0):
    w, h = size
    yy, xx = np.mgrid[0:h, 0:w].astype(np.float32)
    d = np.sqrt(((xx - center[0]) / (radius * sx)) ** 2 + ((yy - center[1]) / (radius * sy)) ** 2)
    a = np.clip(1 - d, 0, 1) ** 2 * alpha
    out = np.zeros((h, w, 4), np.uint8)
    out[..., :3] = color
    out[..., 3] = (a * 255).astype(np.uint8)
    return Image.fromarray(out, 'RGBA')


def persp_coeffs(dst, src):
    m = []
    for (x, y), (u, v) in zip(dst, src):
        m.append([x, y, 1, 0, 0, 0, -u * x, -u * y])
        m.append([0, 0, 0, x, y, 1, -v * x, -v * y])
    A = np.array(m, float)
    B = np.array(src, float).reshape(8)
    return np.linalg.solve(A, B).tolist()


def warp(img, quad, canvas):
    """img'yi canvas boyutunda quad (sol-üst, sağ-üst, sağ-alt, sol-alt) içine yerleştirir."""
    w, h = img.size
    co = persp_coeffs(quad, [(0, 0), (w, 0), (w, h), (0, h)])
    rgba = img.convert('RGBA')
    return rgba.transform(canvas, Image.PERSPECTIVE, co, Image.BICUBIC)


def rounded_mask(size, r, scale=3):
    w, h = size
    m = Image.new('L', (w * scale, h * scale), 0)
    ImageDraw.Draw(m).rounded_rectangle((0, 0, w * scale - 1, h * scale - 1), r * scale, fill=255)
    return m.resize(size, Image.LANCZOS)


_TXT = {}


def text_img(s, size, w=700, fill=WHITE, shadow=True):
    key = (s, size, w, fill, shadow)
    if key in _TXT:
        return _TXT[key]
    f = F(size, w)
    d0 = ImageDraw.Draw(Image.new('L', (1, 1)))
    bb = d0.textbbox((0, 0), s, font=f)
    pad = 30
    im = Image.new('RGBA', (bb[2] - bb[0] + pad * 2, bb[3] - bb[1] + pad * 2), (0, 0, 0, 0))
    if shadow:
        sh = Image.new('RGBA', im.size, (0, 0, 0, 0))
        ImageDraw.Draw(sh).text((pad - bb[0], pad - bb[1] + 4), s, font=f, fill=(0, 0, 0, 170))
        im = Image.alpha_composite(im, sh.filter(ImageFilter.GaussianBlur(8)))
    ImageDraw.Draw(im).text((pad - bb[0], pad - bb[1]), s, font=f, fill=fill)
    _TXT[key] = (im, pad)
    return _TXT[key]


def put_text(frame, s, x, y, size, w=700, fill=WHITE, alpha=1.0, anchor='l', dy=0, shadow=True):
    if alpha <= 0.01:
        return
    im, pad = text_img(s, size, w, fill, shadow)
    if alpha < 0.999:
        a = im.getchannel('A').point(lambda v: int(v * alpha))
        im = im.copy()
        im.putalpha(a)
    tw = im.width - 2 * pad
    px = x - pad if anchor == 'l' else (x - tw // 2 - pad if anchor == 'c' else x - tw - pad)
    frame.alpha_composite(im, (int(px), int(y - pad + dy)))


def pill(frame, x, y, s, size, bg, fg=WHITE, alpha=1.0, anchor='l', padx=26, pady=14, w=700):
    im, pad = text_img(s, size, w, fg, shadow=False)
    tw, th = im.width - 2 * pad, im.height - 2 * pad
    bw, bh = tw + 2 * padx, th + 2 * pady
    box = Image.new('RGBA', (bw, bh), (0, 0, 0, 0))
    m = rounded_mask((bw, bh), bh // 2)
    fill = Image.new('RGBA', (bw, bh), bg + (255,))
    box.paste(fill, (0, 0), m)
    box.alpha_composite(im, (padx - pad, pady - pad))
    if alpha < 0.999:
        box.putalpha(box.getchannel('A').point(lambda v: int(v * alpha)))
    px = x if anchor == 'l' else (x - bw // 2 if anchor == 'c' else x - bw)
    frame.alpha_composite(box, (int(px), int(y)))
    return bw, bh


# ------------------------------------------------------------------ sabit görseller
IMG = os.path.join(ROOT, 'tool/reels/img')
FORM = Image.open(os.path.join(IMG, 'form_foto.jpg')).convert('RGB')
FORM_OK = Image.open(os.path.join(IMG, 'form_isaretli.jpg')).convert('RGB')
RESULTS = Image.open(os.path.join(IMG, 'sonuclar.jpg')).convert('RGB')
LOGO = Image.open(os.path.join(ROOT, 'tool/icon/kaynak_logo.png')).convert('RGB')

DESK_Y = 1180
CLOCK_C, CLOCK_R = (842, 455), 150


def build_room():
    wall = rgrad((W, DESK_Y), (14, 22, 48), (22, 32, 64))
    desk = rgrad((W, H - DESK_Y), (58, 40, 30), (24, 16, 12))
    room = Image.new('RGB', (W, H))
    room.paste(wall, (0, 0))
    room.paste(desk, (0, DESK_Y))
    d = ImageDraw.Draw(room)
    rng = np.random.default_rng(7)
    for i in range(70):  # ahşap damarları
        y = DESK_Y + int(rng.uniform(0, H - DESK_Y))
        c = int(rng.uniform(-10, 10))
        d.line([(0, y), (W, y + int(rng.uniform(-20, 20)))], fill=(44 + c, 30 + c, 22 + c), width=int(rng.uniform(1, 3)))
    room = room.filter(ImageFilter.GaussianBlur(1.2))
    d = ImageDraw.Draw(room)
    d.rectangle((0, DESK_Y - 6, W, DESK_Y + 4), fill=(70, 50, 38))  # masa kenarı
    # duvarda raf ve kitaplar (sol üst)
    d.rectangle((60, 760, 470, 776), fill=(40, 34, 40))
    xs = 80
    for wv, hv, col in [(34, 150, (120, 56, 52)), (28, 130, (52, 82, 120)), (40, 160, (90, 98, 70)),
                        (30, 120, (150, 120, 70)), (36, 145, (70, 60, 110)), (26, 110, (110, 110, 120))]:
        d.rectangle((xs, 760 - hv, xs + wv, 760), fill=col)
        xs += wv + 4
    d.polygon([(xs + 6, 760), (xs + 40, 640), (xs + 70, 646), (xs + 36, 760)], fill=(130, 70, 60))
    return room


def build_lamp_layer():
    """Lamba ışığı (RGBA, katkı katmanı) ve lamba gövdesi."""
    glow = Image.new('RGBA', (W, H), (0, 0, 0, 0))
    cone = Image.new('L', (W, H), 0)
    ImageDraw.Draw(cone).polygon([(300, 1010), (430, 1000), (980, 1560), (120, 1580)], fill=95)
    cone = cone.filter(ImageFilter.GaussianBlur(60))
    warm = Image.new('RGBA', (W, H), (255, 196, 120, 0))
    warm.putalpha(cone)
    glow.alpha_composite(warm)
    glow.alpha_composite(radial((W, H), (560, 1390), 520, (255, 200, 130), 0.36, 1.0, 0.42))
    glow.alpha_composite(radial((W, H), (380, 1000), 260, (255, 220, 160), 0.55))
    return glow


def draw_lamp(fr, on):
    d = ImageDraw.Draw(fr)
    d.ellipse((60, 1236, 250, 1282), fill=(30, 30, 36))
    d.ellipse((70, 1230, 240, 1270), fill=(48, 48, 56))
    d.line([(155, 1245), (205, 1010)], fill=(60, 60, 70), width=14)
    d.line([(205, 1010), (330, 930)], fill=(60, 60, 70), width=12)
    d.ellipse((193, 998, 217, 1022), fill=(80, 80, 92))
    d.polygon([(300, 900), (360, 880), (460, 1000), (310, 1030)], fill=(36, 60, 54))
    d.polygon([(300, 900), (360, 880), (372, 896), (312, 918)], fill=(56, 90, 80))
    if on > 0.05:
        b = int(255 * on)
        d.ellipse((350, 990, 410, 1030), fill=(b, int(230 * on), int(170 * on)))


def draw_mug(fr, t, on):
    d = ImageDraw.Draw(fr)
    x, y = 150, 1560
    d.ellipse((x - 10, y + 150, x + 170, y + 182), fill=(14, 10, 8))
    d.rounded_rectangle((x, y, x + 150, y + 170), 18, fill=(214, 222, 230))
    d.rectangle((x, y + 40, x + 150, y + 70), fill=EMERALD_D)
    d.ellipse((x + 130, y + 40, x + 200, y + 120), outline=(214, 222, 230), width=16)
    d.ellipse((x, y - 18, x + 150, y + 18), fill=(190, 198, 206))
    d.ellipse((x + 10, y - 10, x + 140, y + 12), fill=(70, 40, 24))
    if on > 0.3:  # buhar
        st = Image.new('RGBA', (260, 360), (0, 0, 0, 0))
        sd = ImageDraw.Draw(st)
        for k in range(3):
            for j in range(26):
                yy = 330 - j * 12
                ph = t * 1.6 + k * 2.1 + j * 0.25
                xx = 130 + (k - 1) * 34 + math.sin(ph) * (6 + j * 0.9)
                a = int(55 * (1 - j / 26) * on)
                sd.ellipse((xx - 9, yy - 9, xx + 9, yy + 9), fill=(255, 255, 255, a))
        st = st.filter(ImageFilter.GaussianBlur(7))
        fr.alpha_composite(st, (x - 55, y - 350))


def draw_pen(fr):
    d = ImageDraw.Draw(fr)
    d.line([(660, 1760), (940, 1700)], fill=(12, 8, 6), width=26)
    d.line([(650, 1748), (930, 1688)], fill=(200, 40, 40), width=20)
    d.line([(650, 1748), (700, 1737)], fill=(240, 235, 225), width=20)
    d.polygon([(640, 1740), (652, 1758), (620, 1756)], fill=(30, 30, 30))


STACK_BASE = [(420, 1300), (760, 1300), (830, 1480), (350, 1480)]
DONE_BASE = [(880, 1330), (1100, 1330), (1130, 1470), (860, 1470)]
FORM_SMALL = FORM_OK.resize((300, 420))
FORM_TOP = FORM.resize((300, 420))


def draw_stack(fr, base, n, top_img, k=1.1):
    if n <= 0:
        return
    h = 2 + n * k
    d = ImageDraw.Draw(fr)
    fl, fr_ = base[3], base[2]
    # gölge
    sh = Image.new('RGBA', (W, H), (0, 0, 0, 0))
    ImageDraw.Draw(sh).polygon([(p[0] + 14, p[1] + 10) for p in base], fill=(0, 0, 0, 120))
    fr.alpha_composite(sh.filter(ImageFilter.GaussianBlur(14)))
    d = ImageDraw.Draw(fr)
    # ön yüz: ince kâğıt çizgileri
    d.polygon([(fl[0], fl[1] - h), (fr_[0], fr_[1] - h), fr_, fl], fill=(226, 224, 216))
    for i in range(0, int(h), 3):
        c = 200 + (i * 37) % 30
        d.line([(fl[0], fl[1] - i), (fr_[0], fr_[1] - i)], fill=(c, c - 2, c - 8))
    top = [(p[0], p[1] - h) for p in base]
    fr.alpha_composite(warp(top_img, top, (W, H)))


def draw_clock(fr, secs, glow=0.0):
    S = 2
    R = CLOCK_R
    size = (R * 2 + 60) * S
    im = Image.new('RGBA', (size, size), (0, 0, 0, 0))
    d = ImageDraw.Draw(im)
    c = size // 2
    if glow > 0:
        g = Image.new('RGBA', (size, size), (0, 0, 0, 0))
        ImageDraw.Draw(g).ellipse((c - (R + 26) * S, c - (R + 26) * S, c + (R + 26) * S, c + (R + 26) * S),
                                  fill=GOLD + (int(120 * glow),))
        im.alpha_composite(g.filter(ImageFilter.GaussianBlur(20 * S)))
        d = ImageDraw.Draw(im)
    d.ellipse((c - (R + 10) * S, c - (R + 10) * S, c + (R + 10) * S, c + (R + 10) * S), fill=(30, 34, 46))
    d.ellipse((c - R * S, c - R * S, c + R * S, c + R * S), fill=(242, 238, 228))
    for i in range(60):
        a = i / 60 * 2 * math.pi
        r0 = R * (0.84 if i % 5 == 0 else 0.9) * S
        r1 = R * 0.95 * S
        d.line([(c + math.sin(a) * r0, c - math.cos(a) * r0), (c + math.sin(a) * r1, c - math.cos(a) * r1)],
               fill=(40, 44, 56), width=(5 if i % 5 == 0 else 2) * S // 2 + 1)
    f = F(int(R * 0.2) * S, 700)
    for hnum in range(1, 13):
        a = hnum / 12 * 2 * math.pi
        rr = R * 0.68 * S
        d.text((c + math.sin(a) * rr, c - math.cos(a) * rr), str(hnum), font=f, fill=(40, 44, 56), anchor='mm')
    hh = (secs / 3600) % 12
    mm = (secs / 60) % 60
    ss = secs % 60
    tick = math.floor(ss) + min(1.0, (ss % 1) * 8) ** 0.5  # saniye ibresi sıçrar

    def hand(angle, length, width, col):
        a = angle * 2 * math.pi
        d.line([(c - math.sin(a) * length * 0.15 * S, c + math.cos(a) * length * 0.15 * S),
                (c + math.sin(a) * length * S, c - math.cos(a) * length * S)], fill=col, width=width * S)
    hand(hh / 12, R * 0.5, 9, (30, 34, 46))
    hand(mm / 60, R * 0.75, 6, (30, 34, 46))
    hand(tick / 60, R * 0.82, 2, CORAL)
    d.ellipse((c - 10 * S, c - 10 * S, c + 10 * S, c + 10 * S), fill=CORAL)
    im = im.resize((size // S, size // S), Image.LANCZOS)
    fr.alpha_composite(im, (CLOCK_C[0] - im.width // 2, CLOCK_C[1] - im.height // 2))


def hhmm(secs):
    m = int(secs // 60)
    return f'{(m // 60) % 24:02d}:{m % 60:02d}'


# ------------------------------------------------------------------ telefon
PW, PH = 500, 1040
SW, SH = PW - 32, PH - 32
PHONE_MASK = rounded_mask((PW, PH), 74)
SCREEN_MASK = rounded_mask((SW, SH), 60)


def build_phone_body():
    im = Image.new('RGBA', (PW + 120, PH + 120), (0, 0, 0, 0))
    sh = Image.new('RGBA', im.size, (0, 0, 0, 0))
    ImageDraw.Draw(sh).rounded_rectangle((70, 80, PW + 70, PH + 80), 74, fill=(0, 0, 0, 200))
    im.alpha_composite(sh.filter(ImageFilter.GaussianBlur(30)))
    body = Image.new('RGBA', (PW, PH), (20, 22, 28, 255))
    edge = Image.new('RGBA', (PW, PH), (0, 0, 0, 0))
    ImageDraw.Draw(edge).rounded_rectangle((2, 2, PW - 3, PH - 3), 72, outline=(92, 98, 112, 255), width=4)
    body.alpha_composite(edge)
    im.paste(body, (60, 60), PHONE_MASK)
    return im


PHONE_BODY = build_phone_body()


def scr_base():
    return rgrad((SW, SH), (12, 22, 44), (8, 30, 40)).convert('RGBA')


CAM_BG = None


def camera_bg():
    global CAM_BG
    if CAM_BG is None:
        wood = rgrad((SW, SH), (92, 66, 48), (58, 40, 30))
        d = ImageDraw.Draw(wood)
        rng = np.random.default_rng(3)
        for i in range(40):
            y = int(rng.uniform(0, SH))
            d.line([(0, y), (SW, y + int(rng.uniform(-30, 30)))], fill=(76, 54, 40), width=2)
        CAM_BG = wood.filter(ImageFilter.GaussianBlur(5)).convert('RGBA')
    return CAM_BG


FR_W = 370
FR_H = int(FR_W * FORM.height / FORM.width)
FORM_S = FORM.resize((FR_W, FR_H), Image.LANCZOS)
FORM_OK_S = FORM_OK.resize((FR_W, FR_H), Image.LANCZOS)
SCORES = [70]  # işaretli kâğıt görüntüsündeki puan


def screen_splash(u):
    s = scr_base()
    size = int(190 + 20 * ease_back(min(1, u * 1.6)))
    lg = LOGO.resize((size, size), Image.LANCZOS)
    s.paste(lg, ((SW - size) // 2, 330), rounded_mask((size, size), size // 5))
    put_text(s, 'Netice', SW // 2, 560, 64, 800, anchor='c', shadow=False)
    put_text(s, T['slogan'], SW // 2, 650, 22, 500, fill=SOFT, anchor='c', shadow=False)
    return s


def screen_scan(lt, n_done):
    """Okuma görünümü. lt: okut sahnesindeki zaman."""
    s = camera_bg().copy()
    fx0, fy0 = (SW - FR_W) // 2, 256
    phaseA = SCAN_A * SCAN_A_T
    jitter = (math.sin(lt * 2.3) * 3, math.cos(lt * 1.7) * 3)
    flash, check, score, scan_y, dx, ok_mix = 0, 0, None, None, 0, 0.0
    idx = n_done
    if lt < phaseA:
        i = int(lt // SCAN_A_T)
        u = lt - i * SCAN_A_T
        idx = i
        if u < 0.7:
            scan_y = ease(u / 0.7)
        if u >= 0.75:
            k = (u - 0.75)
            ok_mix = min(1.0, k / 0.18)
            flash = max(0.0, 1 - k / 0.5)
            check = ease_back(min(1.0, k / 0.3))
            score = SCORES[i % len(SCORES)]
        if u > SCAN_A_T - 0.25:
            dx = -ease((u - (SCAN_A_T - 0.25)) / 0.25) * (SW + 40)
        elif u < 0.18 and i > 0:
            dx = (1 - ease_out(u / 0.18)) * (SW + 40)
    else:
        # hızlı aşama: kâğıtlar art arda kayar, her biri yeşil yanıp okunur
        rest = DUR['okut'] - phaseA - 0.5
        uu = min(1.0, (lt - phaseA) / rest)
        pos = SCAN_A + 117 * (uu ** 1.35)
        fracp = pos % 1
        if uu < 1:
            dx = -fracp * (SW + 40) * 0.9 if fracp > 0.55 else (1 - ease_out(fracp / 0.55)) * 60
            ok_mix = 1.0 if fracp > 0.3 else 0.0
            flash = max(0.0, 1 - abs(fracp - 0.35) * 4)
            score = SCORES[int(pos) % len(SCORES)]
            check = 1.0 if 0.3 < fracp < 0.7 else 0.0
        else:
            ok_mix, check, score, flash = 1.0, 1.0, SCORES[0], 0.0
    fx, fy = int(fx0 + dx + jitter[0]), int(fy0 + jitter[1])
    sh = Image.new('RGBA', (FR_W + 80, FR_H + 80), (0, 0, 0, 0))
    ImageDraw.Draw(sh).rectangle((40, 50, FR_W + 40, FR_H + 50), fill=(0, 0, 0, 140))
    s.alpha_composite(sh.filter(ImageFilter.GaussianBlur(14)), (fx - 40, fy - 40))
    img = FORM_S if ok_mix <= 0 else (FORM_OK_S if ok_mix >= 1 else Image.blend(FORM_S, FORM_OK_S, ok_mix))
    s.paste(img, (fx, fy))
    # tarama çizgisi
    if scan_y is not None:
        y = fy + int(scan_y * FR_H)
        band = Image.new('RGBA', (FR_W, 90), (0, 0, 0, 0))
        bd = ImageDraw.Draw(band)
        for j in range(90):
            bd.line([(0, j), (FR_W, j)], fill=EMERALD + (int(90 * (j / 90) ** 2),))
        s.alpha_composite(band, (fx, max(0, y - 90)))
        ImageDraw.Draw(s).line([(fx - 6, y), (fx + FR_W + 6, y)], fill=(120, 255, 200), width=4)
    # köşe çerçeveleri (sabit, kameranın hedef alanı)
    d = ImageDraw.Draw(s)
    m, L, wd = 14, 46, 7
    col = tuple(int(EMERALD[i] + (255 - EMERALD[i]) * flash * 0.5) for i in range(3))
    x0, y0, x1, y1 = fx0 - m, fy0 - m, fx0 + FR_W + m, fy0 + FR_H + m
    for (cx, cy, sx, sy) in [(x0, y0, 1, 1), (x1, y0, -1, 1), (x1, y1, -1, -1), (x0, y1, 1, -1)]:
        d.line([(cx, cy), (cx + sx * L, cy)], fill=col, width=wd)
        d.line([(cx, cy), (cx, cy + sy * L)], fill=col, width=wd)
    if flash > 0:
        fl = Image.new('RGBA', s.size, (0, 0, 0, 0))
        ImageDraw.Draw(fl).rectangle((x0, y0, x1, y1), outline=EMERALD + (int(255 * flash),), width=10)
        s.alpha_composite(fl.filter(ImageFilter.GaussianBlur(4)))
        s.alpha_composite(Image.new('RGBA', s.size, EMERALD + (int(40 * flash),)))
    if check > 0.01:
        r = int(66 * check)
        cx, cy = fx0 + FR_W // 2, fy0 + FR_H // 2
        cc = Image.new('RGBA', (220, 220), (0, 0, 0, 0))
        ImageDraw.Draw(cc).ellipse((110 - r - 8, 110 - r, 110 + r + 8, 110 + r + 16), fill=(0, 0, 0, 90))
        cc = cc.filter(ImageFilter.GaussianBlur(8))
        cd = ImageDraw.Draw(cc)
        cd.ellipse((110 - r, 110 - r, 110 + r, 110 + r), fill=EMERALD + (240,))
        if r > 20:
            cd.line([(110 - r * 0.42, 110 + r * 0.02), (110 - r * 0.1, 110 + r * 0.34), (110 + r * 0.45, 110 - r * 0.3)],
                    fill=WHITE, width=max(4, r // 6), joint='curve')
        s.alpha_composite(cc, (cx - 110, cy - 110))
    if score is not None and check > 0.3:
        pill(s, SW // 2, fy0 + FR_H + 34, f"{T['okundu']} · {score}", 30, EMERALD_D, anchor='c')
    # üst çubuk (uygulamadaki gibi)
    top = Image.new('RGBA', (SW, 214), (8, 16, 34, 215))
    s.alpha_composite(top, (0, 0))
    put_text(s, '9-A · Fizik Quiz 2', 34, 80, 30, 800, shadow=False)
    put_text(s, '20 soru · 5 şık' if LANG == 'tr' else '20 · 5', 34, 122, 20, 500, fill=SOFT, shadow=False)
    pill(s, 30, 156, T['sayac'].format(n=n_done), 22, (24, 48, 80), padx=18, pady=9)
    # alt deklanşör
    d = ImageDraw.Draw(s)
    d.ellipse((SW // 2 - 44, SH - 128, SW // 2 + 44, SH - 40), outline=WHITE, width=6)
    d.ellipse((SW // 2 - 32, SH - 116, SW // 2 + 32, SH - 52), fill=EMERALD)
    return s


RES_S = RESULTS.resize((SW, int(SW * RESULTS.height / RESULTS.width)), Image.LANCZOS)


def screen_results(u):
    s = Image.new('RGBA', (SW, SH), (245, 241, 232, 255))
    off = int(ease(max(0, (u - 1.4) / 2.0)) * 60)
    s.paste(RES_S, (0, 84 - off))
    ImageDraw.Draw(s).rectangle((0, 0, SW, max(0, 84 - off)), fill=(245, 241, 232))
    a = ease_out(u / 0.4)
    y = int(SH + 20 - 200 * a)  # alttan gelen bildirim (Okut düğmesinin üstünü örter)
    pill(s, SW // 2, y, T['sayac'].format(n=120), 28, EMERALD_D,
         anchor='c', padx=30, pady=16)
    return s


def draw_phone(fr, cx, top, screen, tilt=0.0):
    sc = screen.copy()
    body = PHONE_BODY.copy()
    body.paste(sc, (60 + 16, 60 + 16), SCREEN_MASK)
    d = ImageDraw.Draw(body)
    d.rounded_rectangle((60 + PW // 2 - 62, 60 + 34, 60 + PW // 2 + 62, 60 + 66), 16, fill=(6, 6, 8))
    if tilt:
        body = body.rotate(tilt, Image.BICUBIC, expand=False)
    fr.alpha_composite(body, (int(cx - body.width // 2), int(top - 60)))


# ------------------------------------------------------------------ kare çizimi
ROOM = build_room().convert('RGBA')
GLOW = build_lamp_layer()


def caption_block(fr, lines, t0, t):
    """lines: [(metin, boyut, ağırlık, renk, y)], t0: blok başlangıcı. Sırayla yukarı kayarak belirir."""
    for k, (s, size, w, col, y) in enumerate(lines):
        u = (t - t0 - k * 0.22) / 0.45
        if u <= 0:
            continue
        put_text(fr, s, 80, y, size, w, fill=col, alpha=ease(u), dy=int((1 - ease_out(u)) * 30))


def top_shade(fr, strength=1.0):
    sh = rgrad((W, 620), (0, 0, 0), (0, 0, 0)).convert('RGBA')
    a = np.linspace(170 * strength, 0, 620).astype(np.uint8)
    sh.putalpha(Image.fromarray(np.repeat(a[:, None], W, 1), 'L'))
    fr.alpha_composite(sh)


SHADE = None


def frame_at(t):
    global SHADE
    sc, lt = scene_at(t)
    n_done = scanned_at(t)
    lamp = 1.0
    if t >= LAMP_OFF:
        lamp = max(0.0, 1 - (t - LAMP_OFF) / 0.12)
    # ---------------------------------------------------------------- uyku / son kartları
    if sc in ('uyku', 'son'):
        fr = rgrad((W, H), (4, 7, 16), (8, 14, 30)).convert('RGBA') if sc == 'uyku' else \
            rgrad((W, H), (10, 20, 46), (4, 9, 22)).convert('RGBA')
        if sc == 'uyku':
            fr.alpha_composite(radial((W, H), (W // 2, 860), 520, (60, 80, 150), 0.25))
            u1, u2 = (lt - 0.3) / 0.5, (lt - 1.15) / 0.5
            put_text(fr, T['bes'], W // 2, 780, 150, 800, alpha=ease(u1), anchor='c', dy=int((1 - ease_out(u1)) * 30))
            put_text(fr, T['uyku'], W // 2, 990, 96, 700, fill=SOFT, alpha=ease(u2), anchor='c',
                     dy=int((1 - ease_out(u2)) * 30))
            # küçük ay
            a = ease(u2)
            if a > 0:
                m = Image.new('RGBA', (160, 160), (0, 0, 0, 0))
                md = ImageDraw.Draw(m)
                md.ellipse((20, 20, 140, 140), fill=GOLD + (int(255 * a),))
                md.ellipse((52, 6, 172, 126), fill=(0, 0, 0, 0))
                fr.alpha_composite(m, (W // 2 - 80, 560))
            out = max(0.0, (lt - (DUR['uyku'] - 0.35)) / 0.35)
        else:
            fr.alpha_composite(radial((W, H), (W // 2, 760), 560, EMERALD, 0.22))
            u = lt / 0.6
            size = int(300 * (0.85 + 0.15 * ease_back(u)))
            lg = LOGO.resize((size, size), Image.LANCZOS).convert('RGBA')
            lg.putalpha(rounded_mask((size, size), size // 5).point(lambda v: int(v * ease(u))))
            fr.alpha_composite(lg, (W // 2 - size // 2, 560 - size // 2 + 120))
            put_text(fr, 'Netice', W // 2, 880, 120, 800, alpha=ease((lt - 0.3) / 0.5), anchor='c')
            put_text(fr, T['slogan'], W // 2, 1040, 50, 600, alpha=ease((lt - 0.7) / 0.5), anchor='c')
            a = ease((lt - 1.3) / 0.5)
            if a > 0:
                pill(fr, W // 2, 1150, T['ucretsiz'], 36, EMERALD_D, alpha=a, anchor='c', padx=34, pady=18)
            put_text(fr, T['magaza'], W // 2, 1300, 36, 600, fill=SOFT, alpha=ease((lt - 1.8) / 0.5), anchor='c')
            put_text(fr, T['site'], W // 2, 1370, 40, 700, fill=GOLD, alpha=ease((lt - 2.1) / 0.5), anchor='c')
            out = 0.0
        if out > 0:
            fr.alpha_composite(Image.new('RGBA', (W, H), (0, 0, 0, int(255 * min(1, out)))))
        return fr.convert('RGB')

    # ---------------------------------------------------------------- oda
    fr = ROOM.copy()
    draw_lamp(fr, lamp)
    left = 120 - n_done
    draw_stack(fr, STACK_BASE, left, FORM_TOP)
    draw_stack(fr, DONE_BASE, n_done, FORM_SMALL.resize((220, 300)), k=1.0)
    draw_mug(fr, t, lamp)
    draw_pen(fr)
    secs = clock_seconds(t)
    glow = 0.0
    if sc == 'isik':
        glow = ease(lt / 0.4) * (1 if t < LAMP_OFF else 0.4)
    draw_clock(fr, secs, glow)
    if lamp > 0:
        g = GLOW if lamp >= 0.999 else GLOW.copy()
        if lamp < 0.999:
            g.putalpha(g.getchannel('A').point(lambda v: int(v * lamp)))
        fr.alpha_composite(g)
    if SHADE is None:
        SHADE = Image.new('RGBA', (W, H), (0, 0, 0, 0))
        top_shade(SHADE, 1.0)
        SHADE.alpha_composite(radial((W, H), (W // 2, H // 2), 1250, (0, 0, 0), 0.0))
    fr.alpha_composite(SHADE)

    # ---------------------------------------------------------------- telefon
    ph_top_rest = 610
    if sc == 'telefon':
        u = ease_out(lt / 0.9)
        top = H + 40 - (H + 40 - ph_top_rest) * u
        scr = screen_splash(max(0, lt - 0.4))
        if lt > DUR['telefon'] - 0.35:  # açılıştan okuma ekranına geçiş
            k = (lt - (DUR['telefon'] - 0.35)) / 0.35
            scr = Image.blend(scr, screen_scan(0, 0), ease(k))
        draw_phone(fr, W // 2, top, scr, tilt=(1 - u) * 8)
    elif sc == 'okut':
        draw_phone(fr, W // 2, ph_top_rest, screen_scan(lt, n_done))
    elif sc == 'bitti':
        draw_phone(fr, W // 2, ph_top_rest, screen_results(lt))
    elif sc == 'isik' and lt < 0.6:
        u = ease(lt / 0.6)
        draw_phone(fr, W // 2, ph_top_rest + (H + 60 - ph_top_rest) * u, screen_results(DUR['bitti']), tilt=-u * 6)

    # ---------------------------------------------------------------- yazılar
    if sc == 'gece':
        caption_block(fr, [(T['gun'].upper(), 40, 700, GOLD, 250), (T['saat_bas'], 170, 800, WHITE, 300),
                           (T['masada'], 46, 700, WHITE, 500), (T['yarin'], 34, 500, SOFT, 566)], 0.3, t)
        # 120 etiketi yığının üstünde
        a = ease((lt - 2.2) / 0.5)
        if a > 0:
            pill(fr, 590, 1090 - int((1 - ease_out((lt - 2.2) / 0.5)) * 20), '120', 44, CORAL, alpha=a, anchor='c')
    elif sc == 'telefon':
        caption_block(fr, [(T['telefon'], 46, 700, WHITE, 300), (T['telefon2'], 54, 800, WHITE, 372)], START['telefon'] + 0.4, t)
    elif sc == 'okut':
        caption_block(fr, [(T['okut'], 54, 800, WHITE, 300)], START['okut'] + 0.1, t)
        # saat çipi: hızlanan zaman
        a = ease(lt / 0.4)
        bw, bh = pill(fr, 80, 400, '        ' + hhmm(secs), 40, (28, 40, 72), alpha=a)
        if a > 0.5:  # küçük saat simgesi
            d = ImageDraw.Draw(fr)
            cx, cy = 80 + 42, 400 + bh // 2
            d.ellipse((cx - 17, cy - 17, cx + 17, cy + 17), outline=GOLD, width=4)
            ang = (secs / 60) % 60 / 60 * 2 * math.pi
            d.line([(cx, cy), (cx, cy - 10)], fill=GOLD, width=4)
            d.line([(cx, cy), (cx + math.sin(ang) * 12, cy - math.cos(ang) * 12)], fill=GOLD, width=3)
    elif sc == 'bitti':
        caption_block(fr, [(T['bitti'], 58, 800, WHITE, 300), (T['bitti2'], 38, 600, SOFT, 384)], START['bitti'] + 0.1, t)

    # ---------------------------------------------------------------- ışık kapanınca karanlık
    out = fr.convert('RGB')
    if lamp < 1.0:
        k = 0.22 + 0.78 * lamp
        arr = np.asarray(out).astype(np.float32)
        arr = arr * k + np.array([4, 7, 18], np.float32) * (1 - k)
        out = Image.fromarray(np.clip(arr, 0, 255).astype(np.uint8))
        fade = max(0.0, (lt - (DUR['isik'] - 0.5)) / 0.5) if sc == 'isik' else 0
        if fade > 0:
            out = Image.blend(out, Image.new('RGB', (W, H), (4, 7, 16)), min(1, fade))
    if sc == 'isik':  # ışık sönse de saat yazısı parlak kalır
        a = ease((lt - 0.4) / 0.4) * (1 - max(0.0, (lt - (DUR['isik'] - 0.4)) / 0.4))
        o = out.convert('RGBA')
        put_text(o, T['saat_son'], 80, 300, 170, 800, alpha=a, dy=int((1 - ease_out((lt - 0.4) / 0.4)) * 30))
        out = o.convert('RGB')
    if sc == 'gece' and lt < 0.5:
        out = Image.blend(Image.new('RGB', (W, H), (0, 0, 0)), out, ease(lt / 0.5))
    return out


# ------------------------------------------------------------------ ses
def env(n, a, r):
    t = np.arange(n) / SR
    return np.minimum(1, t / max(a, 1e-4)) * np.exp(-t / r)


def tick_sound(hi=True):
    n = int(0.08 * SR)
    t = np.arange(n) / SR
    rng = np.random.default_rng(1 if hi else 2)
    click = rng.normal(0, 1, n) * np.exp(-t / 0.002)
    tone = np.sin(2 * np.pi * (2300 if hi else 1900) * t) * np.exp(-t / 0.012)
    body = np.sin(2 * np.pi * 620 * t) * np.exp(-t / 0.02)
    return (0.35 * click + 0.5 * tone + 0.3 * body) * 0.5


def whoosh(dur=0.7):
    n = int(dur * SR)
    rng = np.random.default_rng(5)
    x = rng.normal(0, 1, n)
    out = np.zeros(n)
    cut = np.linspace(0.02, 0.25, n)
    y = 0.0
    for i in range(n):  # süpürülen alçak geçiren süzgeç
        y += cut[i] * (x[i] - y)
        out[i] = y
    e = np.sin(np.linspace(0, np.pi, n)) ** 2
    return out * e * 0.6


def bell(freqs, dur, amp, decay=1.6):
    n = int(dur * SR)
    t = np.arange(n) / SR
    s = np.zeros(n)
    for f in freqs:
        s += np.sin(2 * np.pi * f * t) + 0.3 * np.sin(2 * np.pi * f * 2.01 * t) * np.exp(-t / 0.4)
    return s / len(freqs) * amp * env(n, 0.01, decay)


def pad(dur, freqs, amp):
    n = int(dur * SR)
    t = np.arange(n) / SR
    s = np.zeros(n)
    for k, f in enumerate(freqs):
        s += np.sin(2 * np.pi * f * t + k) * (0.6 + 0.4 * np.sin(2 * np.pi * 0.11 * t + k * 1.3))
        s += 0.25 * np.sin(2 * np.pi * f * 1.003 * t)
    return s / len(freqs) * amp


def build_audio(path):
    n = int(TOTAL * SR) + SR
    mix = np.zeros(n)
    music = np.zeros(n)

    def add(buf, sig, at, gain=1.0):
        i = int(at * SR)
        if i >= n:
            return
        j = min(n, i + len(sig))
        buf[i:j] += sig[:j - i] * gain

    # gece fonu (Am - F), ışık kapanınca susar
    end = LAMP_OFF
    a = pad(end, [110.0, 164.81, 220.0, 261.63], 0.09)
    fade = np.ones(len(a))
    fi = int(1.5 * SR)
    fade[:fi] = np.linspace(0, 1, fi)
    fade[-int(0.08 * SR):] = np.linspace(1, 0, int(0.08 * SR))
    add(music, a * fade, 0)
    # tik tak: gerçek saniyelerde; okuma sırasında hızlanan tikler
    prev = None
    tt = 0.0
    while tt < LAMP_OFF:
        s = int(clock_seconds(tt))
        if s != prev:
            if prev is not None:
                sc, _ = scene_at(tt)
                g = 0.55 if sc != 'okut' else 0.22
                add(mix, tick_sound(s % 2 == 0), tt, g)
            prev = s
        tt += 1 / 400
    # telefon çıkışı ve geçişler
    add(mix, whoosh(0.8), START['telefon'] - 0.1, 0.5)
    add(mix, whoosh(0.6), START['isik'], 0.35)
    # okuma sesleri (uygulamanın kristal melodisi)
    try:
        beep = load_mp3(os.path.join(ROOT, 'assets/sounds/okuma_kristal.mp3'))
    except Exception:  # noqa: BLE001
        beep = bell([1318.5, 1975.5], 0.5, 0.5, 0.2)
    s3 = START['okut']
    for i in range(SCAN_A):
        add(mix, beep, s3 + i * SCAN_A_T + 0.75, 0.75)
    short = beep[:int(0.16 * SR)] * np.linspace(1, 0, int(0.16 * SR))
    last = -1
    prev_n = SCAN_A
    tt = s3 + SCAN_A * SCAN_A_T
    while tt < s3 + DUR['okut']:
        nn = scanned_at(tt)
        if nn != prev_n and tt - last > 0.075:
            add(mix, short, tt, 0.38)
            last = tt
        prev_n = nn
        tt += 1 / 600
    add(mix, beep, START['bitti'] + 0.05, 0.8)
    # yükselen hız fonu: okuma boyunca hafif nabız
    d3 = DUR['okut']
    m = int(d3 * SR)
    t3 = np.arange(m) / SR
    rate = 2 + 6 * (t3 / d3) ** 1.5
    phase = np.cumsum(rate) / SR
    pulse = (np.sin(2 * np.pi * 55 * t3) * np.exp(-((phase % 1) * 8))) * 0.18 * np.minimum(1, t3 / 0.6)
    add(music, pulse, s3)
    # lamba düğmesi
    clk = tick_sound(True) * 1.6
    add(mix, clk, LAMP_OFF - 0.06, 0.9)
    add(mix, tick_sound(False) * 1.4, LAMP_OFF - 0.02, 0.7)
    # uyku ve kapanış akorları
    add(music, bell([174.61, 220.0, 261.63, 329.63], 4.0, 0.22, 1.8), START['uyku'] + 0.2)
    add(music, bell([261.63, 329.63, 392.0, 493.88], 5.0, 0.26, 2.2), START['son'])
    add(music, bell([1046.5, 1318.5], 2.0, 0.12, 0.6), START['son'] + 0.35)
    # seslendirme + müziği altında kısma
    duck = np.ones(n)
    for name, dur, vid, off in SC:
        if not vid:
            continue
        v = vo_audio(vid)
        if v is None:
            continue
        at = START[name] + off
        add(mix, v, at, 1.0)
        i, j = int(at * SR), min(n, int(at * SR) + len(v))
        duck[i:j] = 0.55
    k = int(0.15 * SR)
    duck = np.convolve(duck, np.ones(k) / k, mode='same')
    out = mix + music * duck
    peak = np.max(np.abs(out))
    if peak > 0.98:
        out = out / peak * 0.98
    tail = int(0.4 * SR)
    out[int(TOTAL * SR) - tail:int(TOTAL * SR)] *= np.linspace(1, 0, tail)
    out = out[:int(TOTAL * SR)]
    pcm = (out * 32767).astype(np.int16)
    with wave.open(path, 'wb') as w:
        w.setnchannels(1)
        w.setsampwidth(2)
        w.setframerate(SR)
        w.writeframes(pcm.tobytes())


def main():
    os.makedirs(os.path.dirname(OUT), exist_ok=True)
    print(f'{SEN}/{LANG}: {TOTAL:.1f} sn, seslendirme {"var" if HAS_VO else "YOK (tahmini süre)"}')
    if PREVIEW is not None:
        frame_at(PREVIEW).save(OUT.replace('.mp4', f'_{PREVIEW:.1f}.png'))
        return
    wav = OUT.replace('.mp4', '.wav')
    build_audio(wav)
    nfr = int(TOTAL * FPS)
    p = subprocess.Popen(['ffmpeg', '-y', '-v', 'error', '-f', 'rawvideo', '-pix_fmt', 'rgb24', '-s', f'{W}x{H}',
                          '-r', str(FPS), '-i', '-', '-i', wav, '-c:v', 'libx264', '-preset', 'medium', '-crf', '21',
                          '-pix_fmt', 'yuv420p', '-af', 'loudnorm=I=-14:TP=-1.5:LRA=11', '-c:a', 'aac', '-b:a', '160k', '-ar', '44100', '-movflags', '+faststart',
                          '-shortest', OUT], stdin=subprocess.PIPE)
    rng = np.random.default_rng(11)
    noise = [rng.normal(0, 1.6, (H, W, 1)).astype(np.float32) for _ in range(4)]  # koyu geçişlerde bantlaşmayı önler
    for i in range(nfr):
        arr = np.asarray(frame_at(i / FPS)).astype(np.float32) + noise[i % 4]
        p.stdin.write(np.clip(arr, 0, 255).astype(np.uint8).tobytes())
        if i % 150 == 0:
            print(f'  kare {i}/{nfr}', flush=True)
    p.stdin.close()
    p.wait()
    os.remove(wav)
    print('hazır:', OUT)


if __name__ == '__main__':
    main()
