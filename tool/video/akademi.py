#!/usr/bin/env python3
"""Netice Akademi: Netice'yi baştan sona öğreten uzun eğitim videosu (16:9, 1920x1080).

Senaryo tool/video/akademi_<dil>.json (bölümler + sahneler). Ekranlar uygulamanın
gerçek ekran görüntüleridir; raporlar Netice'nin örnek verilerle ürettiği gerçek
PDF'lerdir ve videoda bölüm bölüm yakınlaştırılarak anlatılır. Kamerayla okuma
sahnesi uygulamanın okuma ekranının (lib/ui/camera_scan_screen.dart) birebir
çizimidir; kâğıt test/fixtures/new_form_scan.jpg fotoğrafıdır.

Kullanım:
  python3 tool/video/akademi.py <dil> [--sessiz] [--is=4] [--yalniz=sahne1,sahne2]
  python3 tool/video/akademi.py <dil> --kare=sahne_id:saniye   (tek kare PNG, deneme için)

Girdi:
  build/video/frames/<dil>/*.png, hedefler.json   flutter test tool/video_test.dart
  build/screenshots/<dil>/masaustu_<ad>.png        flutter test tool/magaza/genis_ekranlar_test.dart
  build/screenshots/isaretli_kagit_onizleme.png    flutter test tool/annotated_preview_test.dart
  build/ornek-raporlar/<dil>/<ad>.pdf              flutter test tool/ornek_raporlar_test.dart
  build/video/audio/<dil>/akademi_<sahne>.mp3      seslendir.py <dil> --akademi (yoksa süre tahmin edilir)
  build/video/muzik.mp3                            isteğe bağlı fon müziği
Çıktı (build/akademi/<dil>/):
  Netice_Akademi_<dil>.mp4          tam eğitim
  bolumler/<NN>_<ad>.mp4            her bölüm ayrı video
  bolumler.txt                      YouTube bölüm zamanları
  zaman.json                        sahne zaman çizelgesi (sunum için)
"""
import json
import math
import os
import subprocess
import sys
from concurrent.futures import ProcessPoolExecutor

from PIL import Image, ImageDraw, ImageFilter

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
sys.argv = [sys.argv[0]] + [a for a in sys.argv[1:]]
import egitim as E  # noqa: E402  (LANG, yazı tipleri, cihaz çerçeveleri, kapanış)
from compose import draw_mark, ease_out, ease_back, clamp, duration, wrap, particles  # noqa: E402

sys.path.insert(0, os.path.join(HERE, '..', 'brand'))
from bolum_simgeleri import simge as bolum_simgesi, _font as icon_font  # noqa: E402

W, H, FPS = 1920, 1080, 30
ROOT = E.ROOT
LANG = E.LANG
SILENT = '--sessiz' in sys.argv
NAVY, NAVY_DARK, EMERALD, EMERALD_D, GOLD, CORAL, SOFT = E.NAVY, E.NAVY_DARK, E.EMERALD, E.EMERALD_D, E.GOLD, E.CORAL, E.SOFT
AMBER = (242, 179, 61)
INK = (15, 27, 61)
DARK_BG = (11, 20, 48)
DARK_SURF = (23, 36, 77)
FADE = 0.35
LEAD = 0.45
TAIL = 0.8
OUT = f'{ROOT}/build/akademi/{LANG}'
F = E.F
text, pill, check_icon = E.text, E.pill, E.check_icon

UI = {
    'tr': dict(bolum='BÖLÜM', ogren='Bu bölümde öğrenecekleriniz', sayfa='Sayfa', dakika='dakika', bolum_s='bölüm'),
    'en': dict(bolum='CHAPTER', ogren='In this chapter you will learn', sayfa='Page', dakika='minutes', bolum_s='chapters'),
    'ru': dict(bolum='ГЛАВА', ogren='В этой главе вы узнаете', sayfa='Страница', dakika='мин', bolum_s='глав'),
    'es': dict(bolum='CAPÍTULO', ogren='En este capítulo aprenderá', sayfa='Página', dakika='minutos', bolum_s='capítulos'),
    'ar': dict(bolum='القسم', ogren='ستتعلم في هذا القسم', sayfa='الصفحة', dakika='دقيقة', bolum_s='أقسام'),
    'fr': dict(bolum='CHAPITRE', ogren='Dans ce chapitre, vous apprendrez', sayfa='Page', dakika='minutes', bolum_s='chapitres'),
    'pt': dict(bolum='CAPÍTULO', ogren='Neste capítulo você vai aprender', sayfa='Página', dakika='minutos', bolum_s='capítulos'),
    'de': dict(bolum='KAPITEL', ogren='In diesem Kapitel lernen Sie', sayfa='Seite', dakika='Minuten', bolum_s='Kapitel'),
    'hi': dict(bolum='भाग', ogren='इस भाग में आप सीखेंगे', sayfa='पृष्ठ', dakika='मिनट', bolum_s='भाग'),
    'id': dict(bolum='BAB', ogren='Di bab ini Anda akan belajar', sayfa='Halaman', dakika='menit', bolum_s='bab'),
    'zh': dict(bolum='章节', ogren='本章内容', sayfa='页', dakika='分钟', bolum_s='章'),
    'ja': dict(bolum='チャプター', ogren='この章で学ぶこと', sayfa='ページ', dakika='分', bolum_s='章'),
    'ko': dict(bolum='챕터', ogren='이 챕터에서 배울 내용', sayfa='페이지', dakika='분', bolum_s='챕터'),
    'it': dict(bolum='CAPITOLO', ogren='In questo capitolo imparerai', sayfa='Pagina', dakika='minuti', bolum_s='capitoli'),
    'az': dict(bolum='BÖLMƏ', ogren='Bu bölmədə öyrənəcəkləriniz', sayfa='Səhifə', dakika='dəqiqə', bolum_s='bölmə'),
}.get(LANG) or dict(bolum='CHAPTER', ogren='In this chapter', sayfa='Page', dakika='min', bolum_s='chapters')

DATA = json.load(open(f'{ROOT}/tool/video/akademi_{LANG}.json', encoding='utf-8'))
try:
    _APP = {} if LANG == 'tr' else json.load(open(f'{ROOT}/l10n/{LANG}.json', encoding='utf-8'))
except OSError:
    _APP = {}


def tl(key, *args):
    """Uygulamanın kendi çevirisi (kamera ekranı kopyasındaki yazılar)."""
    out = _APP.get(key) or key
    for i, a in enumerate(args):
        out = out.replace('{%d}' % i, str(a))
    return out
CHAPTERS = {b['no']: b for b in DATA['bolumler']}


def icon(key, size):
    k = ('icon', key, size)
    if k not in _cache:
        _cache[k] = bolum_simgesi(key, size).convert('RGBA')
    return _cache[k]


_cache = {}


def mat(code, size, color):
    """Material simgesi (uygulamadaki simgelerle aynı yazı tipi)."""
    im = Image.new('RGBA', (size * 2, size * 2), (0, 0, 0, 0))
    ImageDraw.Draw(im).text((size, size), chr(code), font=icon_font(size), fill=color, anchor='mm')
    return im.crop(im.getbbox()) if im.getbbox() else im


def alpha(im, a):
    if a >= 1:
        return im
    im = im.copy()
    im.putalpha(im.getchannel('A').point(lambda v: int(v * a)))
    return im


# ---------------------------------------------------------------- PDF sayfaları
def pdf_path(slug):
    return f'{ROOT}/build/ornek-raporlar/{LANG}/{slug}.pdf'


def page_image(slug, page, dpi=190):
    k = ('pg', slug, page)
    if k in _cache:
        return _cache[k]
    import pypdfium2 as pdfium
    doc = pdfium.PdfDocument(pdf_path(slug))
    pg = doc[page - 1]
    im = pg.render(scale=dpi / 72).to_pil().convert('RGB')
    _cache[k] = im
    return im


