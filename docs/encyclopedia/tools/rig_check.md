[Dictionary](../15-skills-plugins-and-command-dictionary.md) · [Chapter 08](../08-rigging-and-animation.md)

# `rig_check`

Inspect deformation weights and skeleton compatibility. Use `$blender-character-rigging` in Codex.

> Check HeroRig against the unreal profile and list weight problems.

![Armature and controls on a posed figure. Compare the elbow pivot with the shape of the arm.](../../images/rigging.jpg)

## Inspect the accepted options

From your Codex home directory with Python and Blender available, run this help command. It does not process a project.

~~~powershell
python skills/blender-core/scripts/run_in_blender.py --tool rig_check -- --help
~~~

## Options and example requests

The prompts below are follow-ups to the example above. A list separated by dots gives accepted choices. Do not enter the dots.

| Keyword | What it means | Example prompt |
|---|---|---|
| `--armature` | Identify the skeleton to inspect or bind · required, text | Use `--armature HeroRig` for the rig_check example. Check the result against the original. |
| `--meshes` | Select the mesh objects · one or more, text | Use `--meshes Body Jacket` for the rig_check example. Check the result against the original. |
| `--profile` | Choose validation rules for a target. `game` · `roblox` · `unity` · `unreal` | Use rig_check with --profile game on a test copy and show the result. |
| `--fix` | Request supported repairs on a copy · sets fix to True | Try `--fix` with rig_check on a copy. Report what changes when the switch is omitted. |
| `--limit` | Cap bone influences per vertex · default `4`, integer | Use `--limit 4` for the rig_check example. Check the result against the original. |
| `--save` | Save the successful result as a separate Blender file · text | Use rig_check and save the result to rig_check_review.blend with --save. |

## Value guide

| Keyword | What it means | Example prompt |
|---|---|---|
| `--profile game` | Check general game-rig constraints. | For rig_check, use `--profile game` on a copy. Check general game-rig constraints and compare with the baseline. |
| `--profile roblox` | Check a Roblox-bound skeleton. | For rig_check, use `--profile roblox` on a copy. Check a Roblox-bound skeleton and compare with the baseline. |
| `--profile unity` | Review the rig for Unity. | For rig_check, use `--profile unity` on a copy. Review the rig for Unity and compare with the baseline. |
| `--profile unreal` | Review the rig for Unreal. | For rig_check, use `--profile unreal` on a copy. Review the rig for Unreal and compare with the baseline. |
