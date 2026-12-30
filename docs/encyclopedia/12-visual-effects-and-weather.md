[← Previous](11-environments-and-procedural-generation.md) · [Contents](README.md) · [Next →](13-audio-and-video-production.md)

# 12 · Visual effects and weather

Read the same scene at three distances. Large shapes carry the silhouette, particles show movement and surface layers explain where moisture or dust settles.

![Rain and reflections, falling snow and accumulation, then rising embers.](plates/12.jpg)

*Rain and reflections, falling snow and accumulation, then rising embers.*

**Try with** `$blender-weather-fx`. These requests describe outcomes. Some combine multiple skills, manual steps or external tools.

## Keywords and example prompts

| Keyword | What it means | Example prompt |
|---|---|---|
| Particle system / emitter | A source produces many small moving elements. | Emit short-lived sparks along the edge of a moving wheel. |
| Burst / trail | A burst releases many particles at once. A trail follows a moving source. | Make a spark burst followed by a fading ribbon trail. |
| Rain / splashes | Falling streaks and impacts suggest water striking a surface. | Use moderate rain with a visible ground plane and small splashes. |
| Snow / accumulation | Airborne flakes and settled snow communicate different stages of weather. | Add slow flakes and build a snow cap on the wall. |
| Dust / ash / embers | Dust hangs in air, ash drifts and glowing embers illuminate their paths. | Compare drifting gray ash and rising orange embers in the same courtyard. |
| Lightning | A visible bolt and synchronized scene illumination sell a flash. | Add two flashes and check the sky brightness against the bolt. |
| Wetness / porosity | Water films change reflection and porous surfaces can darken. | Darken porous stone while leaving metal highly reflective. |
| Puddles / ripples | Standing water reflects surroundings and surface waves distort them. | Limit rippling puddles to the low stones near the drain. |
| Streaks / runoff | Vertical marks show how water moves over a surface. | Add thin rain streaks below the window ledge. |
| Wind / loop length | Particle travel and cycle duration determine repeatability. | Make a 96-frame snow loop drifting left and check the seam. |
| Compositing | Combine rendered layers, masks and footage into a finished shot. | Place the cabin over a background plate and match exposure. |
| Color grading | Adjust tones and color relationships for continuity. | Match the shadows of two shots while preserving warm skin tones. |

## Related tool references

| Keyword | What it means | Example prompt |
|---|---|---|
| [`composite`](tools/composite.md) | Add or inspect an image processing graph. | Blend the cabin over my plate with a restrained highlight glow. |
| [`lightning`](tools/lightning.md) | Animate a bolt and surrounding illumination. | Place two distant flashes behind the cabin during the shot. |
| [`precipitation`](tools/precipitation.md) | Create a looping airborne particle effect. | Create a four-second moderate rain cycle at 24 fps. |
| [`surface_weather`](tools/surface_weather.md) | Layer wet or snowy surface effects. | Wet the cobblestones and mask puddles away from raised edges. |

---

[← Previous](11-environments-and-procedural-generation.md) · [Contents](README.md) · [Next →](13-audio-and-video-production.md)
