"""Netice ailesinin (Netice, Netice Sınav, Netice Kolluk) mağaza bağlantıları tek yerde.

Sitede resmî mağaza rozetleri iki yerde üretilir:
  * altbilgide "Uygulamalarımızı indirin" bandı (menu.py çağırır),
  * sayfalarda <!-- magaza:<uygulama> --> ... <!-- /magaza --> işaretleri arası.
Rozet görselleri img/<magaza>_tr.(svg|png) yazılır; yayında cevir.py bunları
assets/badges içindeki o dilin resmî rozetiyle değiştirir.

Bir uygulama bir mağazada HERKESE AÇILINCA yapılacak tek iş: aşağıda o uygulamanın
'yakinda' kümesinden mağazayı çıkarın ('ios', 'android', 'windows', 'mac') ve
`python3 tool/site/menu.py web-sitesi` çalıştırın. Rozetler, "Yayında / Yakında" etiketleri,
cihaz tablosu, cihaz listeleri ve Google'ın okuduğu platform bilgisi bütün sayfalarda
kendiliğinden güncellenir. Kapalı mağazanın bağlantısı sitede hiç yer almaz.
Bu metinlerin her açık/kapalı durumu 14 dile önceden çevrilidir (tool/site/ceviri).
"""
import re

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
        'ios': 'https://apps.apple.com/app/id6849959115',
        'windows': 'https://apps.microsoft.com/detail/9NJ1GGVR9BRV',
        'mac': 'https://apps.apple.com/app/id6849959115',
        'yakinda': {'ios', 'mac'},  # App Store incelemesinde (2026-12-30)
    },
    'kolluk': {
        'ad': 'Netice Kolluk', 'sayfa': 'netice-kolluk.html', 'simge': 'img/sinav/kolluk_simge.png',
        'kim': 'Kolluk ve askerî personel için',
        'android': 'https://play.google.com/store/apps/details?id=com.netice.kolluk',
        'ios': 'https://apps.apple.com/app/id6849972868',
        'windows': 'https://apps.microsoft.com/detail/9NSPBJ9XW18Z',
        'mac': 'https://apps.apple.com/app/id6849972868',
        'yakinda': {'ios', 'mac', 'android'},  # App Store incelemesinde, Google Play kapalı testte (2026-12-30)
    },
}

