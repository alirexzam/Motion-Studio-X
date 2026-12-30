[Dictionary](../15-skills-plugins-and-command-dictionary.md) · [Chapter 07](../07-character-creation.md)

# `garment`

Derive a clothing shell from a body region. Use `$blender-clothing` in Codex.

> Extract a vest from the torso group and test it during a reach.

![Base form, detailed sculpt and textured portrait. Compare the jaw, hairline and collar.](../plates/7.jpg)

## Inspect the accepted options

From your Codex home directory with Python and Blender available, run this help command. It does not process a project.

~~~powershell
python skills/blender-core/scripts/run_in_blender.py --tool garment -- --help
~~~

## Options and example requests

The prompts below are follow-ups to the example above. A list separated by dots gives accepted choices. Do not enter the dots.

| Keyword | What it means | Example prompt |
|---|---|---|
| `--body` | Identify the body used to derive clothing · required, text | Use `--body Hero` for the garment example. Check the result against the original. |
| `--group` | Select the garment region by vertex group · text | Use `--group Torso` for the garment example. Check the result against the original. |
| `--zmin` | Set the lower vertical bound · number | Use `--zmin 0.45` for the garment example. Check the result against the original. |
| `--zmax` | Set the upper vertical bound · number | Use `--zmax 0.9` for the garment example. Check the result against the original. |
| `--name` | Name the generated result · default `Garment`, text | Use `--name Review` for the garment example. Check the result against the original. |
| `--offset` | ease: gap to the skin (m) · default `0.008`, number | Use `--offset 0.008` for the garment example. Check the result against the original. |
| `--thickness` | cloth thickness (m) · default `0.003`, number | Use `--thickness 0.003` for the garment example. Check the result against the original. |
| `--subdiv` | Control subdivision detail · default `0`, integer | Use `--subdiv 0` for the garment example. Check the result against the original. |
| `--max-influences` | Cap bone influences on the garment · default `4`, integer | Use `--max-influences 4` for the garment example. Check the result against the original. |
| `--hide-body` | Hide covered body geometry · sets hide_body to True | Try `--hide-body` with garment on a copy. Report what changes when the switch is omitted. |
| `--drape` | cloth-sim frames to settle folds (0 = off) · default `0`, integer | Use `--drape 0` for the garment example. Check the result against the original. |
| `--morphs` | copy body shape keys as garment shape keys · sets morphs to True | Try `--morphs` with garment on a copy. Report what changes when the switch is omitted. |
| `--check` | garment to measure against --body · text | Use `--check Jacket` for the garment example. Check the result against the original. |
| `--frames` | check sampled poses, e.g. 1,10,20,30,40,50 or 1-50:5 · text | Use --frames in garment for a one-second test at 24 fps. Show the frame selection. |
| `--save` | Save the successful result as a separate Blender file · text | Use garment and save the result to garment_review.blend with --save. |
