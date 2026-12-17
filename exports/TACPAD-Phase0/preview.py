import bpy, math
from pathlib import Path
from mathutils import Vector as V,Matrix as M
D=Path.cwd()
s=bpy.context.scene
o=bpy.data.objects['ArmaRig']
bpy.context.view_layer.objects.active=o
if o.mode!='OBJECT':bpy.ops.object.mode_set(mode='OBJECT')
s.frame_set(35)
s.render.engine='CYCLES'
s.cycles.samples=10
s.cycles.max_bounces=2
s.cycles.use_denoising=True
s.render.resolution_x=960
s.render.resolution_y=640
s.render.resolution_percentage=100
s.render.use_persistent_data=True
s.render.use_compositing=False
s.render.use_sequencer=False
s.render.image_settings.file_format='PNG'
s.render.film_transparent=False
s.render.use_stamp=False
s.view_settings.view_transform='AgX'
s.view_settings.look='AgX - Medium High Contrast'
s.world=bpy.data.worlds.new('Studio')
s.world.color=(.13,.17,.24)
s.world.use_nodes=True
nt=s.world.node_tree
bg=nt.nodes.get('Background')
bg.inputs[0].default_value=(.034,.052,.078,1)
def mat(name,color,glow=0):
    m=bpy.data.materials.new(name)
    m.use_nodes=True
    b=m.node_tree.nodes.get('Principled BSDF')
    b.inputs['Base Color'].default_value=(*color,1)
    b.inputs['Roughness'].default_value=.54
    if glow:
        b.inputs['Emission Color'].default_value=(*color,1)
        b.inputs['Emission Strength'].default_value=glow
    return m
shell=mat('Slate',(.048,.084,.117))
cloth=mat('Canvas',(.20,.29,.34))
head=mat('Clay',(.42,.49,.5))
rubber=mat('Seal',(.009,.017,.024))
led=mat('Instrument',(.015,.84,.75),2)
glass=mat('Glass',(.008,.089,.108),.45)
for x in list(s.objects):
    if x.type in ('LIGHT','FONT','CURVE'):x.hide_render=True
    if x.type!='MESH':continue
    if x.name not in ['Character reference','Vest reference','Head reference','HeadGear reference']:
        x.hide_render=True
        continue
    x.hide_render=False
    x.hide_set(False)
    x.data.materials.clear()
    x.data.materials.append({'Character reference':cloth,'Head reference':head}.get(x.name,shell))
    print('MESH',x.name,x.dimensions,x.visible_get())
    for f in x.data.polygons:f.use_smooth=True
def block(name,xyz,size,m,rad=.002):
    bpy.ops.mesh.primitive_cube_add(size=1)
    x=bpy.context.object
    x.name=name
    x.data.transform(M.Diagonal((*size,1)))
    x.data.materials.append(m)
    x.parent=o
    x.parent_type='BONE'
    x.parent_bone='LeftForeArmRoll'
    x.location=V(xyz)-V((0,o.data.bones[x.parent_bone].length,0))
    if rad:
        mod=x.modifiers.new('Round','BEVEL')
        mod.width=rad
        mod.segments=3
    return x
block('Cuff', (0,.202,0),(.102,.121,.11),rubber,.031)
block('Test pad',(-.058,.202,0),(.023,.13,.083),shell,.008)
block('Inset',(-.070,.202,0),(.004,.113,.069),glass)
for i in [-1,1]:
    for j in [-1,1]:
        block('Reticle',(-.0725,.202+i*.043,j*.029),(.001,.014,.002),led,0)
        block('Reticle',(-.0725,.202+i*.049,j*.024),(.001,.002,.01),led,0)
for i in range(3):
    block('Status',(-.073,.202+.01*(i-1),0),(.001,.005,.015+.006*i),led,0)
def aim(x,pos,target):
    x.location=pos
    x.rotation_euler=(V(target)-V(pos)).to_track_quat('-Z','Y').to_euler()
def light(pos,power,tint,size):
    bpy.ops.object.light_add(type='AREA')
    l=bpy.context.object
    l.data.energy=power
    l.data.color=tint
    l.data.shape='DISK'
    l.data.size=size
    aim(l,pos,(0,0,1.4))
light((-1.6,-2.4,3.4),150,(1,.87,.74),2)
light((2,-1,2),65,(.58,.8,1),1.6)
light((.6,1.3,2.4),185,(.36,.85,1),1)
bpy.ops.object.camera_add()
cam=s.camera=bpy.context.object
cam.data.lens=59
aim(cam,(1.18,-2.08,2.04),(0,-.09,1.397))
prefs=bpy.context.preferences.addons['cycles'].preferences
prefs.compute_device_type='OPTIX'
prefs.get_devices()
for d in prefs.devices:d.use=d.type=='OPTIX'
if any(d.use for d in prefs.devices):s.cycles.device='GPU'

s.cycles.denoiser='OPTIX' if s.cycles.device=='GPU' else 'OPENIMAGEDENOISE'
s.render.image_settings.color_mode='RGB'
s.render.image_settings.compression=12
s.render.filepath='//frames/front_'
for area in bpy.context.screen.areas:
    if area.type=='VIEW_3D':
        area.spaces.active.region_3d.view_perspective='CAMERA'
        area.spaces.active.overlay.show_overlays=False
        area.spaces.active.shading.color_type='MATERIAL'
for m in bpy.data.materials:
    if m.name in ['Clay','Canvas','Slate','Seal','Instrument','Glass']:
        m.diffuse_color=m.node_tree.nodes.get('Principled BSDF').inputs['Base Color'].default_value[:]

s.render.fps=30
s.frame_set(35)
bpy.context.preferences.filepaths.save_version=0
bpy.ops.wm.save_as_mainfile(filepath=str(D/'Studio.blend'))
def render(view):
    for f in [35,1,15]+[i for i in range(1,91) if i not in (35,1,15)]:
        s.frame_set(f)
        s.render.filepath=str(D/'frames'/('%s_%03d.png'%(view,f)))
        bpy.ops.render.render(write_still=True)
render('front')
for n in ('Head reference','HeadGear reference'):bpy.data.objects[n].hide_render=True
aim(cam,(.01,-.075,1.749),(.023,-.304,1.436))
cam.data.lens=21
render('wrist')

