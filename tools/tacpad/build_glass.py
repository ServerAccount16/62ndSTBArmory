"""Build the TACPAD glass as a single local MLOD. No TCP assets required."""
from pathlib import Path
from struct import pack

output = Path(__file__).resolve().parents[2] / "addons/62stb_compat_tcp_tacpad/screen/glass.p3d"
texture = b"#(rgb,1024,512,1)ui('STB_TacpadDisplay','stb_tacpad_map')"
material = rb"z\62stb\addons\62stb_compat_tcp_tacpad\screen\glass.rvmat"
# Local X is right, Y is screen up, Z faces the wearer. Four bevels spare the bezel.
x, y, bevel = .051, .0255, .003
points = [(-x+bevel,-y),(x-bevel,-y),(x,-y+bevel),(x,y-bevel),
          (x-bevel,y),(-x+bevel,y),(-x,y-bevel),(-x,-y+bevel)]
faces = [(0,1,4,5),(1,2,3,4),(5,6,7,0)]
with output.open("wb") as f:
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
            f.write(texture+b"\0"+material+b"\0")
    f.write(b"TAGG\x01#Property#\0")
    put("I64s64s",128,b"autocenter",b"0")
    f.write(b"\x01#EndOfFile#\0")
    put("If",0,1.0)
