[Dictionary](../15-skills-plugins-and-command-dictionary.md) · [Chapter 04](../04-materials-and-textures.md)

# `bake_maps`

Render texture maps from geometry or shaders. Use `$blender-texture-baking` in Codex.

> Bake normal and AO maps from RadioHigh to RadioLow at 2048 pixels.

![From left — concrete, ceramic, copper, chrome, amber glass and wood. Compare the reflected softboxes.](../plates/4.jpg)

## Inspect the accepted options

From your Codex home directory with Python and Blender available, run this help command. It does not process a project.

~~~powershell
python skills/blender-core/scripts/run_in_blender.py --tool bake_maps -- --help
~~~

## Options and example requests

The prompts below are follow-ups to the example above. A list separated by dots gives accepted choices. Do not enter the dots.

| Keyword | What it means | Example prompt |
|---|---|---|
| `--low` | Name the low-resolution receiver · required, text | Use `--low RadioLow` for the bake_maps example. Check the result against the original. |
| `--high` | Identify the detailed source meshes · zero or more, text | Use `--high RadioHigh` for the bake_maps example. Check the result against the original. |
| `--maps` | Choose texture channels to bake. `ao` · `basecolor` · `combined` · `curvature` · `emit` · `id` · `metallic` · `normal` · `opacity` · `position` · `roughness` · `thickness` | Use bake_maps with --maps ao on a test copy and show the result. |
| `--res` | Set the working resolution · default `2048`, integer | Use `--res 2048` for the bake_maps example. Check the result against the original. |
| `--samples` | Set the sampling count · default `64`, integer | Use `--samples 64` for the bake_maps example. Check the result against the original. |
| `--margin-px` | Reserve padding in pixels · default `16`, integer | Use `--margin-px 16` for the bake_maps example. Check the result against the original. |
| `--extrusion` | Set the bake ray extrusion distance · number | Use `--extrusion 0.01` for the bake_maps example. Check the result against the original. |
| `--cage` | Specify the projection cage · text | Use `--cage RadioCage` for the bake_maps example. Check the result against the original. |
| `--directx` | Use the DirectX normal convention · sets directx to True | Try `--directx` with bake_maps on a copy. Report what changes when the switch is omitted. |
| `--out` | Choose a new output path · default `//textures`, text | Send the bake_maps output to a new review path with --out and keep the original. |
| `--name` | Name the generated result · text | Use `--name Review` for the bake_maps example. Check the result against the original. |
| `--pack-orm` | Combine occlusion, roughness and metallic channels · sets pack_orm to True | Try `--pack-orm` with bake_maps on a copy. Report what changes when the switch is omitted. |
| `--device` | Select the processing hardware. `GPU` · `CPU` | Use bake_maps with --device GPU on a test copy and show the result. |
| `--uv-layer` | Choose a named UV layer · text | Use `--uv-layer UVMap` for the bake_maps example. Check the result against the original. |
| `--save` | Save the successful result as a separate Blender file · text | Use bake_maps and save the result to bake_maps_review.blend with --save. |

## Value guide

| Keyword | What it means | Example prompt |
|---|---|---|
| `--maps ao` | Capture crevice occlusion. | For bake_maps, use `--maps ao` on a copy. Capture crevice occlusion and compare with the baseline. |
| `--maps basecolor` | Transfer the unlit base color. | For bake_maps, use `--maps basecolor` on a copy. Transfer the unlit base color and compare with the baseline. |
| `--maps combined` | Combine the supported shading contributions. | For bake_maps, use `--maps combined` on a copy. Combine the supported shading contributions and compare with the baseline. |
| `--maps curvature` | Identify raised edges and recesses. | For bake_maps, use `--maps curvature` on a copy. Identify raised edges and recesses and compare with the baseline. |
| `--maps emit` | Capture self-illuminated areas. | For bake_maps, use `--maps emit` on a copy. Capture self-illuminated areas and compare with the baseline. |
| `--maps id` | Separate regions with flat identification colors. | For bake_maps, use `--maps id` on a copy. Separate regions with flat identification colors and compare with the baseline. |
| `--maps metallic` | Store metallic response. | For bake_maps, use `--maps metallic` on a copy. Store metallic response and compare with the baseline. |
| `--maps normal` | Transfer fine surface directions. | For bake_maps, use `--maps normal` on a copy. Transfer fine surface directions and compare with the baseline. |
| `--maps opacity` | Record visible coverage. | For bake_maps, use `--maps opacity` on a copy. Record visible coverage and compare with the baseline. |
| `--maps position` | Encode surface location. | For bake_maps, use `--maps position` on a copy. Encode surface location and compare with the baseline. |
| `--maps roughness` | Capture the spread of reflections. | For bake_maps, use `--maps roughness` on a copy. Capture the spread of reflections and compare with the baseline. |
| `--maps thickness` | Estimate how thick the surface is. | For bake_maps, use `--maps thickness` on a copy. Estimate how thick the surface is and compare with the baseline. |
| `--device GPU` | Run the bake on a supported graphics processor. | For bake_maps, use `--device GPU` on a copy. Run the bake on a supported graphics processor and compare with the baseline. |
| `--device CPU` | Bake on the central processor. | For bake_maps, use `--device CPU` on a copy. Bake on the central processor and compare with the baseline. |
