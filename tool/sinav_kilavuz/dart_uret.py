#!/usr/bin/env python3
"""Kılavuz metnini uygulamaya aktarır.

  python3 tool/sinav_kilavuz/dart_uret.py   (depo kökünde)

tool/sinav_kilavuz/kilavuz_tr.json -> sinav/lib/core/guide_content.g.dart
Metinler tr('...') ile yazılır; böylece sinav/tool/l10n/collect.py onları toplar ve
çeviri iş akışı (sinav-ceviri.yml) 14 dile çevirir. PDF de aynı çevirileri kullanır.
"""
import json
import os
import sys

KOK = os.path.abspath(os.path.join(os.path.dirname(__file__), '..', '..'))
d = json.load(open(os.path.join(KOK, 'tool/sinav_kilavuz/kilavuz_tr.json'), encoding='utf-8'))
sys.path.insert(0, os.path.join(KOK, 'tool/sinav_kilavuz'))
import kolluk  # noqa: E402  Netice Kolluk kılavuzu (kilavuz_tr.json 'kolluk')
dk = kolluk.cozumle(d)


def s(x):
    return "'" + x.replace('\\', '\\\\').replace("'", "\\'").replace('$', '\\$').replace('\n', '\\n') + "'"


def t(x):
    return f'tr({s(x)})'


out = ['// OTOMATİK ÜRETİLDİ: python3 tool/sinav_kilavuz/dart_uret.py (kaynak tool/sinav_kilavuz/kilavuz_tr.json).',
       '// Elle değiştirme; kaynağı düzenleyip yeniden üret.',
       "import '../l10n/l10n.dart';",
       "import 'guide.dart';",
       '']


def yaz(veri, onek, aciklama):
    out.append(f'/// {aciklama} kılavuz bölümleri (uygulama dilinde).')
    out.append(f'List<GuideSection> {onek}uideSections() => [')
    for b in veri['bolumler']:
        out.append(f"      GuideSection({s(b['id'])}, {s(b['simge'])}, {t(b['baslik'])}, {t(b['giris'])}, video: {s(b['video']) if b.get('video') else 'null'}, topics: [")
        for k in b['konular']:
            steps = ', '.join(t(a) for a in k['adimlar'])
            tip = t(k['ipucu']) if k.get('ipucu') else 'null'
            shot = s(k['ekran']) if k.get('ekran') else 'null'
            out.append(f"        GuideTopic({t(k['baslik'])}, [{steps}], tip: {tip}, shot: {shot}{', video: ' + s(k['video']) if k.get('video') else ''}),")
        out.append('      ]),')
    out.append('    ];')
    out.append('')
    out.append(f'/// {aciklama} sık sorulan sorular (uygulama dilinde).')
    out.append(f'List<GuideFaq> {onek}uideFaqs() => [')
    for f in veri['sss']:
        out.append(f"      GuideFaq({t(f['k'])}, {t(f['s'])}, {t(f['c'])}),")
    out.append('    ];')
    out.append('')


yaz(d, 'g', 'Netice Sınav')
yaz(dk, 'kollukG', 'Netice Kolluk (NETICE_APP=kolluk)')
out.append('/// Netice Kolluk rehberinin bölüm videoları (Yardım › Videolar; tool/sinav_video/senaryo_tr.json kolluk_bolumler).')
out.append('List<GuideClip> kollukGuideClips() => [')
for v in d['kolluk']['videolar']:
    out.append(f"      GuideClip({s(v['id'])}, {s(v['simge'])}, {t(v['baslik'])}, {t(v['aciklama'])}),")
out.append('    ];')
out.append('')
p = os.path.join(KOK, 'sinav/lib/core/guide_content.g.dart')
open(p, 'w', encoding='utf-8').write('\n'.join(out))
print(p, sum(len(b['konular']) for b in d['bolumler']), 'konu,', len(d['sss']), 'soru; Netice Kolluk:',
      sum(len(b['konular']) for b in dk['bolumler']), 'konu,', len(dk['sss']), 'soru')
