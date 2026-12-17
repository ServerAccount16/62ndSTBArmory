import bpy, sys, os, addon_utils, math, json
from pathlib import Path
from mathutils import Matrix as M, Vector as V, Quaternion as Q
D=Path.cwd()
C=bpy.context
s=C.scene
o=bpy.data.objects['ArmaRig']
C.view_layer.objects.active=o
o.select_set(True)
if o.mode!='OBJECT': bpy.ops.object.mode_set(mode='OBJECT')
p=o.pose.bones
def update(): C.view_layer.update()
def snapshot():return {b.name:b.matrix.copy() for b in p if not b.name.startswith('@')}
def delta(a,b):return max(abs(x-y) for u,v in zip(a,b) for x,y in zip(u,v))
bpy.context.preferences.filepaths.save_version=0
def save(name):
    bpy.ops.wm.save_as_mainfile(filepath=str(D/name),relative_remap=False)

sys.path.insert(0,str(Path(os.environ['APPDATA'])/'Blender Foundation/Blender/4.5/extensions/blender_org'))
assert addon_utils.enable('Arma3ObjectBuilder',default_set=True)
from Arma3ObjectBuilder.utilities.data import ofp2_manskeleton
from Arma3ObjectBuilder.io import import_rtm
sk=s.a3ob_rigging.skeletons.add()
sk.name='OFP2_ManSkeleton'
for name,parent in ofp2_manskeleton.items():
    item=sk.bones.add()
    item.name=name
    item.parent=parent
names=[n for n in p.keys() if n.lower() in {i.lower() for i in ofp2_manskeleton}]
print('BONES',len(names),set(p.keys())-set(names))
o.animation_data_clear()
for b in p:b.matrix_basis=M.Identity(4)
p['@Control_Master'].location.z=1
update()
def target(side,xyz):
    b=p['@Ik_'+side+'Arm']
    b.location+=b.bone.matrix_local.to_3x3().inverted()@(V(xyz)-b.head)
    update()
def twist(side,angle):
    b=p['@Control_'+side[0]+'ArmTwist']
    b.rotation_quaternion=Q((0,1,0),angle)
    update()

def pole(side,xyz):
    b=p['@Pole_'+side+'Arm']
    m=b.matrix.copy()
    m.translation=V(xyz)
    b.matrix=m
    update()

# Only the mannequin is used for this unarmed test.
for x in list(s.objects):
    if x.type=='MESH' and x.name in ('Character reference','Head reference','Vest reference','HeadGear reference'):
        x.hide_set(False)
        x.hide_viewport=x.hide_render=False
        for mod in list(x.modifiers):
            if mod.type=='NODES':x.modifiers.remove(mod)
    elif x.type=='MESH' and not any(c.name=='WIDGETS' for c in x.users_collection):
        x.hide_set(True)
        x.hide_render=True
for side in ('Left','Right'):
    for bone in ['Hand','ForeArmRoll']:
        for c in p[side+bone].constraints:c.mute=True
    p[side+'Hand'].rotation_mode='QUATERNION'
    p[side+'ForeArmRoll'].rotation_mode='QUATERNION'
s.render.fps=30
s.render.fps_base=1
s.frame_start=1
s.frame_end=91
s.timeline_markers.clear()
for f,label in [(1,'Rest'),(12,'Lift'),(29,'Check'),(60,'Release'),(91,'Rest')]:s.timeline_markers.new(label,frame=f)
def orient(b,axes):
    m=axes.to_4x4()
    m.translation=b.head
    b.matrix=m
    update()
def wrist(side,normal):
    a=p[side+'ForeArm']
    y=a.y_axis.normalized()
    z=V(normal).cross(y).normalized()
    x=y.cross(z).normalized()
    mat=M((x,y,z)).transposed()
    orient(p[side+'ForeArmRoll'],mat)
    orient(p[side+'Hand'],mat @ a.bone.matrix_local.to_3x3().inverted() @ p[side+'Hand'].bone.matrix_local.to_3x3())
