[Dictionary](../15-skills-plugins-and-command-dictionary.md) · [Chapter 11](../11-environments-and-procedural-generation.md)

# `gn_builder`

Construct a node graph from a structured specification. Use `$blender-geometry-nodes` in Codex.

> Create a repeatable post array from my node specification.

![Terrain form, material regions and scattered trees. Notice where the rock remains exposed.](../plates/11.jpg)

## Inspect the accepted options

From your Codex home directory with Python and Blender available, run this help command. It does not process a project.

~~~powershell
python skills/blender-core/scripts/run_in_blender.py --tool gn_builder -- --help
~~~

## Options and example requests

The prompts below are follow-ups to the example above. A list separated by dots gives accepted choices. Do not enter the dots.

| Keyword | What it means | Example prompt |
|---|---|---|
| `--spec` | Provide the node graph specification · text | Use `--spec graph.json` for the gn_builder example. Check the result against the original. |
| `--apply` | Choose the object receiving the node group · text | Use `--apply RadioCase` for the gn_builder example. Check the result against the original. |
| `--set` | Override exposed input values · zero or more, text | Override exposed input values with --set in gn_builder. |
| `--describe` | Inspect the graph interface · one or more, text | Use `--describe ShaderNodeBsdfPrincipled` for the gn_builder example. Check the result against the original. |
| `--save` | Save the successful result as a separate Blender file · text | Use gn_builder and save the result to gn_builder_review.blend with --save. |
