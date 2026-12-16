"""Site üst menüsünü (header.nav) tüm web-sitesi/*.html sayfalarında aynı şablonla yeniden yazar.
Kullanım: python3 tool/site/menu.py web-sitesi
Yeni sayfa eklenince ya da menü değişince çalıştırın; aria-current sayfaya göre konur."""
import re, sys, pathlib
sys.path.insert(0, str(pathlib.Path(__file__).parent))
import marka
KOK = pathlib.Path(sys.argv[1])
CHEV = '<svg class="m-ok" viewBox="0 0 12 12" width="12" height="12" aria-hidden="true"><path d="M2.5 4.5 6 8l3.5-3.5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg>'
def ik(d):
    return f'<span class="m-ik" aria-hidden="true"><svg viewBox="0 0 24 24" width="20" height="20" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">{d}</svg></span>'
IK = {
 'kilavuz': '<path d="M4 5.5A2.5 2.5 0 0 1 6.5 3H20v15H6.5A2.5 2.5 0 0 0 4 20.5z"/><path d="M4 20.5A2.5 2.5 0 0 0 6.5 23H20v-5"/><path d="M8 7h8M8 11h6"/>',
 'akademi': '<path d="M2 9l10-5 10 5-10 5z"/><path d="M6 11v5c0 1.7 2.7 3 6 3s6-1.3 6-3v-5"/><path d="M22 9v6"/>',
 'rapor': '<rect x="4" y="3" width="16" height="18" rx="2"/><path d="M8 16v-3M12 16V9M16 16v-5"/>',
 'ekran': '<rect x="2.5" y="4" width="19" height="13" rx="2"/><path d="M8 21h8M12 17v4"/>',
 'ozellik': '<path d="M12 3l2.6 5.3 5.9.9-4.2 4.1 1 5.8L12 16.4 6.7 19.1l1-5.8L3.5 9.2l5.9-.9z"/>',
 'sss': '<circle cx="12" cy="12" r="9"/><path d="M9.5 9.2a2.6 2.6 0 0 1 5 .9c0 1.8-2.5 2.3-2.5 3.9"/><path d="M12 17.2h.01"/>',
 'satin': '<rect x="2.5" y="5" width="19" height="14" rx="2.5"/><path d="M2.5 10h19M6.5 15h4"/>',
 'ileti': '<rect x="3" y="5" width="18" height="14" rx="2.5"/><path d="m3.5 6.5 8.5 6.5 8.5-6.5"/>',
 'reklam': '<path d="M3 10v4a1 1 0 0 0 1 1h2l5 4V5L6 9H4a1 1 0 0 0-1 1z"/><path d="M15 9a4 4 0 0 1 0 6M18 6.5a8 8 0 0 1 0 11"/>',
 'yorum': '<path d="M21 12a8 8 0 0 1-11.6 7.1L4 20.5l1.4-5A8 8 0 1 1 21 12z"/><path d="M8.5 10.5h7M8.5 13.5h4.5"/>',
 'sonuc': '<path d="M9 11l3 3 8-8"/><path d="M20 12v6a2 2 0 0 1-2 2H6a2 2 0 0 1-2-2V6a2 2 0 0 1 2-2h9"/>',
}
def kalem(href, ikon, ad, acik, sayfa):
    cur = ' aria-current="page"' if href == sayfa else ''
    return f'<a class="m-kalem" href="{href}"{cur}>{ik(IK[ikon])}<div class="m-yazi"><div class="m-ad">{ad}</div><div class="m-acik">{acik}</div></div></a>'
def urun(href, img, ad, acik, sinif, sayfa):
    cur = ' aria-current="page"' if href == sayfa else ''
    return f'<a class="m-urun {sinif}" href="{href}"{cur}><img src="{img}" alt="" width="44" height="44"><div class="m-yazi"><div class="m-ad">{ad}</div><div class="m-acik">{acik}</div></div></a>'
def grup(gid, ad, ic, sinif, aktif):
    a = ' aktif' if aktif else ''
    return (f'<div class="m-grup{a}"><button type="button" class="m-ac" aria-expanded="false" aria-controls="m-{gid}">{ad}</button>'
            f'<div class="m-panel {sinif}" id="m-{gid}">{ic}</div></div>')
