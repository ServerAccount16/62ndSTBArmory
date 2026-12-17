"""Generate scan lines with HEMTT. Legacy synthesized audio is opt-in. See recording.py."""
from math import pi, sin, exp, cos, sqrt, tanh
from random import Random
from pathlib import Path
import subprocess
import sys

from PIL import Image, ImageChops, ImageDraw, ImageFilter

out = Path('addons/62stb_compat_tcp_visr/ui')
tmp = Path('.hemttout/visr_masks')
tmp.mkdir(parents=True, exist_ok=True)

# Left and right bundles of bowed optical calibration lines.
sides = [] if '--audio-only' in sys.argv else [(-1, 'Left'), (1, 'Right')]
for direction, name in sides:
    mask = Image.new('L', (512, 2048))
    draw = ImageDraw.Draw(mask)
    for i in range(6):
        for y in range(40, 2008):
            u = (y-1024)/984
            x = 256 + direction*(116*u*u - 15 - 45*i)
            alpha = round(230*(1-abs(u)**1.6)*(1-i/7))
            draw.line((x, y, x+(7 if i == 0 else 4), y), fill=alpha)
    halo = mask.filter(ImageFilter.GaussianBlur(13))

    texture = Image.new('RGBA', (128, 512), 'white')
    texture.putalpha(ImageChops.add(mask, halo).resize(texture.size, Image.Resampling.LANCZOS))
    src = tmp / ('rim'+name+'.png')
    texture.save(src)
    subprocess.run([sys.argv[1], 'utils', 'paa', 'convert', src, out/(src.stem+'.paa')], check=True)


# Never replace the recorded cues when rebuilding the graphic masks.
if '--legacy-audio' not in sys.argv:
    sys.exit(0)

RATE = 44100


class Band:
    """Two-pole resonator for moving bands of electrical noise."""
    def __init__(self):
        self.a = self.b = 0.0

    def process(self, noise, hz, width):
        r = exp(-pi*width/RATE)
        angle = 2*pi*hz/RATE
        y = noise + 2*r*cos(angle)*self.a - r*r*self.b
        self.b, self.a = self.a, y
        return y * sin(angle) * sqrt(2*(1-r*r))


def envelope(t, attack, decay):
    if t <= 0:
        return 0
    return (1-exp(-t/attack))*exp(-t/decay)


def power(down):
    """A damped contact, a traveling band of static and a quiet converter whine."""
    rng = Random(907 if down else 310)
    case, contact, air, focus, trace, shimmer = [Band() for _ in range(6)]
    duration = .39 if down else .72
    phase = flutter = clock = 0
    samples = []
    for i in range(round(RATE*duration)):
        t = i/RATE
        noise = rng.uniform(-1, 1)
        # Initial pressure impulse and two tiny contacts inside the shell.
        click = envelope(t, .0006, .009) + .52*envelope(t-.022, .0004, .006)
        body = case.process(noise, 183, 102)*envelope(t, .003, .054)
        snap = contact.process(noise, 2460, 1850)*click
        impact = sin(2*pi*(79*t + 1.75*(1-exp(-t/.018))))*envelope(t, .002, .043)
        # Slightly irregular field sweep. No independent notes or pitch steps.
        u = max(0, t-.015)
        p = 1-exp(-u/(.091 if down else .164))
        x = 1-p if down else p
        flutter = flutter*.98 + .02*noise
        hz = (1520 + 715*x**1.55)*(1 + .052*flutter + .004*sin(99*t))
        phase += 2*pi*hz/RATE
        field = envelope(u, .018 if down else .043, .098 if down else .172)
        rush = air.process(noise, 830+640*x, 1450)
        sweep = focus.process(noise, 370+355*x, 360)
        edge = trace.process(noise, hz, 105+53*x)
        fizz = shimmer.process(noise, 3750+1670*x, 670)
        carrier = sin(phase + .65*sin(phase*.103))*sin(pi*p)
        signal = .16*body + .35*snap + .30*impact
        signal += field*(.17*rush + .22*sweep + .09*edge + .09*fizz + .04*carrier)
        # Irregular gating gives the converter a short, grainy metallic tail.
        clock += 2*pi*(43+67*x+12*flutter)/RATE
        gate = (.5+.5*cos(clock))**3
        tail = envelope(t-.033, .037, .105 if down else .207)
        resonant = sin(2*pi*(2830*t+6*x)+1.1*sin(phase*.19))
        signal += tail*(.27*gate*(resonant+.42*fizz)+.095*sin(phase*.51))
        samples.append(tanh(1.42*signal)*min(1, (duration-t)/.095))

    # Short, dark internal reflections with no long room reverb.
    mixed = samples.copy()
    for lag, gain in ((.0047, .18), (.0083, -.14), (.017, .09), (.031, .06)):
        delay = round(lag*RATE)
        for i in range(delay, len(mixed)):
            mixed[i] += samples[i-delay]*gain
    return mixed


for name in ('Up', 'Down'):
    if '--down-only' in sys.argv and name != 'Down':
        continue
    samples = power(name == 'Down')
    gain = 11600/max(map(abs, samples))
    data = b''.join(round(gain*s).to_bytes(2, 'little', signed=True) for s in samples)
    subprocess.run([sys.argv[2], '-loglevel', 'error', '-y', '-f', 's16le', '-ar', str(RATE),
                    '-ac', '1', '-i', '-', '-c:a', 'libvorbis', '-q:a', '6',
                    out/('power'+name+'.ogg')], input=data, check=True)
