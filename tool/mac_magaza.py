"""Mac App Store sayfasını App Store Connect API ile doldurur.

python3 tool/mac_magaza.py <derleme_no>

* macOS sürümünün açıklama, tanıtım metni, anahtar kelime, destek adresi ve
  telif satırı (Türkçe; diğer diller İngilizce Mac metni),
* Mac ekran görüntüleri (tool/magaza/mac-app-store/tr ve en, 2880x1800),
* App Review bilgileri (iPhone sürümünden kopyalanır, Mac notu eklenir),
* derlemenin işlenmesi beklenip sürüme bağlanması.

İncelemeye gönderme düğmesine kullanıcı basar. Tekrar çalıştırmak güvenlidir:
dolu alanların üzerine yazılır, yüklü ekran görüntüleri yeniden yüklenmez.
"""
import glob
import hashlib
import os
import sys
import time
import urllib.request

sys.path.insert(0, os.path.dirname(__file__))
from mac_imza import BUNDLE, call, summary  # noqa: E402

SITE = 'https://www.neticeoptik.com'
SHOTS = 'tool/magaza/mac-app-store'

TR = {
    'promotionalText': 'Taranmış optik formları toplu okuyun; puan, analiz ve karneler saniyeler içinde hazır. Soru bankası ve kitapçık oluşturucu dahil. Kayıt gerekmez.',
    'keywords': 'form,quiz,öğretmen,karne,test,kitapçık,soru,bankası,analiz,net,puan,lgs,yks,omr,ölçme,değerlendirme',
    'description': """Netice, okullar, dershaneler, kurslar, meslek yüksekokulları, üniversiteler, polis ve askerî okullar için hazırlanmış optik okuma ve sınav analizi programıdır. iPhone ve iPad'deki Netice'nin bütün gücü, şimdi Mac'in büyük ekranında.

Kayıt gerekmez, verileriniz Mac'inizde kalır.

KÂĞITTAN SONUCA, SANİYELER İÇİNDE
• Netice optik formunu yazdırın, öğrencilere dağıtın.
• Doldurulan formları tarayıcıdan çok sayfalı PDF olarak taratın ya da fotoğraflarını seçin; Netice hepsini tek seferde okusun.
• Telefonla okuduğunuz kâğıtları aynı Wi-Fi üzerinden Mac'e aktarın.
• Puanlar, netler ve sıralama anında hazır; geniş ekranda bütün sınıf tek bakışta.
• Kısa quiz formu: bir A4 kâğıda dört küçük form (20 soruya kadar).

SORU BANKASI VE KİTAPÇIK OLUŞTURUCU
• Sorularınızı, konu özetlerinizi ve hap bilgilerinizi tek yerde toplayın.
• Soruları PDF'ten, fotoğraftan, Excel'den ya da elle ekleyin; ders, konu, kazanım ve zorlukla etiketleyin.
• A'dan H'ye kadar kitapçık türü, karışık soru ve şıklar, hazır cevap anahtarları.
• Nottan soru üretme: yapay zekâ ders notunuzdan soru önerir, siz kontrol edersiniz (Pro).
• Kitapçığı PDF ya da düzenlenebilir Word belgesi olarak kaydedin.

ANALİZ VE RAPORLAR
• Soru, konu ve kazanım analizi, güvenilirlik (KR-20), madde güçlüğü ve ayırt edicilik.
• Sınıf sınıf analiz ve genel istatistik: bütün sınıflarınız ve sınavlarınız bir arada.
• Dönem notu, kazanım karnesi ve kazanım takip çizelgesi.
• Resmî başlıklı PDF raporlar, öğrenci karnesi, Excel ve e-Okul listesi.
• Kişiye özel tekrar testi: her öğrenciye kendi yanlışlarına benzer sorular.

VELİLER VE MESLEKTAŞLAR
• Velilere toplu gönderim: karneler hazır mesajla, sırayla WhatsApp'tan.
• Aynı Wi-Fi'daki cihazlardan ortak sınav sonuçlarını internetsiz toplayın.

GİZLİLİK ÖNCE GELİR
• Hesap açmanız gerekmez.
• İnternetsiz çalışır; veriler Mac'inizde kalır.
• Sizi izleyen üçüncü taraf reklam ağı yok.
• İsterseniz kendi Google Drive hesabınıza yedekleyebilirsiniz.

NETİCE PRO
Okuma, soru bankası ve temel raporlar ücretsizdir. İlk 14 gün bütün Pro özellikleri açıktır.
• Netice Pro (yıllık abonelik): 399 TL, ayda 50 yapay zekâ sorusu
• Netice Pro + Yapay Zekâ (yıllık abonelik): 699 TL, ayda 300 yapay zekâ sorusu
• Sınav dönemi paketi (3 ay, tek seferlik): 119 TL
• 200 yapay zekâ sorusu (tek seferlik): 79 TL
Ödeme Apple Kimliğinizden alınır. Abonelik, dönem bitmeden en az 24 saat önce iptal edilmezse aynı süre ve fiyatla kendiliğinden yenilenir; Sistem Ayarları > Apple Kimliği > Abonelikler bölümünden yönetebilir ve iptal edebilirsiniz.
Kullanım koşulları: https://www.apple.com/legal/internet-services/itunes/dev/stdeula/
Gizlilik: https://www.neticeoptik.com/gizlilik.html
Okullar ve kurumlar için kurum lisansı mevcuttur.

15 dilde kullanılabilir.
Sorularınız için: info@neticeoptik.com""",
}

