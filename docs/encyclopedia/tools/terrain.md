[Dictionary](../15-skills-plugins-and-command-dictionary.md) · [Chapter 11](../11-environments-and-procedural-generation.md)

# `terrain`

Build terrain from procedural noise or an elevation image. Use `$blender-environment-kits` in Codex.

> Generate a ridged mountain with a level clearing for a cabin.

![Terrain form, material regions and scattered trees. Notice where the rock remains exposed.](../plates/11.jpg)

## Inspect the accepted options

From your Codex home directory with Python and Blender available, run this help command. It does not process a project.

~~~powershell
python skills/blender-core/scripts/run_in_blender.py --tool terrain -- --help
~~~

## Options and example requests

The prompts below are follow-ups to the example above. A list separated by dots gives accepted choices. Do not enter the dots.

| Keyword | What it means | Example prompt |
|---|---|---|
| `--size` | Set the terrain footprint · default `200.0`, number | Use `--size 200.0` for the terrain example. Check the result against the original. |
| `--res` | Set the terrain grid resolution · default `257`, integer | Use `--res 257` for the terrain example. Check the result against the original. |
| `--height` | Set the vertical extent · default `30.0`, number | Use `--height 30.0` for the terrain example. Check the result against the original. |
| `--scale` | Set the scale of the effect · default `80.0`, number | Use `--scale 80.0` for the terrain example. Check the result against the original. |
| `--octaves` | Control the number of noise detail layers · default `6`, integer | Use `--octaves 6` for the terrain example. Check the result against the original. |
| `--seed` | Fix the random pattern for repeatable comparisons · default `0`, integer | Use `--seed 42` for the terrain example. Check the result against the original. |
| `--erosion` | Adjust the erosion effect · default `0`, integer | Use `--erosion 0` for the terrain example. Check the result against the original. |
| `--terrace` | Introduce stepped elevations · default `0.0`, number | Use `--terrace 0.0` for the terrain example. Check the result against the original. |
| `--type` | Choose the terrain noise family. `fbm` · `ridged` · `hills` | Use terrain with --type fbm on a test copy and show the result. |
| `--heightmap` | Choose an elevation image · text | Use `--heightmap ridge.png` for the terrain example. Check the result against the original. |
| `--flatten` | Level a selected area · 3 values, number | Use `--flatten 0 0 15` for the terrain example. Check the result against the original. |
| `--material` | Assign a terrain material · sets material to True | Try `--material` with terrain on a copy. Report what changes when the switch is omitted. |
| `--export-heightmap` | Write elevation data to an image · text | Use `--export-heightmap heights.png` for the terrain example. Check the result against the original. |
| `--export-splat` | Write terrain layer masks · text | Use `--export-splat masks.png` for the terrain example. Check the result against the original. |
| `--name` | Name the generated result · default `Terrain`, text | Use `--name Review` for the terrain example. Check the result against the original. |
| `--save` | Save the successful result as a separate Blender file · text | Use terrain and save the result to terrain_review.blend with --save. |

## Value guide

| Keyword | What it means | Example prompt |
|---|---|---|
| `--type fbm` | Layer noise at different scales. | For terrain, use `--type fbm` on a copy. Layer noise at different scales and compare with the baseline. |
| `--type ridged` | Form sharp mountain crests. | For terrain, use `--type ridged` on a copy. Form sharp mountain crests and compare with the baseline. |
| `--type hills` | Create rolling low relief. | For terrain, use `--type hills` on a copy. Create rolling low relief and compare with the baseline. |
