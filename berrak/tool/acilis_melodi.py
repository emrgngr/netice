"""Açılış melodisi (özgün; video müziği muzik.py ile aynı ses dünyası: piyano + çan, do majör).

python3 tool/acilis_melodi.py  →  assets/sounds/acilis.mp3
Vuruşlar lib/ui/splash.dart zamanlarına oturur: taneler yerine giderken çıkan notalar, 1,40 sn'de pırıltı
(akor + çan), 1,70 ve 1,96'da ad belirirken iki nota; sonra söner.
"""
import subprocess
import tempfile

import mido

SF = '/usr/share/sounds/sf2/FluidR3_GM.sf2'
ERKEN = .08  # oynatıcının başlama gecikmesi
# (kanal, nota, sn, uzunluk, güç) kanal: 0 piyano, 1 çan, 2 yumuşak yastık
NOTA = [(2, 60, .15, 3.4, 40), (2, 67, .15, 3.4, 36),
        (0, 72, .56, .9, 58), (0, 76, .84, .9, 66), (0, 79, 1.12, .9, 74),
        (0, 36, 1.40, 2.6, 78), (0, 48, 1.40, 2.6, 72), (0, 55, 1.40, 2.6, 62), (0, 64, 1.40, 2.6, 62), (0, 84, 1.40, .5, 92),
        (1, 84, 1.40, 2, 70), (1, 96, 1.42, 2, 48), (2, 76, 1.35, 2.2, 44),
        (0, 86, 1.68, .4, 78), (0, 88, 1.96, 2.2, 88), (0, 79, 1.96, 2.2, 56), (1, 100, 1.98, 2, 40)]


def main():
    olay = []
    for k, (prog, vol, pan) in enumerate([(0, 112, 60), (9, 70, 82), (89, 58, 64)]):
        olay += [(0, 0, mido.Message('program_change', channel=k, program=prog)), (0, 0, mido.Message('control_change', channel=k, control=7, value=vol)),
                 (0, 0, mido.Message('control_change', channel=k, control=10, value=pan)), (0, 0, mido.Message('control_change', channel=k, control=91, value=70))]
    for k, n, t, u, g in NOTA:
        t = max(0, t - ERKEN)
        olay += [(t, 2, mido.Message('note_on', channel=k, note=n, velocity=g)), (t + u, 1, mido.Message('note_off', channel=k, note=n))]
    mid = mido.MidiFile(ticks_per_beat=1000); iz = mido.MidiTrack(); mid.tracks.append(iz)
    iz.append(mido.MetaMessage('set_tempo', tempo=1000000)); son = 0
    for t, _, m in sorted(olay, key=lambda x: (x[0], x[1])):
        iz.append(m.copy(time=round(t * 1000) - son)); son = round(t * 1000)
    with tempfile.TemporaryDirectory() as d:
        mid.save(d + '/m.mid')
        subprocess.run(['fluidsynth', '-ni', '-q', '-g', '0.7', '-r', '44100', '-o', 'synth.reverb.room-size=0.6', '-F', d + '/m.wav', SF, d + '/m.mid'], check=True, stdout=subprocess.DEVNULL)
        # Tepe -3 dB; ses ani değil, yumuşak söner.
        subprocess.run(['ffmpeg', '-v', 'error', '-y', '-i', d + '/m.wav', '-af',
                        'highpass=f=35,volume=9dB,alimiter=limit=0.7:level=false,apad,atrim=0:4.2,afade=t=out:st=2.9:d=1.3:curve=qsin',
                        '-c:a', 'libmp3lame', '-b:a', '160k', '-write_xing', '0', 'assets/sounds/acilis.mp3'], check=True)


if __name__ == '__main__':
    main()