def page_count(slug):
    import pypdfium2 as pdfium
    return len(pdfium.PdfDocument(pdf_path(slug)))


def find_box(slug, page, needle, h, xr=None):
    """Sayfadaki başlık metninin yerinden bölge (oran olarak) bulur."""
    import pypdfium2 as pdfium
    doc = pdfium.PdfDocument(pdf_path(slug))
    pg = doc[page - 1]
    pw, ph = pg.get_size()
    tp = pg.get_textpage()
    s = tp.search(needle, match_case=True)
    r = s.get_next()
    if not r:
        # Boşluklar PDF metninde farklı olabilir: ilk kelimeyle dene.
        s = tp.search(needle.split(' ')[0], match_case=True)
        r = s.get_next()
    if not r:
        print(f'UYARI: "{needle}" bulunamadı ({slug} s.{page})')
        return [0.05, 0.3, 0.95, 0.3 + h]
    i0, n = r
    top = max(tp.get_charbox(i)[3] for i in range(i0, i0 + n))
    y0 = 1 - top / ph - 0.012
    x = xr or [0.05, 0.95]
    return [x[0], max(0.0, y0), x[1], min(1.0, y0 + h)]


def marks_of(sc):
    out = []
    for m in sc.get('isaretler', []):
        if 'kutu' in m:
            b = m['kutu']
        else:
            b = find_box(sc['pdf'], sc.get('sayfa', 1), m['bul'], m.get('h', 0.15), m.get('x'))
        out.append(dict(box=b, note=m['not']))
    return out


# ---------------------------------------------------------------- ortak parçalar
TEXT_X = 120
COL_W = 640


def title_block(frame, sc, t, y=200, col_w=COL_W):
    d = ImageDraw.Draw(frame)
    big = F(62, True)
    lines = wrap(d, sc['baslik'], big, col_w, LANG)
    if len(lines) > 2:
        big = F(52, True)
        lines = wrap(d, sc['baslik'], big, col_w, LANG)
    lh = int(big.size * 1.22)
    a = ease_out((t - 0.15) / 0.6)
    for i, ln in enumerate(lines):
        text(frame, (TEXT_X, y + i * lh + 26 * (1 - a)), ln, big, (255, 255, 255), a)
    y += len(lines) * lh + 16
    lw = 110 * ease_out((t - 0.4) / 0.6)
    ImageDraw.Draw(frame).rounded_rectangle([TEXT_X, y, TEXT_X + lw, y + 6], 3, fill=EMERALD)
    return y + 46


def num_badge(frame, x, y, r, n, a, color=EMERALD_D, done=False):
    ov = Image.new('RGBA', frame.size, (0, 0, 0, 0))
    od = ImageDraw.Draw(ov)
    od.ellipse([x - r, y - r, x + r, y + r], fill=color + (int(255 * a),))
    if done:
        od.line([(x - r * 0.42, y + r * 0.02), (x - r * 0.1, y + r * 0.34), (x + r * 0.46, y - r * 0.3)],
                fill=(255, 255, 255, int(255 * a)), width=max(3, int(r * 0.2)), joint='curve')
    else:
        od.text((x, y + 1), str(n), font=F(int(r * 1.15), True), fill=(255, 255, 255, int(255 * a)), anchor='mm')
    frame.alpha_composite(ov)


def step_list(frame, items, t, speech, y, col_w=COL_W, active=None, start=0.8):
    """Numaralı adımlar: anlatımla birlikte sırayla belirir; o an anlatılan parlak."""
    d = ImageDraw.Draw(frame)
    n = len(items)
    if not n:
        return
    size = 34
    fnt = F(size)
    gap = max(0.6, (speech - start - 0.5) / n)
    for i, it in enumerate(items):
        t_on = start + i * gap
        a = ease_out((t - t_on) / 0.5)
        if a <= 0:
            continue
        cur = active if active is not None else (i if t < start + (i + 1) * gap or i == n - 1 else -1)
        on = (i == cur)
        lines = wrap(d, it, fnt, col_w - 80, LANG)[:3]
        num_badge(frame, TEXT_X + 26, y + 26, 26, i + 1, a, EMERALD_D if on else (60, 76, 130))
        for li, ln in enumerate(lines):
            text(frame, (TEXT_X + 74 + 24 * (1 - a), y + 26 + li * 44), ln, fnt,
                 (255, 255, 255) if on else (200, 208, 232), a, anchor='lm')
        y += max(1, len(lines)) * 44 + 34


# ---------------------------------------------------------------- sahneler
def scene_ekran(frame, sc, t, dur, sp):
    y = title_block(frame, sc, t)
    step_list(frame, sc.get('adimlar', []), t, sp, y)
    info = E.phone_layer(sc['ekran'], 820)
    cx, cy = 1380, 520
    sx, sy, s = E.place_device(frame, info, cx, cy, t, dur, appear=0.15)
    tg = E.HEDEF.get(sc['ekran']) or []
    if tg and sc.get('hedef') is not None:
        x, yy, w, h = tg[min(sc['hedef'], len(tg) - 1)]
        E.ring(frame, sx + x * s, sy + yy * s, w * s, h * s, t - 1.6)


def scene_masaustu(frame, sc, t, dur, sp):
    y = title_block(frame, sc, t, y=210, col_w=520)
    step_list(frame, sc.get('adimlar', []), t, sp, y, col_w=540)
    info = E.laptop_layer(sc['ekran'], 1040)
    E.place_device(frame, info, 1270, 500, t, dur, appear=0.15, zoom=0.03)


# Belge görünümü: sağda sayfa, kamera bölgeden bölgeye yakınlaşır.
VP = (770, 96, 1830, 960)  # x0, y0, x1, y1


def doc_camera(img, marks, t, sp, still=False):
    """(merkez x, merkez y, ölçek, etkin işaret) döndürür; sayfa piksel koordinatında."""
    vw, vh = VP[2] - VP[0], VP[3] - VP[1]
    pw, ph = img.size
    full = (pw / 2, ph / 2, min(vw * 0.94 / pw, vh * 0.96 / ph))
    if still or not marks:
        return full + (-1,)
    keys = [full]
    for m in marks:
        x0, y0, x1, y1 = m['box']
        bw, bh = (x1 - x0) * pw, (y1 - y0) * ph
        s = min(vw * 0.80 / bw, vh * 0.72 / bh, full[2] * 2.4)
        s = max(s, full[2])
        keys.append(((x0 + x1) / 2 * pw, (y0 + y1) / 2 * ph, s))
    intro = min(3.0, max(1.6, sp * 0.16))
    seg = (sp - intro) / len(marks)
    if t < intro:
        return full + (-1,)
    i = min(len(marks) - 1, int((t - intro) / seg))
    k = ease_out((t - intro - i * seg) / 1.0)
    a, b = keys[i], keys[i + 1]
    # Ölçek logaritmik geçer, yakınlaşma doğal görünür.
    s = math.exp(math.log(a[2]) * (1 - k) + math.log(b[2]) * k)
    return (a[0] * (1 - k) + b[0] * k, a[1] * (1 - k) + b[1] * k, s, i)


