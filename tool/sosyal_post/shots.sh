#!/bin/bash
# Her dilde ekran görüntüleri: bash tool/sosyal_post/shots.sh [dil ...]
H=$(cd "$(dirname "$0")" && pwd); R=$H/../..
ONLY=okut,yeni_sinav,sonuclar,analiz,formlar,kutuphane_1,kitapcik,yz_not,veli,kazanim,sube_karsilastirma,yarisma,ekrandan_sinav,wifi,donem,kurum,tanitim,ana_sayfa
for l in ${@:-tr en de es fr ar zh ja ko hi ru pt it id az}; do
  (cd $R && flutter test tool/masaustu_tum_sayfalar_test.dart --dart-define=PHONE=true --dart-define=NOSCROLL=true --dart-define=LANG_SHOT=$l --dart-define=ONLY=$ONLY > /tmp/n_$l.log 2>&1); echo "netice $l $?"
  (cd $R/sinav && flutter test tool/ekranlar_test.dart $([ $l != tr ] && echo --dart-define=DIL=$l) > /tmp/s_$l.log 2>&1); echo "sinav $l $?"
done