EN = {
    'promotionalText': 'Read scanned answer sheets in bulk; scores, analysis and report cards in seconds. Question bank and test builder included. No sign-up needed.',
    'keywords': 'grader,grading,quiz,teacher,bubble,sheet,answer,test,maker,mark,school,report,card,question,bank',
    'description': """Netice is an answer sheet scanning and exam analysis program for schools, tutoring centres, courses, colleges, universities and academies. Everything Netice does on iPhone and iPad, now on the big screen of your Mac.

No sign-up needed. Your data stays on your Mac.

FROM PAPER TO RESULTS IN SECONDS
• Print the Netice answer sheet and hand it out.
• Scan completed sheets into a multi-page PDF or pick photos of them, and let Netice read them all at once.
• Send sheets you scanned with your phone to your Mac over the same Wi-Fi.
• Scores, net scores and rankings are ready instantly; see the whole class at a glance.
• Short quiz sheet: four small sheets on one A4 page (up to 20 questions).

QUESTION BANK AND TEST BUILDER
• Keep your questions, topic summaries and quick tips in one place.
• Add questions from PDF, photos, Excel or by hand; tag them by subject, topic, outcome and difficulty.
• Booklet versions A to H with shuffled questions and options, answer keys included.
• Questions from notes: AI suggests questions from your lesson notes, you review them (Pro).
• Save booklets as PDF or as an editable Word document.

ANALYSIS AND REPORTS
• Question, topic and learning outcome analysis, reliability (KR-20), item difficulty and discrimination.
• Class-by-class analysis and overall statistics across all your classes and exams.
• Term grades, outcome report cards and outcome tracking chart.
• PDF reports with an official header, student report cards and Excel lists.
• Personal review tests: each student gets questions similar to the ones they missed.

PARENTS AND COLLEAGUES
• Bulk send to parents: report cards one by one with a ready message via WhatsApp.
• Collect shared exam results from devices on the same Wi-Fi, without internet.

PRIVACY FIRST
• No account needed.
• Works offline; data stays on your Mac.
• No third-party ad networks tracking you.
• Optionally back up to your own Google Drive.

NETICE PRO
Scanning, the question bank and basic reports are free. All Pro features are open for the first 14 days.
• Netice Pro (yearly subscription): 50 AI questions a month
• Netice Pro + AI (yearly subscription): 300 AI questions a month
• Exam season pass (3 months, one-time)
• 200 AI questions (one-time)
Payment is charged to your Apple Account. The subscription renews automatically for the same period and price unless cancelled at least 24 hours before the end of the current period; manage or cancel it in System Settings > Apple Account > Subscriptions.
Terms of Use: https://www.apple.com/legal/internet-services/itunes/dev/stdeula/
Privacy: https://www.neticeoptik.com/gizlilik.html
Institution licences are available for schools.

Available in 15 languages.
Contact: info@neticeoptik.com""",
}

MAC_NOTE = """MAC VERSION
This is the macOS version of the same app (universal purchase with the iOS app, which is already approved). On Mac there is no live camera scanning: filled answer sheets are read from a scanned multi-page PDF or from photo files the user picks with the standard file picker, or sent from the iPhone app over the local Wi-Fi network (this is why the app uses the network server entitlement). Netice Pro is sold with the same in-app purchases as the iOS app (two yearly subscriptions and two one-time products), from the Pro screen.

"""


def app_id():
    return call('GET', f'/apps?filter[bundleId]={BUNDLE}')['data'][0]['id']


def versions(aid, platform):
    d = call('GET', f'/apps/{aid}/appStoreVersions?filter[platform]={platform}&limit=10')['data']
    return d


