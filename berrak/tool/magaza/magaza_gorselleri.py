#!/usr/bin/env python3
"""Netice Berrak mağaza görselleri (Google Play, App Store, Microsoft Store).

Çizim araçları sinav/tool/magaza/magaza_gorselleri.py'den gelir. Önce ekranlar:
  flutter test tool/onizleme_test.dart --dart-define=CIKTI=/tmp/mg
  flutter test tool/magaza/tablet_test.dart --dart-define=CIKTI=/tmp/mg
Sonra: python3 tool/magaza/magaza_gorselleri.py /tmp/mg <çıktı klasörü>
"""
import os
import sys

BERRAK = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
sys.path.insert(0, os.path.join(os.path.dirname(BERRAK), 'sinav', 'tool', 'magaza'))
import magaza_gorselleri as mg  # noqa: E402
from PIL import Image, ImageDraw  # noqa: E402

SHOTS, OUT = sys.argv[1], sys.argv[2]
AD, SLOGAN = 'Netice Berrak', 'Temizler, size sormadan silmez'
mg.ICON = os.path.join(BERRAK, 'assets', 'brand', 'simge.png')
mg.FONT = os.path.join(BERRAK, 'assets', 'fonts', 'PlusJakartaSans_{}.ttf')
mg.NAVY1, mg.NAVY2 = (6, 44, 36), (8, 24, 38)
mg.PINK, mg.MINT = (232, 193, 102), (248, 226, 160)

T = 'tel_gunduz_412'
PHONE = [
    (T + '_2sonuc', 'Telefonunuzu ne\ndolduruyor, görün', 'Tarama hiçbir şeyi silmez'),
    (T + '_9deste', 'Kaydırarak\nayıklayın', 'Sağa kalsın, sola silinsin'),
    (T + '_3benzer', 'Benzer fotoğraflar\nyan yana', 'En net olanı önerir, kararı siz verirsiniz'),
    (T + '_4video', 'En çok yer kaplayan\nvideolar üstte', 'Süresi ve boyutu üzerinde yazar'),
    (T + 'h_kucult', 'Videoyu silmeden\nküçültün', 'Önce izleyin, beğenirseniz eskisini silin'),
    (T + 'a_uygulama', 'Açmadığınız\nuygulamaları bulun', 'Son açılış günü ve boyutuyla'),
    (T + '_5belge', 'Unutulan büyük\nbelgeler', 'Kalıcı silmeden önce bir kez daha sorar'),
    (T + 'b_durum', 'Telefonunuzun\ndurumu', 'Ölçülen değerler, korkutan uyarı yok'),
]
IPHONE = [p for p in PHONE if not p[0].endswith(('a_uygulama', 'b_durum'))]
TABLET = [
    ('tab_sonuc', 'Cihazınızı ne dolduruyor, görün', 'Tarama hiçbir şeyi silmez'),
    ('tab_benzer', 'Benzer fotoğraflar yan yana', 'En net olanı önerir, kararı siz verirsiniz'),
    ('tab_video', 'En çok yer kaplayan videolar üstte', 'Süresi ve boyutu üzerinde yazar'),
    ('tab_ayni', 'Aynı fotoğrafın fazla kopyaları', 'İlk çekilen kalsın diye önerilir'),
]
PC = [
    ('pc_ana_gunduz', 'Bilgisayarınızda yer açın', 'Tarama hiçbir şeyi silmez, yalnız gösterir'),
    ('pc_onbellek_gunduz', 'Önbellek temizliği', 'Şifreleriniz, geçmişiniz ve oturumlarınız kalır'),
    ('pc_cerez_gunduz_secili', 'İzleyici çerezleri ayıklayın', 'Oturum açtığınız sitelere dokunmadan'),
    ('pc_dosyalar_gunduz_ayni', 'Aynı dosyaların fazla kopyaları', 'Her dosyadan en az bir kopya her zaman kalır'),
    ('pc_harita_gunduz', 'Disk haritası', 'Yeri hangi klasör dolduruyor, tek bakışta'),
    ('pc_durum_gunduz', 'Bilgisayarınızın durumu', 'Bellek, disk ve pil bir arada'),
    ('pc_rapor_gunduz', 'Her işlem kayıtlı', 'Kurumlar için PDF rapor'),
]


def shot(n):
    return Image.open(os.path.join(SHOTS, n + '.png')).convert('RGB')


