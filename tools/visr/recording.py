"""Extract both VISR events from the supplied 14.20.12.05 MCC recording.
Usage: python recording.py ffmpeg input.mp4 output_directory (requires NumPy).
"""
from pathlib import Path
import subprocess
import sys
import wave
import numpy as np

ff, recording, folder = sys.argv[1:]
out = Path(folder)
out.mkdir(parents=True, exist_ok=True)
sr = 48000
pcm = subprocess.check_output([ff, '-loglevel','error','-i',recording,'-t','4.1',
                               '-ac','2','-ar',str(sr),'-f','f32le','-'])
x = np.frombuffer(pcm, '<f4').reshape(-1,2).mean(axis=1)
n, hop = 2048, 256
window = np.sqrt(np.hanning(n))
frames = np.lib.stride_tricks.sliding_window_view(x,n)[::hop]
spectra = np.fft.rfft(frames*window)
time = (np.arange(len(frames))*hop+n/2)/sr
freq = np.fft.rfftfreq(n,1/sr)


def ramp(x):
    p = np.clip(x,0,1)
    return p*p*(3-2*p)


def isolate(start,end,down):
    # Estimate the room noise on either side of each toggle. Leave the
    # narrow metallic partials and the original timing of each event intact.
    quiet = ((time>start-.49)&(time<start-.04)) | ((time>end+.06)&(time<end+.44))
    # Average nearby bins and frames before estimating gain. Isolated
    # fluctuations in the room noise otherwise become little bursts of hiss.
    power = abs(spectra)**2
    for axis, width in [(1,7),(0,11)]:
        kernel = np.hanning(width)
        kernel /= kernel.sum()
        power = np.apply_along_axis(lambda a: np.convolve(a,kernel,'same'),axis,power)
    floor = np.mean(power[quiet],axis=0)
    mask = power / (power + 4*floor + 1e-15)
    mask *= 1 - .92*ramp((freq-4800)/5400)
    mask *= ramp((freq-300)/145) if not down else ramp((freq-420)/360)
    z = np.zeros_like(x)
    for i, row in enumerate(np.fft.irfft(spectra*mask)):
        z[i*hop:i*hop+n] += row*window*(2*hop/n)
    cut = z[round(start*sr):round(end*sr)]
    t = np.arange(len(cut))/sr
    # Fade in beyond the dry switch click in each capture.
    cut *= ramp((t-(.047 if down else .036))/.022)
    cut *= ramp((end-start-t)/(.145 if down else .24))
    return cut


pair = []
for name, start, end, level in [('Up',.763,1.86,.32), ('Down',2.813,3.43,.305)]:
    signal = isolate(start,end,name=='Down')
    data = (signal*level*32767/np.max(abs(signal))).astype('<i2').tobytes()
    target = out / ('power'+name+'.ogg')
    subprocess.run([ff,'-loglevel','error','-y','-f','s16le','-ar',str(sr),'-ac','1',
                    '-i','-','-ar','44100','-c:a','libvorbis','-q:a','8',target],input=data,check=True)
    pair.append(subprocess.check_output([ff,'-loglevel','error','-i',target,'-ar',str(sr),'-f','s16le','-']))
with wave.open(str(out/'pair.wav'),'wb') as w:
    w.setparams((1,2,sr,0,'NONE',''))
    w.writeframes(bytes(9600)+pair[0].ljust(2*round(sr*2.05),bytes(1))+pair[1]+bytes(24000))
