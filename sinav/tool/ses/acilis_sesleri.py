"""Netice Sınav açılış sesleri (stereo, yankılı, 44.1 kHz).

Animasyon 3,2 sn: beş harf dairesi 0,51 / 0,74 / 0,96 / 1,18 / 1,41 sn'de
dolar, harfler 1,73–2,37 sn arasında SINAV yazısına dönüşür, onay anı 2,38 sn.

Çeşitler (assets/sounds/acilis_<ad>.mp3):
  birlesik   sinematik + enerjik (varsayılan)
  sinematik  tel tınısı (Karplus-Strong) + yükselen hava + sıcak akor ve alt vuruş
  piyano     yumuşak piyano arpeji + Cmaj9 akoru
  kristal    cam/celesta çanları + ışıltı + yumuşak pad
  enerjik    modern logo vuruşu: süzgeçli synth notaları, davul ve el çırpma
  (klasik    eski ses: tool/ses/acilis_sesi.py → acilis_sinav.mp3)

python3 tool/ses/acilis_sesleri.py [ad ...]
"""
import os
import subprocess
import sys
import wave

import numpy as np

SR = 44100
DUR = 4.4
FILLS = [3.2 * (0.14 + 0.07 * i) + 0.06 for i in range(5)]
MORPH = (3.2 * 0.54, 3.2 * 0.74)
HIT = 3.2 * 0.745
HERE = os.path.dirname(os.path.abspath(__file__))
OUT_DIR = os.path.join(HERE, '..', '..', 'assets', 'sounds')


def midi(n):
    return 440.0 * 2 ** ((n - 69) / 12)


class Mix:
    def __init__(self):
        self.L = np.zeros(int(SR * DUR))
        self.R = np.zeros(int(SR * DUR))

    def add(self, start, sig, amp=1.0, pan=0.0):
        """pan -1 sol … +1 sağ (eşit güç)."""
        s = int(start * SR)
        if s >= len(self.L):
            return
        e = min(len(self.L), s + len(sig))
        a = (pan + 1) * np.pi / 4
        self.L[s:e] += sig[:e - s] * amp * np.cos(a)
        self.R[s:e] += sig[:e - s] * amp * np.sin(a)


def env_adsr(n, a=0.005, d=0.3, s=0.6, r=0.4):
    t = np.arange(n) / SR
    total = n / SR
    e = np.where(t < a, t / a, np.where(t < a + d, 1 - (1 - s) * (t - a) / d, s))
    rel = np.clip((total - t) / r, 0, 1)
    return e * rel


def lowpass(x, cutoff):
    """Tek kutuplu alçak geçiren (cutoff sabit ya da dizi)."""
    c = np.broadcast_to(np.asarray(cutoff, dtype=float), x.shape)
    k = 1 - np.exp(-2 * np.pi * c / SR)
    y = np.empty_like(x)
    acc = 0.0
    for i in range(len(x)):
        acc += k[i] * (x[i] - acc)
        y[i] = acc
    return y


def lp2(x, cutoff):
    return lowpass(lowpass(x, cutoff), cutoff)


def pluck(freq, length=1.6, bright=0.5, seed=0):
    """Karplus-Strong tel: gerçek tel tınısı."""
    rng = np.random.default_rng(seed)
    n = int(length * SR)
    p = int(SR / freq)
    buf = rng.uniform(-1, 1, p)
    buf = lowpass(buf, 2000 + 9000 * bright)
    out = np.empty(n)
    decay = 0.996
    idx = 0
    for i in range(n):
        v = buf[idx]
        nxt = buf[(idx + 1) % p]
        buf[idx] = decay * 0.5 * (v + nxt)
        out[i] = v
        idx = (idx + 1) % p
    out *= np.minimum(np.arange(n) / (0.002 * SR), 1)
    return out / (np.max(np.abs(out)) + 1e-9)


