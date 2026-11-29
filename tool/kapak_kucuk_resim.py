# Kitapçık oluşturucudaki kapak seçim kartlarının küçük görselleri.
# Önce: flutter test tool/kapak_onizleme_test.dart
import subprocess, os
from PIL import Image
names = {'0_sade': 'simple', '1_resmi': 'official', '2_modern': 'modern', '3_sinav_merkezi': 'center',
         '4_akademi_kurum': 'academy', '5_universite': 'university', '6_cocuk_dostu': 'kids'}
os.makedirs('assets/kapak', exist_ok=True)
for src, dst in names.items():
    subprocess.run(['pdftoppm', '-f', '1', '-l', '1', '-r', '60', '-png', '-singlefile', f'build/kapak/{src}.pdf', f'build/kapak/_k_{src}'], check=True)
    im = Image.open(f'build/kapak/_k_{src}.png').convert('RGB')
    im = im.resize((220, round(220 * im.height / im.width)), Image.LANCZOS)
    im.save(f'assets/kapak/{dst}.jpg', quality=85, optimize=True)
