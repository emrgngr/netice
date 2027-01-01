/* Reklam yerinin küçük resmi ve ölçüsü: Reklam Merkezi ile sitenin reklam paneli ortak kullanır. Ekranlar yer/ içinde. */
window.YerResim = (function () {
  'use strict';
  var YER = window.ReklamYerleri || {};
  /** Yerin telefon ve bilgisayar ekranı; reklamın durduğu yer yeşil kutuyla işaretlidir. Ekran yoksa ''. */
  function ekranlar(proje, alan) {
    return ['tel', 'pc'].map(function (c) {
      var r = ((YER[proje] || {})[c] || {})[alan]; if (!r) return '';
      var y = function (x) { return Math.round(x * 1000) / 10 + '%'; }, ust = Math.max(0, Math.min(r[1], 1 - r[3]));
      return '<span class="yr yr-' + c + '"><img loading="lazy" alt="" src="yer/' + proje + '_' + c + '_' + alan.replace(/\//g, '_') + '.webp?v=' + YER.surum + '"><i style="left:' + y(r[0]) + ';top:' + y(ust) + ';width:' + y(r[2]) + ';height:' + y(r[3]) + '"></i><em>' + (c === 'tel' ? 'Telefon' : 'Bilgisayar') + '</em></span>';
    }).join('');
  }
  /** Ölçü rozeti: şeklin ölçekli çizimi, oran ve piksel. */
  function olcu(nerede, oran, en, boy) {
    return '<span class="yr-olcu"><i style="aspect-ratio:' + en + '/' + boy + ';' + (+en >= +boy ? 'width:34px' : 'height:30px') + '"></i><span>' + (nerede ? nerede + ' ' : '') + '<b>' + oran + '</b> ' + en + '×' + boy + '</span></span>';
  }
  return { ekranlar: ekranlar, olcu: olcu };
})();
