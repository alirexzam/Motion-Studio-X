[Dictionary](../15-skills-plugins-and-command-dictionary.md) · [Chapter 14](../14-game-optimization-and-exporting.md)

# `texel_density`

Measure texture pixels per meter. Use `$blender-retopology-uv` in Codex.

> Compare the UV density of the handle and casing at 2K.

![Shaded and wireframe views of a headset. Look for edges that contribute to the outline.](../../images/optimization.jpg)

## Inspect the accepted options

From your Codex home directory with Python and Blender available, run this help command. It does not process a project.

~~~powershell
python skills/blender-core/scripts/run_in_blender.py --tool texel_density -- --help
~~~

## Options and example requests

The prompts below are follow-ups to the example above. A list separated by dots gives accepted choices. Do not enter the dots.

| Keyword | What it means | Example prompt |
|---|---|---|
| `--objects` | exact object names (omit for the tool's default scope) · one or more, text | Use `--objects RadioCase` for the texel_density example. Check the result against the original. |
| `--save` | CLI only: save .blend after a successful run · text | Use texel_density and save the result to texel_density_review.blend with --save. |
| `--res` | Set the working resolution · default `2048`, integer | Use `--res 2048` for the texel_density example. Check the result against the original. |
| `--set` | target px/m · number | Use `--set 512` for the texel_density example. Check the result against the original. |
| `--margin-px` | Reserve padding in pixels · default `8`, integer | Use `--margin-px 8` for the texel_density example. Check the result against the original. |
