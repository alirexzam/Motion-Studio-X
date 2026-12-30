[Dictionary](../15-skills-plugins-and-command-dictionary.md) · [Chapter 14](../14-game-optimization-and-exporting.md)

# `export_asset`

Write selected assets with target-specific conversion. Use `$blender-export-pipelines` in Codex.

> Export Hero with unreal_skeletal and verify the resulting clip.

![Shaded and wireframe views of a headset. Look for edges that contribute to the outline.](../../images/optimization.jpg)

## Inspect the accepted options

From your Codex home directory with Python and Blender available, run this help command. It does not process a project.

~~~powershell
python skills/blender-core/scripts/run_in_blender.py --tool export_asset -- --help
~~~

## Options and example requests

The prompts below are follow-ups to the example above. A list separated by dots gives accepted choices. Do not enter the dots.

| Keyword | What it means | Example prompt |
|---|---|---|
| `--objects` | exact object names (omit for the tool's default scope) · one or more, text | Use `--objects RadioCase` for the export_asset example. Check the result against the original. |
| `--preset` | Select the starting configuration. `roblox` · `roblox_gltf` · `unity` · `unity_skeletal` · `unreal` · `unreal_skeletal` · `godot` · `web` · `gltf` · `usd` | Use export_asset with --preset roblox on a test copy and show the result. |
| `--collection` | Choose the object collection · text | Use `--collection Props` for the export_asset example. Check the result against the original. |
| `--out` | Choose a new output path · default ``, text | Send the export_asset output to a new review path with --out and keep the original. |
| `--batch` | Export multiple items separately · sets batch to True | Try `--batch` with export_asset on a copy. Report what changes when the switch is omitted. |
| `--no-anim` | Omit animation from the exported asset · sets no_anim to True | Try `--no-anim` with export_asset on a copy. Report what changes when the switch is omitted. |
| `--draco` | Request Draco geometry compression for supported glTF output · sets draco to True | Try `--draco` with export_asset on a copy. Report what changes when the switch is omitted. |
| `--set` | extra exporter kwargs key=value · zero or more, text | For export_asset, show how --set affects this example and suggest a suitable value. |

## Value guide

| Keyword | What it means | Example prompt |
|---|---|---|
| `--preset roblox` | Prepare the Roblox FBX workflow. | For export_asset, use `--preset roblox` on a copy. Prepare the Roblox FBX workflow and compare with the baseline. |
| `--preset roblox_gltf` | Prepare Roblox glTF delivery. | For export_asset, use `--preset roblox_gltf` on a copy. Prepare Roblox glTF delivery and compare with the baseline. |
| `--preset unity` | Target Unity geometry. | For export_asset, use `--preset unity` on a copy. Target Unity geometry and compare with the baseline. |
| `--preset unity_skeletal` | Target Unity rigged characters. | For export_asset, use `--preset unity_skeletal` on a copy. Target Unity rigged characters and compare with the baseline. |
| `--preset unreal` | Target Unreal static assets. | For export_asset, use `--preset unreal` on a copy. Target Unreal static assets and compare with the baseline. |
| `--preset unreal_skeletal` | Target Unreal skeletal animation. | For export_asset, use `--preset unreal_skeletal` on a copy. Target Unreal skeletal animation and compare with the baseline. |
| `--preset godot` | Prepare a Godot asset. | For export_asset, use `--preset godot` on a copy. Prepare a Godot asset and compare with the baseline. |
| `--preset web` | Prepare web delivery. | For export_asset, use `--preset web` on a copy. Prepare web delivery and compare with the baseline. |
| `--preset gltf` | Use general glTF interchange. | For export_asset, use `--preset gltf` on a copy. Use general glTF interchange and compare with the baseline. |
| `--preset usd` | Use USD scene interchange. | For export_asset, use `--preset usd` on a copy. Use USD scene interchange and compare with the baseline. |
