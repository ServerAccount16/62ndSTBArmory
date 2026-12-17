"""Regenerate the white alpha masks with Pillow and HEMTT from the project root."""
from pathlib import Path
from PIL import Image, ImageDraw
import subprocess
import sys

out = Path('addons/62stb_compat_tcp_visr/ui')
out.mkdir(parents=True, exist_ok=True)
tmp = Path('.hemttout/visr_masks')
tmp.mkdir(parents=True, exist_ok=True)

def y(x):
    return -0.000172*x*x - 0.00000000043*x**4

def save(name, w, h, paths, tapered=False):
    # 4x antialiasing over the 2x target resolution.
    scale = 8
    mask = Image.new('L', (w*scale,h*scale))
    draw = ImageDraw.Draw(mask)
    for path in paths:
        draw.line([(round((x+w/2)*scale),round((v+h/2)*scale)) for x,v in path],
                  fill=255,width=14 if tapered else 12,joint='curve')
    mask = mask.resize((2*w,2*h),Image.Resampling.LANCZOS)
    if tapered:
        for x in range(2*w):
            strength = min(1,max(0,(82-abs(x-w))/40))
            for row in range(2*h):
                mask.putpixel((x,row),round(strength*mask.getpixel((x,row))))
    image = Image.new('RGBA',mask.size,'white')
    image.putalpha(mask)
    src = tmp/(name+'.png')
    image.save(src)
    subprocess.run([sys.argv[1] if len(sys.argv)>1 else 'hemtt','utils','paa','convert',src,out/(name+'.paa')],check=True)

for name, edge, gap in [('squad',377,24),('assistant',306,14)]:
    # Local origin is 964. The assistant's two inside ends stay tangent to the arc.
    rail = [(x,32+y(x)) for x in range(gap,edge+1)]
    if name=='squad':
        rail.insert(0,(gap-9,32+y(gap)-5.5))
    rail.append((edge+9,32+y(edge)-5.5))
    save(name,1024,128,[rail,[(-x,v) for x,v in rail]])
save('lead',32,16,[[(-7,2),(0,-2),(7,2)]])
for mode, offsets in [('s',[-334.5,-243.5,-152.5,-61.5,61.5,152.5,243.5,334.5]),('a',[-240,-80,80,240]),('r',[0])]:
    for i,d in enumerate(offsets):
        save(mode+str(i),128,32,[[(x,y(x+d)-y(d)) for x in range(-42,43)]],True)
