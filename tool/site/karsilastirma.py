#!/usr/bin/env python3
"""Ürün sayfalarındaki karşılaştırma bölümü (#karsilastirma): tablo, "size uyar / uymaz" kartları, paylaş ve yazdır.
Kullanım: python3 tool/site/karsilastirma.py && python3 tool/site/menu.py web-sitesi

Kurallar:
- Rakip adı, markası ve logosu YAZILMAZ (Ticari Reklam ve Haksız Ticari Uygulamalar Yönetmeliği md. 8/1-a);
  yalnız ürün türü yazılır. Tablo nesnel ve doğrulanabilir özellikleri karşılaştırır, kötülemez.
- Bizde olmayan özellikler de satır olarak yazılır.
- V: var, K: bazı ürünlerde var ya da sınırlı, Y: incelenen ürünlerin sayfalarında yok.
- İçerik değişince TARIH yenilenir. Metinler 14 dile tool/site/ceviri ile çevrilir.
"""
import html, re
from pathlib import Path

SITE = Path(__file__).resolve().parents[2] / 'web-sitesi'
TARIH = "Aralık 2026"
e = html.escape
BIZDE = 'Kayıtlar kendi bilgisayarınızda durur, günlük işte internet gerekmez'
DIL = '15 dilde kullanım'
BEDAVA = 'Temel sürümü süresiz ücretsiz'