def draw_doc(frame, img, marks, t, sp, appear=0.1, still=False):
    vw, vh = VP[2] - VP[0], VP[3] - VP[1]
    cx, cy, s, cur = doc_camera(img, marks, t, sp, still)
    a = ease_out((t - appear) / 0.6)
    # Kırpılacak bölge (sayfa dışı saydam).
    sw, sh = vw / s, vh / s
    x0, y0 = cx - sw / 2, cy - sh / 2
    key = ('padimg', id(img))
    if key not in _cache:
        _cache[key] = img.convert('RGBA')
    src = _cache[key]
    crop = src.crop((int(x0), int(y0), int(x0 + sw), int(y0 + sh))).resize((vw, vh), Image.BILINEAR)
    # Kâğıt gölgesi: sayfanın ekrandaki dikdörtgeni.
    px0, py0 = (0 - x0) * s, (0 - y0) * s
    px1, py1 = (img.width - x0) * s, (img.height - y0) * s
    lay = Image.new('RGBA', (vw, vh), (0, 0, 0, 0))
    shd = Image.new('RGBA', (vw, vh), (0, 0, 0, 0))
    ImageDraw.Draw(shd).rectangle([px0 + 8, py0 + 18, px1 + 8, py1 + 18], fill=(0, 0, 0, 120))
    lay = Image.alpha_composite(lay, shd.filter(ImageFilter.GaussianBlur(18)))
    lay = Image.alpha_composite(lay, crop)
    od = ImageDraw.Draw(lay)
    # İşaretler.
    for i, m in enumerate(marks):
        if not still and i != cur:
            continue
        bx0, by0, bx1, by1 = m['box']
        rx0, ry0 = (bx0 * img.width - x0) * s, (by0 * img.height - y0) * s
        rx1, ry1 = (bx1 * img.width - x0) * s, (by1 * img.height - y0) * s
        if still:
            od.rounded_rectangle([rx0, ry0, rx1, ry1], 10, outline=EMERALD + (255,), width=4)
            r = 22
            bx, by = max(r + 4, rx0), max(r + 4, ry0)
            od.ellipse([bx - r, by - r, bx + r, by + r], fill=EMERALD_D + (255,))
            od.text((bx, by + 1), str(i + 1), font=F(26, True), fill=(255, 255, 255), anchor='mm')
            continue
        intro = min(3.0, max(1.6, sp * 0.16))
        seg = (sp - intro) / len(marks)
        k = ease_out((t - intro - i * seg - 0.7) / 0.5)
        if k <= 0:
            continue
        dim = Image.new('RGBA', (vw, vh), (6, 11, 28, int(110 * k)))
        ImageDraw.Draw(dim).rounded_rectangle([rx0, ry0, rx1, ry1], 12, fill=(0, 0, 0, 0))
        lay = Image.alpha_composite(lay, dim)
        od = ImageDraw.Draw(lay)
        p = 0.5 + 0.5 * math.sin(t * 4)
        od.rounded_rectangle([rx0 - 4, ry0 - 4, rx1 + 4, ry1 + 4], 12, outline=EMERALD + (int(255 * k),), width=5)
        od.rounded_rectangle([rx0 - 12 - 4 * p, ry0 - 12 - 4 * p, rx1 + 12 + 4 * p, ry1 + 12 + 4 * p], 16,
                             outline=EMERALD + (int(80 * k * (1 - p)),), width=3)
    # Yuvarlatılmış görünüm alanı.
    mask = Image.new('L', (vw, vh), 0)
    ImageDraw.Draw(mask).rounded_rectangle([0, 0, vw - 1, vh - 1], 26, fill=255)
    lay.putalpha(Image.composite(lay.getchannel('A'), Image.new('L', (vw, vh), 0), mask))
    panel = Image.new('RGBA', frame.size, (0, 0, 0, 0))
    ImageDraw.Draw(panel).rounded_rectangle(VP, 26, fill=(255, 255, 255, 14), outline=(255, 255, 255, 30), width=2)
    frame.alpha_composite(alpha(panel, a))
    frame.alpha_composite(alpha(lay, a), (VP[0], VP[1]))
    return cur


def scene_belge(frame, sc, t, dur, sp, still=False):
    img = sc['_img']
    marks = sc['_marks']
    y = title_block(frame, sc, t, col_w=560)
    cur = draw_doc(frame, img, marks, t, sp, still=still)
    # Solda işaretlerin listesi; anlatılan parlak.
    d = ImageDraw.Draw(frame)
    fnt = F(32)
    intro = min(3.0, max(1.6, sp * 0.16))
    seg = (sp - intro) / max(1, len(marks))
    for i, m in enumerate(marks):
        t_on = intro + i * seg + 0.6
        a = 1.0 if still else ease_out((t - t_on) / 0.5)
        if a <= 0:
            continue
        on = still or i == cur
        done = not still and cur > i
        lines = wrap(d, m['note'], fnt, 520, LANG)[:2]
        num_badge(frame, TEXT_X + 24, y + 24, 24, i + 1, a, EMERALD_D if on or done else (60, 76, 130), done=done)
        for li, ln in enumerate(lines):
            text(frame, (TEXT_X + 66 + 24 * (1 - a), y + 24 + li * 42), ln, fnt,
                 (255, 255, 255) if on else (190, 198, 226), a, anchor='lm')
        y += len(lines) * 42 + 30
    if sc.get('pdf') and not still:
        n = sc.get('_pages', 1)
        lab = f"{UI['sayfa']} {sc.get('sayfa', 1)} / {n}"
        pill(frame, VP[0] + 18, VP[1] + 16, lab, F(22, True), (6, 11, 28, 200), a=ease_out((t - 0.5) / 0.5), pad=(16, 8))


def scene_sayfalar(frame, sc, t, dur, sp, still=False):
    slug = sc['pdf']
    n = sc['_pages']
    a = 1 if still else ease_out((t - 0.1) / 0.6)
    tw = ImageDraw.Draw(frame).textlength(sc['baslik'], font=F(60, True))
    text(frame, (W / 2, 190 + 20 * (1 - a)), sc['baslik'], F(60, True), (255, 255, 255), a, anchor='mm')
    ImageDraw.Draw(frame).rounded_rectangle([W / 2 - 55, 240, W / 2 + 55, 246], 3, fill=EMERALD)
    ph = 560
    pw = round(ph * 595 / 842)
    gap = 26
    total = n * pw + (n - 1) * gap
    if total > W - 160:
        pw = int((W - 160 - (n - 1) * gap) / n)
        ph = round(pw * 842 / 595)
    total = n * pw + (n - 1) * gap
    x0 = W / 2 - total / 2
    labels = sc.get('etiketler', [])
    step = 0.5 if still else max(0.5, min(1.6, (sp - 1.5) / n))
    for i in range(n):
        k = 1 if still else ease_back((t - 0.8 - i * step) / 0.6)
        if k <= 0:
            continue
        kk = clamp(k)
        key = ('thumb', slug, i, pw)
        if key not in _cache:
            im = page_image(slug, i + 1).resize((pw, ph), Image.LANCZOS).convert('RGBA')
            lay = Image.new('RGBA', (pw + 60, ph + 60), (0, 0, 0, 0))
            sh = Image.new('RGBA', lay.size, (0, 0, 0, 0))
            ImageDraw.Draw(sh).rectangle([34, 40, pw + 30, ph + 36], fill=(0, 0, 0, 150))
            lay = Image.alpha_composite(lay, sh.filter(ImageFilter.GaussianBlur(14)))
            lay.paste(im, (30, 24))
            _cache[key] = lay
        lay = alpha(_cache[key], kk)
        x = x0 + i * (pw + gap)
        y = 300 + 40 * (1 - kk)
        frame.alpha_composite(lay, (int(x - 30), int(y - 24)))
        num_badge(frame, x + pw / 2, y + ph + 40, 22, i + 1, kk)
        if i < len(labels):
            for li, ln in enumerate(wrap(ImageDraw.Draw(frame), labels[i], F(24, True), pw + 10, LANG)[:2]):
                text(frame, (x + pw / 2, y + ph + 86 + li * 30), ln, F(24, True), (235, 240, 252), kk, anchor='mm')


# ------------------------------------------------ kamerayla okuma (uygulamadaki ekranın çizimi)
PH_S = 2  # telefon ekranı mantıksal 360x760 → 720x1520


def _photo():
    k = 'photo'
    if k not in _cache:
        _cache[k] = Image.open(f'{ROOT}/test/fixtures/new_form_scan.jpg').convert('RGB')
    return _cache[k]


