"""rehber-videolari sürümündeki eskimiş ses önbelleğini siler (1000 dosya sınırı).

python3 tool/video/ses_temizle.py [--sil]

Metni artık hiçbir anlatımda (rehber, bölüm, eğitim, Akademi; 15 dil) geçmeyen
ses_<dil>_<sahne>_<özet>.mp3 dosyaları listelenir; --sil ile silinir.
Güncel metnin sesi ve videolar korunur.
"""
import glob
import hashlib
import json
import os
import subprocess
import sys

RELEASE = 'rehber-videolari'
V = os.path.join(os.path.dirname(os.path.abspath(__file__)))


def h(t):
    return hashlib.sha1(t.encode()).hexdigest()[:8]


def gerekli():
    need = set()
    for p in glob.glob(f'{V}/anlatim_*.json'):
        lang = os.path.basename(p)[8:-5]
        for k, t in json.load(open(p, encoding='utf-8')).items():
            need.add(f'ses_{lang}_{k}_{h(t)}.mp3')
        kp = f'{V}/kilavuz_anlatim_{lang}.json'
        if os.path.exists(kp):
            for k, t in json.load(open(kp, encoding='utf-8')).items():
                if isinstance(t, str):
                    need.add(f'ses_{lang}_{k}_{h(t)}.mp3')
        for kind in ('egitim', 'akademi'):
            sp = f'{V}/{kind}_{lang}.json'
            if os.path.exists(sp):
                for s in json.load(open(sp, encoding='utf-8'))['sahneler']:
                    need.add(f'ses_{lang}_{kind}_{s["id"]}_{h(s["metin"])}.mp3')
    return need


def main():
    need = gerekli()
    repo = os.environ['GITHUB_REPOSITORY']
    rid = subprocess.check_output(['gh', 'api', f'repos/{repo}/releases/tags/{RELEASE}', '--jq', '.id'], text=True).strip()
    assets = []
    for page in range(1, 12):
        out = subprocess.check_output(['gh', 'api', f'repos/{repo}/releases/{rid}/assets?per_page=100&page={page}',
                                       '--jq', '.[]|"\\(.id) \\(.name)"'], text=True).split('\n')
        out = [x.split(' ', 1) for x in out if x.strip()]
        if not out:
            break
        assets += out
    eski = [(i, n) for i, n in assets if n.startswith('ses_') and n not in need]
    print(f'{len(assets)} dosya, {len(eski)} eski ses')
    for i, n in eski:
        print('eski:', n)
        if '--sil' in sys.argv:
            subprocess.run(['gh', 'api', '-X', 'DELETE', f'repos/{repo}/releases/assets/{i}'], check=True)


if __name__ == '__main__':
    main()