def mix(a,b,t):return V(a).lerp(V(b),t)
def ease(t):
    t=max(0,min(1,t))
    return t*t*(3-2*t)
def shoulder(t):
    b=p['LeftShoulder']
    r=b.bone.matrix_local.to_quaternion()
    b.rotation_quaternion=r.inverted()@Q((0,0,1),-.99*t)@Q((0,1,0),-.47*t)@r
    update()
previous={}
# Set all control poses before inserting keys, so evaluation does not feed keys back into IK.
frames=[]
for f in range(1,92):
    t=ease((f-2)/27)*ease((90-f)/29)
    h=ease((f-9)/24)*ease((86-f)/25)
    drift=math.sin((f-29)*.18)*t
    for n,w in [('Neck',.09),('Neck1',.06),('Head',.13)]:
        b=p[n]
        b.rotation_quaternion=b.bone.matrix_local.to_quaternion().inverted() @ Q((1,0,0),w*h) @ b.bone.matrix_local.to_quaternion()
    update()
    target('Right',(-.259,-.14,1.005))
    shoulder(t)
    target('Left',mix((.26,-.144,1.01),(-.105,-.375,1.643),t)+V((.038,-.14,.015))*(4*t*(1-t))+V((0,0,.003*drift)))
    pole('Left',mix((.5,.36,.9),(.87,-.61,2.04),t))
    # Orient the outer gauntlet toward the estimated neutral eye point.
    arm=p['LeftForeArm']
    pad=arm.head+.18*arm.y_axis
    wrist('Left',mix((-.95,.08,-.25),(pad-V((0,-.08,1.75))).normalized(),t))
    # Relax the hand below the bezel without changing the display angle.
    hand=p['LeftHand']
    orient(hand, Q((0,1,0),-.22*t).to_matrix() @ hand.matrix.to_3x3())
    wrist('Right',(1,.06,.1))
    for side in ('Left','Right'):
        for j,digit in enumerate(['Index','Middle','Ring','Pinky']):
            for k in range(1,4):
                b=p[side+'Hand'+digit+str(k)]
                for c in b.constraints:c.mute=True
                axis=b.bone.matrix_local.to_3x3().inverted()@p[side+'Hand'].bone.matrix_local.to_3x3().col[2]
                b.rotation_quaternion=Q(axis,(-1 if side=='Left' else 1)*(.23+.052*j+(.22*t if side=='Left' else 0))*[1,1.6,.72][k-1])
    p['@Control_LHandclose'].rotation_quaternion=Q((0,0,1),.105+.04*t)
    p['@Control_RHandClose'].rotation_quaternion=Q((0,0,1),-.10)
    update()
    # Bake IK for the left arm. Drive both forearm bones with one skinning
    # transform so rigid parts follow the display, whichever bone carries them.
    values={b.name:b.matrix_basis.copy() for b in p}
    upper=p['LeftArm']
    roll=p['LeftForeArmRoll']
    values[upper.name]=o.convert_space(pose_bone=upper, matrix=upper.matrix, from_space='POSE', to_space='LOCAL')
    skin=roll.matrix@roll.bone.matrix_local.inverted()
    m=skin@arm.bone.matrix_local
    values[arm.name]=o.convert_space(pose_bone=arm, matrix=m, from_space='POSE', to_space='LOCAL')
    frames.append(values)
    if f in (1,15,30):print('POS',f,p['LeftForeArm'].head,p['LeftHand'].head,p['LeftHand'].y_axis,p['LeftForeArmRoll'].x_axis)
