[Dictionary](../15-skills-plugins-and-command-dictionary.md) · [Chapter 04](../04-materials-and-textures.md)

# `smart_material`

Layer controllable wear over existing materials. Use `$blender-pbr-materials` in Codex.

> Add light edge wear and seam grime to the painted case.

![From left — concrete, ceramic, copper, chrome, amber glass and wood. Compare the reflected softboxes.](../plates/4.jpg)

## Inspect the accepted options

From your Codex home directory with Python and Blender available, run this help command. It does not process a project.

~~~powershell
python skills/blender-core/scripts/run_in_blender.py --tool smart_material -- --help
~~~

## Options and example requests

The prompts below are follow-ups to the example above. A list separated by dots gives accepted choices. Do not enter the dots.

| Keyword | What it means | Example prompt |
|---|---|---|
| `--objects` | exact object names (omit for the tool's default scope) · one or more, text | Use `--objects RadioCase` for the smart_material example. Check the result against the original. |
| `--save` | CLI only: save .blend after a successful run · text | Use smart_material and save the result to smart_material_review.blend with --save. |
| `--wear` | Control the amount of edge wear · default `0.0`, number | Use `--wear 0.3` for the smart_material example. Check the result against the original. |
| `--grime` | Add buildup in recesses · default `0.0`, number | Use `--grime 0.2` for the smart_material example. Check the result against the original. |
| `--dust` | Add surface dust · default `0.0`, number | Use `--dust 0.15` for the smart_material example. Check the result against the original. |
| `--rust` | Control corrosion coverage · default `0.0`, number | Use `--rust 0.25` for the smart_material example. Check the result against the original. |
| `--breakup` | Vary the regularity of the wear mask · default `0.3`, number | Use `--breakup 0.3` for the smart_material example. Check the result against the original. |
| `--scale` | Set the scale of the effect · default `0.1`, number | Use `--scale 0.1` for the smart_material example. Check the result against the original. |
| `--edge-width` | Choose the width of worn edges · default `0.02`, number | Use `--edge-width 0.02` for the smart_material example. Check the result against the original. |
| `--under-metallic` | Set the metallic response of exposed material · default `1.0`, number | Use `--under-metallic 1.0` for the smart_material example. Check the result against the original. |
| `--under-roughness` | Set the roughness beneath the coating · default `0.35`, number | Use `--under-roughness 0.35` for the smart_material example. Check the result against the original. |
| `--gain` | Adjust the mask strength · default `1.0`, number | Use `--gain 1.0` for the smart_material example. Check the result against the original. |
| `--under-color` | sRGB 0-1 · default `[0.56, 0.57, 0.58]`, 3 values, number | Use `--under-color 0.56 0.57 0.58` for the smart_material example. Check the result against the original. |
| `--grime-color` | sRGB 0-1 · default `[0.22, 0.19, 0.15]`, 3 values, number | Use `--grime-color 0.22 0.19 0.15` for the smart_material example. Check the result against the original. |
| `--dust-color` | sRGB 0-1 · default `[0.71, 0.67, 0.6]`, 3 values, number | Use `--dust-color 0.71 0.67 0.6` for the smart_material example. Check the result against the original. |
| `--curvature-map` | Supply an existing curvature texture · text | Use `--curvature-map curvature.png` for the smart_material example. Check the result against the original. |
| `--ao-map` | Supply an ambient occlusion texture · text | Use `--ao-map ao.png` for the smart_material example. Check the result against the original. |
| `--uv` | UV map for the mask images (default: active) · text | Use `--uv UVMap` for the smart_material example. Check the result against the original. |
| `--remove` | Remove the generated effect · sets remove to True | Try `--remove` with smart_material on a copy. Report what changes when the switch is omitted. |
