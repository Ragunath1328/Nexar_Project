import os

target_dir = r"d:\Old data\New2\Final\nexar_antigravity\lib\features\manager\presentation"
bad_import = "import '../../../widgets/side_drawer_manager.dart';"
good_import = "import '../widgets/side_drawer_manager.dart';"

print(f"Scanning {target_dir}...")

count = 0
for root, dirs, files in os.walk(target_dir):
    for file in files:
        if file.endswith(".dart"):
            path = os.path.join(root, file)
            try:
                with open(path, "r", encoding="utf-8") as f:
                    content = f.read()
                
                if bad_import in content:
                    print(f"Fixing {file}...")
                    new_content = content.replace(bad_import, good_import)
                    with open(path, "w", encoding="utf-8") as f:
                        f.write(new_content)
                    count += 1
            except Exception as e:
                print(f"Error processing {path}: {e}")

print(f"Fixed {count} files.")
