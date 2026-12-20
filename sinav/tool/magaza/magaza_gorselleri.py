#!/usr/bin/env python3
"""Netice Sınav mağaza görselleri (Google Play, App Store, Mac App Store, Microsoft Store).

Önce ekran görüntüleri üretilir:
  flutter test tool/ekranlar_test.dart                     → build/ekranlar/
  flutter test tool/ekranlar_test.dart --dart-define=DIL=en → build/ekranlar/en/
Sonra: python3 tool/magaza/magaza_gorselleri.py <çıktı klasörü>

Renkler "Zümrüt Gece": koyu lacivert zemin, zümrüt ışık; zemin koyu olduğundan yazılar beyaz/açık.
"""
import os
import sys

from PIL import Image, ImageDraw, ImageFilter, ImageFont

SINAV = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
REPO = os.path.dirname(SINAV)
SHOTS = os.path.join(SINAV, 'build', 'ekranlar')
FONT = os.path.join(REPO, 'assets', 'fonts', 'PlusJakartaSans_{}.ttf')
ICON = os.path.join(SINAV, 'assets', 'brand', 'sinav_simge_1024.png')

NAVY1, NAVY2 = (10, 20, 58), (4, 30, 52)
EMERALD = (16, 185, 129)
MINT = (167, 243, 208)
PINK = (244, 114, 182)
WHITE = (255, 255, 255)

# (ekran, başlık TR, alt satır TR, başlık EN, alt satır EN)
PHONE = [
    ('tel_01_ana_gunduz', 'Sınavına her gün\nbir adım daha yaklaş', 'KPSS, YKS, LGS, YDS, IELTS, SAT dahil 185 sınav',
     'Get closer to your exam\nevery single day', 'KPSS, YKS, LGS, YDS, IELTS, SAT, 185 exams in all'),
    ('tel_05_soru_gunduz', '265.000+ soru', 'Her soruda açıklama ve dayanak',
     '265,000+ questions', 'Every answer explained, with its source'),
    ('tel_03_konu_ozeti_gunduz', 'Konu özetleri\nve hap bilgiler', 'Sınavda çıkan her şey, kısa ve net',
     'Topic summaries\nand quick facts', 'Everything the exam asks, short and clear'),
    ('tel_06_sonuc_gunduz', 'Süreli denemeler,\nnet ve puan', 'Gerçek sınav gibi çöz, sonucunu hemen gör',
     'Timed mock exams,\nnet score and points', 'Solve like the real exam, see results instantly'),
    ('tel_08_defter_gunduz', 'Yanlış defteri ve\nzayıf konu radarı', 'Hatalarını tekrar et, eksiğini kapat',
     'Mistake notebook and\nweak-topic radar', 'Review your mistakes, close your gaps'),
    ('tel_31_podcast_oynatici_gunduz', 'Konuları podcast\nolarak dinle', 'Stüdyo sesiyle, yolda ve sporda',
     'Listen to topics\nas a podcast', 'Studio voices, on the go'),
    ('tel_70_guvenlik_merkezi_gunduz', 'Polis, jandarma ve\naskerî sınavlar', 'Mülakat provası, fiziki yeterlilik, mevzuat',
     'Police, gendarmerie and\nmilitary exams', 'Interview practice, fitness timer, legislation'),
    ('tel_11_duello_gunduz', 'Arkadaşınla düello,\nhaftalık lig', 'Hesap yok, verilerin cihazında',
     'Duel your friends,\nweekly league', 'No account needed, your data stays on device'),
]

