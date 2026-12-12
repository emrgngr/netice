"""ElevenLabs ile eksik seslendirmeleri üretir (CI'da, video işinden önce).

python3 tool/video/seslendir.py <dil>

ses_<dil>.json ya da kilavuz_ses_<dil>.json içinde dosya adı yerine
"elevenlabs" yazan sahnelerin sesi ElevenLabs'tan alınır ve compose.py'nin
beklediği yere (build/video/audio/<dil>/) yazılır. Her ses bir kez üretilir:
"rehber-videolari" sürümüne ses_<dil>_<sahne>_<özet>.mp3 olarak yüklenir,
sonraki çalışmalarda oradan indirilir (metin değişirse yeniden üretilir).

Gerekenler: ELEVENLABS_API_KEY (GitHub gizli değişkeni). İsteğe bağlı
ELEVENLABS_VOICE_ID; yoksa hesaptaki "Julian" sesi, o da yoksa George.
"""
import hashlib
import json
import os
import subprocess
import sys
import time
import urllib.error
import urllib.request

RELEASE = 'rehber-videolari'
# Eğitim videosu sesleri ayrı sürümde: rehber-videolari 1000 dosya sınırına ulaştı
# (yüklenemeyen ses her çalışmada yeniden ücretle üretiliyordu).
EGITIM_RELEASE = 'egitim-sesleri'
MODEL = 'eleven_multilingual_v2'
API = 'https://api.elevenlabs.io/v1'


def api(path, body=None):
    # 429 (çok fazla istek) ve geçici sunucu hatalarında bekleyip yeniden dener.
    for attempt in range(8):
        req = urllib.request.Request(API + path, data=json.dumps(body).encode() if body is not None else None,
                                     headers={'xi-api-key': os.environ['ELEVENLABS_API_KEY'], 'Content-Type': 'application/json'})
        try:
            with urllib.request.urlopen(req, timeout=120) as r:
                return r.read()
        except urllib.error.HTTPError as e:
            if e.code not in (429, 500, 502, 503, 504) or attempt == 7:
                # 401 çoğunlukla kredi bitti (quota_exceeded) demektir; nedeni yazdır.
                try:
                    body = e.read().decode()[:400]
                except Exception:  # noqa: BLE001
                    body = ''
                print('ElevenLabs yanıtı:', body)
                # Kredi bitti: 3 koduyla çıkılır (iş akışı sesli videoyu atlar ya da sessiz üretir).
                if 'quota_exceeded' in body:
                    sys.exit(3)
                raise
            wait = 5 * (attempt + 1)
            print(f'ElevenLabs {e.code}, {wait} sn sonra yeniden deneniyor')
            time.sleep(wait)


GOOGLE_LOC = {'tr': 'tr-TR', 'en': 'en-US', 'de': 'de-DE', 'fr': 'fr-FR', 'es': 'es-ES', 'it': 'it-IT', 'pt': 'pt-BR',
              'ru': 'ru-RU', 'ar': 'ar-XA', 'hi': 'hi-IN', 'id': 'id-ID', 'ja': 'ja-JP', 'ko': 'ko-KR', 'zh': 'cmn-CN',
              'az': 'tr-TR'}


def google_tts(lang, text):
    """Google Cloud TTS Chirp 3 HD (ElevenLabs kredisi bitince yedek). GOOGLE_TTS_KEY gerekir;
    ses GOOGLE_TTS_VOICE (varsayılan Charon)."""
    import base64
    loc = GOOGLE_LOC.get(lang, 'en-US')
    body = {'input': {'text': text},
            'voice': {'languageCode': loc, 'name': f"{loc}-Chirp3-HD-{os.environ.get('GOOGLE_TTS_VOICE', 'Charon')}"},
            'audioConfig': {'audioEncoding': 'MP3', 'speakingRate': 0.96, 'sampleRateHertz': 44100}}
    for attempt in range(5):
        req = urllib.request.Request('https://texttospeech.googleapis.com/v1/text:synthesize',
                                     data=json.dumps(body).encode(),
                                     headers={'x-goog-api-key': os.environ['GOOGLE_TTS_KEY'], 'Content-Type': 'application/json'})
        try:
            with urllib.request.urlopen(req, timeout=120) as r:
                return base64.b64decode(json.loads(r.read())['audioContent'])
        except urllib.error.HTTPError as e:
            if e.code not in (429, 500, 502, 503, 504) or attempt == 4:
                print('Google TTS yanıtı:', e.read().decode()[:400])
                raise
            time.sleep(3 * (attempt + 1))


def voice_id():
    if os.environ.get('ELEVENLABS_VOICE_ID'):
        return os.environ['ELEVENLABS_VOICE_ID']
    try:
        for v in json.loads(api('/voices'))['voices']:
            if v['name'].lower().startswith('julian'):
                return v['voice_id']
    except Exception as e:  # noqa: BLE001
        print('ses listesi alınamadı:', e)
    return 'JBFqnCBsd6RMkjVDRZzb'  # George


