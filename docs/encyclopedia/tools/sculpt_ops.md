[Dictionary](../15-skills-plugins-and-command-dictionary.md) · [Chapter 03](../03-3d-modeling-techniques.md)

# `sculpt_ops`

Run procedural sculpt preparation outside interactive Sculpt Mode. Use `$blender-sculpting` in Codex.

> Prepare a voxel-remeshed copy of Rock and preserve its original.

![Blockout, modeled details and topology inspection. Follow the handle and grille.](../plates/3.jpg)

## Inspect the accepted options

From your Codex home directory with Python and Blender available, run this help command. It does not process a project.

~~~powershell
python skills/blender-core/scripts/run_in_blender.py --tool sculpt_ops -- --help
~~~

## Options and example requests

The prompts below are follow-ups to the example above. A list separated by dots gives accepted choices. Do not enter the dots.

| Keyword | What it means | Example prompt |
|---|---|---|
| `--objects` | exact object names (omit for the tool's default scope) · one or more, text | Use `--objects RadioCase` for the sculpt_ops example. Check the result against the original. |
| `--save` | CLI only: save .blend after a successful run · text | Use sculpt_ops and save the result to sculpt_ops_review.blend with --save. |
| `--ops` | Supply the ordered sculpt operations · default `[]`, zero or more, text | Use `--ops remesh=0.025` for the sculpt_ops example. Check the result against the original. |
