"""Netice uygulama simgesi üretici (Konsept A "Optik N", premium sürüm).

Kullanım: python3 tool/icon/make_icons.py  (repo kökünden)
Tüm platformların (Android, iOS, macOS, Windows) ve web sitesinin simge
dosyalarını yeniden üretir.

2026-12-04: Asıl logo artık tool/icon/kaynak_logo.png (zümrüt onaylı 4×4
premium ikon, 1254×1254). Simgeler bu görüntüden kırpılarak üretilir; aşağıdaki
çizim kodu yalnız Android "tek renk" (temalı) simgesi için kullanılır.
"""
import json
import math
import os
from PIL import Image, ImageDraw, ImageFilter

S = 1024 * 4  # süper örnekleme
INK_TOP = (30, 46, 96)
INK_BOTTOM = (8, 15, 38)
EM_LIGHT = (52, 211, 153)
EM_DARK = (5, 150, 105)
GRID = [[1, 0, 0, 2], [1, 1, 0, 1], [1, 0, 1, 1], [1, 0, 0, 1]]


def lerp(a, b, t):
    return tuple(int(a[i] + (b[i] - a[i]) * t) for i in range(len(a)))


def background(size):
    """Sol üstten sağ alta derin lacivert gradyan + üstte yumuşak ışık."""
    # Hızlı gradyan: önce küçük üret, sonra büyüt.
    small = Image.new("RGB", (256, 256))
    sp = small.load()
    for y in range(256):
        for x in range(256):
            t = (x * 0.35 + y * 0.65) / 255
            c = lerp(INK_TOP, INK_BOTTOM, min(1, t))
            # sol üstte hafif ışık
            d = math.hypot(x - 60, y - 40) / 256
            glow = max(0.0, 0.18 - d * 0.22)
            c = tuple(min(255, int(v + 255 * glow * 0.35)) for v in c)
            sp[x, y] = c
    return small.resize((size, size), Image.BICUBIC)


def mark(size, box, with_empty=True, shadow=True):
    """Şeffaf zemine 4×4 optik daire işaretini çizer. box = (x0, y0, w)."""
    layer = Image.new("RGBA", (size, size), (0, 0, 0, 0))
    x0, y0, w = box
    cell = w / 4
    r = cell * 0.36
    # Gölge katmanı
    if shadow:
        sh = Image.new("RGBA", (size, size), (0, 0, 0, 0))
        sd = ImageDraw.Draw(sh)
        for yy in range(4):
            for xx in range(4):
                if GRID[yy][xx] == 1:
                    cx, cy = x0 + cell * (xx + 0.5), y0 + cell * (yy + 0.5) + r * 0.18
                    sd.ellipse([cx - r, cy - r, cx + r, cy + r], fill=(0, 0, 0, 120))
        sh = sh.filter(ImageFilter.GaussianBlur(r * 0.35))
        layer.alpha_composite(sh)
    d = ImageDraw.Draw(layer)
    for yy in range(4):
        for xx in range(4):
            cx, cy = x0 + cell * (xx + 0.5), y0 + cell * (yy + 0.5)
            kind = GRID[yy][xx]
            if kind == 0 and with_empty:
                d.ellipse([cx - r * 0.92, cy - r * 0.92, cx + r * 0.92, cy + r * 0.92],
                          outline=(255, 255, 255, 52), width=max(2, int(cell * 0.055)))
            elif kind == 1:
                # Fildişi dolu daire, üstten alta hafif gradyan
                dot = Image.new("RGBA", (int(r * 2) + 2, int(r * 2) + 2), (0, 0, 0, 0))
                dd = ImageDraw.Draw(dot)
                n = int(r * 2)
                for i in range(n):
                    c = lerp((255, 255, 255), (226, 222, 210), i / n)
                    dd.line([(0, i), (n, i)], fill=c + (255,))
                m = Image.new("L", dot.size, 0)
                ImageDraw.Draw(m).ellipse([0, 0, n, n], fill=255)
                dot.putalpha(m)
                layer.alpha_composite(dot, (int(cx - r), int(cy - r)))
            elif kind == 2:
                # Zümrüt onay dairesi + parıltı
                glow = Image.new("RGBA", (size, size), (0, 0, 0, 0))
                ImageDraw.Draw(glow).ellipse([cx - r * 1.5, cy - r * 1.5, cx + r * 1.5, cy + r * 1.5],
                                             fill=EM_LIGHT + (110,))
                glow = glow.filter(ImageFilter.GaussianBlur(r * 0.6))
                layer.alpha_composite(glow)
                n = int(r * 2)
                dot = Image.new("RGBA", (n + 2, n + 2), (0, 0, 0, 0))
                dd = ImageDraw.Draw(dot)
                for i in range(n):
                    dd.line([(0, i), (n, i)], fill=lerp(EM_LIGHT, EM_DARK, i / n) + (255,))
                m = Image.new("L", dot.size, 0)
                ImageDraw.Draw(m).ellipse([0, 0, n, n], fill=255)
                dot.putalpha(m)
                layer.alpha_composite(dot, (int(cx - r), int(cy - r)))
                d = ImageDraw.Draw(layer)
                pts = [(cx - r * 0.42, cy + r * 0.02), (cx - r * 0.1, cy + r * 0.34), (cx + r * 0.46, cy - r * 0.3)]
                wdt = max(3, int(r * 0.22))
                d.line(pts, fill=(255, 255, 255, 255), width=wdt, joint="curve")
                for p in (pts[0], pts[2]):
                    d.ellipse([p[0] - wdt / 2, p[1] - wdt / 2, p[0] + wdt / 2, p[1] + wdt / 2], fill=(255, 255, 255, 255))
    return layer


