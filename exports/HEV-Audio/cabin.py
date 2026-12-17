import numpy as np, wave
R=48000
rng=np.random.default_rng(62)
u=rng.uniform
mix=np.zeros((R*20,2))
def time(d):return np.arange(round(d*R))/R
def tone(f,t):return np.sin(2*np.pi*f*t)
def noise(t,lo,hi):
    n=len(t); f=np.fft.rfftfreq(n,1/R)
    a=np.fft.irfft(np.fft.rfft(rng.normal(size=n))*np.minimum(1,f/lo)**2/(1+(f/hi)**4),n)
    return a/a.std()
def add(s,x,p=0):
    i=round(s*R); n=min(len(x),len(mix)-i)
    mix[i:i+n]+=x[:n,None]*np.sqrt([1-p,1+p])
def env(t,a,b):return np.minimum(1,t/a)*np.clip((t[-1]-t)/b,0,1)
def steel(s,v,k=1,p=0,ring=.18):
    t=time(1.6)
    x=.75*noise(t,170*k,2700*k)*np.exp(-t/.012)+.55*noise(t,55*k,370*k)*np.exp(-t/.065)
    x+=1.05*tone((64+60*np.exp(-t*30))*k,t)*np.exp(-t/.076)
    for f,g in zip([118,179,301,492,782,1211,1977,3233],[.39,.32,.17,.21,.11,.08,.055,.035]):
        x+=g*tone(f*k*u(.98,1.02),t)*np.exp(-t*(1+f/1350)/ring)
    add(s,v*x*env(t,.0007,.1),p)
def shake(s,d,v):
    for a in np.sort(u(0,d,int(d*28))):
        steel(s+a,v*u(.18,1)*(1-a/d)**1.6,u(1.4,4),u(-.8,.8),.048)
def air(s,d,v,l,h,a,b,p=0):
    t=time(d);add(s,v*noise(t,l,h)*env(t,a,b),p)
def blast(s,v):
    t=time(2.4)
    add(s,v*env(t,.006,.25)*((noise(t,32,126)+.75*tone(39+34*np.exp(-t*8),t))*np.exp(-t/.39)+noise(t,110,1020)*np.exp(-t/.115)))
# closed capsule, heavy lock dogs, pressure release
t=time(19.95)
add(0,env(t,.25,3)*(.017*tone(54,t)+.009*tone(162,t)+.012*noise(t,95,370)))
for s,k,p in [(.55,1.8,-.55),(.72,.89,-.3),(1.24,1.6,.6),(1.32,.73,.3)]:steel(s,.22,k,p)
air(1.37,.68,.038,1100,5500,.04,.51,.25)
steel(2.1,.27,.65);blast(2.14,.28);shake(2.15,.48,.045)
# atmospheric buffeting
t=time(7.32)
g=np.interp(t,[0,.4,1.5,3.6,5,6.9,7.32],[0,.08,.14,.46,.65,1,.88])
for p in [-.54,.54]:
    add(2.28,g*(.078*noise(t,28,128)+.044*noise(t,140,570)+.011*noise(t,650,1900))*(1+.17*noise(t,1,7)),p)
add(2.28,g*(.035*tone(73+3*t,t)+.013*tone(308+8*t+.35*np.sin(9*t),t)))
for s in [5.7,7.16,8.55,9.08]:shake(s,.36,.036)
# drogue and line tension
blast(9.60,.34);steel(9.64,.32,.63);steel(9.77,.19,1.19,-.6);shake(9.69,.88,.087)
air(9.6,4.3,.048,60,540,.015,.48)
for s in [11.15,11.56,11.97]:
    t=time(.14);add(s,env(t,.009,.046)*(.043*tone(834,t)+.014*tone(1668,t)))
# retro burn and ground strike
air(12.36,1.55,.14,29,157,.12,.08);air(12.36,1.55,.062,135,1150,.13,.12)
blast(12.35,.19);blast(13.91,.63);steel(13.925,.46,.72);steel(14.04,.26,.98,.4)
shake(13.94,1.32,.128)
for s,p in [(15.15,-.56),(15.53,.6),(16.26,-.25),(18.5,.52),(19.15,-.48)]:steel(s,.029,2.8,p)
air(15.33,1.74,.042,1250,6300,.03,1.51,-.4)
for i in range(4):steel(17.19+i*.043,.15,u(1.2,1.9),(-1)**i*.65)
blast(17.4,.27);steel(17.41,.28,.81);air(17.4,1.2,.066,380,3700,.018,1.08)
steel(18.12,.104,.68,.68,.36)
# short cabin reflections
src=mix.copy()
for i in range(30):
    d=int(R*(.004+i*.004+u(0,.003)))
    mix[d:]+=src[:-d,::-1]*u(-.14,.14)*np.exp(-i/13)
mix=np.tanh(mix*1.68)*.81
with wave.open('HEV-cabin.wav','wb') as w:
    w.setparams((2,2,R,0,'NONE','NONE'));w.writeframes((mix*32767).astype('<i2').tobytes())
