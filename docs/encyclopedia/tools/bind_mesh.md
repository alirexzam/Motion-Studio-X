[Dictionary](../15-skills-plugins-and-command-dictionary.md) · [Chapter 08](../08-rigging-and-animation.md)

# `bind_mesh`

Assign mesh weights to bones. Use `$blender-character-rigging` in Codex.

> Bind Jacket to HeroRig and limit each vertex to four influences.

![Armature and controls on a posed figure. Compare the elbow pivot with the shape of the arm.](../../images/rigging.jpg)

## Inspect the accepted options

From your Codex home directory with Python and Blender available, run this help command. It does not process a project.

~~~powershell
python skills/blender-core/scripts/run_in_blender.py --tool bind_mesh -- --help
~~~

## Options and example requests

The prompts below are follow-ups to the example above. A list separated by dots gives accepted choices. Do not enter the dots.

| Keyword | What it means | Example prompt |
|---|---|---|
| `--armature` | Identify the skeleton to inspect or bind · required, text | Use `--armature HeroRig` for the bind_mesh example. Check the result against the original. |
| `--meshes` | Select the mesh objects · one or more, text | Use `--meshes Body Jacket` for the bind_mesh example. Check the result against the original. |
| `--method` | Select the processing method. `auto` · `proxy` · `envelope` · `empty` | Use bind_mesh with --method auto on a test copy and show the result. |
| `--limit` | Cap bone influences per vertex · default `4`, integer | Use `--limit 4` for the bind_mesh example. Check the result against the original. |
| `--clean` | Set the threshold for removing tiny weights · default `0.01`, number | Use `--clean 0.01` for the bind_mesh example. Check the result against the original. |
| `--save` | Save the successful result as a separate Blender file · text | Use bind_mesh and save the result to bind_mesh_review.blend with --save. |

## Value guide

| Keyword | What it means | Example prompt |
|---|---|---|
| `--method auto` | Estimate weights automatically. | For bind_mesh, use `--method auto` on a copy. Estimate weights automatically and compare with the baseline. |
| `--method proxy` | Transfer weights through a simplified mesh. | For bind_mesh, use `--method proxy` on a copy. Transfer weights through a simplified mesh and compare with the baseline. |
| `--method envelope` | Use bone influence envelopes. | For bind_mesh, use `--method envelope` on a copy. Use bone influence envelopes and compare with the baseline. |
| `--method empty` | Prepare empty groups for manual weights. | For bind_mesh, use `--method empty` on a copy. Prepare empty groups for manual weights and compare with the baseline. |
