# Character tools on Windows

Run these commands from the repository root in PowerShell 7.4 or later. These modes run independently of the standard setup. They use `<Root>/characters` (default `.tools/characters`). Use a dedicated root outside your project for reuse. Keep that folder private.

Install [uv](https://docs.astral.sh/uv/getting-started/installation/) and Git. The installer asks uv for Python 3.11. Pass `-Uv` with the full executable path if needed. Install [Blender](https://www.blender.org/download/) and a licensed [Unreal Engine](https://www.unrealengine.com/download) with MetaHuman Creator Core Data separately. Tested with Blender 5.3 and UE 5.9. Adjust both paths below.

~~~powershell
$tools = @{
    Root = 'D:/SDKs/MotionStudioX'
    Blender = 'C:/Program Files/Blender Foundation/Blender 5.3/blender.exe'
    Engine = 'C:/Program Files/Epic Games/UE_5.9/Engine'
}
./Setup.ps1 @tools -Characters
./Setup.ps1 @tools -Characters -VerifyOnly
./Setup.ps1 @tools -UniRig
./Setup.ps1 @tools -UniRig -VerifyOnly
~~~

## What gets installed

| Tool | Purpose and verification | Commercial use |
|---|---|---|
| [MediaPipe Pose Full v1](https://ai.google.dev/edge/mediapipe/solutions/vision/pose_landmarker) | Replaces WHAM for 33 body landmarks. Installs an isolated Python environment and runs inference on a blank frame. No global trajectory, body mesh or joint rotations. | [Apache 2.0 code](https://github.com/google-ai-edge/mediapipe/blob/master/LICENSE) and [explicit v1 model confirmation](https://github.com/google-ai-edge/mediapipe/issues/6306#issuecomment-4673728357). Keep notices and review [Google terms](https://developers.google.com/edge/mediapipe/legal/tos) for metrics and consent. |
| [MediaPipe Hand Full v1](https://developers.google.com/edge/mediapipe/solutions/vision/hand_landmarker) | Replaces HaMeR for handedness and 21 landmarks per hand. Runs inference on a blank frame. It does not reconstruct a MANO mesh. | Commercial use and redistribution under [Apache 2.0](Apache-2.0.txt). See [model attribution and hashes](MediaPipe.md). |
| [MPFB](https://extensions.blender.org/add-ons/mpfb/) | Installs or reinstalls version 2.0.18 in Blender's user_default repository. Creates a MakeHuman mesh in memory. Standalone MakeHuman is unnecessary. | [Core assets are CC0](https://static.makehumancommunity.org/about/license.html). MPFB code is GPL. Check each community asset separately. |
| [Blender Hair Curves](https://docs.blender.org/manual/en/latest/modeling/curves_new/index.html) | Uses Blender's built-in grooming tools. Tests 64 curves on a surface. | [Blender license](https://www.blender.org/about/license/) allows commercial artwork. Respect source asset rights. |
| [MetaHuman Creator](https://www.metahuman.com/license) | Character authoring. Checks the installed MetaHumanCharacter plugin descriptor. | Covered by Epic's terms. Check applicable fees, asset and use restrictions. |
| [IK Retargeter](https://dev.epicgames.com/documentation/en-us/unreal-engine/ik-rig-animation-retargeting-in-unreal-engine) | Transfers animations between skeletons. Checks the IKRig plugin descriptor. | [Unreal license](https://www.unrealengine.com/license) applies. Obtain rights to the animation and both characters. |
| [UniRig](https://github.com/VAST-AI-Research/UniRig) | Separate GPU setup for automatic skeletons and skin weights. Checks the worktree patch, checkpoint hashes, imports and CUDA. | [Source](https://github.com/VAST-AI-Research/UniRig/blob/6793c6640ff01c8fb389f3993434124bb43d2933/LICENSE) and [model card](https://huggingface.co/VAST-AI/UniRig) indicate MIT. The [Michelangelo component](https://github.com/VAST-AI-Research/UniRig/blob/6793c6640ff01c8fb389f3993434124bb43d2933/src/model/michelangelo/LICENSE) is GPLv3. Keep it as a separate local tool. Review distribution obligations before shipping code or binaries. |

Enable MetaHuman Creator and IK Rig in your own Unreal project when needed. Setup never edits a project or performs cloud rigging. Verification runs Python and Blender checks again without reinstalling. It does not evaluate animation quality or rerun GPU rigging.

## Pose and Hand tracking

`-Characters` installs and checks both trackers. For just the two models and their Python environment, use the existing `-HandModel` shortcut.

~~~powershell
./Setup.ps1 -Root 'D:/SDKs/MotionStudioX' -HandModel
./Setup.ps1 -Root 'D:/SDKs/MotionStudioX' -HandModel -VerifyOnly
~~~

For an existing installation, run setup once without `-VerifyOnly` to add any missing model and notices. Both modes copy the [Apache license](Apache-2.0.txt), [model credits](MediaPipe.md) and original SDK license and notice to `<Root>/characters/licenses/MediaPipe`. Verification checks these four files and both model hashes. Keep the notices with any redistribution and follow the attribution instructions. Neither mode downloads WHAM, HaMeR, SMPL or MANO.

## UniRig requirements and scope

Use an NVIDIA GPU with a CUDA 12.4 compatible driver. Tested on an RTX 3080 with 10 GB VRAM. Allow tens of GB of disk space for Python, caches, the two checkpoints (5.8 GB combined) and extracted weights. The unmodified checkout is in `UniRig`. Run inference in `win-test` with `rig/Scripts/python.exe`. The Windows patch uses PyTorch attention, four skeleton search beams, smaller vertex batches and local checkpoint paths. The local OPT architecture configuration loads no Meta OPT weights. Git LFS sample files are skipped. Use input assets you own.

The model and extension downloads are SHA-256 checked. Python versions are pinned separately in landmarks.txt and rig.txt. The [Windows bpy 4.2.0 wheel](https://pypi.org/project/bpy/4.2.0/#files) for CPython 3.11 contains a CPython 3.9 tag in WHEEL. In the dedicated rig environment, setup verifies the official binary hash, interpreter, package metadata and Blender runtime, then corrects the installed tag and its RECORD entry. It leaves the binary and download cache untouched. Verification runs uv pip check and rejects any mismatch without changing files. Rerun `-UniRig` with the original root and uv path to upgrade. If a pinned hash fails, investigate before replacing a cached file. Use a fresh root for an interrupted Git checkout.

## UniRig on a memory-constrained GPU

If skeleton inference slows down while GPU memory is full, try a separate single-beam configuration. Keep the original files intact so the Windows patch remains verifiable. Work inside `<Root>/characters/win-test`.

1. Copy `configs/system/ar_inference_articulationxl.yaml` to `configs/system/qa_low.yaml`. Set `num_beams: 1` in the copy.
2. Copy `configs/task/quick_inference_skeleton_articulationxl_ar_256.yaml` to `configs/task/qa_low.yaml`. Set `system: qa_low` in the copy.
3. Use `--task=configs/task/qa_low.yaml` for skeleton prediction. Keep the normal skinning task.

Single-beam sampling explores fewer candidates and can produce a simpler skeleton. On one RTX 3080 test it yielded 17 bones and all 13,380 vertices had weights. The FBX passed a deformation check in Blender. Inspect the joints and finger coverage before using the result. The four-beam run was stopped after five minutes under memory pressure. These observations apply to one test mesh. The installer keeps the four-beam default.

## Release boundary

This repository provides setup scripts. It grants no blanket rights to redistribute tools, models, sample assets, cloud outputs or recordings. Check licenses and notices at release time, including [GPL obligations](https://www.gnu.org/licenses/gpl-faq.html), and obtain performer consent. The Windows patch includes excerpts covered by [UniRig](UniRig-LICENSE.txt) and [Pointcept](Pointcept-LICENSE.txt) notices. No model weights, Epic binaries or personal data belong in Git.