def piano(freq, length=2.4, vel=1.0):
    """Hafif uyumsuz kısmilerle piyano benzeri nota + çekiç sesi."""
    n = int(length * SR)
    t = np.arange(n) / SR
    B = 0.0004
    out = np.zeros(n)
    for k in range(1, 12):
        fk = freq * k * np.sqrt(1 + B * k * k)
        if fk > 16000:
            break
        amp = (1 / k ** 1.1) * (0.6 + 0.4 * vel)
        dec = 1.2 + 0.9 * k * (freq / 440) ** 0.5
        # iki tel hafif akort farkı → doğal dalgalanma
        out += amp * np.exp(-t * dec) * (np.sin(2 * np.pi * fk * t) + 0.6 * np.sin(2 * np.pi * fk * 1.0012 * t + 0.3))
    hammer = np.random.default_rng(int(freq)).normal(0, 1, n) * np.exp(-t * 180) * 0.25
    out += lowpass(hammer, 3000)
    out *= np.minimum(t / 0.003, 1) * np.clip((length - t) / 0.3, 0, 1)
    return out / (np.max(np.abs(out)) + 1e-9)


def fm_bell(freq, length=2.6, index=3.0, ratio=3.5):
    n = int(length * SR)
    t = np.arange(n) / SR
    ienv = index * np.exp(-t * 3.0)
    mod = np.sin(2 * np.pi * freq * ratio * t) * ienv
    out = np.sin(2 * np.pi * freq * t + mod) * np.exp(-t * 2.2)
    out += 0.25 * np.sin(2 * np.pi * freq * 2.76 * t) * np.exp(-t * 4)
    out *= np.minimum(t / 0.002, 1)
    return out / (np.max(np.abs(out)) + 1e-9)


def supersaw(freq, length, voices=7, detune=0.012, seed=1):
    rng = np.random.default_rng(seed)
    n = int(length * SR)
    t = np.arange(n) / SR
    out = np.zeros(n)
    for v in range(voices):
        d = 1 + detune * (v - (voices - 1) / 2) / ((voices - 1) / 2)
        ph = rng.uniform(0, 1)
        out += 2 * ((freq * d * t + ph) % 1) - 1
    return out / voices


def pad(freqs, length, cutoff_from=600, cutoff_to=3500, a=0.25, r=1.2):
    n = int(length * SR)
    sig = sum(supersaw(f, length, seed=i) for i, f in enumerate(freqs)) / len(freqs)
    cut = np.linspace(cutoff_from, cutoff_to, n) ** 1.0
    sig = lp2(sig, cut)
    return sig * env_adsr(n, a=a, d=0.4, s=0.8, r=r)


def noise_riser(length, f0=300, f1=7000, seed=5):
    n = int(length * SR)
    x = np.random.default_rng(seed).normal(0, 1, n)
    cut = np.geomspace(f0, f1, n)
    y = lp2(x, cut) - lp2(x, cut * 0.25)
    e = (np.arange(n) / n) ** 2.2
    return y * e / (np.max(np.abs(y * e)) + 1e-9)


def kick(length=0.6):
    n = int(length * SR)
    t = np.arange(n) / SR
    f = 45 + 110 * np.exp(-t * 28)
    ph = 2 * np.pi * np.cumsum(f) / SR
    out = np.sin(ph) * np.exp(-t * 6.5)
    click = np.random.default_rng(9).normal(0, 1, n) * np.exp(-t * 400) * 0.3
    return np.tanh(1.6 * (out + click))


def sub_boom(length=1.8):
    n = int(length * SR)
    t = np.arange(n) / SR
    f = 38 + 30 * np.exp(-t * 8)
    return np.sin(2 * np.pi * np.cumsum(f) / SR) * np.exp(-t * 2.2) * np.minimum(t / 0.01, 1)


def clap(length=0.4, seed=11):
    n = int(length * SR)
    t = np.arange(n) / SR
    x = np.random.default_rng(seed).normal(0, 1, n)
    x = lp2(x, 5000) - lp2(x, 900)
    e = np.zeros(n)
    for off in (0, 0.011, 0.022):
        e += np.where(t >= off, np.exp(-(t - off) * 70), 0)
    e += np.exp(-t * 14) * 0.5
    return x * e / (np.max(np.abs(x * e)) + 1e-9)


def reverb(L, R, size=2.2, mix=0.28, predelay=0.02, damp=6000):
    """Sentetik oda yankısı: kanal başına farklı sönen gürültü (geniş stereo)."""
    n = int(size * SR)
    t = np.arange(n) / SR
    out = []
    for ch, seed in ((L, 21), (R, 22)):
        ir = np.random.default_rng(seed).normal(0, 1, n) * np.exp(-t * 6.9 / size)
        ir = lowpass(ir, damp)
        ir = np.concatenate([np.zeros(int(predelay * SR)), ir])
        ir /= np.sqrt(np.sum(ir ** 2))
        m = len(ch) + len(ir) - 1
        N = 1 << (m - 1).bit_length()
        wet = np.fft.irfft(np.fft.rfft(ch, N) * np.fft.rfft(ir, N), N)[:len(ch)]
        out.append(ch * (1 - mix) + wet * mix * 1.4)
    return out


