[Dictionary](../15-skills-plugins-and-command-dictionary.md) · [Chapter 14](../14-game-optimization-and-exporting.md)

# `batch_process`

Run one operation across many files. Use `$blender-pipeline-automation` in Codex.

> Inventory my prop folder first, then convert copies to GLB.

![Shaded and wireframe views of a headset. Look for edges that contribute to the outline.](../../images/optimization.jpg)

## Inspect the accepted options

From your Codex home directory with Python and Blender available, run this help command. It does not process a project.

~~~powershell
python skills/blender-core/scripts/run_in_blender.py --tool batch_process -- --help
~~~

## Options and example requests

The prompts below are follow-ups to the example above. A list separated by dots gives accepted choices. Do not enter the dots.

| Keyword | What it means | Example prompt |
|---|---|---|
| `--in` | Select source files or a matching pattern · required, one or more, text | Use `--in props/*.glb` for the batch_process example. Check the result against the original. |
| `--op` | Choose the batch task. `report` · `convert` · `script` | Use batch_process with --op report on a test copy and show the result. |
| `--to` | Choose the conversion format. `glb` · `fbx` · `obj` · `stl` · `usd` · `usdz` · `blend` | Use batch_process with --to glb on a test copy and show the result. |
| `--out` | Choose a new output path · default ``, text | Send the batch_process output to a new review path with --out and keep the original. |
| `--script` | Select a reviewed batch script · text | Use `--script reviewed_batch.py` for the batch_process example. Check the result against the original. |
| `--kwargs` | JSON dict passed to the script's run() · text | Use `--kwargs {}` for the batch_process example. Check the result against the original. |
| `--save-to` | Set the separate destination for processed scenes · text | Use `--save-to reviewed/` for the batch_process example. Check the result against the original. |
| `--shard` | i/n · text | Use `--shard 1/2` for the batch_process example. Check the result against the original. |
| `--set` | exporter kwargs key=value · zero or more, text | For batch_process, show how --set affects this example and suggest a suitable value. |

## Value guide

| Keyword | What it means | Example prompt |
|---|---|---|
| `--op report` | Inspect the input files and report their contents. | For batch_process, use `--op report` on a copy. Inspect the input files and report their contents and compare with the baseline. |
| `--op convert` | Write copies in a new format. | For batch_process, use `--op convert` on a copy. Write copies in a new format and compare with the baseline. |
| `--op script` | Apply a reviewed script to each input. | For batch_process, use `--op script` on a copy. Apply a reviewed script to each input and compare with the baseline. |
| `--to glb` | Bundle glTF data in a binary file. | For batch_process, use `--to glb` on a copy. Bundle glTF data in a binary file and compare with the baseline. |
| `--to fbx` | Prepare an FBX interchange file. | For batch_process, use `--to fbx` on a copy. Prepare an FBX interchange file and compare with the baseline. |
| `--to obj` | Write a static Wavefront mesh. | For batch_process, use `--to obj` on a copy. Write a static Wavefront mesh and compare with the baseline. |
| `--to stl` | Write a triangulated surface for fabrication. | For batch_process, use `--to stl` on a copy. Write a triangulated surface for fabrication and compare with the baseline. |
| `--to usd` | Create a USD scene. | For batch_process, use `--to usd` on a copy. Create a USD scene and compare with the baseline. |
| `--to usdz` | Package the USD scene. | For batch_process, use `--to usdz` on a copy. Package the USD scene and compare with the baseline. |
| `--to blend` | Save a native Blender scene. | For batch_process, use `--to blend` on a copy. Save a native Blender scene and compare with the baseline. |
