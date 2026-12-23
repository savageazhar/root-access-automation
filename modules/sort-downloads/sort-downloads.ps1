# ROOT ACCESS: Part 2 — Sort Downloads (Windows PowerShell)
# Right-click > Run with PowerShell, or paste into PowerShell inside Downloads.
# Test in a copy folder first. Safe: never overwrites, never deletes.
# If a file with the same name already exists in the destination,
# Move-Item leaves the new file where it is instead of replacing it.
"Images","Docs","Audio","Video","Other" | ForEach-Object { New-Item -ItemType Directory -Force -Path $_ | Out-Null }
Move-Item -Path *.jpg,*.jpeg,*.png,*.gif,*.webp -Destination Images -ErrorAction SilentlyContinue
Move-Item -Path *.pdf,*.docx,*.doc,*.txt,*.xlsx,*.pptx -Destination Docs -ErrorAction SilentlyContinue
Move-Item -Path *.mp3,*.wav,*.m4a -Destination Audio -ErrorAction SilentlyContinue
Move-Item -Path *.mp4,*.mov,*.mkv -Destination Video -ErrorAction SilentlyContinue
Get-ChildItem -File | Where-Object { $_.Name -notin @("sort-downloads.sh","sort-downloads.ps1") } | Move-Item -Destination Other -ErrorAction SilentlyContinue
Write-Host "Done:"
Get-ChildItem
