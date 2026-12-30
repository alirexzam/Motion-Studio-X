[Dictionary](../15-skills-plugins-and-command-dictionary.md) · [Chapter 04](../04-materials-and-textures.md)

# `build_pbr_material`

Assemble a physically based shader. Use `$blender-pbr-materials` in Codex.

> Give Dial a brushed metal appearance starting with the aluminum preset.

![From left — concrete, ceramic, copper, chrome, amber glass and wood. Compare the reflected softboxes.](../plates/4.jpg)

## Inspect the accepted options

From your Codex home directory with Python and Blender available, run this help command. It does not process a project.

~~~powershell
python skills/blender-core/scripts/run_in_blender.py --tool build_pbr_material -- --help
~~~

## Options and example requests

The prompts below are follow-ups to the example above. A list separated by dots gives accepted choices. Do not enter the dots.

| Keyword | What it means | Example prompt |
|---|---|---|
| `--objects` | exact object names (omit for the tool's default scope) · one or more, text | Use `--objects RadioCase` for the build_pbr_material example. Check the result against the original. |
| `--save` | CLI only: save .blend after a successful run · text | Use build_pbr_material and save the result to build_pbr_material_review.blend with --save. |
| `--name` | Name the generated result · default `M_Material`, text | Use `--name Review` for the build_pbr_material example. Check the result against the original. |
| `--textures` | Locate the source texture set · one or more, text | Use `--textures textures/` for the build_pbr_material example. Check the result against the original. |
| `--preset` | Choose a starting material. `aluminum` · `brass` · `ceramic` · `chrome` · `concrete` · `copper` · `fabric` · `glass` · `gold` · `iron` · `paint` · `plastic` · `rubber` · `silver` · `skin` · `titanium` · `water` · `wood` | Use build_pbr_material with --preset aluminum on a test copy and show the result. |
| `--color` | sRGB 0-1 override · 3 values, number | Use `--color 0.8 0.4 0.2` for the build_pbr_material example. Check the result against the original. |
| `--tile` | Set the texture repeat scale · default `1.0`, number | Use `--tile 1.0` for the build_pbr_material example. Check the result against the original. |
| `--alpha` | Set how transparency is handled. `clip` · `blend` | Use build_pbr_material with --alpha clip on a test copy and show the result. |
| `--displacement` | Select bump shading or combined displacement. `bump` · `both` | Use build_pbr_material with --displacement bump on a test copy and show the result. |
| `--dx-normal` | Interpret the normal map as DirectX · sets dx_normal to True | Try `--dx-normal` with build_pbr_material on a copy. Report what changes when the switch is omitted. |

## Value guide

| Keyword | What it means | Example prompt |
|---|---|---|
| `--preset aluminum` | Lightweight silvery metal with broad highlights when brushed. | Use aluminum on the handle and compare brushed and polished finishes. |
| `--preset brass` | Warm yellow copper alloy, useful for vintage controls. | Give the tuning dial a worn brass rim. |
| `--preset ceramic` | A nonmetal surface often finished with a reflective glaze. | Apply ivory ceramic to the insulator with a glossy glaze. |
| `--preset chrome` | A highly reflective finish that needs a visible environment. | Use chrome on the antenna and add two strip reflections. |
| `--preset concrete` | A rough mineral surface with pores and aggregate. | Make a concrete plinth with small air pockets. |
| `--preset copper` | A reddish metal with tinted reflections. | Render the coil as satin copper under neutral light. |
| `--preset fabric` | Fibers scatter light and can show grazing-angle sheen. | Give the speaker cloth a visible woven pattern. |
| `--preset glass` | A transmissive dielectric that reflects and refracts light. | Use clear glass with realistic thickness for the dial cover. |
| `--preset gold` | A yellow metal with strongly colored reflections. | Use polished gold only on the small contact pins. |
| `--preset iron` | A neutral metallic starting point for dark industrial surfaces. | Use iron on the hinge with rough oxidation around the pin. |
| `--preset paint` | An opaque surface coating that can cover a metal substrate. | Paint the shell orange and reveal metal at the corners. |
| `--preset plastic` | A dielectric with colored body and largely neutral reflections. | Create ivory molded plastic with faint texture on the knobs. |
| `--preset rubber` | Often a dark rough dielectric used for grips and seals. | Give the base feet soft rubber highlights. |
| `--preset silver` | Bright pale metal that reflects surrounding colors. | Compare silver contacts against gold under the same lighting. |
| `--preset skin` | An organic surface where subsurface scattering matters. | Compare the skin shader on an ear under front and back light. |
| `--preset titanium` | A gray metallic starting point for machined hardware. | Try bead-blasted titanium on the case fasteners. |
| `--preset water` | A reflective and refractive surface whose appearance depends on depth and waves. | Show the cabin reflected in rippling lake water. |
| `--preset wood` | An organic surface with grain direction and uneven pores. | Orient the oak grain along the length of the handle. |
| `--alpha clip` | Cut transparency at a threshold. | For build_pbr_material, use `--alpha clip` on a copy. Cut transparency at a threshold and compare with the baseline. |
| `--alpha blend` | Allow intermediate transparency. | For build_pbr_material, use `--alpha blend` on a copy. Allow intermediate transparency and compare with the baseline. |
| `--displacement bump` | Simulate shallow relief through shading. | For build_pbr_material, use `--displacement bump` on a copy. Simulate shallow relief through shading and compare with the baseline. |
| `--displacement both` | Combine bump shading with displacement where supported. | For build_pbr_material, use `--displacement both` on a copy. Combine bump shading with displacement where supported and compare with the baseline. |
