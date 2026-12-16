"""Sitedeki sınav listelerini uygulamanın sınav kataloğundan üretir.

python3 tool/site/sinav_listesi.py web-sitesi

Kaynak: sinav/lib/core/content.dart (Content.allExams, groups, intlGroups,
regionNames, regionFlags). Liste elle yazılmaz: uygulamaya yeni sınav eklenince
bu betik (web-sitesi.yml her yayında çalıştırır) sayfaları kendiliğinden günceller.

  - sinav.html: Netice Sınav'daki tüm sınavlar, "Yerli sınavlar (Türkiye)" ve
    "Yabancı ve uluslararası sınavlar" başlıklarıyla, grup grup.
  - netice-kolluk.html: Netice Kolluk'ta açılan sınavlar (AppFlavor.kollukGroup
    = 'Güvenlik'), yine yerli / yabancı-uluslararası ayrımıyla.

Sayfadaki yer: <!-- sinav-listesi:<ad> --> ... <!-- /sinav-listesi --> arası.
Türkçe metin yazılır; 15 dile cevir.py çevirir. Yabancı sınavların özgün adı
(ör. "Dövlət qulluğu imtahanı") translate="no" ile olduğu gibi kalır.
"""
import html
import os
import re
import sys

KOK = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
KAYNAK = os.path.join(KOK, 'sinav', 'lib', 'core', 'content.dart')
KOLLUK_GRUP = 'Güvenlik'

DIZE = r"'((?:[^'\\]|\\.)*)'"


def dize(s):
    return s.replace("\\'", "'").replace('\\\\', '\\')


def blok(kod, bas):
    i = kod.index(bas)
    j = kod.index('];', i)
    return kod[i:j]


def liste(kod, ad):
    return [dize(m) for m in re.findall(DIZE, blok(kod, f'static const {ad} ='))]


def sozluk(kod, ad):
    b = kod[kod.index(f'static const {ad} ='):kod.index('};', kod.index(f'static const {ad} ='))]
    return {dize(k): dize(v) for k, v in re.findall(DIZE + r'\s*:\s*' + DIZE, b)}


def sinavlar(kod):
    out = []
    for satir in blok(kod, 'static const allExams').splitlines():
        satir = satir.strip()
        if not satir.startswith('Exam('):
            continue
        alan = {k: dize(v) for k, v in re.findall(r'(\w+):\s*' + DIZE, satir)}
        konu = re.search(r'subjectIds:\s*(\[[^\]]*\]|\w+)', satir)
        alan['icerik'] = bool(konu) and konu.group(1) != '[]'
        alan.setdefault('region', 'tr')
        out.append(alan)
    return out


# Türkiye grupları: sitede biraz daha açıklayıcı başlık (cevir.py çevirir).
TR_BASLIK = {
    'Kamu': 'Kamu personeli (KPSS)',
    'Öğretmenlik': 'Öğretmenlik (MEB-AGS ve ÖABT)',
    'Dil': 'Yabancı dil (YDS, YÖKDİL, e-YDS)',
    'Lisansüstü': 'Lisansüstü (ALES, DGS)',
    'Üniversite': 'Üniversite (YKS)',
    'Lise': 'Liseye geçiş (LGS)',
    'Sürücü': 'Sürücü belgesi',
    'Sağlık': 'Tıpta ve diş hekimliğinde uzmanlık',
    'Güvenlik': 'Kolluk ve askerî sınavlar',
}

# Kolluk sayfası: kurum kurum gruplar (bilinmeyen yeni sınav "Diğer"e düşer).
KOLLUK_KURUM = [
    ('Emniyet', {'guv_polis_akademisi', 'guv_polis_okullari', 'guv_komiser_terfi', 'guv_ozel_harekat', 'guv_bekci'}),
    ('Jandarma, Sahil Güvenlik ve TSK', {'guv_jsga', 'guv_jandarma_astsubay', 'guv_msu', 'guv_amyo', 'guv_uzman_cavus', 'guv_tsk_terfi'}),
    ('Diğer güvenlik kadroları', None),
]
KOLLUK_YURTDISI = {'guv_misyon'}  # yurt dışı / uluslararası görev sınavları

