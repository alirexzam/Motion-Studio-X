[Contents](README.md) · [Next →](02-art-styles-and-aesthetics.md)

# 01 · Getting started and writing prompts

Start with an outcome. Make a change you can see, name what must stay fixed, and ask for a way to check the result.

![A brief in four decisions. Name the subject, choose a palette, set a limit and check delivery.](plates/1.svg)

*A brief in four decisions. Name the subject, choose a palette, set a limit and check delivery.*

## Build a request

**Subject → direction → constraint → output → check**

> Model an ivory and orange field radio in Blender. Use beveled edges and a charcoal grille. Keep it under 12,000 triangles, export a GLB copy, then reopen it and report dimensions and triangle count.

Use plain language first. If you already know the workflow, start with a skill such as `$blender-modeling`. Replace sample file and object names with names that exist in your scene.

**Try with** `$blender-core`. These requests describe outcomes. Some combine multiple skills, manual steps or external tools.

## Keywords and example prompts

| Keyword | What it means | Example prompt |
|---|---|---|
| Subject | The main object or action that must remain readable. | Create a portable field radio with one round grille and two knobs. |
| Reference | A supplied example that anchors shape, color or movement. | Use my front photo for proportions and my side photo for handle depth. |
| Art direction | A small set of decisions about appearance. | Keep the radio ivory with orange accents and a matte finish. |
| Constraint | A limit that defines success. | Keep the mesh below 12,000 triangles and preserve the handle opening. |
| Deliverable | The exact file, dimensions or behavior you need. | Return a 1920 × 1080 PNG and a separate GLB for inspection. |
| Iteration | Compare one changed variable against a baseline. | Keep the lens and pose fixed. Show the same radio with two lighting setups. |
| Skill | A named set of instructions that helps Codex choose a workflow. | Use $blender-asset-qa to inspect the radio before export. |
| Tool | An executable operation inside a workflow. | Use mesh_stats to report evaluated triangles for the radio. |
| Preset | A named starting configuration recognized by a tool. | Use the product preset in render_batch for a clean catalog shot. |
| Verification | A repeatable check of an output or installation. | Run -VerifyAll against my installed root and identify any skipped groups. |

## Related tool references

| Keyword | What it means | Example prompt |
|---|---|---|
| [`env_report`](tools/env_report.md) | Inspect the current Blender runtime and scene. | Report the Blender version, render engines and scene units. |
| [`scene_audit`](tools/scene_audit.md) | Inspect scene organization, transforms and asset paths. | Report unapplied scale and broken paths without fixing anything. |

---

[Contents](README.md) · [Next →](02-art-styles-and-aesthetics.md)
