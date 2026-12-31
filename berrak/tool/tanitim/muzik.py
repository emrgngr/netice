"""Netice Berrak videolarının özgün fon müziği (telifsiz: beste bu dosyadadır, çalgılar FluidR3 GM, MIT lisansı).

python3 tool/tanitim/muzik.py <çıktı.wav> <saniye> [neseli|umut|merak]

Tempo süreye göre ayarlanır; parça videoyla birlikte son akorla biter.
Gerekenler: fluidsynth, fluid-soundfont-gm (apt), mido (pip), ffmpeg.
"""
import random
import subprocess
import sys
import tempfile

import mido

SF = '/usr/share/sounds/sf2/FluidR3_GM.sf2'
N = {'C': 0, 'D': 2, 'E': 4, 'F': 5, 'G': 7, 'A': 9, 'B': 11}


def nota(s):
    return 12 * (int(s[-1]) + 1) + N[s[0]] + s.count('#')


# Akorlar: (bas, akor sesleri). Hüzünlü duyulmasın diye minör akor kullanılmaz.
AK = {'C': ('C2', 'G3 C4 E4 G4'), 'G': ('G2', 'G3 B3 D4 G4'), 'F': ('F2', 'A3 C4 F4 A4'), 'E': ('E2', 'G3 C4 E4 G4'), 'B': ('B1', 'G3 B3 D4 G4')}

TARZ = {
    # çalgılar: ezgi, parıltı, eşlik, bas, yastık; b: ikinci bölüm ezgisi
    'neseli': dict(bpm=112, ezgi=12, ikinci=73, eslik=24, bas=32, yastik=48, salinim=0.0, davul=2, arpej=0),
    'umut': dict(bpm=100, ezgi=0, ikinci=11, eslik=0, bas=33, yastik=89, salinim=0.0, davul=1, arpej=1),
    'merak': dict(bpm=120, ezgi=45, ikinci=71, eslik=45, bas=32, yastik=48, salinim=0.16, davul=2, arpej=0),
}
# Ezgi: ölçü başına "nota:vuruş" ("-" sus).
A = [('C', 'E5:.5 G5:.5 C6:1 G5:.5 E5:.5 G5:1'), ('B', 'D5:.5 G5:.5 B5:1 G5:.5 D5:.5 G5:1'), ('F', 'C5:.5 F5:.5 A5:1 F5:.5 G5:.5 A5:1'), ('G', 'B5:1.5 A5:.5 G5:1 -:1'),
     ('C', 'E5:.5 G5:.5 C6:1 G5:.5 E5:.5 G5:1'), ('B', 'D5:.5 G5:.5 D6:1 B5:.5 G5:.5 B5:1'), ('F', 'A5:.5 C6:.5 A5:.5 F5:.5 A5:1 G5:1'), ('C', 'C6:2 -:2')]
B = [('F', 'A5:1.5 G5:.5 F5:1 A5:1'), ('E', 'G5:3 -:1'), ('F', 'A5:1 C6:1 A5:1 F5:1'), ('G', 'G5:3 -:1'),
     ('F', 'A5:1.5 G5:.5 F5:1 A5:1'), ('E', 'G5:1 C6:2 G5:1'), ('F', 'A5:1 G5:1 F5:1 A5:1'), ('G', 'B5:1 D6:2 -:1')]