def header(sayfa, indir_href):
    uyg = [('index.html','img/simge.png','Netice','Öğretmenler için optik okuma, soru bankası ve sınav analizi','u-netice'),
           ('sinav.html','img/sinav/simge.png','Netice Sınav','Öğrenciler için konu anlatımı, deneme ve sınav hazırlığı','u-sinav'),
           ('netice-kolluk.html','img/sinav/kolluk_simge.png','Netice Kolluk','Polis, jandarma ve askerî personel için mevzuat ve sınav','u-kolluk')]
    u = '<div class="m-urunler">' + ''.join(urun(*x, sayfa) for x in uyg) + '</div>'
    u += ('<ul class="m-serit"><li><a href="ozellikler.html">Tüm özellikler</a></li><li><a href="ekranlar.html">Ekran görüntüleri</a></li>'
          '<li><a href="ornek-raporlar.html">Örnek raporlar</a></li></ul>')
    ogr = [('kilavuzlar.html','kilavuz','Kullanım kılavuzları','Üç uygulamanın kılavuzu, 15 dilde PDF'),
           ('akademi.html','akademi','Netice Akademi','Baştan sona eğitim videoları'),
           ('ornek-raporlar.html','rapor','Örnek raporlar','Karne, analiz ve sınav belgeleri'),
           ('ekranlar.html','ekran','Ekranlar','Telefon ve bilgisayar ekran görüntüleri')]
    o = ''.join(kalem(*x, sayfa) for x in ogr)
    des = [('indir.html#sss','sss','Sık sorulan sorular','Kurulum, okuma ve Pro hakkında'),
           ('indir.html#satin-alma','satin','Pro satın alma','Mağazadan güvenli ödeme'),
           ('sonuc.html','sonuc','Sonuçlarım','Öğrenciler sınav sonucunu görür'),
           ('yorumlar.html','yorum','Kullanıcı yorumları','Dünyadan görüşler; siz de yazın'),
           ('indir.html#iletisim','ileti','İletişim','E-posta ve WhatsApp')]
    # Reklam sayfası (reklam-ver.html) varsa Destek altında İletişim'den önce gösterilir.
    if (KOK / 'reklam-ver.html').exists():
        des.insert(3, ('reklam-ver.html','reklam','Reklam verin','Sitemizde markanızı tanıtın'))
    d = ''.join(kalem(*x, sayfa) for x in des)
    akt = lambda ls: any(x[0] == sayfa for x in ls)
    cur = lambda h: ' aria-current="page"' if h == sayfa else ''
    return f'''<header class="nav">
  <div class="wrap">
    <a class="brand" href="index.html" aria-label="Netice ana sayfa"><picture><source srcset="img/logo_beyaz.png" media="(prefers-color-scheme: dark)"><img class="logo" src="img/logo.png" alt="Netice"></picture></a>
    <button class="menu-btn" aria-expanded="false" aria-controls="menu" aria-label="Menü"><span class="m-btn-yazi">Menü</span></button>
    <nav class="menu" id="menu" aria-label="Ana menü">
      <a class="m-duz m-ana" href="index.html"{cur('index.html')}>Ana Sayfa</a>
      {grup('uygulamalar', 'Uygulamalar', u, 'm-mega', sayfa in ('sinav.html', 'netice-kolluk.html', 'ozellikler.html'))}
      {grup('ogren', 'Öğren', o, 'm-liste', akt(ogr))}
      <a class="m-duz" href="ozellikler.html#fiyatlar"{cur('ozellikler.html')}>Fiyatlar</a>
      <a class="m-duz" href="neden-netice.html"{cur('neden-netice.html')}>Neden Netice?</a>
      {grup('destek', 'Destek', d, 'm-liste', akt(des) or sayfa == 'indir.html')}
      <a class="btn primary m-cta" href="{indir_href}">Ücretsiz indir</a>
    </nav>
  </div>
</header>'''
ERKEN = "<script>(function(){var d=document.documentElement;if(innerWidth<=1060)d.classList.add('nav-cekmece')})()</script>"
for p in sorted(KOK.glob('*.html')):
    s = p.read_text(encoding='utf-8')
    m = re.search(r'<header class="nav">.*?</header>', s, re.S)
    if not m: continue
    cta = re.search(r'<a class="btn primary" href="([^"]+)">Ücretsiz indir</a>', m.group(0))
    s = s[:m.start()] + header(p.name, cta.group(1) if cta else 'indir.html') + s[m.end():]
    if 'nav-cekmece' not in s.split('</head>')[0]:
        s = s.replace('</head>', ERKEN + '\n</head>', 1)
    s = marka.uygula(s)  # NETİCE marka işareti (™/®), bkz. marka.py
    p.write_text(s, encoding='utf-8'); print('ok', p.name)
