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
s.frame_set(1)
base=snapshot()
bpy.ops.object.mode_set(mode='EDIT')
eb=o.data.edit_bones
for side in ['Left','Right']:
    t=eb['@Control_'+side[0]+'ArmTwist']
    t.use_connect=False
    t.parent=eb[side+'Shoulder']
bpy.ops.object.mode_set(mode='OBJECT')
s.frame_set(1)
test=snapshot()
print('CHANGES',[(k,round(delta(base[k],test[k]),5)) for k in base if delta(base[k],test[k])>1e-5])
for side in ['Left','Right']:
    t=p['@Control_'+side[0]+'ArmTwist']
    before=t.matrix_basis.copy()
    for angle in [-.34,0,.34]:
        t.rotation_quaternion=Q((0,1,0),angle)
        update()
        print('TWIST',side,angle,p[side+'ForeArm'].x_axis,p[side+'ForeArmRoll'].x_axis)
    t.matrix_basis=before
    update()
s.frame_set(1)
bpy.context.preferences.filepaths.save_version=0
def save(name):
    bpy.ops.wm.save_as_mainfile(filepath=str(D/name),relative_remap=False)
save('ArmaRig-IK.blend')
