import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:netice_sinav/core/content.dart';
import 'package:netice_sinav/core/kolluk_duyuru.dart';
import 'package:netice_sinav/core/kolluk_sartlar.dart';
import 'package:netice_sinav/core/mevzuat_kaynak.dart';

// Kurumların sayfalarından 2026-12-16'da alınan gerçek parçalar (kısaltılmış).
const _egmDuyuru = '''
<div class="row"><div class="col"><div class="ministry-announcements">
  <div class="announce-date"><div class="day">11</div><div class="month">Ara</div></div>
  <a class="announce-text" href="//www.egm.gov.tr/egm-merkez-ve-tasra-teskilatinda-istihdam-edilmek-uzere-iskur-araciligiyla-16-surekli-isci-alimi-noter-kurasi-hakkinda">
    EGM MERKEZ VE TAŞRA TEŞKİLATINDA İSTİHDAM EDİLMEK ÜZERE İŞKUR ARACILIĞIYLA 16 SÜREKLİ İŞÇİ ALIMI NOTER KURASI HAKKINDA<i class="icon-arrow_right"></i>
  </a></div></div></div>
<div class="row"><div class="col"><div class="ministry-announcements">
  <div class="announce-date"><div class="day">23</div><div class="month">Kas</div></div>
  <a class="announce-text" href="//www.jandarma.gov.tr/2027-yili-uzman-erbas-temini">2027 Yılı Uzman Erbaş Temini<i class="icon-arrow_right"></i></a>
</div></div></div>
<div class="row"><div class="col"><div class="ministry-announcements">
  <div class="announce-date"><div class="day">24</div><div class="month">Eyl</div></div>
  <a class="announce-text" href="//www.jandarma.gov.tr/3713-sayili-kanun">3713 sayılı Kanunun Geçici 20’nci Maddesi Kapsamında Başvuru Aşamaları</a>
</div></div></div>''';

const _egmHaber = '''
<div class="card-stretch"> <a class="card news-card-horizontal" href="//www.egm.gov.tr/27092026-tarihli-basin-aciklamasi">
<div class="card-img"><img class="card-img-top lazy" src="/x.jpg" alt="27.09.2026 Tarihli Basın Açıklaması" title="27.09.2026 Tarihli Basın Açıklaması" /></div>
<div class="card-body"><i class="icon-arrow_right"></i><h6 class="card-subtitle"><span class="cardDate">27.09.2026</span></h6>
<h5 class="card-title">27.09.2026 Tarihli Basın Açıklaması</h5><p class="card-text"></p></div></a></div>
<div class="card-stretch"> <a class="card news-card-horizontal" href="//www.egm.gov.tr/turk-polis-teskilati-anitkabirde1">
<div class="card-body"><h6 class="card-subtitle"><span class="cardDate">06.11.2026</span></h6>
<h5 class="card-title">Türk Polis Teşkilatı Anıtkabir&#8217;de</h5></div></a></div>''';

const _msb = '''
<div onclick="javascript: window.location.href='/AnaSayfa/DuyuruDetay/?id=2ad7fa26-4e94-41c5-9022-364c51fd3db8';" class="item cal">
<div class="home-first-block--item"><h3>HAVA KUVVETLERİ KOMUTANLIĞINA 2026 YILI PİLOT SINIFI MUVAZZAF SUBAY ADAYI TEMİNİ <br> <p id="sayac"></p></h3>
<p>HAVA KUVVETLERİ KOMUTANLIĞINA EN AZ D&#214;RT YIL S&#220;RELİ FAK&#220;LTE MEZUNU PİLOT ADAYI TEMİNİ</p><p class="date">14.12.2026</p></div></div>
<div onclick="javascript: window.location.href = '/AnaSayfa/DuyuruDetay/?id=7baba9fc-6a9d-4270-8bd1-b0389db39101';" class="item cal">
<div class="home-first-calendar--item"><div class="item--cal"><p class="top-line"><span>Aralık </span></p><p class="date">10</p><p class="day">Perşembe</p></div>
<div class="item--exp"><h3>2026 YILI DENİZ SINIFI MUVAZZAF SUBAY ADAYI TEMİNİ YAZILI SINAVI SONU&#199; DUYURUSU</h3><p class="date">10.12.2026</p></div></div></div>
<a href="/Anasayfa/IcerikWeb/MDS02">Dilekçe örneğine ulaşmak için tıklayınız.</a>''';

const _cte = '''
<tr> <td> <a href='/Home/SayfaDetay/2027-yili-universite-ogrencileri-staj-basvurulari30112026122523'> 2027 Yılı &#220;niversite &#214;ğrencileri Staj Başvuruları</a> </td> <td>27.11.2026</td> </tr>
<tr> <td> <a href='/Home/SayfaDetay/334-sozlesmeli-personel-yerlestirme-sonuclarina-iliskin-duyuru19112026033155'> 334 S&#246;zleşmeli Personel Yerleştirme Sonu&#231;larına İlişkin Duyuru</a> </td> <td>19.11.2026</td> </tr>''';

