[Dictionary](../15-skills-plugins-and-command-dictionary.md) · [Chapter 08](../08-rigging-and-animation.md)

# `retarget`

Transfer animation between compatible skeletons. Use `$blender-motion-retargeting` in Codex.

> Show the map from CaptureRig to HeroRig before transferring the take.

![Armature and controls on a posed figure. Compare the elbow pivot with the shape of the arm.](../../images/rigging.jpg)

## Inspect the accepted options

From your Codex home directory with Python and Blender available, run this help command. It does not process a project.

~~~powershell
python skills/blender-core/scripts/run_in_blender.py --tool retarget -- --help
~~~

## Options and example requests

The prompts below are follow-ups to the example above. A list separated by dots gives accepted choices. Do not enter the dots.

| Keyword | What it means | Example prompt |
|---|---|---|
| `--source` | Name the source armature · required, text | Use `--source CaptureRig` for the retarget example. Check the result against the original. |
| `--target` | Name the destination object · required, text | Use `--target HeroRig` for the retarget example. Check the result against the original. |
| `--map` | auto or JSON file {target_bone: source_bone} · default `auto`, text | Use `--map bones.json` for the retarget example. Check the result against the original. |
| `--frames` | Select the frame range or samples · 2 values, integer | Use --frames in retarget for a one-second test at 24 fps. Show the frame selection. |
| `--in-place` | no hips translation · sets in_place to True | Try `--in-place` with retarget on a copy. Report what changes when the switch is omitted. |
| `--name` | Name the generated result · text | Use `--name Review` for the retarget example. Check the result against the original. |
| `--show-map` | Inspect matched bones before transferring keys · sets show_map to True | Try `--show-map` with retarget on a copy. Report what changes when the switch is omitted. |
| `--save` | Save the successful result as a separate Blender file · text | Use retarget and save the result to retarget_review.blend with --save. |