U = {
 'ekip': dict(ad='Netice Ekip', simge='img/kurum/ekip_simge.png', once='<section class="band" id="neden">',
  sutun=['İnternetteki İK programları', 'Bordro programları', 'Excel listesi'],
  satir=[(BIZDE, 'VYKV'),
         ('Özlük dosyası, izin ve puantaj aynı kayıtta', 'VVKY'),
         ('Memur, sözleşmeli ve işçiye ayrı izin kuralı', 'VKKY'),
         ('Ücret çalışan sayısına göre artmaz', 'VKKV'),
         ('İlan, başvuru ve aday takibi', 'VKYY'),
         ('Rapor ve bilgi notunun metni hazır gelir', 'VYYY'),
         ('Belgeler Word, PDF ve Excel olarak alınır', 'VKVK'),
         (DIL, 'VKYK'),
         ('Bordro ve sigorta bildirgesi', 'YKVY'),
         ('Telefon uygulaması, kurum dışından erişim', 'YVKK')],
  uyar=['Personel dosyalarının kurumdan çıkmasını istemiyorsanız.', 'Memur, işçi ve sözleşmeli aynı yerde çalışıyorsa.', 'Her ay aynı raporu elle hazırlıyorsanız.'],
  uymaz=['Bordro ve sigorta bildirgesini de aynı programda hazırlayacaksanız.', 'Çalışanlar izinlerini evden, telefon uygulamasıyla isteyecekse.']),
 'kitabe': dict(ad='Netice Kitabe', simge='img/kurum/kitabe_simge.png', once='<section class="band" id="neden">',
  sutun=['İnternetteki kütüphane programları', 'Sunucuya kurulan büyük sistemler', 'Excel ya da defter'],
  satir=[(BIZDE, 'VYKV'),
         ('Sunucu kurmadan, aynı gün başlama', 'VVYV'),
         ('Telefonu barkod okuyucu olarak kullanma', 'VKKY'),
         ('Gecikenler listesi, ayırtma ve hatırlatma', 'VVVY'),
         ('Rafı okutarak sayım', 'VKVY'),
         ('Belge ve kartlarda kurumun adı, logosu ve rengi', 'VKKK'),
         ('Okuyucunun kendi sayfası', 'VVVY'),
         (BEDAVA, 'VKVV'),
         (DIL, 'VKKK'),
         ('Herkese açık internet kataloğu', 'YVVY'),
         ('Çok şubeli yapı ve RFID kapı', 'YKVY')],
  uyar=['Kütüphaneyi bir iki görevli yürütüyorsa.', 'Yeni cihaz almadan, telefonunuzla başlamak istiyorsanız.', 'Belge ve kartlarda kendi adınız yazsın istiyorsanız.'],
  uymaz=['Kataloğunuz internetten herkese açık olacaksa.', 'Çok şubeniz ya da RFID kapınız varsa.', 'Türkiye’de MEB’e bağlı bir okulsanız. Ödünç işlemleri Bakanlığın sisteminde yapılır.']),
 'kunye': dict(ad='Netice Künye', simge='img/kurum/kunye_simge.png', once='<section class="band" id="neden">',
  sutun=['İnternetteki okul programları', 'Sunucuya kurulan açık kaynak sistemler', 'Excel ve klasörler'],
  satir=[(BIZDE, 'VYKV'),
         ('Kendi not düzeniniz ve geçme kuralınız', 'VKVK'),
         ('Transkript ve karne kurumunuzun başlığıyla', 'VVVK'),
         ('Disiplin, zimmet, yatakhane ve nöbet aynı dosyada', 'VKKY'),
         ('Ders programı ve sınav oturma planı', 'VKKY'),
         ('Dosyaya kimin baktığı kaydedilir', 'VKKY'),
         ('Ücret öğrenci sayısına göre artmaz', 'VKVV'),
         (DIL, 'VKKK'),
         ('Veli sayfası ya da telefon uygulaması', 'YVKY'),
         ('Öğrenim ücreti, servis ve yemekhane takibi', 'YKKK')],
  uyar=['Eski yılların öğrenci dosyaları da aynı yerde dursun istiyorsanız.', 'Yatılı eğitim, kurs ya da meslek eğitimi veriyorsanız.', 'Not düzeniniz hazır programlara uymuyorsa.'],
  uymaz=['Veliler not ve devamsızlığı telefondan izleyecekse.', 'Öğrenim ücretini de aynı programda toplayacaksanız.', 'Kaydın resmî sisteme girilmesi zorunluysa. Künye onun yerine geçmez.']),
 'mihman': dict(ad='Netice Mihman', simge='img/kurum/mihman_simge.png', once='<section class="band" id="neden">',
  sutun=['İnternetteki ziyaretçi sistemleri', 'Turnikeli geçiş sistemleri', 'Ziyaretçi defteri'],
  satir=[(BIZDE, 'VYKV'),
         ('Özel cihaz almadan başlama', 'VKYV'),
         ('O anda içeride kim var, tek ekranda', 'VVVY'),
         ('Ziyaretçi, öncekinin bilgisini görmez', 'VVVY'),
         ('Kart, emanet dolabı ve park yeri birlikte', 'VKKY'),
         ('Nöbet devir tutanağı ve tahliye yoklaması', 'VKKY'),
         ('Fotoğraf, kimlik görüntüsü ve biyometri tutulmaz', 'VKKV'),
         (BEDAVA, 'VKYV'),
         (DIL, 'VKKY'),
         ('Ziyaretçi tabletten kendi kaydını yapar', 'YVKY'),
         ('Turnike ve kapı kilidiyle bağlantı', 'YKVY')],
  uyar=['Defteri bırakmak ama cihaz almak istemiyorsanız.', 'Gelenlerin bilgisi kurumunuzda kalsın istiyorsanız.', 'Kapıda görevliler nöbet değiştiriyorsa.'],
  uymaz=['Ziyaretçi, görevli olmadan tabletten kendi girecekse.', 'Kapıyı turnike ya da elektronik kilit açacaksa.', 'Otelde konaklayanların resmî bildirimi için arıyorsanız.']),
 'nizam': dict(ad='Netice Nizam', simge='img/kurum/nizam_simge.png', once='<section class="band" id="neden">',
  sutun=['İnternetteki vardiya programları', 'Telefondaki nöbet uygulamaları', 'Excel çizelgesi'],
  satir=[('Kayıtlar kendi cihazınızda durur, günlük işte internet gerekmez', 'VYVV'),
         ('Nöbetleri kurala göre kendiliğinden dağıtma', 'VKVY'),
         ('Önceki aylardaki payı sayıp dengeleme', 'VKKY'),
         ('Boş kalan yerin nedenini kişi kişi gösterme', 'VYYY'),
         ('Onaylı, imza yerli çizelge ve değişiklik geçmişi', 'VKYK'),
         ('Personelin mazeret ve değişim isteği', 'VVYY'),
         (BEDAVA, 'VKKV'),
         (DIL, 'VKKK'),
         ('Telefon uygulaması ve anında bildirim', 'YVKY'),
         ('Giriş çıkış saati takibi ve bordro', 'YKYY')],
  uyar=['Nöbet dağılımı her ay tartışma çıkarıyorsa.', 'Eski Excel çizelgelerinizdeki sayılar da hesaba katılsın istiyorsanız.', 'Çizelge onaylanıp imzalanacaksa.'],
  uymaz=['Çizelgeyi telefondan yazmak istiyorsanız.', 'Değişiklikler personelin telefonuna anında bildirilsin istiyorsanız.', 'Giriş çıkış saatlerini ve bordroyu da aynı programda tutacaksanız.']),
 'netice': dict(ad='Netice', simge='img/simge.png', once='<section class="band alt" id="rehber">',
  sutun=['Yabancı optik uygulamaları', 'Yayınevi uygulamaları', 'Kurumsal okuma programları'],
  satir=[('Okuma sınırı yok, okuma ücretsiz', 'VKVY'),
         ('Kendi formunuzu yazdırma', 'VVYV'),
         ('Başka firma ve yayınevi formlarını okuma', 'VYYK'),
         ('Hesap açmadan kullanım', 'VKKY'),
         ('İnternetsiz çalışma', 'VVKK'),
         ('Soru bankası ve kitapçık hazırlama', 'VYYY'),
         ('Madde analizi ve grafikler', 'VVYV'),
         ('Kurum türüne göre resmi rapor', 'VYYY'),
         ('15 dil', 'VKYY'),
         ('Sonuçların bulutta kendiliğinden eşitlenmesi', 'YVKK'),
         ('Yayınevinin video çözümleri', 'YYVY')],
  uyar=['Formu kendi yazıcınızdan basıp telefonla okutacaksanız.', 'Soruyu hazırlamaktan karneye kadar tek uygulama istiyorsanız.', 'Öğrenci bilgisi cihazınızda kalsın istiyorsanız.'],
  uymaz=['Bütün okul sonuçları tek bulut hesabından izleyecekse.', 'Yalnız bir yayınevinin denemelerini okutup video çözümünü izletecekseniz.']),
 'sinav': dict(ad='Netice Sınav', simge='img/sinav/simge.png', once='<section class="band alt" id="indir">', sen=True,
  sutun=['Tek sınav uygulamaları', 'Video ders uygulamaları', 'Basılı soru bankaları'],
  satir=[('Yerli ve yabancı sınavlar aynı uygulamada', 'VYKY'),
         ('Konular, sorular ve denemeler ücretsiz', 'VKKY'),
         ('Hesap açmadan başlama', 'VKKV'),
         ('İnternetsiz çalışma', 'VKKV'),
         ('Yanlışların kendiliğinden tekrar listene düşmesi', 'VKKY'),
         ('Çalışma verilerin cihazında kalır', 'VKKV'),
         ('Arkadaşlarınla düello ve canlı yarışma', 'VYKY'),
         ('15 dilde arayüz', 'VKYY'),
         ('Öğretmenden video ders ve canlı ders', 'YKVY'),
         ('Yayınevi denemeleri ve kişisel koçluk', 'YYKK'),
         ('Ücretsiz sürümde reklam olmaması', 'YKKV')],
  uyar=['Birden çok sınava aynı anda hazırlanıyorsan.', 'Her gün birkaç dakika, düzenli çalışmak istiyorsan.', 'İnternetsiz ve hesap açmadan çalışmak istiyorsan.'],
  uymaz=['Konuyu öğretmenden, videoyla dinlemek istiyorsan.', 'Seni takip eden bir koç arıyorsan.', 'Yalnız kâğıt üzerinde çalışmayı seviyorsan.']),
 'netice-kolluk': dict(ad='Netice Kolluk', simge='img/sinav/kolluk_simge.png', sen=True, ek=True,
  uyar=['Görevde ve sınavda madde dayanağına çabuk ulaşmak istiyorsan.', 'Birden çok kolluk sınavına birlikte hazırlanıyorsan.', 'İnternetsiz ve hesap açmadan çalışmak istiyorsan.'],
  uymaz=['Konuyu öğretmenden, videoyla dinlemek istiyorsan.', 'Yalnız kâğıt üzerinde çalışmayı seviyorsan.', 'Hukuki görüş arıyorsan. Uygulama bunun yerine geçmez.']),
}
IS = {'V': '<i class="y">Var</i>', 'K': '<i class="p">Kısmen</i>', 'Y': '<i class="n">Yok</i>'}
BAS, SON = '<!-- karsilastirma -->', '<!-- /karsilastirma -->'