def upload_shot(set_id, path):
    data = open(path, 'rb').read()
    shot = call('POST', '/appScreenshots', {'data': {'type': 'appScreenshots',
                'attributes': {'fileName': os.path.basename(path), 'fileSize': len(data)},
                'relationships': {'appScreenshotSet': {'data': {'type': 'appScreenshotSets', 'id': set_id}}}}})['data']
    for op in shot['attributes']['uploadOperations']:
        chunk = data[op['offset']:op['offset'] + op['length']]
        req = urllib.request.Request(op['url'], data=chunk, method=op['method'],
                                     headers={h['name']: h['value'] for h in op.get('requestHeaders', [])})
        urllib.request.urlopen(req, timeout=120).read()
    call('PATCH', f'/appScreenshots/{shot["id"]}', {'data': {'type': 'appScreenshots', 'id': shot['id'],
         'attributes': {'uploaded': True, 'sourceFileChecksum': hashlib.md5(data).hexdigest()}}})


def screenshots(loc_id, folder):
    sets = call('GET', f'/appStoreVersionLocalizations/{loc_id}/appScreenshotSets')['data']
    s = next((x for x in sets if x['attributes']['screenshotDisplayType'] == 'APP_DESKTOP'), None)
    if s is None:
        s = call('POST', '/appScreenshotSets', {'data': {'type': 'appScreenshotSets',
                 'attributes': {'screenshotDisplayType': 'APP_DESKTOP'},
                 'relationships': {'appStoreVersionLocalization': {'data': {'type': 'appStoreVersionLocalizations', 'id': loc_id}}}}})['data']
    have = call('GET', f'/appScreenshotSets/{s["id"]}/appScreenshots')['data']
    if have:
        return f'{len(have)} zaten yüklü'
    files = sorted(glob.glob(f'{SHOTS}/{folder}/*.png'))[:10]
    for f in files:
        upload_shot(s['id'], f)
    return f'{len(files)} yüklendi'


