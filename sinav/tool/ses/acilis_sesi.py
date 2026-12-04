"""Netice Sınav açılış sesi: beş "kodlama" notası (SINAV harfleri dolarken),
harfler kelimeye dönüşürken yumuşak bir hışırtı, sonunda parlak bir akor.
Çıktı: assets/sounds/acilis_sinav.mp3  (python3 tool/ses/acilis_sesi.py)"""
import subprocess, wave, os
import numpy as np

SR = 44100
DUR = 3.9
t = np.arange(int(SR * DUR)) / SR
out = np.zeros_like(t)

def note(start, freq, length=1.2, amp=0.35, bright=1.0):
    n = int(length * SR); s = int(start * SR)
    tt = np.arange(n) / SR
    env = np.minimum(tt / 0.004, 1) * np.exp(-tt * 5.5)
    # marimba benzeri: temel + 4x kısmi (hızlı söner) + hafif 2x
    w = (np.sin(2*np.pi*freq*tt) + 0.35*bright*np.sin(2*np.pi*freq*4*tt)*np.exp(-tt*22)
         + 0.18*np.sin(2*np.pi*freq*2*tt)*np.exp(-tt*9))
    seg = amp * env * w
    e = min(len(out), s + n); out[s:e] += seg[:e-s]

def bell(start, freq, length=2.2, amp=0.22):
    n = int(length * SR); s = int(start * SR)
    tt = np.arange(n) / SR
    env = np.minimum(tt / 0.01, 1) * np.exp(-tt * 1.9)
    w = sum(a*np.sin(2*np.pi*freq*r*tt) for r, a in [(1, 1), (2.0, .4), (3.01, .18), (4.2, .08)])
    seg = amp * env * w
    e = min(len(out), s + n); out[s:e] += seg[:e-s]

# Harf dolma anları (animasyon: 0.14 + 0.07*i, toplam 3.2 sn) + küçük kalem "tık"ı
fills = [3.2 * (0.14 + 0.07 * i) + 0.06 for i in range(5)]
freqs = [523.25, 587.33, 659.25, 783.99, 1046.5]  # C5 D5 E5 G5 C6
rng = np.random.default_rng(3)
for i, (st, f) in enumerate(zip(fills, freqs)):
    note(st, f, amp=0.30 if i < 4 else 0.38)
    k = int(st * SR); tick = rng.normal(0, 1, 500) * np.exp(-np.arange(500) / 60) * 0.10
    out[k-200:k+300] += tick

# Kelimeye dönüşme: yükselen hışırtı (süzgeçli gürültü)
s0, s1 = 3.2 * 0.54, 3.2 * 0.74
n = int((s1 - s0) * SR); noise = rng.normal(0, 1, n)
noise = np.convolve(noise, np.ones(24) / 24, mode='same')
sw = np.sin(np.linspace(0, np.pi, n)) ** 2 * 0.22
out[int(s0*SR):int(s0*SR)+n] += noise * sw

# Onay anı: parlak akor (C E G D6) + alt C4
hit = 3.2 * 0.745
for f, a in [(261.63, .16), (523.25, .2), (659.25, .17), (783.99, .15), (1174.66, .12)]:
    bell(hit, f, amp=a)
note(hit, 2093.0, length=0.8, amp=0.08)

out = out / np.max(np.abs(out)) * 0.85
fade = int(0.25 * SR); out[-fade:] *= np.linspace(1, 0, fade)
pcm = (out * 32767).astype(np.int16)
here = os.path.dirname(os.path.abspath(__file__))
wav = os.path.join(here, 'acilis_sinav.wav')
with wave.open(wav, 'wb') as w:
    w.setnchannels(1); w.setsampwidth(2); w.setframerate(SR); w.writeframes(pcm.tobytes())
mp3 = os.path.join(here, '..', '..', 'assets', 'sounds', 'acilis_sinav.mp3')
subprocess.run(['ffmpeg', '-y', '-loglevel', 'error', '-i', wav, '-codec:a', 'libmp3lame', '-b:a', '128k', mp3], check=True)
os.remove(wav)
print('yazıldı', os.path.normpath(mp3))