def window(screen, width, style):
    bar = int(width * .03)
    sh = int(screen.size[1] * width / screen.size[0])
    win = Image.new('RGBA', (width, sh + bar), (236, 238, 243, 255))
    d = ImageDraw.Draw(win)
    d.text((int(bar * .6), bar * .25), AD, font=mg.font('500Medium', bar * .42), fill=(60, 66, 80))
    r, ink = bar * .16, (60, 66, 80)
    w = max(2, bar // 22)
    for i in range(3):
        x, y = width - bar * (4 - i * 1.4), bar / 2
        if i == 0:
            d.line([x - r, y, x + r, y], fill=ink, width=w)
        elif i == 1:
            d.rectangle([x - r, y - r, x + r, y + r], outline=ink, width=w)
        else:
            d.line([x - r, y - r, x + r, y + r], fill=ink, width=w)
            d.line([x - r, y + r, x + r, y - r], fill=ink, width=w)
    win.alpha_composite(screen.resize((width, sh), Image.LANCZOS).convert('RGBA'), (0, bar))
    return mg.rounded(win.convert('RGB'), int(width * .012))


mg.window = window


def main():
    o = lambda *a: os.path.join(OUT, *a)
    mg.save(mg.icon_img(512), o('google-play', 'simge_512.png'))
    for s in (300, 1080, 2160):
        mg.save(mg.icon_img(s), o('microsoft-store', 'logolar', f'kare_{s}x{s}.png'))
    for w, h in ((720, 1080), (1440, 2160)):
        c = mg.background(w, h, glow=(.5, .35))
        d = ImageDraw.Draw(c)
        ic = mg.rounded(mg.icon_img(int(w * .62)).convert('RGB'), int(w * .12))
        c.paste(ic, ((w - ic.size[0]) // 2, int(h * .12)), ic)
        y = int(h * .17 + ic.size[1])
        mg.text_center(d, [AD], mg.font('800ExtraBold', w * .11), mg.WHITE, y, w, 0)
        mg.text_center(d, [SLOGAN], mg.font('600SemiBold', w * .05), mg.MINT, y + w * .16, w, 0)
        mg.save(c, o('microsoft-store', 'logolar', f'poster_{w}x{h}.png'))

    c = mg.background(1024, 500, glow=(.78, .4))
    d = ImageDraw.Draw(c)
    ic = mg.rounded(mg.icon_img(150).convert('RGB'), 34)
    c.paste(ic, (60, 70), ic)
    d.text((230, 82), AD, font=mg.font('800ExtraBold', 52), fill=mg.WHITE)
    d.text((232, 150), SLOGAN, font=mg.font('600SemiBold', 25), fill=mg.MINT)
    for i, ln in enumerate(['Benzer, aynı ve bulanık fotoğraflar', 'Büyük videolar ve belgeler', 'Kararı her zaman siz verirsiniz']):
        d.ellipse([64, 279 + i * 50, 76, 291 + i * 50], fill=mg.EMERALD)
        d.text((90, 268 + i * 50), ln, font=mg.font('700Bold', 25), fill=mg.WHITE)
    tel = mg.phone(shot(T + '_2sonuc'), 230)
    mg.place(c, tel.crop((0, 0, tel.size[0], min(tel.size[1], 460))), 740, 40, 30, 12)
    mg.save(c, o('google-play', 'one_cikan_gorsel_1024x500.png'))

    for i, (n, t, s) in enumerate(PHONE, 1):
        mg.save(mg.portrait(shot(n), t, s, 1080, 1920), o('google-play', 'telefon', f'{i:02d}.png'))
    for i, (n, t, s) in enumerate(IPHONE, 1):
        mg.save(mg.portrait(shot(n), t, s, 1320, 2868), o('app-store', 'tr', 'iphone-6.9', f'{i:02d}.png'))
        mg.save(mg.portrait(shot(n), t, s, 1284, 2778), o('app-store', 'tr', 'iphone-6.5', f'{i:02d}.png'))
    for i, (n, t, s) in enumerate(TABLET, 1):
        im = mg.portrait(shot(n), t, s, 2064, 2752, kind='tablet')
        mg.save(im, o('app-store', 'tr', 'ipad-13', f'{i:02d}.png'))
        mg.save(mg.portrait(shot(n), t, s, 1440, 2560, kind='tablet'), o('google-play', 'tablet', f'{i:02d}.png'))
    for i, (n, t, s) in enumerate(PC, 1):
        mg.save(mg.landscape(shot(n), t, s, 1920, 1080, 'win'), o('microsoft-store', f'{i:02d}.png'))
    print('tamam:', OUT)


main()
