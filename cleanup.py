import shutil
import os
import time

dirs_to_remove = [
    r"lib\screens",
    r"lib\api",
    r"lib\models",
    r"lib\providers",
    r"lib\utils",
    r"lib\widgets"
]

base_path = r"d:\Old data\New2\Final\nexar_antigravity"

for d in dirs_to_remove:
    path = os.path.join(base_path, d)
    if os.path.exists(path):
        print(f"Removing {path}...")
        try:
            shutil.rmtree(path)
            print(f"Removed {path}")
        except Exception as e:
            print(f"Error removing {path}: {e}")
    else:
        print(f"{path} does not exist.")
