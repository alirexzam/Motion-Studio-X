[Dictionary](../15-skills-plugins-and-command-dictionary.md) · [Chapter 13](../13-audio-and-video-production.md)

# `vse_edit`

Assemble a timed video sequence. Use `$blender-video-editing` in Codex.

> Join my three clips with a 12-frame dissolve and fade the audio.

![At 24 fps and 120 BPM each beat spans 12 frames. Follow the cuts, caption timing and audio fade.](../plates/13.svg)

## Inspect the accepted options

From your Codex home directory with Python and Blender available, run this help command. It does not process a project.

~~~powershell
python skills/blender-core/scripts/run_in_blender.py --tool vse_edit -- --help
~~~

## Options and example requests

The prompts below are follow-ups to the example above. A list separated by dots gives accepted choices. Do not enter the dots.

| Keyword | What it means | Example prompt |
|---|---|---|
| `--clips` | Choose source media in playback order · required, one or more, text | Use `--clips wide.mp4 detail.mp4` for the vse_edit example. Check the result against the original. |
| `--fps` | Set frames per second · default `30`, integer | Use `--fps 30` for the vse_edit example. Check the result against the original. |
| `--resolution` | Set the output width and height · default `[1920, 1080]`, 2 values, integer | Use `--resolution 1920 1080` for the vse_edit example. Check the result against the original. |
| `--crossfade` | frames (0 = hard cuts) · default `12`, integer | Use `--crossfade 12` for the vse_edit example. Check the result against the original. |
| `--still-seconds` | Set each still image duration · default `3.0`, number | Use `--still-seconds 3.0` for the vse_edit example. Check the result against the original. |
| `--title` | Set the title text · text | Use `--title "First light"` for the vse_edit example. Check the result against the original. |
| `--title-seconds` | Choose how long the title appears · default `3.0`, number | Use `--title-seconds 3.0` for the vse_edit example. Check the result against the original. |
| `--audio` | Choose a soundtrack · text | Use `--audio music.wav` for the vse_edit example. Check the result against the original. |
| `--audio-fade` | fade-out seconds · default `1.0`, number | Use `--audio-fade 1.0` for the vse_edit example. Check the result against the original. |
| `--out` | .mp4/.mov/.mkv = H.264 video, else PNG frames path · text | Send the vse_edit output to a new review path with --out and keep the original. |
| `--render` | Render the assembled sequence · sets render to True | Try `--render` with vse_edit on a copy. Report what changes when the switch is omitted. |
| `--scene` | Choose the sequence scene · default `Edit`, text | Use `--scene Edit` for the vse_edit example. Check the result against the original. |
| `--save` | Save the successful result as a separate Blender file · text | Use vse_edit and save the result to vse_edit_review.blend with --save. |
