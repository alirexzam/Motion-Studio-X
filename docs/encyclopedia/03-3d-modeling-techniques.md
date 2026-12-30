[← Previous](02-art-styles-and-aesthetics.md) · [Contents](README.md) · [Next →](04-materials-and-textures.md)

# 03 · 3D modeling techniques

Read the silhouette first, then inspect edge flow. A clean outline often matters more than small details hidden inside it.

![Blockout, modeled details and topology inspection. Follow the handle and grille.](plates/3.jpg)

*Blockout, modeled details and topology inspection. Follow the handle and grille.*

**Try with** `$blender-modeling`. These requests describe outcomes. Some combine multiple skills, manual steps or external tools.

![Topology study. The orange marks show a loop, triangle diagonals and the boundary of an n-gon.](plates/31.svg)

*Topology study. The orange marks show a loop, triangle diagonals and the boundary of an n-gon.*

## Keywords and example prompts

| Keyword | What it means | Example prompt |
|---|---|---|
| Hard surface | Build rigid manufactured forms with controlled intersections. | Model the casing as separate panels with even seams. |
| Organic modeling | Shape flowing forms with gradual transitions. | Shape a curved tree root that tapers naturally into soil. |
| Box modeling | Start with a primitive and refine its proportions. | Block out the radio from a cube before adding controls. |
| Extrude | Extend a face or edge while creating connected geometry. | Extrude a raised lip around the speaker grille. |
| Inset | Create a smaller face inside a boundary. | Inset the front panel to leave a uniform border. |
| Bevel | Replace a sharp corner with a rounded or chamfered edge. | Bevel the outer edges by 2 mm with three segments. |
| Bridge | Connect two compatible edge loops with faces. | Bridge the two open ends of the handle. |
| Loop cut | Insert an edge ring through a strip of connected faces. | Add support loops near the top seam. |
| Merge | Combine vertices into fewer points. | Merge coincident seam vertices without collapsing the gaps. |
| Mirror | Reflect geometry across an axis. | Model one half of the handle and mirror it across X. |
| Array | Repeat geometry at a controlled spacing. | Repeat the vent slat eight times with equal gaps. |
| Solidify | Give a surface shell thickness. | Give the rear cover a 1.5 mm wall. |
| Subdivision / SubD | Refine geometry to smooth the surface. | Add subdivision and preserve the hard panel rim with support loops. |
| Shrinkwrap | Project one surface onto another. | Conform the logo patch to the curved casing. |
| Boolean difference | Subtract one solid from another. | Cut a cylindrical socket out of the side wall. |
| Boolean union | Combine intersecting solids into one volume. | Fuse the handle mount to the backing plate. |
| Boolean intersect | Keep the shared volume of two solids. | Extract the overlapping region of the shell and cutter. |
| Topology / edge flow | The arrangement of connections that determines deformation and shading. | Redirect edge loops around the circular speaker recess. |
| Quads | Four-sided faces that often make loop editing easier. | Build quad rings around the elbow for bending. |
| Triangles | Three-sided faces used by real-time rendering. | Triangulate a copy and compare shading against the original. |
| N-gons | Faces with more than four sides can triangulate unexpectedly. | Find nonplanar n-gons and clean up their shading. |
| Poles | Vertices where the usual edge-loop pattern changes direction. | Move the pole away from the character’s mouth crease. |
| Sculpting / Dyntopo | Sculpting reshapes a surface. Dynamic topology adds detail locally as you brush. | Use Dyntopo for fine rock cracks on a duplicate. |
| Voxel remesh | Rebuild the surface on a volume grid. | Remesh the joined rock pieces into a continuous sculpt. |
| Multiresolution | Store sculpt detail at several subdivision levels. | Adjust proportions at level one and preserve high-level wrinkles. |
| Masks / face sets | Protect or isolate areas when sculpting. | Separate the sleeve into a face set and mask the cuff. |

## Related tool references

| Keyword | What it means | Example prompt |
|---|---|---|
| [`apply_stack`](tools/apply_stack.md) | Build a hard-surface modifier stack. | Add a reversible midpoly bevel stack to RadioCase and check the corners. |
| [`review_shots`](tools/review_shots.md) | Produce inspection images from standard views. | Render front and three-quarter wire views of the casing. |
| [`sculpt_ops`](tools/sculpt_ops.md) | Run procedural sculpt preparation outside interactive Sculpt Mode. | Prepare a voxel-remeshed copy of Rock and preserve its original. |

---

[← Previous](02-art-styles-and-aesthetics.md) · [Contents](README.md) · [Next →](04-materials-and-textures.md)