def main(build_no):
    aid = app_id()
    mac = versions(aid, 'MAC_OS')
    if not mac:
        sys.exit('App Store kaydında macOS sürümü yok.')
    editable = ('PREPARE_FOR_SUBMISSION', 'DEVELOPER_REJECTED', 'REJECTED', 'METADATA_REJECTED', 'INVALID_BINARY')
    want = os.environ.get('MAC_VERSION', '').strip()
    if os.environ.get('GERI_CEK') == '1' and not any(v['attributes'].get('appStoreState') in editable for v in mac):
        # Kullanıcının isteğiyle incelemedeki eski Mac sürümünü geri çek (yalnız macOS gönderimi).
        subs = call('GET', f'/reviewSubmissions?filter[app]={aid}&filter[platform]=MAC_OS'
                           f'&filter[state]=WAITING_FOR_REVIEW,IN_REVIEW,READY_FOR_REVIEW&limit=5')['data']
        for s in subs:
            r = call('PATCH', f'/reviewSubmissions/{s["id"]}', {'data': {'type': 'reviewSubmissions', 'id': s['id'],
                     'attributes': {'canceled': True}}}, fatal=False)
            summary(f'- İncelemedeki Mac gönderimi geri çekildi.' if r is not None else '- Mac gönderimi geri çekilemedi.')
        for _ in range(20):
            mac = versions(aid, 'MAC_OS')
            if any(v['attributes'].get('appStoreState') in editable for v in mac):
                break
            time.sleep(15)
    mac = next((v for v in mac if v['attributes'].get('appStoreState') in editable), mac[0])
    vid = mac['id']
    state = mac['attributes'].get('appStoreState')
    summary(f'- macOS sürümü {mac["attributes"]["versionString"]} ({state})')
    if state not in ('PREPARE_FOR_SUBMISSION', 'DEVELOPER_REJECTED', 'REJECTED', 'METADATA_REJECTED', 'INVALID_BINARY'):
        summary('- Sürüm şu an düzenlenemiyor (incelemede ya da yayında). Önce App Store Connect\'te '
                '"İncelemeden kaldır" yapılmalı, sonra bu iş akışı yeniden çalıştırılmalı.')
        return
    want = os.environ.get('MAC_VERSION', '').strip()
    if want and want != mac['attributes']['versionString']:
        r = call('PATCH', f'/appStoreVersions/{vid}', {'data': {'type': 'appStoreVersions', 'id': vid,
                 'attributes': {'versionString': want}}}, fatal=False)
        summary(f'- Sürüm numarası {want} yapıldı.' if r is not None else f'- Sürüm numarası {want} yapılamadı.')
    ios = [v for v in versions(aid, 'IOS') if v['attributes'].get('appStoreState') == 'READY_FOR_SALE']
    ios_locs = {}
    if ios:
        for l in call('GET', f'/appStoreVersions/{ios[0]["id"]}/appStoreVersionLocalizations?limit=50')['data']:
            ios_locs[l['attributes']['locale']] = l['attributes']

    call('PATCH', f'/appStoreVersions/{vid}', {'data': {'type': 'appStoreVersions', 'id': vid,
         'attributes': {'copyright': '2026 Emine Ebru GÜNGÖR'}}}, fatal=False)

    for l in call('GET', f'/appStoreVersions/{vid}/appStoreVersionLocalizations?limit=50')['data']:
        loc = l['attributes']['locale']
        text = TR if loc.startswith('tr') else EN
        src = ios_locs.get(loc, {})
        notes = os.environ.get('WHATS_NEW_TR' if loc.startswith('tr') else 'WHATS_NEW_EN', '').strip()
        attrs = dict(text, supportUrl=src.get('supportUrl') or SITE, marketingUrl=src.get('marketingUrl') or SITE)
        ok = call('PATCH', f'/appStoreVersionLocalizations/{l["id"]}', {'data': {'type': 'appStoreVersionLocalizations',
                  'id': l['id'], 'attributes': attrs}}, fatal=False)
        if notes:
            w = call('PATCH', f'/appStoreVersionLocalizations/{l["id"]}', {'data': {'type': 'appStoreVersionLocalizations',
                     'id': l['id'], 'attributes': {'whatsNew': notes}}}, fatal=False)
            summary(f'  - {loc}: yenilikler metni {"girildi" if w is not None else "girilemedi (Mac ilk sürümünde bu alan yok)"}')
        shots = ''
        if loc.startswith('tr') or loc in ('en-US', 'en-GB'):
            try:
                shots = ', görseller ' + screenshots(l['id'], 'tr' if loc.startswith('tr') else 'en')
            except SystemExit as e:
                shots = f', görseller yüklenemedi: {e}'
        summary(f'  - {loc}: metin {"tamam" if ok is not None else "HATA"}{shots}')

    # App Review bilgileri: iPhone sürümünden kopya + Mac notu.
    if ios:
        src = call('GET', f'/appStoreVersions/{ios[0]["id"]}/appStoreReviewDetail', fatal=False)
        if src and src.get('data'):
            a = {k: v for k, v in src['data']['attributes'].items() if k in (
                'contactFirstName', 'contactLastName', 'contactPhone', 'contactEmail', 'demoAccountRequired', 'notes')}
            a['notes'] = (MAC_NOTE + (a.get('notes') or ''))[:4000]
            cur = call('GET', f'/appStoreVersions/{vid}/appStoreReviewDetail', fatal=False)
            if cur and cur.get('data'):
                r = call('PATCH', f'/appStoreReviewDetails/{cur["data"]["id"]}', {'data': {'type': 'appStoreReviewDetails',
                         'id': cur['data']['id'], 'attributes': a}}, fatal=False)
            else:
                r = call('POST', '/appStoreReviewDetails', {'data': {'type': 'appStoreReviewDetails', 'attributes': a,
                         'relationships': {'appStoreVersion': {'data': {'type': 'appStoreVersions', 'id': vid}}}}}, fatal=False)
            summary(f'- İnceleme bilgileri: {"kopyalandı" if r is not None else "HATA"}')

    # Derlemenin işlenmesini bekle ve sürüme bağla.
    for _ in range(60):
        b = call('GET', f'/builds?filter[app]={aid}&filter[version]={build_no}'
                        f'&filter[preReleaseVersion.platform]=MAC_OS&limit=5')['data']
        if b and b[0]['attributes']['processingState'] == 'VALID':
            call('PATCH', f'/appStoreVersions/{vid}/relationships/build', {'data': {'type': 'builds', 'id': b[0]['id']}})
            summary(f'- Derleme {build_no} sürüme bağlandı. İncelemeye göndermeye hazır.')
            return
        state = b[0]['attributes']['processingState'] if b else 'henüz görünmüyor'
        print('Derleme durumu:', state)
        if state in ('FAILED', 'INVALID'):
            sys.exit(f'Apple derlemeyi reddetti: {state}')
        time.sleep(30)
    summary(f'- Derleme {build_no} 30 dakikada işlenmedi; App Store Connect\'te elle seçilebilir.')


if __name__ == '__main__':
    main(sys.argv[1])
