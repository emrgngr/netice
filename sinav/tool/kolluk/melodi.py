"""Netice Kolluk açılış melodileri (yalnız bu uygulamada; diğer uygulamalarda yok).

Animasyonla aynı zaman çizelgesi (SplashBeat): şerit notaları note(i) =
0,508 + 0,223·i − 0,04 sn, vuruş 2,36 sn. Hepsi sentezlenir (telifsiz).

  python3 tool/kolluk/melodi.py <çıktı klasörü>
  → kolluk_gorev.wav, kolluk_operasyon.wav (ffmpeg ile mp3'e çevrilir)
"""
import sys
import wave
from pathlib import Path

import numpy as np

SR = 44100
SURE = 4.4
N = int(SR * SURE)
rng = np.random.default_rng(7)


def note(i):
    return 0.508 + 0.223 * i - 0.04


HIT = 2.36
BEAT = 0.223


def hz(m):
    return 440.0 * 2 ** ((m - 69) / 12)


def env(n, a, d, sus=0.0, rel=None):
    t = np.arange(n) / SR
    e = np.minimum(1, t / max(a, 1e-4)) * (sus + (1 - sus) * np.exp(-t / d))
    if rel:
        e *= np.clip((n / SR - t) / rel, 0, 1)
    return e


def brass(f, dur, bright=1.0, det=(0.0,), a=0.012, d=0.25, sus=0.35):
    n = int(dur * SR)
    t = np.arange(n) / SR
    out = np.zeros(n)
    # Parlaklık atakta açılır (bakır üflemeli hissi).
    b = np.minimum(1, t / 0.05) * bright
    for dc in det:
        ff = f * 2 ** (dc / 1200)
        for k in range(1, 22):
            if ff * k > 12000:
                break
            w = (1 / k) * np.exp(-(k - 1) * (1.15 - 0.75 * b) * 0.35)
            out += w * np.sin(2 * np.pi * ff * k * t + k * 0.3)
    out /= len(det)
    return out * env(n, a, d, sus, rel=0.06)


def kick(dur=0.35, amp=1.0):
    n = int(dur * SR)
    t = np.arange(n) / SR
    f = 45 + 120 * np.exp(-t / 0.035)
    ph = 2 * np.pi * np.cumsum(f) / SR
    return amp * np.sin(ph) * np.exp(-t / 0.12) + 0.3 * amp * rng.standard_normal(n) * np.exp(-t / 0.004)


def snare(dur=0.22, amp=0.6):
    n = int(dur * SR)
    t = np.arange(n) / SR
    w = rng.standard_normal(n)
    noise = 0.5 * w + 0.5 * np.diff(w, prepend=0)
    return amp * (0.55 * noise * np.exp(-t / 0.06) + 0.5 * np.sin(2 * np.pi * 190 * t) * np.exp(-t / 0.05))


def timpani(f=73.4, dur=0.9, amp=0.9):
    n = int(dur * SR)
    t = np.arange(n) / SR
    ff = f * (1 + 0.06 * np.exp(-t / 0.05))
    ph = 2 * np.pi * np.cumsum(ff) / SR
    return amp * (np.sin(ph) + 0.4 * np.sin(1.5 * ph) + 0.2 * np.sin(2 * ph)) * np.exp(-t / 0.35) * np.minimum(1, t / 0.004)


def crash(dur=2.2, amp=0.35):
    n = int(dur * SR)
    t = np.arange(n) / SR
    x = np.diff(rng.standard_normal(n), prepend=0)
    return amp * x * np.exp(-t / 0.45) * np.minimum(1, t / 0.002)


def riser(dur, amp=0.25):
    n = int(dur * SR)
    x = rng.standard_normal(n)
    y = np.zeros(n)
    s = 0.0
    for i in range(n):
        a = 0.02 + 0.6 * (i / n) ** 2
        s += a * (x[i] - s)
        y[i] = s
    return amp * y * np.linspace(0.1, 1, n) ** 2