def kartlar(p, u):
    li = lambda x: ''.join(f'<li>{m}</li>' for m in x)
    uy = 'Bu uygulama sana uyar' if u.get('sen') else ('Bu uygulama size uyar' if p == 'netice' else 'Bu program size uyar')
    return (f'      <div class="grid c2 kars-kart"><div class="card kars-uyar"><h3>{uy}</h3><ul>{li(u["uyar"])}</ul></div>'
            f'<div class="card"><h3>Başka bir çözüm daha uygun</h3><ul>{li(u["uymaz"])}</ul></div></div>\n')


def dugme(p, u):
    return ('      <div class="kars-dugme">'
            f'<button class="btn primary" type="button" data-paylas="{p}.html#karsilastirma" data-baslik="{u["ad"]}" data-label="Paylaş" data-ok="Bağlantı kopyalandı">Paylaş</button>'
            '<button class="btn ghost" type="button" data-yazdir="karsilastirma">Yazdır ya da PDF kaydet</button></div>\n'
            f'      <p class="kars-baski" translate="no">{u["ad"]} · www.neticeoptik.com/{p}</p>\n')


def bolum(p, u):
    sen = u.get('sen')
    tr = ''.join('<tr><th scope="row">%s</th>%s</tr>\n' % (m, ''.join(
        f'<td{" class=" + chr(34) + "me" + chr(34) if i == 0 else ""}>{IS[c]}</td>' for i, c in enumerate(k))) for m, k in u['satir'])
    th = ''.join(f'<th scope="col">{x}</th>' for x in u['sutun'])
    lead = 'Benzer çözümlerle yan yana koyduk. Bizde olmayanları da yazdık, kararı ' + ('sen ver.' if sen else 'siz verin.')
    return f'''{BAS}
  <section class="band alt kars" id="karsilastirma">
    <div class="wrap">
      <div class="head"><h2>Benzerlerinden farkı ne?</h2><p class="lead">{lead}</p></div>
      <div class="table-wrap cmp-wrap"><table class="cmp">
<thead><tr><th scope="col">Özellik</th><th class="me" scope="col" translate="no"><img src="{u['simge']}" alt="" width="28" height="28" aria-hidden="true">{u['ad']}</th>{th}</tr></thead>
<tbody>
{tr}</tbody></table></div>
      <p class="muted cmp-note"><span class="leg"><i class="y">Var</i>Var</span><span class="leg"><i class="p">Kısmen</i>Kısmen</span><span class="leg"><i class="n">Yok</i>Yok</span></p>
      <p class="muted cmp-note">Karşılaştırma, {TARIH}’da benzer ürünlerin kendi sayfalarında yazanlara dayanır; ürünler denenmedi. “Kısmen”, bazı ürünlerde var ya da sınırlı demektir.</p>
{kartlar(p, u)}{dugme(p, u)}    </div>
  </section>
{SON}
'''


for p, u in U.items():
    yol = SITE / f'{p}.html'
    s = yol.read_text(encoding='utf-8')
    s = re.sub(r'[ \t]*' + re.escape(BAS) + r'.*?' + re.escape(SON) + r'\n?', '', s, flags=re.S)
    if u.get('ek'):  # sayfanın kendi tablosu var (<div id=karsilastirma> sayfada açılır, burada kapanır): yalnız kartlar ve düğmeler
        i = s.index('<table class="cmp">')
        j = s.index('</p>', s.index('Karşılaştırma, ' + TARIH, i)) + 5
        s = s[:j] + BAS + '\n' + kartlar(p, u) + dugme(p, u) + '      </div>\n' + SON + '\n' + s[j:]
    else:
        assert s.count(u['once']) == 1, p
        i = s.index(u['once']); i = s.rindex('\n', 0, i) + 1
        s = s[:i] + bolum(p, u) + s[i:]
    yol.write_text(s, encoding='utf-8')
    print(p)
