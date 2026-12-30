from pathlib import Path
import torch


class Box(dict):
    """Read the checkpoint's training metadata without importing its class."""


Box.__module__ = "box.box"
source = Path("UniRig/experiments/skin/articulation-xl/model.ckpt")
with torch.serialization.safe_globals([Box, torch._tensor._rebuild_from_type_v2, torch.Tensor]):
    data = torch.load(source, weights_only=True, map_location="cpu", mmap=True)
weights = {k: v.detach().as_subclass(torch.Tensor) for k, v in data["state_dict"].items()}
if len(weights) != 1156:
    raise ValueError("Unexpected UniRig tensor count")
target = Path("skin-inference.ckpt")
temp = target.with_suffix(".part")
torch.save({"state_dict": weights, "pytorch-lightning_version": data["pytorch-lightning_version"]}, temp)
temp.replace(target)
print("Prepared", len(weights), "skin tensors")
