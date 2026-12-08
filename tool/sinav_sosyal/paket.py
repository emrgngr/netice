#!/usr/bin/env python3
"""Netice Sınav sosyal medya paylaşım paketleri (Instagram, Facebook, X, TikTok), 15 dil.

Her dil için bir metin dosyası: hangi video nereye, hazır açıklama/etiketler, video indirme
bağlantıları ('sinav-rehber' sürümü). Videolar dosyaya kopyalanmaz (proje alanı dar).

  python3 tool/sinav_sosyal/paket.py <çıktı klasörü>
"""
import json
import os
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
DL = 'https://github.com/emrgngr/netice/releases/download/sinav-rehber'
M = json.load(open(f'{ROOT}/tool/sinav_sosyal/metinler.json', encoding='utf-8'))
SIRA = ['tr', 'en', 'de', 'es', 'fr', 'it', 'pt', 'ru', 'ar', 'az', 'id', 'hi', 'ja', 'ko', 'zh']
SITE = 'https://www.neticeoptik.com/sinav'


def senaryo(d):
    return json.load(open(f'{ROOT}/tool/sinav_video/senaryo_{d}.json', encoding='utf-8'))


def dosya(d):
    m = M[d]
    ig = f"{m['ig']}\n\n{m['etiketler']}"
    x = f"{m['x']}\n{SITE}"
    assert len(x) <= 280, (d, len(x))
    s = [f"NETİCE SINAV · SOSYAL MEDYA PAKETİ · {m['dil'].upper()} ({d})", '=' * 60, '',
         'VİDEOLAR (tıklayınca iner)',
         f'• 30 sn dikey 9:16  (Instagram Reels/Hikâye, Facebook Reels, TikTok): {DL}/sinav_{d}_30sn_dikey.mp4',
         f'• 30 sn yatay 16:9  (X, Facebook gönderi): {DL}/sinav_{d}_30sn_yatay.mp4',
         f'• Tam rehber yatay 16:9 (Facebook video): {DL}/sinav_{d}_rehber_yatay.mp4',
         f'• Tam rehber dikey 9:16: {DL}/sinav_{d}_rehber_dikey.mp4',
         f'• Tüm bölümler ZIP: 16:9 {DL}/Netice_Sinav_Videolari_Yatay_16x9_{d}.zip',
         f'                    9:16 {DL}/Netice_Sinav_Videolari_Dikey_9x16_{d}.zip', '',
         '-' * 60, 'INSTAGRAM / FACEBOOK / TIKTOK AÇIKLAMASI (kopyala-yapıştır)', '-' * 60, ig, '',
         '-' * 60, f'X (TWITTER) GÖNDERİSİ ({len(x)}/280 karakter)', '-' * 60, x, '',
         '-' * 60, 'FACEBOOK UZUN VİDEO AÇIKLAMASI (tam rehber için)', '-' * 60,
         m['rehber'], '', m['aciklama'], '', f"📲 {m['indir']} {SITE}", '', m['etiketler'], '']
    if d == 'tr':
        s += ['-' * 60, 'BÖLÜM VİDEOLARI (Reels serisi için, dikey 9:16)', '-' * 60]
        for i, b in enumerate(senaryo(d)['bolumler'], 1):
            s.append(f"{i:2d}. {b['baslik']}: {DL}/sinav_{d}_{b['id']}_dikey.mp4")
            s.append(f"    Açıklama: {m['bolum'].format(baslik=b['baslik'])} · {m['indir']} {SITE} {m['etiketler']}")
        s.append('')
    return '\n'.join(s)


def main():
    out = sys.argv[1]
    os.makedirs(out, exist_ok=True)
    for i, d in enumerate(SIRA, 1):
        open(f"{out}/{i:02d}_{d}_{M[d]['dil']}.txt", 'w', encoding='utf-8').write(dosya(d))
    oku = ['NETİCE SINAV · SOSYAL MEDYA PAYLAŞIM PAKETLERİ (15 dil)', '',
           'Her dil için bir dosya: video bağlantıları + hazır açıklama ve etiketler.', '',
           'Önerilen yerleşim (Netice ile aynı düzen):',
           '• Instagram profil (Reels): yalnız Türkçe: 30 sn tanıtım + 17 bölüm (dikey).',
           '• Instagram hikâye: her dil 30 sn dikey → dil başına "Öne Çıkan" (Netice Sınav · <dil>).',
           '• Facebook sayfası: Türkçe 30 sn Reels + tam rehber (yatay) video; diğer diller 30 sn Reels.',
           '• X: her dil 30 sn yatay video + kısa metin (X ücretsiz hesapta 2 dk 20 sn sınırı var).',
           '• TikTok (hesap açılırsa): 30 sn dikey + Türkçe bölüm videoları.', '',
           'Instagram otomatik yükleme açılınca (Meta doğrulaması) bu paketler oradan da paylaşılır.']
    open(f'{out}/00_OKU_BENI.txt', 'w', encoding='utf-8').write('\n'.join(oku) + '\n')


if __name__ == '__main__':
    main()