def roll(start, end, amp0=0.15, amp1=0.55, step=BEAT / 4):
    ev = []
    t = start
    while t < end:
        k = (t - start) / max(end - start, 1e-3)
        ev.append((t, snare(0.12, amp0 + (amp1 - amp0) * k)))
        t += step
    return ev


class Mix:
    def __init__(self):
        self.l = np.zeros(N)
        self.r = np.zeros(N)

    def add(self, t, x, pan=0.0, gain=1.0):
        i = int(t * SR)
        if i >= N:
            return
        x = x[: N - i] * gain
        self.l[i : i + len(x)] += x * np.sqrt((1 - pan) / 2) * 1.414
        self.r[i : i + len(x)] += x * np.sqrt((1 + pan) / 2) * 1.414

    def chord(self, t, notes, dur, gain=0.18, **kw):
        for j, m in enumerate(notes):
            pan = (j / max(len(notes) - 1, 1) - 0.5) * 0.7
            self.add(t, brass(hz(m), dur, det=(-7, 0, 7), **kw), pan, gain)

    def reverb(self, wet=0.22, dur=1.6):
        n = int(dur * SR)
        t = np.arange(n) / SR
        out = []
        for ch, seed in ((self.l, 1), (self.r, 2)):
            ir = np.random.default_rng(seed).standard_normal(n) * np.exp(-t / 0.45)
            ir[0] = 0
            ir /= np.sqrt(np.sum(ir**2))
            m = len(ch) + n
            k = 1 << (m - 1).bit_length()
            w = np.fft.irfft(np.fft.rfft(ch, k) * np.fft.rfft(ir, k), k)[: len(ch)]
            out.append(ch + wet * w)
        self.l, self.r = out

    def yaz(self, path):
        x = np.stack([self.l, self.r], 1)
        x = np.tanh(1.6 * x / (np.max(np.abs(x)) + 1e-9)) / np.tanh(1.6)
        fade = int(0.25 * SR)
        x[-fade:] *= np.linspace(1, 0, fade)[:, None]
        x = (x * 0.92 * 32767).astype(np.int16)
        with wave.open(str(path), 'wb') as w:
            w.setnchannels(2)
            w.setsampwidth(2)
            w.setframerate(SR)
            w.writeframes(x.tobytes())


