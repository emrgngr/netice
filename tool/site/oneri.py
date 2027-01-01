#!/usr/bin/env python3
"""Öneri ve sorun formu (web-sitesi/oneri.html) ile ürün sayfalarındaki "sizinle geliştiriyoruz" daveti.

Kalıcı adres: https://www.neticeoptik.com/oneri#<program>-<sürüm> (programların içindeki karekod bunu açar).
Ürün ve sürüm # sonrasından doldurulur, sunucuya gitmez; bozuk değerde form boş gelir. # sonrası "sinav",
sürüm sayfasındaki gibi Netice optik sınav programıdır; Netice Sınav (aday uygulaması) "sinavuyg" yazılır.
İletiler sunucu/reklam-sayac içindeki /oneri ucuna gider, yönetim panelinde (Öneriler) okunur.
Kullanım: python3 tool/site/oneri.py && python3 tool/site/menu.py web-sitesi
"""
import re

from surumler import SITE, kabuk

URUN = [('netice', 'Netice'), ('sinavuyg', 'Netice Sınav'), ('kolluk', 'Netice Kolluk'), ('kitabe', 'Netice Kitabe'),
        ('kunye', 'Netice Künye'), ('mihman', 'Netice Mihman'), ('nizam', 'Netice Nizam'), ('ekip', 'Netice Ekip'),
        ('berrak', 'Netice Berrak')]
SAYFA = {'netice': 'netice.html', 'sinavuyg': 'sinav.html', 'kolluk': 'netice-kolluk.html'}
UYGULAMA = {'netice', 'sinavuyg', 'kolluk'}

FORM = '''<main class="kurum oneri">
  <section class="band on-ust">
    <div class="wrap">
      <h1>Öneri ya da sorun yazın</h1>
      <p class="lead">Hangi yönümüzü geliştirmemizi istersiniz? Her iletiyi okuyoruz, uygun olanları sonraki güncellemelere ekliyoruz.</p>
      <form class="yf" id="oneri" novalidate>
        <div class="on-secim" role="group" aria-label="Konu">
          <label><input type="radio" name="tur" value="oneri" checked> <span>Öneri</span></label>
          <label><input type="radio" name="tur" value="sorun"> <span>Sorun</span></label>
        </div>
        <div class="yf-iki">
          <div><label for="on-urun"><span>Ürün</span></label>
            <select id="on-urun" name="urun" required translate="no"><option value="">—</option>SECENEK</select></div>
          <div><label for="on-surum"><span>Sürüm (isteğe bağlı)</span></label>
            <input id="on-surum" type="text" name="surum" maxlength="20" inputmode="decimal" autocomplete="off" dir="ltr"></div>
        </div>
        <label for="on-metin"><span>İletiniz</span></label>
        <textarea id="on-metin" name="metin" maxlength="2000" required aria-describedby="on-not"></textarea>
        <p class="on-not" id="on-not">Öğrenci ya da personel bilgisi yazmayın.</p>
        <label for="on-eposta"><span>E-posta (isteğe bağlı)</span></label>
        <input id="on-eposta" type="email" name="eposta" maxlength="120" autocomplete="email" dir="ltr">
        <p class="yf-kucuk">E-posta adresinizi yalnız size yanıt vermek için kullanırız.</p>
        <label class="yf-tuzak" aria-hidden="true">Web<input type="text" name="web" tabindex="-1" autocomplete="off"></label>
        <p class="yf-hata" role="alert"></p>
        <div class="row"><button class="btn primary" type="submit">Gönder</button></div>
        <p class="yf-kucuk"><a href="gizlilik.html#oneriler">İletiniz nasıl saklanır?</a></p>
        <div id="on-metinler" hidden>
          <span data-k="urun">Lütfen ürünü seçin.</span>
          <span data-k="metin">İletiniz en az 10 karakter olmalı.</span>
          <span data-k="eposta">E-posta adresini denetleyin ya da boş bırakın.</span>
          <span data-k="limit">Bugün çok sayıda ileti geldi. Lütfen yarın yeniden deneyin.</span>
          <span data-k="genel">Gönderilemedi. Biraz sonra yeniden deneyin ya da info@neticeoptik.com adresine yazın.</span>
        </div>
      </form>
      <div class="yf-tamam" id="on-tamam" role="status" tabindex="-1" hidden>
        <h2>Teşekkür ederiz!</h2>
        <p>İletiniz bize ulaştı.</p>
      </div>
    </div>
  </section>
</main>
<script>
(function () {
  'use strict';
  var UC = 'https://netice-reklam-sayac.bilgi-7ff.workers.dev/oneri';
  var f = document.getElementById('oneri'), hata = f.querySelector('.yf-hata');
  function yazi(k) { return (f.querySelector('[data-k="' + k + '"]') || f.querySelector('[data-k="genel"]')).textContent; }
  function doldur() {
    var m = /^#(netice|sinavuyg|sinav|kolluk|kitabe|kunye|mihman|nizam|ekip|berrak)(?:-(sorun|\\d{1,4}(?:\\.\\d{1,4}){1,3}))?$/.exec(location.hash);
    if (!m) return;
    f.urun.value = m[1] === 'sinav' ? 'netice' : m[1];
    if (m[2] === 'sorun') f.tur.value = 'sorun'; else if (m[2]) f.surum.value = m[2];
  }
  doldur();
  addEventListener('hashchange', doldur);
  f.addEventListener('submit', function (e) {
    e.preventDefault();
    var v = { tur: f.tur.value, urun: f.urun.value, surum: f.surum.value.trim(), metin: f.metin.value.trim(), eposta: f.eposta.value.trim(),
      dil: (document.documentElement.lang || 'tr').slice(0, 2), web: f.web.value };
    var k = !v.urun ? 'urun' : v.metin.length < 10 ? 'metin' : v.eposta && !/^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$/.test(v.eposta) ? 'eposta' : '';
    hata.textContent = k ? yazi(k) : '';
    if (k) { f[k].focus(); return; }
    var b = f.querySelector('[type="submit"]'); b.disabled = true;
    fetch(UC, { method: 'POST', headers: { 'content-type': 'application/json', 'x-netice-app': 'netice-app-1' }, body: JSON.stringify(v) })
      .then(function (r) { if (r.ok) return; return r.json().catch(function () { return {}; }).then(function (j) { throw new Error(j.error); }); })
      .then(function () { var t = document.getElementById('on-tamam'); f.hidden = true; t.hidden = false; t.focus(); })
      .catch(function (h) { hata.textContent = yazi(h.message === 'limit' ? 'limit' : 'genel'); })
      .then(function () { b.disabled = false; });
  });
})();
</script>'''


