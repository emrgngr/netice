"""Netice ailesinin (Netice, Netice Sınav, Netice Kolluk) mağaza bağlantıları tek yerde.

Sitede resmî mağaza rozetleri iki yerde üretilir:
  * altbilgide "Uygulamalarımızı indirin" bandı (menu.py çağırır),
  * sayfalarda <!-- magaza:<uygulama> --> ... <!-- /magaza --> işaretleri arası.
Rozet görselleri img/<magaza>_tr.(svg|png) yazılır; yayında cevir.py bunları
assets/badges içindeki o dilin resmî rozetiyle değiştirir.

Bir uygulamanın mağaza kimliği belli olunca (App Store id, Microsoft Store id)
yalnız aşağıdaki MAGAZA sözlüğünü düzeltin ve `python3 tool/site/menu.py web-sitesi`
çalıştırın; sitedeki bütün rozetler kendiliğinden güncellenir.
GECICI işaretli bağlantılar mağazanın arama sayfasını açar (kimlik henüz bilinmiyor).
"""
import re

GECICI = 'arama'  # kimliği bilinmeyen bağlantılar mağaza aramasına gider

MAGAZA = {
    'netice': {
        'ad': 'Netice', 'sayfa': 'netice.html', 'simge': 'img/simge.png',
        'kim': 'Öğretmen ve kurumlar için',
        'android': 'https://play.google.com/store/apps/details?id=com.netice.netice',
        'ios': 'https://apps.apple.com/app/id6838423827',
        'windows': 'https://apps.microsoft.com/detail/9NWZCSG73NHL',
        'mac': 'https://apps.apple.com/app/id6838423827',
    },
    'sinav': {
        'ad': 'Netice Sınav', 'sayfa': 'sinav.html', 'simge': 'img/sinav/simge.png',
        'kim': 'Öğrenci ve adaylar için',
        'android': 'https://play.google.com/store/apps/details?id=com.netice.sinav',
        # GECICI: App Store sayfası yayına girince değiştirin.
        'ios': 'https://apps.apple.com/tr/search?term=Netice%20S%C4%B1nav',
        'windows': 'https://apps.microsoft.com/detail/9NJ1GGVR9BRV',
        'mac': 'https://apps.apple.com/tr/search?term=Netice%20S%C4%B1nav',
    },
    'kolluk': {
        'ad': 'Netice Kolluk', 'sayfa': 'netice-kolluk.html', 'simge': 'img/sinav/kolluk_simge.png',
        'kim': 'Kolluk ve askerî personel için',
        'android': 'https://play.google.com/store/apps/details?id=com.netice.kolluk',
        # GECICI: App Store sayfası yayına girince değiştirin.
        'ios': 'https://apps.apple.com/tr/search?term=Netice%20Kolluk',
        'windows': 'https://apps.microsoft.com/detail/9NSPBJ9XW18Z',
        'mac': 'https://apps.apple.com/tr/search?term=Netice%20Kolluk',
    },
}

# Kurum programları (altbilgide ikinci bant). 'windows' boşken "Microsoft Store'da yakında" yazar ve kart
# programın sayfasına gider. Program mağazada herkese açılınca adresini yazıp menu.py'yi çalıştırın: resmî rozet çıkar.
KURUM_MAGAZA = [
    {'ad': 'Netice Kitabe', 'sayfa': 'kitabe.html', 'simge': 'img/kurum/kitabe_simge.png', 'is': 'Kütüphane ve kitap takibi', 'windows': 'https://apps.microsoft.com/detail/9P991P83QBBS'},
    {'ad': 'Netice Künye', 'sayfa': 'kunye.html', 'simge': 'img/kurum/kunye_simge.png', 'is': 'Öğrenci bilgi sistemi', 'windows': 'https://apps.microsoft.com/detail/9PNCSB6B81KN'},
    {'ad': 'Netice Mihman', 'sayfa': 'mihman.html', 'simge': 'img/kurum/mihman_simge.png', 'is': 'Ziyaretçi ve kapı kaydı', 'windows': 'https://apps.microsoft.com/detail/9NRMQ44DKZMS'},
    {'ad': 'Netice Nizam', 'sayfa': 'nizam.html', 'simge': 'img/kurum/nizam_simge.png', 'is': 'Nöbet yazımı ve çizelge', 'windows': 'https://apps.microsoft.com/detail/9MWBS6WMX8HN'},
]

