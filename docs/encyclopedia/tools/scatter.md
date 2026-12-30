[Dictionary](../15-skills-plugins-and-command-dictionary.md) · [Chapter 11](../11-environments-and-procedural-generation.md)

# `scatter`

Place instances according to surface constraints. Use `$blender-environment-kits` in Codex.

> Scatter Pines on Mountain, avoiding steep rock faces.

![Terrain form, material regions and scattered trees. Notice where the rock remains exposed.](../plates/11.jpg)

## Inspect the accepted options

From your Codex home directory with Python and Blender available, run this help command. It does not process a project.

~~~powershell
python skills/blender-core/scripts/run_in_blender.py --tool scatter -- --help
~~~

## Options and example requests

The prompts below are follow-ups to the example above. A list separated by dots gives accepted choices. Do not enter the dots.

| Keyword | What it means | Example prompt |
|---|---|---|
| `--target` | Name the destination object · required, text | Use `--target Mountain` for the scatter example. Check the result against the original. |
| `--collection` | Choose the object collection · required, text | Use `--collection Pines` for the scatter example. Check the result against the original. |
| `--density` | Set the concentration of generated elements · default `0.1`, number | Use `--density 0.1` for the scatter example. Check the result against the original. |
| `--min-distance` | Set minimum separation between instances · default `1.0`, number | Use `--min-distance 1.0` for the scatter example. Check the result against the original. |
| `--max-slope` | Limit placement on steep slopes · default `30.0`, number | Use `--max-slope 30.0` for the scatter example. Check the result against the original. |
| `--height-min` | Exclude locations below this elevation · default `-1000000000.0`, number | Use `--height-min 5` for the scatter example. Check the result against the original. |
| `--height-max` | Exclude locations above this elevation · default `1000000000.0`, number | Use `--height-max 120` for the scatter example. Check the result against the original. |
| `--align` | Align instances to the surface · default `0.0`, number | Use `--align 0.0` for the scatter example. Check the result against the original. |
| `--mask` | vertex group / float attribute = density factor · text | Use `--mask Density` for the scatter example. Check the result against the original. |
| `--scale` | Set the instance scale range · default `[0.8, 1.2]`, 2 values, number | Use `--scale 0.8 1.2` for the scatter example. Check the result against the original. |
| `--seed` | Fix the random pattern for repeatable comparisons · default `0`, integer | Use `--seed 42` for the scatter example. Check the result against the original. |
| `--realize` | Convert instances to geometry · sets realize to True | Try `--realize` with scatter on a copy. Report what changes when the switch is omitted. |
| `--name` | Name the generated result · text | Use `--name Review` for the scatter example. Check the result against the original. |
| `--export-points` | JSON of instance world transforms · text | Use `--export-points pines.json` for the scatter example. Check the result against the original. |
| `--save` | Save the successful result as a separate Blender file · text | Use scatter and save the result to scatter_review.blend with --save. |
