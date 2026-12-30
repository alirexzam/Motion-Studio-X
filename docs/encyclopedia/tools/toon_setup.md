[Dictionary](../15-skills-plugins-and-command-dictionary.md) · [Chapter 02](../02-art-styles-and-aesthetics.md)

# `toon_setup`

Apply graphic lighting bands and contours. Use `$blender-stylized-npr` in Codex.

> Create an ink outline and two shadow bands on the field radio.

![Top row, left to right — photographic, low poly and cel shaded. Below — clay, wireframe and pixel art.](../plates/2.jpg)

## Inspect the accepted options

From your Codex home directory with Python and Blender available, run this help command. It does not process a project.

~~~powershell
python skills/blender-core/scripts/run_in_blender.py --tool toon_setup -- --help
~~~

## Options and example requests

The prompts below are follow-ups to the example above. A list separated by dots gives accepted choices. Do not enter the dots.

| Keyword | What it means | Example prompt |
|---|---|---|
| `--objects` | exact object names (omit for the tool's default scope) · one or more, text | Use `--objects RadioCase` for the toon_setup example. Check the result against the original. |
| `--save` | CLI only: save .blend after a successful run · text | Use toon_setup and save the result to toon_setup_review.blend with --save. |
| `--bands` | Set the number of tonal steps. `2` · `3` | Use toon_setup with --bands 2 on a test copy and show the result. |
| `--shadow-tint` | sRGB multiplier · default `[0.6, 0.55, 0.75]`, 3 values, number | Use `--shadow-tint 0.6 0.55 0.75` for the toon_setup example. Check the result against the original. |
| `--threshold` | Set the boundary between light and shadow · default `0.0`, number | Use `--threshold 0.0` for the toon_setup example. Check the result against the original. |
| `--softness` | Control transition softness · default `0.02`, number | Use `--softness 0.02` for the toon_setup example. Check the result against the original. |
| `--rim` | Emphasize silhouette lighting · default `0.0`, number | Use `--rim 0.4` for the toon_setup example. Check the result against the original. |
| `--spec` | Set the stylized highlight strength · default `0.0`, number | Use `--spec 0.25` for the toon_setup example. Check the result against the original. |
| `--outline` | Control the contour around the object · default `0.004`, number | Use `--outline 0.004` for the toon_setup example. Check the result against the original. |
| `--line-radius` | Set line thickness · default `0.002`, number | Use `--line-radius 0.002` for the toon_setup example. Check the result against the original. |
| `--lighting` | Choose the source of toon illumination. `key` · `scene` | Use toon_setup with --lighting key on a test copy and show the result. |
| `--light` | sun object for key lighting (default: first sun) · text | Use `--light Key` for the toon_setup example. Check the result against the original. |
| `--outline-color` | sRGB · default `[0.05, 0.04, 0.06]`, 3 values, number | Use `--outline-color 0.05 0.04 0.06` for the toon_setup example. Check the result against the original. |
| `--outline-group` | vertex group scaling outline width · text | Use `--outline-group Contours` for the toon_setup example. Check the result against the original. |
| `--smooth-normals` | Smooth the normals for contour generation · sets smooth_normals to True | Try `--smooth-normals` with toon_setup on a copy. Report what changes when the switch is omitted. |
| `--line-art` | Generate visible contour strokes · sets line_art to True | Try `--line-art` with toon_setup on a copy. Report what changes when the switch is omitted. |
| `--remove` | Remove the generated effect · sets remove to True | Try `--remove` with toon_setup on a copy. Report what changes when the switch is omitted. |

## Value guide

| Keyword | What it means | Example prompt |
|---|---|---|
| `--bands 2` | Separate shadow and light. | For toon_setup, use `--bands 2` on a copy. Separate shadow and light and compare with the baseline. |
| `--bands 3` | Add a middle tone between light and shadow. | For toon_setup, use `--bands 3` on a copy. Add a middle tone between light and shadow and compare with the baseline. |
| `--lighting key` | Drive shading from a key direction. | For toon_setup, use `--lighting key` on a copy. Drive shading from a key direction and compare with the baseline. |
| `--lighting scene` | Respond to the scene lighting. | For toon_setup, use `--lighting scene` on a copy. Respond to the scene lighting and compare with the baseline. |
