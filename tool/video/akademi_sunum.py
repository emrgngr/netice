#!/usr/bin/env python3
"""Netice Akademi sunumu (PDF): videonun her sahnesi bir sayfa (üstte slayt, altta
anlatım metni), sonunda "Rapor albümü": tüm raporların tam, vektörel PDF çıktıları.

Kullanım: python3 tool/video/akademi_sunum.py <dil>
Girdi akademi.py ile aynı (ses gerekmez). Çıktı: build/akademi/<dil>/Netice_Akademi_Sunum_<dil>.pdf
"""
import io
import os
import sys

from PIL import Image, ImageDraw

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import akademi as A  # noqa: E402
from compose import wrap, draw_mark  # noqa: E402

E = A.E
F = A.F
W, H = A.W, A.H
NOTE_H = 300
INK = (15, 27, 61)


def note_band(img, sc, page_no, chapter):
    """Slaydın altına beyaz anlatım alanı."""
    page = Image.new('RGB', (W, H + NOTE_H), (255, 255, 255))
    page.paste(img, (0, 0))
    d = ImageDraw.Draw(page)
    d.rectangle([0, H, W, H + 6], fill=A.EMERALD)
    lab = A.DATA['sunum']['anlatim']
    d.text((90, H + 46), lab.upper(), font=F(24, True), fill=A.EMERALD_D)
    fnt = F(30)
    lines = wrap(d, sc['metin'], fnt, W - 180, A.LANG)
    size = 30
    while len(lines) > 5 and size > 22:
        size -= 2
        fnt = F(size)
        lines = wrap(d, sc['metin'], fnt, W - 180, A.LANG)
    for i, ln in enumerate(lines):
        d.text((90, H + 90 + i * int(size * 1.45)), ln, font=fnt, fill=INK)
    foot = f'{A.DATA["ad"]}' + (f' · {chapter}' if chapter else '') + f' · {page_no}'
    d.text((W - 90, H + NOTE_H - 34), foot, font=F(20), fill=(120, 128, 150), anchor='rm')
    return page


def toc_page(entries, title):
    """Rapor albümü kapağı ve içindekiler."""
    page = Image.new('RGB', (W, H + NOTE_H), A.NAVY)
    bg = E.BG.convert('RGB').resize((W, H + NOTE_H))
    page.paste(bg)
    d = ImageDraw.Draw(page)
    mk, _ = draw_mark(80)
    page.paste(mk, (90, 80), mk)
    d.text((200, 120), A.DATA['album_baslik'], font=F(72, True), fill=(255, 255, 255), anchor='lm')
    d.text((200, 190), A.DATA['album_alt'], font=F(32), fill=A.SOFT, anchor='lm')
    d.text((90, 280), A.DATA['sunum']['icindekiler'], font=F(30, True), fill=A.EMERALD, anchor='lm')
    cols = 2
    per = (len(entries) + 1) // cols
    for i, (name, pg) in enumerate(entries):
        c, r = divmod(i, per)
        x = 90 + c * 900
        y = 340 + r * 64
        d.ellipse([x, y - 20, x + 40, y + 20], fill=A.EMERALD_D)
        d.text((x + 20, y), str(i + 1), font=F(22, True), fill=(255, 255, 255), anchor='mm')
        d.text((x + 60, y), name, font=F(32, True), fill=(255, 255, 255), anchor='lm')
        d.text((x + 820, y), f"{A.DATA['sunum']['sayfa']} {pg}", font=F(26), fill=A.SOFT, anchor='rm')
    return page


def main():
    from pypdf import PdfReader, PdfWriter
    scenes, total = A.prepare()
    A.TIMELINE_CH = [s['_start'] for s in scenes if s['tur'] == 'bolum']
    E.BG = E.make_background()
    slides = []
    chapters = []  # (sayfa dizini, başlık)
    for i, sc in enumerate(scenes):
        A.load_scene_assets(sc)
        img = A.render_frame(sc, 0, total, still=True).convert('RGB')
        b = A.CHAPTERS.get(sc.get('bolum'))
        if sc['tur'] == 'bolum':
            chapters.append((len(slides), f"{b['no']}. {b['ad']}"))
        slides.append(note_band(img, sc, len(slides) + 1, f"{b['no']}. {b['ad']}" if b else ''))
        print('slayt', i + 1, sc['id'])
    n_slides = len(slides) + 1  # + albüm kapağı
    entries, pg = [], n_slides + 1
    for slug, name in A.DATA['album']:
        if not os.path.exists(A.pdf_path(slug)):
            continue
        entries.append((name, pg))
        pg += A.page_count(slug)
    slides.append(toc_page(entries, A.DATA['album_baslik']))
    buf = io.BytesIO()
    slides[0].save(buf, 'PDF', save_all=True, append_images=slides[1:], resolution=150, quality=88)
    w = PdfWriter()
    w.append(PdfReader(io.BytesIO(buf.getvalue())))
    for idx, name in chapters:
        w.add_outline_item(name, idx)
    album = w.add_outline_item(A.DATA['album_baslik'], n_slides - 1)
    for (slug, name), (_, p) in zip([a for a in A.DATA['album'] if os.path.exists(A.pdf_path(a[0]))], entries):
        w.append(PdfReader(A.pdf_path(slug)))
        w.add_outline_item(name, p - 1, parent=album)
    w.add_metadata({'/Title': f"{A.DATA['ad']} · {A.DATA['alt_baslik']}", '/Author': 'Netice'})
    os.makedirs(A.OUT, exist_ok=True)
    out = f'{A.OUT}/Netice_Akademi_Sunum_{A.LANG}.pdf'
    with open(out, 'wb') as f:
        w.write(f)
    print(out, f'{os.path.getsize(out) / 1e6:.1f} MB', pg - 1, 'sayfa')


if __name__ == '__main__':
    main()
