[Dictionary](../15-skills-plugins-and-command-dictionary.md) · [Chapter 14](../14-game-optimization-and-exporting.md)

# `auto_retopo`

Rebuild a lower-density copy of a sculpt. Use `$blender-retopology-uv` in Codex.

> Reduce Cliff to 6,000 triangles and compare the silhouette.

![Shaded and wireframe views of a headset. Look for edges that contribute to the outline.](../../images/optimization.jpg)

## Inspect the accepted options

From your Codex home directory with Python and Blender available, run this help command. It does not process a project.

~~~powershell
python skills/blender-core/scripts/run_in_blender.py --tool auto_retopo -- --help
~~~

## Options and example requests

The prompts below are follow-ups to the example above. A list separated by dots gives accepted choices. Do not enter the dots.

| Keyword | What it means | Example prompt |
|---|---|---|
| `--objects` | exact object names (omit for the tool's default scope) · one or more, text | Use `--objects RadioCase` for the auto_retopo example. Check the result against the original. |
| `--save` | CLI only: save .blend after a successful run · text | Use auto_retopo and save the result to auto_retopo_review.blend with --save. |
| `--method` | Select the processing method. `quadriflow` · `decimate` · `planar` | Use auto_retopo with --method quadriflow on a test copy and show the result. |
| `--tris` | Set the target triangle count · default `10000`, integer | Use `--tris 10000` for the auto_retopo example. Check the result against the original. |
| `--voxel` | Choose the voxel remesh scale · default `0.0`, number | Use `--voxel 0.0` for the auto_retopo example. Check the result against the original. |
| `--symmetry` | Preserve the symmetry of the model · sets symmetry to True | Try `--symmetry` with auto_retopo on a copy. Report what changes when the switch is omitted. |

## Value guide

| Keyword | What it means | Example prompt |
|---|---|---|
| `--method quadriflow` | Rebuild the shape using mostly quadrilateral faces. | For auto_retopo, use `--method quadriflow` on a copy. Rebuild the shape using mostly quadrilateral faces and compare with the baseline. |
| `--method decimate` | Reduce mesh density by collapsing geometry. | For auto_retopo, use `--method decimate` on a copy. Reduce mesh density by collapsing geometry and compare with the baseline. |
| `--method planar` | Dissolve edges along nearly flat regions. | For auto_retopo, use `--method planar` on a copy. Dissolve edges along nearly flat regions and compare with the baseline. |
