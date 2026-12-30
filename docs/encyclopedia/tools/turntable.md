[Dictionary](../15-skills-plugins-and-command-dictionary.md) · [Chapter 05](../05-lighting-and-atmosphere.md)

# `turntable`

Set up rotating product presentation and lighting. Use `$blender-lighting-lookdev` in Codex.

> Create a 120-frame turntable with a studio backdrop.

![Above — overcast, low warm sunlight and blue hour. Below — moonlight, fog and lightning.](../plates/5.jpg)

## Inspect the accepted options

From your Codex home directory with Python and Blender available, run this help command. It does not process a project.

~~~powershell
python skills/blender-core/scripts/run_in_blender.py --tool turntable -- --help
~~~

## Options and example requests

The prompts below are follow-ups to the example above. A list separated by dots gives accepted choices. Do not enter the dots.

| Keyword | What it means | Example prompt |
|---|---|---|
| `--objects` | exact object names (omit for the tool's default scope) · one or more, text | Use `--objects RadioCase` for the turntable example. Check the result against the original. |
| `--save` | CLI only: save .blend after a successful run · text | Use turntable and save the result to turntable_review.blend with --save. |
| `--rig` | Choose the studio lighting arrangement. `studio` · `hdri` · `both` | Use turntable with --rig studio on a test copy and show the result. |
| `--hdri` | Choose an environment image · text | Use `--hdri studio.hdr` for the turntable example. Check the result against the original. |
| `--hdri-strength` | Scale the environment lighting · default `1.0`, number | Use `--hdri-strength 1.0` for the turntable example. Check the result against the original. |
| `--frames` | Set the turntable duration in frames · default `120`, integer | Use --frames in turntable for a one-second test at 24 fps. Show the frame selection. |
| `--lens` | Choose the camera focal length · default `85.0`, number | Use `--lens 85.0` for the turntable example. Check the result against the original. |
| `--backdrop` | Include a studio backdrop · sets backdrop to True | Try `--backdrop` with turntable on a copy. Report what changes when the switch is omitted. |
| `--elevation` | Adjust the vertical angle · default `15.0`, number | Use `--elevation 15` for the turntable example. Check the result against the original. |

## Value guide

| Keyword | What it means | Example prompt |
|---|---|---|
| `--rig studio` | Light the model with studio fixtures. | For turntable, use `--rig studio` on a copy. Light the model with studio fixtures and compare with the baseline. |
| `--rig hdri` | Use an environment panorama. | For turntable, use `--rig hdri` on a copy. Use an environment panorama and compare with the baseline. |
| `--rig both` | Combine the panorama with studio lights. | For turntable, use `--rig both` on a copy. Combine the panorama with studio lights and compare with the baseline. |
