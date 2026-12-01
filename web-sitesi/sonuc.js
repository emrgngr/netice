// Sonuçlarım: sunucusuz sonuç sayfası.
// Sonuç, bağlantının # kısmında şifreli durur (tarayıcı # sonrasını sunucuya
// göndermez). Öğrencinin yazdığı anahtarla bu cihazda çözülür. Biçim:
// lib/core/results_link.dart (sürüm 1).
(function () {
  'use strict';
  var $ = function (id) { return document.getElementById(id); };
  var M = {};
  document.querySelectorAll('#metinler [data-m]').forEach(function (e) { M[e.getAttribute('data-m')] = e.textContent.trim(); });
  function t(k, a) { var s = M[k] || k; return a === undefined ? s : s.replace('{0}', a); }
  var dil = (document.documentElement.lang || 'tr');
  var KAYIT = 'netice-sonuclarim';

  function b64(s) {
    s = s.replace(/-/g, '+').replace(/_/g, '/');
    while (s.length % 4) s += '=';
    var bin = atob(s), out = new Uint8Array(bin.length);
    for (var i = 0; i < bin.length; i++) out[i] = bin.charCodeAt(i);
    return out;
  }
  function parcala(baglanti) {
    var s = (baglanti || '').trim();
    var h = s.indexOf('#');
    if (h >= 0) s = s.slice(h + 1);
    s = s.replace(/\s/g, '');
    if (!/^[A-Za-z0-9_-]+$/.test(s)) return null;
    var b;
    try { b = b64(s); } catch (e) { return null; }
    if (b.length < 50 || b[0] !== 1) return null;
    var tur = String.fromCharCode(b[1]);
    if ('pntks'.indexOf(tur) < 0) return null;
    var gun = b[2] << 8 | b[3];
    return {
      ham: s, b: b, tur: tur,
      son: gun ? new Date(Date.UTC(2020, 0, 1) + gun * 864e5) : null,
      tekrar: (b[4] << 8 | b[5]) * 1000,
    };
  }
  function tarih(d) {
    try { return d.toLocaleDateString(dil, { timeZone: 'UTC', day: 'numeric', month: 'long', year: 'numeric' }); }
    catch (e) { return d.toISOString().slice(0, 10); }
  }
  function doldu(v) {
    if (!v.son) return false;
    var bugun = new Date(); bugun = Date.UTC(bugun.getUTCFullYear(), bugun.getUTCMonth(), bugun.getUTCDate());
    return bugun > v.son.getTime();
  }
  function sade(s) { return s.replace(/[\s\-.]/g, '').toUpperCase(); }

  // Okul numarası: listede başında sıfırlarla yazılmış olabilir; karekod
  // sıfırsız numarayla şifrelenir. Önce sıfırsız, sonra yazıldığı gibi denenir
  // (lib/core/results_link.dart secretCandidates ile aynı).
  function adaylar(v, anahtar) {
    var n = sade(anahtar);
    if (v.tur !== 'n' || !/^\d+$/.test(n)) return [n];
    var z = n.replace(/^0+(?=\d)/, '');
    return z === n ? [n] : [z, n];
  }

  async function coz(v, anahtar) {
    var liste = adaylar(v, anahtar), son;
    for (var i = 0; i < liste.length; i++) {
      try { return await cozBir(v, liste[i]); } catch (e) { son = e; }
    }
    throw son;
  }

  async function cozBir(v, anahtar) {
    var enc = new TextEncoder();
    var ham = await crypto.subtle.importKey('raw', enc.encode(anahtar), 'PBKDF2', false, ['deriveKey']);
    var key = await crypto.subtle.deriveKey(
      { name: 'PBKDF2', salt: v.b.slice(6, 22), iterations: v.tekrar, hash: 'SHA-256' },
      ham, { name: 'AES-GCM', length: 256 }, false, ['decrypt']);
    var acik = await crypto.subtle.decrypt(
      { name: 'AES-GCM', iv: v.b.slice(22, 34), additionalData: v.b.slice(0, 6) }, key, v.b.slice(34));
    var akis = new Blob([acik]).stream().pipeThrough(new DecompressionStream('deflate'));
    return JSON.parse(await new Response(akis).text());
  }

  // ---------------------------------------------------------------- görünüm
  function sayi(x) {
    if (typeof x !== 'number') return x;
    return x.toLocaleString(dil, { maximumFractionDigits: 2 });
  }
  function kutucuk(deger, ad) {
    var d = document.createElement('div'); d.className = 'kutucuk';
    var b = document.createElement('b'); b.textContent = deger;
    var s = document.createElement('span'); s.textContent = ad;
    d.append(b, s); return d;
  }
  function goster(p) {
    $('k-kurum').textContent = [p.i, p.c].filter(Boolean).join(' · ');
    $('k-ad').textContent = p.n || '';
    $('k-ad').hidden = !p.n;
    var tar = p.d ? tarih(new Date(p.d + 'T00:00:00Z')) : '';
    $('k-sinav').textContent = [p.s, tar].filter(Boolean).join(' · ');
    if (typeof p.p === 'number') {
      $('k-puan-kutu').hidden = false;
      $('k-puan').textContent = sayi(p.p);
      $('k-puan-alt').textContent = t('puan') + (p.m ? ' / ' + sayi(p.m) : '');
    } else $('k-puan-kutu').hidden = true;
    var kut = $('k-kutular'); kut.innerHTML = '';
    if (p.lv) kut.append(kutucuk(p.lv, t('duzey')));
    if (p.dyb) { kut.append(kutucuk(p.dyb[0], t('dogru')), kutucuk(p.dyb[1], t('yanlis2')), kutucuk(p.dyb[2], t('bos'))); }
    if (typeof p.nt === 'number') kut.append(kutucuk(sayi(p.nt), t('net')));
    if (typeof p.wp === 'number') kut.append(kutucuk(sayi(p.wp), t('agirlikli')));
    if (p.r) kut.append(kutucuk(p.r + (p.rn ? ' / ' + p.rn : ''), t('sira')));
    if (typeof p.av === 'number') kut.append(kutucuk(sayi(p.av), t('ort')));
    kut.hidden = !kut.children.length;

    var tb = document.querySelector('#k-dersler tbody'); tb.innerHTML = '';
    (p.ds || []).forEach(function (r) {
      var tr = document.createElement('tr');
      r.forEach(function (h, i) { var td = document.createElement('td'); td.textContent = i ? sayi(h) : h; tr.append(td); });
      tb.append(tr);
    });
    $('k-dersler-bolum').hidden = !(p.ds && p.ds.length);

    var kz = $('k-kazanim'); kz.innerHTML = '';
    (p.k || []).forEach(function (r) {
      var d = document.createElement('div'); d.className = 'kazanim';
      var a = document.createElement('span'); a.className = 'ad'; a.textContent = r[0];
      var c = document.createElement('span'); c.className = 'cubuk';
      var i = document.createElement('i'); i.style.width = Math.max(0, Math.min(100, r[1])) + '%'; c.append(i);
      var y = document.createElement('b'); y.textContent = '%' + r[1];
      if (dil !== 'tr' && dil !== 'az') y.textContent = r[1] + '%';
      d.append(a, c, y); kz.append(d);
    });
    $('k-kazanim-bolum').hidden = !(p.k && p.k.length);

    var sq = $('k-sorular'); sq.innerHTML = '';
    var harf = { '+': ['d', '✓'], '-': ['y', '✗'], '0': ['b', '–'], 'x': ['x', '×'] };
    (p.q || '').split('').forEach(function (ch, i) {
      var h = harf[ch] || harf['0'];
      var s = document.createElement('span'); s.className = 'soru ' + h[0];
      s.title = t('soru', i + 1);
      var k = document.createElement('small'); k.textContent = i + 1;
      s.append(k, document.createTextNode(h[1]));
      sq.append(s);
    });
    $('k-soru-bolum').hidden = !p.q;

    $('k-not').textContent = p.msg || '';
    $('k-not-bolum').hidden = !p.msg;
    $('kart').hidden = false;
    $('anahtar-form').hidden = true;
    $('yapistir').hidden = true;
    $('giris').hidden = true;
  }

  // ---------------------------------------------------------------- kayıt
  function kayitlar() {
    try { return JSON.parse(localStorage.getItem(KAYIT) || '[]'); } catch (e) { return []; }
  }
  function kaydet(liste) {
    try { localStorage.setItem(KAYIT, JSON.stringify(liste)); } catch (e) { /* özel pencere */ }
  }
  function kayitliCiz() {
    var liste = kayitlar().filter(function (k) { var v = parcala(k.l); return v && !doldu(v); });
    kaydet(liste);
    var ul = $('kayitli-liste'); ul.innerHTML = '';
    liste.forEach(function (k, i) {
      var li = document.createElement('li');
      var a = document.createElement('a'); a.href = '#' + k.l; a.textContent = k.ad;
      a.addEventListener('click', function (e) { e.preventDefault(); ac(k.l, k.a); });
      var b = document.createElement('button'); b.type = 'button'; b.textContent = t('sil');
      b.addEventListener('click', function () { var l = kayitlar(); l.splice(i, 1); kaydet(l); kayitliCiz(); });
      li.append(a, b); ul.append(li);
    });
    $('kayitli').hidden = !liste.length;
  }
  $('kayitli-sil').addEventListener('click', function () { kaydet([]); kayitliCiz(); });

  // ---------------------------------------------------------------- akış
  var simdiki = null, deneme = 0, bekleSon = 0;

  function hata(m) { $('hata').textContent = m; $('hata').hidden = !m; }

  function hazirla(baglanti) {
    var v = parcala(baglanti);
    hata('');
    if (!v) { $('yapistir').hidden = false; if (baglanti) { $('anahtar-form').hidden = false; $('anahtar').disabled = true; $('ac').disabled = true; hata(t('bozuk')); } return; }
    simdiki = v;
    $('yapistir').hidden = true;
    $('anahtar-form').hidden = false;
    $('anahtar-etiket').textContent = t(v.tur);
    var a = $('anahtar');
    a.value = '';
    a.inputMode = (v.tur === 'p' || v.tur === 't' || v.tur === 'k') ? 'numeric' : 'text';
    a.maxLength = v.tur === 'p' ? 7 : (v.tur === 't' || v.tur === 'k') ? 4 : 64;
    $('sure').textContent = v.son ? t('son', tarih(v.son)) : t('suresiz');
    if (doldu(v)) { a.disabled = true; $('ac').disabled = true; hata(t('doldu', tarih(v.son))); return; }
    a.disabled = false; $('ac').disabled = false;
    if (!window.crypto || !crypto.subtle || typeof DecompressionStream === 'undefined') {
      a.disabled = true; $('ac').disabled = true; hata(t('eski')); return;
    }
    try { a.focus(); } catch (e) { /* */ }
  }

  async function ac(baglanti, anahtar) {
    var v = parcala(baglanti);
    if (!v || doldu(v)) { hazirla(baglanti); return; }
    try { goster(await coz(v, anahtar)); } catch (e) { hazirla(baglanti); }
  }

  $('anahtar-form').addEventListener('submit', async function (e) {
    e.preventDefault();
    if (!simdiki) return;
    var kalan = Math.ceil((bekleSon - Date.now()) / 1000);
    if (kalan > 0) { hata(t('bekle', kalan)); return; }
    var anahtar = $('anahtar').value;
    if (!sade(anahtar)) return;
    $('ac').disabled = true; hata(t('aciliyor'));
    try {
      var p = await coz(simdiki, anahtar);
      deneme = 0; hata('');
      if ($('hatirla').checked) {
        var l = kayitlar().filter(function (k) { return k.l !== simdiki.ham; });
        l.unshift({ l: simdiki.ham, a: anahtar, ad: [p.n, p.s].filter(Boolean).join(' · ') });
        kaydet(l.slice(0, 30));
      }
      goster(p);
      kayitliCiz();
    } catch (err) {
      deneme++;
      // Yanlış denemelerde giderek uzayan bekleme (yalnız bu sayfada).
      if (deneme >= 5) bekleSon = Date.now() + Math.min(300, 15 * Math.pow(2, deneme - 5)) * 1000;
      hata(t('yanlis'));
    } finally { $('ac').disabled = false; }
  });

  $('baglanti-ac').addEventListener('click', function () {
    var v = $('baglanti').value.trim();
    var p = parcala(v);
    if (!p) { hata(t('bozuk')); $('anahtar-form').hidden = false; return; }
    history.replaceState(null, '', '#' + p.ham);
    hazirla(p.ham);
  });
  $('yazdir').addEventListener('click', function () { window.print(); });
  $('kapat').addEventListener('click', function () {
    $('kart').hidden = true; $('giris').hidden = false;
    history.replaceState(null, '', location.pathname);
    simdiki = null; hazirla('');
  });
  window.addEventListener('hashchange', function () { $('kart').hidden = true; hazirla(location.hash); });

  hazirla(location.hash.length > 1 ? location.hash : '');
  kayitliCiz();
})();
