[Dictionary](../15-skills-plugins-and-command-dictionary.md) · [Chapter 03](../03-3d-modeling-techniques.md)

# `apply_stack`

Build a hard-surface modifier stack. Use `$blender-hardsurface-modeling` in Codex.

> Add a reversible midpoly bevel stack to RadioCase and check the corners.

![Blockout, modeled details and topology inspection. Follow the handle and grille.](../plates/3.jpg)

## Inspect the accepted options

From your Codex home directory with Python and Blender available, run this help command. It does not process a project.

~~~powershell
python skills/blender-core/scripts/run_in_blender.py --tool apply_stack -- --help
~~~

## Options and example requests

The prompts below are follow-ups to the example above. A list separated by dots gives accepted choices. Do not enter the dots.

| Keyword | What it means | Example prompt |
|---|---|---|
| `--objects` | exact object names (omit for the tool's default scope) · one or more, text | Use `--objects RadioCase` for the apply_stack example. Check the result against the original. |
| `--save` | CLI only: save .blend after a successful run · text | Use apply_stack and save the result to apply_stack_review.blend with --save. |
| `--preset` | Select the starting configuration. `midpoly` · `subd` · `render` | Use apply_stack with --preset midpoly on a test copy and show the result. |
| `--width` | Set the width of the bevel · number | Use `--width 0.002` for the apply_stack example. Check the result against the original. |
| `--segments` | Set the number of segments across each bevel · integer | Use `--segments 3` for the apply_stack example. Check the result against the original. |
| `--angle` | Set the angle threshold in degrees · default `30.0`, number | Use `--angle 30.0` for the apply_stack example. Check the result against the original. |
| `--cutters` | Name the objects that cut the mesh · zero or more, text | Use `--cutters SocketCut` for the apply_stack example. Check the result against the original. |
| `--solver` | Choose the Boolean intersection algorithm. `EXACT` · `MANIFOLD` · `FLOAT` | Use apply_stack with --solver EXACT on a test copy and show the result. |
| `--operation` | Choose how to combine the two volumes. `DIFFERENCE` · `UNION` · `INTERSECT` | Use apply_stack with --operation DIFFERENCE on a test copy and show the result. |
| `--triangulate` | Convert faces into triangles · sets triangulate to True | Try `--triangulate` with apply_stack on a copy. Report what changes when the switch is omitted. |
| `--apply` | Commit the modifier changes to a duplicate · sets apply to True | Try `--apply` with apply_stack on a copy. Report what changes when the switch is omitted. |

## Value guide

| Keyword | What it means | Example prompt |
|---|---|---|
| `--preset midpoly` | Control highlights with a mid-poly bevel stack. | For apply_stack, use `--preset midpoly` on a copy. Control highlights with a mid-poly bevel stack and compare with the baseline. |
| `--preset subd` | Smooth curved surfaces with subdivision. | For apply_stack, use `--preset subd` on a copy. Smooth curved surfaces with subdivision and compare with the baseline. |
| `--preset render` | Prepare detailed geometry for rendering. | For apply_stack, use `--preset render` on a copy. Prepare detailed geometry for rendering and compare with the baseline. |
| `--solver EXACT` | Resolve complex Boolean overlaps with the exact solver. | For apply_stack, use `--solver EXACT` on a copy. Resolve complex Boolean overlaps with the exact solver and compare with the baseline. |
| `--solver MANIFOLD` | Use a solver intended for manifold inputs. | For apply_stack, use `--solver MANIFOLD` on a copy. Use a solver intended for manifold inputs and compare with the baseline. |
| `--solver FLOAT` | Try the floating-point solver on simple intersecting solids. | For apply_stack, use `--solver FLOAT` on a copy. Try the floating-point solver on simple intersecting solids and compare with the baseline. |
| `--operation DIFFERENCE` | Cut away the cutter volume. | For apply_stack, use `--operation DIFFERENCE` on a copy. Cut away the cutter volume and compare with the baseline. |
| `--operation UNION` | Join the overlapping shapes. | For apply_stack, use `--operation UNION` on a copy. Join the overlapping shapes and compare with the baseline. |
| `--operation INTERSECT` | Keep only their shared volume. | For apply_stack, use `--operation INTERSECT` on a copy. Keep only their shared volume and compare with the baseline. |
