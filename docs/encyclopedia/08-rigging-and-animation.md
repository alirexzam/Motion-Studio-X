[← Previous](07-character-creation.md) · [Contents](README.md) · [Next →](09-motion-capture-and-tracking.md)

# 08 · Rigging and animation

Watch both the skeleton and the mesh. Correct bone motion can still produce poor deformation when weights or rest poses differ.

![Armature and controls on a posed figure. Compare the elbow pivot with the shape of the arm.](../images/rigging.jpg)

*Armature and controls on a posed figure. Compare the elbow pivot with the shape of the arm.*

**Try with** `$blender-motion-retargeting`. These requests describe outcomes. Some combine multiple skills, manual steps or external tools.

![Animation curves. Horizontal distance is time, vertical position is the animated value. A steeper curve changes faster.](plates/33.svg)

*Animation curves. Horizontal distance is time, vertical position is the animated value. A steeper curve changes faster.*

## Keywords and example prompts

| Keyword | What it means | Example prompt |
|---|---|---|
| Armature / rigging | An articulated bone structure and its controls drive a character. | Create a basic_human metarig and align knee and elbow pivots. |
| Rigify | Blender’s rig generator builds a control rig from a metarig. | Generate a Rigify control rig, then inspect the deform bones. |
| Skinning / binding | Connect a mesh to the skeleton through bone influences. | Bind the jacket to the body rig using proxy weights. |
| Weight painting | Per-vertex weights determine how much each bone moves the surface. | Smooth the elbow weights and test a 100-degree bend. |
| IK / inverse kinematics | Move an endpoint and let the chain solve its angles. | Keep the wrist on the handle while the shoulder moves. |
| FK / forward kinematics | Rotate successive joints from parent to child. | Animate an arm swing from shoulder through elbow to wrist. |
| Pole target | A directional control determines where an IK chain bends. | Move the knee pole forward to prevent a sideways bend. |
| Retargeting / bone mapping | Translate a clip between skeletons using corresponding bones and rest poses. | Show the source-to-target mapping before transferring Walk. |
| Root motion | A root bone stores character travel. | Bake horizontal travel onto the root with --root-motion xy. |
| In-place animation | The character cycles around a fixed location. | Make a separate in-place copy and check vertical hip movement. |
| Keyframes | Store property values at selected frames. | Key the hand open at frame 1 and closed at frame 12. |
| F-curves / interpolation | Curves specify how values change between keys. | Inspect wrist rotation curves for sudden jumps. |
| Easing / Bézier | Control acceleration and deceleration with curve handles. | Ease the hand into the grip over the last four frames. |
| NLA / action clips | Layer and arrange reusable actions in Blender’s nonlinear editor. | Blend a wave over the idle action without overwriting it. |
| Drivers | Expressions or other properties control an animated value. | Drive the corrective elbow shape from elbow rotation. |
| Animation baking | Sample evaluated motion into explicit keys for delivery. | Bake constrained motion onto a duplicate game skeleton at every frame. |
| Loop blending / loop seam | Align endpoints and velocity to avoid a hitch when playback repeats. | Check the first and last foot positions and compare their velocities. |
| Foot locking / sliding | A planted foot should stay fixed while the body travels. | Measure toe drift during stance and suggest an IK correction. |
| Contact constraints | Hold a relationship between two moving objects. | Keep the palm aligned with the suitcase handle during the lift. |
| Motion smoothing | Reduce jitter while preserving deliberate acceleration. | Smooth the wrist track and compare the timing of the fastest gesture. |
| AnimationMixer / crossfade | Three.js evaluates clip actions and can blend their weights. | Use an AnimationMixer to crossfade from Idle to Walk over 0.3 seconds. |

## Related tool references

| Keyword | What it means | Example prompt |
|---|---|---|
| [`bake_action`](tools/bake_action.md) | Sample control rig motion onto an export rig. | Bake Walk from ControlRig to GameRig with horizontal root travel. |
| [`bind_mesh`](tools/bind_mesh.md) | Assign mesh weights to bones. | Bind Jacket to HeroRig and limit each vertex to four influences. |
| [`loop_check`](tools/loop_check.md) | Compare motion at loop endpoints. | Report the largest angular seam in Walk before editing. |
| [`retarget`](tools/retarget.md) | Transfer animation between compatible skeletons. | Show the map from CaptureRig to HeroRig before transferring the take. |
| [`rig_check`](tools/rig_check.md) | Inspect deformation weights and skeleton compatibility. | Check HeroRig against the unreal profile and list weight problems. |
| [`rigify_build`](tools/rigify_build.md) | Generate a control rig or extract a deform skeleton. | Create a basic_human metarig and show joint alignment before generation. |
| [`stress_poses`](tools/stress_poses.md) | Test a character at demanding joint angles. | Pose the elbows and shoulders and show the worst deformation. |

---

[← Previous](07-character-creation.md) · [Contents](README.md) · [Next →](09-motion-capture-and-tracking.md)
