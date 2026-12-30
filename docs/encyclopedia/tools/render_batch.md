[Dictionary](../15-skills-plugins-and-command-dictionary.md) · [Chapter 06](../06-cameras-and-cinematography.md)

# `render_batch`

Render named cameras or specified frames. Use `$blender-rendering` in Codex.

> Render frames 1 and 24 from HeroCam as PNG previews.

![Wide establishing shot, medium view and headlight detail. Watch how the surroundings disappear.](../plates/6.jpg)

## Inspect the accepted options

From your Codex home directory with Python and Blender available, run this help command. It does not process a project.

~~~powershell
python skills/blender-core/scripts/run_in_blender.py --tool render_batch -- --help
~~~

## Options and example requests

The prompts below are follow-ups to the example above. A list separated by dots gives accepted choices. Do not enter the dots.

| Keyword | What it means | Example prompt |
|---|---|---|
| `--engine` | Choose the rendering engine · text | Use `--engine CYCLES` for the render_batch example. Check the result against the original. |
| `--preset` | Select the starting configuration. `preview` · `final` · `product` | Use render_batch with --preset preview on a test copy and show the result. |
| `--res` | Set the working resolution · 2 values, integer | Use `--res 1920 1080` for the render_batch example. Check the result against the original. |
| `--percent` | Scale the render resolution by a percentage · integer | Use `--percent 50` for the render_batch example. Check the result against the original. |
| `--region` | crop a still to normalized left bottom right top · 4 values, number | Use `--region 0.2 0.2 0.8 0.8` for the render_batch example. Check the result against the original. |
| `--samples` | Set the sampling count · integer | Use `--samples 64` for the render_batch example. Check the result against the original. |
| `--out` | Choose a new output path · default `//render/####`, text | Send the render_batch output to a new review path with --out and keep the original. |
| `--format` | Choose the file encoding. `PNG` · `JPEG` · `EXR` · `EXR_MULTI` · `MP4` · `WEBM` | Use render_batch with --format PNG on a test copy and show the result. |
| `--frames` | Select the frame range or samples · text | Use --frames in render_batch for a one-second test at 24 fps. Show the frame selection. |
| `--cameras` | Select the cameras to render · one or more, text | Use `--cameras HeroCam DetailCam` for the render_batch example. Check the result against the original. |
| `--view` | Select the display transform · text | Use `--view AgX` for the render_batch example. Check the result against the original. |
| `--look` | Choose the color-management look · text | Use `--look "Medium High Contrast"` for the render_batch example. Check the result against the original. |
| `--transparent` | Keep the background transparent · sets transparent to True | Try `--transparent` with render_batch on a copy. Report what changes when the switch is omitted. |
| `--device` | Select the processing hardware. `GPU` · `CPU` | Use render_batch with --device GPU on a test copy and show the result. |

## Value guide

| Keyword | What it means | Example prompt |
|---|---|---|
| `--preset preview` | Make a fast review image. | For render_batch, use `--preset preview` on a copy. Make a fast review image and compare with the baseline. |
| `--preset final` | Prepare a high-quality deliverable. | For render_batch, use `--preset final` on a copy. Prepare a high-quality deliverable and compare with the baseline. |
| `--preset product` | Show material and silhouette detail in a product shot. | For render_batch, use `--preset product` on a copy. Show material and silhouette detail in a product shot and compare with the baseline. |
| `--format PNG` | Keep a lossless image with optional alpha. | For render_batch, use `--format PNG` on a copy. Keep a lossless image with optional alpha and compare with the baseline. |
| `--format JPEG` | Make a compact lossy still. | For render_batch, use `--format JPEG` on a copy. Make a compact lossy still and compare with the baseline. |
| `--format EXR` | Preserve a high dynamic range image. | For render_batch, use `--format EXR` on a copy. Preserve a high dynamic range image and compare with the baseline. |
| `--format EXR_MULTI` | Keep multiple render layers for compositing. | For render_batch, use `--format EXR_MULTI` on a copy. Keep multiple render layers for compositing and compare with the baseline. |
| `--format MP4` | Deliver a common video container. | For render_batch, use `--format MP4` on a copy. Deliver a common video container and compare with the baseline. |
| `--format WEBM` | Deliver a WebM video. | For render_batch, use `--format WEBM` on a copy. Deliver a WebM video and compare with the baseline. |
| `--device GPU` | Request a supported GPU for rendering. | For render_batch, use `--device GPU` on a copy. Request a supported GPU for rendering and compare with the baseline. |
| `--device CPU` | Use CPU rendering. | For render_batch, use `--device CPU` on a copy. Use CPU rendering and compare with the baseline. |
