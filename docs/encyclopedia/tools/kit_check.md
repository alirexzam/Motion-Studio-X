[Dictionary](../15-skills-plugins-and-command-dictionary.md) · [Chapter 11](../11-environments-and-procedural-generation.md)

# `kit_check`

Check modular dimensions, pivots and grid alignment. Use `$blender-environment-kits` in Codex.

> Verify that Wall_A and Corner_B meet on a two-meter grid.

![Terrain form, material regions and scattered trees. Notice where the rock remains exposed.](../plates/11.jpg)

## Inspect the accepted options

From your Codex home directory with Python and Blender available, run this help command. It does not process a project.

~~~powershell
python skills/blender-core/scripts/run_in_blender.py --tool kit_check -- --help
~~~

## Options and example requests

The prompts below are follow-ups to the example above. A list separated by dots gives accepted choices. Do not enter the dots.

| Keyword | What it means | Example prompt |
|---|---|---|
| `--objects` | exact object names (omit for the tool's default scope) · one or more, text | Use `--objects RadioCase` for the kit_check example. Check the result against the original. |
| `--save` | CLI only: save .blend after a successful run · text | Use kit_check and save the result to kit_check_review.blend with --save. |
| `--grid` | Set the spacing between snap points · default `0.5`, number | Use `--grid 0.5` for the kit_check example. Check the result against the original. |
| `--pivot` | Specify the required origin location. `corner` · `bottom-center` · `center` | Use kit_check with --pivot corner on a test copy and show the result. |
| `--texture` | Set the expected texture size · default `2048`, integer | Use `--texture 2048` for the kit_check example. Check the result against the original. |
| `--tol` | Set the allowed deviation from the grid · default `0.001`, number | Use `--tol 0.001` for the kit_check example. Check the result against the original. |
| `--prefix` | Choose the kit naming prefix · default `SM_`, text | Use `--prefix SM_` for the kit_check example. Check the result against the original. |
| `--fix` | Request supported repairs on a copy · sets fix to True | Try `--fix` with kit_check on a copy. Report what changes when the switch is omitted. |

## Value guide

| Keyword | What it means | Example prompt |
|---|---|---|
| `--pivot corner` | Snap from a corner. | For kit_check, use `--pivot corner` on a copy. Snap from a corner and compare with the baseline. |
| `--pivot bottom-center` | Place the origin centrally at floor level. | For kit_check, use `--pivot bottom-center` on a copy. Place the origin centrally at floor level and compare with the baseline. |
| `--pivot center` | Center the origin within the bounds. | For kit_check, use `--pivot center` on a copy. Center the origin within the bounds and compare with the baseline. |
