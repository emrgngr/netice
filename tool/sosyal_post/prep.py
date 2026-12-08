# Ekranları kopyalar, alttaki boş şeridi kırpar: python3 prep.py <dil>
import sys, os, json
from PIL import Image, ImageChops
l=sys.argv[1]; b=json.load(open('posts.json'))
def crop(src,dst):
    im=Image.open(src).convert('RGB'); w,h=im.size; ref=im.getpixel((w//2,h-1)); y=h-1
    while y>max(h*0.6, w/0.47):
        if ImageChops.difference(im.crop((0,y,w,y+1)),Image.new('RGB',(w,1),ref)).getbbox(): break
        y-=1
    os.makedirs(os.path.dirname(dst),exist_ok=True); im.crop((0,0,w,y+1)).save(dst)
for app in ['netice','sinav']:
    for p in b[app]:
        for k in p.get('fan',[])+([p['shot']] if 'shot' in p else []):
            src = f'../../build/screenshots/tel_{l}/light_{k}.png' if app=='netice' else \
                  f'../../sinav/build/ekranlar/{"" if l=="tr" else l+"/"}tel_{k}_gunduz.png'
            dst=f'shots/{l}/{app}/{k}.png'
            if os.path.exists(src): crop(src,dst)
            else: print('YOK',src)
