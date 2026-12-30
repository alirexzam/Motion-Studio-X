[← Previous](13-audio-and-video-production.md) · [Contents](README.md) · [Next →](15-skills-plugins-and-command-dictionary.md)

# 14 · Game optimization and exporting

Compare the shaded model with its edges. Remove geometry that does not change the outline, then reimport a copy to catch missing data.

![Shaded and wireframe views of a headset. Look for edges that contribute to the outline.](../images/optimization.jpg)

*Shaded and wireframe views of a headset. Look for edges that contribute to the outline.*

**Try with** `$blender-export-pipelines`. These requests describe outcomes. Some combine multiple skills, manual steps or external tools.

![UV packing. Orange and teal represent different islands. Leave space between islands and around the edge for filtering.](plates/35.svg)

*UV packing. Orange and teal represent different islands. Leave space between islands and around the edge for filtering.*

## Keywords and example prompts

| Keyword | What it means | Example prompt |
|---|---|---|
| Triangle budget | A limit on the evaluated mesh after modifiers and triangulation. | Report the radio’s final triangle count against a 12,000-triangle target. |
| Retopology / QuadriFlow | Rebuild the mesh to improve flow or meet a budget. | Use QuadriFlow on a duplicate sculpt and inspect the mouth loops. |
| Decimation / mesh simplification | Reduce topology while preserving overall form. | Reduce the casing by half and compare its silhouette. |
| LOD / levels of detail | Switch between versions according to viewing distance. | Generate three LODs and compare the dial silhouette at each distance. |
| Collision mesh | Simpler geometry handles physical contact. | Make a low-cost collider and verify that the handle opening stays usable. |
| Draw calls / batching | Rendering separate meshes or material sections can require multiple submissions. | Identify repeated props that could share a material and use instancing. |
| UV mapping / unwrap | Assign surface coordinates for flat textures. | Unwrap the case and inspect distortion with a checker grid. |
| UV seam / island | Cuts split the flattened surface into separate pieces. | Place the main seam underneath the handle. |
| UV packing / margin | Arrange islands with gaps to prevent texture bleeding. | Pack the islands into one tile with 12 pixels of padding at 2K. |
| Texel density | Texture pixels per unit of surface length. | Match the radio and its strap at 512 pixels per meter. |
| Texture atlas | Combine multiple regions into a shared texture. | Pack small accessory textures onto one atlas. |
| Texture baking | Transfer surface information into images. | Bake high-to-low normal, AO and curvature maps on a duplicate. |
| Mesh compression / gltfpack | Encode or simplify geometry for smaller files. | Optimize a copy of the GLB and compare bytes and triangle counts. |
| NavMesh / pathfinding | A navigation surface describes reachable areas for an agent. | Check whether the cabin doorway admits a character with the specified radius. |
| Skeletal mesh / static mesh | A skeletal mesh deforms with bones. A static mesh can move as one object. | Export the character as skeletal and the radio as static. |
| FBX / GLB / glTF | FBX can carry rigs and clips. GLB packages glTF data into a binary file. | Deliver the rig as FBX and a self-contained GLB preview. |
| USD / USDZ | Scene description formats for exchanging composed assets. | Export a USD scene and verify scale in the target viewer. |
| Reimport / round trip | Load the delivered file independently and compare it with the source. | Verify exported dimensions, skin weights and sampled animation poses. |
| Cycles / ray tracing / path tracing | Cycles samples light paths to estimate illumination and reflections. | Render a small Cycles crop to evaluate indirect lighting. |
| EEVEE / Workbench | EEVEE previews real-time shading. Workbench prioritizes fast geometry inspection. | Compare an EEVEE material preview with a solid Workbench view. |
| Samples / denoising | More samples reduce noise. Denoising estimates a cleaner image. | Compare 32 and 128 samples with the same denoiser. |
| Render passes / EXR | Separate image layers support compositing. Multilayer EXR can carry several passes. | Save beauty and depth passes in a multilayer EXR. |

## Related tool references

| Keyword | What it means | Example prompt |
|---|---|---|
| [`auto_retopo`](tools/auto_retopo.md) | Rebuild a lower-density copy of a sculpt. | Reduce Cliff to 6,000 triangles and compare the silhouette. |
| [`batch_process`](tools/batch_process.md) | Run one operation across many files. | Inventory my prop folder first, then convert copies to GLB. |
| [`check_export`](tools/check_export.md) | Reimport a delivered file and verify its contents. | Check hero.fbx for skin, animation and matching dimensions. |
| [`export_asset`](tools/export_asset.md) | Write selected assets with target-specific conversion. | Export Hero with unreal_skeletal and verify the resulting clip. |
| [`make_lods`](tools/make_lods.md) | Generate successively lighter mesh variants. | Build two reduced copies of Radio and retain the original. |
| [`mesh_stats`](tools/mesh_stats.md) | Measure evaluated geometry and compare platform budgets. | Report evaluated triangles for the mobile version of Radio. |
| [`qa_check`](tools/qa_check.md) | Inspect geometry for defects against a use profile. | Check the prop for game use and flag UV issues. |
| [`texel_density`](tools/texel_density.md) | Measure texture pixels per meter. | Compare the UV density of the handle and casing at 2K. |
| [`uv_pack`](tools/uv_pack.md) | Unwrap and arrange texture islands. | Unwrap the case along marked seams and pack with padding. |

---

[← Previous](13-audio-and-video-production.md) · [Contents](README.md) · [Next →](15-skills-plugins-and-command-dictionary.md)