def main(lang):
    if '--sinav' in sys.argv:
        # Netice Sınav tanıtım videoları (tool/sinav_video/tanitim.py): kısa + bölüm bölüm.
        d = json.load(open(f'tool/sinav_video/senaryo_{lang}.json', encoding='utf-8'))
        scenes = d['kisa'] + [s for b in d['bolumler'] for s in b['sahneler']]
        # Türkçe sesler 'sinav-sesleri'nde; diğer diller ayrı sürümlerde (bir sürümde en çok 1000 dosya).
        produce(lang, [(f'sinav_{s["id"]}', s['metin'], f'build/sinav_video/audio/{s["id"]}.mp3') for s in scenes],
                release='sinav-sesleri' if lang == 'tr' else f'sinav-sesleri-{lang}', check_credit=True)
        return
    reels = next((a.split('=', 1)[1] for a in sys.argv if a.startswith('--reels=')), None)
    if reels:
        # Instagram Reels senaryoları (tool/reels/reels.py): tool/reels/<senaryo>_<dil>.json 'ses' satırları.
        d = json.load(open(f'tool/reels/{reels}_{lang}.json', encoding='utf-8'))
        jobs = [(f'reels_{reels}_{s["id"]}', s['metin'], f'build/reels/audio/{lang}/{reels}_{s["id"]}.mp3')
                for s in d['ses']]
        # Önce ElevenLabs; kredi yetmezse (3 koduyla çıkış) GOOGLE_TTS_KEY varsa Google Chirp 3 HD.
        if os.environ.get('REELS_SES') != 'google':
            try:
                produce(lang, jobs, release='reels-sesleri', check_credit=True)
                return
            except SystemExit as e:
                if e.code != 3 or not os.environ.get('GOOGLE_TTS_KEY'):
                    raise
                print('ElevenLabs kredisi yetmedi: Google Chirp 3 HD ile seslendiriliyor')
        produce(lang, jobs, release='reels-sesleri', google=True)
        return
    if '--akademi' in sys.argv:
        # Netice Akademi (tool/video/akademi.py): uzun eğitim videosu.
        scenes = json.load(open(f'tool/video/akademi_{lang}.json', encoding='utf-8'))['sahneler']
        # egitim-sesleri 1000 dosya sınırına ulaştı: Akademi sesleri dil başına ayrı sürümde.
        produce(lang, [(f'akademi_{s["id"]}', s['metin'], f'build/video/audio/{lang}/akademi_{s["id"]}.mp3') for s in scenes],
                release=f'akademi-sesleri-{lang}', check_credit=True)
        return
    if '--reklam' in sys.argv:
        # Kısa reklam videoları (egitim.py --reklam=15|30): reklam_<dil>.json'daki kısa anlatımlar.
        rk = json.load(open(f'tool/video/reklam_{lang}.json', encoding='utf-8'))
        produce(lang, [(f'egitim_r{n}_{r["id"]}', r['metin'], f'build/video/audio/{lang}/egitim_r{n}_{r["id"]}.mp3')
                       for n in ('15', '30') for r in rk[n]], release=EGITIM_RELEASE)
        return
    if '--egitim' in sys.argv:
        # Eğitim ve tanıtım videosu (tool/video/egitim.py): her sahnenin metni seslendirilir.
        scenes = json.load(open(f'tool/video/egitim_{lang}.json', encoding='utf-8'))['sahneler']
        produce(lang, [(f'egitim_{s["id"]}', s['metin'], f'build/video/audio/{lang}/egitim_{s["id"]}.mp3') for s in scenes],
                release=EGITIM_RELEASE)
        return
    base = json.load(open(f'tool/video/anlatim_{lang}.json', encoding='utf-8'))
    ses = json.load(open(f'tool/video/ses_{lang}.json'))
    order = list(base.keys())
    jobs = []  # (sahne, metin, hedef dosya)
    for i, (k, name) in enumerate(zip(order, ses)):
        if name == 'elevenlabs':
            jobs.append((k, base[k], f'build/video/audio/{lang}/{i:02d}.mp3'))
    kp = f'tool/video/kilavuz_ses_{lang}.json'
    if os.path.exists(kp):
        extra = json.load(open(f'tool/video/kilavuz_anlatim_{lang}.json', encoding='utf-8'))
        for k, name in json.load(open(kp)).items():
            if name == 'elevenlabs':
                jobs.append((k, extra[k], f'build/video/audio/{lang}/{k}.mp3'))
    produce(lang, jobs, release=EGITIM_RELEASE)


REPO = os.environ.get('GITHUB_REPOSITORY', 'emrgngr/netice')