SRC = os.path.join(os.path.dirname(os.path.abspath(__file__)), "kaynak_logo.png")
_SRC_MARK = (333, 328, 920, 921)  # kaynak görüntüde 4×4 işaretin kutusu


def source_square(mark_ratio):
    """Kaynak logodan, işaret kenarın [mark_ratio] kadarını kaplayacak kare.

    Gerekirse kenarlar kaynağın koyu lacivert kenar rengiyle uzatılır.
    """
    src = Image.open(SRC).convert("RGB")
    mw = _SRC_MARK[2] - _SRC_MARK[0]
    cx = (_SRC_MARK[0] + _SRC_MARK[2]) / 2
    cy = (_SRC_MARK[1] + _SRC_MARK[3]) / 2
    side = int(round(mw / mark_ratio))
    pad = max(0, int(math.ceil(side / 2 - min(cx, cy, src.width - cx, src.height - cy))) + 2)
    if pad:
        # Kenar pikselleri dışa doğru uzatılır, sonra yumuşatılır (dikiş görünmez).
        import numpy as np
        arr = np.pad(np.asarray(src), ((pad, pad), (pad, pad), (0, 0)), mode="edge")
        big = Image.fromarray(arr)
        soft = big.filter(ImageFilter.GaussianBlur(pad * 0.8))
        m = Image.new("L", big.size, 255)
        ImageDraw.Draw(m).rectangle([pad * 2, pad * 2, big.width - pad * 2, big.height - pad * 2], fill=0)
        big = Image.composite(soft, big, m.filter(ImageFilter.GaussianBlur(pad * 0.6)))
        src, cx, cy = big, cx + pad, cy + pad
    box = (int(cx - side / 2), int(cy - side / 2), int(cx - side / 2) + side, int(cy - side / 2) + side)
    return src.crop(box)


