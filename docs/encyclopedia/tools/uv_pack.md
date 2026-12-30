[Dictionary](../15-skills-plugins-and-command-dictionary.md) · [Chapter 14](../14-game-optimization-and-exporting.md)

# `uv_pack`

Unwrap and arrange texture islands. Use `$blender-retopology-uv` in Codex.

> Unwrap the case along marked seams and pack with padding.

![Shaded and wireframe views of a headset. Look for edges that contribute to the outline.](../../images/optimization.jpg)

## Inspect the accepted options

From your Codex home directory with Python and Blender available, run this help command. It does not process a project.

~~~powershell
python skills/blender-core/scripts/run_in_blender.py --tool uv_pack -- --help
~~~

## Options and example requests

The prompts below are follow-ups to the example above. A list separated by dots gives accepted choices. Do not enter the dots.

| Keyword | What it means | Example prompt |
|---|---|---|
| `--objects` | exact object names (omit for the tool's default scope) · one or more, text | Use `--objects RadioCase` for the uv_pack example. Check the result against the original. |
| `--save` | CLI only: save .blend after a successful run · text | Use uv_pack and save the result to uv_pack_review.blend with --save. |
| `--method` | Select the processing method. `smart` · `seams` · `min_stretch` · `lightmap` | Use uv_pack with --method smart on a test copy and show the result. |
| `--angle` | Set the angle threshold in degrees · default `66.0`, number | Use `--angle 66.0` for the uv_pack example. Check the result against the original. |
| `--seams-from-sharp` | Derive UV cuts from sharp edges · number | Use `--seams-from-sharp 45` for the uv_pack example. Check the result against the original. |
| `--res` | Set the working resolution · default `2048`, integer | Use `--res 2048` for the uv_pack example. Check the result against the original. |
| `--margin-px` | Reserve padding in pixels · default `8`, integer | Use `--margin-px 8` for the uv_pack example. Check the result against the original. |
| `--lightmap` | also add UVMap_Lightmap. this repacks the active UVs (keep them with --method lightmap) · sets lightmap to True | Try `--lightmap` with uv_pack on a copy. Report what changes when the switch is omitted. |
| `--shape` | Choose how precisely UV island boundaries are approximated. `AABB` · `CONVEX` · `CONCAVE` | Use uv_pack with --shape AABB on a test copy and show the result. |

## Value guide

| Keyword | What it means | Example prompt |
|---|---|---|
| `--method smart` | Project islands automatically by angle. | For uv_pack, use `--method smart` on a copy. Project islands automatically by angle and compare with the baseline. |
| `--method seams` | Follow marked UV cuts. | For uv_pack, use `--method seams` on a copy. Follow marked UV cuts and compare with the baseline. |
| `--method min_stretch` | Reduce distortion during unwrapping. | For uv_pack, use `--method min_stretch` on a copy. Reduce distortion during unwrapping and compare with the baseline. |
| `--method lightmap` | Prepare a separate lighting layout. | For uv_pack, use `--method lightmap` on a copy. Prepare a separate lighting layout and compare with the baseline. |
| `--shape AABB` | Approximate each island by an axis-aligned rectangle. | For uv_pack, use `--shape AABB` on a copy. Approximate each island by an axis-aligned rectangle and compare with the baseline. |
| `--shape CONVEX` | Fit around convex outlines. | For uv_pack, use `--shape CONVEX` on a copy. Fit around convex outlines and compare with the baseline. |
| `--shape CONCAVE` | Use detailed concave boundaries for a tighter pack. | For uv_pack, use `--shape CONCAVE` on a copy. Use detailed concave boundaries for a tighter pack and compare with the baseline. |