# (anahtar, rozet görseli, mağaza adı) — sıra: App Store, Google Play, Microsoft Store, Mac App Store
ROZET = [
    ('ios', 'img/app_store_tr.svg', "App Store'dan"),
    ('android', 'img/google_play_tr.png', "Google Play'den"),
    ('windows', 'img/microsoft_tr.svg', "Microsoft Store'dan"),
    ('mac', 'img/mac_app_store_tr.svg', "Mac App Store'dan"),
]


def ek(ad):
    """Türkçe ünlü uyumuyla -'ı/-'i/-'u/-'ü eki: Netice'yi, Netice Sınav'ı, Netice Kolluk'u."""
    son = [c for c in ad.lower() if c in 'aıoueiöü'][-1]
    unlu = {'a': 'ı', 'ı': 'ı', 'o': 'u', 'u': 'u', 'e': 'i', 'i': 'i', 'ö': 'ü', 'ü': 'ü'}[son]
    return ad + "'" + ('y' if ad[-1].lower() in 'aıoueiöü' else '') + unlu


KUME = {'': ('ios', 'android', 'windows', 'mac'), 'masaustu': ('windows', 'mac'), 'telefon': ('ios', 'android')}


def rozetler(uyg, sinif='badges magaza', kume=''):
    m = MAGAZA[uyg]
    adi = ek(m['ad'])
    parca = []
    for anahtar, gorsel, magaza in ROZET:
        if anahtar not in KUME[kume]:
            continue
        parca.append(f'<a href="{m[anahtar]}" target="_blank" rel="noopener">'
                     f'<img src="{gorsel}" alt="{adi} {magaza} indirin" height="40"></a>')
    return f'<div class="{sinif}" data-uygulama="{uyg}">' + ''.join(parca) + '</div>'


def isaretleri_doldur(s):
    """<!-- magaza:netice --> ... <!-- /magaza --> arasını o uygulamanın rozetleriyle yeniden yazar.
    <!-- magaza:netice:masaustu --> yalnız Windows ve Mac, <!-- magaza:netice:telefon --> yalnız App Store ve Google Play."""
    return re.sub(r'<!-- magaza:(\w+)(?::(\w+))? -->.*?<!-- /magaza -->',
                  lambda x: (f'<!-- magaza:{x.group(1)}{":" + x.group(2) if x.group(2) else ""} -->'
                             f'{rozetler(x.group(1), kume=x.group(2) or "")}<!-- /magaza -->'), s, flags=re.S)


def indir_bandi():
    """Altbilgideki üç uygulamanın resmî mağaza bağlantıları."""
    kartlar = []
    for uyg, m in MAGAZA.items():
        kartlar.append(
            f'<div class="f-uyg f-{uyg}"><a class="f-uyg-ad" href="{m["sayfa"]}">'
            f'<img src="{m["simge"]}" alt="" width="40" height="40" aria-hidden="true">'
            f'<span><b>{m["ad"]}</b><small>{m["kim"]}</small></span></a>'
            + rozetler(uyg, 'f-rozet') + '</div>')
    return ('<div class="wrap f-indir-bant"><span class="f-baslik">Uygulamalarımızı indirin</span>'
            '<p class="f-indir-acik">Telefon, tablet ve bilgisayar için ücretsiz; her biri o cihazın resmî mağazasından iner.</p>'
            '<div class="f-uyg-liste">' + ''.join(kartlar) + '</div></div>')


def kurum_bandi():
    """Altbilgide dört kurum programı; mağaza adresi olanlarda resmî Microsoft Store rozeti."""
    kartlar = []
    for m in KURUM_MAGAZA:
        magaza = (f'<div class="f-rozet"><a href="{m["windows"]}" target="_blank" rel="noopener">'
                  f'<img src="img/microsoft_tr.svg" alt="{ek(m["ad"])} Microsoft Store\'dan indirin" height="40"></a></div>'
                  if m['windows'] else '<div class="f-yakinda">Microsoft Store’da yakında</div>')
        kartlar.append(
            f'<div class="f-uyg f-kurum"><a class="f-uyg-ad" href="{m["sayfa"]}">'
            f'<img src="{m["simge"]}" alt="" width="40" height="40" aria-hidden="true">'
            f'<div class="f-k-yazi"><div class="f-k-ad" translate="no">{m["ad"]}</div><div class="f-k-is">{m["is"]}</div></div></a>'
            + magaza + '</div>')
    return ('<div class="wrap f-indir-bant f-kurum-bant"><span class="f-baslik">Kurum programlarımız</span>'
            '<p class="f-indir-acik">Kurumlar ve işletmeler için dört Windows programı. Kartına dokunup programı inceleyebilirsiniz.</p>'
            '<div class="f-uyg-liste">' + ''.join(kartlar) + '</div></div>')
