#!/bin/bash
# Üretici için varlıkları hazırlar (logo, rozetler, yazı tipleri, karekodlar). Depo kökünden: bash tool/sosyal_post/hazirla.sh
set -e
cd "$(dirname "$0")"; R=../..
mkdir -p assets
cp $R/assets/icon/netice_icon_rounded_1024.png $R/assets/fonts/PlusJakartaSans_*.ttf assets/
cp $R/assets/badges/app_store_*.svg $R/assets/badges/microsoft_*.svg assets/
python3 - <<'P'
import glob, os, qrcode
from PIL import Image
for f in glob.glob('../../assets/badges/google_play_*.png'):
    im = Image.open(f).convert('RGBA'); im.crop(im.split()[3].getbbox()).save('assets/' + os.path.basename(f)[:-4] + '_c.png')
for n, u in [('qr_netice', 'https://www.neticeoptik.com'), ('qr_sinav', 'https://www.neticeoptik.com/sinav')]:
    q = qrcode.QRCode(border=1, box_size=12); q.add_data(u); q.make(fit=True)
    q.make_image(fill_color='#0B1533', back_color='white').save(f'assets/{n}.png')
P
