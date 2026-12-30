[Dictionary](../15-skills-plugins-and-command-dictionary.md) · [Chapter 07](../07-character-creation.md)

# `shapekeys`

Create, split or inspect facial shape keys. Use `$blender-facial-shapekeys` in Codex.

> List the face keys and split Smile into left and right controls.

![Base form, detailed sculpt and textured portrait. Compare the jaw, hairline and collar.](../plates/7.jpg)

## Inspect the accepted options

From your Codex home directory with Python and Blender available, run this help command. It does not process a project.

~~~powershell
python skills/blender-core/scripts/run_in_blender.py --tool shapekeys -- --help
~~~

## Options and example requests

The prompts below are follow-ups to the example above. A list separated by dots gives accepted choices. Do not enter the dots.

| Keyword | What it means | Example prompt |
|---|---|---|
| `--mesh` | Identify the mesh with shape keys · required, text | Use `--mesh Face` for the shapekeys example. Check the result against the original. |
| `--create` | Create a named facial channel set. `arkit` · `visemes` | Use shapekeys with --create arkit on a test copy and show the result. |
| `--split` | Split a shape into left and right controls · text | Use `--split Smile` for the shapekeys example. Check the result against the original. |
| `--mirror` | Reflect a shape to the opposite side · text | Use `--mirror Blink.L` for the shapekeys example. Check the result against the original. |
| `--report` | List the available facial shapes · sets report to True | Try `--report` with shapekeys on a copy. Report what changes when the switch is omitted. |
| `--drivers` | controller object name · text | Use `--drivers FaceControls` for the shapekeys example. Check the result against the original. |
| `--falloff` | blend width across X=0 (m) · default `0.02`, number | Use `--falloff 0.02` for the shapekeys example. Check the result against the original. |
| `--style` | Choose the sided shape key naming convention. `arkit` · `dot` | Use shapekeys with --style arkit on a test copy and show the result. |
| `--save` | Save the successful result as a separate Blender file · text | Use shapekeys and save the result to shapekeys_review.blend with --save. |

## Value guide

| Keyword | What it means | Example prompt |
|---|---|---|
| `--create arkit` | Prepare standardized facial movement channels. | For shapekeys, use `--create arkit` on a copy. Prepare standardized facial movement channels and compare with the baseline. |
| `--create visemes` | Prepare speech mouth shapes. | For shapekeys, use `--create visemes` on a copy. Prepare speech mouth shapes and compare with the baseline. |
| `--style arkit` | Use ARKit-style sided channel names. | For shapekeys, use `--style arkit` on a copy. Use ARKit-style sided channel names and compare with the baseline. |
| `--style dot` | Use dotted side suffixes. | For shapekeys, use `--style dot` on a copy. Use dotted side suffixes and compare with the baseline. |