def _pill_ui(d, cx, y, s, fnt, bg, icon_code=None, icon_col=None, size=13, center=True):
    S = PH_S
    tw = d.textlength(s, font=fnt)
    iw = (size + 6) * S if icon_code else 0
    w = tw + iw + 24 * S
    h = 30 * S
    x = cx - w / 2 if center else cx
    d.rounded_rectangle([x, y, x + w, y + h], h / 2, fill=bg)
    xx = x + 12 * S
    if icon_code:
        ic = mat(icon_code, (9 if icon_code == 0xe163 else 15) * S, icon_col)
        d._image.paste(ic, (int(xx), int(y + h / 2 - ic.height / 2)), ic)
        xx += iw
    d.text((xx, y + h / 2), s, font=fnt, fill=(255, 255, 255), anchor='lm')


def camera_screen(sc, t, sp):
    """Okuma ekranı (360x760 mantıksal, 2x). Zaman çizelgesi anlatım süresine yayılır."""
    S = PH_S
    Wp, Hp = 360 * S, 760 * S
    im = Image.new('RGBA', (Wp, Hp), DARK_BG + (255,))
    d = ImageDraw.Draw(im)
    warn = sc.get('uyari')
    hints = sc['ipuclari']
    # Aşamalar
    if warn:
        n = len(hints)
        t_detect = sp * 0.78
    else:
        n = 1
        t_detect = sp * 0.30
    t_read = t_detect + 1.6
    detected = t >= t_detect
    read = t >= t_read
    # Üst çubuk
    d.text((Wp / 2, 44 * S), sc['sinav'], font=F(16 * S, True), fill=(255, 255, 255), anchor='mm')
    d.text((Wp / 2, 64 * S), sc['alt'], font=F(12 * S), fill=(255, 255, 255, 153), anchor='mm')
    ab = mat(0xe092, 24 * S, (255, 255, 255))
    im.paste(ab, (20 * S, int(52 * S - ab.height / 2)), ab)
    fl = mat(0xf081, 24 * S, (255, 255, 255))
    im.paste(fl, (Wp - 20 * S - fl.width, int(52 * S - fl.height / 2)), fl)
    # Haplar
    f13 = F(13 * S, True)
    tot = 24
    cnt = 23 + (1 if read else 0)
    l1, l2 = tl('Seri mod açık'), tl('{0} okundu', f'{cnt} / {tot}')
    w1 = d.textlength(l1, font=f13) + (9 + 6) * S + 24 * S
    w2 = d.textlength(l2, font=f13) + 24 * S
    x = Wp / 2 - (w1 + 8 * S + w2) / 2
    _pill_ui(d, x, 82 * S, l1, f13, (255, 255, 255, 20), 0xe163, EMERALD + (255,), center=False)
    _pill_ui(d, x + w1 + 8 * S, 82 * S, l2, f13, (255, 255, 255, 20), center=False)
    # Kamera alanı
    cx0, cy0, cx1, cy1 = 16 * S, 122 * S, (360 - 16) * S, 596 * S
    cw, ch = cx1 - cx0, cy1 - cy0
    cam = Image.new('RGB', (cw, ch), (120, 110, 98))
    # Masa (ahşap tonları) + kâğıt fotoğrafı; el titremesi ve yaklaşma.
    ph = _photo()
    if warn:
        # Uzak ve eğik başlar, ipuçlarıyla düzelir.
        fix = clamp((t - 0.5) / max(1.0, t_detect - 0.8))
        zoom = 0.62 + 0.36 * ease_out(fix)
        rot = 9 * (1 - ease_out(fix))
    else:
        zoom = 0.80 + 0.18 * ease_out(clamp(t / max(1.0, t_detect)))
        rot = 2.5 * (1 - ease_out(clamp(t / max(1.0, t_detect))))
    wob = 0 if detected else 1
    dx = (6 * math.sin(t * 2.1) + 3 * math.sin(t * 5.3)) * S * wob
    dy = (5 * math.sin(t * 1.7 + 1) + 2 * math.sin(t * 4.1)) * S * wob
    base = ch * 0.94 / ph.height
    pwid, phei = int(ph.width * base * zoom), int(ph.height * base * zoom)
    paper = ph.resize((pwid, phei), Image.BILINEAR).convert('RGBA')
    if rot:
        paper = paper.rotate(rot, resample=Image.BILINEAR, expand=True, fillcolor=(0, 0, 0, 0))
    # Ahşap zemin
    wood = _cache.get('wood')
    if wood is None:
        import numpy as np
        yy, xx = np.mgrid[0:ch, 0:cw].astype(np.float32)
        g = 0.5 + 0.25 * np.sin(xx / 9.0 + np.sin(yy / 40.0) * 3) + 0.1 * np.sin(xx / 2.3)
        arr = np.stack([120 + 40 * g, 84 + 28 * g, 56 + 18 * g], -1).clip(0, 255).astype('uint8')
        wood = Image.fromarray(arr, 'RGB')
        _cache['wood'] = wood
    cam.paste(wood)
    # Fotoğrafın gri kenarını yumuşak biçimde masaya kat.
    cam.paste(paper, (int(cw / 2 - paper.width / 2 + dx), int(ch / 2 - paper.height / 2 + dy)), paper)
    if warn and t < t_detect and 'yansıyor' in ' '.join(hints).lower():
        # Parlama lekesi (ışık yansıması ipucu sırasında).
        hi = int(clamp((t - (sp * 0.78) * 2 / n) / 0.4)) if False else 0
        seg = t_detect / n
        if 2 * seg <= t < 3 * seg:
            gl = Image.new('RGBA', (cw, ch), (0, 0, 0, 0))
            ImageDraw.Draw(gl).ellipse([cw * 0.45, ch * 0.18, cw * 0.95, ch * 0.5], fill=(255, 255, 255, 170))
            cam.paste(gl.filter(ImageFilter.GaussianBlur(40)), (0, 0), gl.filter(ImageFilter.GaussianBlur(40)))
    cam = cam.convert('RGBA')
    cd = ImageDraw.Draw(cam)
    # Kılavuz köşeler (A4 oranı, yükseklik %86)
    ratio = 210 / 297
    gh = ch * 0.86
    gw = gh * ratio
    if gw > cw * 0.9:
        gw = cw * 0.9
        gh = gw / ratio
    gx0, gy0 = cw / 2 - gw / 2, ch / 2 - gh / 2
    col = EMERALD + (255,) if detected else (255, 255, 255, 217)
    L = 34 * S
    for (px, py, sx, sy) in [(gx0, gy0, 1, 1), (gx0 + gw, gy0, -1, 1), (gx0 + gw, gy0 + gh, -1, -1), (gx0, gy0 + gh, 1, -1)]:
        cd.line([(px, py), (px + L * sx, py)], fill=col, width=5 * S)
        cd.line([(px, py), (px, py + L * sy)], fill=col, width=5 * S)
        cd.ellipse([px - 2.5 * S, py - 2.5 * S, px + 2.5 * S, py + 2.5 * S], fill=col)
    # Okunurken tarama çizgisi
    if detected and not read:
        k = (t - t_detect) / 1.6
        ly = gy0 + gh * k
        band = Image.new('RGBA', (cw, ch), (0, 0, 0, 0))
        ImageDraw.Draw(band).rectangle([gx0, ly - 18 * S, gx0 + gw, ly], fill=EMERALD + (60,))
        cam.alpha_composite(band.filter(ImageFilter.GaussianBlur(6)))
        cd = ImageDraw.Draw(cam)
        cd.line([(gx0, ly), (gx0 + gw, ly)], fill=EMERALD + (230,), width=2 * S)
    # İpucu hapı (kameranın üstünde)
    if warn:
        hi = min(n - 1, int(t / (t_detect / n))) if not detected else -1
        hint = hints[hi] if hi >= 0 else (tl('Okundu · sıradaki kâğıdı koyun') if read else tl('Form algılandı · okunuyor'))
        ic, icc = (0xf854, AMBER + (255,)) if hi >= 0 else (None, None)
    else:
        hint = hints[2] if read else (hints[1] if detected else hints[0])
        ic, icc = None, None
    fh = F(13 * S, True)
    hd = ImageDraw.Draw(cam)
    tw = hd.textlength(hint, font=fh)
    maxw = cw - 30 * S
    if tw + 40 * S > maxw:
        fh = F(int(13 * S * maxw / (tw + 40 * S)), True)
    _pill_ui(hd, cw / 2, 14 * S, hint, fh, (0, 0, 0, 140), ic, icc)
    m = Image.new('L', (cw, ch), 0)
    ImageDraw.Draw(m).rounded_rectangle([0, 0, cw - 1, ch - 1], 28 * S, fill=255)
    im.paste(cam, (cx0, cy0), m)
    d = ImageDraw.Draw(im)
    # Son okunan kartı
    if read:
        k = ease_out((t - t_read) / 0.35)
        y0 = 608 * S + 24 * S * (1 - k)
        card = Image.new('RGBA', (Wp, Hp), (0, 0, 0, 0))
        kd = ImageDraw.Draw(card)
        kd.rounded_rectangle([16 * S, y0, Wp - 16 * S, y0 + 70 * S], 20 * S, fill=(255, 255, 255, 255))
        r = 23 * S
        ccx, ccy = 16 * S + 14 * S + r, y0 + 35 * S
        kd.ellipse([ccx - r, ccy - r, ccx + r, ccy + r], fill=EMERALD_D + (255,))
        ck = mat(0xf636, 24 * S, (255, 255, 255))
        card.paste(ck, (int(ccx - ck.width / 2), int(ccy - ck.height / 2)), ck)
        kd.text((ccx + r + 12 * S, ccy - 10 * S), sc['ogrenci'], font=F(16 * S, True), fill=INK, anchor='lm')
        dd, yy_, bb = sc['dyb']
        xx = ccx + r + 12 * S
        for s_, c_ in ((f'{dd}D', EMERALD_D), (f'{yy_}Y', CORAL), (f'{bb}B', (120, 128, 150))):
            kd.text((xx, ccy + 12 * S), s_, font=F(13 * S, True), fill=c_, anchor='lm')
            xx += kd.textlength(s_, font=F(13 * S, True)) + 8 * S
        kd.text((Wp - 34 * S, ccy), sc['puan'], font=F(30 * S, True), fill=INK, anchor='rm')
        im.alpha_composite(alpha(card, k))
    d = ImageDraw.Draw(im)
    # Alt düğmeler
    by0 = 690 * S
    d.rounded_rectangle([16 * S, by0, 16 * S + 104 * S, by0 + 54 * S], 16 * S, fill=(255, 255, 255, 10),
                        outline=(255, 255, 255, 61), width=S)
    gi = mat(0xf29d, 18 * S, (255, 255, 255))
    gx = 16 * S + 52 * S
    lab = tl('Galeri / PDF')
    gfw = d.textlength(lab, font=F(12 * S, True))
    im.paste(gi, (int(gx - (gi.width + 6 * S + gfw) / 2), int(by0 + 27 * S - gi.height / 2)), gi)
    d.text((gx - (gi.width + 6 * S + gfw) / 2 + gi.width + 6 * S, by0 + 27 * S), lab, font=F(12 * S, True),
           fill=(255, 255, 255), anchor='lm')
    bx0 = 16 * S + 104 * S + 12 * S
    d.rounded_rectangle([bx0, by0, Wp - 16 * S, by0 + 54 * S], 16 * S, fill=EMERALD_D + (255,))
    ck = mat(0xf636, 20 * S, (255, 255, 255))
    lab2 = tl('Bitir ve sonuçlar')
    lw = d.textlength(lab2, font=F(15 * S, True))
    mx = (bx0 + Wp - 16 * S) / 2
    im.paste(ck, (int(mx - (ck.width + 8 * S + lw) / 2), int(by0 + 27 * S - ck.height / 2)), ck)
    d.text((mx - (ck.width + 8 * S + lw) / 2 + ck.width + 8 * S, by0 + 27 * S), lab2, font=F(15 * S, True),
           fill=(255, 255, 255), anchor='lm')
    # Başarı parlaması (SuccessFlash): yeşil kenar + ortada onay dairesi
    if read:
        k = (t - t_read)
        if k < 1.0:
            a = 1 - ease_out(k / 1.0)
            fl = Image.new('RGBA', (Wp, Hp), (0, 0, 0, 0))
            fd = ImageDraw.Draw(fl)
            fd.rectangle([0, 0, Wp - 1, Hp - 1], outline=EMERALD + (int(255 * a),), width=8 * S)
            fd.rectangle([0, 0, Wp, Hp], fill=EMERALD + (int(40 * a),))
            r = (38 + 8 * ease_back(min(1, k / 0.3))) * S
            fd.ellipse([Wp / 2 - r, Hp * 0.47 - r, Wp / 2 + r, Hp * 0.47 + r], fill=EMERALD_D + (int(240 * a),))
            ck = alpha(mat(0xf636, int(r * 1.1), (255, 255, 255)), a)
            fl.paste(ck, (int(Wp / 2 - ck.width / 2), int(Hp * 0.47 - ck.height / 2)), ck)
            im.alpha_composite(fl)
    return im, (t_detect, t_read)


