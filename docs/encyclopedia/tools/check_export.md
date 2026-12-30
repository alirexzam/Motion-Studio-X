[Dictionary](../15-skills-plugins-and-command-dictionary.md) · [Chapter 14](../14-game-optimization-and-exporting.md)

# `check_export`

Reimport a delivered file and verify its contents. Use `$blender-export-pipelines` in Codex.

> Check hero.fbx for skin, animation and matching dimensions.

![Shaded and wireframe views of a headset. Look for edges that contribute to the outline.](../../images/optimization.jpg)

## Inspect the accepted options

From your Codex home directory with Python and Blender available, run this help command. It does not process a project.

~~~powershell
python skills/blender-core/scripts/run_in_blender.py --tool check_export -- --help
~~~

## Options and example requests

The prompts below are follow-ups to the example above. A list separated by dots gives accepted choices. Do not enter the dots.

| Keyword | What it means | Example prompt |
|---|---|---|
| `--file` | delivered file to read in a fresh scene · required, text | Use `--file hero.fbx` for the check_export example. Check the result against the original. |
| `--source-objects` | compare these exact meshes from --blend · one or more, text | Use `--source-objects Body` for the check_export example. Check the result against the original. |
| `--dimensions` | expected world XYZ size in meters · 3 values, number | Use `--dimensions 1 1 2` for the check_export example. Check the result against the original. |
| `--tolerance` | relative size tolerance (0.01 = 1 percent) · default `0.01`, number | Use `--tolerance 0.01` for the check_export example. Check the result against the original. |
| `--max-tris` | Set the upper limit for triangles · integer | Use `--max-tris 12000` for the check_export example. Check the result against the original. |
| `--max-materials` | maximum number of distinct materials used by faces · integer | Use `--max-materials 4` for the check_export example. Check the result against the original. |
| `--center` | expected world bounds center XYZ in meters · 3 values, number | Use `--center 0 0 0` for the check_export example. Check the result against the original. |
| `--center-tol` | max center distance from --center or source, in meters · number | Use `--center-tol 0.02` for the check_export example. Check the result against the original. |
| `--require` | Specify properties that must survive export. `uv` · `uv01` · `materials` · `textures` · `skin` · `morphs` · `animation` | Use check_export with --require uv on a test copy and show the result. |
| `--names` | exact required object names after import · one or more, text | Use `--names Body` for the check_export example. Check the result against the original. |
| `--frame` | measure static properties on this frame · integer | Use `--frame 12` for the check_export example. Check the result against the original. |
| `--frames` | compare positions at 1,12,24 or 1-48:3 with --source-objects · text | Use --frames in check_export for a one-second test at 24 fps. Show the frame selection. |
| `--position-tol` | maximum vertex distance in meters · default `0.0001`, number | Use `--position-tol 0.0001` for the check_export example. Check the result against the original. |
| `--track-vertices` | keep the first frame's unique vertex mapping · sets track_vertices to True | Try `--track-vertices` with check_export on a copy. Report what changes when the switch is omitted. |

## Value guide

| Keyword | What it means | Example prompt |
|---|---|---|
| `--require uv` | Require texture coordinates. | For check_export, use `--require uv` on a copy. Require texture coordinates and compare with the baseline. |
| `--require uv01` | Check the UVs against the unit tile. | For check_export, use `--require uv01` on a copy. Check the UVs against the unit tile and compare with the baseline. |
| `--require materials` | Require material assignments. | For check_export, use `--require materials` on a copy. Require material assignments and compare with the baseline. |
| `--require textures` | Check for texture data. | For check_export, use `--require textures` on a copy. Check for texture data and compare with the baseline. |
| `--require skin` | Check the skeletal binding. | For check_export, use `--require skin` on a copy. Check the skeletal binding and compare with the baseline. |
| `--require morphs` | Check for shape changes. | For check_export, use `--require morphs` on a copy. Check for shape changes and compare with the baseline. |
| `--require animation` | Check for animation data. | For check_export, use `--require animation` on a copy. Check for animation data and compare with the baseline. |
