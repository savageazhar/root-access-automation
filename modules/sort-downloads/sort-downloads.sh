#!/usr/bin/env bash
# ROOT ACCESS: Part 2 — Sort Downloads (Mac / Linux)
# Run inside the folder you want to tidy. Test in a copy folder first.
# Safe by default: never overwrites, never deletes. Files whose name
# already exists in the destination are left where they are.
# Uses find -iname, so .JPG/.PNG (uppercase) work too, and empty
# categories cause no error in bash or zsh.
set -e
mkdir -p Images Docs Audio Video Other
find . -maxdepth 1 -type f \( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' -o -iname '*.gif' -o -iname '*.webp' \) -exec mv -n {} Images/ \;
find . -maxdepth 1 -type f \( -iname '*.pdf' -o -iname '*.docx' -o -iname '*.doc' -o -iname '*.txt' -o -iname '*.xlsx' -o -iname '*.pptx' \) -exec mv -n {} Docs/ \;
find . -maxdepth 1 -type f \( -iname '*.mp3' -o -iname '*.wav' -o -iname '*.m4a' \) -exec mv -n {} Audio/ \;
find . -maxdepth 1 -type f \( -iname '*.mp4' -o -iname '*.mov' -o -iname '*.mkv' \) -exec mv -n {} Video/ \;
find . -maxdepth 1 -type f ! -name 'sort-downloads.sh' ! -name 'sort-downloads.ps1' -exec mv -n {} Other/ \;
echo "Done:"
ls -1
