"""Sitenin "Ekranlar" sayfası (web-sitesi/ekranlar.html): ekran görüntüleri ve galeri bölümü.

Liste tek yerde: tool/site/ekranlar.json (ürün > grup > ekran; telefon ve bilgisayar adı).

  python3 tool/site/ekranlar.py html
      ekranlar.html'deki galeriyi listeden yeniden yazar (<!-- galeri --> işaretleri arası).

  python3 tool/site/ekranlar.py gorsel <site kökü> [dil ...]
      Uygulamaların kendi ekran araçlarının PNG'lerini sitenin JPG'lerine çevirir:
        Netice:       build/screenshots/tel_<dil>/ ve tum[_<dil>]/   (tool/masaustu_tum_sayfalar_test.dart)
        Netice Sınav: sinav/build/ekranlar[/<dil>]/                  (sinav/tool/ekranlar_test.dart)
        Netice Kolluk: sinav/build/ekranlar_kolluk[/<dil>]/          (sinav/tool/kolluk/site_ekranlar_test.dart, NETICE_APP=kolluk)
      Türkçe: <kök>/img/ekranlar/<ürün>_<cihaz>_<tema>_<ad>.jpg; diğer diller img/ekranlar/<dil>/.
      cevir.py o dilin klasörü varsa sayfada onu gösterir. Tema: gunduz / gece.
      URUNLER=kolluk (virgüllü) yalnız o ürünlerin görsellerini yazar.

  python3 tool/site/ekranlar.py adlar
      Ekran araçlarına verilecek ONLY listesini yazar (Netice sayfa adları).
"""
import html
import json
import os
import re
import sys

KOK = os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..'))
LISTE = os.path.join(KOK, 'tool', 'site', 'ekranlar.json')
SAYFA = os.path.join(KOK, 'web-sitesi', 'ekranlar.html')
BOYUT = {'tel': (540, 1169), 'pc': (1440, 900)}
TEMALAR = (('gunduz', 'light'), ('gece', 'dark'))


def liste():
    return json.load(open(LISTE, encoding='utf-8'))['urunler']


def kaynak(urun, cihaz, tema, ad, dil):
    """Ekran aracının ürettiği PNG'nin yolu."""
    gunduz, aydinlik = tema
    if urun == 'netice':
        klasor = f'tel_{dil}' if cihaz == 'tel' else ('tum' if dil == 'tr' else f'tum_{dil}')
        return os.path.join(KOK, 'build', 'screenshots', klasor, f'{aydinlik}_{ad}.png')
    alt = '' if dil == 'tr' else dil
    klasor = 'ekranlar_kolluk' if urun == 'kolluk' else 'ekranlar'
    return os.path.join(KOK, 'sinav', 'build', klasor, alt, f'{cihaz}_{ad}_{gunduz}.png')


def dosya_adi(urun, cihaz, tema, ad):
    return f'{urun}_{cihaz}_{tema}_{ad}.jpg'


