"""NETİCE marka işaretini (™ / ®) sitenin her sayfasında tek yerden yönetir.
Kullanım: python3 tool/site/marka.py web-sitesi
Tescil belgesi gelince MARKA = '®' yapıp bu betiği ve menu.py'yi çalıştırın;
uygulamalardaki işaret lib/brand_mark.dart ve sinav/lib/brand_mark.dart içindedir.
Marka başvurusu sürdüğü sürece ™ kullanılır (® yalnız tescilli markaya konur).
Mağazalardaki uygulama adına işaret konmaz (mağaza kuralları)."""
import re, sys, pathlib

MARKA = '™'
ISARET = f'<sup class="marka-isaret" translate="no" aria-hidden="true">{MARKA}</sup>'
NOT = (f'<span class="f-marka">NETİCE{MARKA}, NETİCE{MARKA} Sınav ve NETİCE{MARKA} Kolluk adları ve logoları '
       'markamızdır; izinsiz kullanılamaz.</span>')


def uygula(s: str) -> str:
    # Önce eski işaretleri temizle (betik tekrar çalıştırılabilir, ™ → ® geçişi kolay).
    s = re.sub(r'<sup class="marka-isaret"[^>]*>[^<]*</sup>', '', s)
    s = re.sub(r'<span class="f-marka">.*?</span>', '', s, flags=re.S)
    # Logo (üst menü ve altbilgi): logonun hemen sağına küçük işaret.
    s = re.sub(r'(<a class="brand"[^>]*>.*?)(</a>)', lambda m: m.group(1) + ISARET + m.group(2), s, flags=re.S)
    # Menüdeki ürün adları.
    s = re.sub(r'(<div class="m-ad">Netice)((?: Sınav| Kolluk)?</div>)', lambda m: m.group(1) + ISARET + m.group(2), s)
    # Altbilgi telif satırı + marka notu.
    s = re.sub(r'<span>© (\d{4}) Netice</span>', lambda m: f'<span>© {m.group(1)} Netice{ISARET}</span>{NOT}', s)
    return s


if __name__ == '__main__':
    kok = pathlib.Path(sys.argv[1] if len(sys.argv) > 1 else 'web-sitesi')
    for p in sorted(kok.glob('*.html')):
        eski = p.read_text(encoding='utf-8')
        yeni = uygula(eski)
        if yeni != eski:
            p.write_text(yeni, encoding='utf-8')
            print('ok', p.name)