def phone_from_image(scr, h=840):
    w = round(h * scr.width / scr.height)
    bez, pad = 16, 60
    ow, oh = w + 2 * bez, h + 2 * bez
    lay = Image.new('RGBA', (ow + 2 * pad, oh + 2 * pad), (0, 0, 0, 0))
    key = ('phshadow', h)
    if key not in _cache:
        sh = Image.new('RGBA', lay.size, (0, 0, 0, 0))
        ImageDraw.Draw(sh).rounded_rectangle([pad + 10, pad + 30, pad + ow - 10, pad + oh + 10], 60, fill=(0, 0, 0, 150))
        _cache[key] = sh.filter(ImageFilter.GaussianBlur(28))
    lay = Image.alpha_composite(lay, _cache[key])
    d = ImageDraw.Draw(lay)
    d.rounded_rectangle([pad, pad, pad + ow, pad + oh], 58, fill=(18, 22, 36, 255), outline=(70, 80, 110, 255), width=2)
    s = scr.resize((w, h), Image.BILINEAR)
    m = Image.new('L', (w, h), 0)
    ImageDraw.Draw(m).rounded_rectangle([0, 0, w - 1, h - 1], 44, fill=255)
    lay.paste(s, (pad + bez, pad + bez), m)
    d.rounded_rectangle([pad + ow / 2 - 46, pad + bez + 10, pad + ow / 2 + 46, pad + bez + 34], 12, fill=(10, 12, 20, 255))
    return lay


def scene_okuma(frame, sc, t, dur, sp, still=False):
    y = title_block(frame, sc, t)
    scr, (td, tr_) = camera_screen(sc, sp * 0.62 if still else t, sp)
    items = sc.get('adimlar', [])
    if sc.get('uyari'):
        active = None if still else min(len(items) - 1, int(t / (td / len(items)))) if t < td else len(items)
        step_list(frame, items, t if not still else 999, sp, y, active=active, start=0.3)
    else:
        active = None if still else (0 if t < td else (1 if t < tr_ else 2))
        step_list(frame, items, t if not still else 999, sp, y, active=active, start=0.3)
    lay = phone_from_image(scr, 840)
    a = 1 if still else ease_out((t - 0.15) / 0.7)
    lay = alpha(lay, a)
    frame.alpha_composite(lay, (int(1380 - lay.width / 2 + (1 - a) * 80), int(520 - lay.height / 2)))
    # Telefonun yanında "bip" dalgası
    if not still and t >= tr_ and t < tr_ + 1.2:
        k = (t - tr_) / 1.2
        ov = Image.new('RGBA', frame.size, (0, 0, 0, 0))
        od = ImageDraw.Draw(ov)
        for j in range(3):
            r = 40 + 90 * k + j * 36
            od.arc([1380 + 260 - r, 300 - r, 1380 + 260 + r, 300 + r], -50, 50, fill=EMERALD + (int(220 * (1 - k)),), width=6)
        frame.alpha_composite(ov)


