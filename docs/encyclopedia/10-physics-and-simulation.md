[← Previous](09-motion-capture-and-tracking.md) · [Contents](README.md) · [Next →](11-environments-and-procedural-generation.md)

# 10 · Physics and simulation

Separate the object that moves from the surfaces it hits. Start with a simple collision shape and replay the same frame range after each change.

![Rebound study. Dots sample motion at equal time intervals. Orange begins at first impact.](plates/10.svg)

*Rebound study. Dots sample motion at equal time intervals. Orange begins at first impact.*

**Try with** `$blender-simulation`. These requests describe outcomes. Some combine multiple skills, manual steps or external tools.

![Rebound, cloth drape and strand motion.](plates/26.jpg)

*Rebound, cloth drape and strand motion.*

## Keywords and example prompts

| Keyword | What it means | Example prompt |
|---|---|---|
| Rigid body | An object moves and rotates without changing shape. | Drop a solid cube onto a passive floor. |
| Soft body | A deformable object reacts through internal forces. | Test a soft ball that squashes on impact and recovers. |
| Cloth simulation | A flexible surface responds to bending, tension and collision. | Pin one edge of a silk banner and apply light wind. |
| Collision detection / hull | A simplified boundary determines when objects touch. | Compare a convex hull with a box collider around the radio. |
| Collision margin | A buffer around a collision shape can leave visible gaps. | Check whether the resting cube floats above the floor. |
| Friction | Resists sliding along a contact surface. | Compare a rubber block and a smooth block on the same ramp. |
| Restitution / bounce | Controls how much rebound a collision returns. | Compare two balls dropped from the same height with different bounce. |
| Gravity | Acceleration pulls objects downward in a normal scene. | Drop a ball from two meters and inspect the fall time. |
| Damping | Reduces motion over time. | Increase damping until the hanging sign settles in two swings. |
| Constraints / springs | Restrict relative motion or pull objects toward a resting position. | Connect two blocks with a damped spring. |
| Wind / turbulence | Wind adds directional force. Turbulence adds irregular variation. | Blow the cloth sideways and add a subtle gust. |
| Hair dynamics | Simulate strand motion under inertia and forces. | Add a slight delayed swing to a ponytail during a turn. |
| Substeps | Split a frame into smaller physics updates. | Raise substeps and check if the fast ball still passes through the floor. |
| Simulation baking / cache | Store computed results for consistent playback. | Bake frames 1–96 and reopen the saved copy to check the cache. |

## Related tool references

| Keyword | What it means | Example prompt |
|---|---|---|
| [`sim_setup`](tools/sim_setup.md) | Prepare rigid or cloth simulation and caching. | Pin Banner along its top edge and preview a silk simulation. |

---

[← Previous](09-motion-capture-and-tracking.md) · [Contents](README.md) · [Next →](11-environments-and-procedural-generation.md)