def master(L, R, name):
    L, R = reverb(L, R)
    # hafif "glue": yumuşak doyum + normalize + sonda yumuşak kısma
    peak = max(np.max(np.abs(L)), np.max(np.abs(R))) + 1e-9
    L, R = np.tanh(1.3 * L / peak) / np.tanh(1.3), np.tanh(1.3 * R / peak) / np.tanh(1.3)
    g = 0.89 / max(np.max(np.abs(L)), np.max(np.abs(R)))
    L, R = L * g, R * g
    fade = int(0.6 * SR)
    L[-fade:] *= np.linspace(1, 0, fade) ** 2
    R[-fade:] *= np.linspace(1, 0, fade) ** 2
    pcm = (np.stack([L, R], axis=1) * 32767).astype(np.int16)
    tmp = os.path.join(HERE, f'acilis_{name}.wav')
    with wave.open(tmp, 'wb') as w:
        w.setnchannels(2)
        w.setsampwidth(2)
        w.setframerate(SR)
        w.writeframes(pcm.tobytes())
    mp3 = os.path.join(OUT_DIR, f'acilis_{name}.mp3')
    # Hepsi aynı algılanan yükseklikte (-16 LUFS, tepe -1 dB).
    subprocess.run(['ffmpeg', '-y', '-loglevel', 'error', '-i', tmp, '-af', 'loudnorm=I=-16:TP=-1:LRA=11', '-ar', str(SR),
                    '-codec:a', 'libmp3lame', '-q:a', '0', mp3], check=True)
    os.remove(tmp)
    print(mp3)


PANS = [-0.6, -0.3, 0.0, 0.3, 0.6]


def sinematik():
    m = Mix()
    notes = [60, 62, 64, 67, 72]
    for i, (st, n) in enumerate(zip(FILLS, notes)):
        m.add(st, pluck(midi(n + 12), 1.8, bright=0.55, seed=i), amp=0.32, pan=PANS[i])
        m.add(st, pluck(midi(n), 1.8, bright=0.3, seed=10 + i), amp=0.14, pan=-PANS[i] * 0.5)
    m.add(0.9, noise_riser(HIT - 0.9 + 0.05), amp=0.07, pan=-0.2)
    m.add(0.95, noise_riser(HIT - 0.95 + 0.05, seed=6), amp=0.07, pan=0.2)
    m.add(HIT, sub_boom(), amp=0.55)
    m.add(HIT, pad([midi(48), midi(55), midi(60), midi(64), midi(67), midi(74)], 2.0, 900, 3200, a=0.02, r=1.4), amp=0.42)
    for k, n in enumerate([84, 88, 91, 96]):
        m.add(HIT + 0.03 * k, fm_bell(midi(n), 2.0, index=1.5, ratio=2.0), amp=0.07, pan=PANS[k + 1] * 0.8)
    master(m.L, m.R, 'sinematik')


def piyano():
    m = Mix()
    notes = [60, 64, 67, 71, 74]
    for i, (st, n) in enumerate(zip(FILLS, notes)):
        m.add(st, piano(midi(n), 2.6, vel=0.6 + 0.08 * i), amp=0.32, pan=PANS[i] * 0.6)
    for k, n in enumerate([36, 48, 55, 59, 62, 64, 67, 76]):
        m.add(HIT + 0.012 * k, piano(midi(n), 2.0, vel=1.0), amp=0.20 if n > 40 else 0.26, pan=(k / 7 - 0.5) * 0.8)
    m.add(HIT - 0.1, pad([midi(48), midi(55), midi(64), midi(71)], 2.0, 500, 1600, a=0.3, r=1.2), amp=0.16)
    master(m.L, m.R, 'piyano')


