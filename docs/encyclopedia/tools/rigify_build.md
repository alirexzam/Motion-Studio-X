[Dictionary](../15-skills-plugins-and-command-dictionary.md) · [Chapter 08](../08-rigging-and-animation.md)

# `rigify_build`

Generate a control rig or extract a deform skeleton. Use `$blender-character-rigging` in Codex.

> Create a basic_human metarig and show joint alignment before generation.

![Armature and controls on a posed figure. Compare the elbow pivot with the shape of the arm.](../../images/rigging.jpg)

## Inspect the accepted options

From your Codex home directory with Python and Blender available, run this help command. It does not process a project.

~~~powershell
python skills/blender-core/scripts/run_in_blender.py --tool rigify_build -- --help
~~~

## Options and example requests

The prompts below are follow-ups to the example above. A list separated by dots gives accepted choices. Do not enter the dots.

| Keyword | What it means | Example prompt |
|---|---|---|
| `--add` | Choose a starter metarig. `basic_human` · `human` · `basic_quadruped` · `horse` · `wolf` · `cat` · `bird` · `shark` | Use rigify_build with --add basic_human on a test copy and show the result. |
| `--metarig` | Identify an existing metarig · text | Use `--metarig metarig` for the rigify_build example. Check the result against the original. |
| `--fit` | mesh to fit the metarig to · text | Use `--fit Body` for the rigify_build example. Check the result against the original. |
| `--no-face` | Omit facial rig generation · sets no_face to True | Try `--no-face` with rigify_build on a copy. Report what changes when the switch is omitted. |
| `--generate` | Build the control rig · sets generate to True | Try `--generate` with rigify_build on a copy. Report what changes when the switch is omitted. |
| `--game-skeleton` | Extract an export skeleton from deform bones · sets game_skel to True | Try `--game-skeleton` with rigify_build on a copy. Report what changes when the switch is omitted. |
| `--rig` | Specify the existing rig for skeleton extraction · text | Use `--rig ControlRig` for the rigify_build example. Check the result against the original. |
| `--keep-prefix` | Retain deform bone prefixes · sets strip_prefix to False | Try `--keep-prefix` with rigify_build on a copy. Report what changes when the switch is omitted. |
| `--save` | Save the successful result as a separate Blender file · text | Use rigify_build and save the result to rigify_build_review.blend with --save. |

## Value guide

| Keyword | What it means | Example prompt |
|---|---|---|
| `--add basic_human` | Block out a simple biped. | For rigify_build, use `--add basic_human` on a copy. Block out a simple biped and compare with the baseline. |
| `--add human` | Prepare a detailed humanoid. | For rigify_build, use `--add human` on a copy. Prepare a detailed humanoid and compare with the baseline. |
| `--add basic_quadruped` | Start with a generic four-legged skeleton. | For rigify_build, use `--add basic_quadruped` on a copy. Start with a generic four-legged skeleton and compare with the baseline. |
| `--add horse` | Fit a long-legged equine stance. | For rigify_build, use `--add horse` on a copy. Fit a long-legged equine stance and compare with the baseline. |
| `--add wolf` | Fit a canine spine and legs. | For rigify_build, use `--add wolf` on a copy. Fit a canine spine and legs and compare with the baseline. |
| `--add cat` | Fit a feline body. | For rigify_build, use `--add cat` on a copy. Fit a feline body and compare with the baseline. |
| `--add bird` | Place wing and leg joints. | For rigify_build, use `--add bird` on a copy. Place wing and leg joints and compare with the baseline. |
| `--add shark` | Align a swimming body and tail. | For rigify_build, use `--add shark` on a copy. Align a swimming body and tail and compare with the baseline. |
