import sys
from pathlib import Path
import mediapipe as mp
import numpy as np
from mediapipe.tasks.python import vision

root = Path(sys.argv[1])
models = [(vision.PoseLandmarker, "pose_landmarker_full")]
if int(sys.argv[2]):
    models.append((vision.HandLandmarker, "hand_landmarker"))
for detector, name in models:
    with detector.create_from_model_path(str(root / (name + ".task"))) as task:
        task.detect(mp.Image(image_format=mp.ImageFormat.SRGB, data=np.zeros((256,256,3), np.uint8)))
        print("Inference OK", name)
