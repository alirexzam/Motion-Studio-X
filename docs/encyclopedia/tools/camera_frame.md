[Dictionary](../15-skills-plugins-and-command-dictionary.md) · [Chapter 06](../06-cameras-and-cinematography.md)

# `camera_frame`

Fit a camera or check shot coverage. Use `$blender-camera-framing` in Codex.

> Keep the runner inside a five percent safe area throughout the jump.

![Wide establishing shot, medium view and headlight detail. Watch how the surroundings disappear.](../plates/6.jpg)

## Inspect the accepted options

From your Codex home directory with Python and Blender available, run this help command. It does not process a project.

~~~powershell
python skills/blender-core/scripts/run_in_blender.py --tool camera_frame -- --help
~~~

## Options and example requests

The prompts below are follow-ups to the example above. A list separated by dots gives accepted choices. Do not enter the dots.

| Keyword | What it means | Example prompt |
|---|---|---|
| `--objects` | geometry to keep in shot · one or more, text | Use `--objects RadioCase` for the camera_frame example. Check the result against the original. |
| `--collection` | include geometry in this collection and its children · text | Use `--collection Props` for the camera_frame example. Check the result against the original. |
| `--vertices` | project evaluated mesh vertices instead of box corners · sets vertices to True | Try `--vertices` with camera_frame on a copy. Report what changes when the switch is omitted. |
| `--min-fill` | minimum fraction of safe width or height used across the shot · number | Use `--min-fill 0.65` for the camera_frame example. Check the result against the original. |
| `--camera` | check this existing camera (default: scene camera) · text | Use `--camera HeroCam` for the camera_frame example. Check the result against the original. |
| `--create` | fit a new static camera with a unique name · text | Use `--create ReviewCam` for the camera_frame example. Check the result against the original. |
| `--activate` | set the newly fitted camera as the render camera · sets activate to True | Try `--activate` with camera_frame on a copy. Report what changes when the switch is omitted. |
| `--projection` | Select converging or parallel projection. `PERSP` · `ORTHO` | Use camera_frame with --projection PERSP on a test copy and show the result. |
| `--lens` | perspective focal length in mm for --create · default `50.0`, number | Use `--lens 50.0` for the camera_frame example. Check the result against the original. |
| `--azimuth` | degrees from -Y toward +X · default `30.0`, number | Use `--azimuth 30.0` for the camera_frame example. Check the result against the original. |
| `--elevation` | degrees above the horizontal plane · default `15.0`, number | Use `--elevation 15` for the camera_frame example. Check the result against the original. |
| `--safe` | left bottom right top in [0,1] · default `[0.05, 0.05, 0.95, 0.95]`, 4 values, number | Use `--safe 0.05 0.05 0.95 0.95` for the camera_frame example. Check the result against the original. |
| `--frames` | e.g. 1,12,24 or 1-120:4 (include endpoints) · text | Use --frames in camera_frame for a one-second test at 24 fps. Show the frame selection. |
| `--save` | save the resulting .blend · text | Use camera_frame and save the result to camera_frame_review.blend with --save. |

## Value guide

| Keyword | What it means | Example prompt |
|---|---|---|
| `--projection PERSP` | Preserve perspective depth cues. | For camera_frame, use `--projection PERSP` on a copy. Preserve perspective depth cues and compare with the baseline. |
| `--projection ORTHO` | Keep parallel edges parallel. | For camera_frame, use `--projection ORTHO` on a copy. Keep parallel edges parallel and compare with the baseline. |