for c in p['LeftForeArm'].constraints:c.mute=True
constant={n for n in frames[0] if all(delta(fr[n],frames[0][n])<1e-7 for fr in frames)}
for f,values in enumerate(frames,1):
    for n,m in values.items():
        b=p[n]
        if f>1 and n in constant:continue
        b.matrix_basis=m
        if b.rotation_mode=='QUATERNION' and n in previous and previous[n].dot(b.rotation_quaternion)<0:b.rotation_quaternion.negate()
        previous[n]=b.rotation_quaternion.copy()
        for path in ['location','rotation_quaternion' if b.rotation_mode=='QUATERNION' else 'rotation_euler','scale']:b.keyframe_insert(path,frame=f,group=n)
o.animation_data.action.name='TACPAD | Wrist check'
s.frame_set(33)
save('Wrist-check.blend')
for f in range(1,92):
    s.frame_set(f)
    a,r=p['LeftForeArm'],p['LeftForeArmRoll']
    assert delta(a.matrix_channel,r.matrix_channel)<1e-4
    assert (p['LeftHand'].head-p['@Ik_LeftArm'].head).length<.001
    if f==45:print('HOLD',a.head,p['LeftHand'].head,-a.x_axis,p['LeftArm'].head)

out=str(D/'Wrist-check.rtm')
assert 'FINISHED' in bpy.ops.a3ob.export_rtm(filepath=out,frame_start=1,frame_end=91,frame_source='SAMPLE_STEP',frame_step=1,skeleton_index=len(s.a3ob_rigging.skeletons)-1)

ref=[]
for f in range(1,92):
    s.frame_set(f)
    ref.append(snapshot())
# Remove solver dependencies on the playback copy. Reparent rest bones using the game hierarchy.
o.animation_data_clear()
for b in p:
    for c in list(b.constraints):b.constraints.remove(c)
    b.matrix_basis=M.Identity(4)
    b.rotation_mode='QUATERNION'
bpy.ops.object.mode_set(mode='EDIT')
eb=o.data.edit_bones
lookup={n.lower():n for n in names}
for b in list(eb):
    if b.name not in names:eb.remove(b)
for name,parent in ofp2_manskeleton.items():
    if name.lower() in lookup:
        b=eb[lookup[name.lower()]]
        b.use_connect=False
        b.use_inherit_rotation=True
        b.parent=eb.get(lookup.get(parent.lower(),''))
bpy.ops.object.mode_set(mode='OBJECT')
p=o.pose.bones
# A3OB 2.5 uses legacy Action.fcurves. Bridge only the Blender 5 curve API in memory.
if not hasattr(bpy.types.Action,'fcurves'):
    from types import SimpleNamespace
    original=import_rtm.import_keyframes
    def bridge(obj,action,*args):
        slot=action.slots.new('OBJECT',obj.name)
        obj.animation_data.action_slot=slot
        bag=action.layers.new('RTM').strips.new(type='KEYFRAME').channelbag(slot,ensure=True)
        class Curves:
            def new(self,prop,index,action_group):return bag.fcurves.new(prop,index=index)
            def find(self,data_path,index):return bag.fcurves.find(data_path,index=index)
        original(obj,SimpleNamespace(fcurves=Curves()),*args)
    import_rtm.import_keyframes=bridge
assert 'FINISHED' in bpy.ops.a3ob.import_rtm(filepath=out,mapping_mode='RANGE',frame_start=1,frame_end=91,make_active=True)
errs=[]
for f in range(1,92):
    s.frame_set(f)
    for n in names:
        a,b=ref[f-1][n],p[n].matrix
        errs.append((delta(a,b),n,f,(a.translation-b.translation).length))
print('PEAK step degrees',max((math.degrees(2*math.acos(min(1,abs(a[n].to_quaternion().dot(b[n].to_quaternion()))))),n,i) for i,(a,b) in enumerate(zip(ref,ref[1:]),1) for n in names))
print('RESULT',max(errs),max(e[3] for e in errs),p['LeftHand'].head)
s.frame_set(35)
save('Playback.blend')
assert max(errs)[0]<.0001

