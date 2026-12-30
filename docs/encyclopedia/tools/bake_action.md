[Dictionary](../15-skills-plugins-and-command-dictionary.md) · [Chapter 08](../08-rigging-and-animation.md)

# `bake_action`

Sample control rig motion onto an export rig. Use `$blender-motion-retargeting` in Codex.

> Bake Walk from ControlRig to GameRig with horizontal root travel.

![Armature and controls on a posed figure. Compare the elbow pivot with the shape of the arm.](../../images/rigging.jpg)

## Inspect the accepted options

From your Codex home directory with Python and Blender available, run this help command. It does not process a project.

~~~powershell
python skills/blender-core/scripts/run_in_blender.py --tool bake_action -- --help
~~~

## Options and example requests

The prompts below are follow-ups to the example above. A list separated by dots gives accepted choices. Do not enter the dots.

| Keyword | What it means | Example prompt |
|---|---|---|
| `--list` | List available actions before baking · sets list to True | Try `--list` with bake_action on a copy. Report what changes when the switch is omitted. |
| `--source` | Name the source armature · text | Use `--source CaptureRig` for the bake_action example. Check the result against the original. |
| `--target` | Name the destination object · text | Use `--target HeroRig` for the bake_action example. Check the result against the original. |
| `--actions` | Select the clips to bake · one or more, text | Use `--actions Walk Run` for the bake_action example. Check the result against the original. |
| `--root-motion` | Select horizontal or three-axis root travel. `xy` · `xyz` | Use bake_action with --root-motion xy on a test copy and show the result. |
| `--hips` | Identify the hip bone for motion extraction · text | Use `--hips Hips` for the bake_action example. Check the result against the original. |
| `--step` | Set the frame interval between samples · default `1`, integer | Use `--step 1` for the bake_action example. Check the result against the original. |
| `--no-clean` | Retain redundant keys for comparison · sets clean to False | Try `--no-clean` with bake_action on a copy. Report what changes when the switch is omitted. |
| `--follow` | Restore constraint following on the export rig · sets follow to True | Try `--follow` with bake_action on a copy. Report what changes when the switch is omitted. |
| `--save` | Save the successful result as a separate Blender file · text | Use bake_action and save the result to bake_action_review.blend with --save. |

## Value guide

| Keyword | What it means | Example prompt |
|---|---|---|
| `--root-motion xy` | Transfer horizontal travel and retain vertical movement on the body. | For bake_action, use `--root-motion xy` on a copy. Transfer horizontal travel and retain vertical movement on the body and compare with the baseline. |
| `--root-motion xyz` | Move all three translation axes onto the root. | For bake_action, use `--root-motion xyz` on a copy. Move all three translation axes onto the root and compare with the baseline. |
