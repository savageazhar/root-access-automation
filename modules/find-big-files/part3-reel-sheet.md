# ROOT ACCESS: Part 3 — Badi files, ek command
Talha ke liye ready, 23 Dec 2026 subah. Script tested hai (test folder: 3MB file mili, chhoti file list mein nahi aayi, kuch delete nahi hua).

## Topic
Downloads mein space khaane wali badi files — bina kuch delete kiye, sirf list. Safe hai, har kisi ke kaam ka hai.

## Command (tested, `find-big-files.sh`)
```bash
./find-big-files.sh ~/Downloads 100 10
```
Output: sabse badi 10 files, size ke saath, badi se chhoti order mein.

## Reel script (24s, template format)
1. Hook (0-3s): "YOUR STORAGE IS LYING TO YOU."
2. Problem (3-8s): Downloads folder, storage full wala screen.
3. Demo (8-18s): terminal mein `./find-big-files.sh ~/Downloads 100 10` chalta hua — wahi tested script.
4. Result (18-21s): top badi files list, "Nothing deleted. Sirf sach dikhaya."
5. End card (21-24s): "The ending is mine."

## Caption draft
YOUR STORAGE IS LYING TO YOU.
One command found the files eating my Downloads.
No delete. No guess. Just the list.
Tumhare Downloads mein sabse badi file kaunsi hogi?
#AIautomation #CLI #Linux #TechReels #Bengaluru

## Publish checklist
Template wali checklist lagegi: command tested ✓ (23 Dec), audio check, cover = script jo karta hai wahi, pinned comment mein script ka GitHub link.

## Repo mein kahan jayega
`modules/find-big-files/` — root-access-automation ke root-access branch par, reel template commit ke saath ya uske baad.
