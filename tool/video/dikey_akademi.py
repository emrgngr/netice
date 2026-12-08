#!/usr/bin/env python3
"""Netice Akademi dikey (9:16, 1080x1920) sürümü: telefonda tam ekran izlenir.

Aynı senaryo, aynı sesler ve aynı ekranlar (tool/video/akademi.py); yalnız sahne
yerleşimleri dikeye göre yeniden dizilir: başlık üstte, adımlar altında, cihaz ya da
belge ortada büyük, alt yazı en altta.

Kullanım (akademi.py ile aynı):
  python3 tool/video/dikey_akademi.py <dil> [--sessiz] [--is=4] [--yalniz=...] [--kare=sahne:saniye]
Çıktı: build/akademi-dikey/<dil>/ (Netice_Akademi_<dil>.mp4, bolumler/, bolumler.txt)
"""
import functools
import multiprocessing
import os
import sys
from concurrent.futures import ProcessPoolExecutor

if '--dikey' not in sys.argv:
    sys.argv.append('--dikey')  # egitim.py dikey ölçüleri (1080x1920) ve dikey kapanış

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import akademi as A  # noqa: E402
import compose as C  # noqa: E402
import egitim as E  # noqa: E402
from PIL import Image, ImageDraw  # noqa: E402

W, H = E.W, E.H
A.W, A.H = W, H
C.W, C.H = W, H  # parçacıklar ve parlamalar tüm kareyi kaplasın
A.OUT = f'{A.ROOT}/build/akademi-dikey/{A.LANG}'
A.TEXT_X = 80
A.COL_W = W - 160
# Alt yazı ve ilerleme çubuğu için ayrılan alan; içerik bunun üstünde kalır.
BOTTOM = H - 250
TOP = 200

F, text, pill, wrap, alpha = A.F, A.text, A.pill, A.wrap, A.alpha
ease_out, ease_back, clamp = A.ease_out, A.ease_back, A.clamp
EMERALD, EMERALD_D, GOLD, LANG = A.EMERALD, A.EMERALD_D, A.GOLD, A.LANG
DATA, CHAPTERS, UI = A.DATA, A.CHAPTERS, A.UI


def title_block(frame, sc, t, y=TOP + 30):
    return A.title_block(frame, sc, t, y=y, col_w=W - 160)


def steps_height(items, col_w=W - 160):
    d = ImageDraw.Draw(Image.new('RGBA', (8, 8)))
    fnt = F(34)
    h = 0
    for it in items:
        h += max(1, len(wrap(d, it, fnt, col_w - 80, LANG)[:3])) * 44 + 34
    return h


def device_zone(y_top, y_bottom, cap):
    """Cihaz için kullanılabilir yükseklik ve merkez."""
    avail = max(300, y_bottom - y_top)
    return min(cap, avail), (y_top + y_bottom) / 2


