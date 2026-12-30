[Dictionary](../15-skills-plugins-and-command-dictionary.md) · [Chapter 12](../12-visual-effects-and-weather.md)

# `lightning`

Animate a bolt and surrounding illumination. Use `$blender-weather-fx` in Codex.

> Place two distant flashes behind the cabin during the shot.

![Rain and reflections, falling snow and accumulation, then rising embers.](../plates/12.jpg)

## Inspect the accepted options

From your Codex home directory with Python and Blender available, run this help command. It does not process a project.

~~~powershell
python skills/blender-core/scripts/run_in_blender.py --tool lightning -- --help
~~~

## Options and example requests

The prompts below are follow-ups to the example above. A list separated by dots gives accepted choices. Do not enter the dots.

| Keyword | What it means | Example prompt |
|---|---|---|
| `--flashes` | Choose the number of flash events · default `2`, integer | Use `--flashes 2` for the lightning example. Check the result against the original. |
| `--frames` | Select the frame range or samples · zero or more, integer | Use --frames in lightning for a one-second test at 24 fps. Show the frame selection. |
| `--strokes` | Set the number of strokes within a flash · default `3`, integer | Use `--strokes 3` for the lightning example. Check the result against the original. |
| `--at` | Position the lightning strike · 2 values, number | Use `--at 12 20` for the lightning example. Check the result against the original. |
| `--distance` | Set the effect distance · default `300.0`, number | Use `--distance 300.0` for the lightning example. Check the result against the original. |
| `--height` | Set the vertical extent · default `450.0`, number | Use `--height 450.0` for the lightning example. Check the result against the original. |
| `--strength` | Control flash intensity · default `1.0`, number | Use `--strength 1.0` for the lightning example. Check the result against the original. |
| `--no-bolt` | Omit the visible bolt · sets bolt to False | Try `--no-bolt` with lightning on a copy. Report what changes when the switch is omitted. |
| `--no-sky` | Leave sky illumination unchanged · sets sky to False | Try `--no-sky` with lightning on a copy. Report what changes when the switch is omitted. |
| `--seed` | Fix the random pattern for repeatable comparisons · default `0`, integer | Use `--seed 42` for the lightning example. Check the result against the original. |
| `--save` | Save the successful result as a separate Blender file · text | Use lightning and save the result to lightning_review.blend with --save. |
