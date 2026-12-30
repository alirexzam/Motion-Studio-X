[← Previous](03-3d-modeling-techniques.md) · [Contents](README.md) · [Next →](05-lighting-and-atmosphere.md)

# 04 · Materials and textures

Compare highlights at a fixed camera angle. A broad highlight suggests roughness. A change in the silhouette requires geometry or displacement.

![From left — concrete, ceramic, copper, chrome, amber glass and wood. Compare the reflected softboxes.](plates/4.jpg)

*From left — concrete, ceramic, copper, chrome, amber glass and wood. Compare the reflected softboxes.*

**Try with** `$blender-pbr-materials`. These requests describe outcomes. Some combine multiple skills, manual steps or external tools.

## Keywords and example prompts

| Keyword | What it means | Example prompt |
|---|---|---|
| PBR | Physically based rendering describes how surfaces scatter light. | Build a metal-roughness material for the radio from measured textures. |
| Albedo / base color | The color input before scene lighting and shadows. | Remove baked shadows from the painted panel’s base color. |
| Metallic | Distinguishes exposed conductor from nonmetal coating. | Make exposed steel metallic while keeping the paint nonmetallic. |
| Roughness | Controls the spread of reflected highlights. | Compare roughness 0.15 and 0.65 under the same softbox. |
| Specular | The reflected highlight component of a material. | Reduce the strong plastic highlight without darkening its base color. |
| Normal map | Perturbs shading direction without changing the silhouette. | Use a tangent-space normal map for fine stamped letters. |
| Height map | Stores elevation as scalar values. | Use the grayscale image as a height source for raised lettering. |
| Displacement | Moves surface points to produce real relief. | Displace a subdivided stone edge so its silhouette changes. |
| Ambient occlusion / AO | Models how nearby geometry blocks ambient light. | Bake AO for the gaps between vent slats. |
| Subsurface scattering / SSS | Light travels beneath a surface before emerging. | Give a wax knob a soft glow near thin edges. |
| Emission | A material contributes its own visible light. | Make the tuning indicator glow amber while preserving its shape. |
| Transparency / alpha | Controls how much of the background is visible. | Cut leaf silhouettes from a texture using alpha clip. |
| Refraction | Light bends as it enters a different medium. | Show a subtly distorted dial through curved glass. |
| Anisotropy | Directional microstructure stretches highlights. | Align brushed aluminum highlights along the handle. |
| Clearcoat | A second glossy surface layer over a base material. | Add glossy varnish above rough colored paint. |
| Fresnel | Reflection varies with viewing angle. | Show stronger reflections along the outer edges of glass. |
| Edge wear / scratches | Wear exposes underlying material where contact is frequent. | Chip paint on raised corners and add short scratches near the latch. |
| Rust / grime / dust | Oxidation, oily accumulation and settled particles affect different regions. | Put rust on bare steel, grime in seams and dust on top surfaces. |
| Decal | A local image or thin overlay adds a label or mark. | Place a serial label on the rear panel without flicker. |
| Curvature | Measures local bending and helps locate ridges or cavities. | Use curvature to mask worn paint on exposed edges. |
| Procedural noise | A mathematical pattern adds repeatable variation. | Vary rubber roughness with fine noise and a fixed seed. |
| Texture blending | A mask mixes material layers. | Blend moss into rock where moisture collects. |
| Triplanar mapping | Project textures along three axes and blend them by surface orientation. | Apply stone grain to a cliff without visible UV seams. |
| Seamless texture | A pattern that tiles across its boundaries. | Create tileable fabric and inspect a 4 × 4 repeat. |
| Aluminum | Lightweight silvery metal with broad highlights when brushed. | Use aluminum on the handle and compare brushed and polished finishes. |
| Brass | Warm yellow copper alloy, useful for vintage controls. | Give the tuning dial a worn brass rim. |
| Ceramic | A nonmetal surface often finished with a reflective glaze. | Apply ivory ceramic to the insulator with a glossy glaze. |
| Chrome | A highly reflective finish that needs a visible environment. | Use chrome on the antenna and add two strip reflections. |
| Concrete | A rough mineral surface with pores and aggregate. | Make a concrete plinth with small air pockets. |
| Copper | A reddish metal with tinted reflections. | Render the coil as satin copper under neutral light. |
| Fabric | Fibers scatter light and can show grazing-angle sheen. | Give the speaker cloth a visible woven pattern. |
| Glass | A transmissive dielectric that reflects and refracts light. | Use clear glass with realistic thickness for the dial cover. |
| Gold | A yellow metal with strongly colored reflections. | Use polished gold only on the small contact pins. |
| Iron | A neutral metallic starting point for dark industrial surfaces. | Use iron on the hinge with rough oxidation around the pin. |
| Paint | An opaque surface coating that can cover a metal substrate. | Paint the shell orange and reveal metal at the corners. |
| Plastic | A dielectric with colored body and largely neutral reflections. | Create ivory molded plastic with faint texture on the knobs. |
| Rubber | Often a dark rough dielectric used for grips and seals. | Give the base feet soft rubber highlights. |
| Silver | Bright pale metal that reflects surrounding colors. | Compare silver contacts against gold under the same lighting. |
| Skin | An organic surface where subsurface scattering matters. | Compare the skin shader on an ear under front and back light. |
| Titanium | A gray metallic starting point for machined hardware. | Try bead-blasted titanium on the case fasteners. |
| Water | A reflective and refractive surface whose appearance depends on depth and waves. | Show the cabin reflected in rippling lake water. |
| Wood | An organic surface with grain direction and uneven pores. | Orient the oak grain along the length of the handle. |

## Related tool references

| Keyword | What it means | Example prompt |
|---|---|---|
| [`bake_maps`](tools/bake_maps.md) | Render texture maps from geometry or shaders. | Bake normal and AO maps from RadioHigh to RadioLow at 2048 pixels. |
| [`build_pbr_material`](tools/build_pbr_material.md) | Assemble a physically based shader. | Give Dial a brushed metal appearance starting with the aluminum preset. |
| [`decal`](tools/decal.md) | Conform a small graphic to a surface. | Place label.png on the radio shell and check for flicker. |
| [`smart_material`](tools/smart_material.md) | Layer controllable wear over existing materials. | Add light edge wear and seam grime to the painted case. |

---

[← Previous](03-3d-modeling-techniques.md) · [Contents](README.md) · [Next →](05-lighting-and-atmosphere.md)
