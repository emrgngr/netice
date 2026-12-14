"""Netice Sınav süre uyarı ve yarışma sesleri (özgün, sentezle üretilir).

Kullanım: python3 tool/sesler/sure_sesleri.py  (sinav/ klasöründe)
Çıktı: assets/sounds/sure_<tema>_<ipucu>.mp3 ve yarisma_*.mp3
Gerekir: numpy, ffmpeg.
"""
import os
import subprocess
import tempfile
import wave

import numpy as np

SR = 44100
OUT = os.path.join(os.path.dirname(__file__), '..', '..', 'assets', 'sounds')


def hz(note):
    names = {'C': -9, 'C#': -8, 'D': -7, 'D#': -6, 'E': -5, 'F': -4, 'F#': -3, 'G': -2, 'G#': -1, 'A': 0, 'A#': 1, 'B': 2}
    n, o = note[:-1], int(note[-1])
    return 440.0 * 2 ** ((names[n] + (o - 4) * 12) / 12)


def env(n, a, d):
    t = np.arange(n) / SR
    e = np.exp(-t / d)
    att = max(1, int(a * SR))
    e[:att] *= np.linspace(0, 1, att)
    return e


def voice(theme, f, dur):
    n = int(dur * SR)
    t = np.arange(n) / SR
    if theme == 'kristal':  # cam/kristal: saf ton + yüksek parlak kısmi
        s = np.sin(2 * np.pi * f * t) + .35 * np.sin(2 * np.pi * f * 3 * t) * np.exp(-t / .12) + .2 * np.sin(2 * np.pi * f * 4.2 * t) * np.exp(-t / .08)
        return s * env(n, .004, .55)
    if theme == 'piyano':
        s = sum((1 / k ** 1.4) * np.sin(2 * np.pi * f * k * t * (1 + .0004 * k * k)) * np.exp(-t * k * .9) for k in range(1, 8))
        return s * env(n, .003, .9)
    if theme == 'marimba':
        s = np.sin(2 * np.pi * f * t) + .5 * np.sin(2 * np.pi * f * 4 * t) * np.exp(-t / .03) + .25 * np.sin(2 * np.pi * f * 10 * t) * np.exp(-t / .01)
        return s * env(n, .002, .28)
    if theme == 'zil':  # çan: uyumsuz kısmiler
        parts = [(1, 1), (2.76, .5), (5.4, .3), (8.93, .15), (.5, .3)]
        s = sum(a * np.sin(2 * np.pi * f * r * t) * np.exp(-t * r * .6) for r, a in parts)
        return s * env(n, .002, 1.4)
    if theme == 'arp':  # telli çalgı (Karplus-Strong)
        p = max(2, int(SR / f))
        buf = np.random.default_rng(int(f)).uniform(-1, 1, p)
        y = np.zeros(n)
        for i in range(n):
            y[i] = buf[i % p]
            buf[i % p] = .5 * (buf[i % p] + buf[(i + 1) % p]) * .996
        return y * env(n, .001, 1.2)
    if theme == 'yumusak':  # yumuşak flüt/pad
        vib = 1 + .003 * np.sin(2 * np.pi * 5 * t)
        s = np.sin(2 * np.pi * f * t * vib) + .15 * np.sin(2 * np.pi * f * 2 * t)
        e = env(n, .06, .7)
        return s * e
    if theme == 'dijital':  # yumuşatılmış kare dalga (saat bip)
        s = np.tanh(3 * np.sin(2 * np.pi * f * t)) * .6
        e = np.ones(n)
        r = int(.01 * SR)
        e[:r] = np.linspace(0, 1, r)
        e[-r:] = np.linspace(1, 0, r)
        return s * e * env(n, .001, dur * 3)
    if theme == 'canak':  # Tibet çanağı: uzun, titreşimli
        s = np.sin(2 * np.pi * f * t) * (1 + .25 * np.sin(2 * np.pi * 3.2 * t)) + .4 * np.sin(2 * np.pi * f * 2.71 * t) * np.exp(-t / .6)
        return s * env(n, .01, 1.8)
    raise ValueError(theme)


def seq(theme, notes):
    """notes: [(başlangıç sn, nota|[notalar], süre sn, ses)]"""
    end = max(s + d for s, _, d, _ in notes) + .05
    y = np.zeros(int(end * SR))
    for s, ns, d, v in notes:
        for nn in ns if isinstance(ns, list) else [ns]:
            w = voice(theme, hz(nn), d) * v
            i = int(s * SR)
            y[i:i + len(w)] += w
    return y


