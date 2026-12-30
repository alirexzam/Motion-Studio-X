[Dictionary](../15-skills-plugins-and-command-dictionary.md) · [Chapter 04](../04-materials-and-textures.md)

# `decal`

Conform a small graphic to a surface. Use `$blender-pbr-materials` in Codex.

> Place label.png on the radio shell and check for flicker.

![From left — concrete, ceramic, copper, chrome, amber glass and wood. Compare the reflected softboxes.](../plates/4.jpg)

## Inspect the accepted options

From your Codex home directory with Python and Blender available, run this help command. It does not process a project.

~~~powershell
python skills/blender-core/scripts/run_in_blender.py --tool decal -- --help
~~~

## Options and example requests

The prompts below are follow-ups to the example above. A list separated by dots gives accepted choices. Do not enter the dots.

| Keyword | What it means | Example prompt |
|---|---|---|
| `--target` | Name the destination object · required, text | Use `--target RadioCase` for the decal example. Check the result against the original. |
| `--at` | world point near the surface · required, 3 values, number | Use `--at 0 0 0.2` for the decal example. Check the result against the original. |
| `--image` | Choose the graphic to project · text | Use `--image label.png` for the decal example. Check the result against the original. |
| `--color` | linear RGB if no image · default `[0.8, 0.8, 0.8]`, 3 values, number | Use `--color 0.8 0.4 0.2` for the decal example. Check the result against the original. |
| `--size` | width in m (height from image aspect) · default `0.5`, number | Use `--size 0.5` for the decal example. Check the result against the original. |
| `--rotation` | degrees about the surface normal · default `0.0`, number | Use `--rotation 0.0` for the decal example. Check the result against the original. |
| `--offset` | Separate the decal slightly from the surface · default `0.002`, number | Use `--offset 0.002` for the decal example. Check the result against the original. |
| `--subdiv` | Control subdivision detail · default `16`, integer | Use `--subdiv 16` for the decal example. Check the result against the original. |
| `--name` | Name the generated result · text | Use `--name Review` for the decal example. Check the result against the original. |
| `--save` | Save the successful result as a separate Blender file · text | Use decal and save the result to decal_review.blend with --save. |
