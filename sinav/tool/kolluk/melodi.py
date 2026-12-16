"""Netice Kolluk açılış melodileri (yalnız bu uygulamada; diğer uygulamalarda yok).

Animasyonla aynı zaman çizelgesi (SplashBeat): şerit notaları note(i) =
0,508 + 0,223·i − 0,04 sn, vuruş 2,36 sn. Hepsi sentezlenir (telifsiz).

  python3 tool/kolluk/melodi.py <çıktı klasörü>
  → kolluk_muhur.wav, kolluk_toren.wav, kolluk_gorev.wav, kolluk_operasyon.wav (ffmpeg ile mp3'e çevrilir)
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


def gong(dur=3.0, amp=0.35, f=55.0):
    n = int(dur * SR)
    t = np.arange(n) / SR
    out = np.zeros(n)
    for k, (r, d) in enumerate([(1, 2.2), (1.47, 1.6), (2.09, 1.3), (2.56, 1.0), (3.12, 0.8), (4.03, 0.6), (5.4, 0.4)]):
        out += np.sin(2 * np.pi * f * r * t + k) * np.exp(-t / d) / (1 + k * 0.5)
    return amp * out * np.minimum(1, t / 0.08)


def pad(f, dur, a=0.5, amp=1.0):
    """Koyu yaylı/koro dokusu: yavaş atak, az üst harmonik."""
    n = int(dur * SR)
    t = np.arange(n) / SR
    out = np.zeros(n)
    for dc in (-9, -3, 4, 10):
        ff = f * 2 ** (dc / 1200)
        for k in range(1, 9):
            out += (1 / k**1.6) * np.sin(2 * np.pi * ff * k * t + dc + k)
    e = np.minimum(1, t / a) * np.clip((dur - t) / 0.4, 0, 1)
    return amp * out / 4 * e


def toren(path):
    """Tören: ağır ve resmî. Koyu bakır üflemeliler, derin timpani, gong;
    re minör → si bemol → la → re majör (tören finali)."""
    m = Mix()
    D = 50  # re2 bölgesi: ağır, derin
    # Şeritler: üç ağır timpani vuruşu, her biri bir öncekinden güçlü.
    for i in range(3):
        g = 0.55 + 0.2 * i
        m.add(note(i), timpani(hz(D - 12 + [0, 0, 7][i]), 1.0, 0.9 * g))
        m.add(note(i), kick(0.4, 0.5 * g))
    # Re minör: alçak bakır ve koyu yaylılar, yavaşça büyür.
    m.add(note(0), pad(hz(D - 12), HIT - note(0) + 0.1, a=0.8, amp=0.32), 0)
    m.chord(note(0), [D, D + 3, D + 7], note(4) - note(0) + 0.05, gain=0.1, bright=0.35, a=0.18, d=1.2, sus=0.7)
    # Kare: si bemol majör; borular üstte fa.
    m.add(note(4), timpani(hz(D - 14), 1.2, 0.9))
    m.add(note(4), gong(1.6, 0.12, 46))
    m.chord(note(4), [D - 4, D + 2, D + 5, D + 10], 0.55, gain=0.11, bright=0.45, a=0.08, d=1.0, sus=0.7)
    m.add(note(4), brass(hz(D + 15), 0.55, bright=0.55, det=(-5, 5), a=0.07, d=1.0, sus=0.7), 0.15, 0.1)
    # La majör (yeden); timpani tremolosu ile vuruşa doğru gerilim.
    la = note(4) + 0.5
    m.chord(la, [D - 5, D + 1, D + 4, D + 7], HIT - la + 0.02, gain=0.12, bright=0.5, a=0.08, d=1.0, sus=0.75)
    m.add(la, brass(hz(D + 14), HIT - la + 0.02, bright=0.6, det=(-5, 5), a=0.07, d=1.0, sus=0.8), 0.15, 0.11)
    t = la
    k = 0
    while t < HIT - 0.02:
        kk = (t - la) / (HIT - la)
        m.add(t, timpani(hz(D - 17), 0.25, 0.15 + 0.55 * kk), 0.2 if k % 2 else -0.2)
        t += 0.06
        k += 1
    # Final: re majör; tam bakır, büyük davul, gong; uzun ve ağır sönüş.
    m.add(HIT, kick(0.7, 1.3))
    m.add(HIT, timpani(hz(D - 12), 2.0, 1.1))
    m.add(HIT, gong(2.0, 0.3, 41))
    m.add(HIT, crash(2.0, 0.06))
    m.chord(HIT, [D - 12, D - 5, D, D + 4, D + 7, D + 12], 2.0, gain=0.13, bright=0.6, a=0.05, d=1.6, sus=0.45)
    m.add(HIT, brass(hz(D + 16), 2.0, bright=0.7, det=(-6, 0, 6), a=0.05, d=1.4, sus=0.4), 0.1, 0.13)
    m.add(HIT, pad(hz(D - 12), 2.0, a=0.05, amp=0.4))
    m.reverb(0.3, 2.2)
    m.yaz(path)


# ---------------------------------------------------------------------------
# Mühür: yaylılar, arp, koro ve kule çanı (öbür melodilerde olmayan çalgılar).
# ---------------------------------------------------------------------------


def yayli(f, dur, a=0.25, amp=1.0, vib=5.2):
    """Yaylı takımı: hafif vibrato, yumuşak yay atağı, dört çalgı hafif akortsuz."""
    n = int(dur * SR)
    t = np.arange(n) / SR
    out = np.zeros(n)
    for j, dc in enumerate((-6, -2, 2, 6)):
        ph0 = j * 1.7
        v = 1 + 0.0045 * np.sin(2 * np.pi * (vib + j * 0.13) * t + ph0) * np.minimum(1, t / 0.35)
        ff = f * 2 ** (dc / 1200) * v
        ph = 2 * np.pi * np.cumsum(ff) / SR
        for k in range(1, 16):
            if f * k > 9000:
                break
            out += ((-1) ** (k + 1)) / k * np.exp(-(k - 1) * 0.12) * np.sin(k * ph + ph0)
    e = np.minimum(1, t / a) * np.clip((dur - t) / 0.25, 0, 1)
    return amp * out / 4 * e


def arp(f, dur=1.6, amp=0.5):
    """Arp teli: Karplus-Strong."""
    n = int(dur * SR)
    p = max(2, int(SR / f))
    buf = rng.uniform(-1, 1, p)
    out = np.zeros(n)
    for i in range(n):
        out[i] = buf[i % p]
        buf[i % p] = 0.996 * 0.5 * (buf[i % p] + buf[(i + 1) % p])
    t = np.arange(n) / SR
    return amp * out * np.minimum(1, t / 0.002)


def koro(f, dur, a=0.4, amp=1.0):
    """Koro "aa": harmonikler sesli harf formantlarıyla (800, 1150, 2900 Hz) süzülür."""
    n = int(dur * SR)
    t = np.arange(n) / SR
    out = np.zeros(n)
    for j, dc in enumerate((-8, -3, 3, 8)):
        v = 1 + 0.004 * np.sin(2 * np.pi * (4.6 + j * 0.3) * t + j)
        ph = 2 * np.pi * np.cumsum(f * 2 ** (dc / 1200) * v) / SR
        for k in range(1, 40):
            fk = f * k
            if fk > 5000:
                break
            g = (np.exp(-((fk - 800) / 130) ** 2) + 0.6 * np.exp(-((fk - 1150) / 160) ** 2)
                 + 0.15 * np.exp(-((fk - 2900) / 300) ** 2) + 0.2 * np.exp(-((fk - 300) / 200) ** 2))
            out += g * np.sin(k * ph + j * k)
    e = np.minimum(1, t / a) * np.clip((dur - t) / 0.4, 0, 1)
    return amp * out / 4 * e


def can(f, dur=3.0, amp=0.5):
    """Kule çanı: çan kısmi sesleri (hum, prime, minör üçlü, beşli, nominal…)."""
    n = int(dur * SR)
    t = np.arange(n) / SR
    out = np.zeros(n)
    for r, g, d in [(0.5, 0.7, 2.4), (1.0, 1.0, 1.8), (1.19, 0.6, 1.4), (1.5, 0.4, 1.1),
                    (2.0, 0.8, 1.0), (2.52, 0.35, 0.7), (2.66, 0.3, 0.6), (3.01, 0.25, 0.5), (4.1, 0.15, 0.3)]:
        out += g * np.sin(2 * np.pi * f * r * t + r) * np.exp(-t / d)
    return amp * out * np.minimum(1, t / 0.003)


def muhur(path):
    """Mühür: ağır ve resmî, premium. Yaylılar yükselir, arp şeritleri yazar,
    koro kareyle girer, vuruşta kule çanı ve geniş re majör akoru."""
    m = Mix()
    D = 50
    # Alttan yayılan yaylı zemini (re minör), yavaşça büyür.
    m.add(0.0, yayli(hz(D - 12), HIT + 0.05, a=1.2, amp=0.32), -0.2)
    m.add(0.0, yayli(hz(D - 24), HIT + 0.05, a=1.4, amp=0.30), 0.0)
    m.add(0.15, yayli(hz(D + 3), HIT - 0.1, a=1.0, amp=0.16), 0.3)
    # Şeritler: üç arp akoru, yukarı doğru (re–fa–la, fa–la–re, la–re–fa).
    for i, chord in enumerate([[D + 12, D + 15, D + 19], [D + 15, D + 19, D + 24], [D + 19, D + 24, D + 27]]):
        for j, nn in enumerate(chord):
            m.add(note(i) + j * 0.018, arp(hz(nn), 1.4, 0.55), -0.4 + 0.4 * j, 1.0)
    # Halka: tek arp notası.
    m.add(note(3), arp(hz(D + 31), 1.2, 0.42), 0.3)
    # Kare: koro girer (si bemol), yaylılar si bemole geçer.
    m.add(note(4), koro(hz(D + 10), HIT - note(4) + 0.05, a=0.25, amp=0.22), -0.25)
    m.add(note(4), koro(hz(D + 14), HIT - note(4) + 0.05, a=0.3, amp=0.16), 0.25)
    m.add(note(4), yayli(hz(D - 2), HIT - note(4) + 0.05, a=0.2, amp=0.22), 0)
    # Vuruşa doğru: la majör yeden, yaylılar kreşendo.
    la = note(4) + 0.5
    m.add(la, yayli(hz(D + 13), HIT - la + 0.03, a=0.15, amp=0.18), 0.35)
    m.add(la, yayli(hz(D - 5), HIT - la + 0.03, a=0.15, amp=0.22), -0.1)
    # Arp glissandosu vuruşa koşar.
    g = [D + 7, D + 9, D + 12, D + 14, D + 16, D + 19, D + 21, D + 24, D + 26, D + 28, D + 31]
    for k, nn in enumerate(g):
        tt = HIT - 0.42 + k * 0.038
        m.add(tt, arp(hz(nn), 0.9, 0.16 + 0.012 * k), -0.5 + k * 0.1)
    # Final: kule çanı + re majör; yaylılar, koro ve derin bas.
    m.add(HIT, can(hz(D - 2), 2.1, 0.55), 0)
    m.add(HIT + 0.01, can(hz(D + 10), 2.0, 0.18), 0.25)
    for nn, pan, amp in [(D - 24, 0, 0.35), (D - 12, -0.2, 0.3), (D - 5, 0.2, 0.2), (D, -0.3, 0.22), (D + 4, 0.3, 0.2), (D + 7, -0.1, 0.16), (D + 12, 0.15, 0.14)]:
        m.add(HIT, yayli(hz(nn), 2.0, a=0.05, amp=amp), pan)
    m.add(HIT, koro(hz(D + 12), 2.0, a=0.08, amp=0.2), -0.2)
    m.add(HIT, koro(hz(D + 16), 2.0, a=0.08, amp=0.16), 0.2)
    m.reverb(0.34, 2.4)
    m.yaz(path)


# ---------------------------------------------------------------------------
# Sinema: fragman tarzı (kullanıcı 2026-12-16 "melodiyi sinematik tarzda yap").
# Yeni çalgılar: derin davul (boom), "braam" üflemeli küme, bas düşüşü,
# kısa yaylı ostinato, ters çekilen nefes (emme), kalp atışı.
# ---------------------------------------------------------------------------


def boom(dur=1.6, amp=1.0, f0=72.0, f1=38.0):
    """Fragman davulu: aşağı kayan derin vuruş + gövde gürültüsü."""
    n = int(dur * SR)
    t = np.arange(n) / SR
    f = f1 + (f0 - f1) * np.exp(-t / 0.09)
    ph = 2 * np.pi * np.cumsum(f) / SR
    body = np.sin(ph) * np.exp(-t / 0.55)
    x = rng.standard_normal(n)
    k = np.exp(-np.arange(64) / 10.0)
    thump = np.convolve(x, k / k.sum(), 'same') * np.exp(-t / 0.035) * 1.6
    return amp * (body + thump) * np.minimum(1, t / 0.002)


def braam(f, dur, amp=1.0, a=0.03, bright0=0.25, bright1=1.0, acilma=0.35):
    """Bakır küme: hafif akortsuz testere dalgaları, parlaklık zamanla açılır, hırıltılı."""
    n = int(dur * SR)
    t = np.arange(n) / SR
    out = np.zeros(n)
    b = bright0 + (bright1 - bright0) * np.minimum(1, t / acilma)
    for dc in (-11, -4, 3, 10):
        ff = f * 2 ** (dc / 1200)
        for k in range(1, 40):
            if ff * k > 9000:
                break
            w = (1 / k) * np.exp(-(k - 1) * (0.55 - 0.45 * b))
            out += w * np.sin(2 * np.pi * ff * k * t + 0.7 * k + dc)
    hir = 1 + 0.18 * np.sin(2 * np.pi * 31 * t)  # hırıltı
    return amp * out / 4 * hir * env(n, a, 1.1, 0.35, rel=0.4)


def bas_dusus(dur=1.6, amp=1.0, f0=110.0, f1=32.0):
    n = int(dur * SR)
    t = np.arange(n) / SR
    f = f1 + (f0 - f1) * np.exp(-t / 0.35)
    return amp * np.sin(2 * np.pi * np.cumsum(f) / SR) * env(n, 0.004, 0.9, 0.0, rel=0.3)


def spiccato(f, dur=0.16, amp=1.0):
    """Kısa, sekerek çalınan yaylı notası."""
    n = int(dur * SR)
    t = np.arange(n) / SR
    out = np.zeros(n)
    for k in range(1, 18):
        if f * k > 10000:
            break
        out += (1 / k) * np.sin(2 * np.pi * f * k * t + k)
    return amp * out * np.minimum(1, t / 0.006) * np.exp(-t / 0.055)


def emme(dur, amp=0.3):
    """Ters çekilen nefes: gürültü yükselir ve aniden kesilir."""
    n = int(dur * SR)
    x = rng.standard_normal(n)
    sp = np.fft.rfft(x)
    fr = np.fft.rfftfreq(n, 1 / SR)
    sp *= 1 / (1 + (fr / 2500) ** 2)
    y = np.fft.irfft(sp, n)
    y /= np.max(np.abs(y)) + 1e-9
    return amp * y * np.linspace(0, 1, n) ** 3


def ney(f, dur, amp=1.0, kay=0.0, vib=0.0045):
    """Ney: nefesli, yumuşak; nota başında süzülme (kay yarım ses), gecikmeli titreşim."""
    n = int(dur * SR)
    t = np.arange(n) / SR
    glide = 2 ** (kay * np.exp(-t / 0.05) / 12)
    v = 1 + vib * np.minimum(1, np.maximum(0, t - 0.18) / 0.25) * np.sin(2 * np.pi * 5.3 * t)
    ph = 2 * np.pi * np.cumsum(f * glide * v) / SR
    ton = np.sin(ph) + 0.22 * np.sin(2 * ph + 0.4) + 0.07 * np.sin(3 * ph)
    x = rng.standard_normal(n)
    sp = np.fft.rfft(x)
    fr = np.fft.rfftfreq(n, 1 / SR)
    sp *= np.exp(-((fr - 2.2 * f) / (1.6 * f)) ** 2)
    nefes = np.fft.irfft(sp, n)
    nefes /= np.max(np.abs(nefes)) + 1e-9
    e = np.minimum(1, t / 0.07) * np.clip((dur - t) / 0.09, 0, 1)
    return amp * (ton * 0.8 + nefes * (0.35 + 0.25 * np.exp(-t / 0.12))) * e


def baglama(f, dur=1.2, amp=0.5):
    """Bağlama teli: parlak Karplus-Strong, iki tel (biri oktav) ve mızrap sesi."""
    n = int(dur * SR)
    out = np.zeros(n)
    for ff, g, det in ((f, 1.0, 1.0), (2 * f, 0.45, 1.003)):
        p = max(2, int(SR / (ff * det)))
        buf = rng.uniform(-1, 1, p)
        y = np.zeros(n)
        for i in range(n):
            y[i] = buf[i % p]
            buf[i % p] = 0.9975 * (0.62 * buf[i % p] + 0.38 * buf[(i + 1) % p])
        out += g * y
    t = np.arange(n) / SR
    mizrap = rng.standard_normal(n) * np.exp(-t / 0.004) * 0.6
    return amp * (out + mizrap) * np.minimum(1, t / 0.001)


def kos(dur=1.8, amp=1.0):
    """Kös / davul: derin gövde + deri tokluğu."""
    n = int(dur * SR)
    t = np.arange(n) / SR
    f = 46 + 30 * np.exp(-t / 0.06)
    govde = np.sin(2 * np.pi * np.cumsum(f) / SR) * np.exp(-t / 0.7)
    x = rng.standard_normal(n)
    sp = np.fft.rfft(x)
    fr = np.fft.rfftfreq(n, 1 / SR)
    sp *= 1 / (1 + (fr / 700) ** 2)
    deri = np.fft.irfft(sp, n)
    deri /= np.max(np.abs(deri)) + 1e-9
    return amp * (govde + deri * np.exp(-t / 0.05) * 0.9) * np.minimum(1, t / 0.002)


def sinema(path):
    """Fragman (otantik): ney ve bağlama ile Hicaz makamında açılış, kös
    davulları ve gerilen yaylılar; vuruştan önce kısa sessizlik, sonra dev
    re majör (Hicaz karar) vuruşu ve neyin uzun karar notası."""
    m = Mix()
    D = 62  # Re4 (Hicaz: re mi♭ fa♯ sol la si♭ do re)
    # Zemin: çok yumuşak yaylı dem (re + la).
    m.add(0.0, yayli(hz(D - 24), HIT - 0.12, a=0.9, amp=0.16), 0)
    m.add(0.0, yayli(hz(D - 17), HIT - 0.12, a=1.1, amp=0.09), 0.2)
    # Ney taksimi: la'dan süzülerek inen Hicaz cümlesi.
    cumle = [(0.02, 0.42, D + 7, -2), (0.42, 0.14, D + 8, 0), (0.54, 0.2, D + 7, 0), (0.72, 0.16, D + 5, 0),
             (0.86, 0.16, D + 4, 0), (1.0, 0.12, D + 1, 0), (1.1, 0.55, D, -1)]
    for t0, d, nn, kay in cumle:
        m.add(t0, ney(hz(nn), d + 0.06, 0.34, kay), -0.15)
    # Bağlama: şeritlerle birlikte üç mızrap (re, fa♯, la).
    for i, nn in enumerate([D - 12, D - 8, D - 5]):
        m.add(note(i), baglama(hz(nn), 1.0, 0.32), 0.25)
    # Kös: halka ve karede, sonra hızlanan vuruşlar.
    m.add(note(3), kos(1.4, 0.4), 0)
    m.add(note(4), kos(1.4, 0.48), 0)
    for k, tt in enumerate([note(4) + 0.34, note(4) + 0.56, note(4) + 0.7, note(4) + 0.8]):
        m.add(tt, kos(0.6, 0.22 + 0.06 * k), 0)
    # Gerilim: bağlama tremolosu (la) ve yaylılar mi♭–re sürtünmesiyle yükselir.
    tt = note(3)
    while tt < HIT - 0.16:
        q = (tt - note(3)) / (HIT - note(3))
        m.add(tt, baglama(hz(D + 7), 0.18, 0.05 + 0.08 * q), 0.3)
        tt += 0.06
    m.add(note(3), yayli(hz(D + 1), HIT - note(3) - 0.12, a=0.6, amp=0.14), -0.3)
    m.add(note(3), yayli(hz(D - 12), HIT - note(3) - 0.12, a=0.6, amp=0.16), 0.0)
    # Emme: vuruşa çekilir, 0.12 sn önce kesilir (sessizlik).
    m.add(HIT - 0.72, emme(0.6, 0.22), 0)
    # Sessizlik anı: vuruştan önceki son 0.1 sn boşalır.
    a0, a1 = int((HIT - 0.2) * SR), int((HIT - 0.09) * SR)
    for ch in (m.l, m.r):
        ch[a0:a1] *= np.linspace(1, 0, a1 - a0)
        ch[a1:] = 0
    # VURUŞ: re majör (Hicaz kararı) geniş braam, kös, bas düşüşü, zil.
    for nn, pan, amp in [(D - 36, 0, 0.42), (D - 24, -0.15, 0.4), (D - 17, 0.15, 0.3), (D - 12, -0.3, 0.26), (D - 8, 0.3, 0.2), (D - 5, 0, 0.16)]:
        m.add(HIT, braam(hz(nn), 2.0, amp=amp, a=0.008, bright0=1.0, bright1=0.5, acilma=1.2), pan)
    m.add(HIT, bas_dusus(1.9, 0.6), 0)
    m.add(HIT, kos(1.9, 1.0), 0)
    m.add(HIT, boom(1.6, 0.6, 85, 36), 0.1)
    m.add(HIT, crash(2.0, 0.18), 0)
    m.add(HIT, baglama(hz(D - 12), 1.8, 0.35), 0.3)
    # Kuyruk: ney re'de uzun karar, yaylılar ve koro.
    m.add(HIT + 0.12, ney(hz(D + 12), 1.75, 0.28, -1), -0.2)
    for nn, pan in [(D, -0.3), (D + 4, 0.3), (D + 7, 0)]:
        m.add(HIT + 0.05, yayli(hz(nn), 1.9, a=0.3, amp=0.1), pan)
    m.add(HIT + 0.05, koro(hz(D), 1.9, a=0.35, amp=0.12), 0)
    m.reverb(0.32, 2.6)
    m.yaz(path)

def tremolo(f, dur, amp):
    """Kontrbas/çello tremolosu, sona doğru kabarır."""
    n = int(dur * SR); t = np.arange(n) / SR
    s = sum(np.sin(2 * np.pi * f * k * t * (1 + 0.002 * d)) / k ** 1.3 for k in range(1, 7) for d in (-1, 1))
    return amp * s * (0.6 + 0.4 * np.sin(2 * np.pi * 13 * t)) * (t / dur) ** 2.5


def orkestral(path):
    """Uygulamadaki açılış sesi (acilis_kolluk.mp3): HIT'e kadar sessiz, son
    0,9 sn kontrbas + timpani kabarması, logoda tutti re minör vuruş."""
    m = Mix()
    L = 0.9
    for nn, amp in [(26, 0.22), (38, 0.16), (45, 0.1)]:
        m.add(HIT - L, tremolo(hz(nn), L, amp), 0)
    t0 = HIT - L
    while t0 < HIT - 0.04:
        m.add(t0, timpani(hz(38), 0.35, 0.12 + 0.45 * ((t0 - (HIT - L)) / L) ** 2), 0)
        t0 += 0.06
    m.add(HIT, timpani(hz(26), 2.2, 1.0), 0)
    m.add(HIT, timpani(hz(38), 1.8, 0.7), 0)
    m.add(HIT, boom(2.2, 0.9, 68, 28), 0)
    m.add(HIT, bas_dusus(2.2, 0.6, 80, 30), 0)
    for nn, pan, amp in [(26, 0, 0.4), (38, -0.2, 0.38), (45, 0.2, 0.3), (50, 0, 0.26), (53, -0.1, 0.2)]:
        m.add(HIT, brass(hz(nn), 2.6, bright=0.8, det=(-0.004, 0, 0.004), a=0.02, d=0.5, sus=0.45) * amp, pan)
    for nn, pan, amp in [(38, -0.3, 0.35), (50, 0.3, 0.3), (57, -0.2, 0.22), (62, 0.2, 0.18)]:
        m.add(HIT, yayli(hz(nn), 2.8, a=0.03, amp=amp), pan)
    for nn, amp in [(50, 0.25), (57, 0.2), (62, 0.15)]:
        m.add(HIT + 0.05, koro(hz(nn), 2.6, a=0.15, amp=amp), 0)
    m.add(HIT, crash(2.4, 0.18), 0)
    m.add(HIT, gong(3.0, 0.25, 55), 0)
    m.reverb(0.42, 3.2)
    m.yaz(path)


def tin(f, dur=1.4, amp=0.3):
    """Cam tınısı: inci konuşu."""
    n = int(dur * SR); t = np.arange(n) / SR
    out = sum(g * np.sin(2 * np.pi * f * r * t) * np.exp(-t / d) for r, g, d in [(1, 1, .5), (2.76, .35, .18), (5.4, .15, .07), (2.0, .2, .3)])
    return amp * out * np.minimum(1, t / 0.0015)


def isik(path):
    """"Işık" açılışı: inciler cam tınısıyla (re majör pentatonik, yükselen)
    konar, hava ve parıltı kabarır, vuruşta derin sinema darbesi + metal +
    parlak cam akoru. Zamanlar kolluk_splash.dart _Sinema ile aynı."""
    m = Mix()
    S = 3.2
    # Hava: yavaş kabaran yumuşak gürültü ve ince parıltı tabakası.
    m.add(0.25, riser(1.9, 0.10), 0)
    for nn, pan in [(86, -0.5), (93, 0.5), (98, 0)]:
        m.add(0.4, pad(hz(nn), 1.95, a=1.5, amp=0.035), pan)
    # İnciler konar.
    notlar = [74, 76, 78, 81, 83, 86, 88, 90, 93]
    for i, nn in enumerate(notlar):
        z = (0.10 + 0.03 * i + 0.30) * S
        m.add(z, tin(hz(nn), 1.3, 0.22), (-0.6 + 1.2 * i / 8))
    # Gerilim: vuruşa 0,9 sn kala emme + yükselen gürültü.
    m.add(HIT - 0.9, emme(0.9, 0.28), 0)
    m.add(HIT - 0.8, riser(0.8, 0.22), 0)
    # Vuruş.
    m.add(HIT, boom(2.4, 1.0, 62, 27), 0)
    m.add(HIT, bas_dusus(2.4, 0.55, 75, 28), 0)
    m.add(HIT, can(hz(38), 2.6, 0.22), 0)
    m.add(HIT, crash(2.0, 0.16), 0)
    for nn, pan in [(74, -0.3), (78, 0.3), (81, -0.15), (86, 0.15), (90, 0)]:
        m.add(HIT + 0.01, tin(hz(nn), 2.6, 0.17), pan)
    for nn, pan in [(50, -0.2), (57, 0.2), (62, 0)]:
        m.add(HIT, pad(hz(nn), 2.2, a=0.05, amp=0.09), pan)
    m.reverb(0.45, 3.4)
    m.yaz(path)


if __name__ == '__main__':
    out = Path(sys.argv[1] if len(sys.argv) > 1 else '.')
    out.mkdir(parents=True, exist_ok=True)
    isik(out / 'kolluk_isik.wav')
    orkestral(out / 'kolluk_orkestral.wav')
    sinema(out / 'kolluk_sinema.wav')
    muhur(out / 'kolluk_muhur.wav')
    toren(out / 'kolluk_toren.wav')
    gorev(out / 'kolluk_gorev.wav')
    operasyon(out / 'kolluk_operasyon.wav')