# ---------------------------------------------------------------- sahneler
def scene_ekran(frame, sc, t, dur, sp):
    y = title_block(frame, sc, t)
    items = sc.get('adimlar', [])
    A.step_list(frame, items, t, sp, y, col_w=W - 160)
    y += steps_height(items) + 10
    avail, cy = device_zone(y, BOTTOM, 1080)
    h = int(min(1000, avail - 70) // 10 * 10)
    info = E.phone_layer(sc['ekran'], h)
    sx, sy, s = E.place_device(frame, info, W / 2, cy, t, dur, appear=0.15)
    tg = E.HEDEF.get(sc['ekran']) or []
    if tg and sc.get('hedef') is not None:
        x, yy, w, hh = tg[min(sc['hedef'], len(tg) - 1)]
        E.ring(frame, sx + x * s, sy + yy * s, w * s, hh * s, t - 1.6)


def scene_masaustu(frame, sc, t, dur, sp):
    y = title_block(frame, sc, t)
    items = sc.get('adimlar', [])
    A.step_list(frame, items, t, sp, y, col_w=W - 160)
    y += steps_height(items) + 10
    avail, cy = device_zone(y, BOTTOM, 900)
    shot = Image.open(f'{A.ROOT}/build/screenshots/{LANG}/masaustu_{sc["ekran"]}.png')
    ratio = shot.height / shot.width
    w = int(min(900, (avail - 80) / ratio) // 10 * 10)
    info = E.laptop_layer(sc['ekran'], w)
    E.place_device(frame, info, W / 2, cy, t, dur, appear=0.15, zoom=0.03)


def marks_height(marks, still=False):
    d = ImageDraw.Draw(Image.new('RGBA', (8, 8)))
    fnt = F(32)
    return sum(len(wrap(d, m['note'], fnt, W - 160 - 66, LANG)[:2]) * 42 + 30 for m in marks)


def scene_belge(frame, sc, t, dur, sp, still=False):
    img = sc['_img']
    marks = sc['_marks']
    y = title_block(frame, sc, t)
    notes_h = marks_height(marks)
    notes_y = BOTTOM - notes_h
    A.VP = (60, int(y), W - 60, int(notes_y - 28))
    cur = A.draw_doc(frame, img, marks, t, sp, still=still)
    d = ImageDraw.Draw(frame)
    fnt = F(32)
    intro = min(3.0, max(1.6, sp * 0.16))
    seg = (sp - intro) / max(1, len(marks))
    yy = notes_y
    x = A.TEXT_X
    for i, m in enumerate(marks):
        t_on = intro + i * seg + 0.6
        a = 1.0 if still else ease_out((t - t_on) / 0.5)
        lines = wrap(d, m['note'], fnt, W - 160 - 66, LANG)[:2]
        if a > 0:
            on = still or i == cur
            done = not still and cur > i
            A.num_badge(frame, x + 24, yy + 24, 24, i + 1, a, EMERALD_D if on or done else (60, 76, 130), done=done)
            for li, ln in enumerate(lines):
                text(frame, (x + 66 + 24 * (1 - a), yy + 24 + li * 42), ln, fnt,
                     (255, 255, 255) if on else (190, 198, 226), a, anchor='lm')
        yy += len(lines) * 42 + 30
    if sc.get('pdf') and not still:
        n = sc.get('_pages', 1)
        lab = f"{UI['sayfa']} {sc.get('sayfa', 1)} / {n}"
        pill(frame, A.VP[0] + 18, A.VP[1] + 16, lab, F(22, True), (6, 11, 28, 200), a=ease_out((t - 0.5) / 0.5), pad=(16, 8))


def scene_resim(frame, sc, t, dur, sp, still=False):
    scene_belge(frame, sc, t, dur, sp, still=still)


def scene_okuma(frame, sc, t, dur, sp, still=False):
    y = title_block(frame, sc, t)
    scr, (td, tr_) = A.camera_screen(sc, sp * 0.62 if still else t, sp)
    items = sc.get('adimlar', [])
    if sc.get('uyari'):
        active = None if still else min(len(items) - 1, int(t / (td / len(items)))) if t < td else len(items)
    else:
        active = None if still else (0 if t < td else (1 if t < tr_ else 2))
    A.step_list(frame, items, t if not still else 999, sp, y, col_w=W - 160, active=active, start=0.3)
    y += steps_height(items) + 10
    avail, cy = device_zone(y, BOTTOM, 1080)
    h = int(min(1000, avail - 70) // 10 * 10)
    lay = A.phone_from_image(scr, h)
    a = 1 if still else ease_out((t - 0.15) / 0.7)
    lay = alpha(lay, a)
    px, py = int(W / 2 - lay.width / 2), int(cy - lay.height / 2 + (1 - a) * 60)
    frame.alpha_composite(lay, (px, py))
    if not still and tr_ <= t < tr_ + 1.2:
        k = (t - tr_) / 1.2
        ov = Image.new('RGBA', frame.size, (0, 0, 0, 0))
        od = ImageDraw.Draw(ov)
        bx, by = px + lay.width - 70, py + 170
        for j in range(3):
            r = 30 + 70 * k + j * 28
            od.arc([bx - r, by - r, bx + r, by + r], -50, 50, fill=EMERALD + (int(220 * (1 - k)),), width=6)
        frame.alpha_composite(ov)


def scene_sayfalar(frame, sc, t, dur, sp, still=False):
    slug = sc['pdf']
    n = sc['_pages']
    a = 1 if still else ease_out((t - 0.1) / 0.6)
    d = ImageDraw.Draw(frame)
    lines = wrap(d, sc['baslik'], F(60, True), W - 140, LANG)
    y = TOP + 60
    for ln in lines:
        text(frame, (W / 2, y + 20 * (1 - a)), ln, F(60, True), (255, 255, 255), a, anchor='mm')
        y += 74
    ImageDraw.Draw(frame).rounded_rectangle([W / 2 - 55, y - 10, W / 2 + 55, y - 4], 3, fill=EMERALD)
    top = y + 40
    labels = sc.get('etiketler', [])
    gap, lab_h = 26, 120
    best = None
    for cols in range(1, n + 1):
        rows = (n + cols - 1) // cols
        pw = (W - 120 - (cols - 1) * gap) / cols
        ph = pw * 842 / 595
        if rows * (ph + lab_h) > BOTTOM - top:
            ph = (BOTTOM - top) / rows - lab_h
            pw = ph * 595 / 842
        if best is None or pw > best[1]:
            best = (cols, int(pw), int(ph))
    cols, pw, ph = best
    step = 0.5 if still else max(0.5, min(1.6, (sp - 1.5) / n))
    for i in range(n):
        k = 1 if still else ease_back((t - 0.8 - i * step) / 0.6)
        if k <= 0:
            continue
        kk = clamp(k)
        r, c = divmod(i, cols)
        inrow = min(cols, n - r * cols)
        x0 = W / 2 - (inrow * pw + (inrow - 1) * gap) / 2
        key = ('thumb', slug, i, pw)
        if key not in A._cache:
            from PIL import ImageFilter
            im = A.page_image(slug, i + 1).resize((pw, ph), Image.LANCZOS).convert('RGBA')
            lay = Image.new('RGBA', (pw + 60, ph + 60), (0, 0, 0, 0))
            sh = Image.new('RGBA', lay.size, (0, 0, 0, 0))
            ImageDraw.Draw(sh).rectangle([34, 40, pw + 30, ph + 36], fill=(0, 0, 0, 150))
            lay = Image.alpha_composite(lay, sh.filter(ImageFilter.GaussianBlur(14)))
            lay.paste(im, (30, 24))
            A._cache[key] = lay
        lay = alpha(A._cache[key], kk)
        x = x0 + c * (pw + gap)
        yy = top + r * (ph + lab_h) + 30 * (1 - kk)
        frame.alpha_composite(lay, (int(x - 30), int(yy - 24)))
        A.num_badge(frame, x + pw / 2, yy + ph + 34, 20, i + 1, kk)
        if i < len(labels):
            for li, ln in enumerate(wrap(d, labels[i], F(24, True), pw + 10, LANG)[:2]):
                text(frame, (x + pw / 2, yy + ph + 76 + li * 30), ln, F(24, True), (235, 240, 252), kk, anchor='mm')


def scene_kapak(frame, sc, t, dur, sp, still=False):
    if not still:
        C.particles(frame, t)
    cx = W / 2
    mark, _ = C.draw_mark(240, 99 if still else t)
    frame.alpha_composite(mark, (int(cx - 120), 360))
    a = 1 if still else ease_out((t - 1.2) / 0.7)
    text(frame, (cx, 760 + 20 * (1 - a)), DATA['ad'], F(112, True), (255, 255, 255), a, anchor='mm')
    a = 1 if still else ease_out((t - 1.7) / 0.7)
    d = ImageDraw.Draw(frame)
    y = 880
    for ln in wrap(d, DATA['alt_baslik'], F(52, True), W - 140, LANG):
        text(frame, (cx, y), ln, F(52, True), EMERALD, a, anchor='mm')
        y += 66
    a = 1 if still else ease_out((t - 2.3) / 0.6)
    n = len(DATA['bolumler'])
    mins = round(sum(s.get('_dur', 0) for s in DATA['sahneler']) / 60) or 20
    y += 30
    for s in (f"{n} {UI['bolum_s']} · {mins} {UI['dakika']}", 'iOS · Android · Windows · macOS'):
        sw = d.textlength(s, font=F(32, True)) + 60
        pill(frame, cx - sw / 2, y, s, F(32, True), (255, 255, 255, 34), a=a, pad=(30, 14))
        y += 84
    keys = [b['simge'] for b in DATA['bolumler']]
    sz, gap, per = 104, 26, 7
    y += 60
    for i, k in enumerate(keys):
        r, c = divmod(i, per)
        inrow = min(per, len(keys) - r * per)
        x0 = cx - (inrow * sz + (inrow - 1) * gap) / 2
        kk = 1 if still else clamp(ease_back((t - 2.8 - i * 0.12) / 0.5))
        if kk <= 0:
            continue
        frame.alpha_composite(alpha(A.icon(k, sz), kk), (int(x0 + c * (sz + gap)), int(y + r * (sz + gap) + 20 * (1 - kk))))


def scene_harita(frame, sc, t, dur, sp, still=False, current=None):
    cx = W / 2
    a = 1 if still else ease_out((t - 0.1) / 0.6)
    d = ImageDraw.Draw(frame)
    y = TOP + 50
    for ln in wrap(d, sc['baslik'], F(56, True), W - 140, LANG):
        text(frame, (cx, y + 20 * (1 - a)), ln, F(56, True), (255, 255, 255), a, anchor='mm')
        y += 70
    bl = DATA['bolumler']
    cols = 2
    gx, gy = 24, 18
    cw = (W - 120 - gx) / cols
    rows = (len(bl) + cols - 1) // cols
    y0 = y + 20
    ch = min(170, (BOTTOM - y0) / rows - gy)
    step = 0.3 if still else max(0.25, min(0.9, (sp - 2.0) / len(bl)))
    isz = int(min(84, ch - 40))
    for i, b in enumerate(bl):
        r, c = divmod(i, cols)
        x = 60 + c * (cw + gx)
        yb = y0 + r * (ch + gy)
        k = 1 if still else clamp(ease_out((t - 0.8 - i * step) / 0.5))
        if k <= 0:
            continue
        on = current == b['no']
        yy = yb + 20 * (1 - k)
        ov = Image.new('RGBA', frame.size, (0, 0, 0, 0))
        ImageDraw.Draw(ov).rounded_rectangle([x, yy, x + cw, yy + ch], 26,
                                             fill=(255, 255, 255, int((40 if on else 18) * k)),
                                             outline=(EMERALD + (int(255 * k),)) if on else (255, 255, 255, int(40 * k)),
                                             width=4 if on else 2)
        frame.alpha_composite(ov)
        frame.alpha_composite(alpha(A.icon(b['simge'], isz), k), (int(x + 18), int(yy + ch / 2 - isz / 2)))
        text(frame, (x + cw - 18, yy + 34), f"{b['no']:02d}", F(30, True),
             EMERALD if on else (255, 255, 255), k if on else k * 0.45, anchor='rm')
        tx = x + 18 + isz + 18
        ls = wrap(d, b['ad'], F(29, True), cw - (tx - x) - 56, LANG)[:2]
        for li, ln in enumerate(ls):
            text(frame, (tx, yy + ch / 2 + (li - (len(ls) - 1) / 2) * 36), ln, F(29, True), (255, 255, 255), k, anchor='lm')


def scene_bolum(frame, sc, t, dur, sp, still=False):
    b = CHAPTERS[sc['bolum']]
    if not still:
        C.particles(frame, t, seed=b['no'])
    cx = W / 2
    k = 1 if still else clamp(ease_back((t - 0.1) / 0.7))
    ic = A.icon(b['simge'], 300)
    s = 0.85 + 0.15 * k
    ic2 = alpha(ic.resize((int(ic.width * s), int(ic.height * s)), Image.LANCZOS), clamp(k))
    frame.alpha_composite(ic2, (int(cx - ic2.width / 2), int(470 - ic2.height / 2)))
    d = ImageDraw.Draw(frame)
    a = 1 if still else ease_out((t - 0.3) / 0.5)
    lab = f"{UI['bolum']} {b['no']} / {len(DATA['bolumler'])}"
    pw = d.textlength(lab, font=F(30, True)) + 48
    pill(frame, cx - pw / 2, 680, lab, F(30, True), EMERALD_D + (255,), a=a, pad=(24, 12))
    a = 1 if still else ease_out((t - 0.5) / 0.6)
    fnt = F(84, True)
    lines = wrap(d, b['ad'], fnt, W - 140, LANG)
    if len(lines) > 3:
        fnt = F(68, True)
        lines = wrap(d, b['ad'], fnt, W - 140, LANG)
    lh = int(fnt.size * 1.2)
    y = 820
    for ln in lines:
        text(frame, (cx, y + lh / 2 + 26 * (1 - a)), ln, fnt, (255, 255, 255), a, anchor='mm')
        y += lh
    y += 50
    x = 100
    a = 1 if still else ease_out((t - 1.0) / 0.5)
    text(frame, (x, y), UI['ogren'], F(34, True), GOLD, a)
    y += 76
    for i, it in enumerate(b['ogrenecekler']):
        kk = 1 if still else ease_out((t - 1.3 - i * 0.35) / 0.5)
        ls = wrap(d, it, F(38), W - 100 - 66 - 80, LANG)[:2]
        if kk > 0:
            A.check_icon(frame, x + 22, y + 22, 22, kk)
            for li, ln in enumerate(ls):
                text(frame, (x + 66 + 20 * (1 - kk), y + 22 + li * 50), ln, F(38), (235, 240, 252), kk, anchor='lm')
        y += len(ls) * 50 + 24
    n = len(DATA['bolumler'])
    dx = 34
    x0 = cx - (n - 1) * dx / 2
    yd = BOTTOM + 10
    for i in range(n):
        on = i + 1 == b['no']
        done = i + 1 < b['no']
        r = 10 if on else 7
        d.ellipse([x0 + i * dx - r, yd - r, x0 + i * dx + r, yd + r],
                  fill=EMERALD if on else (EMERALD_D if done else (52, 62, 96)))


def scene_kapanis(frame, sc, t, dur, sp, still=False):
    E.scene_cta_v(frame, sc, 99 if still else t, dur)
    a = 1 if still else ease_out((t - 4.2) / 0.6)
    text(frame, (W / 2, H - 110), sc.get('eposta', ''), F(34, True), A.SOFT, a, anchor='mm')


def chrome(frame, sc, gt, total):
    if sc['tur'] not in ('kapak', 'harita', 'bolum', 'kapanis'):
        mk, _ = C.draw_mark(48)
        frame.alpha_composite(mk, (60, 60))
        text(frame, (122, 84), DATA['ad'], F(30, True), (255, 255, 255), 1, anchor='lm')
        b = CHAPTERS.get(sc.get('bolum'))
        if b:
            d = ImageDraw.Draw(frame)
            lab = f"{b['no']} · {b['ad']}"
            fnt = F(24, True)
            name_end = 122 + d.textlength(DATA['ad'], font=F(30, True)) + 30
            tw = d.textlength(lab, font=fnt)
            x1 = W - 60
            x0 = x1 - tw - 30 - 44
            y0 = 60
            if x0 < name_end:  # sığmazsa ikinci satıra
                x0, x1, y0 = 60, 60 + tw + 30 + 44, 124
            ov = Image.new('RGBA', frame.size, (0, 0, 0, 0))
            ImageDraw.Draw(ov).rounded_rectangle([x0, y0, x1, y0 + 48], 24, fill=(255, 255, 255, 26))
            frame.alpha_composite(ov)
            frame.alpha_composite(A.icon(b['simge'], 34), (int(x0 + 8), y0 + 7))
            text(frame, (x0 + 52, y0 + 24), lab, fnt, (235, 240, 252), 1, anchor='lm')
    d = ImageDraw.Draw(frame)
    d.rectangle([0, H - 10, W, H], fill=(38, 48, 82))
    d.rectangle([0, H - 10, W * clamp(gt / total), H], fill=EMERALD)
    for c in A.TIMELINE_CH:
        x = W * c / total
        d.rectangle([x - 1, H - 10, x + 1, H], fill=(6, 11, 28))


def subtitle(frame, sc, t, dur):
    parts = sc['_cumleler']
    if not parts or t < 0:
        return
    talk = max(dur - A.TAIL, 0.1)
    tot = sum(len(p) for p in parts)
    acc = 0
    cur = parts[-1]
    for p in parts:
        acc += len(p)
        if t < talk * acc / tot:
            cur = p
            break
    fnt = F(34)
    d = ImageDraw.Draw(frame)
    lines = wrap(d, cur, fnt, W - 140, LANG)[:3]
    lh = 46
    bh = len(lines) * lh + 26
    y0 = H - 50 - bh
    bw = max(d.textlength(ln, font=fnt) for ln in lines) + 56
    a = clamp(t / 0.3) * clamp((dur - t) / 0.3)
    ov = Image.new('RGBA', frame.size, (0, 0, 0, 0))
    od = ImageDraw.Draw(ov)
    od.rounded_rectangle([W / 2 - bw / 2, y0, W / 2 + bw / 2, y0 + bh], 18, fill=(6, 11, 28, int(215 * a)))
    for i, ln in enumerate(lines):
        od.text((W / 2, y0 + 13 + i * lh + lh / 2), ln, font=fnt, fill=(255, 255, 255, int(255 * a)), anchor='mm',
                direction=E.DIR)
    frame.alpha_composite(ov)


# render_frame scene_ekran/scene_masaustu'yu adıyla karşılaştırır: akademi'deki adları da değiştir.
A.scene_ekran, A.scene_masaustu = scene_ekran, scene_masaustu
A.RENDER.update({'kapak': scene_kapak, 'harita': scene_harita, 'bolum': scene_bolum, 'ekran': scene_ekran,
                 'masaustu': scene_masaustu, 'belge': scene_belge, 'sayfalar': scene_sayfalar,
                 'okuma': scene_okuma, 'resim': scene_resim, 'kapanis': scene_kapanis})
A.chrome, A.subtitle = chrome, subtitle
A.youtube_package = lambda *a, **k: None  # YouTube paketi yatay sürümde
# Değiştirilmiş modül alt süreçlere aynen geçsin (forkserver/spawn yeniden içe aktarır).
A.ProcessPoolExecutor = functools.partial(ProcessPoolExecutor, mp_context=multiprocessing.get_context('fork'))

if __name__ == '__main__':
    A.main()
