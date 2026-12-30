[Dictionary](../15-skills-plugins-and-command-dictionary.md) · [Chapter 14](../14-game-optimization-and-exporting.md)

# `qa_check`

Inspect geometry for defects against a use profile. Use `$blender-asset-qa` in Codex.

> Check the prop for game use and flag UV issues.

![Shaded and wireframe views of a headset. Look for edges that contribute to the outline.](../../images/optimization.jpg)

## Inspect the accepted options

From your Codex home directory with Python and Blender available, run this help command. It does not process a project.

~~~powershell
python skills/blender-core/scripts/run_in_blender.py --tool qa_check -- --help
~~~

## Options and example requests

The prompts below are follow-ups to the example above. A list separated by dots gives accepted choices. Do not enter the dots.

| Keyword | What it means | Example prompt |
|---|---|---|
| `--objects` | exact object names (omit for the tool's default scope) · one or more, text | Use `--objects RadioCase` for the qa_check example. Check the result against the original. |
| `--profile` | Choose validation rules for a target. `game` · `render` · `print` · `roblox` | Use qa_check with --profile game on a test copy and show the result. |
| `--eps` | z-fight plane distance in scene units · default `0.001`, number | Use `--eps 0.001` for the qa_check example. Check the result against the original. |
| `--tol` | contact tolerance in scene units · default `0.002`, number | Use `--tol 0.002` for the qa_check example. Check the result against the original. |
| `--no-modifiers` | Inspect the base mesh before modifiers · sets no_modifiers to True | Try `--no-modifiers` with qa_check on a copy. Report what changes when the switch is omitted. |
| `--max-tris` | Set the upper limit for triangles · default `300000`, integer | Use `--max-tris 12000` for the qa_check example. Check the result against the original. |
| `--no-uv` | Skip the UV check when no UVs are expected · sets uv to False | Try `--no-uv` with qa_check on a copy. Report what changes when the switch is omitted. |

## Value guide

| Keyword | What it means | Example prompt |
|---|---|---|
| `--profile game` | Check geometry for real-time use. | For qa_check, use `--profile game` on a copy. Check geometry for real-time use and compare with the baseline. |
| `--profile render` | Prioritize render surface defects. | For qa_check, use `--profile render` on a copy. Prioritize render surface defects and compare with the baseline. |
| `--profile print` | Check printability concerns. | For qa_check, use `--profile print` on a copy. Check printability concerns and compare with the baseline. |
| `--profile roblox` | Apply the Roblox-oriented checks. | For qa_check, use `--profile roblox` on a copy. Apply the Roblox-oriented checks and compare with the baseline. |