def release_assets(tag):
    """Sürümdeki dosya adları (okunamazsa None: o zaman her dosya denenir)."""
    try:
        rid = subprocess.run(['gh', 'api', f'repos/{REPO}/releases/tags/{tag}', '--jq', '.id'],
                             capture_output=True, text=True, check=True).stdout.strip()
        names = subprocess.run(['gh', 'api', '--paginate', f'repos/{REPO}/releases/{rid}/assets?per_page=100',
                                '--jq', '.[].name'], capture_output=True, text=True, check=True).stdout.split()
        return set(names)
    except Exception as e:  # noqa: BLE001
        print('sürüm listelenemedi:', tag, e)
        return None


def credit_left():
    """ElevenLabs hesabında kalan karakter (bilinmiyorsa None)."""
    try:
        d = json.loads(api('/user/subscription'))
        return int(d['character_limit']) - int(d['character_count'])
    except Exception as e:  # noqa: BLE001
        print('kalan kredi okunamadı:', e)
        return None


def produce(lang, jobs, release=RELEASE, check_credit=False, google=False):
    """check_credit: önce önbellektekiler indirilir; eksiklerin karakter toplamı
    kalan krediden fazlaysa hiç ses üretilmeden 3 koduyla çıkılır (yarım video olmasın)."""
    if not jobs:
        return
    os.makedirs(f'build/video/audio/{lang}', exist_ok=True)
    for _, _, out in jobs:
        os.makedirs(os.path.dirname(out), exist_ok=True)
    if release != RELEASE and subprocess.run(['gh', 'release', 'view', release], capture_output=True).returncode != 0:
        subprocess.run(['gh', 'release', 'create', release, '--title', 'Eğitim videosu sesleri',
                        '--notes', 'ElevenLabs seslendirme önbelleği (tool/video/seslendir.py).', '--prerelease'], check=False)
    missing = []
    # Önbellekteki dosyalar bir kez listelenir ve API kotası harcamayan doğrudan
    # indirme adresinden alınır (dosya başına gh release download, paralel işlerde
    # GitHub API sınırına takılıp sesi "yok" sanıyordu).
    chain = list(dict.fromkeys([release, EGITIM_RELEASE, RELEASE]))
    have = {r: release_assets(r) for r in chain}

    def fetch(asset, out):
        for r in chain:
            if have[r] is not None and asset not in have[r]:
                continue
            for attempt in range(4):
                if subprocess.run(['curl', '-sSfL', '--retry', '3', '-o', out,
                                   f'https://github.com/{REPO}/releases/download/{r}/{asset}'],
                                  capture_output=True).returncode == 0:
                    return True
                if have[r] is None:
                    break
                time.sleep(5 * (attempt + 1))
        return False

    for k, text, out in jobs:
        tag = hashlib.sha1(text.encode()).hexdigest()[:8]
        asset = f'ses_{lang}_{k}_{tag}.mp3'
        got = fetch(asset, out)
        if got:
            print('hazır:', asset)
        else:
            missing.append((k, text, out, asset))
    if not missing:
        return
    need = sum(len(t) for _, t, _, _ in missing)
    if google:
        # Google sesi önbelleğe alınmaz (ücretsiz kotada, her çalışmada yeniden üretilir).
        for k, text, out, asset in missing:
            with open(out, 'wb') as f:
                f.write(google_tts(lang, text))
            print('Google ile üretildi:', k)
        return
    if not os.environ.get('ELEVENLABS_API_KEY'):
        sys.exit(f'{len(missing)} ses yok ve ELEVENLABS_API_KEY tanımlı değil')
    left = credit_left()
    print(f'ElevenLabs: {len(missing)} ses, {need} karakter gerekli; kalan kredi: {left}')
    if os.environ.get('GITHUB_STEP_SUMMARY'):
        with open(os.environ['GITHUB_STEP_SUMMARY'], 'a') as f:
            f.write(f'**{lang}**: {need} karakter gerekli, kalan ElevenLabs kredisi {left}\n')
    if check_credit and left is not None and need > left:
        print(f'KREDİ YETMİYOR: {lang} için {need} karakter gerekli, {left} kaldı')
        sys.exit(3)
    vid = voice_id()
    for k, text, out, asset in missing:
        data = api(f'/text-to-speech/{vid}?output_format=mp3_44100_128', {
            'text': text,
            'model_id': MODEL,
            'voice_settings': {'stability': 0.5, 'similarity_boost': 0.75},
        })
        with open(out, 'wb') as f:
            f.write(data)
        tmp = f'build/video/{asset}'
        with open(tmp, 'wb') as f:
            f.write(data)
        for attempt in range(4):  # yüklenemeyen ses sonraki çalışmada yeniden ücretlenir
            if subprocess.run(['gh', 'release', 'upload', release, tmp, '--clobber']).returncode == 0:
                break
            time.sleep(15 * (attempt + 1))
        print('üretildi:', asset)


if __name__ == '__main__':
    main(sys.argv[1])
