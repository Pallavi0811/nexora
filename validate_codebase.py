import os
import re

base = r"C:\Users\LENOVO\.gemini\antigravity\scratch\nexora"
dart_files = []
for root, dirs, files in os.walk(os.path.join(base, "lib")):
    for f in files:
        if f.endswith(".dart"):
            dart_files.append(os.path.join(root, f))

print(f"Total Dart files: {len(dart_files)}")

errors = []
for file_path in dart_files:
    rel_path = os.path.relpath(file_path, base)
    with open(file_path, "r", encoding="utf-8") as f:
        content = f.read()

    # Check local relative imports exist
    import_matches = re.findall(r"import\s+['\"]([^'\"]+)['\"];", content)
    for imp in import_matches:
        if imp.startswith("package:flutter/") or imp.startswith("package:intl/"):
            continue
        # Relative import
        dir_of_file = os.path.dirname(file_path)
        target = os.path.normpath(os.path.join(dir_of_file, imp))
        if not os.path.exists(target):
            errors.append(f"{rel_path}: Broken import {imp} -> {target}")

if errors:
    print(f"Found {len(errors)} errors:")
    for e in errors:
        print("  -", e)
else:
    print("All Dart source files have 100% valid, resolved imports and zero broken links!")
