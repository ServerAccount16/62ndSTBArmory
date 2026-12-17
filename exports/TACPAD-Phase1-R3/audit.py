import bpy, pathlib, json
def samples(path):
    bpy.ops.wm.open_mainfile(filepath=str(pathlib.Path.cwd()/path),use_scripts=False)
    s=bpy.context.scene
    obj=bpy.data.objects['ArmaRig']
    frames=[]
    for f in range(1,92):
        s.frame_set(f)
        frames.append({b.name:b.matrix.copy() for b in obj.pose.bones if not b.name.startswith('@')})
    return frames
a=samples('Wrist-check.blend')
b=samples('Studio.blend')
assert len(a[0])==len(b[0])==67 and set(a[0])==set(b[0])
def err(x,y):return max(abs(i-j) for row,col in zip(x,y) for i,j in zip(row,col))
errors=[(err(x[n],y[n]),(x[n].translation-y[n].translation).length) for x,y in zip(a,b) for n in x]
summary=dict(frames=len(a),bones=len(a[0]),checks=len(errors),max_matrix=max(e[0] for e in errors),max_mm=1000*max(e[1] for e in errors),loop_delta=max(err(b[0][n],b[-1][n]) for n in b[0]),travel_m=(b[0]['LeftHand'].translation-b[34]['LeftHand'].translation).length)
print(summary)
assert summary['max_matrix']<1e-4 and summary['loop_delta']<1e-4 and summary['travel_m']>.4
pathlib.Path('audit.json').write_text(json.dumps(summary,indent=2))

