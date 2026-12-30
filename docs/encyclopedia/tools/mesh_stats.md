[Dictionary](../15-skills-plugins-and-command-dictionary.md) · [Chapter 14](../14-game-optimization-and-exporting.md)

# `mesh_stats`

Measure evaluated geometry and compare platform budgets. Use `$blender-game-optimization` in Codex.

> Report evaluated triangles for the mobile version of Radio.

![Shaded and wireframe views of a headset. Look for edges that contribute to the outline.](../../images/optimization.jpg)

## Inspect the accepted options

From your Codex home directory with Python and Blender available, run this help command. It does not process a project.

~~~powershell
python skills/blender-core/scripts/run_in_blender.py --tool mesh_stats -- --help
~~~

## Options and example requests

The prompts below are follow-ups to the example above. A list separated by dots gives accepted choices. Do not enter the dots.

| Keyword | What it means | Example prompt |
|---|---|---|
| `--objects` | exact object names (omit for the tool's default scope) · one or more, text | Use `--objects RadioCase` for the mesh_stats example. Check the result against the original. |
| `--budget` | Choose the platform triangle budget. `mobile` · `roblox` · `web` · `vr` · `console` · `pc` | Use mesh_stats with --budget mobile on a test copy and show the result. |
| `--include-extras` | also count LOD1+ and collision meshes in the totals · sets include_extras to True | Try `--include-extras` with mesh_stats on a copy. Report what changes when the switch is omitted. |

## Value guide

| Keyword | What it means | Example prompt |
|---|---|---|
| `--budget mobile` | Check a mobile target. | For mesh_stats, use `--budget mobile` on a copy. Check a mobile target and compare with the baseline. |
| `--budget roblox` | Check the Roblox budget. | For mesh_stats, use `--budget roblox` on a copy. Check the Roblox budget and compare with the baseline. |
| `--budget web` | Estimate browser asset cost. | For mesh_stats, use `--budget web` on a copy. Estimate browser asset cost and compare with the baseline. |
| `--budget vr` | Check the virtual reality target. | For mesh_stats, use `--budget vr` on a copy. Check the virtual reality target and compare with the baseline. |
| `--budget console` | Review console mesh cost. | For mesh_stats, use `--budget console` on a copy. Review console mesh cost and compare with the baseline. |
| `--budget pc` | Review desktop mesh cost. | For mesh_stats, use `--budget pc` on a copy. Review desktop mesh cost and compare with the baseline. |