def full_icon(px, rounded=False, scale=0.52):
    """Kaynak logodan tam simge (isteğe bağlı yuvarlak köşeli, saydam köşe)."""
    big = source_square(scale).resize((S // 4 * 2,) * 2, Image.LANCZOS).convert("RGBA")
    n = big.width
    edge = Image.new("RGBA", (n, n), (0, 0, 0, 0))
    ImageDraw.Draw(edge).rounded_rectangle([n * 0.004, n * 0.004, n * 0.996, n * 0.996], radius=n * 0.22 if rounded else 0,
                                           outline=(255, 255, 255, 22), width=max(1, int(n * 0.006)))
    big.alpha_composite(edge)
    if rounded:
        m = Image.new("L", (n, n), 0)
        ImageDraw.Draw(m).rounded_rectangle([0, 0, n, n], radius=n * 0.225, fill=255)
        big.putalpha(m)
    return big.resize((px, px), Image.LANCZOS)


def drawn_icon(px, rounded=False, scale=0.56):
    bg = background(S).convert("RGBA")
    w = S * scale
    bg.alpha_composite(mark(S, ((S - w) / 2, (S - w) / 2, w)))
    # İnce iç kenar ışığı
    edge = Image.new("RGBA", (S, S), (0, 0, 0, 0))
    ImageDraw.Draw(edge).rounded_rectangle([S * 0.004, S * 0.004, S * 0.996, S * 0.996], radius=S * 0.22 if rounded else 0,
                                           outline=(255, 255, 255, 26), width=int(S * 0.006))
    bg.alpha_composite(edge)
    if rounded:
        m = Image.new("L", (S, S), 0)
        ImageDraw.Draw(m).rounded_rectangle([0, 0, S, S], radius=S * 0.225, fill=255)
        bg.putalpha(m)
    return bg.resize((px, px), Image.LANCZOS)


def site_logos(web):
    """Site üst/alt bilgi logosu: yeni simge + "Netice" yazısı (açık ve koyu zemin).

    Yazı kısmı mevcut logo dosyasından korunur (x >= 168); yalnız soldaki işaret
    yeni simgeyle değişir. İlk çalıştırmada eski dosyadan yazı alınır ve
    tool/icon/site_yazi_*.png olarak saklanır.
    """
    here = os.path.dirname(os.path.abspath(__file__))
    for name in ("logo", "logo_beyaz"):
        word_path = f"{here}/site_yazi_{name}.png"
        if not os.path.exists(word_path):
            old = Image.open(f"{web}/img/{name}.png").convert("RGBA")
            old.crop((168, 0, old.width, old.height)).save(word_path)
        word = Image.open(word_path).convert("RGBA")
        h = word.height
        tile = full_icon(h * 4, rounded=True, scale=0.64).resize((h, h), Image.LANCZOS)
        if name == "logo_beyaz":  # koyu zeminde simgenin kenarı seçilsin
            ring = Image.new("RGBA", (h * 4, h * 4), (0, 0, 0, 0))
            ImageDraw.Draw(ring).rounded_rectangle([2, 2, h * 4 - 3, h * 4 - 3], radius=h * 4 * 0.225,
                                                   outline=(255, 255, 255, 70), width=5)
            tile.alpha_composite(ring.resize((h, h), Image.LANCZOS))
        gap = int(h * 0.30)
        out = Image.new("RGBA", (h + gap + word.width, h), (0, 0, 0, 0))
        out.alpha_composite(tile, (0, 0))
        out.alpha_composite(word, (h + gap, 0))
        save(out, f"{web}/img/{name}.png")


def save(img, path):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    img.save(path)


def main():
    root = os.getcwd()
    master = full_icon(1024)
    save(master, f"{root}/assets/icon/netice_icon_1024.png")
    save(full_icon(1024, rounded=True), f"{root}/assets/icon/netice_icon_rounded_1024.png")

    # Android: eski tip + uyarlanabilir (adaptive) simge.
    dens = {"mdpi": 1, "hdpi": 1.5, "xhdpi": 2, "xxhdpi": 3, "xxxhdpi": 4}
    res = f"{root}/android/app/src/main/res"
    # Uyarlanabilir simgede logonun tamamı arka plan katmanındadır (108dp
    # tuvalde işaret ~45dp, güvenli alan 66dp içinde); ön katman saydamdır.
    # Tek renk (temalı simge) için çizilmiş işaret kullanılır.
    bg_big = source_square(0.42).convert("RGBA")
    fg_big = Image.new("RGBA", (432, 432), (0, 0, 0, 0))
    mono_big = Image.new("RGBA", (S, S), (0, 0, 0, 0))
    w = S * 0.40
    mono_big.alpha_composite(mark(S, ((S - w) / 2, (S - w) / 2, w), shadow=False))
    for name, f in dens.items():
        save(full_icon(int(48 * f), rounded=True), f"{res}/mipmap-{name}/ic_launcher.png")
        save(bg_big.resize((int(108 * f),) * 2, Image.LANCZOS), f"{res}/mipmap-{name}/ic_launcher_background.png")
        save(fg_big.resize((int(108 * f),) * 2, Image.LANCZOS), f"{res}/mipmap-{name}/ic_launcher_foreground.png")
        save(mono_big.resize((int(108 * f),) * 2, Image.LANCZOS), f"{res}/mipmap-{name}/ic_launcher_monochrome.png")
    os.makedirs(f"{res}/mipmap-anydpi-v26", exist_ok=True)
    with open(f"{res}/mipmap-anydpi-v26/ic_launcher.xml", "w") as fh:
        fh.write('<?xml version="1.0" encoding="utf-8"?>\n'
                 '<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">\n'
                 '    <background android:drawable="@mipmap/ic_launcher_background"/>\n'
                 '    <foreground android:drawable="@mipmap/ic_launcher_foreground"/>\n'
                 '    <monochrome android:drawable="@mipmap/ic_launcher_monochrome"/>\n'
                 '</adaptive-icon>\n')

    # iOS (köşeleri sistem yuvarlar; saydamlık olmamalı).
    ios = f"{root}/ios/Runner/Assets.xcassets/AppIcon.appiconset"
    with open(f"{ios}/Contents.json") as fh:
        contents = json.load(fh)
    for im in contents["images"]:
        fn = im.get("filename")
        if not fn:
            continue
        base = float(im["size"].split("x")[0])
        sc = int(im["scale"].replace("x", ""))
        save(master.convert("RGB").resize((int(round(base * sc)),) * 2, Image.LANCZOS), f"{ios}/{fn}")

    # macOS (kendi yuvarlak köşeli biçimi, kenar boşluklu).
    mac = f"{root}/macos/Runner/Assets.xcassets/AppIcon.appiconset"
    rounded = full_icon(1024, rounded=True)
    canvas = Image.new("RGBA", (1024, 1024), (0, 0, 0, 0))
    canvas.alpha_composite(rounded.resize((824, 824), Image.LANCZOS), (100, 100))
    for s in [16, 32, 64, 128, 256, 512, 1024]:
        save(canvas.resize((s, s), Image.LANCZOS), f"{mac}/app_icon_{s}.png")

    # Windows .ico
    win = full_icon(256, rounded=True)
    win.save(f"{root}/windows/runner/resources/app_icon.ico", sizes=[(16, 16), (24, 24), (32, 32), (48, 48), (64, 64), (128, 128), (256, 256)])

    # Yerel açılış ekranı (Flutter başlamadan önce lacivert zeminde görünen logo).
    def launch(px):
        c = Image.new("RGBA", (px, px), (0, 0, 0, 0))
        t = full_icon(int(px * 0.84), rounded=True)
        c.alpha_composite(t, ((px - t.width) // 2, (px - t.height) // 2))
        return c
    save(launch(288), f"{res}/drawable-xxhdpi/splash_logo.png")
    li = f"{root}/ios/Runner/Assets.xcassets/LaunchImage.imageset"
    for sfx, px in (("", 96), ("@2x", 192), ("@3x", 288)):
        save(launch(px), f"{li}/LaunchImage{sfx}.png")

    # Belge altbilgisi logosu (raporlar, sosyal medya afişleri).
    save(full_icon(160, rounded=True), f"{root}/assets/brand/netice_logo_160.png")

    # Web sitesi: favicon, Apple dokunmatik simge, site simgesi.
    web = f"{root}/web-sitesi"
    if os.path.isdir(web):
        for px in (48, 96, 192):
            save(full_icon(px, rounded=True), f"{web}/favicon-{px}.png")
        save(master.convert("RGB").resize((180, 180), Image.LANCZOS), f"{web}/apple-touch-icon.png")
        full_icon(256, rounded=True).save(f"{web}/favicon.ico", sizes=[(16, 16), (32, 32), (48, 48)])
        save(full_icon(256, rounded=True), f"{web}/img/simge.png")
        save(full_icon(64, rounded=True), f"{web}/img/favicon.png")
        site_logos(web)

    # Uygulama içi önizleme
    preview = Image.new("RGB", (1400, 520), (246, 243, 236))
    preview.paste(rounded.resize((420, 420), Image.LANCZOS), (50, 50), rounded.resize((420, 420), Image.LANCZOS))
    for i, s in enumerate([180, 96, 48]):
        im = rounded.resize((s, s), Image.LANCZOS)
        preview.paste(im, (560 + sum([180, 96, 48][:i]) + 60 * i, 260 - s // 2), im)
    save(preview, f"{root}/build/icon_preview.png")


if __name__ == "__main__":
    main()
