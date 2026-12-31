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


class QuotaError(Exception):
    """ElevenLabs kredisi bitti."""


# ElevenLabs kredisi bitince yedek: Google Cloud Text-to-Speech, Chirp 3 HD (GOOGLE_TTS_KEY).
# Bu sesler önbelleğe yüklenmez; kredi gelince iş yeniden çalışırsa ElevenLabs sesi yerine geçer.
GOOGLE_LOCALES = {'tr': 'tr-TR', 'en': 'en-US', 'de': 'de-DE', 'fr': 'fr-FR', 'es': 'es-ES', 'it': 'it-IT',
                  'pt': 'pt-BR', 'ru': 'ru-RU', 'ar': 'ar-XA', 'zh': 'cmn-CN', 'ja': 'ja-JP', 'ko': 'ko-KR',
                  'hi': 'hi-IN', 'id': 'id-ID', 'az': 'tr-TR'}
GOOGLE_VOICE = os.environ.get('GOOGLE_TTS_VOICE', 'Charon')


def google_tts(text, lang):
    import base64
    loc = GOOGLE_LOCALES.get(lang, 'en-US')
    body = {'input': {'text': text}, 'voice': {'languageCode': loc, 'name': f'{loc}-Chirp3-HD-{GOOGLE_VOICE}'},
            'audioConfig': {'audioEncoding': 'MP3', 'sampleRateHertz': 44100}}
    for attempt in range(5):
        req = urllib.request.Request('https://texttospeech.googleapis.com/v1/text:synthesize', data=json.dumps(body).encode(),
                                     headers={'x-goog-api-key': os.environ['GOOGLE_TTS_KEY'], 'Content-Type': 'application/json'})
        try:
            with urllib.request.urlopen(req, timeout=120) as r:
                return base64.b64decode(json.loads(r.read())['audioContent'])
        except urllib.error.HTTPError as e:
            if e.code not in (429, 500, 502, 503, 504) or attempt == 4:
                print('Google TTS yanıtı:', e.read().decode()[:300])
                raise
            time.sleep(3 * (attempt + 1))


def google_var():
    # Kullanıcı kararı (2026-12-19): videolarda yalnız profesyonel ElevenLabs sesi; Google yedeği kapalı.
    # Bilerek açmak için SES_GOOGLE_YEDEK=evet (yalnız deneme/önizleme).
    return os.environ.get('SES_GOOGLE_YEDEK') == 'evet' and bool(os.environ.get('GOOGLE_TTS_KEY'))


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
                    raise QuotaError(body)
                raise
            wait = 5 * (attempt + 1)
            print(f'ElevenLabs {e.code}, {wait} sn sonra yeniden deneniyor')
            time.sleep(wait)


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
    if '--berrak' in sys.argv:
        # Netice Berrak tanıtım ve kullanım videoları (berrak/tool/tanitim/): yalnız Türkçe.
        ayar = {'baglam': True, 'voice_settings': {'stability': 0.55, 'similarity_boost': 0.8, 'style': 0.15,
                                                   'use_speaker_boost': True, 'speed': 0.97}}
        for sahneler in json.load(open('berrak/tool/tanitim/senaryo.json', encoding='utf-8')).values():
            produce(lang, [(f'berrak_{s["id"]}', s['metin'], f'build/berrak_ses/{s["id"]}.mp3') for s in sahneler],
                    release='berrak-sesleri', check_credit=True, ayar=ayar)
        return
    if '--sinav' in sys.argv:
        # Netice Sınav tanıtım videoları (tool/sinav_video/tanitim.py): kısa + bölüm bölüm.
        d = json.load(open(f'tool/sinav_video/senaryo_{lang}.json', encoding='utf-8'))
        scenes = d['kisa'] + [s for b in d['bolumler'] for s in b['sahneler']]
        # Türkçe sesler 'sinav-sesleri'nde; diğer diller ayrı sürümlerde (bir sürümde en çok 1000 dosya).
        rel = 'sinav-sesleri' if lang == 'tr' else f'sinav-sesleri-{lang}'
        if '--yalniz-kolluk' not in sys.argv:
            produce(lang, [(f'sinav_{s["id"]}', s['metin'], f'build/sinav_video/audio/{s["id"]}.mp3') for s in scenes],
                    release=rel, check_credit=True)
        # Netice Kolluk tanıtımı yalnız Türkçe (kullanıcı kararı 2026-12-16). Daha ağır, kararlı ve tok
        # bir anlatım: yüksek kararlılık ve benzerlik, hafif üslup, konuşmacı güçlendirme, biraz yavaş;
        # sahneler önceki/sonraki metinle seslendirilir ki tonlama baştan sona tek parça aksın.
        if lang == 'tr':
            ayar = {'ses': os.environ.get('KOLLUK_VOICE_ID') or None, 'baglam': True,
                    'voice_settings': {'stability': 0.62, 'similarity_boost': 0.85, 'style': 0.18,
                                       'use_speaker_boost': True, 'speed': 0.94}}
            bolumler = [b['sahneler'] for b in d.get('kolluk_bolumler', [])]
            for sahneler in (d.get('kolluk_kisa', []), d.get('kolluk', []), *bolumler, [d['kolluk_son']] if d.get('kolluk_son') else []):
                produce(lang, [(f'sinav_{s["id"]}', s['metin'], f'build/sinav_video/audio/{s["id"]}.mp3') for s in sahneler],
                        release=rel, check_credit=True, ayar=ayar)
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


