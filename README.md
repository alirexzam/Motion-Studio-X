![Motion Studio X � Windows x64 setup kit for Blender, Unreal Engine and ChatGPT Codex](docs/images/banner.svg)

A reusable **Windows x64 setup kit** for 3D artists, animators and developers. Use it to prepare a workstation for scene previews, asset optimization, animation and native game development. The desktop editor is still in planning.

[Visual Encyclopedia](docs/encyclopedia/README.md) · [Installation](#installation) · [Standard tools](#standard-tools) · [Native libraries](#native-libraries) · [Codex skills](#codex-skills) · [Optional integrations](#optional-integrations) · [Verification](#verification)

The original setup kit is licensed under [Apache 2.0](LICENSE). See [NOTICE](NOTICE) for scope and credits. Third-party downloads, model weights, skills, services and engine components retain their own terms.

## Visual Encyclopedia

[Browse all 15 chapters](docs/encyclopedia/README.md) · [Find a skill or command](docs/encyclopedia/15-skills-plugins-and-command-dictionary.md) · [Download the searchable offline guide](https://raw.githubusercontent.com/alirexzam/Motion-Studio-X/main/docs/encyclopedia/Motion-Studio-X.html)

[![A radio in steampunk, dieselpunk and cyberpunk styles](docs/encyclopedia/plates/21.jpg)](docs/encyclopedia/02-art-styles-and-aesthetics.md)

Start with [art styles](docs/encyclopedia/02-art-styles-and-aesthetics.md) to compare the three radios above, or follow a workflow from [motion capture](docs/encyclopedia/09-motion-capture-and-tracking.md) through [rigging](docs/encyclopedia/08-rigging-and-animation.md) and [export](docs/encyclopedia/14-game-optimization-and-exporting.md). Each entry includes an example request.

## What you can do with the kit

| [Track motion](characters/README.md) | [Rig and animate characters](#blender-production-skills) | [Optimize 3D assets](#standard-tools) |
|:---|:---|:---|
| ![Camera observing a hand with marked finger joints](docs/images/tracking.jpg) | ![Dancer with a visible armature and wrist controls](docs/images/rigging.jpg) | ![Headphones shown as a shaded model and polygon mesh](docs/images/optimization.jpg) |
| Estimate body and hand landmarks with MediaPipe. [Calibrate a camera](markers/README.md) and track printed AprilTag or ArUco markers. | Generate a skeleton and skin weights with [UniRig](characters/README.md). Use Blender skills to check joint movement, transfer animation and inspect loops. | Inspect mesh density, create levels of detail and optimize glTF files with gltfpack. Reimport a copy in Blender to check the exported result. |

*Concept illustrations show the workflows. [Artwork and icon credits](docs/images/README.md).*

## Installation

Use **PowerShell 7.4 or later**. Clone with Git or extract the repository ZIP. The first install needs internet access. Standard and native installs also require Node.js with npm. Skills alone need neither Node.js nor a C++ compiler.

~~~powershell
git clone https://github.com/alirexzam/Motion-Studio-X.git
cd Motion-Studio-X
~~~

Choose one command from the checkout directory.

| Goal | Command | What it does |
|---|---|---|
| Set up a creative workstation | `./Setup.ps1` | Installs the six standard tools and 42 managed skills. Reports 22 provider skills. |
| Restore just the skills | `./Setup.ps1 -SkillsOnly` | Restores missing skills for your Codex user across projects. |
| Use the tools without Codex | `./Setup.ps1 -SkipSkills` | Installs the six standard tools only. |
| Install markers and camera calibration | `./Setup.ps1 -Markers` | Installs native AprilTag 3, OpenCV ArUco and [camera tools](markers/README.md) in an isolated folder. |
| Build the C++ libraries too | `./Setup.ps1 -Native` | Runs standard setup, builds four libraries and runs the combined native test. Requires the [native prerequisites](#native-libraries). |

**Where files go.** Three.js lives in this checkout's `node_modules`. The five downloaded archives, their extracted files and any native builds go into `.tools` by default. Skills go into `$CODEX_HOME/skills` or `~/.codex/skills`. Start a new Codex session after installation.

To share a dedicated SDK folder across projects or keep skills local to one project, replace these example paths with your own.

~~~powershell
./Setup.ps1 -Native -Root 'D:/SDKs/MotionStudioX'
./Setup.ps1 -SkillsOnly -SkillsRoot 'D:/Projects/MyProject/.agents/skills'
~~~

Reruns refresh extracted files and reinstall this checkout's npm dependencies. Keep your work outside these folders. Existing skill edits are preserved. You can combine `-Native` with `-SkipSkills`. Use `-SkillsOnly` separately.

## Marker tracking and camera calibration

Use [marker setup](markers/README.md) for a Windows x64 AprilTag SDK, ArUco marker sheets and camera calibration. Run `./Setup.ps1 -Markers -VerifyOnly` to check the installation without opening a camera. See [licenses and attribution](markers/Notices.md). Use `-Markers -Characters` together if you also want the character tools.

## Character tools

[Character setup and commercial-use notes](characters/README.md) cover MediaPipe Pose and Hand, MakeHuman through MPFB, Blender Hair Curves, MetaHuman Creator, IK Retargeter and UniRig. Use `-Characters` for the desktop tools and both models, and `-UniRig` for the separate NVIDIA environment. These are independent installer modes. Use `-HandModel` for both trackers alone. Setup includes the [MediaPipe licenses and credits](characters/MediaPipe.md). No application or game project is created.

## Standard tools

| Tool | Installed version | When to use it |
|---|---|---|
| [Three.js](https://threejs.org/) | 0.188.0 | Build an interactive 3D preview with cameras, lighting and animated models. Import the `three` npm package in JavaScript. |
| [Wicked Engine](https://github.com/turanszkij/WickedEngine) | 0.72.156 | Open `WickedEngine/Editor_Windows.exe` under the tools folder to inspect a real-time scene and experiment with lighting. |
| [Material Maker](https://github.com/RodZill4/material-maker) | 1.8 | Open `material_maker.exe` under `material-maker` to build procedural textures such as worn metal or stone with a node graph. |
| [FastNoise2](https://github.com/Auburn/FastNoise2) | 1.1.1 | Generate procedural terrain heights or surface variation from C++. The Windows package includes headers, libraries and a runtime DLL. |
| [gltfpack](https://github.com/zeux/meshoptimizer/tree/master/gltf) | 1.3 | Optimize an existing glTF or GLB for delivery using `meshoptimizer/gltfpack.exe`. Write to a new file and check the result in your target viewer. |
| [Terrain3D](https://github.com/TokisanGames/Terrain3D) | 1.1.0-stable | Sculpt and paint landscapes in Godot. Copy `Terrain3D/addons/terrain_3d` into a compatible Godot project's `addons` folder and enable the plugin there. |

For example, optimize a copy of a model using the default installation path.

~~~powershell
./.tools/meshoptimizer/gltfpack.exe -i ./character.glb -o ./character-preview.glb
~~~

## Native libraries

Install **CMake** and **Visual Studio 2022** with the Desktop development with C++ workload and Windows SDK before using `-Native`. The installer builds x64 Release libraries using the dynamic MSVC runtime (`/MD`). Point your project's build configuration to the relevant versioned directory under the tools folder.

| Library | Version | Typical use |
|---|---|---|
| [Jolt Physics](https://github.com/jrouwe/JoltPhysics) | 5.7.0 | Simulate rigid bodies, collisions and constraints, such as a stack of falling props. |
| [Recast Navigation](https://github.com/recastnavigation/recastnavigation) | 1.6.0 | Build a navigation mesh from level geometry and find paths around obstacles with Detour. |
| [ozz-animation](https://github.com/guillaumeblanc/ozz-animation) | 0.17.0 | Sample and blend skeletal clips, such as transitions from idle to walking. |
| [meshoptimizer](https://github.com/zeux/meshoptimizer) | 1.3 | Integrate mesh simplification, vertex reordering and geometry compression into a C++ asset pipeline. The standard install provides the standalone gltfpack command. |

## Codex skills

The [64-skill dictionary](docs/encyclopedia/15-skills-plugins-and-command-dictionary.md) covers [42 checksum-pinned skills](skills.lock.json) and [22 provider skills](providers.json). For the full set, use PowerShell 7.4+, Git and the Codex CLI in your signed-in Codex profile.

```powershell
./Setup.ps1 -SkillsOnly -InstallPlugins
./Setup.ps1 -SkillsOnly -VerifyOnly -RequirePlugins
```

Omit `-SkillsOnly` to install standard tools too. For a workstation audit, add `-RequirePlugins` to your usual `-VerifyAll` command. Without it missing provider files are reported as INCOMPLETE. Restart Codex to load installed skills.

- The original 38 skills are joined by Speech, Transcribe, Find Skills and [msx-canva-translation](skills/msx-canva-translation/SKILL.md). This last workflow translates supplied copy and checks layouts. It is an original setup kit skill and can work without Canva access.
- `-InstallPlugins` tries missing providers through the Codex CLI. It registers a pinned [Remotion checkout](https://github.com/remotion-dev/codex-plugin/tree/da3a729b2a7f1d4ee2a139f95cc0047c52b38bff) when needed. Canva, Suno, AudioGen and Video Understanding depend on access to the Codex curated marketplace. If unavailable through the CLI, install or enable them in Codex, then rerun verification. ImageGen comes with supported Codex hosts.
- Provider checks look for matching SKILL.md names in one cached version per plugin. A cached version can be inactive. Check enablement and connections in Codex before live use. A custom `-SkillsRoot` redirects only the 42 managed skills. Plugins stay in the Codex profile.
- Speech and Transcribe include OpenAI's Apache 2.0 license files. Find Skills is from [Vercel](https://github.com/vercel-labs/skills/tree/d39719a60cc463f507bec94c362b15b2bdd08a4e) under the [MIT license](third-party/find-skills-LICENSE.txt). Provider packages remain under their respective terms.

Skills give Codex task-specific instructions. Install [Blender](https://www.blender.org/), [FFmpeg](https://ffmpeg.org/) or [CMake](https://cmake.org/) separately to run those programs. The links below open the exact instructions pinned by this installer.

| Skill | What it helps with | Example request |
|---|---|---|
| [threejs-fundamentals](https://github.com/cloudai-x/threejs-skills/blob/9dd1234d3a3bbc23be6d0d46bce63c2962b940c6/skills/threejs-fundamentals/SKILL.md) | Scenes, transforms, cameras and rendering | Frame my whole model and keep it centered when I resize the viewport. |
| [threejs-animation](https://github.com/cloudai-x/threejs-skills/blob/9dd1234d3a3bbc23be6d0d46bce63c2962b940c6/skills/threejs-animation/SKILL.md) | Animation clips, mixers and blending | Crossfade from idle to walk without a sudden pose change. |
| [threejs-materials](https://github.com/cloudai-x/threejs-skills/blob/9dd1234d3a3bbc23be6d0d46bce63c2962b940c6/skills/threejs-materials/SKILL.md) | Surface properties and lighting response | Make brushed metal and painted plastic look distinct under one light. |
| [threejs-shaders](https://github.com/cloudai-x/threejs-skills/blob/9dd1234d3a3bbc23be6d0d46bce63c2962b940c6/skills/threejs-shaders/SKILL.md) | Custom GPU effects | Make a selection outline pulse over time. |
| [blender-modeling](https://github.com/roble3/cc-blender-skill/blob/a2634b588e80265e796aa53f8ab178d75105c2af/plugin/skills/blender-modeling/SKILL.md) | Mesh editing, modifiers and topology | Bevel the edges of a prop without applying the modifiers. |
| [blender-materials](https://github.com/roble3/cc-blender-skill/blob/a2634b588e80265e796aa53f8ab178d75105c2af/plugin/skills/blender-materials/SKILL.md) | Blender shader nodes and procedural surfaces | Build a reusable fabric material with adjustable color and weave. |
| [blender-animation](https://github.com/roble3/cc-blender-skill/blob/a2634b588e80265e796aa53f8ab178d75105c2af/plugin/skills/blender-animation/SKILL.md) | Keyframes, timing curves, drivers and animation layers | Ease a camera into a close-up and hold the final frame. |
| [blender-motion-state-inspection](https://github.com/affaan-m/ecc/blob/b5aa19e15c8fd370319ea22f8d1104d42aa0af34/skills/blender-motion-state-inspection/SKILL.md) | Rig and motion diagnosis | Find the frames where a planted foot slides after retargeting. |
| [ffmpeg](https://github.com/digitalsamba/agent-video-toolkit/blob/1994e814cfc50ca3c69bcce6d0a599d8b3272db7/.claude/skills/ffmpeg/SKILL.md) | Video conversion, audio extraction and compositing | Combine a numbered image sequence and a WAV track into a preview video. |
| [cmake](https://github.com/mohitmishra786/low-level-dev-skills/blob/92ded2dd7e5bd291ad798571dfca5b226b229a2c/skills/build-systems/cmake/SKILL.md) | C++ targets, dependencies and build configuration | Link a small test program against the installed Jolt library. |

### Blender production skills

The installer bundles all 28 skills from [EL4CTEO/blender-skills 2.1.3](https://github.com/EL4CTEO/blender-skills/tree/d26a1324ab74b5e1b952b1f7d5e776231d3aae8e) under the [MIT license](third-party/blender-skills/LICENSE). See [NOTICE](NOTICE) for attribution and changes. Each installed folder receives the license and its own copy of the shared Python helper. Use the installer to assemble these folders.

| Skill | Typical work |
|---|---|
| blender-core | Discover installed tools and inspect Blender scenes. |
| blender-character-rigging | Build Rigify controls, bind meshes and test joint deformation. |
| blender-motion-retargeting | Transfer motion, bake actions and check loops. |
| blender-asset-qa | Check geometry and generate visual review shots. |
| blender-export-pipelines | Export and reimport assets to check skinning, geometry and animation. |
| blender-pipeline-automation | Process multiple assets in a batch. |
| blender-retopology-uv | Retopologize, pack UVs and measure texel density. |
| blender-game-optimization | Generate levels of detail and measure mesh complexity. |
| blender-facial-shapekeys | Create and inspect facial morph targets. |
| blender-hardsurface-modeling | Apply modifier stacks to mechanical parts. |
| blender-texture-baking | Bake texture maps from source geometry. |
| blender-pbr-materials | Build material graphs, apply decals and set up textures. |
| blender-camera-framing | Frame a subject and check camera coverage. |
| blender-lighting-lookdev | Set up studio lighting and turntable previews. |
| blender-rendering | Render stills, sequences and multi-camera previews. |
| blender-geometry-nodes | Build reusable procedural geometry and inspect evaluated meshes. |
| blender-scene-setup | Audit scene units, transforms and organization. |
| blender-clothing | Fit garments and check clothing geometry. |
| blender-hair-grooming | Create and inspect hair curves. |
| blender-simulation | Configure physics simulations and caches. |
| blender-addon-development | Validate, package and test registration of Blender extensions. |
| blender-compositing | Build compositing graphs and configure render passes. |
| blender-environment-kits | Generate terrain, scatter objects and check modular pieces against a grid. |
| blender-sculpting | Work with sculpt masks, remeshing, multiresolution detail and face sets. |
| blender-video-editing | Assemble sequences with titles and sound, or solve camera motion in the Clip Editor. |
| blender-weather-fx | Set up sky lighting, fog, precipitation, lightning and wet surfaces. |
| blender-gaussian-splats | Inspect PLY and SPZ scans. Native splat editing requires Blender 5.3. |
| blender-stylized-npr | Create toon shading, rim lighting and outlines. |

The add-on [template manifest](third-party/blender-skills/blender-addon-development/assets/addon_template/blender_manifest.toml) declares GPL-3.0-or-later. The template includes [GPL version 3](third-party/blender-skills/blender-addon-development/assets/addon_template/COPYING) and the [upstream MIT notice](third-party/blender-skills/blender-addon-development/assets/addon_template/MIT-LICENSE.txt). Keep these files with copies of the template and replace placeholder metadata before distribution. Installing the skill does not enable an add-on in Blender.

Camera tracking uses a separate interactive script, `track_camera.py`, which requires a live Blender window. The installer verifies its checksum. It cannot run in the background tool catalog.

The original `blender-animation` handles general keyframes, easing and drivers. The upstream animation package is installed as `blender-motion-retargeting` for motion transfer and clip delivery. Setup upgrades the exact previous rigging script by checksum. It preserves locally edited scripts and unrelated files. Run the following in PowerShell, substituting your Blender path.

~~~powershell
./Setup.ps1 -SkillsOnly
./Setup.ps1 -SkillsOnly -VerifyOnly -Blender 'D:/Blender/blender.exe'
~~~

The second command checks the pinned files, discovers all 45 background tools and runs an environment report in background Blender. It also checks that extracting a game skeleton from an ordinary armature leaves file-load callbacks unchanged. Passing `-Blender` to `-VerifyAll` enables the same runtime check. Without it, skill verification checks files only. Start a new Codex session to load the additions. To use the upstream Python command examples, run them from your Codex home folder with `BLENDER_EXE` set to your Blender executable.

## Optional integrations

**Account setup is separate.** The installer does not connect accounts, grant subscriptions or provide a shared interface between these services.

| Integration | Use | Setup |
|---|---|---|
| [Remotion for Codex](https://github.com/remotion-dev/codex-plugin) | Create code-driven video compositions, captions and motion graphics. | Add the plugin to Codex and follow its project setup instructions. |
| [Niagara](https://dev.epicgames.com/documentation/en-us/unreal-engine/creating-visual-effects-in-niagara-for-unreal-engine) | Author real-time particles such as dust, smoke and sparks. | Check that Niagara is enabled in your Unreal Engine project. |
| [Suno](https://suno.com/) | Create music and sound variations for a scene. | Connect your Suno account in Codex. Check usage rights for your plan. |
| [Canva](https://www.canva.com/) | Design thumbnails, title graphics and promotional artwork. | Connect your Canva account in Codex. |
| AudioGen | Generate sound effects and ambience. | Enable AudioGen in Codex. |
| Video Understanding | Analyze footage and timing. | Enable Video Understanding in Codex. |
| ImageGen | Generate or edit reference images, textures and cutouts. | Check image generation availability in your Codex environment. |
| [Speech](https://github.com/openai/skills/tree/main/skills/.curated/speech) | Turn a script into narration. | Skill included. Configure the API for live requests. |
| [Transcribe](https://github.com/openai/skills/tree/main/skills/.curated/transcribe) | Convert recorded dialogue to text with optional speaker labels. | Skill included. Configure the API for live requests. |
| [Find Skills](https://skills.sh/vercel-labs/skills/find-skills) | Search for additional community workflows. | Skill included. Review new sources before installation. |

Speech and Transcribe use the Python `openai` package and a locally configured `OPENAI_API_KEY` for live requests. Online services may charge for use. Keep credentials and private media out of Git. Review each dependency's license and any asset or service terms before publishing work.

## Verification

Run from the repository folder. Repeat any custom `-Root`, `-SkillsRoot` and `-Uv` paths. Use the same Blender profile used for installation.

~~~powershell
# Standard kit and any detected optional groups
./Setup.ps1 -VerifyAll

# Require every group, even if an entire folder went missing
./Setup.ps1 -VerifyAll -Native -Markers -Characters -UniRig `
    -Blender 'D:/Blender/blender.exe' -Engine 'D:/UE_5.9/Engine'

# Selective checks
./Setup.ps1 -VerifyOnly
./Setup.ps1 -SkillsOnly -VerifyOnly
./Setup.ps1 -Native -VerifyOnly
~~~

`-VerifyAll` checks 42 managed skills and reports 22 provider skill files, the locked Three.js import, five ZIP checksums and a representative extracted file per ZIP. It also checks native SDK files and runs the compiled smoke test, exercises synthetic marker calibration, runs both MediaPipe models, verifies MPFB in background Blender, reads Unreal plugin descriptors and checks UniRig weights, imports and CUDA availability when those groups are present. Supply `-Engine` for desktop checks and `-Blender` if Blender is outside PATH. Python groups need uv for dependency checks.

Each group reports PASS, FAIL or SKIP. A failure returns a nonzero exit code after the other groups run. Missing optional groups are skipped unless requested. UniRig checks the Blender runtime, wheel metadata and all Python dependencies. Rerun `-UniRig` to upgrade an older installation. Verification runs installed code without installing, rebuilding, opening the camera or testing online accounts. Only verify trusted folders. Use selective checks for standalone installations.

`-VerifyOnly` checks standard tools and skills by default. Add `-Native` to include native SDKs. Other selective switches follow their installation modes.

- **OpenCV conflict** � Rerun `./Setup.ps1 -HandModel` or `./Setup.ps1 -Markers` with the affected root. Setup removes overlapping OpenCV wheels in that dedicated environment and restores the pinned GUI-enabled contrib wheel. Verification reports conflicts without repairing them.
- **Interrupted character download** � Rerun the same command. Setup retries transfers and validates each asset before use.
- **Missing or modified skill** — Back up the affected folder outside the skills directory, then run `./Setup.ps1 -SkillsOnly` to restore the pinned files.
- **Archive checksum mismatch** — Move the affected ZIP out of the tools folder and rerun setup to download a fresh copy.
- **Native build** — A successful `-Native` run prints five OK lines for Jolt, ozz, Recast, meshoptimizer and FastNoise. The installer adds the FastNoise DLL folder to PATH for the test process only.

## Repository files

| Files | Purpose |
|---|---|
| [Setup.ps1](Setup.ps1) and [Restore-Skills.ps1](Restore-Skills.ps1) | Main installation command and the helper that stages and verifies each skill before copying it into place. |
| [downloads.json](downloads.json) and [skills.lock.json](skills.lock.json) | Archive URLs, pinned skill revisions and SHA-256 checksums for the five downloads and 203 installed skill files. |
| [package.json](package.json) and [package-lock.json](package-lock.json) | Declared Three.js dependency and exact npm resolution used by the installer. |
| [smoke/CMakeLists.txt](smoke/CMakeLists.txt) and [smoke/main.cpp](smoke/main.cpp) | Build and run a small program that exercises all five native libraries together. |
| [.gitignore](.gitignore) | Excludes the default tools directory, npm dependencies, environment files and logs from Git. |
