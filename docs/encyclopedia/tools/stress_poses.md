[Dictionary](../15-skills-plugins-and-command-dictionary.md) · [Chapter 08](../08-rigging-and-animation.md)

# `stress_poses`

Test a character at demanding joint angles. Use `$blender-character-rigging` in Codex.

> Pose the elbows and shoulders and show the worst deformation.

![Armature and controls on a posed figure. Compare the elbow pivot with the shape of the arm.](../../images/rigging.jpg)

## Inspect the accepted options

From your Codex home directory with Python and Blender available, run this help command. It does not process a project.

~~~powershell
python skills/blender-core/scripts/run_in_blender.py --tool stress_poses -- --help
~~~

## Options and example requests

The prompts below are follow-ups to the example above. A list separated by dots gives accepted choices. Do not enter the dots.

| Keyword | What it means | Example prompt |
|---|---|---|
| `--armature` | Identify the skeleton to inspect or bind · required, text | Use `--armature HeroRig` for the stress_poses example. Check the result against the original. |
| `--clear` | Remove the stress test and restore the previous animation · sets clear to True | Try `--clear` with stress_poses on a copy. Report what changes when the switch is omitted. |
| `--save` | Save the successful result as a separate Blender file · text | Use stress_poses and save the result to stress_poses_review.blend with --save. |
