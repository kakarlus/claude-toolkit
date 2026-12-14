---
name: ss
description: Look at the newest screenshot(s) without dragging them into the window. Works on Windows, macOS and Linux. /ss reads the latest one, /ss 3 the latest three, and any text after the number is the question to answer about them. Invoke with /ss [n] [question].
user-invocable: true
disable-model-invocation: true
---

# /ss — read the latest screenshots

The user has just taken one or more screenshots and wants you looking at them without dragging
files in. Stage the newest ones under safe names, read them, say which files you read, and answer
the question if there is one.

## Step 0 — Parse the argument

- No argument → `n = 1`.
- A leading integer → `n`. Cap at 10; if asked for more, read 10 and say so.
- Any remaining text → the question to answer about the screenshots. With no question, describe
  what each one shows in two or three lines and keep them as context for whatever comes next.

## Step 1 — Stage them

Pick the snippet for the machine you are on (the platform line in your environment says which).
Each one copies the newest `n` images to a fresh temp folder under timestamped names and prints one
line per file: time taken, original name, staged path, newest first. Screenshot names can contain
odd characters (macOS uses a narrow no-break space before `am`/`pm`), so a path retyped by hand may
not exist. Always read the staged copies, never the originals. Replace `N` with `n`.

### Windows (PowerShell)

Searches the Screenshots folders of Pictures, including OneDrive-redirected ones, then Pictures
itself.

```powershell
$n = N
$stage = Join-Path $env:TEMP 'ss'
Remove-Item $stage -Recurse -Force -ErrorAction SilentlyContinue
New-Item -ItemType Directory -Force $stage | Out-Null
$pics = @([Environment]::GetFolderPath('MyPictures'), "$env:USERPROFILE\Pictures", "$env:OneDrive\Pictures", "$env:OneDriveConsumer\Pictures") | Where-Object { $_ } | Select-Object -Unique
$dirs = $pics | ForEach-Object { Join-Path $_ 'Screenshots'; $_ } | Where-Object { Test-Path $_ }
Get-ChildItem $dirs -File -ErrorAction SilentlyContinue |
  Where-Object { $_.Extension -match '^\.(png|jpe?g)$' } |
  Sort-Object LastWriteTime -Descending | Select-Object -Unique -First $n FullName, Name, LastWriteTime |
  ForEach-Object {
    $dest = Join-Path $stage ('ss-' + $_.LastWriteTime.ToString('yyyyMMdd-HHmmss') + [IO.Path]::GetExtension($_.Name).ToLower())
    Copy-Item -LiteralPath $_.FullName $dest
    "$($_.LastWriteTime.ToString('ddd dd MMM HH:mm:ss'))|$($_.Name)|$dest"
  }
```

### macOS (bash)

Uses the folder in `defaults read com.apple.screencapture location`, else `~/Desktop`.

```bash
DIR=$(defaults read com.apple.screencapture location 2>/dev/null || echo ~/Desktop); DIR=${DIR/#\~/$HOME}
STAGE=$(mktemp -d)
find "$DIR" -maxdepth 1 -type f \( -iname '*.png' -o -iname '*.jpg' -o -iname '*.jpeg' \) -print0 \
  | xargs -0 stat -f '%m|%N' | sort -rn | head -n N \
  | while IFS='|' read -r m p; do
      ext=$(printf '%s' "${p##*.}" | tr 'A-Z' 'a-z')
      dest="$STAGE/ss-$(date -r "$m" '+%Y%m%d-%H%M%S').$ext"
      cp "$p" "$dest"
      echo "$(date -r "$m" '+%a %d %b %H:%M:%S')|$(basename "$p")|$dest"
    done
```

### Linux (bash)

Searches the usual GNOME, KDE and XFCE locations: the XDG Pictures folder and its `Screenshots`
subfolder, then `~/Desktop`.

```bash
PICS=$(xdg-user-dir PICTURES 2>/dev/null || echo "$HOME/Pictures")
STAGE=$(mktemp -d)
for d in "$PICS/Screenshots" "$PICS" "$HOME/Pictures/Screenshots" "$HOME/Desktop"; do [ -d "$d" ] && echo "$d"; done | awk '!seen[$0]++' \
  | while read -r d; do find "$d" -maxdepth 1 -type f \( -iname '*.png' -o -iname '*.jpg' -o -iname '*.jpeg' \) -printf '%T@|%p\n'; done \
  | sort -t'|' -k1,1 -rn | head -n N \
  | while IFS='|' read -r m p; do
      ext=$(printf '%s' "${p##*.}" | tr 'A-Z' 'a-z')
      secs=${m%.*}
      dest="$STAGE/ss-$(date -d "@$secs" '+%Y%m%d-%H%M%S').$ext"
      cp "$p" "$dest"
      echo "$(date -d "@$secs" '+%a %d %b %H:%M:%S')|$(basename "$p")|$dest"
    done
```

If no file is found, say which folders were searched and ask where the user's screenshots go. Do
not guess another folder.

If the newest file is more than an hour old, say its age up front. The user almost always means
one they just took, and a stale pick answers the wrong question.

## Step 2 — Read them

Read each staged path with the Read tool, oldest first, so the set reads in the order it was
taken. Read renders PNG and JPG. Anything else (HEIC, PDF, video) is named in the report as
skipped.

## Step 3 — Report

Open with one line per file — time taken and original filename — so the user can confirm the
right ones were picked. Then the answer to the question, or the short description per
screenshot. Terse.
