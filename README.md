# Motion Studio X

Reusable Windows x64 tool setup for independent creative projects. The desktop application is still in planning.

## Restore the tools

Install Git, Node.js with npm and PowerShell 7. Clone once and share the tools folder across projects.

~~~powershell
git clone https://github.com/alirexzam/Motion-Studio-X.git
cd Motion-Studio-X
./Setup.ps1
~~~

This restores Three.js 0.188.0 in this checkout and extracts Wicked Engine, Material Maker, FastNoise2, gltfpack and the Terrain3D Godot add-on into .tools. Release URLs and SHA-256 checksums live in downloads.json. Terrain3D requires a compatible Godot project.

For Jolt Physics, Recast Navigation, ozz-animation and meshoptimizer, install CMake and Visual Studio 2022 with Desktop development with C++ and Windows SDK. Run the following instead for the full toolchain.

~~~powershell
./Setup.ps1 -Native -Root E:/SDKs/MotionStudioX
~~~

The native build targets Windows x64 Release with the dynamic MSVC runtime (/MD). It compiles and runs a single test program against Jolt, Recast, ozz-animation, meshoptimizer and FastNoise2. Expect five OK lines. The test requires the installed FastNoise DLL, which the installer adds to PATH only for the test.

Use a dedicated folder. Reruns refresh extracted files and reinstall this checkout's npm dependencies. To check cached archives and skills without installing, use the same root with -VerifyOnly. Point each project's build configuration to the relevant SDK prefix. For separate copies, choose a different root per project.

## Restore the ten Codex skills

From this checkout in PowerShell 7, run the following for all projects on this machine. Only missing skills require internet access. This mode skips npm, SDK downloads and native builds.

~~~powershell
./Setup.ps1 -SkillsOnly
./Setup.ps1 -SkillsOnly -VerifyOnly
~~~

Both the default installer and -Native include this step. Use -SkipSkills for tools alone. By default skills go into the skills directory under CODEX_HOME, falling back to ~/.codex/skills. For a project-specific copy, run the following with your project path.

~~~powershell
./Setup.ps1 -SkillsOnly -SkillsRoot 'D:/Projects/MyProject/.agents/skills'
~~~

[skills.lock.json](skills.lock.json) pins GitHub revisions and SHA-256 checksums for all 18 files across ten skills.

- Three.js Animation, Fundamentals, Shaders and Materials
- Blender Animation, Materials, Modeling and Motion State Inspection
- FFmpeg and CMake

The installer leaves matching copies alone. If a folder is incomplete or modified, it reports the path and preserves your files. Back up that folder outside the skills directory before rerunning to restore a clean copy. Verification never downloads or changes files. Start a new Codex session after restoring skills. The skills provide instructions. Install the Blender, FFmpeg and CMake executables separately as needed.

## Account and host setup

- Enable Niagara in Unreal Engine. Custom voxels are planned.
- Connect Suno in Codex. Check that ImageGen is available in your account.
- Add the [Remotion plugin](https://github.com/remotion-dev/codex-plugin) to Codex.
- Ask Codex to install speech and transcribe from openai/skills. Install the Python openai package and configure OPENAI_API_KEY locally for live requests.

These integrations require separate setup. Keep credentials, generated media and project files outside this repository. Each dependency retains its own license.
