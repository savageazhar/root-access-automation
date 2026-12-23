#!/usr/bin/env bash
# ROOT ACCESS Part 3 — space khaane wali badi files dhoondho (read-only, kuch delete nahi hota)
# Usage: ./find-big-files.sh [folder] [min-size-MB] [top-N]
set -euo pipefail
DIR="${1:-$HOME/Downloads}"
MIN_MB="${2:-100}"
TOP="${3:-10}"
echo "Scanning: $DIR  (>${MIN_MB}MB, top ${TOP})"
find "$DIR" -type f -size +"${MIN_MB}"M -print0 2>/dev/null \
  | while IFS= read -r -d '' f; do
      size=$(du -h "$f" | cut -f1)
      bytes=$(stat -f%z "$f" 2>/dev/null || stat -c%s "$f")
      printf '%s\t%s\t%s\n' "$bytes" "$size" "$f"
    done \
  | sort -rn | head -n "$TOP" | cut -f2,3
echo "Done. Kuch delete nahi hua — sirf list hai, faisla tumhara."
