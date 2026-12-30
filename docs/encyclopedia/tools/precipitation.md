[Dictionary](../15-skills-plugins-and-command-dictionary.md) · [Chapter 12](../12-visual-effects-and-weather.md)

# `precipitation`

Create a looping airborne particle effect. Use `$blender-weather-fx` in Codex.

> Create a four-second moderate rain cycle at 24 fps.

![Rain and reflections, falling snow and accumulation, then rising embers.](../plates/12.jpg)

## Inspect the accepted options

From your Codex home directory with Python and Blender available, run this help command. It does not process a project.

~~~powershell
python skills/blender-core/scripts/run_in_blender.py --tool precipitation -- --help
~~~

## Options and example requests

The prompts below are follow-ups to the example above. A list separated by dots gives accepted choices. Do not enter the dots.

| Keyword | What it means | Example prompt |
|---|---|---|
| `--type` | Choose the pattern to generate. `ash` · `dust` · `embers` · `rain` · `snow` | Use precipitation with --type ash on a test copy and show the result. |
| `--intensity` | Choose the amount of precipitation. `light` · `moderate` · `heavy` · `storm` | Use precipitation with --intensity light on a test copy and show the result. |
| `--density` | Set the concentration of generated elements · number | Use `--density 1` for the precipitation example. Check the result against the original. |
| `--wind` | Set wind direction and speed · default `[0.0, 0.0]`, 2 values, number | Use `--wind 0.0 0.0` for the precipitation example. Check the result against the original. |
| `--ground` | Set the ground reference for impacts · zero or more, text | Use `--ground 0` for the precipitation example. Check the result against the original. |
| `--distance` | Set the effect distance · default `18.0`, number | Use `--distance 18.0` for the precipitation example. Check the result against the original. |
| `--loop-frames` | Set the duration of a repeating cycle · integer | Use `--loop-frames 96` for the precipitation example. Check the result against the original. |
| `--seed` | Fix the random pattern for repeatable comparisons · default `0`, integer | Use `--seed 42` for the precipitation example. Check the result against the original. |
| `--no-splash` | Disable splash geometry · sets splash to False | Try `--no-splash` with precipitation on a copy. Report what changes when the switch is omitted. |
| `--max-count` | Cap the particle count · default `400000`, integer | Use `--max-count 400000` for the precipitation example. Check the result against the original. |
| `--save` | Save the successful result as a separate Blender file · text | Use precipitation and save the result to precipitation_review.blend with --save. |

## Value guide

| Keyword | What it means | Example prompt |
|---|---|---|
| `--type ash` | Drift cool flakes through the air. | For precipitation, use `--type ash` on a copy. Drift cool flakes through the air and compare with the baseline. |
| `--type dust` | Suspend fine particles in a beam of light. | For precipitation, use `--type dust` on a copy. Suspend fine particles in a beam of light and compare with the baseline. |
| `--type embers` | Show hot sparks rising. | For precipitation, use `--type embers` on a copy. Show hot sparks rising and compare with the baseline. |
| `--type rain` | Make falling water streaks. | For precipitation, use `--type rain` on a copy. Make falling water streaks and compare with the baseline. |
| `--type snow` | Create drifting snowflakes. | For precipitation, use `--type snow` on a copy. Create drifting snowflakes and compare with the baseline. |
| `--intensity light` | Keep individual particles sparse. | For precipitation, use `--intensity light` on a copy. Keep individual particles sparse and compare with the baseline. |
| `--intensity moderate` | Produce a steady visible fall. | For precipitation, use `--intensity moderate` on a copy. Produce a steady visible fall and compare with the baseline. |
| `--intensity heavy` | Increase coverage for dense precipitation. | For precipitation, use `--intensity heavy` on a copy. Increase coverage for dense precipitation and compare with the baseline. |
| `--intensity storm` | Test the strongest weather setting. | For precipitation, use `--intensity storm` on a copy. Test the strongest weather setting and compare with the baseline. |
