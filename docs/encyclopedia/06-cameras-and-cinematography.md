[← Previous](05-lighting-and-atmosphere.md) · [Contents](README.md) · [Next →](07-character-creation.md)

# 06 · Cameras and cinematography

Look at how much space surrounds the subject. Changing camera position changes perspective. Changing focal length from a fixed point changes framing.

![Wide establishing shot, medium view and headlight detail. Watch how the surroundings disappear.](plates/6.jpg)

*Wide establishing shot, medium view and headlight detail. Watch how the surroundings disappear.*

**Try with** `$blender-camera-framing`. These requests describe outcomes. Some combine multiple skills, manual steps or external tools.

![Equal boxes shrink with distance in perspective and keep their size in orthographic projection. Camera roll tilts the horizon.](plates/32.svg)

*Equal boxes shrink with distance in perspective and keep their size in orthographic projection. Camera roll tilts the horizon.*

## Keywords and example prompts

| Keyword | What it means | Example prompt |
|---|---|---|
| Establishing shot / wide shot | Show the subject in its surroundings to establish location. | Open with a small orange van against the entire valley. |
| Medium shot | Frame enough of the subject to read the action. | Show the van door and the traveler stepping out. |
| Close-up / macro | A close-up emphasizes a detail. Macro captures very small features at high magnification. | Fill the frame with the lamp lens and focus on its ridges. |
| Dolly / push-in | Move toward or away from the subject. | Dolly toward the headlight for three seconds without zooming. |
| Truck | Translate sideways to reveal depth through parallax. | Truck left past a foreground pine while keeping the van centered. |
| Pan | Rotate horizontally from a fixed camera point. | Pan right to follow the van across the bridge. |
| Tilt | Rotate vertically from a fixed camera point. | Tilt from the tire tracks up to the mountain. |
| Crane | Move the camera vertically through space. | Rise above the van to reveal the lake behind it. |
| Orbit / turntable | Move around an object or rotate the object for inspection. | Make a five-second 360-degree turntable at 24 fps. |
| Tracking shot | Follow a moving subject while maintaining framing. | Follow the van from its rear quarter at constant distance. |
| Bird’s-eye / overhead | Look down to emphasize a layout or path. | Show the road winding below from directly overhead. |
| Low angle / high angle | View from below to emphasize height or above to reveal layout. | Compare wheel-height and rooftop views of the van. |
| Dutch angle | Roll the horizon deliberately. | Roll the camera eight degrees during the sudden stop. |
| Perspective / orthographic | Perspective shrinks distant objects. Orthographic projection keeps parallel lines parallel. | Compare PERSP and ORTHO on a row of equal-size vans. |
| Focal length / wide angle / telephoto | At fixed sensor size, short lenses show more of the scene and long lenses show less. | Compare 24 mm and 85 mm with the same camera position. |
| Depth of field / DOF | The distance range that appears acceptably sharp. | Hold focus on the dial and soften the cabin behind it. |
| Bokeh | The shape and quality of out-of-focus highlights. | Turn the distant lamps into smooth round bokeh. |
| Rack focus | Move focus between distances within a shot. | Shift focus from the wet window to the cabin. |
| Motion blur | During exposure, moving objects leave a visible streak. | Blur the moving wheel slightly and keep the parked van sharp. |

## Related tool references

| Keyword | What it means | Example prompt |
|---|---|---|
| [`camera_frame`](tools/camera_frame.md) | Fit a camera or check shot coverage. | Keep the runner inside a five percent safe area throughout the jump. |
| [`render_batch`](tools/render_batch.md) | Render named cameras or specified frames. | Render frames 1 and 24 from HeroCam as PNG previews. |

---

[← Previous](05-lighting-and-atmosphere.md) · [Contents](README.md) · [Next →](07-character-creation.md)
