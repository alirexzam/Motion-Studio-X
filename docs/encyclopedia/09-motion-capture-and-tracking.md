[← Previous](08-rigging-and-animation.md) · [Contents](README.md) · [Next →](10-physics-and-simulation.md)

# 09 · Motion capture and tracking

A tracked point is an observation. A rig needs bone orientations, scale and contact decisions. Review the result on a short clip before processing a long take.

![A camera, hand landmarks and a marker. The overlay and marker are illustrative.](../images/tracking.jpg)

*A camera, hand landmarks and a marker. The overlay and marker are illustrative.*

**Try with** `$blender-motion-state-inspection`. These requests describe outcomes. Some combine multiple skills, manual steps or external tools.

![The gray object hides two observations. On the right, each line joins an orange observation to a teal projection.](plates/36.svg)

*The gray object hides two observations. On the right, each line joins an orange observation to a teal projection.*

[Camera setup](../../markers/README.md) · [Tracker and UniRig setup](../../characters/README.md)

## Keywords and example prompts

| Keyword | What it means | Example prompt |
|---|---|---|
| Motion capture / mocap | Record movement as data for animation. | Estimate a short wave from my video and mark frames with uncertain wrists. |
| Pose estimation / MediaPipe Pose | Estimate body landmarks such as shoulders, hips and ankles. | Overlay the shoulder and hip landmarks on a walking clip. |
| Hand tracking / MediaPipe Hand | Estimate wrist and finger joint positions for a detected hand. | Track both hands and mark missing fingertip detections. |
| Handedness | A predicted left or right hand label can depend on image mirroring. | Check left and right labels on the mirrored webcam clip. |
| Occlusion | A body part is hidden from the camera. | Mark frames where the cup hides the fingertips instead of inventing contact. |
| Tracking confidence | A score or threshold helps reject unreliable detections. | Compare detection gaps at two confidence settings. |
| AprilTag 3 / 36h11 | A coded square identifies a marker and provides image corners. | Detect two 36h11 tags and report their corner coordinates. |
| ArUco / fiducial | A known visual marker supports repeatable alignment. | Generate an ArUco board and test detection with one corner covered. |
| Camera calibration / checkerboard | Estimate camera parameters from multiple views of a known pattern. | Calibrate from 20 varied board angles and reserve several for validation. |
| Intrinsics / distortion | Focal parameters and lens distortion relate camera rays to image coordinates. | Undistort a test frame using calibration for that exact resolution. |
| Reprojection error / RMS | Measure pixel differences between observed and predicted points. | Report held-out error separately from calibration RMS. |
| Match moving / camera solve | Recover camera motion from stationary scene features. | Use track_camera.py in a live Clip Editor and report solve error. |
| UniRig | Predict a skeleton and skin weights from a 3D mesh. | Rig a duplicate character and test an elbow bend after FBX reimport. |

---

[← Previous](08-rigging-and-animation.md) · [Contents](README.md) · [Next →](10-physics-and-simulation.md)
