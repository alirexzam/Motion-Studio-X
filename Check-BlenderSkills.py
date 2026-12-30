"""Run inside background Blender after Restore-Skills has verified the pinned files."""
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
root = Path(sys.argv[-1]).resolve()
sys.path.insert(0, str(root / "blender-core/scripts"))
import run_in_blender
import env_report

catalog = run_in_blender.catalog()
skills = json.loads(Path(__file__).with_name("skills.lock.json").read_text(encoding="utf-8"))
expected = {}
for skill in skills:
    for item in skill["files"]:
        path = Path(item["path"])
        # track_camera requires a live Clip Editor and is excluded by the upstream catalog.
        if (item.get("local") and path.parent == Path("scripts") and path.suffix == ".py"
                and path.stem not in ("_bpyx", "run_in_blender", "track_camera")):
            expected[path.stem] = root / skill["name"] / path
for name, path in expected.items():
    if catalog.get(name) != path:
        raise RuntimeError(f"Unexpected tool mapping for {name}, expected {path}")
report = env_report.run()
if not expected or not report["ok"]:
    raise RuntimeError("Blender tool discovery failed")
print(f"Verified {len(expected)} Blender tools in Blender {report['blender']}")

# Regression: extracting an ordinary skeleton must not register the persistent
# Rigify versioning callback that can outlive its RNA properties after reset.
import bpy

sys.path.insert(0, str(root / "blender-character-rigging/scripts"))
import rigify_build

before = tuple(bpy.app.handlers.load_post)
bpy.ops.object.armature_add()
armature = bpy.context.object
result = rigify_build.run(rig=armature.name, game_skel=True)
if not result["game_skeleton"] or tuple(bpy.app.handlers.load_post) != before:
    raise RuntimeError("Skeleton extraction changed file-load callbacks")
print("Standalone skeleton extraction OK")
