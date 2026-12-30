[← Previous](06-cameras-and-cinematography.md) · [Contents](README.md) · [Next →](08-rigging-and-animation.md)

# 07 · Character creation

Start with body proportions and a neutral pose. Add hair, clothing and expressions in separate passes so deformation problems are easy to isolate.

![Base form, detailed sculpt and textured portrait. Compare the jaw, hairline and collar.](plates/7.jpg)

*Base form, detailed sculpt and textured portrait. Compare the jaw, hairline and collar.*

**Try with** `$blender-character-rigging`. These requests describe outcomes. Some combine multiple skills, manual steps or external tools.

## Keywords and example prompts

| Keyword | What it means | Example prompt |
|---|---|---|
| Base mesh / MPFB | A reusable starting body with adjustable proportions in Blender. | Use MPFB to create a neutral adult mannequin for a jacket fit test. |
| MetaHuman | An Unreal character workflow with its own tools and rig conventions. | Check my Unreal installation for the MetaHuman Character plugin. |
| Rest pose / A-pose / T-pose | The skeleton’s reference orientation. Arms angle down in an A-pose and extend horizontally in a T-pose. | Compare shoulder rotations between the two rest poses. |
| Proportions | Relative limb and torso lengths affect how transferred motion reads. | Compare elbow and wrist reach against my reference. |
| Garment shell | A fitted surface offset from the body with added thickness. | Build a jacket shell and check shoulder clearance. |
| Clipping / penetration | One surface passes through another unintentionally. | Check the sleeve against the elbow at maximum bend. |
| Hair curves / grooming | Strands shaped by guides, density masks and clumping. | Groom short swept hair using a scalp mask. |
| Hair cards | Textured strips approximate many individual strands. | Convert a groom to cards and inspect the silhouette from behind. |
| Shape keys / morph targets | Alternate positions of matching mesh vertices blend into expressions. | Create left and right blink shapes and check the eyelids meet. |
| Visemes / lip sync | Mouth shapes associated with speech sounds, timed to dialogue. | Time closed lips to the M sound in my recording. |
| ARKit | A named set of facial movement channels used in face capture. | Prepare ARKit-named keys and identify which still need sculpting. |

## Related tool references

| Keyword | What it means | Example prompt |
|---|---|---|
| [`garment`](tools/garment.md) | Derive a clothing shell from a body region. | Extract a vest from the torso group and test it during a reach. |
| [`groom`](tools/groom.md) | Generate hair curves or hair cards. | Groom short curled hair on Scalp and preview a card version. |
| [`shapekeys`](tools/shapekeys.md) | Create, split or inspect facial shape keys. | List the face keys and split Smile into left and right controls. |

---

[← Previous](06-cameras-and-cinematography.md) · [Contents](README.md) · [Next →](08-rigging-and-animation.md)
