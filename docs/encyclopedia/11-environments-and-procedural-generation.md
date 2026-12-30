[← Previous](10-physics-and-simulation.md) · [Contents](README.md) · [Next →](12-visual-effects-and-weather.md)

# 11 · Environments and procedural generation

Start with terrain shape, then define surface regions, then place objects. A density mask lets you adjust the forest without rebuilding the mountain.

![Terrain form, material regions and scattered trees. Notice where the rock remains exposed.](plates/11.jpg)

*Terrain form, material regions and scattered trees. Notice where the rock remains exposed.*

**Try with** `$blender-environment-kits`. These requests describe outcomes. Some combine multiple skills, manual steps or external tools.

## Keywords and example prompts

| Keyword | What it means | Example prompt |
|---|---|---|
| Terrain / heightfield | A surface whose elevation varies across a horizontal grid. | Make a one-kilometer mountain tile with a flat area near the river. |
| Fractal noise / fBm | Combine noise at multiple scales to form natural variation. | Add broad hills with small rocky details using fbm terrain. |
| Ridged terrain | Sharpen noise into crests and valleys. | Use ridged terrain for a jagged skyline and soften the valley floor. |
| Octaves / seed | Octaves add layers of detail. A seed selects a repeatable pattern. | Keep seed 42 and compare three and six octaves. |
| Erosion / terracing | Soften and carve terrain or introduce stepped shelves. | Compare a weathered slope with a terraced hillside. |
| Splat map / biome mask | Texture channels mark where surfaces or vegetation should occur. | Export a slope mask that separates grass from steep rock. |
| Geometry Nodes | A visual graph transforms geometry using connected operations. | Build a node group that places posts along a path with adjustable spacing. |
| Instancing / realize instances | Reuse one mesh many times. Realization converts instances into geometry. | Instance 500 pines and realize only the copies needed for export. |
| Scattering | Distribute objects by density, slope, elevation or masks. | Scatter trees below the snow line with minimum trunk spacing. |
| Modular kit / snapping | Parts share grid dimensions and pivots so they connect cleanly. | Test whether two-meter wall sections meet at a corner without gaps. |
| Gaussian splatting | Render a captured scene using oriented, translucent samples. | Inspect a scan’s point count and preview a small crop in Blender 5.3. |
| PLY / SPZ | PLY can carry vertices or splat attributes. SPZ compresses Gaussian splats. | Read the header before importing and distinguish a plain point cloud from a splat file. |
| Point cloud | A collection of sampled spatial positions, sometimes with color. | Show the scan as points and mark sparse areas before reconstruction. |
| Three.js / WebGL / WebGPU | Three.js provides browser 3D rendering through graphics backends. The kit installs the library. | Describe a local GLB preview with a rotating camera using Three.js. |
| GLSL / TSL / shaders | GLSL expresses shader programs. Three.js Shading Language builds shader graphs in code. | Explain how to move my GLSL rim effect into a TSL node graph. |
| Uniforms / vertex and fragment shaders | Uniforms supply shared values. Vertex code moves points and fragment code shades pixels. | Animate a wave with a time uniform and shade the peaks white. |

## Related tool references

| Keyword | What it means | Example prompt |
|---|---|---|
| [`gn_builder`](tools/gn_builder.md) | Construct a node graph from a structured specification. | Create a repeatable post array from my node specification. |
| [`kit_check`](tools/kit_check.md) | Check modular dimensions, pivots and grid alignment. | Verify that Wall_A and Corner_B meet on a two-meter grid. |
| [`scatter`](tools/scatter.md) | Place instances according to surface constraints. | Scatter Pines on Mountain, avoiding steep rock faces. |
| [`splat`](tools/splat.md) | Inspect or filter Gaussian scan data. | Read scan.ply headers and estimate the point count before import. |
| [`terrain`](tools/terrain.md) | Build terrain from procedural noise or an elevation image. | Generate a ridged mountain with a level clearing for a cabin. |

---

[← Previous](10-physics-and-simulation.md) · [Contents](README.md) · [Next →](12-visual-effects-and-weather.md)