def scene_resim(frame, sc, t, dur, sp, still=False):
    scene_belge(frame, sc, t, dur, sp, still=still)


# ---------------------------------------------------------------- kapak, harita, bölüm
def scene_kapak(frame, sc, t, dur, sp, still=False):
    if not still:
        particles(frame, t)
    cx = W / 2
    mark, _ = draw_mark(200, 99 if still else t)
    frame.alpha_composite(mark, (int(cx - 100), 150))
    a = 1 if still else ease_out((t - 1.2) / 0.7)
    text(frame, (cx, 470 + 20 * (1 - a)), DATA['ad'], F(120, True), (255, 255, 255), a, anchor='mm')
    a = 1 if still else ease_out((t - 1.7) / 0.7)
    text(frame, (cx, 580), DATA['alt_baslik'], F(52, True), EMERALD, a, anchor='mm')
    a = 1 if still else ease_out((t - 2.3) / 0.6)
    n = len(DATA['bolumler'])
    mins = round(sum(s.get('_dur', 0) for s in DATA['sahneler']) / 60) or 20
    s = f"{n} {UI['bolum_s']} · {mins} {UI['dakika']} · iOS · Android · Windows · macOS"
    sw = ImageDraw.Draw(frame).textlength(s, font=F(30, True)) + 60
    pill(frame, cx - sw / 2, 660, s, F(30, True), (255, 255, 255, 34), a=a, pad=(30, 14))
    # Altta bölüm simgeleri şeridi
    keys = [b['simge'] for b in DATA['bolumler']]
    sz = 74
    gap = 22
    x0 = cx - (len(keys) * sz + (len(keys) - 1) * gap) / 2
    for i, k in enumerate(keys):
        kk = 1 if still else clamp(ease_back((t - 2.8 - i * 0.12) / 0.5))
        if kk <= 0:
            continue
        ic = alpha(icon(k, sz), kk)
        frame.alpha_composite(ic, (int(x0 + i * (sz + gap)), int(820 + 20 * (1 - kk))))


def scene_harita(frame, sc, t, dur, sp, still=False, current=None):
    cx = W / 2
    a = 1 if still else ease_out((t - 0.1) / 0.6)
    text(frame, (cx, 130 + 20 * (1 - a)), sc['baslik'], F(58, True), (255, 255, 255), a, anchor='mm')
    bl = DATA['bolumler']
    cols = 5
    cw, ch, gx, gy = 320, 230, 26, 26
    rows = (len(bl) + cols - 1) // cols
    y0 = 220
    step = 0.3 if still else max(0.25, min(0.9, (sp - 2.0) / len(bl)))
    for i, b in enumerate(bl):
        r, c = divmod(i, cols)
        inrow = min(cols, len(bl) - r * cols)
        x = cx - (inrow * cw + (inrow - 1) * gx) / 2 + c * (cw + gx)
        y = y0 + r * (ch + gy)
        k = 1 if still else clamp(ease_out((t - 0.8 - i * step) / 0.5))
        if k <= 0:
            continue
        on = current == b['no']
        ov = Image.new('RGBA', frame.size, (0, 0, 0, 0))
        od = ImageDraw.Draw(ov)
        od.rounded_rectangle([x, y + 20 * (1 - k), x + cw, y + ch + 20 * (1 - k)], 28,
                             fill=(255, 255, 255, int((40 if on else 18) * k)),
                             outline=(EMERALD + (int(255 * k),)) if on else (255, 255, 255, int(40 * k)), width=4 if on else 2)
        frame.alpha_composite(ov)
        yy = y + 20 * (1 - k)
        frame.alpha_composite(alpha(icon(b['simge'], 84), k), (int(x + 24), int(yy + 24)))
        text(frame, (x + cw - 26, yy + 50), f"{b['no']:02d}", F(44, True), (255, 255, 255, 90) if not on else EMERALD, k * 0.6 if not on else k, anchor='rm')
        for li, ln in enumerate(wrap(ImageDraw.Draw(frame), b['ad'], F(30, True), cw - 48, LANG)[:2]):
            text(frame, (x + 24, yy + 140 + li * 38), ln, F(30, True), (255, 255, 255), k, anchor='lm')


def scene_bolum(frame, sc, t, dur, sp, still=False):
    b = CHAPTERS[sc['bolum']]
    if not still:
        particles(frame, t, seed=b['no'])
    k = 1 if still else clamp(ease_back((t - 0.1) / 0.7))
    ic = icon(b['simge'], 330)
    s = 0.85 + 0.15 * k
    ic2 = alpha(ic.resize((int(ic.width * s), int(ic.height * s)), Image.LANCZOS), clamp(k))
    frame.alpha_composite(ic2, (int(420 - ic2.width / 2), int(520 - ic2.height / 2)))
    x = 720
    a = 1 if still else ease_out((t - 0.3) / 0.5)
    pill(frame, x, 250, f"{UI['bolum']} {b['no']} / {len(DATA['bolumler'])}", F(28, True), EMERALD_D + (255,), a=a, pad=(22, 12))
    a = 1 if still else ease_out((t - 0.5) / 0.6)
    d = ImageDraw.Draw(frame)
    lines = wrap(d, b['ad'], F(92, True), 1080, LANG)
    for i, ln in enumerate(lines):
        text(frame, (x, 350 + i * 108 + 26 * (1 - a)), ln, F(92, True), (255, 255, 255), a)
    y = 350 + len(lines) * 108 + 40
    a = 1 if still else ease_out((t - 1.0) / 0.5)
    text(frame, (x, y), UI['ogren'], F(32, True), GOLD, a)
    y += 70
    for i, it in enumerate(b['ogrenecekler']):
        kk = 1 if still else ease_out((t - 1.3 - i * 0.35) / 0.5)
        if kk > 0:
            check_icon(frame, x + 22, y + 22, 22, kk)
            text(frame, (x + 66 + 20 * (1 - kk), y + 22), it, F(38), (235, 240, 252), kk, anchor='lm')
        y += 70
    # Altta bölüm noktaları
    n = len(DATA['bolumler'])
    dx = 34
    x0 = W / 2 - (n - 1) * dx / 2
    for i in range(n):
        on = i + 1 == b['no']
        done = i + 1 < b['no']
        r = 10 if on else 7
        d.ellipse([x0 + i * dx - r, 1000 - r, x0 + i * dx + r, 1000 + r],
                  fill=EMERALD if on else (EMERALD_D if done else (52, 62, 96)))


def scene_kapanis(frame, sc, t, dur, sp, still=False):
    E.scene_cta(frame, sc, 99 if still else t, dur)
    a = 1 if still else ease_out((t - 4.2) / 0.6)
    text(frame, (W / 2, 1010), sc.get('eposta', ''), F(32, True), SOFT, a, anchor='mm')


RENDER = {'kapak': scene_kapak, 'harita': scene_harita, 'bolum': scene_bolum, 'ekran': scene_ekran,
          'masaustu': scene_masaustu, 'belge': scene_belge, 'sayfalar': scene_sayfalar, 'okuma': scene_okuma,
          'resim': scene_resim, 'kapanis': scene_kapanis}