def gorev(path):
    """Görev: majör, marş ritimli, parlak bakır; yükselen şeritler, büyük vuruş."""
    m = Mix()
    for t, s in roll(0.0, note(0) - 0.02, 0.05, 0.4, BEAT / 4):
        m.add(t, s, rng.uniform(-0.2, 0.2))
    m.add(0.0, riser(note(0)), 0, 0.4)
    D = 62
    # Şeritler: D – F# – A, sonra halka D5, kare A5+D6 akoru.
    for i, (n_, b) in enumerate([(D, 0.8), (D + 4, 0.9), (D + 7, 1.0), (D + 12, 1.0)]):
        m.add(note(i), kick(amp=0.9))
        m.add(note(i), timpani(hz(D - 24 + [0, 0, 7, 12][i]), 0.6, 0.5))
        m.chord(note(i), [n_, n_ - 12], 0.21, gain=0.2, bright=b, d=0.12, sus=0.2)
    m.add(note(4), kick(amp=1.0))
    m.add(note(4), crash(0.8, 0.07))
    m.chord(note(4), [D, D + 4, D + 7, D + 12], 0.42, gain=0.15, bright=1.0)
    # Sürüş: 16'lık bas ostinatosu, yükselen arpej, trampet ruloşu.
    t = note(4) + BEAT
    arp = [D + 7, D + 9, D + 11, D + 12, D + 14, D + 16, D + 17, D + 19]
    k = 0
    while t < HIT - 0.03:
        m.add(t, brass(hz(D - 24), BEAT / 2, bright=0.7, d=0.06, sus=0.1), 0, 0.4)
        m.add(t, brass(hz(D - 12), BEAT / 2, bright=0.8, d=0.05, sus=0.1), 0, 0.18)
        if k % 2 == 0:
            m.add(t, brass(hz(arp[min(k // 2, len(arp) - 1)]), BEAT * 0.9, bright=1.0, d=0.12, sus=0.3), 0.35 if k % 4 else -0.35, 0.26)
            m.add(t, kick(amp=0.75))
        else:
            m.chord(t, [D + 7, D + 12], BEAT / 2, gain=0.1, d=0.05, sus=0.1)
        t += BEAT / 2
        k += 1
    for t, s in roll(note(4) + BEAT, HIT - 0.02, 0.06, 0.3):
        m.add(t, s, 0.15)
    m.add(note(4) + 0.2, riser(HIT - note(4) - 0.2, 0.3), 0, 0.6)
    # Vuruş: büyük D majör, timpani, zil.
    m.add(HIT, kick(0.5, 1.2))
    m.add(HIT, timpani(hz(D - 24), 1.6, 1.0))
    m.add(HIT, crash(2.0, 0.16))
    m.chord(HIT, [D - 12, D, D + 4, D + 7, D + 12, D + 16, D + 19], 1.9, gain=0.13, bright=1.0, d=0.8, sus=0.25)
    m.add(HIT + BEAT * 2, brass(hz(D + 24), 0.9, d=0.4), 0.2, 0.08)
    m.reverb(0.15)
    m.yaz(path)


def operasyon(path):
    """Operasyon: minör, gergin ve hızlı; elektronik nabız, kahramanca majöre çözülür."""
    m = Mix()
    D = 62
    # Başlangıç: hızlı tik-tak nabzı + riser.
    t = 0.0
    while t < note(0) - 0.01:
        m.add(t, snare(0.05, 0.12), 0.3)
        t += BEAT / 2
    m.add(0.0, riser(note(0), 0.3), 0, 0.7)
    for i, n_ in enumerate([D, D + 3, D + 7, D + 10]):
        m.add(note(i), kick(amp=1.0))
        m.add(note(i), snare(0.18, 0.35), -0.1)
        m.chord(note(i), [n_, n_ - 12, n_ + 7], 0.2, gain=0.17, bright=0.95, d=0.1, sus=0.15)
    m.add(note(4), kick(amp=1.1))
    m.add(note(4), crash(0.8, 0.08))
    m.chord(note(4), [D - 2, D + 2, D + 5, D + 10], 0.4, gain=0.14)  # B♭
    # Hızlanan 16'lık sekans: Dm → B♭ → C, gerilim.
    t = note(4) + BEAT
    seq = [D, D + 3, D + 7, D + 3, D + 10, D + 7, D + 12, D + 10]
    k = 0
    while t < HIT - 0.03:
        root = D - 24 if t < HIT - BEAT * 2 else D - 22
        m.add(t, brass(hz(root), BEAT / 2, bright=0.8, d=0.05, sus=0.1), 0, 0.42)
        m.add(t, brass(hz(root + 12), BEAT / 2, bright=0.8, d=0.05, sus=0.1), 0, 0.16)
        m.add(t, brass(hz(seq[k % len(seq)] + (2 if t > HIT - BEAT * 2 else 0)), BEAT / 2, bright=1.0, d=0.07, sus=0.2), 0.4 if k % 2 else -0.4, 0.24)
        if k % 2 == 0:
            m.add(t, kick(amp=0.75))
        else:
            m.add(t, snare(0.1, 0.18), 0.1)
        t += BEAT / 2
        k += 1
    m.add(note(4) + 0.1, riser(HIT - note(4) - 0.1, 0.3), 0, 0.6)
    # Vuruş: D majöre kahramanca çözülme.
    m.add(HIT, kick(0.5, 1.3))
    m.add(HIT, timpani(hz(D - 24), 1.6, 1.0))
    m.add(HIT, crash(2.0, 0.17))
    m.chord(HIT, [D - 12, D, D + 4, D + 7, D + 12, D + 16], 1.9, gain=0.14, bright=1.0, d=0.8, sus=0.25)
    m.reverb(0.14)
    m.yaz(path)


if __name__ == '__main__':
    out = Path(sys.argv[1] if len(sys.argv) > 1 else '.')
    out.mkdir(parents=True, exist_ok=True)
    gorev(out / 'kolluk_gorev.wav')
    operasyon(out / 'kolluk_operasyon.wav')
