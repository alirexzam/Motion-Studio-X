[Dictionary](../15-skills-plugins-and-command-dictionary.md) · [Chapter 12](../12-visual-effects-and-weather.md)

# `composite`

Add or inspect an image processing graph. Use `$blender-compositing` in Codex.

> Blend the cabin over my plate with a restrained highlight glow.

![Rain and reflections, falling snow and accumulation, then rising embers.](../plates/12.jpg)

## Inspect the accepted options

From your Codex home directory with Python and Blender available, run this help command. It does not process a project.

~~~powershell
python skills/blender-core/scripts/run_in_blender.py --tool composite -- --help
~~~

## Options and example requests

The prompts below are follow-ups to the example above. A list separated by dots gives accepted choices. Do not enter the dots.

| Keyword | What it means | Example prompt |
|---|---|---|
| `--apply` | build or update a named effect · sets apply to True | Try `--apply` with composite on a copy. Report what changes when the switch is omitted. |
| `--remove` | remove only this tool's named effect · sets remove to True | Try `--remove` with composite on a copy. Report what changes when the switch is omitted. |
| `--name` | Name the generated result · default `Finish`, text | Use `--name Review` for the composite example. Check the result against the original. |
| `--plate` | still image behind the incoming alpha · text | Use `--plate lake.png` for the composite example. Check the result against the original. |
| `--fit` | Choose how the plate fills the frame. `Crop` · `Fit` | Use composite with --fit Crop on a test copy and show the result. |
| `--exposure` | scene-linear exposure in stops · default `0.0`, number | Use `--exposure 0.0` for the composite example. Check the result against the original. |
| `--saturation` | Adjust color intensity · default `1.0`, number | Use `--saturation 1.0` for the composite example. Check the result against the original. |
| `--bloom` | glare strength, zero disables bloom · default `0.0`, number | Use `--bloom 0.2` for the composite example. Check the result against the original. |
| `--threshold` | highlight threshold after grade · default `1.0`, number | Use `--threshold 1.0` for the composite example. Check the result against the original. |
| `--save` | save the resulting .blend · text | Use composite and save the result to composite_review.blend with --save. |

## Value guide

| Keyword | What it means | Example prompt |
|---|---|---|
| `--fit Crop` | Fill the frame and trim overflow. | For composite, use `--fit Crop` on a copy. Fill the frame and trim overflow and compare with the baseline. |
| `--fit Fit` | Keep the plate within the frame. | For composite, use `--fit Fit` on a copy. Keep the plate within the frame and compare with the baseline. |
