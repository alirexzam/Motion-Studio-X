# Marker tool licenses and credits

The setup script builds the upstream source locally and downloads Python wheels. Retain the accompanying notices when distributing covered software.

- [AprilTag 3.4.5](https://github.com/AprilRobotics/apriltag/tree/94be783968e5091bcc9972c72c84fd63efce2935) was developed in the University of Michigan APRIL Robotics Lab under Edwin Olson. Copyright (C) 2013–2016, The Regents of The University of Michigan. See AprilTag-BSD.txt for the BSD 2-Clause terms. The [Windows threading layer](https://github.com/AprilRobotics/apriltag/blob/v3.4.5/common/pthreads_cross.c) credits John Schember under AprilTag-Windows-MIT.txt. The parallel image routines credit MqCreaple (2025). Original notices remain in the pinned source.
- [OpenCV](https://opencv.org/license/) provides ArUco, the AprilTag marker dictionary and camera calibration under Apache 2.0. ArUco was developed by Rafael Muñoz-Salinas and Sergio Garrido-Jurado at the University of Córdoba. See Apache-2.0.txt. The [opencv-python packaging](https://github.com/opencv/opencv-python) uses the MIT license. Setup copies the wheel's OpenCV-LICENSE.txt and OpenCV-LICENSE-3RD-PARTY.txt, including third-party terms.
- [NumPy](https://numpy.org/) and its bundled components retain their original licenses under NumPy/ in the installed license directory.

This repository contains installer and testing materials. It does not redistribute these binaries. Before shipping any installed runtime, review the corresponding component terms, including any FFmpeg source and relinking obligations. Notices alone do not satisfy every possible binary redistribution requirement.
