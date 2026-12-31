"""Bütün uygulama simgelerini kaynak_simge.png'den (1024, köşeleri yuvarlak) üretir."""
import glob, os
from PIL import Image
here = os.path.dirname(os.path.abspath(__file__)); root = os.path.join(here, '..', '..')
src = Image.open(os.path.join(here, 'kaynak_simge.png')).convert('RGBA')
square = Image.open(os.path.join(here, 'kaynak_kare.png')).convert('RGB')
adaptive = Image.open(os.path.join(here, 'kaynak_uyarlanabilir.png')).convert('RGB')
def save(im, path):
    os.makedirs(os.path.dirname(path), exist_ok=True); im.save(path)
for f in glob.glob(root + '/ios/Runner/Assets.xcassets/AppIcon.appiconset/*.png'):
    s = Image.open(f).size; save(square.resize(s, Image.LANCZOS), f)
for f in glob.glob(root + '/macos/Runner/Assets.xcassets/AppIcon.appiconset/*.png'):
    s = Image.open(f).size[0]; im = Image.new('RGBA', (1024, 1024)); im.paste(src.resize((824, 824), Image.LANCZOS), (100, 100))
    save(im.resize((s, s), Image.LANCZOS), f)
res = root + '/android/app/src/main/res/'
for d, s in dict(mdpi=48, hdpi=72, xhdpi=96, xxhdpi=144, xxxhdpi=192).items():
    save(src.resize((s, s), Image.LANCZOS), f'{res}mipmap-{d}/ic_launcher.png')
    # Uyarlanabilir simge: 108 birimin ortadaki 72'si görünür.
    a = s * 108 // 48
    save(adaptive.resize((a, a), Image.LANCZOS), f'{res}mipmap-{d}/ic_launcher_bg.png')
os.makedirs(res + 'mipmap-anydpi-v26', exist_ok=True)
open(res + 'mipmap-anydpi-v26/ic_launcher.xml', 'w').write('''<?xml version="1.0" encoding="utf-8"?>
<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">
    <background android:drawable="@mipmap/ic_launcher_bg"/>
    <foreground android:drawable="@android:color/transparent"/>
</adaptive-icon>
''')
src.save(root + '/windows/runner/resources/app_icon.ico', sizes=[(n, n) for n in (16, 24, 32, 48, 64, 128, 256)])
square.resize((512, 512), Image.LANCZOS).save(here + '/google_play_512.png')