def save(y, name):
    y = y / (np.max(np.abs(y)) + 1e-9) * .85
    fade = int(.02 * SR)
    y[-fade:] *= np.linspace(1, 0, fade)
    with tempfile.NamedTemporaryFile(suffix='.wav', delete=False) as tmp:
        path = tmp.name
    with wave.open(path, 'wb') as w:
        w.setnchannels(1)
        w.setsampwidth(2)
        w.setframerate(SR)
        w.writeframes((y * 32767).astype(np.int16).tobytes())
    subprocess.run(['ffmpeg', '-y', '-loglevel', 'error', '-i', path, '-ac', '1', '-b:a', '96k', os.path.join(OUT, name + '.mp3')], check=True)
    os.remove(path)


# Ton aralığı temaya göre: zil ve çanak daha pes, dijital daha tiz.
SHIFT = {'kristal': 1, 'piyano': 0, 'marimba': 0, 'zil': 0, 'arp': 0, 'yumusak': 0, 'dijital': 1, 'canak': -1}


def o(note, k):
    return note[:-1] + str(int(note[-1]) + k)


THEMES = ['kristal', 'piyano', 'marimba', 'zil', 'arp', 'yumusak', 'dijital', 'canak']

for th in THEMES:
    k = SHIFT[th]
    L = {'zil': 1.6, 'canak': 2.4, 'arp': 1.2}.get(th, .9)
    # Uyarı: dikkat çeken ama ürkütmeyen iki nota (yukarı).
    save(seq(th, [(0, o('E5', k), L, .8), (.18, o('A5', k), L, .9)]), f'sure_{th}_uyari')
    # Son dakika: üç nota, biraz daha belirgin.
    save(seq(th, [(0, o('A5', k), L, .8), (.15, o('A5', k), L, .7), (.3, o('E6', k), L, .9)]), f'sure_{th}_dakika')
    # Son saniyeler: kısa tık; son 3 saniye daha tiz.
    tl = .25 if th not in ('zil', 'canak') else .35
    save(seq(th, [(0, o('E6', k), tl, .55)]), f'sure_{th}_tik')
    save(seq(th, [(0, o('A6', k), tl, .7)]), f'sure_{th}_tiksn')
    # Süre doldu: inen arpej + çözülen akor.
    save(seq(th, [(0, o('C6', k), L, .7), (.14, o('G5', k), L, .7), (.28, o('E5', k), L, .7),
                  (.46, [o('C5', k), o('E5', k), o('G5', k), o('C6', k)], L * 1.6, .55)]), f'sure_{th}_bitti')

# Yarışma sesleri (marimba + kristal, neşeli).
save(seq('marimba', [(0, 'C5', .4, .8), (.12, 'E5', .4, .8), (.24, 'G5', .4, .8), (.36, ['C6', 'E6'], .9, .9)]), 'yarisma_basla')
save(seq('kristal', [(0, 'E6', .7, .9), (.1, 'B6', .9, .9)]), 'yarisma_dogru')
save(seq('marimba', [(0, 'D4', .4, .8), (.16, 'C#4', .6, .8)]), 'yarisma_yanlis')
save(seq('piyano', [(0, 'G4', .5, .8), (.15, 'C5', .5, .8), (.3, 'E5', .5, .8), (.45, 'G5', .7, .9),
                    (.75, ['C5', 'E5', 'G5', 'C6'], 1.8, .7)]), 'yarisma_podyum')
# Bekleme/soru müziği: 8 sn döngü, sakin marimba arpejleri (I–vi–IV–V).
loop = []
chords = [['C5', 'E5', 'G5', 'E5'], ['A4', 'C5', 'E5', 'C5'], ['F4', 'A4', 'C5', 'A4'], ['G4', 'B4', 'D5', 'B4']]
for ci, ch in enumerate(chords):
    for j in range(8):
        loop.append((ci * 2 + j * .25, ch[j % 4], .5, .55 if j % 2 else .7))
    loop.append((ci * 2, o(ch[0], -1), 1.6, .6))
y = seq('marimba', loop)[: int(8 * SR)]
save(y, 'yarisma_dongu')
print('tamam')
