import bpy, math, sys

# A new Blender profile only discovers the extension after the install process exits.
module = "bl_ext.user_default.mpfb"
if module not in bpy.context.preferences.addons:
    if sys.argv[-1] != "install":
        raise RuntimeError("Enable MPFB or rerun -Characters without -VerifyOnly")
    if "FINISHED" not in bpy.ops.preferences.addon_enable(module=module):
        raise RuntimeError("Failed to enable MPFB")
    if "FINISHED" not in bpy.ops.wm.save_userpref():
        raise RuntimeError("Failed to save MPFB preferences")
from bl_ext.user_default.mpfb.services.humanservice import HumanService
bpy.ops.wm.read_factory_settings(use_empty=True)
body=HumanService.create_human()
assert len(body.data.vertices)>5000
print("MPFB PASS",len(body.data.vertices),len(body.data.polygons))
bpy.ops.mesh.primitive_uv_sphere_add(radius=.1,location=(1,0,1))
sphere=bpy.context.object
bpy.ops.object.curves_empty_hair_add()
obj=bpy.context.object
hair=obj.data
hair.surface=sphere
hair.add_curves([8]*64)
assert len(hair.curves)==64 and len(hair.points)==512
