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

print("Starting cleanup...")
for d in dirs_to_remove:
    path = os.path.join(base_path, d)
    if os.path.exists(path):
        print(f"Removing {path}...")
        try:
            shutil.rmtree(path)
            print(f"Removed {path}")
        except Exception as e:
            print(f"Failed to remove {path}: {e}")
            # Try renaming if delete fails
            try:
                new_path = path + "_deleted_" + str(int(time.time()))
                os.rename(path, new_path)
                print(f"Renamed to {new_path} (could not delete)")
            except Exception as e2:
                print(f"Could not rename either: {e2}")
    else:
        print(f"{path} does not exist.")