const _kkk = '''
<div class="tum-duyurular-item"><div class="teskilat-semasi-img"><img src="//www.kkk.tsk.tr/img/amblem.png" alt="Amblem" /></div>
<div class="tum-duyurular-item-info"><small>&nbsp;</small><p>Tracia-2026 Tatbikatı Basın Duyurusu</p><hr><small>09.11.2026</small></div>
<a title="Tracia-2026 Tatbikatı Basın Duyurusu" href="//www.kkk.tsk.tr/default/basinduyuru/tracia2026.aspx"></a></div>''';

String get _pa => jsonEncode({
      'sonuc': 'success',
      'data': jsonEncode(jsonEncode([
        {
          'HaberID': 14353,
          'HaberTarihi': '2026-12-14T00:00:00',
          'HaberBaslik': '2026 Yılı 1416 Bursları Başvuru ve Tercih Kılavuzu',
          'HaberIcerik': 'Mill&icirc; Eğitim Bakanlığı Y&uuml;ksek&ouml;ğretim ve Yurt Dışı Eğitim Genel M&uuml;d&uuml;rl&uuml;ğ&uuml; tarafından y&uuml;r&uuml;t&uuml;len 1416 Bursları kapsamında 2026 yılı başvuruları başlamıştır.',
          'HaberSeo': '2026-yili-1416-burslari-basvuru-ve-tercih-kilavuzu',
        },
      ])),
    });

const _osym = '''<section></section><script type="application/json" id="sliderSayfaData">
[{"baslik":"2026-DUS 2. D\\u00F6nem: Tercihlerin Al\\u0131nmas\\u0131","tarih":"11.12.2026","link":"2026-dus-2-donem-tercihlerin-alinmasi"},
{"baslik":"2027-MS\\u00DC: Ba\\u015Fvurular\\u0131n Al\\u0131nmas\\u0131","tarih":"10.12.2026","link":"2027-msu-basvurularin-alinmasi"}]
</script>''';

