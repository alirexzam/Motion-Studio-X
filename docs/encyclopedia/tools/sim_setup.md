[Dictionary](../15-skills-plugins-and-command-dictionary.md) · [Chapter 10](../10-physics-and-simulation.md)

# `sim_setup`

Prepare rigid or cloth simulation and caching. Use `$blender-simulation` in Codex.

> Pin Banner along its top edge and preview a silk simulation.

![Rebound study. Dots sample motion at equal time intervals. Orange begins at first impact.](../plates/10.svg)

## Inspect the accepted options

From your Codex home directory with Python and Blender available, run this help command. It does not process a project.

~~~powershell
python skills/blender-core/scripts/run_in_blender.py --tool sim_setup -- --help
~~~

## Options and example requests

The prompts below are follow-ups to the example above. A list separated by dots gives accepted choices. Do not enter the dots.

| Keyword | What it means | Example prompt |
|---|---|---|
| `--rigid` | Configure rigid body physics · sets rigid to True | Try `--rigid` with sim_setup on a copy. Report what changes when the switch is omitted. |
| `--active` | Select moving rigid bodies · one or more, text | Use `--active Ball` for the sim_setup example. Check the result against the original. |
| `--passive` | Select stationary collision objects · one or more, text | Use `--passive Floor` for the sim_setup example. Check the result against the original. |
| `--shape` | Select the collision approximation. `CONVEX_HULL` · `MESH` · `BOX` · `SPHERE` · `CAPSULE` · `CYLINDER` · `CONE` · `COMPOUND` | Use sim_setup with --shape CONVEX_HULL on a test copy and show the result. |
| `--density` | kg/m3 (wood 500, concrete 2400, steel 7850) · default `500.0`, number | Use `--density 500.0` for the sim_setup example. Check the result against the original. |
| `--friction` | Adjust resistance to sliding · default `0.5`, number | Use `--friction 0.5` for the sim_setup example. Check the result against the original. |
| `--bounce` | Adjust rebound after contact · default `0.1`, number | Use `--bounce 0.1` for the sim_setup example. Check the result against the original. |
| `--cloth` | Choose the fabric object · text | Use `--cloth Banner` for the sim_setup example. Check the result against the original. |
| `--preset` | Choose the cloth material behavior. `cotton` · `denim` · `leather` · `rubber` · `silk` | Use sim_setup with --preset cotton on a test copy and show the result. |
| `--pin` | vertex group (pinned = weight 1) · text | Use `--pin TopEdge` for the sim_setup example. Check the result against the original. |
| `--colliders` | Specify objects the cloth must avoid · zero or more, text | Use `--colliders Pole` for the sim_setup example. Check the result against the original. |
| `--gn-cloth` | Use the node-based cloth workflow · text | Use `--gn-cloth Banner` for the sim_setup example. Check the result against the original. |
| `--set` | GN cloth inputs Name=value · zero or more, text | For sim_setup, show how --set affects this example and suggest a suitable value. |
| `--frames` | Select the frame range or samples · 2 values, integer | Use --frames in sim_setup for a one-second test at 24 fps. Show the frame selection. |
| `--bake` | Cache the simulation results · sets bake to True | Try `--bake` with sim_setup on a copy. Report what changes when the switch is omitted. |
| `--to-keys` | rigid bodies -> keyframes (for export) · sets to_keys to True | Try `--to-keys` with sim_setup on a copy. Report what changes when the switch is omitted. |
| `--save` | Save the successful result as a separate Blender file · text | Use sim_setup and save the result to sim_setup_review.blend with --save. |

## Value guide

| Keyword | What it means | Example prompt |
|---|---|---|
| `--shape CONVEX_HULL` | Wrap a convex shell around the object. | For sim_setup, use `--shape CONVEX_HULL` on a copy. Wrap a convex shell around the object and compare with the baseline. |
| `--shape MESH` | Use the mesh shape for collision. | For sim_setup, use `--shape MESH` on a copy. Use the mesh shape for collision and compare with the baseline. |
| `--shape BOX` | Approximate a crate. | For sim_setup, use `--shape BOX` on a copy. Approximate a crate and compare with the baseline. |
| `--shape SPHERE` | Approximate a ball. | For sim_setup, use `--shape SPHERE` on a copy. Approximate a ball and compare with the baseline. |
| `--shape CAPSULE` | Approximate a rounded limb. | For sim_setup, use `--shape CAPSULE` on a copy. Approximate a rounded limb and compare with the baseline. |
| `--shape CYLINDER` | Approximate a barrel. | For sim_setup, use `--shape CYLINDER` on a copy. Approximate a barrel and compare with the baseline. |
| `--shape CONE` | Approximate a tapered cone. | For sim_setup, use `--shape CONE` on a copy. Approximate a tapered cone and compare with the baseline. |
| `--shape COMPOUND` | Combine child shapes. | For sim_setup, use `--shape COMPOUND` on a copy. Combine child shapes and compare with the baseline. |
| `--preset cotton` | Try a general woven cloth. | For sim_setup, use `--preset cotton` on a copy. Try a general woven cloth and compare with the baseline. |
| `--preset denim` | Compare a heavier weave. | For sim_setup, use `--preset denim` on a copy. Compare a heavier weave and compare with the baseline. |
| `--preset leather` | Test a more resistant sheet. | For sim_setup, use `--preset leather` on a copy. Test a more resistant sheet and compare with the baseline. |
| `--preset rubber` | Explore an elastic sheet. | For sim_setup, use `--preset rubber` on a copy. Explore an elastic sheet and compare with the baseline. |
| `--preset silk` | Test thin flowing fabric. | For sim_setup, use `--preset silk` on a copy. Test thin flowing fabric and compare with the baseline. |
