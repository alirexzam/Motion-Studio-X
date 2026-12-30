[Dictionary](../15-skills-plugins-and-command-dictionary.md) · [Chapter 11](../11-environments-and-procedural-generation.md)

# `splat`

Inspect or filter Gaussian scan data. Use `$blender-gaussian-splats` in Codex.

> Read scan.ply headers and estimate the point count before import.

![Terrain form, material regions and scattered trees. Notice where the rock remains exposed.](../plates/11.jpg)

## Inspect the accepted options

From your Codex home directory with Python and Blender available, run this help command. It does not process a project.

~~~powershell
python skills/blender-core/scripts/run_in_blender.py --tool splat -- --help
~~~

## Options and example requests

The prompts below are follow-ups to the example above. A list separated by dots gives accepted choices. Do not enter the dots.

| Keyword | What it means | Example prompt |
|---|---|---|
| `--file` | Gaussian PLY or SPZ to import · text | Use `--file scan.ply` for the splat example. Check the result against the original. |
| `--object` | existing native point cloud · text | Use `--object Scan` for the splat example. Check the result against the original. |
| `--header-only` | inspect file metadata without importing · sets header_only to True | Try `--header-only` with splat on a copy. Report what changes when the switch is omitted. |
| `--max-points` | reject inputs above this point count · integer | Use `--max-points 1000000` for the splat example. Check the result against the original. |
| `--min-opacity` | Filter out nearly transparent splats · default `0.0`, number | Use `--min-opacity 0.1` for the splat example. Check the result against the original. |
| `--max-scale` | largest allowed local axis scale · number | Use `--max-scale 0.5` for the splat example. Check the result against the original. |
| `--bounds` | local min XYZ then max XYZ · 6 values, number | Use `--bounds -1 -1 0 1 1 2` for the splat example. Check the result against the original. |
| `--copy` | make a hidden filtered copy with this name · text | Use `--copy ScanCrop` for the splat example. Check the result against the original. |
| `--save` | save the resulting .blend · text | Use splat and save the result to splat_review.blend with --save. |