def gorsel(cikti, diller):
    from PIL import Image
    eksik = 0
    for dil in diller:
        hedef = os.path.join(cikti, 'img', 'ekranlar', '' if dil == 'tr' else dil)
        os.makedirs(hedef, exist_ok=True)
        n = 0
        urunler = [x for x in os.environ.get('URUNLER', '').split(',') if x]
        for u in liste():
            if urunler and u['id'] not in urunler:
                continue
            for g in u['gruplar']:
                for e in g['ekranlar']:
                    for cihaz in ('tel', 'pc'):
                        if not e.get(cihaz):
                            continue
                        for tema in TEMALAR:
                            k = kaynak(u['id'], cihaz, tema, e[cihaz], dil)
                            if not os.path.exists(k):
                                print(f'::warning::{dil}: ekran yok: {os.path.relpath(k, KOK)}')
                                eksik += 1
                                continue
                            im = Image.open(k).convert('RGB')
                            w, h = BOYUT[cihaz]
                            # Genişliğe göre küçült; oran farkı (Netice Sınav/Kolluk bilgisayar 1366×820) üstten kırpılmadan alttan tamamlanır.
                            im = im.resize((w, round(im.height * w / im.width)), Image.LANCZOS)
                            if im.height != h:
                                tuval = Image.new('RGB', (w, h), im.getpixel((w // 2, im.height - 1)))
                                tuval.paste(im.crop((0, 0, w, min(h, im.height))), (0, 0))
                                im = tuval
                            im.save(os.path.join(hedef, dosya_adi(u['id'], cihaz, tema[0], e['ad'])),
                                    quality=78 if cihaz == 'pc' else 80, optimize=True, progressive=True)
                            n += 1
        print(f'{dil}: {n} ekran')
    return eksik


def adlar():
    out = []
    for u in liste():
        if u['id'] != 'netice':
            continue
        for g in u['gruplar']:
            for e in g['ekranlar']:
                for c in ('tel', 'pc'):
                    if e.get(c) and e[c] not in out:
                        out.append(e[c])
    print(','.join(out))


# ------------------------------------------------------------------ sayfa

def esc(s):
    return html.escape(s, quote=True)


def galeri():
    satir = []
    for u in liste():
        satir.append(f'  <div class="ek-urun" data-urun-panel="{u["id"]}"{"" if u["id"] == "netice" else " hidden"}>')
        for g in u['gruplar']:
            vitrin = g.get('vitrin')
            satir.append(f'  <section class="band{" dark ek-vitrin" if vitrin else ""}" id="{u["id"]}-{g["id"]}">')
            satir.append('    <div class="wrap">')
            satir.append('      <div class="head">')
            if vitrin:
                satir.append('        <span class="eyebrow">Öne çıkan</span>')
            satir.append(f'        <h2>{esc(g["baslik"])}</h2>')
            satir.append(f'        <p class="lead">{esc(g["aciklama"])}</p>')
            if vitrin:
                satir.append('        <p class="ek-not">Bilgiler resmî metne dayanır; kesin işlem için bağlantıdaki güncel metne bakın.</p>')
            satir.append('      </div>')
            satir.append('      <div class="ek-grid">')
            for e in g['ekranlar']:
                cihazlar = ' '.join(c for c in ('tel', 'pc') if e.get(c))
                ilk = 'tel' if e.get('tel') else 'pc'
                ad = dosya_adi(u['id'], ilk, 'gunduz', e['ad'])
                w, h = BOYUT[ilk]
                satir.append(f'        <figure class="ek" data-cihazlar="{cihazlar}">')
                satir.append(f'          <a class="ek-kare" href="img/ekranlar/{ad}" data-ekran><img src="img/ekranlar/{ad}" '
                             f'alt="{esc(u["ad"] + ": " + e["baslik"])}" width="{w}" height="{h}" loading="lazy"></a>')
                satir.append(f'          <figcaption><strong>{esc(e["baslik"])}</strong><span>{esc(e["aciklama"])}</span></figcaption>')
                satir.append('        </figure>')
            satir.append('      </div>')
            satir.append('    </div>')
            satir.append('  </section>')
        satir.append('  </div>')
    return '\n'.join(satir)


def gruplar_menu():
    satir = []
    for u in liste():
        satir.append(f'        <div class="chips ek-gruplar" data-urun-panel="{u["id"]}"{"" if u["id"] == "netice" else " hidden"}>')
        for g in u['gruplar']:
            satir.append(f'          <a class="chip{" vitrin" if g.get("vitrin") else ""}" href="#{u["id"]}-{g["id"]}">{esc(g["baslik"].split(":")[0])}</a>')
        satir.append('        </div>')
    return '\n'.join(satir)


def html_yaz():
    s = open(SAYFA, encoding='utf-8').read()
    s = re.sub(r'(<!-- galeri -->).*?([ \t]*<!-- /galeri -->)', lambda m: m.group(1) + '\n' + galeri() + '\n' + m.group(2), s, flags=re.S)
    s = re.sub(r'(<!-- gruplar -->).*?([ \t]*<!-- /gruplar -->)', lambda m: m.group(1) + '\n' + gruplar_menu() + '\n' + m.group(2), s, flags=re.S)
    open(SAYFA, 'w', encoding='utf-8').write(s)
    print('yazıldı:', os.path.relpath(SAYFA, KOK))


if __name__ == '__main__':
    mod = sys.argv[1] if len(sys.argv) > 1 else ''
    if mod == 'html':
        html_yaz()
    elif mod == 'gorsel':
        dl = sys.argv[3:] or ['tr']
        sys.exit(0 if gorsel(sys.argv[2], dl) == 0 or os.environ.get('EKSIK_OLUR') else 1)
    elif mod == 'adlar':
        adlar()
    else:
        print(__doc__)
        sys.exit(2)