def kristal():
    m = Mix()
    notes = [76, 79, 81, 83, 88]
    for i, (st, n) in enumerate(zip(FILLS, notes)):
        m.add(st, fm_bell(midi(n), 2.4, index=2.2, ratio=3.5), amp=0.24, pan=PANS[i])
        m.add(st + 0.09, fm_bell(midi(n + 12), 1.2, index=1.0, ratio=2.0), amp=0.06, pan=-PANS[i])
    rng = np.random.default_rng(4)
    for k in range(18):
        st = MORPH[0] + (MORPH[1] - MORPH[0]) * k / 18
        m.add(st, fm_bell(midi(rng.choice([88, 91, 93, 95, 100])), 0.7, index=1.2, ratio=2.0), amp=0.035, pan=rng.uniform(-0.9, 0.9))
    for k, n in enumerate([64, 71, 76, 79, 83, 88]):
        m.add(HIT + 0.02 * k, fm_bell(midi(n), 2.4, index=2.0, ratio=3.5), amp=0.12, pan=(k / 5 - 0.5))
    m.add(HIT - 0.05, pad([midi(52), midi(59), midi(64), midi(68)], 2.0, 700, 2600, a=0.15, r=1.3), amp=0.22)
    m.add(HIT, sub_boom(1.4), amp=0.25)
    master(m.L, m.R, 'kristal')


def synth_pluck(freq, length=0.9, seed=0):
    n = int(length * SR)
    t = np.arange(n) / SR
    sig = supersaw(freq, length, voices=5, detune=0.008, seed=seed)
    cut = 300 + 6500 * np.exp(-t * 9)
    return lp2(sig, cut) * np.exp(-t * 3.5) * np.minimum(t / 0.002, 1)


def enerjik():
    m = Mix()
    notes = [64, 67, 69, 71, 76]
    for i, (st, n) in enumerate(zip(FILLS, notes)):
        m.add(st, synth_pluck(midi(n), seed=i), amp=0.36, pan=PANS[i] * 0.7)
        m.add(st, kick(0.25) * 0.5, amp=0.18)
    m.add(MORPH[0] - 0.1, noise_riser(HIT - MORPH[0] + 0.1, 500, 9000), amp=0.10)
    m.add(HIT, kick(), amp=0.62)
    m.add(HIT, clap(), amp=0.35)
    m.add(HIT, pad([midi(52), midi(59), midi(64), midi(67), midi(71)], 1.6, 3500, 900, a=0.005, r=1.0), amp=0.38)
    m.add(HIT, synth_pluck(midi(88), 1.2, seed=7), amp=0.16, pan=0.3)
    m.add(HIT + 0.12, synth_pluck(midi(95), 1.0, seed=8), amp=0.1, pan=-0.3)
    master(m.L, m.R, 'enerjik')


def birlesik():
    """Sinematik + Enerjik: tel ve synth notaları, harflerde hafif vuruş,
    yükselen hava; onay anında davul + el çırpma + derin vuruş, sıcak akor ve çanlar."""
    m = Mix()
    notes = [64, 67, 69, 71, 76]
    for i, (st, n) in enumerate(zip(FILLS, notes)):
        m.add(st, pluck(midi(n + 12), 1.6, bright=0.55, seed=i), amp=0.26, pan=PANS[i])
        m.add(st, synth_pluck(midi(n), 0.8, seed=i), amp=0.22, pan=-PANS[i] * 0.6)
        m.add(st, kick(0.25), amp=0.10 + 0.02 * i)
    m.add(MORPH[0] - 0.3, noise_riser(HIT - MORPH[0] + 0.3, 400, 8000), amp=0.08, pan=-0.2)
    m.add(MORPH[0] - 0.25, noise_riser(HIT - MORPH[0] + 0.25, 400, 8000, seed=6), amp=0.08, pan=0.2)
    m.add(HIT, kick(), amp=0.55)
    m.add(HIT, clap(), amp=0.26)
    m.add(HIT, sub_boom(), amp=0.40)
    m.add(HIT, pad([midi(52), midi(59), midi(64), midi(67), midi(71), midi(76)], 2.0, 2800, 1100, a=0.01, r=1.3), amp=0.40)
    m.add(HIT, synth_pluck(midi(88), 1.2, seed=7), amp=0.12, pan=0.3)
    for k, n in enumerate([88, 91, 95, 100]):
        m.add(HIT + 0.03 * k, fm_bell(midi(n), 2.0, index=1.5, ratio=2.0), amp=0.06, pan=PANS[k + 1] * 0.8)
    master(m.L, m.R, 'birlesik')


ALL = {'birlesik': birlesik, 'sinematik': sinematik, 'piyano': piyano, 'kristal': kristal, 'enerjik': enerjik}

if __name__ == '__main__':
    for name in (sys.argv[1:] or ALL):
        ALL[name]()