def produce(lang, jobs, release=RELEASE, check_credit=False, ayar=None):
    """ayar: {'ses': voice_id, 'voice_settings': {...}, 'baglam': True} (Netice Kolluk anlatımı).
    baglam: her sahne önceki/sonraki sahnenin metniyle seslendirilir; tonlama sahneden sahneye kopmaz.
    check_credit: önce önbellektekiler indirilir; eksiklerin karakter toplamı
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

    ayar = ayar or {}
    ek = json.dumps(ayar, sort_keys=True) if ayar else ''
    komsu = {}
    for i, (k, text, out) in enumerate(jobs):
        komsu[k] = (jobs[i - 1][1] if i else '', jobs[i + 1][1] if i + 1 < len(jobs) else '')
    for k, text, out in jobs:
        tag = hashlib.sha1((text + ek).encode()).hexdigest()[:8]
        asset = f'ses_{lang}_{k}_{tag}.mp3'
        got = fetch(asset, out)
        if got:
            print('hazır:', asset)
        else:
            missing.append((k, text, out, asset))
    if not missing:
        return
    need = sum(len(t) for _, t, _, _ in missing)
    if not os.environ.get('ELEVENLABS_API_KEY') and not google_var():
        sys.exit(f'{len(missing)} ses yok ve ELEVENLABS_API_KEY tanımlı değil')
    left = credit_left()
    print(f'ElevenLabs: {len(missing)} ses, {need} karakter gerekli; kalan kredi: {left}')
    if os.environ.get('GITHUB_STEP_SUMMARY'):
        with open(os.environ['GITHUB_STEP_SUMMARY'], 'a') as f:
            f.write(f'**{lang}**: {need} karakter gerekli, kalan ElevenLabs kredisi {left}\n')
    if check_credit and left is not None and need > left and not google_var():
        print(f'KREDİ YETMİYOR: {lang} için {need} karakter gerekli, {left} kaldı')
        sys.exit(3)
    vid = None
    yedek = False
    for k, text, out, asset in missing:
        if not yedek:
            try:
                vid = vid or ayar.get('ses') or voice_id()
                govde = {
                    'text': text,
                    'model_id': MODEL,
                    'voice_settings': ayar.get('voice_settings') or {'stability': 0.5, 'similarity_boost': 0.75},
                }
                if ayar.get('baglam'):
                    once, sonra = komsu[k]
                    if once:
                        govde['previous_text'] = once
                    if sonra:
                        govde['next_text'] = sonra
                data = api(f'/text-to-speech/{vid}?output_format=mp3_44100_128', govde)
            except QuotaError:
                if not google_var():
                    sys.exit(3)
                print(f'ElevenLabs kredisi bitti: {lang} için kalan sesler Google Chirp 3 HD ile üretiliyor')
                yedek = True
        if yedek:
            with open(out, 'wb') as f:
                f.write(google_tts(text, lang))
            print('üretildi (Google, önbelleğe alınmadı):', asset)
            continue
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