def davet(kod):
    ne = 'uygulamayı' if kod in UYGULAMA else 'programı'
    ozel = 'Kişisel bilgi yazmayın.' if kod == 'berrak' else 'Öğrenci bilgisi yazmayın.' if kod in UYGULAMA else 'Öğrenci ya da personel bilgisi yazmayın.'
    return f'''  <!-- davet -->
  <section class="band davet" id="oneri">
    <div class="wrap">
      <div class="davet-kart">
        <div><h2>Bu {ne} sizinle geliştiriyoruz</h2>
          <p>Hangi yönünü geliştirmemizi istersiniz? İşinizi kolaylaştıracak bir özellik ya da karşılaştığınız bir aksaklık varsa bize yazın. Her öneriyi okuyor, uygun olanları sonraki güncellemelere ekliyoruz.</p>
          <p class="muted">{ozel}</p></div>
        <div class="row"><a class="btn primary" href="oneri.html#{kod}">Öneri gönder</a><a class="btn ghost" href="oneri.html#{kod}-sorun">Sorun bildir</a></div>
      </div>
    </div>
  </section>
  <!-- /davet -->
'''


def main():
    kabuk('oneri.html', 'Öneri ya da sorun yazın | Netice',
          'Netice uygulamaları ve kurum programları için önerinizi ya da karşılaştığınız sorunu yazın.',
          FORM.replace('SECENEK', ''.join(f'<option value="{k}">{a}</option>' for k, a in URUN)))
    for kod, _ in URUN:
        yol = SITE / SAYFA.get(kod, kod + '.html')
        s = re.sub(r'  <!-- davet -->.*?<!-- /davet -->\n', '', yol.read_text(encoding='utf-8'), flags=re.S)
        # Kurum sayfasında iletişim bandından önce, uygulama sayfasında sayfanın sonunda durur.
        yer = s.rindex('</main>') if kod in UYGULAMA else s.rindex('  <section class="band dark ku-son')
        yol.write_text(s[:yer] + davet(kod) + s[yer:], encoding='utf-8')
    print('oneri.html ve', len(URUN), 'ürün sayfası')


if __name__ == '__main__':
    main()
