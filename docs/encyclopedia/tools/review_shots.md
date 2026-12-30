[Dictionary](../15-skills-plugins-and-command-dictionary.md) · [Chapter 03](../03-3d-modeling-techniques.md)

# `review_shots`

Produce inspection images from standard views. Use `$blender-asset-qa` in Codex.

> Render front and three-quarter wire views of the casing.

![Blockout, modeled details and topology inspection. Follow the handle and grille.](../plates/3.jpg)

## Inspect the accepted options

From your Codex home directory with Python and Blender available, run this help command. It does not process a project.

~~~powershell
python skills/blender-core/scripts/run_in_blender.py --tool review_shots -- --help
~~~

## Options and example requests

The prompts below are follow-ups to the example above. A list separated by dots gives accepted choices. Do not enter the dots.

| Keyword | What it means | Example prompt |
|---|---|---|
| `--objects` | exact object names (omit for the tool's default scope) · one or more, text | Use `--objects RadioCase` for the review_shots example. Check the result against the original. |
| `--out` | Choose a new output path · default ``, text | Send the review_shots output to a new review path with --out and keep the original. |
| `--views` | Select viewing directions. `front` · `back` · `right` · `left` · `top` · `bottom` · `three_quarter` | Use review_shots with --views front on a test copy and show the result. |
| `--mode` | Choose how the inspection surface is displayed. `solid` · `random` · `wire` · `material` | Use review_shots with --mode solid on a test copy and show the result. |
| `--res` | Set the working resolution · default `512`, integer | Use `--res 512` for the review_shots example. Check the result against the original. |

## Value guide

| Keyword | What it means | Example prompt |
|---|---|---|
| `--views front` | Examine the front elevation. | For review_shots, use `--views front` on a copy. Examine the front elevation and compare with the baseline. |
| `--views back` | Check the rear surface. | For review_shots, use `--views back` on a copy. Check the rear surface and compare with the baseline. |
| `--views right` | Inspect the right profile. | For review_shots, use `--views right` on a copy. Inspect the right profile and compare with the baseline. |
| `--views left` | Inspect the left profile. | For review_shots, use `--views left` on a copy. Inspect the left profile and compare with the baseline. |
| `--views top` | Check the footprint from above. | For review_shots, use `--views top` on a copy. Check the footprint from above and compare with the baseline. |
| `--views bottom` | Examine the underside. | For review_shots, use `--views bottom` on a copy. Examine the underside and compare with the baseline. |
| `--views three_quarter` | Show depth and two sides together. | For review_shots, use `--views three_quarter` on a copy. Show depth and two sides together and compare with the baseline. |
| `--mode solid` | Inspect the solid form. | For review_shots, use `--mode solid` on a copy. Inspect the solid form and compare with the baseline. |
| `--mode random` | Separate objects by contrasting colors. | For review_shots, use `--mode random` on a copy. Separate objects by contrasting colors and compare with the baseline. |
| `--mode wire` | Expose the mesh edges. | For review_shots, use `--mode wire` on a copy. Expose the mesh edges and compare with the baseline. |
| `--mode material` | Inspect surface appearance. | For review_shots, use `--mode material` on a copy. Inspect surface appearance and compare with the baseline. |