def uret(cikti, sure, tarz='umut'):
    t = TARZ[tarz]
    random.seed(7)
    son = sure - 3.4  # son akorun vurulduğu an
    n = max(12, round(son / (240 / t['bpm'])))
    vurus = son / n / 4  # saniye
    olay = []  # (sn, ileti)

    def cal(kanal, p, b, uz, guc):
        k = b % 1
        if t['salinim'] and abs(k - .5) < .01:
            b += t['salinim']
        s = max(0, b * vurus + random.uniform(-.006, .006))
        g = max(1, min(127, round(guc + random.uniform(-6, 6))))
        olay.append((s, 1, mido.Message('note_on', channel=kanal, note=p, velocity=g)))
        olay.append((s + max(.05, uz * vurus * .95), 0, mido.Message('note_off', channel=kanal, note=p)))

    # Kanallar: 0 ezgi, 1 ikinci ezgi, 2 eşlik, 3 bas, 4 yastık, 5 parıltı (çan), 9 vurmalı
    for k, (prog, vol, pan) in enumerate([(t['ezgi'], 100, 58), (t['ikinci'], 82, 72), (t['eslik'], 74, 40), (t['bas'], 96, 64), (t['yastik'], 46, 64), (9, 60, 88)]):
        olay += [(0, -1, mido.Message('program_change', channel=k, program=prog)), (0, -1, mido.Message('control_change', channel=k, control=7, value=vol)),
                 (0, -1, mido.Message('control_change', channel=k, control=10, value=pan)), (0, -1, mido.Message('control_change', channel=k, control=91, value=45))]
    # Biçim: 4 ölçü giriş, sonra A A' B döner; son 8 ölçü mutlaka A (tam biter).
    plan = [('giris', x) for x in A[:4]]
    dizi = [('a', x) for x in A] + [('b', x) for x in B] + [('a2', x) for x in A]
    while len(plan) < n:
        plan += dizi
    plan = plan[:max(4, n - 8)] + [('a2', x) for x in A][-min(8, n - 4):]
    plan = plan[:n]
    for i, (bol, (ak, ez)) in enumerate(plan):
        o = i * 4
        bas, sesler = nota(AK[ak][0]) + 12, [nota(x) for x in AK[ak][1].split()]
        dolu = bol != 'giris'
        # bas: 1 ve 3, dolu bölümde 4'ün yarısında geçiş
        cal(3, bas, o, 1.4, 88); cal(3, bas + (7 if ak in 'CFG' else 0), o + 2, 1.2, 78)
        if dolu:
            cal(3, bas, o + 3.5, .4, 66)
        # eşlik
        if t['arpej']:
            for j, s in enumerate([0, 2, 1, 3, 2, 3, 1, 2]):
                cal(2, sesler[s], o + j * .5, .9, 62 if j % 4 else 72)
        else:
            for b, g in ([(0, 70), (1, 58), (1.5, 50), (2.5, 56), (3, 62), (3.5, 48)] if t['eslik'] == 24 else [(1, 64), (3, 64), (3.5, 48)]):
                for j, s in enumerate(sesler):
                    cal(2, s, o + b + j * .012, .45, g - j * 2)
        if dolu:
            for s in sesler[:3]:
                cal(4, s + 12, o, 4, 48)
        # ezgi
        b = o
        kan = 1 if bol == 'b' else 0
        for p in ez.split():
            ad, uz = p.split(':'); uz = float(uz)
            if ad != '-' and (dolu or tarz != 'umut'):
                cal(kan, nota(ad) - (12 if kan == 1 and t['ikinci'] == 71 else 0), b, uz, (92 if b % 2 == 0 else 80) - (14 if bol == 'giris' else 0))
                if bol == 'a2' and b % 1 == 0:
                    cal(5, nota(ad) + 12, b, uz, 52)
            b += uz
        # vurmalı: marakas, el çırpma, yumuşak davul; bölüm sonunda küçük geçiş
        if dolu:
            for j in range(8):
                cal(9, 70, o + j * .5, .2, 46 if j % 2 else 34)
            cal(9, 36, o, .3, 74); cal(9, 36, o + 2.5 if t['davul'] == 2 else o + 2, .3, 62)
            if t['davul'] == 2:
                cal(9, 39, o + 1, .3, 50); cal(9, 39, o + 3, .3, 54)
            else:
                cal(9, 37, o + 1, .3, 42); cal(9, 37, o + 3, .3, 46)
        if i + 1 < n and plan[i + 1][0] != bol:
            cal(9, 81, o + 3, 1, 44)
    # kapanış: yukarı koşan üç nota ve son akor
    f = n * 4
    for j, x in enumerate(['G5', 'C6', 'E6']):
        cal(5, nota(x), f - .75 + j * .25, .5, 60)
    for x in ['C4', 'E4', 'G4', 'C5']:
        cal(2, nota(x), f, 5, 74)
    cal(0, nota('C6'), f, 4, 92); cal(5, nota('C6'), f, 4, 66); cal(3, nota('C3'), f, 5, 88); cal(9, 81, f, 2, 50)
    for x in ['C4', 'G4', 'E5']:
        cal(4, nota(x), f, 6, 50)
    mid = mido.MidiFile(ticks_per_beat=1000); iz = mido.MidiTrack(); mid.tracks.append(iz)
    iz.append(mido.MetaMessage('set_tempo', tempo=1000000))  # 1 vuruş = 1 sn
    onceki = 0
    for s, _, m in sorted(olay, key=lambda x: (x[0], x[1])):
        tik = round(s * 1000); iz.append(m.copy(time=tik - onceki)); onceki = tik
    with tempfile.TemporaryDirectory() as d:
        mid.save(d + '/m.mid')
        subprocess.run(['fluidsynth', '-ni', '-q', '-g', '0.6', '-r', '48000', '-o', 'synth.reverb.room-size=0.5', '-o', 'synth.reverb.level=0.5', '-F', d + '/m.wav', SF, d + '/m.mid'], check=True, stdout=subprocess.DEVNULL)
        subprocess.run(['ffmpeg', '-v', 'error', '-y', '-i', d + '/m.wav', '-af',
                        f'highpass=f=45,equalizer=f=2600:t=q:w=1:g=-2,acompressor=threshold=-18dB:ratio=2:attack=15:release=200,loudnorm=I=-18:TP=-2:LRA=9,apad,atrim=0:{sure},afade=t=out:st={sure - .9:.2f}:d=0.9,aresample=48000', '-ar', '48000', cikti], check=True)
    print(f'{cikti}: {tarz}, {n} ölçü, {60 / vurus:.0f} vuruş/dk')


if __name__ == '__main__':
    uret(sys.argv[1], float(sys.argv[2]), *(sys.argv[3:4]))
