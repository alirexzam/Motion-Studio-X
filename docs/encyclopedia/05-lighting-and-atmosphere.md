[← Previous](04-materials-and-textures.md) · [Contents](README.md) · [Next →](06-cameras-and-cinematography.md)

# 05 · Lighting and atmosphere

Follow the shadow edge, then the brightness of the sky. A change in the size of the light affects shadow softness. A change in its direction moves the shadows.

![Above — overcast, low warm sunlight and blue hour. Below — moonlight, fog and lightning.](plates/5.jpg)

*Above — overcast, low warm sunlight and blue hour. Below — moonlight, fog and lightning.*

**Try with** `$blender-lighting-lookdev`. These requests describe outcomes. Some combine multiple skills, manual steps or external tools.

![Lighting plan from above. The teal camera faces the ivory subject. Orange shows each new light position.](plates/34.svg)

*Lighting plan from above. The teal camera faces the ivory subject. Orange shows each new light position.*

## Keywords and example prompts

| Keyword | What it means | Example prompt |
|---|---|---|
| HDRI | A panoramic high-dynamic-range image supplies light and reflections. | Rotate the studio HDRI until the dial catches a bright stripe. |
| Three-point lighting | Combine a dominant key, a gentler fill and a separating rim. | Light the radio with a three-point rig and a warm key. |
| Key light | The main source establishes the direction and shape of light. | Place a large key high at camera left. |
| Fill light | Raise shadow detail without overpowering the key. | Lower the fill until the grille has visible depth. |
| Rim light / backlight | A source behind the subject outlines its silhouette. | Separate the dark handle from the wall with a thin rim. |
| Soft shadows | A large apparent light source gives a broad shadow transition. | Enlarge the softbox until the shadow edge blurs. |
| Hard shadows | A small apparent source gives a crisp boundary. | Use a small sun angle for sharp noon shadows. |
| Overcast | Diffuse skylight reduces contrast and direct shadows. | Keep the mountain cool and the cabin door saturated under clouds. |
| Sunrise / morning | Early low light can graze surfaces and reveal relief. | Light the left side of the cabin at sunrise with mist on the lake. |
| Noon / afternoon | Higher sun shortens shadows. Afternoon light shifts them sideways. | Compare noon and afternoon with the camera locked. |
| Golden hour / sunset | Warm low sun stretches shadows and picks out edges. | Use scene_mood with --time golden for the lakeside cabin. |
| Blue hour | Cool ambient light dominates just before sunrise or after sunset. | Use --time blue_hour and warm window lights. |
| Night / moonless | Night can include moonlight. Moonless scenes rely on stars and practical lights. | Show a moonless lake with only the cabin lamp reflected. |
| Volumetric fog / haze | Particles scatter light and reduce distant contrast. | Fade the mountain into fog while keeping the tree sharp. |
| God rays | Visible shafts form when light crosses a scattering medium through gaps. | Send sunbeams through the pines into thin mist. |
| Exposure | Adjust overall brightness in stops. | Raise exposure half a stop and inspect the clouds for clipping. |
| Bloom | Bright pixels spread a soft halo into neighboring pixels. | Add subtle bloom to the cabin windows only. |

## Related tool references

| Keyword | What it means | Example prompt |
|---|---|---|
| [`scene_mood`](tools/scene_mood.md) | Set the sky, directional lighting, fog and grade. | Light the cabin at blue_hour and preserve its window lights. |
| [`turntable`](tools/turntable.md) | Set up rotating product presentation and lighting. | Create a 120-frame turntable with a studio backdrop. |

---

[← Previous](04-materials-and-textures.md) · [Contents](README.md) · [Next →](06-cameras-and-cinematography.md)