# Kurum programları (altbilgide ikinci bant). 'windows' boşken "Microsoft Store'da yakında" yazar ve kart
# programın sayfasına gider. Program mağazada herkese açılınca adresini yazıp menu.py'yi çalıştırın: resmî rozet çıkar.
KURUM_MAGAZA = [
    {'ad': 'Netice Kitabe', 'sayfa': 'kitabe.html', 'simge': 'img/kurum/kitabe_simge.png', 'is': 'Kütüphane ve kitap takibi', 'windows': 'https://apps.microsoft.com/detail/9P991P83QBBS'},
    {'ad': 'Netice Künye', 'sayfa': 'kunye.html', 'simge': 'img/kurum/kunye_simge.png', 'is': 'Öğrenci bilgi sistemi', 'windows': 'https://apps.microsoft.com/detail/9PNCSB6B81KN'},
    {'ad': 'Netice Mihman', 'sayfa': 'mihman.html', 'simge': 'img/kurum/mihman_simge.png', 'is': 'Ziyaretçi ve kapı kaydı', 'windows': 'https://apps.microsoft.com/detail/9NRMQ44DKZMS'},
    {'ad': 'Netice Nizam', 'sayfa': 'nizam.html', 'simge': 'img/kurum/nizam_simge.png', 'is': 'Nöbet yazımı ve çizelge', 'windows': 'https://apps.microsoft.com/detail/9MWBS6WMX8HN'},
    {'ad': 'Netice Ekip', 'sayfa': 'ekip.html', 'simge': 'img/kurum/ekip_simge.png', 'is': 'Personel ve insan kaynakları', 'windows': ''},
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


# Cihaz adları: (kısa ad, uzun ad, schema.org işletim sistemi)
CIHAZ = {
    'android': ('Android', 'Android telefon ve tablet', 'Android'),
    'ios': ('iPhone', 'iPhone ve iPad', 'iOS, iPadOS'),
    'windows': ('Windows', 'Windows bilgisayar', 'Windows'),
    'mac': ('Mac', 'Mac bilgisayar', 'macOS'),
}


def acik(uyg, magaza):
    """Uygulama bu mağazada herkese açık mı?"""
    return magaza not in MAGAZA[uyg].get('yakinda', ())


def yakinda_yazisi(uyg, kume=''):
    """'iPhone, iPad ve Mac için yakında'; kapalı mağaza yoksa ''."""
    ad = []
    for k in ('android', 'ios', 'windows', 'mac'):
        if k in KUME[kume] and not acik(uyg, k):
            ad += {'ios': ['iPhone', 'iPad']}.get(k, [CIHAZ[k][0]])
    if not ad:
        return ''
    return (', '.join(ad[:-1]) + ' ve ' if ad[1:] else '') + ad[-1] + ' için yakında'


def rozet_bag(uyg, magaza, sinif='', boy=40):
    gorsel, adi = next((g, a) for k, g, a in ROZET if k == magaza)
    m = MAGAZA[uyg]
    s = f'class="{sinif}" ' if sinif else ''
    return (f'<a {s}href="{m[magaza]}" target="_blank" rel="noopener">'
            f'<img src="{gorsel}" alt="{ek(m["ad"])} {adi} indirin" height="{boy}"></a>')


def rozetler(uyg, sinif='badges magaza', kume='', yakinda=True):
    """Açık mağazaların rozetleri; kapalılar için rozet yerine "… için yakında" yazısı."""
    parca = [rozet_bag(uyg, k) for k, _, _ in ROZET if k in KUME[kume] and acik(uyg, k)]
    y = yakinda_yazisi(uyg, kume) if yakinda else ''
    if y:
        parca.append(f'<p class="m-yakinda">{y}</p>')
    return f'<div class="{sinif}" data-uygulama="{uyg}">' + ''.join(parca) + '</div>'


# "Hangi cihazlarda çalışır?" cevapları: (bütün mağazalar açıkken ilk cümle, cevabın kalanı)
CEVAP = {
    'cevap-kisa': ('Android telefon ve tablet, iPhone ve iPad, Windows ve Mac.',
                   'Bilgisayarda deneme çözerken ← → ve A–E tuşlarını kullanabilirsin.'),
    'cevap-uzun': ("Android telefon ve tabletlerde, iPhone ve iPad'de, Windows ve Mac bilgisayarlarda çalışır.",
                   'Arayüz 15 dilde kullanılabilir. İndirme bağlantıları sayfanın sonunda ve '
                   '<a href="indir.html#sinav">indirme merkezinde</a>.'),
}


def cevap(uyg, tur):
    ilk, kalan = CEVAP[tur]
    y = yakinda_yazisi(uyg)
    if y:
        ilk = ', '.join(CIHAZ[k][1] for k in CIHAZ if acik(uyg, k)) + f'. {y}.'
    return f'{ilk} {kalan}'


def isaret(uyg, tur):
    """<!-- magaza:<uyg>:<tur> --> arasına yazılacak HTML."""
    if tur in KUME:
        return rozetler(uyg, kume=tur)
    if tur in CEVAP:
        return f'<p>{cevap(uyg, tur)}</p>'
    if tur == 'aile':  # ürün kartının alt satırı: açık olduğu cihazlar + incele
        return ('<span class="aile-alt"><span class="aile-durum">' + ', '.join(CIHAZ[k][0] for k in CIHAZ if acik(uyg, k))
                + f'</span><span class="aile-git">{ek(MAGAZA[uyg]["ad"])} incele</span></span>')
    if tur == 'karsilastir':  # karşılaştırma tablosunda "telefon, tablet ve bilgisayar programı" hücresi
        return '<td class="me"><i class="y">Var</i></td>' if not yakinda_yazisi(uyg) else '<td class="me"><i class="p">Kısmen</i></td>'
    is_, magaza = tur.split('-')
    a = acik(uyg, magaza)
    if is_ == 'durum':
        return '<span class="status live">Yayında</span>' if a else '<span class="status soon">Yakında</span>'
    if is_ == 'rozet':
        return f'<div class="badges">{rozet_bag(uyg, magaza, boy=42)}</div>' if a else ''
    if is_ == 'hucre':
        if a:
            return f'<td>{rozet_bag(uyg, magaza, "hub-rozet")}</td>'
        ad = {'ios': 'iPhone, iPad'}.get(magaza, CIHAZ[magaza][0])  # telefonda tablo başlığı gizli; cihaz adı hücrede yazar
        return f'<td data-ad="{ad}"><span class="status soon">Yakında</span></td>'
    raise ValueError(f'bilinmeyen mağaza işareti: {uyg}:{tur}')


def isaretleri_doldur(s):
    """<!-- magaza:<uygulama>[:<tür>] --> ... <!-- /magaza --> aralarını yeniden yazar. Türler:
    (boş) bütün rozetler · masaustu Windows ve Mac · telefon App Store ve Google Play ·
    durum-<mağaza> "Yayında/Yakında" etiketi · rozet-<mağaza> kart rozeti · hucre-<mağaza> tablo hücresi ·
    aile, karsilastir, cevap-kisa, cevap-uzun (bkz. isaret)."""
    s = re.sub(r'<!-- magaza:(\w+)(?::([\w-]+))? -->.*?<!-- /magaza -->',
               lambda x: (f'<!-- magaza:{x.group(1)}{":" + x.group(2) if x.group(2) else ""} -->'
                          f'{isaret(x.group(1), x.group(2) or "")}<!-- /magaza -->'), s, flags=re.S)
    # Arama motorlarının okuduğu JSON-LD: işletim sistemleri ve "hangi cihazlarda" cevabı
    for uyg, m in MAGAZA.items():
        isl = ', '.join(CIHAZ[k][2] for k in CIHAZ if acik(uyg, k))
        s = re.sub(r'("name":"' + m['ad'] + r'","applicationCategory":"[^"]*","operatingSystem":")[^"]*', r'\g<1>' + isl, s)
    return re.sub(r'(cihazlarda kullanabilirim\?","acceptedAnswer":\{"@type":"Answer","text":")[^"]*',
                  lambda x: x.group(1) + cevap('sinav', 'cevap-kisa'), s)


def indir_bandi():
    """Altbilgideki üç uygulamanın resmî mağaza bağlantıları."""
    kartlar = []
    for uyg, m in MAGAZA.items():
        kartlar.append(
            f'<div class="f-uyg f-{uyg}"><a class="f-uyg-ad" href="{m["sayfa"]}">'
            f'<img src="{m["simge"]}" alt="" width="40" height="40" aria-hidden="true">'
            f'<span><b>{m["ad"]}</b><small>{m["kim"]}</small></span></a>'
            + rozetler(uyg, 'f-rozet', yakinda=False) + '</div>')
    return ('<div class="wrap f-indir-bant"><span class="f-baslik">Uygulamalarımızı indirin</span>'
            '<p class="f-indir-acik">Telefon, tablet ve bilgisayar için ücretsiz; her biri o cihazın resmî mağazasından iner.</p>'
            '<div class="f-uyg-liste">' + ''.join(kartlar) + '</div></div>')


def kurum_bandi():
    """Altbilgide kurum programları; mağaza adresi olanlarda resmî Microsoft Store rozeti."""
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
            '<p class="f-indir-acik">Kurumlar ve işletmeler için beş Windows programı. Kartına dokunup programı inceleyebilirsiniz.</p>'
            '<div class="f-uyg-liste">' + ''.join(kartlar) + '</div></div>')
