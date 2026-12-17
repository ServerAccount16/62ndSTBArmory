"""Build the TACPAD glass and calibration plate as local MLODs. No TCP assets required."""
from pathlib import Path
from struct import pack

output = Path(__file__).resolve().parents[2] / "addons/62stb_compat_tcp_tacpad/screen/glass.p3d"
texture = b"#(rgb,1024,512,1)ui('STB_TacpadDisplay','stb_tacpad_map')"
material = rb"z\62stb\addons\62stb_compat_tcp_tacpad\screen\glass.rvmat"
# Local X is right, Y is screen up, Z faces the wearer. Four bevels spare the bezel.
x, y, bevel = .051 * .82, .0255 * .82, .003 * .82
points = [(-x+bevel,-y),(x-bevel,-y),(x,-y+bevel),(x,y-bevel),
          (x-bevel,y),(-x+bevel,y),(-x,y-bevel),(-x,-y+bevel)]
faces = [(0,1,4,5),(1,2,3,4),(5,6,7,0)]
def build(path, probe):
    with path.open("wb") as f:
        def put(fmt, *args):
            f.write(pack("<"+fmt, *args))
        put("4sII", b"MLOD",257,1)
        put("4s6I",b"P3DM",28,256,len(points),2,2*len(faces),0)
        for u,v in points:
            put("fffI",u,0,v,0)
        put("fff",0,-1,0)
        put("fff",0,1,0)
        # Opposite winding with identical vertex UVs prevents a culled display.
        for side in (0, 1):
            for face in faces:
                put("I",4)
                for i in (reversed(face) if side else face):
                    u,v=points[i]
                    put("IIff",i,side,.5+u/(2*x),.5-v/(2*y))
                put("I",0)
                color = b"#(rgb,8,8,3)color(1,0,0.65,1)" if face == faces[0] else b"#(rgb,8,8,3)color(0,1,1,1)"
                f.write((color if probe else texture)+b"\0"+material+b"\0")
        f.write(b"TAGG\x01#Property#\0")
        put("I64s64s",128,b"autocenter",b"0")
        f.write(b"\x01#EndOfFile#\0")
        put("If",0,1.0)

build(output, False)
build(output.with_name("probe.p3d"), True)

# Raised version. The anchor stays at the display center. All parts share one
# rigid mesh so the housing requires no extra objects or per-frame updates.
def build_housing(path):
    from math import sqrt
    vertices, surfaces, normals = [], [], []
    def color(rgb):
        return ("#(rgb,8,8,3)color(%s,1)" % ",".join(map(str,rgb))).encode()
    charcoal = color((.055,.062,.075))
    edge = color((.22,.24,.265))
    rail = color((.12,.13,.15))
    inset = color((.016,.02,.025))
    def ring(w,h,b,z,dx=0,dy=0):
        # Millimetres. File axes are X,Z,Y.
        pts = [(-w+b,-h),(w-b,-h),(w,-h+b),(w,h-b),
               (w-b,h),(-w+b,h),(-w,h-b),(-w,-h+b)]
        start = len(vertices)
        vertices.extend(((u+dx)*.001,z*.001,(v+dy)*.001) for u,v in pts)
        return list(range(start,start+8))
    def quad(ids,tex):
        p,q,r,t = (vertices[i] for i in ids)
        a = [v-u for u,v in zip(p,q)]
        b = [v-u for u,v in zip(p,r)]
        n = [a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0]]
        size = sqrt(sum(v*v for v in n))
        assert size > 1e-10
        n = tuple(v/size for v in n)
        assert abs(sum(v*(k-j) for v,j,k in zip(n,p,t))) < 1e-7
        for side in (1,-1):
            surfaces.append((ids if side==1 else ids[::-1],len(normals),tex))
            normals.append(tuple(side*v for v in n))
    def join(a,b,tex):
        for i in range(8):
            j = (i+1)%8
            quad([a[i],a[j],b[j],b[i]],tex)
    def cap(a,tex):
        for f in faces:
            quad([a[i] for i in f],tex)
    def block(dx,dy,w,h,b,back,front,tex):
        a = ring(w,h,b,back,dx,dy)
        c = ring(w,h,b,front,dx,dy)
        join(a,c,tex)
        cap(a,inset)
        cap(c,tex)
    # Retain the tested UVs and bevel. Recess the active area inside the lip.
    active = ring(41.82,20.91,2.46,0)
    cap(active,texture)
    last = active
    for w,h,b,z,tex in [
        (42.45,21.54,2.83,.75,inset),(43.25,22.34,3.3,.75,charcoal),
        (43.65,22.74,3.5,1.15,edge),(45.5,24.59,4.5,1.15,rail),
        (46.4,25.49,5.1,.15,edge),(46.4,25.49,5.1,-4.6,charcoal),
        (45.3,24.39,4.45,-5.7,rail)]:
        nxt = ring(w,h,b,z)
        join(last,nxt,tex)
        last = nxt
    cap(last,charcoal)
    # Brackets run behind the existing TCP hinge, toward the gauntlet.
    for sign in (-1,1):
        u = sign*17
        block(u,-32,5.1,10,1.25,-14,-2,rail)
        block(u,-29,3.3,5,.8,-2.2,-1.5,inset)
        block(u,-26.5,5.65,2.1,.8,-6,.55,edge)
        block(u,-26.5,4.8,1,.6,.4,.75,charcoal)
        block(sign*37,23.45,3.4,.42,.25,1,1.3,inset)
        block(sign*37,-23.45,3.4,.42,.25,1,1.3,inset)
    with path.open("wb") as f:
        def put(fmt,*args):
            f.write(pack("<"+fmt,*args))
        put("4sII",b"MLOD",257,1)
        put("4s6I",b"P3DM",28,256,len(vertices),len(normals),len(surfaces),0)
        for v in vertices:
            put("fffI",*v,0)
        for n in normals:
            put("fff",*n)
        for ids,ni,tex in surfaces:
            put("I",4)
            for i,(s,t) in zip(ids,[(0,0),(1,0),(1,1),(0,1)]):
                if tex == texture:
                    u,_,v = vertices[i]
                    s,t = .5+u/(2*x),.5-v/(2*y)
                put("IIff",i,ni,s,t)
            put("I",0)
            f.write(tex+b"\0"+(material if tex==texture else b"")+b"\0")
        f.write(b"TAGG\x01#Property#\0")
        put("I64s64s",128,b"autocenter",b"0")
        f.write(b"\x01#EndOfFile#\0")
        put("If",0,1.0)
    print(path.name,len(vertices),len(surfaces))

build_housing(output.with_name("mounted.p3d"))
