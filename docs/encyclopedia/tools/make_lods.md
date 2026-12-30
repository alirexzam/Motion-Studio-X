[Dictionary](../15-skills-plugins-and-command-dictionary.md) · [Chapter 14](../14-game-optimization-and-exporting.md)

# `make_lods`

Generate successively lighter mesh variants. Use `$blender-game-optimization` in Codex.

> Build two reduced copies of Radio and retain the original.

![Shaded and wireframe views of a headset. Look for edges that contribute to the outline.](../../images/optimization.jpg)

## Inspect the accepted options

From your Codex home directory with Python and Blender available, run this help command. It does not process a project.

~~~powershell
python skills/blender-core/scripts/run_in_blender.py --tool make_lods -- --help
~~~

## Options and example requests

The prompts below are follow-ups to the example above. A list separated by dots gives accepted choices. Do not enter the dots.

| Keyword | What it means | Example prompt |
|---|---|---|
| `--objects` | exact object names (omit for the tool's default scope) · one or more, text | Use `--objects RadioCase` for the make_lods example. Check the result against the original. |
| `--save` | CLI only: save .blend after a successful run · text | Use make_lods and save the result to make_lods_review.blend with --save. |
| `--ratios` | Set the target fractions for reduced meshes · zero or more, number | Use `--ratios 0.5 0.25` for the make_lods example. Check the result against the original. |
| `--mode` | Select the geometry reduction strategy. `collapse` · `planar` · `unsubdiv` | Use make_lods with --mode collapse on a test copy and show the result. |
| `--angles` | planar mode: degrees per LOD · zero or more, number | Use `--angles 5 12` for the make_lods example. Check the result against the original. |
| `--symmetry` | Preserve the symmetry of the model · sets symmetry to True | Try `--symmetry` with make_lods on a copy. Report what changes when the switch is omitted. |
| `--cleanup` | Clean generated LOD data · sets do_cleanup to True | Try `--cleanup` with make_lods on a copy. Report what changes when the switch is omitted. |
| `--rename` | Apply the LOD naming convention · sets rename to True | Try `--rename` with make_lods on a copy. Report what changes when the switch is omitted. |
| `--collection` | Choose the object collection · text | Use `--collection Props` for the make_lods example. Check the result against the original. |

## Value guide

| Keyword | What it means | Example prompt |
|---|---|---|
| `--mode collapse` | Reduce geometry through edge collapse. | For make_lods, use `--mode collapse` on a copy. Reduce geometry through edge collapse and compare with the baseline. |
| `--mode planar` | Merge nearly coplanar faces. | For make_lods, use `--mode planar` on a copy. Merge nearly coplanar faces and compare with the baseline. |
| `--mode unsubdiv` | Reverse regular subdivisions where possible. | For make_lods, use `--mode unsubdiv` on a copy. Reverse regular subdivisions where possible and compare with the baseline. |
