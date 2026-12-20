#!/usr/bin/env python3
"""Netice Kolluk mağaza görselleri (Google Play, App Store, Mac App Store, Microsoft Store).

Netice Sınav'ın tool/magaza/magaza_gorselleri.py çizim araçlarını kullanır; ekranlar,
başlıklar, simge ve renkler Netice Kolluk'a göre değişir (lacivert zemin, zümrüt ışık,
altın vurgu; koyu zeminde yazılar beyaz/açık altın).

Önce ekran görüntüleri:
  flutter test tool/kolluk/onizleme_test.dart --dart-define=NETICE_APP=kolluk  → build/kolluk_uygulama/
Sonra:
  python3 tool/kolluk/magaza_gorselleri.py <çıktı klasörü>
APPLE=1 verilirse Apple görsellerinde başka platform adı geçmez.
"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
SINAV = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, os.path.join(SINAV, 'tool', 'magaza'))
import magaza_gorselleri as mg  # noqa: E402
from PIL import Image, ImageDraw  # noqa: E402

AD = 'Netice Kolluk'
SLOGAN = 'Sahada doğru karar, sınavda net başarı'
mg.SHOTS = os.path.join(SINAV, 'build', 'kolluk_uygulama')
mg.ICON = os.path.join(SINAV, 'assets', 'brand', 'kolluk_simge_1024.png')
mg.PINK = (201, 154, 52)      # altın ışık (pembe yerine)
mg.MINT = (248, 226, 160)     # açık altın alt satır
APPLE = os.environ.get('APPLE') == '1'

# (ekran, başlık, alt satır)
PHONE = [
    ('tel_02_ana_gunduz', 'Görevine göre\nhazır kolluk asistanı', 'Polis, jandarma, bekçi, sahil güvenlik ve diğerleri'),
    ('tel_08c_kutuphane_ara_gunduz', 'Sor, dayanağıyla\nhemen cevap al', '"Gözaltı süresi" yaz: kısa cevap ve kanun maddesi'),
    ('tel_08d_okuyucu_gunduz', 'Kanun ve yönetmelikler\ncebinde', '105 mevzuat konusu, 266 resmî metin'),
    ('tel_12_tutanak_gunduz', '56 tutanak taslağı', 'Adın, rütben ve birimin otomatik dolar'),
    ('tel_10_sure_gunduz', 'Süre hesaplayıcı', 'Gözaltı bitişi, şikâyet ve itiraz süresi'),
    ('tel_14_vaka_gunduz', 'Suç ve vaka rehberi', 'Adım adım ne yapılır, hangi madde uygulanır'),
    ('tel_05_sinav_gunduz', 'Kolluk sınavlarına\nhazırlan', "75.000'i aşkın soru, süreli denemeler"),
    ('tel_18_duyuru_gunduz', 'Resmî duyurular\ntek ekranda', 'Kurumların ilanları ve sınav şartları'),
]

DESKTOP = [
    ('pc_02_ana_gece', 'Geniş ekranda Netice Kolluk',
     'iPad ve Mac için Netice Kolluk' if APPLE else 'Windows ve Mac için Netice Kolluk'),
    ('pc_03_mevzuat_gece', 'Kolluk mevzuatı', 'Kanun, yönetmelik ve genelgeler; madde madde'),
    ('pc_12_tutanak_gece', '56 tutanak taslağı', 'Hazır metin, otomatik doldurma, çıktı'),
    ('pc_04_saha_gece', 'Saha araçları', 'Kontrol listeleri, senaryolar, süre hesaplayıcı'),
    ('pc_05_sinav_gece', 'Kolluk sınavları', 'Polis, jandarma, bekçi, askerî ve diğerleri'),
    ('pc_06_sartlar_gece', 'Sınav şartları ve duyurular', 'Resmî kaynaklardan, güncel'),
]


def shot(name):
    return Image.open(os.path.join(mg.SHOTS, name + '.png')).convert('RGB')


def window(screen, width, style):
    """Mac ya da Windows penceresi; başlıkta Netice Kolluk."""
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
        f = mg.font('600SemiBold', bar * 0.42)
        d.text(((width - d.textlength(AD, font=f)) / 2, bar * 0.26), AD, font=f, fill=(90, 98, 115))
    else:
        f = mg.font('500Medium', bar * 0.4)
        d.text((int(bar * 0.6), bar * 0.27), AD, font=f, fill=(60, 66, 80))
        for i, ch in enumerate(['—', '☐', '✕']):
            x = width - int(bar * (1.2 + (2 - i) * 1.4))
            d.text((x, bar * 0.2), ch, font=mg.font('500Medium', bar * 0.42), fill=(60, 66, 80))
    win.alpha_composite(screen.resize((width, sh), Image.LANCZOS).convert('RGBA'), (0, bar))
    m = Image.new('L', win.size, 0)
    ImageDraw.Draw(m).rounded_rectangle([0, 0, win.size[0] - 1, win.size[1] - 1], radius=int(width * 0.012), fill=255)
    win.putalpha(m)
    return win


mg.window = window


def feature_graphic(out):
    """Google Play öne çıkan görsel 1024x500."""
    W, H = 1024, 500
    c = mg.background(W, H, glow=(0.78, 0.4))
    d = ImageDraw.Draw(c)
    ic = mg.rounded(mg.icon_img(150).convert('RGB'), 34)
    c.paste(ic, (60, 70), ic)
    d.text((230, 82), AD, font=mg.font('800ExtraBold', 52), fill=mg.WHITE)
    d.text((232, 150), SLOGAN, font=mg.font('600SemiBold', 24), fill=mg.MINT)
    lines = ['Kolluk mevzuatı · Hızlı cevap', '56 tutanak · Süre hesaplayıcı', "Kolluk sınavları · 75.000+ soru"]
    y = 268
    for ln in lines:
        d.ellipse([64, y + 11, 76, y + 23], fill=mg.EMERALD)
        d.text((90, y), ln, font=mg.font('700Bold', 25), fill=mg.WHITE)
        y += 50
    tel = mg.phone(shot('tel_02_ana_gunduz'), 230)
    tel = tel.crop((0, 0, tel.size[0], min(tel.size[1], 460)))
    mg.place(c, tel, 740, 40, 30, 12)
    mg.save(c, os.path.join(out, 'google-play', 'tr', 'one_cikan_gorsel_1024x500.png'))


def store_logos(out):
    mg.save(mg.icon_img(512), os.path.join(out, 'google-play', 'simge_512.png'))
    mg.save(mg.icon_img(1024), os.path.join(out, 'app-store', 'simge_1024.png'))
    ms = os.path.join(out, 'microsoft-store', 'logolar')
    for s in (300, 1080, 2160):
        mg.save(mg.icon_img(s), os.path.join(ms, f'kare_{s}x{s}.png'))
    for w, h in ((720, 1080), (1440, 2160)):
        c = mg.background(w, h, glow=(0.5, 0.35))
        d = ImageDraw.Draw(c)
        ic = mg.rounded(mg.icon_img(int(w * 0.62)).convert('RGB'), int(w * 0.12))
        c.paste(ic, ((w - ic.size[0]) // 2, int(h * 0.12)), ic)
        y = int(h * 0.12 + ic.size[1] + h * 0.05)
        mg.text_center(d, [AD], mg.font('800ExtraBold', w * 0.11), mg.WHITE, y, w, 0)
        f, lines, _ = mg.fit_lines(d, SLOGAN, '600SemiBold', w * 0.05, w * 0.9)
        mg.text_center(d, lines, f, mg.MINT, y + w * 0.16, w, 0)
        mg.save(c, os.path.join(ms, f'poster_{w}x{h}.png'))


def main(out):
    store_logos(out)
    feature_graphic(out)
    for i, (name, t, s) in enumerate(PHONE, 1):
        scr = shot(name)
        n = f'{i:02d}'
        mg.save(mg.portrait(scr, t, s, 1080, 1920), os.path.join(out, 'google-play', 'tr', 'telefon', f'{n}.png'))
        mg.save(mg.portrait(scr, t, s, 1320, 2868), os.path.join(out, 'app-store', 'tr', 'iphone-6.9', f'{n}.png'))
        mg.save(mg.portrait(scr, t, s, 1284, 2778), os.path.join(out, 'app-store', 'tr', 'iphone-6.5', f'{n}.png'))
    for i, (name, t, s) in enumerate(DESKTOP, 1):
        scr = shot(name)
        n = f'{i:02d}'
        mg.save(mg.landscape(scr, t, s, 2752, 2064, 'tablet'), os.path.join(out, 'app-store', 'tr', 'ipad-13', f'{n}.png'))
        mg.save(mg.landscape(scr, t, s, 2048, 1536, 'tablet'), os.path.join(out, 'google-play', 'tr', 'tablet-10', f'{n}.png'))
        mg.save(mg.landscape(scr, t, s, 2880, 1800, 'mac'), os.path.join(out, 'mac-app-store', 'tr', f'{n}.png'))
        mg.save(mg.landscape(scr, t, s, 1920, 1080, 'win'), os.path.join(out, 'microsoft-store', 'tr', f'{n}.png'))
    print('tamam:', out)


if __name__ == '__main__':
    main(sys.argv[1] if len(sys.argv) > 1 else os.path.join(SINAV, 'build', 'kolluk_magaza'))