DESKTOP = [
    ('pc_01_ana_gunduz', 'Bilgisayarda da çalış', 'Windows ve Mac için Netice Sınav', 'Study on your computer too', 'Netice Sınav for Windows and Mac'),
    ('pc_03_konu_ozeti_gunduz', 'Konu özetleri ve hap bilgiler', 'Geniş ekranda iki bölmeli okuma', 'Topic summaries and quick facts', 'Two-pane reading on a big screen'),
    ('pc_05_soru_gunduz', '265.000+ soru', 'Her soruda açıklama ve dayanak', '265,000+ questions', 'Every answer explained, with its source'),
    ('pc_06_sonuc_gunduz', 'Süreli denemeler', 'Net, puan ve konu konu analiz', 'Timed mock exams', 'Net score, points and topic analysis'),
    ('pc_70_guvenlik_merkezi_gunduz', 'Güvenlik ve Askerî bölümü', 'Polis, jandarma, sahil güvenlik ve TSK sınavları', 'Security and Military section', 'Police, gendarmerie, coast guard and armed forces exams'),
    ('pc_31_podcast_oynatici_gunduz', 'Podcast olarak dinle', 'Stüdyo sesiyle konu anlatımı', 'Listen as a podcast', 'Topics told in studio voices'),
]


if os.environ.get('APPLE') == '1':
    # Apple mağazalarında başka platform adı geçmez (inceleme kuralı 2.3.10).
    DESKTOP[0] = ('pc_01_ana_gunduz', 'Geniş ekranda çalış', 'iPad ve Mac için Netice Sınav', 'Study on a big screen', 'Netice Sınav for iPad and Mac')


def font(weight, size):
    return ImageFont.truetype(FONT.format(weight), int(size))


def shot(lang, name):
    p = os.path.join(SHOTS, name + '.png') if lang == 'tr' else os.path.join(SHOTS, lang, name + '.png')
    if not os.path.exists(p):
        p = os.path.join(SHOTS, name + '.png')
    return Image.open(p).convert('RGB')


def background(w, h, glow=(0.75, 0.25)):
    """Koyu lacivert dikey geçiş + zümrüt ve pembe ışık."""
    bg = Image.new('RGB', (w, h))
    d = ImageDraw.Draw(bg)
    for y in range(h):
        t = y / max(1, h - 1)
        d.line([(0, y), (w, y)], fill=tuple(int(NAVY1[i] + (NAVY2[i] - NAVY1[i]) * t) for i in range(3)))
    glow_l = Image.new('L', (w, h), 0)
    g = ImageDraw.Draw(glow_l)
    r = int(max(w, h) * 0.38)
    cx, cy = int(w * glow[0]), int(h * glow[1])
    g.ellipse([cx - r, cy - r, cx + r, cy + r], fill=110)
    glow_l = glow_l.filter(ImageFilter.GaussianBlur(r * 0.45))
    bg = Image.composite(Image.new('RGB', (w, h), EMERALD), bg, glow_l)
    pink = Image.new('L', (w, h), 0)
    g = ImageDraw.Draw(pink)
    r2 = int(max(w, h) * 0.22)
    cx, cy = int(w * (1 - glow[0])), int(h * 0.92)
    g.ellipse([cx - r2, cy - r2, cx + r2, cy + r2], fill=45)
    pink = pink.filter(ImageFilter.GaussianBlur(r2 * 0.5))
    return Image.composite(Image.new('RGB', (w, h), PINK), bg, pink)


def rounded(im, radius):
    m = Image.new('L', im.size, 0)
    ImageDraw.Draw(m).rounded_rectangle([0, 0, im.size[0] - 1, im.size[1] - 1], radius=radius, fill=255)
    out = im.convert('RGBA')
    out.putalpha(m)
    return out


def shadow(size, radius, blur, alpha=150):
    w, h = size
    pad = blur * 3
    s = Image.new('RGBA', (w + pad * 2, h + pad * 2), (0, 0, 0, 0))
    ImageDraw.Draw(s).rounded_rectangle([pad, pad, pad + w, pad + h], radius=radius, fill=(0, 0, 0, alpha))
    return s.filter(ImageFilter.GaussianBlur(blur)), pad