void main() {
  final cfg = KollukDuyurular.yapilandirmaOku(jsonDecode(File('assets/kolluk_duyuru/kaynaklar.json').readAsStringSync()) as Map);
  DuyuruKaynak k(String id) => cfg.kaynaklar.firstWhere((x) => x.id == id);
  final simdi = DateTime(2026, 12, 16, 8);

  test('kaynak listesi: tekil kimlik, https, bilinen kurum, geçerli desen', () {
    expect(cfg.kaynaklar.length, greaterThanOrEqualTo(15));
    expect(cfg.kaynaklar.map((e) => e.id).toSet().length, cfg.kaynaklar.length);
    for (final x in cfg.kaynaklar) {
      expect(x.url, startsWith('https://'), reason: x.id);
      expect(cfg.kurumlar.containsKey(x.kurum), isTrue, reason: x.id);
      expect(['blok', 'json', 'gomulu'], contains(x.bicim), reason: x.id);
      for (final a in ['blok', 'json', 'dahil', 'haric']) {
        if (x.s(a) != null) RegExp(x.s(a)!); // geçersizse hata verir
      }
    }
    for (final ku in cfg.kurumlar.values) {
      expect(ku.ad, isNot(contains('POMEM')));
    }
  });

  test('EGM/Jandarma duyuruları: başlık, tarih (yılsız gün-ay), tam adres', () {
    final l = ayristir(k('egm_duyuru'), _egmDuyuru, simdi: simdi);
    expect(l.length, 3);
    expect(l[0].baslik, startsWith('EGM MERKEZ VE TAŞRA'));
    expect(l[0].tarih, DateTime(2026, 12, 11));
    expect(l[0].url, startsWith('https://www.egm.gov.tr/egm-merkez'));
    // Başlıktaki yıl ve kanun numarası tarih sanılmaz.
    expect(l[1].baslik, '2027 Yılı Uzman Erbaş Temini');
    expect(l[1].tarih, DateTime(2026, 11, 23));
    expect(l[2].tarih, DateTime(2026, 9, 24));
    expect(l[1].etiket, DuyuruEtiket.ilan);
  });

  test('EGM haber kartları: başlık h5\'ten, tarih kart tarihinden', () {
    final l = ayristir(k('egm_haber'), _egmHaber, simdi: simdi);
    expect(l.map((e) => e.baslik), ['27.09.2026 Tarihli Basın Açıklaması', 'Türk Polis Teşkilatı Anıtkabir’de']);
    expect(l[0].tarih, DateTime(2026, 9, 27));
    expect(l[1].tarih, DateTime(2026, 11, 6));
    expect(l[1].etiket, DuyuruEtiket.haber);
  });

  test('MSB Personel Temin: onclick bağlantısı, özet, sonuç etiketi', () {
    final l = ayristir(k('msb_temin'), _msb, simdi: simdi);
    expect(l.length, 2);
    expect(l[0].url, 'https://personeltemin.msb.gov.tr/AnaSayfa/DuyuruDetay/?id=2ad7fa26-4e94-41c5-9022-364c51fd3db8');
    expect(l[0].tarih, DateTime(2026, 12, 14));
    expect(l[0].ozet, contains('DÖRT YIL SÜRELİ'));
    expect(l[1].baslik, contains('SONUÇ DUYURUSU'));
    expect(l[1].etiket, DuyuruEtiket.sonuc);
    expect(l[1].tarih, DateTime(2026, 12, 10));
  });

  test('CTE tablosu ve Kara Kuvvetleri (başlık title niteliğinden)', () {
    final c = ayristir(k('cte_duyuru'), _cte, simdi: simdi);
    expect(c.length, 2);
    expect(c[0].baslik, '2027 Yılı Üniversite Öğrencileri Staj Başvuruları');
    expect(c[0].tarih, DateTime(2026, 11, 27));
    final kk = ayristir(k('kkk_duyuru'), _kkk, simdi: simdi);
    expect(kk.single.baslik, 'Tracia-2026 Tatbikatı Basın Duyurusu');
    expect(kk.single.tarih, DateTime(2026, 11, 9));
    expect(kk.single.url, startsWith('https://www.kkk.tsk.tr/'));
  });

  test('Polis Akademisi JSON (iç içe dizge) ve ÖSYM gömülü JSON + süzgeç', () {
    final p = ayristir(k('pa_duyuru'), _pa, simdi: simdi);
    expect(p.single.baslik, '2026 Yılı 1416 Bursları Başvuru ve Tercih Kılavuzu');
    expect(p.single.url, 'https://www.pa.edu.tr/duyuru/2026-yili-1416-burslari-basvuru-ve-tercih-kilavuzu');
    expect(p.single.tarih, DateTime(2026, 12, 14));
    expect(p.single.ozet, startsWith('Millî Eğitim Bakanlığı Yükseköğretim'));
    final o = ayristir(k('osym'), _osym, simdi: simdi);
    expect(o.map((e) => e.baslik), ['2027-MSÜ: Başvuruların Alınması'], reason: 'DUS kolluk süzgecine takılmalı');
    expect(o.single.url, 'https://www.osym.gov.tr/2027-msu-basvurularin-alinmasi');
  });

  test('bozuk sayfa hata vermez, boş döner', () {
    expect(ayristir(k('pa_duyuru'), '<html>bakım</html>'), isEmpty);
    expect(ayristir(k('egm_duyuru'), ''), isEmpty);
  });

  test('tarih bulucu', () {
    expect(tarihBul('2.12.2026', simdi: simdi), DateTime(2026, 12, 2));
    expect(tarihBul('Aralık 10 Perşembe', simdi: simdi), DateTime(2026, 12, 10));
    expect(tarihBul('28 Ara', simdi: simdi), DateTime(2025, 12, 28), reason: 'ileride kalan yılsız tarih geçen yıldır');
    expect(tarihBul('2026-12-14T00:00:00', simdi: simdi), DateTime(2026, 12, 14));
    expect(tarihBul('tarih yok'), isNull);
  });

  test('sınav şartları: her kolluk sınavında var, dayanaklar gerçek kanun, POMEM yok', () {
    final kutuphane = {
      for (final m in (jsonDecode(utf8.decode(gzip.decode(File('assets/kolluk_kutuphane/kutuphane.json.gz').readAsBytesSync())))['mevzuat'] as List)) m['id'],
    };
    final kolluk = [for (final e in Content.exams) if (e.group == 'Güvenlik') e.id];
    for (final id in kolluk) {
      expect(sinavSartlari(id), isNotNull, reason: id);
    }
    for (final s in kollukSartlari) {
      expect(kolluk, contains(s.sinav));
      expect(s.basvuruUrl, startsWith('https://'));
      RegExp(s.anahtar);
      for (final g in s.gruplar) {
        for (final m in g.maddeler) {
          expect(kanun(m.kanun), isNotNull, reason: '${s.sinav}: ${m.kanun}');
          expect(kutuphane, contains('km_${m.kanun}'), reason: 'kütüphanede açılmalı');
          expect(m.madde, startsWith('m. '));
        }
      }
      final hepsi = [s.not, s.basvuruAd, for (final g in s.gruplar) ...[g.baslik, for (final m in g.maddeler) m.metin]].join(' ');
      expect(hepsi.toUpperCase(), isNot(contains('POMEM')));
    }
  });

  test('ilan eşleştirme: bekçi, MSÜ ve uzman erbaş ilanları doğru sınava', () {
    Duyuru d(String b, String ku) => Duyuru(url: 'https://x/$b', kaynak: 'x', kurum: ku, tur: 'duyuru', baslik: b, ilk: simdi);
    expect(duyurununSinavlari(d('2026 Yılı Çarşı ve Mahalle Bekçisi Alımı', 'egm')), contains('guv_bekci'));
    expect(duyurununSinavlari(d('2027-MSÜ: Başvuruların Alınması', 'osym')), contains('guv_msu'));
    expect(duyurununSinavlari(d('KARA KUVVETLERİ KOMUTANLIĞI 2026/5 DÖNEM UZMAN ERBAŞ TEMİNİ', 'msb')), contains('guv_uzman_cavus'));
    expect(duyurununSinavlari(d('İçişleri Bakanı ziyareti', 'egm')), isEmpty);
  });
}
