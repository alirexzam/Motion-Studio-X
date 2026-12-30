# MediaPipe model attribution

Motion Studio X setup downloads two unmodified Google MediaPipe model bundles. Both are available for commercial use and redistribution under the [Apache License 2.0](Apache-2.0.txt).

## Hand Landmarker Full, float16 v1

- [Google documentation](https://developers.google.com/edge/mediapipe/solutions/vision/hand_landmarker) and [licensed model card](https://huggingface.co/litert-community/MediaPipe-HandLandmarker-Full/blob/74806d5014cdd5bd6ce94a80a0e4e93ae4cf2f9b/README.md)
- [Google download](https://storage.googleapis.com/mediapipe-models/hand_landmarker/hand_landmarker/float16/1/hand_landmarker.task) and [matching model file](https://huggingface.co/litert-community/MediaPipe-HandLandmarker-Full/blob/74806d5014cdd5bd6ce94a80a0e4e93ae4cf2f9b/hand_landmarker.task)
- SHA-256 `fbc2a30080c3c557093b5ddfc334698132eb341044ccee322ccf8bcf3607cde1`
- Fan Zhang, Valentin Bazarevsky, Andrey Vakunov, Andrei Tkachenka, George Sung, Chuo-Ling Chang and Matthias Grundmann, [MediaPipe Hands](https://arxiv.org/abs/2006.10214), 2020.

## Pose Landmarker Full, float16 v1

- [Google download](https://storage.googleapis.com/mediapipe-models/pose_landmarker/pose_landmarker_full/float16/1/pose_landmarker_full.task) and [v1 license confirmation](https://github.com/google-ai-edge/mediapipe/issues/6306#issuecomment-4673728357)
- SHA-256 `5134a3aad27a58b93da0088d431f366da362b44e3ccfbe3462b3827a839011b1`

## Distribution

Supply the Apache license to recipients, preserve applicable copyright and attribution notices, retain relevant NOTICE entries and prominently mark any modified files. The installer copies the [MediaPipe SDK](https://github.com/google-ai-edge/mediapipe) LICENSE and NOTICE from the installed wheel alongside this file as SDK-LICENSE.txt and SDK-NOTICE.txt. Include those when shipping the SDK. Review the privacy notice and [Google terms](https://developers.google.com/edge/mediapipe/legal/tos) for metrics and consent. Other dependencies have their own terms.
