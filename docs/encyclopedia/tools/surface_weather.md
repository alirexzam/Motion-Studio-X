[Dictionary](../15-skills-plugins-and-command-dictionary.md) · [Chapter 12](../12-visual-effects-and-weather.md)

# `surface_weather`

Layer wet or snowy surface effects. Use `$blender-weather-fx` in Codex.

> Wet the cobblestones and mask puddles away from raised edges.

![Rain and reflections, falling snow and accumulation, then rising embers.](../plates/12.jpg)

## Inspect the accepted options

From your Codex home directory with Python and Blender available, run this help command. It does not process a project.

~~~powershell
python skills/blender-core/scripts/run_in_blender.py --tool surface_weather -- --help
~~~

## Options and example requests

The prompts below are follow-ups to the example above. A list separated by dots gives accepted choices. Do not enter the dots.

| Keyword | What it means | Example prompt |
|---|---|---|
| `--objects` | exact object names (omit for the tool's default scope) · one or more, text | Use `--objects RadioCase` for the surface_weather example. Check the result against the original. |
| `--save` | CLI only: save .blend after a successful run · text | Use surface_weather and save the result to surface_weather_review.blend with --save. |
| `--wetness` | Adjust the film of moisture · default `0.0`, number | Use `--wetness 0.75` for the surface_weather example. Check the result against the original. |
| `--puddles` | Control standing water coverage · default `0.0`, number | Use `--puddles 0.4` for the surface_weather example. Check the result against the original. |
| `--ripples` | Add waves to the water surface · default `0.0`, number | Use `--ripples 0.25` for the surface_weather example. Check the result against the original. |
| `--streaks` | Add vertical runoff marks · default `0.0`, number | Use `--streaks 0.2` for the surface_weather example. Check the result against the original. |
| `--snow` | Control snow coverage · default `0.0`, number | Use `--snow 0.6` for the surface_weather example. Check the result against the original. |
| `--snow-depth` | Set the thickness of the snow layer · default `0.0`, number | Use `--snow-depth 0.02` for the surface_weather example. Check the result against the original. |
| `--porosity` | Adjust how much moisture darkens the material · default `0.6`, number | Use `--porosity 0.6` for the surface_weather example. Check the result against the original. |
| `--scale` | Set the scale of the effect · default `3.0`, number | Use `--scale 3.0` for the surface_weather example. Check the result against the original. |
| `--vertex-mask` | Restrict the effect to a vertex mask · sets vertex_mask to True | Try `--vertex-mask` with surface_weather on a copy. Report what changes when the switch is omitted. |
| `--remove` | Remove the generated effect · sets remove to True | Try `--remove` with surface_weather on a copy. Report what changes when the switch is omitted. |