KISA = 8      # bilgisayarda ilk gösterilen sınav sayısı (site.css ile aynı)
KISA_TEL = 4  # telefonda
YURTDISI_DETAY = 'Hazırlık · güncel kılavuzu kontrol edin'


def e(s):
    return html.escape(s, quote=True)


def kart(baslik, sinav_listesi, bayrak='', yabanci=False):
    satirlar = []
    for s in sinav_listesi:
        # Ad ayrı blokta: yabancı sınavın özgün adı çevrilmez, açıklaması çevrilir (cevir.py).
        dokunma = ' translate="no"' if yabanci else ''
        detay = s.get('detail', '')
        alt = f'<small>{e(detay)}</small>' if detay and detay != YURTDISI_DETAY else ''
        yakinda = '' if s['icerik'] else '<em class="sl-yakinda">İçerik yakında</em>'
        satirlar.append(f'<li><div class="sl-ad"{dokunma}>{e(s["name"])}</div>{yakinda}{alt}</li>')
    bay = f'<span class="sl-bayrak" aria-hidden="true">{bayrak}</span>' if bayrak else ''
    # Uzun grup ilk KISA sınavla açılır; "Tümünü göster" ile açılır (site.js), aramada hepsi görünür.
    uzun = len(sinav_listesi) > KISA_TEL
    daha = '<button type="button" class="sl-daha" aria-expanded="false" data-label="Daha az göster">Tümünü göster</button>' if uzun else ''
    return (f'<div class="sl-kart{" kisa" if uzun else ""}">'
            f'<div class="sl-kart-bas">{bay}<h4>{e(baslik)}</h4><span class="sl-say">{len(sinav_listesi)}</span></div>'
            f'<ul>{"".join(satirlar)}</ul>{daha}</div>')


def bolum(cls, ikon, baslik, aciklama, kartlar):
    return (f'<div class="sl-bolum {cls}">'
            f'<div class="sl-bolum-bas"><span class="sl-ikon" aria-hidden="true">{ikon}</span>'
            f'<div><h3>{e(baslik)}</h3><p>{e(aciklama)}</p></div></div>'
            f'<div class="sl-kartlar">{"".join(kartlar)}</div></div>')


def arama(ad):
    return (f'<div class="sl-ara"><label class="sr-only" for="sl-ara-{ad}">Sınav ara</label>'
            f'<input type="search" id="sl-ara-{ad}" data-sinav-ara placeholder="Sınavını ara (ör. KPSS, IELTS, Polis)" autocomplete="off">'
            f'<p class="sl-yok" hidden>Bu adla bir sınav bulunamadı.</p></div>')


def ozet(parcalar):
    return '<div class="sl-ozet">' + ''.join(
        f'<div><b>{s}</b><span>{e(t)}</span></div>' for s, t in parcalar) + '</div>'


def sinav_sayfasi(kod, ex):
    gruplar, intl_gruplar = liste(kod, 'groups'), liste(kod, 'intlGroups')
    ulke, bayrak = sozluk(kod, 'regionNames'), sozluk(kod, 'regionFlags')
    yerli = [s for s in ex if s['region'] == 'tr']
    yabanci = [s for s in ex if s['region'] != 'tr']

    yk = [kart(TR_BASLIK.get(g, g), [s for s in yerli if s.get('group') == g])
          for g in gruplar + sorted({s.get('group') for s in yerli} - set(gruplar))
          if any(s.get('group') == g for s in yerli)]
    intl = [s for s in yabanci if s['region'] == 'intl']
    fk = [kart(g, [s for s in intl if s.get('group') == g], '🌍', True)
          for g in intl_gruplar + sorted({s.get('group') for s in intl} - set(intl_gruplar))
          if any(s.get('group') == g for s in intl)]
    bolgeler = [r for r in ulke if r != 'tr'] + sorted({s['region'] for s in yabanci} - set(ulke) - {'intl'})
    fk += [kart(ulke.get(r, r.upper()), [s for s in yabanci if s['region'] == r], bayrak.get(r, ''), True)
           for r in bolgeler if any(s['region'] == r for s in yabanci)]
    ulke_say = len({s['region'] for s in yabanci if s['region'] != 'intl'})

    return ''.join([
        ozet([(len(ex), 'sınav'), (len(yerli), 'yerli sınav'), (len(yabanci), 'yabancı ve uluslararası sınav'),
              (ulke_say + 1, 'ülke')]),
        arama('sinav'),
        bolum('sl-yerli', '🇹🇷', 'Yerli sınavlar (Türkiye)',
              'ÖSYM, MEB ve kurumların Türkiye\'deki sınavları.', yk),
        bolum('sl-yabanci', '🌍', 'Yabancı ve uluslararası sınavlar',
              'Dil yeterlik sınavları, yurt dışı üniversite sınavları ve ülke ülke ulusal sınavlar. '
              'Sorular sınavın dilindedir.', fk),
    ])