def chrome(frame, sc, gt, total):
    if sc['tur'] not in ('kapak', 'harita', 'bolum', 'kapanis'):
        mk, _ = draw_mark(44)
        frame.alpha_composite(mk, (70, 40))
        text(frame, (128, 62), DATA['ad'], F(28, True), (255, 255, 255), 1, anchor='lm')
        b = CHAPTERS.get(sc.get('bolum'))
        if b:
            lab = f"{b['no']} · {b['ad']}"
            fnt = F(24, True)
            tw = ImageDraw.Draw(frame).textlength(lab, font=fnt)
            x1 = W - 70
            x0 = x1 - tw - 30 - 44
            ov = Image.new('RGBA', frame.size, (0, 0, 0, 0))
            ImageDraw.Draw(ov).rounded_rectangle([x0, 38, x1, 86], 24, fill=(255, 255, 255, 26))
            frame.alpha_composite(ov)
            frame.alpha_composite(icon(b['simge'], 34), (int(x0 + 8), 45))
            text(frame, (x0 + 52, 62), lab, fnt, (235, 240, 252), 1, anchor='lm')
    d = ImageDraw.Draw(frame)
    d.rectangle([0, H - 8, W, H], fill=(38, 48, 82))
    d.rectangle([0, H - 8, W * clamp(gt / total), H], fill=EMERALD)
    # Bölüm sınırları ilerleme çubuğunda.
    for c in TIMELINE_CH:
        x = W * c / total
        d.rectangle([x - 1, H - 8, x + 1, H], fill=(6, 11, 28))


def subtitle(frame, sc, t, dur):
    parts = sc['_cumleler']
    if not parts or t < 0:
        return
    talk = max(dur - TAIL, 0.1)
    tot = sum(len(p) for p in parts)
    acc = 0
    cur = parts[-1]
    for p in parts:
        acc += len(p)
        if t < talk * acc / tot:
            cur = p
            break
    fnt = F(31)
    d = ImageDraw.Draw(frame)
    lines = wrap(d, cur, fnt, 1500, LANG)[:2]
    lh = 42
    bh = len(lines) * lh + 24
    y0 = H - 28 - bh
    bw = max(d.textlength(ln, font=fnt) for ln in lines) + 56
    a = clamp(t / 0.3) * clamp((dur - t) / 0.3)
    ov = Image.new('RGBA', frame.size, (0, 0, 0, 0))
    od = ImageDraw.Draw(ov)
    od.rounded_rectangle([W / 2 - bw / 2, y0, W / 2 + bw / 2, y0 + bh], 16, fill=(6, 11, 28, int(205 * a)))
    for i, ln in enumerate(lines):
        od.text((W / 2, y0 + 12 + i * lh + lh / 2), ln, font=fnt, fill=(255, 255, 255, int(255 * a)), anchor='mm')
    frame.alpha_composite(ov)


# ---------------------------------------------------------------- hazırlık ve çizim
TIMELINE_CH = []


def prepare():
    hp = f'{ROOT}/build/video/frames/{LANG}/hedefler.json'
    E.HEDEF = json.load(open(hp)) if os.path.exists(hp) else {}
    scenes = DATA['sahneler']
    t0 = 0.0
    for sc in scenes:
        ap = f'{ROOT}/build/video/audio/{LANG}/akademi_{sc["id"]}.mp3'
        has = os.path.exists(ap) and not SILENT
        sp = duration(ap) if has else max(3.0, len(sc['metin']) / 15.0)
        dur = LEAD + sp + TAIL
        if sc['tur'] == 'bolum':
            dur = max(dur, 5.5)
        if sc['tur'] in ('kapak', 'kapanis'):
            dur = max(dur, 8.0)
        sc.update(_start=t0, _dur=dur, _sp=sp, _audio=ap if has else None, _cumleler=E.sentences(sc['metin']))
        if sc['tur'] in ('belge', 'sayfalar'):
            sc['_pages'] = page_count(sc['pdf'])
        t0 += dur
    return scenes, t0


def load_scene_assets(sc):
    if sc['tur'] == 'belge':
        sc['_img'] = page_image(sc['pdf'], sc.get('sayfa', 1))
        sc['_marks'] = marks_of(sc)
    elif sc['tur'] == 'resim':
        im = Image.open(f"{ROOT}/{sc['resim']}").convert('RGB')
        if sc.get('kirp'):
            x0, y0, x1, y1 = sc['kirp']
            im = im.crop((int(x0 * im.width), int(y0 * im.height), int(x1 * im.width), int(y1 * im.height)))
        sc['_img'] = im
        sc['_marks'] = [dict(box=m['kutu'], note=m['not']) for m in sc.get('isaretler', [])]


def render_frame(sc, t, total, still=False):
    fr = E.BG.copy()
    fn = RENDER[sc['tur']]
    tt = 999 if still else t
    if fn in (scene_ekran, scene_masaustu):
        fn(fr, sc, tt, sc['_dur'], sc['_sp'])
    else:
        fn(fr, sc, tt, sc['_dur'], sc['_sp'], still=still)
    if not still:
        chrome(fr, sc, sc['_start'] + t, total)
        if sc['tur'] != 'kapanis':
            subtitle(fr, sc, t - LEAD, sc['_dur'] - LEAD)
    return fr


def render_scene(args):
    idx, total, sil = args
    global SILENT
    SILENT = sil
    scenes, _ = prepare()
    sc = scenes[idx]
    E.BG = E.make_background()
    load_scene_assets(sc)
    out = f'{OUT}/parca/{idx:03d}.mp4'
    n = int(round(sc['_dur'] * FPS))
    ff = subprocess.Popen(['ffmpeg', '-y', '-loglevel', 'error', '-f', 'rawvideo', '-pix_fmt', 'rgb24', '-s', f'{W}x{H}',
                           '-r', str(FPS), '-i', '-', '-c:v', 'libx264', '-preset', 'medium', '-crf', '20',
                           '-pix_fmt', 'yuv420p', '-r', str(FPS), out], stdin=subprocess.PIPE)
    bg = E.BG.convert('RGB')
    for f in range(n):
        t = f / FPS
        fr = render_frame(sc, t, total).convert('RGB')
        # Sahne başı ve sonu arka plana yumuşak geçiş.
        k = clamp((sc['_dur'] - t) / FADE)
        if idx != 0:
            k = min(k, clamp(t / FADE))
        if k < 1:
            fr = Image.blend(bg, fr, ease_out(k))
        ff.stdin.write(fr.tobytes())
    ff.stdin.close()
    ff.wait()
    return idx


def mux(video, scenes, total, out, t_from=0.0, t_to=None):
    """Görüntüye anlatımları ve kısık fon müziğini ekler (ses -14 LUFS)."""
    t_to = total if t_to is None else t_to
    inputs, filters, labels = ['-ss', f'{t_from:.3f}', '-to', f'{t_to:.3f}', '-i', video], [], []
    n = 1
    for sc in scenes:
        if not sc['_audio']:
            continue
        st = sc['_start'] + LEAD
        if st < t_from or st >= t_to:
            continue
        ms = int((st - t_from) * 1000)
        inputs += ['-i', sc['_audio']]
        filters.append(f'[{n}:a]adelay={ms}|{ms}[a{n}]')
        labels.append(f'[a{n}]')
        n += 1
    length = t_to - t_from
    music = f'{ROOT}/build/video/muzik.mp3'
    if os.path.exists(music):
        inputs += ['-stream_loop', '-1', '-i', music]
        filters.append(f'[{n}:a]volume={0.07 if labels else 0.3},afade=t=in:d=1.5,afade=t=out:st={max(length - 3, 0):.2f}:d=3[m]')
        labels.append('[m]')
        n += 1
    if not labels:
        subprocess.run(['ffmpeg', '-y', '-loglevel', 'error', *inputs, '-c', 'copy', out], check=True)
        return
    filters.append(f'{"".join(labels)}amix=inputs={len(labels)}:normalize=0:duration=longest,loudnorm=I=-14:TP=-1.5:LRA=11[aout]')
    venc = ['-c:v', 'copy'] if t_from == 0 and t_to == total else ['-c:v', 'libx264', '-preset', 'medium', '-crf', '20', '-pix_fmt', 'yuv420p']
    subprocess.run(['ffmpeg', '-y', '-loglevel', 'error', *inputs, '-filter_complex', ';'.join(filters),
                    '-map', '0:v', '-map', '[aout]', *venc, '-c:a', 'aac', '-b:a', '160k', '-ar', '48000',
                    '-t', f'{length:.3f}', '-movflags', '+faststart', out], check=True)