def phone(screen, width):
    """Telefon çerçevesi: ince koyu kenar, yuvarlak köşe."""
    sw = width - int(width * 0.06)
    sh = int(screen.size[1] * sw / screen.size[0])
    scr = rounded(screen.resize((sw, sh), Image.LANCZOS), int(sw * 0.11))
    b = (width - sw) // 2
    body = Image.new('RGBA', (width, sh + b * 2), (0, 0, 0, 0))
    ImageDraw.Draw(body).rounded_rectangle([0, 0, width - 1, sh + b * 2 - 1], radius=int(width * 0.13), fill=(18, 22, 34, 255), outline=(70, 80, 105, 255), width=max(2, width // 220))
    body.alpha_composite(scr, (b, b))
    return body


def tablet(screen, width):
    sw = width - int(width * 0.04)
    sh = int(screen.size[1] * sw / screen.size[0])
    scr = rounded(screen.resize((sw, sh), Image.LANCZOS), int(sw * 0.02))
    b = (width - sw) // 2
    body = Image.new('RGBA', (width, sh + b * 2), (0, 0, 0, 0))
    ImageDraw.Draw(body).rounded_rectangle([0, 0, width - 1, sh + b * 2 - 1], radius=int(width * 0.045), fill=(18, 22, 34, 255), outline=(70, 80, 105, 255), width=max(2, width // 400))
    body.alpha_composite(scr, (b, b))
    return body


def window(screen, width, style):
    """Mac (trafik ışıklı) ya da Windows penceresi."""
    bar = int(width * 0.03)
    sh = int(screen.size[1] * width / screen.size[0])
    win = Image.new('RGBA', (width, sh + bar), (0, 0, 0, 0))
    d = ImageDraw.Draw(win)
    d.rounded_rectangle([0, 0, width - 1, sh + bar - 1], radius=int(width * 0.012), fill=(236, 238, 243, 255))
    if style == 'mac':
        for i, col in enumerate([(255, 95, 87), (254, 188, 46), (40, 200, 64)]):
            cx = int(bar * (0.8 + i * 0.75))
            r = int(bar * 0.2)
            d.ellipse([cx - r, bar // 2 - r, cx + r, bar // 2 + r], fill=col)
        f = font('600SemiBold', bar * 0.42)
        t = 'Netice Sınav'
        d.text(((width - d.textlength(t, font=f)) / 2, bar * 0.26), t, font=f, fill=(90, 98, 115))
    else:
        f = font('500Medium', bar * 0.4)
        d.text((int(bar * 0.6), bar * 0.27), 'Netice Sınav', font=f, fill=(60, 66, 80))
        for i, ch in enumerate(['—', '☐', '✕']):
            x = width - int(bar * (1.2 + (2 - i) * 1.4))
            d.text((x, bar * 0.2), ch, font=font('500Medium', bar * 0.42), fill=(60, 66, 80))
    win.alpha_composite(screen.resize((width, sh), Image.LANCZOS).convert('RGBA'), (0, bar))
    m = Image.new('L', win.size, 0)
    ImageDraw.Draw(m).rounded_rectangle([0, 0, win.size[0] - 1, win.size[1] - 1], radius=int(width * 0.012), fill=255)
    win.putalpha(m)
    return win


def place(canvas, dev, x, y, radius, blur):
    s, pad = shadow(dev.size, radius, blur)
    canvas.paste(s, (x - pad, y - pad + blur // 2), s)
    canvas.paste(dev, (x, y), dev)


def text_center(d, lines, fnt, fill, y, W, step):
    for ln in lines:
        d.text(((W - d.textlength(ln, font=fnt)) / 2, y), ln, font=fnt, fill=fill)
        y += step
    return y


def fit_lines(d, text, fnt_name, size, max_w):
    """Satırlar sığana kadar puntoyu küçültür."""
    lines = text.split('\n')
    while size > 10:
        f = font(fnt_name, size)
        if all(d.textlength(ln, font=f) <= max_w for ln in lines):
            return f, lines, size
        size *= 0.94
    return font(fnt_name, size), lines, size


def badge(d, text, cx, y, scale):
    f = font('800ExtraBold', scale * 0.022)
    w = d.textlength(text, font=f)
    pad = scale * 0.018
    h = scale * 0.042
    d.rounded_rectangle([cx - w / 2 - pad, y, cx + w / 2 + pad, y + h], radius=h / 2, fill=(5, 150, 105))
    d.text((cx - w / 2, y + h * 0.2), text, font=f, fill=WHITE)  # yeşil zemin üzerinde beyaz
    return y + h


def portrait(scr, title, sub, W, H, kind='phone', tag=None):
    c = background(W, H)
    d = ImageDraw.Draw(c)
    scale = W
    y = int(H * 0.045)
    if tag:
        y = int(badge(d, tag, W / 2, y, scale) + H * 0.014)
    ft, lines, size = fit_lines(d, title, '800ExtraBold', scale * 0.078, W * 0.9)
    y = text_center(d, lines, ft, WHITE, y, W, size * 1.18)
    fs, sl, ss = fit_lines(d, sub, '600SemiBold', scale * 0.037, W * 0.9)
    y = text_center(d, sl, fs, MINT, y + H * 0.008, W, ss * 1.3)
    top = int(y + H * 0.03)
    if kind == 'phone':
        dev = phone(scr, int(W * 0.74))
    else:
        dev = tablet(scr, int(W * 0.86))
    x = (W - dev.size[0]) // 2
    place(c, dev, x, top, int(dev.size[0] * 0.12), int(W * 0.02))
    return c


def landscape(scr, title, sub, W, H, style):
    c = background(W, H, glow=(0.2, 0.3))
    d = ImageDraw.Draw(c)
    ft, lines, size = fit_lines(d, title, '800ExtraBold', H * 0.07, W * 0.86)
    y = text_center(d, lines, ft, WHITE, int(H * 0.05), W, size * 1.15)
    fs, sl, ss = fit_lines(d, sub, '600SemiBold', H * 0.034, W * 0.86)
    y = text_center(d, sl, fs, MINT, y + H * 0.005, W, ss * 1.3)
    top = int(y + H * 0.035)
    if style == 'tablet':
        dev = tablet(scr, int(W * 0.78))
    else:
        dev = window(scr, int(W * 0.8), style)
    # Alt kenardan taşmasın.
    if top + dev.size[1] > H * 0.97:
        k = (H * 0.97 - top) / dev.size[1]
        dev = dev.resize((int(dev.size[0] * k), int(dev.size[1] * k)), Image.LANCZOS)
    place(c, dev, (W - dev.size[0]) // 2, top, int(dev.size[0] * 0.02), int(W * 0.01))
    return c


def save(im, path):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    if path.endswith('.jpg'):
        im.convert('RGB').save(path, quality=92, optimize=True)
    else:
        im.convert('RGB').save(path, optimize=True)


def icon_img(size):
    return Image.open(ICON).convert('RGBA').resize((size, size), Image.LANCZOS)


def feature_graphic(lang, out):
    """Google Play öne çıkan görsel 1024x500."""
    W, H = 1024, 500
    c = background(W, H, glow=(0.78, 0.4))
    d = ImageDraw.Draw(c)
    ic = rounded(icon_img(150).convert('RGB'), 34)
    c.paste(ic, (60, 70), ic)
    d.text((230, 82), 'Netice Sınav', font=font('800ExtraBold', 52), fill=WHITE)
    d.text((232, 150), 'Oku. Çöz. Neticeyi gör.' if lang == 'tr' else 'Read. Solve. See the result.', font=font('600SemiBold', 26), fill=MINT)
    lines = (['265.000+ soru · 185 sınav', 'Konu özeti · Hap bilgi · Deneme', 'Podcast · Düello · Güvenlik ve Askerî']
             if lang == 'tr' else ['265,000+ questions · 185 exams', 'Summaries · Quick facts · Mock exams', 'Podcast · Duels · Security & Military'])
    y = 268
    for ln in lines:
        d.ellipse([64, y + 11, 76, y + 23], fill=EMERALD)
        d.text((90, y), ln, font=font('700Bold', 25), fill=WHITE)
        y += 50
    tel = phone(shot(lang, 'tel_01_ana_gunduz'), 230)
    tel = tel.crop((0, 0, tel.size[0], min(tel.size[1], 460)))
    place(c, tel, 740, 40, 30, 12)
    save(c, os.path.join(out, 'google-play', lang, 'one_cikan_gorsel_1024x500.png'))


def store_logos(out):
    """Simgeler ve Microsoft Store logo/kutu görselleri."""
    save(icon_img(512), os.path.join(out, 'google-play', 'simge_512.png'))
    save(icon_img(1024), os.path.join(out, 'app-store', 'simge_1024.png'))
    ms = os.path.join(out, 'microsoft-store', 'logolar')
    for s in (300, 1080, 2160):
        save(icon_img(s), os.path.join(ms, f'kare_{s}x{s}.png'))
    # Poster (2:3) 720x1080 ve 1440x2160: simge + ad + slogan.
    for w, h in ((720, 1080), (1440, 2160)):
        c = background(w, h, glow=(0.5, 0.35))
        d = ImageDraw.Draw(c)
        ic = icon_img(int(w * 0.62)).convert('RGB')
        ic = rounded(ic, int(w * 0.12))
        c.paste(ic, ((w - ic.size[0]) // 2, int(h * 0.12)), ic)
        y = int(h * 0.12 + ic.size[1] + h * 0.05)
        text_center(d, ['Netice Sınav'], font('800ExtraBold', w * 0.11), WHITE, y, w, 0)
        text_center(d, ['Oku. Çöz. Neticeyi gör.'], font('600SemiBold', w * 0.05), MINT, y + w * 0.16, w, 0)
        save(c, os.path.join(ms, f'poster_{w}x{h}.png'))


def main(out):
    store_logos(out)
    for lang in ('tr', 'en'):
        feature_graphic(lang, out)
        for i, (name, t_tr, s_tr, t_en, s_en) in enumerate(PHONE, 1):
            t, s = (t_tr, s_tr) if lang == 'tr' else (t_en, s_en)
            scr = shot(lang, name)
            tag = ('YENİ' if lang == 'tr' else 'NEW') if 'guvenlik' in name else None
            n = f'{i:02d}'
            save(portrait(scr, t, s, 1080, 1920, tag=tag), os.path.join(out, 'google-play', lang, 'telefon', f'{n}.png'))
            save(portrait(scr, t, s, 1320, 2868, tag=tag), os.path.join(out, 'app-store', lang, 'iphone-6.9', f'{n}.png'))
            save(portrait(scr, t, s, 1284, 2778, tag=tag), os.path.join(out, 'app-store', lang, 'iphone-6.5', f'{n}.png'))
        for i, (name, t_tr, s_tr, t_en, s_en) in enumerate(DESKTOP, 1):
            t, s = (t_tr, s_tr) if lang == 'tr' else (t_en, s_en)
            scr = shot(lang, name)
            n = f'{i:02d}'
            save(landscape(scr, t, s, 2752, 2064, 'tablet'), os.path.join(out, 'app-store', lang, 'ipad-13', f'{n}.png'))
            save(landscape(scr, t, s, 2048, 1536, 'tablet'), os.path.join(out, 'google-play', lang, 'tablet-10', f'{n}.png'))
            save(landscape(scr, t, s, 2880, 1800, 'mac'), os.path.join(out, 'mac-app-store', lang, f'{n}.png'))
            save(landscape(scr, t, s, 1920, 1080, 'win'), os.path.join(out, 'microsoft-store', lang, f'{n}.png'))
    print('tamam:', out)


if __name__ == '__main__':
    main(sys.argv[1] if len(sys.argv) > 1 else os.path.join(SINAV, 'build', 'magaza'))
