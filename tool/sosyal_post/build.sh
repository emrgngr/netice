#!/bin/bash
# Tüm dilleri üretir ve JPG olarak proje klasörüne koyar: ./build.sh [dil ...]
cd "$(dirname "$0")"
D=/mnt/project-files/netice/sosyal-post
LANGS=${@:-tr en de es fr ar zh ja ko hi ru pt it id az}
for l in $LANGS; do
  python3 prep.py $l | grep -v "^$" | head -3
  for app in ${APPS:-netice sinav}; do
    rm -rf out/$l/$app; node gen.js $app $l out/$l/$app
    dst=$D/$([ $app = sinav ] && echo netice-sinav || echo netice)/$l
    python3 - "$l" "$app" "$dst" <<'P'
import sys,glob,os
from PIL import Image
l,app,dst=sys.argv[1:]
for f in glob.glob(f'out/{l}/{app}/*/*.png'):
    fmt=f.split('/')[-2]; o=os.path.join(dst,fmt,os.path.basename(f)[:-4]+'.jpg'); os.makedirs(os.path.dirname(o),exist_ok=True)
    Image.open(f).convert('RGB').save(o,quality=88,optimize=True,progressive=True)
P
  done
  echo "bitti $l"
done
