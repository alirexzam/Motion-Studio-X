[← Previous](14-game-optimization-and-exporting.md) · [Contents](README.md)

# 15 · Skills, plugins and command dictionary

Find a workflow by its goal. A dollar sign names a skill in Codex. Double dashes identify a script option. Single-dash switches below belong to Setup.ps1.

![Follow a request from a plain-language goal to a named skill, a tool setting and a review.](plates/15.svg)

*Follow a request from a plain-language goal to a named skill, a tool setting and a review.*

## Read the notation

| Notation | Where it goes | Example |
|---|---|---|
| Plain language | A creative request | Give my prop warm evening lighting. |
| `$skill-name` | An explicit Codex request | Use $blender-weather-fx to prepare evening lighting. |
| `tool_name` | The Blender runner | Inspect scene_mood before changing the scene. |
| `--option value` | A tool-specific argument | Set --time golden for scene_mood. |
| `-Switch` | Setup.ps1 in PowerShell | Verify my skills using -SkillsOnly -VerifyOnly. |

Use the [installer instructions](../../README.md#installation) for paths and prerequisites. Runtime options below come from the pinned tool help. Each tool name opens its own illustrated reference.

## 38 core skills

| Keyword | What it means | Example prompt |
|---|---|---|
| `$blender-addon-development` | Build and inspect a Blender extension package. | Use $blender-addon-development to check my reviewed add-on template and report missing manifest fields. |
| `$blender-animation` | Edit keys, interpolation and drivers. | Use $blender-animation to animate the dial with a slow ease-out. |
| `$blender-asset-qa` | Inspect geometry for defects against a use profile • Produce inspection images from standard views. | Use $blender-asset-qa to check the prop for game use and flag UV issues. |
| `$blender-camera-framing` | Fit a camera or check shot coverage. | Use $blender-camera-framing to keep the runner inside a five percent safe area throughout the jump. |
| `$blender-character-rigging` | Assign mesh weights to bones • Inspect deformation weights and skeleton compatibility • Generate a control rig or extract a deform skeleton • Test a character at demanding joint angles. | Use $blender-character-rigging to bind Jacket to HeroRig and limit each vertex to four influences. |
| `$blender-clothing` | Derive a clothing shell from a body region. | Use $blender-clothing to extract a vest from the torso group and test it during a reach. |
| `$blender-compositing` | Add or inspect an image processing graph. | Use $blender-compositing to blend the cabin over my plate with a restrained highlight glow. |
| `$blender-core` | Inspect the current Blender runtime and scene. | Use $blender-core to report the Blender version, render engines and scene units. |
| `$blender-environment-kits` | Check modular dimensions, pivots and grid alignment • Place instances according to surface constraints • Build terrain from procedural noise or an elevation image. | Use $blender-environment-kits to verify that Wall_A and Corner_B meet on a two-meter grid. |
| `$blender-export-pipelines` | Reimport a delivered file and verify its contents • Write selected assets with target-specific conversion. | Use $blender-export-pipelines to check hero.fbx for skin, animation and matching dimensions. |
| `$blender-facial-shapekeys` | Create, split or inspect facial shape keys. | Use $blender-facial-shapekeys to list the face keys and split Smile into left and right controls. |
| `$blender-game-optimization` | Generate successively lighter mesh variants • Measure evaluated geometry and compare platform budgets. | Use $blender-game-optimization to build two reduced copies of Radio and retain the original. |
| `$blender-gaussian-splats` | Inspect or filter Gaussian scan data. | Use $blender-gaussian-splats to read scan.ply headers and estimate the point count before import. |
| `$blender-geometry-nodes` | Construct a node graph from a structured specification. | Use $blender-geometry-nodes to create a repeatable post array from my node specification. |
| `$blender-hair-grooming` | Generate hair curves or hair cards. | Use $blender-hair-grooming to groom short curled hair on Scalp and preview a card version. |
| `$blender-hardsurface-modeling` | Build a hard-surface modifier stack. | Use $blender-hardsurface-modeling to add a reversible midpoly bevel stack to RadioCase and check the corners. |
| `$blender-lighting-lookdev` | Set up rotating product presentation and lighting. | Use $blender-lighting-lookdev to create a 120-frame turntable with a studio backdrop. |
| `$blender-materials` | Build Blender surface shaders. | Use $blender-materials to make the dial glass and the bezel copper. |
| `$blender-modeling` | Model meshes and work with modifiers. | Use $blender-modeling to block out a field radio and bevel its edges. |
| `$blender-motion-retargeting` | Sample control rig motion onto an export rig • Compare motion at loop endpoints • Transfer animation between compatible skeletons. | Use $blender-motion-retargeting to bake Walk from ControlRig to GameRig with horizontal root travel. |
| `$blender-motion-state-inspection` | Inspect poses and motion numerically. | Use $blender-motion-state-inspection to measure planted foot drift during the walking cycle. |
| `$blender-pbr-materials` | Assemble a physically based shader • Conform a small graphic to a surface • Layer controllable wear over existing materials. | Use $blender-pbr-materials to give Dial a brushed metal appearance starting with the aluminum preset. |
| `$blender-pipeline-automation` | Run one operation across many files. | Use $blender-pipeline-automation to inventory my prop folder first, then convert copies to GLB. |
| `$blender-rendering` | Render named cameras or specified frames. | Use $blender-rendering to render frames 1 and 24 from HeroCam as PNG previews. |
| `$blender-retopology-uv` | Rebuild a lower-density copy of a sculpt • Measure texture pixels per meter • Unwrap and arrange texture islands. | Use $blender-retopology-uv to reduce Cliff to 6,000 triangles and compare the silhouette. |
| `$blender-scene-setup` | Inspect scene organization, transforms and asset paths. | Use $blender-scene-setup to report unapplied scale and broken paths without fixing anything. |
| `$blender-sculpting` | Run procedural sculpt preparation outside interactive Sculpt Mode. | Use $blender-sculpting to prepare a voxel-remeshed copy of Rock and preserve its original. |
| `$blender-simulation` | Prepare rigid or cloth simulation and caching. | Use $blender-simulation to pin Banner along its top edge and preview a silk simulation. |
| `$blender-stylized-npr` | Apply graphic lighting bands and contours. | Use $blender-stylized-npr to create an ink outline and two shadow bands on the field radio. |
| `$blender-texture-baking` | Render texture maps from geometry or shaders. | Use $blender-texture-baking to bake normal and AO maps from RadioHigh to RadioLow at 2048 pixels. |
| `$blender-video-editing` | Assemble a timed video sequence. | Use $blender-video-editing to join my three clips with a 12-frame dissolve and fade the audio. |
| `$blender-weather-fx` | Animate a bolt and surrounding illumination • Create a looping airborne particle effect • Set the sky, directional lighting, fog and grade • Layer wet or snowy surface effects. | Use $blender-weather-fx to place two distant flashes behind the cabin during the shot. |
| `$cmake` | Configure and build C++ targets. | Use $cmake to explain which SDK paths the native smoke test uses. |
| `$ffmpeg` | Transcode or combine media. | Use $ffmpeg to make a 720p MP4 review copy of my video. |
| `$threejs-animation` | Play and blend animation clips. | Use $threejs-animation to crossfade between my idle and walk actions. |
| `$threejs-fundamentals` | Set up a scene, camera and renderer. | Use $threejs-fundamentals to frame my GLB in a Three.js scene and describe the camera settings. |
| `$threejs-materials` | Configure textures and surface response. | Use $threejs-materials to compare a rough plastic shell and a metal handle under one light. |
| `$threejs-shaders` | Program GPU effects in GLSL or TSL. | Use $threejs-shaders to animate water ripples with a time uniform. |

## 26 additional skills

[Setup instructions](../../README.md#codex-skills) cover four additional managed skills and 22 provider skills.

| Provider | Skill | Example prompt |
|---|---|---|
| Setup | `$speech` | Narrate this title slowly. |
| Setup | `$transcribe` | Transcribe my interview with speaker labels. |
| Setup | `$find-skills` | Find skills for lens calibration. |
| Setup | `$msx-canva-translation` | Translate my Canva poster to French and flag overflow. |
| system | `$imagegen` | Draw a brushed metal lamp. |
| remotion | `$remotion-best-practices` | Review the timing of my title sequence. |
| remotion | `$remotion-captions` | Limit captions to two lines. |
| remotion | `$remotion-create` | Create a six-second intro. |
| remotion | `$remotion-docs` | Look up composition sizing. |
| remotion | `$remotion-elements` | Build a reusable lower third. |
| remotion | `$remotion-interactivity` | Add playback controls. |
| remotion | `$remotion-license` | Identify licensing questions for our team. |
| remotion | `$remotion-maps` | Animate a route from Porto to Lisbon. |
| remotion | `$remotion-markup` | Describe my layout in markup. |
| remotion | `$remotion-multimedia` | Sync my intro to music. |
| remotion | `$remotion-render` | Export a 1080p preview. |
| remotion | `$remotion-saas` | Plan a render queue. |
| remotion | `$remotion-studio` | Preview frame 45. |
| remotion | `$remotion-upgrade` | Review my upgrade steps. |
| canva | `$canva-apply-brand` | Apply our brand colors. |
| canva | `$canva-instagram-post` | Design a square launch post. |
| canva | `$canva-social-media-campaign` | Draft three coordinated posts. |
| canva | `$canva-thumbnail-maker` | Make a thumbnail readable on mobile. |
| suno | `$make-a-song` | Compose a slow instrumental. |
| audiogen | `$generate-audio` | Generate quiet forest ambience. |
| video-tool | `$video-understanding` | Identify cuts in this clip. |

## All 45 background tools

| Keyword | What it means | Example prompt |
|---|---|---|
| [`apply_stack`](tools/apply_stack.md) | Build a hard-surface modifier stack. | Add a reversible midpoly bevel stack to RadioCase and check the corners. |
| [`auto_retopo`](tools/auto_retopo.md) | Rebuild a lower-density copy of a sculpt. | Reduce Cliff to 6,000 triangles and compare the silhouette. |
| [`bake_action`](tools/bake_action.md) | Sample control rig motion onto an export rig. | Bake Walk from ControlRig to GameRig with horizontal root travel. |
| [`bake_maps`](tools/bake_maps.md) | Render texture maps from geometry or shaders. | Bake normal and AO maps from RadioHigh to RadioLow at 2048 pixels. |
| [`batch_process`](tools/batch_process.md) | Run one operation across many files. | Inventory my prop folder first, then convert copies to GLB. |
| [`bind_mesh`](tools/bind_mesh.md) | Assign mesh weights to bones. | Bind Jacket to HeroRig and limit each vertex to four influences. |
| [`build_pbr_material`](tools/build_pbr_material.md) | Assemble a physically based shader. | Give Dial a brushed metal appearance starting with the aluminum preset. |
| [`camera_frame`](tools/camera_frame.md) | Fit a camera or check shot coverage. | Keep the runner inside a five percent safe area throughout the jump. |
| [`check_addon`](tools/check_addon.md) | Build and inspect a Blender extension package. | Check my reviewed add-on template and report missing manifest fields. |
| [`check_export`](tools/check_export.md) | Reimport a delivered file and verify its contents. | Check hero.fbx for skin, animation and matching dimensions. |
| [`composite`](tools/composite.md) | Add or inspect an image processing graph. | Blend the cabin over my plate with a restrained highlight glow. |
| [`decal`](tools/decal.md) | Conform a small graphic to a surface. | Place label.png on the radio shell and check for flicker. |
| [`env_report`](tools/env_report.md) | Inspect the current Blender runtime and scene. | Report the Blender version, render engines and scene units. |
| [`export_asset`](tools/export_asset.md) | Write selected assets with target-specific conversion. | Export Hero with unreal_skeletal and verify the resulting clip. |
| [`garment`](tools/garment.md) | Derive a clothing shell from a body region. | Extract a vest from the torso group and test it during a reach. |
| [`gn_builder`](tools/gn_builder.md) | Construct a node graph from a structured specification. | Create a repeatable post array from my node specification. |
| [`groom`](tools/groom.md) | Generate hair curves or hair cards. | Groom short curled hair on Scalp and preview a card version. |
| [`kit_check`](tools/kit_check.md) | Check modular dimensions, pivots and grid alignment. | Verify that Wall_A and Corner_B meet on a two-meter grid. |
| [`lightning`](tools/lightning.md) | Animate a bolt and surrounding illumination. | Place two distant flashes behind the cabin during the shot. |
| [`loop_check`](tools/loop_check.md) | Compare motion at loop endpoints. | Report the largest angular seam in Walk before editing. |
| [`make_lods`](tools/make_lods.md) | Generate successively lighter mesh variants. | Build two reduced copies of Radio and retain the original. |
| [`mesh_stats`](tools/mesh_stats.md) | Measure evaluated geometry and compare platform budgets. | Report evaluated triangles for the mobile version of Radio. |
| [`precipitation`](tools/precipitation.md) | Create a looping airborne particle effect. | Create a four-second moderate rain cycle at 24 fps. |
| [`qa_check`](tools/qa_check.md) | Inspect geometry for defects against a use profile. | Check the prop for game use and flag UV issues. |
| [`render_batch`](tools/render_batch.md) | Render named cameras or specified frames. | Render frames 1 and 24 from HeroCam as PNG previews. |
| [`retarget`](tools/retarget.md) | Transfer animation between compatible skeletons. | Show the map from CaptureRig to HeroRig before transferring the take. |
| [`review_shots`](tools/review_shots.md) | Produce inspection images from standard views. | Render front and three-quarter wire views of the casing. |
| [`rig_check`](tools/rig_check.md) | Inspect deformation weights and skeleton compatibility. | Check HeroRig against the unreal profile and list weight problems. |
| [`rigify_build`](tools/rigify_build.md) | Generate a control rig or extract a deform skeleton. | Create a basic_human metarig and show joint alignment before generation. |
| [`scatter`](tools/scatter.md) | Place instances according to surface constraints. | Scatter Pines on Mountain, avoiding steep rock faces. |
| [`scene_audit`](tools/scene_audit.md) | Inspect scene organization, transforms and asset paths. | Report unapplied scale and broken paths without fixing anything. |
| [`scene_mood`](tools/scene_mood.md) | Set the sky, directional lighting, fog and grade. | Light the cabin at blue_hour and preserve its window lights. |
| [`sculpt_ops`](tools/sculpt_ops.md) | Run procedural sculpt preparation outside interactive Sculpt Mode. | Prepare a voxel-remeshed copy of Rock and preserve its original. |
| [`shapekeys`](tools/shapekeys.md) | Create, split or inspect facial shape keys. | List the face keys and split Smile into left and right controls. |
| [`sim_setup`](tools/sim_setup.md) | Prepare rigid or cloth simulation and caching. | Pin Banner along its top edge and preview a silk simulation. |
| [`smart_material`](tools/smart_material.md) | Layer controllable wear over existing materials. | Add light edge wear and seam grime to the painted case. |
| [`splat`](tools/splat.md) | Inspect or filter Gaussian scan data. | Read scan.ply headers and estimate the point count before import. |
| [`stress_poses`](tools/stress_poses.md) | Test a character at demanding joint angles. | Pose the elbows and shoulders and show the worst deformation. |
| [`surface_weather`](tools/surface_weather.md) | Layer wet or snowy surface effects. | Wet the cobblestones and mask puddles away from raised edges. |
| [`terrain`](tools/terrain.md) | Build terrain from procedural noise or an elevation image. | Generate a ridged mountain with a level clearing for a cabin. |
| [`texel_density`](tools/texel_density.md) | Measure texture pixels per meter. | Compare the UV density of the handle and casing at 2K. |
| [`toon_setup`](tools/toon_setup.md) | Apply graphic lighting bands and contours. | Create an ink outline and two shadow bands on the field radio. |
| [`turntable`](tools/turntable.md) | Set up rotating product presentation and lighting. | Create a 120-frame turntable with a studio backdrop. |
| [`uv_pack`](tools/uv_pack.md) | Unwrap and arrange texture islands. | Unwrap the case along marked seams and pack with padding. |
| [`vse_edit`](tools/vse_edit.md) | Assemble a timed video sequence. | Join my three clips with a 12-frame dissolve and fade the audio. |

## Interactive tool

| Keyword | What it means | Example prompt |
|---|---|---|
| `track_camera.py` | Tracks features and solves camera motion in a live Blender Clip Editor. | Solve my 35 mm shot in the Clip Editor and report reprojection error. |

## Installer switches

| Keyword | What it means | Example prompt |
|---|---|---|
| `-Root` | Choose a dedicated installation directory. | Choose a dedicated installation directory using -Root. Show the PowerShell command first. |
| `-Native` | Build the native C++ libraries and run their smoke test. | Build the native C++ libraries and run their smoke test using -Native. Show the PowerShell command first. |
| `-VerifyOnly` | Check the selected installation without installing it. | Check the selected installation without installing it using -VerifyOnly. Show the PowerShell command first. |
| `-VerifyAll` | Check the standard kit and detected optional groups. | Check the standard kit and detected optional groups using -VerifyAll. Show the PowerShell command first. |
| `-Markers` | Set up AprilTag, ArUco and calibration tools. | Set up AprilTag, ArUco and calibration tools using -Markers. Show the PowerShell command first. |
| `-Characters` | Prepare character tools and check Blender and Unreal prerequisites. | Prepare character tools and check Blender and Unreal prerequisites using -Characters. Show the PowerShell command first. |
| `-HandModel` | Restore both hand and pose models. | Restore both hand and pose models using -HandModel. Show the PowerShell command first. |
| `-UniRig` | Prepare the separate GPU rigging environment. | Prepare the separate GPU rigging environment using -UniRig. Show the PowerShell command first. |
| `-Blender` | Point to the Blender executable. | Point to the Blender executable using -Blender. Show the PowerShell command first. |
| `-Engine` | Select the Engine directory containing Plugins and Binaries. | Select the Engine directory containing Plugins and Binaries using -Engine. Show the PowerShell command first. |
| `-Uv` | Locate the uv executable. | Locate the uv executable using -Uv. Show the PowerShell command first. |
| `-SkillsOnly` | Restore the pinned skills without the standard tools. | Restore the pinned skills without the standard tools using -SkillsOnly. Show the PowerShell command first. |
| `-SkipSkills` | Leave the Codex skill folders alone during standard setup. | Leave the Codex skill folders alone during standard setup using -SkipSkills. Show the PowerShell command first. |
| `-SkillsRoot` | Choose the folder containing the skill directories. | Choose the folder containing the skill directories using -SkillsRoot. Show the PowerShell command first. |

## Tools and host software

| Keyword | What it means | Example prompt |
|---|---|---|
| Wicked Engine | A separate rendering engine and editor included in standard downloads. | Locate the installed editor and explain how to inspect a GLB. |
| Material Maker | A standalone procedural material graph editor. | Outline a tileable painted-metal graph with adjustable scratches. |
| Terrain3D | A Godot terrain extension packaged separately from Blender tools. | Check the Godot terrain folder and explain heightmap import. |
| FastNoise2 | A native noise library for procedural values. | Describe how to compare two terrain seeds using FastNoise2. |
| Jolt Physics | A native rigid-body and collision library. | Check that the Jolt SDK passes its installed smoke test. |
| Recast Navigation / Detour | Recast builds navigation surfaces. Detour queries paths across them. | Explain how the agent radius affects access to a narrow doorway. |
| ozz-animation | A native library for sampling and blending skeletal clips. | Explain how two ozz clips can blend during a run transition. |
| meshoptimizer / gltfpack | A mesh processing library and a command-line glTF optimizer. | Optimize a copy of radio.glb and compare file size and geometry. |
| OpenCV | Computer vision library used for calibration and markers. | Check the OpenCV contrib installation for ArUco support. |
| ChatGPT Codex | The assistant can select skills from a request or follow an explicit skill name. | Use $blender-core to list the tools installed for my Codex profile. |
| Unreal Engine | Separately installed engine with character and animation tools. | Check the IKRig and MetaHumanCharacter plugin descriptors in my engine folder. |

## Separate integrations

These need separate installation, host access or account setup. A keyword alone cannot connect a service.

| Keyword | What it means | Example prompt |
|---|---|---|
| Remotion | Optional code-driven video composition workflow. | Plan a five-second intro with staggered titles and a progress bar. |
| Niagara | Unreal’s particle and effects system. Requires an Unreal project. | Describe a Niagara emitter for a brief trail of falling sparks. |
| Suno | Connected music service with account-specific terms. | Draft a 90 BPM instrumental ambient music prompt for Suno. |
| Canva | Connected visual design service for layouts and brand assets. | Plan a thumbnail with strong title contrast for mobile viewers. |
| ImageGen | Image generation and editing for concept studies and references. | Create a three-view reference for a cream and orange field radio. |
| Speech | Optional synthesis workflow that turns text into spoken audio. | Prepare a calm voice-over for my 15-second introduction. |
| Transcribe | Optional audio-to-text workflow with timed speech segments. | Turn the interview into timestamped subtitles with speaker labels. |
| Find Skills | Search additional community skill packages. | Search for a camera calibration skill and summarize candidates before installing. |

---

[← Previous](14-game-optimization-and-exporting.md) · [Contents](README.md)
