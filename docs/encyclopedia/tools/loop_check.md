[Dictionary](../15-skills-plugins-and-command-dictionary.md) · [Chapter 08](../08-rigging-and-animation.md)

# `loop_check`

Compare motion at loop endpoints. Use `$blender-motion-retargeting` in Codex.

> Report the largest angular seam in Walk before editing.

![Armature and controls on a posed figure. Compare the elbow pivot with the shape of the arm.](../../images/rigging.jpg)

## Inspect the accepted options

From your Codex home directory with Python and Blender available, run this help command. It does not process a project.

~~~powershell
python skills/blender-core/scripts/run_in_blender.py --tool loop_check -- --help
~~~

## Options and example requests

The prompts below are follow-ups to the example above. A list separated by dots gives accepted choices. Do not enter the dots.

| Keyword | What it means | Example prompt |
|---|---|---|
| `--object` | Select the animated object · required, text | Use `--object HeroRig` for the loop_check example. Check the result against the original. |
| `--action` | Name the action to inspect · text | Use `--action Walk` for the loop_check example. Check the result against the original. |
| `--frames` | Select the frame range or samples · 2 values, integer | Use --frames in loop_check for a one-second test at 24 fps. Show the frame selection. |
| `--tol-deg` | Set the allowed angular mismatch in degrees · default `0.5`, number | Use `--tol-deg 0.5` for the loop_check example. Check the result against the original. |
| `--tol-m` | Set the allowed position error in meters · default `0.001`, number | Use `--tol-m 0.001` for the loop_check example. Check the result against the original. |
| `--root-motion` | bone whose X/Y travel is ignored · text | Use `--root-motion Root` for the loop_check example. Check the result against the original. |
| `--fix` | Request supported repairs on a copy · sets fix to True | Try `--fix` with loop_check on a copy. Report what changes when the switch is omitted. |
| `--save` | Save the successful result as a separate Blender file · text | Use loop_check and save the result to loop_check_review.blend with --save. |