def kolluk_sayfasi(kod, ex):
    kol = [s for s in ex if s.get('group') == KOLLUK_GRUP]
    yerli = [s for s in kol if s['region'] == 'tr' and s['id'] not in KOLLUK_YURTDISI]
    dis = [s for s in kol if s not in yerli]
    bilinen = set().union(*[k for _, k in KOLLUK_KURUM if k])
    yk = []
    for baslik, kimlik in KOLLUK_KURUM:
        secili = [s for s in yerli if (s['id'] in kimlik if kimlik else s['id'] not in bilinen)]
        if secili:
            yk.append(kart(baslik, secili))
    dk = [kart('Uluslararası misyonlar', dis, '🌍')] if dis else []
    parcalar = [
        ozet([(len(kol), 'kolluk ve askerî sınav'), (len(yerli), 'yerli sınav'), (len(dis), 'yurt dışı görev sınavı')]),
        arama('kolluk'),
        bolum('sl-yerli', '🇹🇷', 'Yerli sınavlar (Türkiye)',
              'Emniyet, jandarma, Sahil Güvenlik, TSK ve diğer güvenlik kadrolarının sınavları.', yk),
    ]
    if dk:
        parcalar.append(bolum('sl-yabanci', '🌍', 'Yabancı ve uluslararası görev',
                              'Yurt dışında ve uluslararası misyonlarda görev için hazırlık. '
                              'Yabancı dil sınavları (YDS, IELTS, TOEFL...) Netice Sınav\'da.', dk))
    return ''.join(parcalar)


def yerlestir(yol, ad, icerik):
    with open(yol, encoding='utf-8') as f:
        metin = f.read()
    bas, son = f'<!-- sinav-listesi:{ad} -->', '<!-- /sinav-listesi -->'
    i = metin.index(bas) + len(bas)
    j = metin.index(son, i)
    yeni = metin[:i] + '\n      <div class="sl" data-sinav-listesi>' + icerik + '</div>\n      ' + metin[j:]
    if yeni != metin:
        with open(yol, 'w', encoding='utf-8') as f:
            f.write(yeni)
        print(f'{os.path.basename(yol)}: sınav listesi güncellendi')
    else:
        print(f'{os.path.basename(yol)}: değişiklik yok')


def main():
    site = sys.argv[1] if len(sys.argv) > 1 else os.path.join(KOK, 'web-sitesi')
    with open(KAYNAK, encoding='utf-8') as f:
        kod = f.read()
    ex = sinavlar(kod)
    if len(ex) < 20:
        sys.exit(f'Sınav kataloğu okunamadı ({len(ex)} sınav): {KAYNAK}')
    yerlestir(os.path.join(site, 'sinav.html'), 'sinav', sinav_sayfasi(kod, ex))
    yerlestir(os.path.join(site, 'netice-kolluk.html'), 'kolluk', kolluk_sayfasi(kod, ex))
    print(f'{len(ex)} sınav ({sum(s["region"] == "tr" for s in ex)} yerli), '
          f'{sum(s.get("group") == KOLLUK_GRUP for s in ex)} kolluk')


if __name__ == '__main__':
    main()
