#!/usr/bin/env python3
 
import sys
import re
from pathlib import Path
 
RAW_DIRECTIVE = ".. raw:: html"
 
# Detection: at least 3 spaces before marker comment
MARKER_REGEX_DETECT = re.compile(
    r"^\s{3,}<!--\s*source-file-name:\s*(.*?)\s*-->\s*$"
)
 
# Writing: exactly 3 spaces before marker comment
MARKER_LINE_FMT = "   <!-- source-file-name: {basename} -->"
 
 
def find_marker(lines):
    """
    Valid marker:
    - line with '.. raw:: html'
    - within next 2 lines, marker comment line
    """
    for i in range(len(lines)):
        if lines[i].strip() == RAW_DIRECTIVE:
            for j in range(i + 1, min(i + 3, len(lines))):
                m = MARKER_REGEX_DETECT.match(lines[j])
                if m:
                    return j, m.group(1).strip()
    return None, None
 
 
def process_file(file_path: Path):
    basename = file_path.name
 
    try:
        content = file_path.read_text(encoding="utf-8")
    except Exception as e:
        print(f"ERROR: {file_path} ({e})")
        return
 
    lines = content.splitlines()
    marker_idx, existing_name = find_marker(lines)
 
    if existing_name == basename:
        print(f"SKIP: {file_path} — correct marker already exists")
        return
 
    if marker_idx is not None:
        lines[marker_idx] = MARKER_LINE_FMT.format(basename=basename)
        file_path.write_text("\n".join(lines) + "\n", encoding="utf-8")
        print(f"FIXED: {file_path} — marker existed but filename was wrong; corrected in place")
        return
 
    header = (
        ".. raw:: html\n\n"
        f"{MARKER_LINE_FMT.format(basename=basename)}\n\n"
    )
    file_path.write_text(header + content, encoding="utf-8")
    print(f"ADDED: {file_path} — no marker found; comment block was inserted")
 
 
def process_directory(root_dir: Path):
    for path in root_dir.rglob("*"):
        if path.is_file() and path.suffix.lower() in (".rst", ".rest"):
            process_file(path)
 
 
def main():
    if len(sys.argv) != 2:
        print("Error: exactly one argument is required: <root_directory>", file=sys.stderr)
        sys.exit(1)
 
    root = Path(sys.argv[1])
 
    if not root.is_dir():
        print(f"Error: not a valid directory: {root}", file=sys.stderr)
        sys.exit(1)
 
    process_directory(root)
 
 
if __name__ == "__main__":
    main()