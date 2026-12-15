"""Run from Blender in background mode. Bake the supplied Mixamo FBX actions."""
from pathlib import Path
import bpy
import numpy as np
import struct

root = Path(__file__).resolve().parent
assets = root / 'data' / 'Character'
bpy.ops.wm.read_factory_settings(use_empty=True)

def import_fbx(path):
    bpy.ops.import_scene.fbx(filepath=str(path), use_anim=True)
    objects = list(bpy.context.selected_objects)
    rig = next(o for o in objects if o.type == 'ARMATURE')
    mesh = next(o for o in objects if o.type == 'MESH')
    return rig, mesh

rig, mesh = import_fbx(assets / 'Mesh/bodybuilder.fbx')
data = mesh.data
data.calc_loop_triangles()
uv = data.uv_layers.active.data
corners = np.array([(data.loops[i].vertex_index, uv[i].uv.x, 1-uv[i].uv.y, 0)
                    for tri in data.loop_triangles for i in tri.loops], dtype='<f4')
frames = []
scene = bpy.context.scene
for name, count in [('Idle',150), ('Standard Walk',35), ('Running',19), ('Jumping',58)]:
    source, duplicate = import_fbx(assets / 'Animations.FBX' / ('bodybuilder@'+name+'.fbx'))
    action = source.animation_data.action
    rig.animation_data_create().action = action
    bpy.data.objects.remove(duplicate, do_unlink=True)
    bpy.data.objects.remove(source, do_unlink=True)
    first, last = map(int,action.frame_range)
    assert last-first == (300 if name=='Idle' else count-(name=='Jumping'))
    for i in range(count):
        scene.frame_set(first+i*(2 if name=='Idle' else 1))
        obj = mesh.evaluated_get(bpy.context.evaluated_depsgraph_get())
        verts = obj.data.vertices
        assert len(verts)==len(data.vertices)
        frame = np.zeros((len(verts),2,4),dtype='<f4')
        tmp = np.empty((len(verts),3),dtype='f')
        matrix = np.array(obj.matrix_world)
        verts.foreach_get('co',tmp.ravel())
        p = tmp @ matrix[:3,:3].T + matrix[:3,3]
        # Blender Z-up to OpenGL Y-up. Keep the vertical motion of the jump.
        frame[:,0,:3] = p[:,[0,2,1]] * [2,2,-2]
        verts.foreach_get('normal',tmp.ravel())
        n = tmp @ np.linalg.inv(matrix[:3,:3])
        frame[:,1,:3] = n[:,[0,2,1]] * [1,1,-1] / np.maximum(np.linalg.norm(n,axis=1,keepdims=True),1e-8)
        frames.append(frame)
        if i in (0,count//2,count-1):
            print(name,i,frame[:,0,:3].min(0),frame[:,0,:3].max(0))
    scene.frame_set(first)
# Header, per-corner index/UV records, then pairs of vec4 per vertex per pose.
with (root/'data/character_poses.bin').open('wb') as out:
    out.write(struct.pack('<4I',len(corners),len(data.vertices),len(frames),0))
    corners.tofile(out)
    np.stack(frames).tofile(out)
