[Dictionary](../15-skills-plugins-and-command-dictionary.md) · [Chapter 01](../01-getting-started-and-writing-prompts.md)

# `scene_audit`

Inspect scene organization, transforms and asset paths. Use `$blender-scene-setup` in Codex.

> Report unapplied scale and broken paths without fixing anything.

![A brief in four decisions. Name the subject, choose a palette, set a limit and check delivery.](../plates/1.svg)

## Inspect the accepted options

From your Codex home directory with Python and Blender available, run this help command. It does not process a project.

~~~powershell
python skills/blender-core/scripts/run_in_blender.py --tool scene_audit -- --help
~~~

## Options and example requests

The prompts below are follow-ups to the example above. A list separated by dots gives accepted choices. Do not enter the dots.

| Keyword | What it means | Example prompt |
|---|---|---|
| `--objects` | exact object names (omit for the tool's default scope) · one or more, text | Use `--objects RadioCase` for the scene_audit example. Check the result against the original. |
| `--save` | CLI only: save .blend after a successful run · text | Use scene_audit and save the result to scene_audit_review.blend with --save. |
| `--fix` | Choose which scene issues to repair on a copy. `purge` · `scale` · `paths` | Use scene_audit with --fix purge on a test copy and show the result. |

## Value guide

| Keyword | What it means | Example prompt |
|---|---|---|
| `--fix purge` | Clean unused data on a backup. | For scene_audit, use `--fix purge` on a copy. Clean unused data on a backup and compare with the baseline. |
| `--fix scale` | Apply supported scale corrections. | For scene_audit, use `--fix scale` on a copy. Apply supported scale corrections and compare with the baseline. |
| `--fix paths` | Repair supported file path issues. | For scene_audit, use `--fix paths` on a copy. Repair supported file path issues and compare with the baseline. |