def slug(s):
    tr = str.maketrans('çğıöşüÇĞİÖŞÜâîû ', 'cgiosuCGIOSUaiu_')
    return ''.join(ch for ch in s.translate(tr) if ch.isalnum() or ch == '_').lower()


def chapter_slug(no):
    """Dosya adı: Latin harfli dillerde bölüm adı, diğerlerinde (Rusça, Arapça,
    Çince…) İngilizce bölüm adı. GitHub sürümü Latin olmayan adları bozar."""
    import unicodedata
    s = unicodedata.normalize('NFKD', slug(CHAPTERS[no]['ad'])).encode('ascii', 'ignore').decode()
    if len(s.strip('_')) >= 3 and s.isascii() and len(s) * 2 >= len(slug(CHAPTERS[no]['ad'])):
        return s
    try:
        en = json.load(open(f'{ROOT}/tool/video/akademi_en.json', encoding='utf-8'))
        return slug(next(b['ad'] for b in en['bolumler'] if b['no'] == no))
    except Exception:  # noqa: BLE001
        return f'bolum_{no:02d}'


def youtube_package(marks, scenes, total):
    """YouTube yükleme paketi: her bölüm için video + BAŞLIK/AÇIKLAMA metni, OKU_BENI
    ve tam video için bölüm zamanları. build/akademi/<dil>/Netice_Akademi_YouTube_<dil>.zip"""
    import zipfile
    t = DATA.get('sunum', {})
    if 'yt_baslik' not in t:
        return
    n = len(CHAPTERS)
    zaman = '\n'.join(f'{int(st // 60):02d}:{int(st % 60):02d} {name}' for st, name in marks)
    readme = (t['yt_oku_beni'] + '\n\n' + t['yt_tam'] + '\n' + f"{DATA['ad']}: {DATA['alt_baslik']} ("
              + t['yt_dk'].replace('{0}', str(round(total / 60))) + ')\n' + t['yt_tam_aciklama'] + '\n\n' + zaman + '\n')
    out = f'{OUT}/Netice_Akademi_YouTube_{LANG}.zip'
    with zipfile.ZipFile(out, 'w', zipfile.ZIP_STORED) as z:
        root = f'Netice_Akademi_YouTube_{LANG}'
        z.writestr(f'{root}/00_README.txt', readme)
        for no, b in sorted(CHAPTERS.items()):
            name = f'{no:02d}_Netice_Akademi_{chapter_slug(no)}'
            topics = [s['baslik'] for s in scenes if s.get('bolum') == no and s['tur'] != 'bolum' and s.get('baslik')]
            title = t['yt_baslik'].replace('{0}', f'{no}/{n}').replace('{1}', b['ad'])
            desc = '\n'.join([
                t['yt_giris'].replace('{0}', str(no)).replace('{1}', b['ad']), '',
                t['yt_ogrenecekler'], *[f'✅ {o}' for o in b['ogrenecekler']], '',
                t['yt_konular'], *[f'• {x}' for x in topics], '',
                t['yt_liste'].replace('{0}', str(n)), '',
                f"📲 {t['yt_indir']}", '🌐 www.neticeoptik.com', '✉️ info@neticeoptik.com', '',
                t['yt_tanim'], '', t['yt_etiketler']])
            z.writestr(f'{root}/{name}.txt', f"{t['yt_baslik_etiket']}:\n{title}\n\n{t['yt_aciklama_etiket']}:\n{desc}\n")
            src = next(f for f in sorted(os.listdir(f'{OUT}/bolumler')) if f.startswith(f'{no:02d}_'))
            z.write(f'{OUT}/bolumler/{src}', f'{root}/{name}.mp4')
    print(out)


def main():
    global TIMELINE_CH
    scenes, total = prepare()
    TIMELINE_CH = [s['_start'] for s in scenes if s['tur'] == 'bolum']
    os.makedirs(f'{OUT}/parca', exist_ok=True)
    kare = next((a.split('=', 1)[1] for a in sys.argv if a.startswith('--kare=')), None)
    if kare:
        sid, sec = kare.split(':')
        E.BG = E.make_background()
        for sc in scenes:
            if sc['id'] == sid:
                load_scene_assets(sc)
                still = sec == 'still'
                fr = render_frame(sc, 0 if still else float(sec), total, still=still)
                p = f'{OUT}/kare_{sid}_{sec}.png'
                fr.convert('RGB').save(p)
                print(p)
        return
    print(f'toplam {total / 60:.1f} dk, {len(scenes)} sahne')
    only = next((a.split('=', 1)[1].split(',') for a in sys.argv if a.startswith('--yalniz=')), None)
    jobs = int(next((a.split('=', 1)[1] for a in sys.argv if a.startswith('--is=')), os.cpu_count() or 2))
    idxs = [i for i, s in enumerate(scenes) if not only or s['id'] in only]
    # Uzun sahneler önce: iş yükü dengeli dağılır.
    idxs.sort(key=lambda i: -scenes[i]['_dur'])
    with ProcessPoolExecutor(jobs) as ex:
        for i in ex.map(render_scene, [(i, total, SILENT) for i in idxs]):
            print('sahne hazır:', scenes[i]['id'])
    if only:
        return
    lst = f'{OUT}/parca/liste.txt'
    with open(lst, 'w') as f:
        for i in range(len(scenes)):
            f.write(f"file '{i:03d}.mp4'\n")
    video = f'{OUT}/goruntu.mp4'
    subprocess.run(['ffmpeg', '-y', '-loglevel', 'error', '-f', 'concat', '-safe', '0', '-i', lst, '-c', 'copy', video], check=True)
    full = f'{OUT}/Netice_Akademi_{LANG}.mp4'
    mux(video, scenes, total, full)
    # Bölümler: ayrı videolar ve YouTube bölüm zamanları.
    os.makedirs(f'{OUT}/bolumler', exist_ok=True)
    marks = [(0.0, DATA['ad'])]
    starts = [(s['_start'], s['bolum']) for s in scenes if s['tur'] == 'bolum']
    end_of_course = next(s['_start'] for s in scenes if s['tur'] == 'kapanis')
    for j, (st, no) in enumerate(starts):
        en = starts[j + 1][0] if j + 1 < len(starts) else end_of_course
        b = CHAPTERS[no]
        marks.append((st, f"{no}. {b['ad']}"))
        mux(video, scenes, total, f"{OUT}/bolumler/{no:02d}_{chapter_slug(no)}.mp4", st, en)
        print('bölüm videosu:', no, b['ad'])
    marks.append((end_of_course, DATA.get('sunum', {}).get('kapanis') or {'tr': 'Kapanış', 'ru': 'Заключение', 'es': 'Cierre'}.get(LANG, 'Closing')))
    with open(f'{OUT}/bolumler.txt', 'w', encoding='utf-8') as f:
        for st, name in marks:
            f.write(f'{int(st // 60):02d}:{int(st % 60):02d} {name}\n')
    json.dump([{k: v for k, v in s.items() if k in ('id', 'tur', 'bolum', '_start', '_dur')} for s in scenes],
              open(f'{OUT}/zaman.json', 'w'), ensure_ascii=False, indent=0)
    os.remove(video)
    youtube_package(marks, scenes, total)
    print(full)


if __name__ == '__main__':
    main()
